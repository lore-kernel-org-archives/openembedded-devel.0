Received: from mta-64-225.siemens.flowmailer.net (mta-64-225.siemens.flowmailer.net [185.136.64.225])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3275.1797446672334434553
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 16 Dec 2026 10:44:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=peter.tatrai.ext@siemens.com header.s=fm2 header.b=EqPaNzvl;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.225, mailfrom: fm-1328017-202612161844291d50683e800002078e-1uh9rz@rts-flowmailer.siemens.com)
Received: by mta-64-225.siemens.flowmailer.net with ESMTPSA id 202612161844291d50683e800002078e
        for <openembedded-devel@lists.openembedded.org>;
        Wed, 16 Dec 2026 19:44:29 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=peter.tatrai.ext@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=bs8+TKInUNy4R1gQztGCN8kbzfxw07PGceQl6WD8Eeg=;
 b=EqPaNzvla8Hk2t2dD39uS27q4/glb6ZPblBGUPhJhTKuLKe++Jtd2dn8hRMCK5UWwyMEph
 /OAfaLElUJocIiZxSPX/u6HLcH4SbqzrwuYEwyDnSFaBuynXHjjTamiaCsmhtEamXTxYjgUA
 M2GdFVZYgTIhwu4cE6oit3peUd7gDASZSq4KeWwKVsneZpL14ekMciwSmJSC3vz+vbQYmhSl
 5VcD/fH/au4r44TtdKX05tDLOKC9Gn7HcwMw/osTlmtcP3tHy1ghH2McY30Psygl5vBF58xd
 gGZSuDIJS4bJNc38Doftt2iz1nxUvwkS3wScDTpboeWrCkbyVIvE100w==;
From: "P. Tatrai" <peter.tatrai.ext@siemens.com>
To: openembedded-devel@lists.openembedded.org
Cc: Peter Tatrai <peter.tatrai.ext@siemens.com>
Subject: [meta-networking][blacksail][PATCH] dnsmasq: fix CVE-2026-149676
Date: Wed, 16 Dec 2026 19:43:38 +0100
Message-Id: <20261216184339.1169110-2-peter.tatrai.ext@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1328017:519-21489:flowmailer
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 16 Dec 2026 18:44:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134525
Content-Type: text/plain; charset="utf-8"

From: Peter Tatrai <peter.tatrai.ext@siemens.com>

Backport the upstream fix for a SIGALRM race that can interleave
messages on the TCP child-to-parent pipe, causing memory corruption
or cache poisoning during DNSSEC validation.

Upstream fix:
https://thekelleys.org.uk/gitweb-noai/?p=dnsmasq.git;a=commit;h=295d5467055ecdbad118748fde788c13d2966887

CVE reference:
https://security-tracker.debian.org/tracker/CVE-2026-149676

Signed-off-by: Peter Tatrai <peter.tatrai.ext@siemens.com>
---
 .../recipes-support/dnsmasq/dnsmasq_2.93.bb   |   1 +
 .../dnsmasq/files/CVE-2026-149676.patch       | 164 ++++++++++++++++++
 2 files changed, 165 insertions(+)
 create mode 100644 meta-networking/recipes-support/dnsmasq/files/CVE-2026-149676.patch

diff --git a/meta-networking/recipes-support/dnsmasq/dnsmasq_2.93.bb b/meta-networking/recipes-support/dnsmasq/dnsmasq_2.93.bb
index 551b3884..7cea585f 100644
--- a/meta-networking/recipes-support/dnsmasq/dnsmasq_2.93.bb
+++ b/meta-networking/recipes-support/dnsmasq/dnsmasq_2.93.bb
@@ -15,6 +15,7 @@ SRC_URI = "http://www.thekelleys.org.uk/dnsmasq/${@['archive/', ''][float(d.getV
            file://dnsmasq-resolvconf.service \
            file://dnsmasq-noresolvconf.service \
            file://dnsmasq-resolved.conf \
+           file://CVE-2026-149676.patch \
 "
 SRC_URI[sha256sum] = "cc967771abdafeb43d10db18932d6b59fd4bed2c69c22acf8cb96aff6920d55f"
 
diff --git a/meta-networking/recipes-support/dnsmasq/files/CVE-2026-149676.patch b/meta-networking/recipes-support/dnsmasq/files/CVE-2026-149676.patch
new file mode 100644
index 00000000..bd27d5fe
--- /dev/null
+++ b/meta-networking/recipes-support/dnsmasq/files/CVE-2026-149676.patch
@@ -0,0 +1,164 @@
+From 295d5467055ecdbad118748fde788c13d2966887 Mon Sep 17 00:00:00 2001
+From: Simon Kelley <simon@thekelleys.org.uk>
+Date: Mon, 23 Nov 2026 16:29:17 +0000
+Subject: [PATCH] Fix race in TCP-process to parent pipe.
+
+The pipe from a TCP handler process to the main dnsmasq process
+is used to return information back to the main process, normally
+RRsets for caching, but other messages too. This all normally happens
+synchronously, but there's one situation where this is not true.
+
+If the TCP handler process last for too long, it is reaped by ALARM
+signal, and if the TCP handler process is working on DNSSEC
+validation which started in UDP mode, but got promoted to TCP,
+then a report of that fact gets sent to the main process so that
+the blocked UDP query can be released to fail. By it's nature this
+happens asynchronously and if the alarm signal interrupts whilst
+another message is being send down the pipe, the two messages get
+interleaved and garbage results. If this happens by accident
+the usual result to a crash, but it could be manipulated by an
+attacker to poison the cache or overwrite random memory.
+
+The fix is to block the alarm signals whilst other processes
+are sending messages down the pipe.
+
+Thanks to Daniel Wade for finding and analysing this problem.
+
+CVE: CVE-2026-149676
+Upstream-Status: Backport [https://thekelleys.org.uk/gitweb-noai/?p=dnsmasq.git;a=commit;h=295d5467055ecdbad118748fde788c13d2966887]
+Signed-off-by: Peter Tatrai <peter.tatrai.ext@siemens.com>
+---
+ src/cache.c   |  2 ++
+ src/dnsmasq.c | 23 +++++++++++++++++++++--
+ src/dnsmasq.h |  1 +
+ src/rfc1035.c | 12 ++++++++++--
+ 4 files changed, 34 insertions(+), 4 deletions(-)
+
+diff --git a/src/cache.c b/src/cache.c
+index 6bcb1b2..ad243de 100644
+--- a/src/cache.c
++++ b/src/cache.c
+@@ -872,6 +872,7 @@ void cache_end_insert(void)
+   if (daemon->pipe_to_parent != -1)
+     {
+       unsigned char op = PIPE_OP_INSERT;
++      pipe_hold_alarm(1);
+       read_write(daemon->pipe_to_parent, &op, sizeof(op), RW_WRITE);
+     }
+ 
+@@ -935,6 +936,7 @@ void cache_end_insert(void)
+     {
+       ssize_t m = -1;
+       read_write(daemon->pipe_to_parent, (unsigned char *)&m, sizeof(m), RW_WRITE);
++      pipe_hold_alarm(0);
+     }
+ }
+ 
+diff --git a/src/dnsmasq.c b/src/dnsmasq.c
+index 2023cfb..1fa4ea1 100644
+--- a/src/dnsmasq.c
++++ b/src/dnsmasq.c
+@@ -1368,7 +1368,7 @@ static void sig_handler(int sig)
+ 	  else
+ 	    {
+ 	      /* udp_to_tcp transfer.
+-		 If daemon->header_to_tcp is NULL the waiting is over and
++		 If daemon->header_to_tcp is NULL we're in debug mode and
+ 		 we can let things take their course, otherwise, send a failure
+ 		 return down the pipe to unblock the UDP transaction and kill
+ 		 the process. */
+@@ -1437,6 +1437,17 @@ void send_alarm(time_t event, time_t now)
+     }
+ }
+ 
++
++/* Don't let the alarm handler interleave messages on the parent pipe. */
++void pipe_hold_alarm(int hold)
++{
++  sigset_t set;
++
++  sigemptyset(&set);
++  sigaddset(&set, SIGALRM);
++  sigprocmask(hold ? SIG_BLOCK : SIG_UNBLOCK, &set, NULL);
++}
++
+ void queue_event(int event)
+ {
+   send_event(pipewrite, event, 0, NULL);
+@@ -2252,7 +2263,9 @@ static void do_tcp_connection(struct listener *listener, time_t now, int slot)
+   if (!option_bool(OPT_DEBUG))
+     {
+ #ifdef HAVE_DNSSEC
++       pipe_hold_alarm(1);
+        cache_update_hwm(); /* Sneak out possibly updated crypto HWM values. */
++       pipe_hold_alarm(0);
+ #endif
+ 
+       close(daemon->pipe_to_parent);
+@@ -2387,6 +2400,8 @@ int swap_to_tcp(struct frec *forward, time_t now, int status, struct dns_header
+      {
+        unsigned char op = PIPE_OP_RESULT;
+ 
++       pipe_hold_alarm(1); /* Released below, once the pipe is closed. */
++
+        /* tell our parent we're done, and what the result was then exit. */
+        read_write(daemon->pipe_to_parent, &op, sizeof(op), RW_WRITE);
+        read_write(daemon->pipe_to_parent, (unsigned char *)&status, sizeof(status), RW_WRITE);
+@@ -2402,7 +2417,11 @@ int swap_to_tcp(struct frec *forward, time_t now, int status, struct dns_header
+        cache_update_hwm(); /* Sneak out possibly updated crypto HWM values. */
+               
+        close(daemon->pipe_to_parent);
+-       
++       /* Nothing more goes up the pipe. Let the alarm in again, so a log
++	  socket that never drains can't hold us in flush_log() for ever.
++	  With forward_to_tcp clear, the handler just exits. */
++       daemon->forward_to_tcp = NULL;
++       pipe_hold_alarm(0);
+        flush_log();
+        _exit(0);
+      }
+diff --git a/src/dnsmasq.h b/src/dnsmasq.h
+index 5a1527a..967f315 100644
+--- a/src/dnsmasq.h
++++ b/src/dnsmasq.h
+@@ -1384,6 +1384,7 @@ void cache_end_insert(void);
+ void cache_start_insert(void);
+ unsigned int cache_remove_uid(const unsigned int uid);
+ int cache_recv_insert(time_t now, int fd);
++void pipe_hold_alarm(int hold);
+ #ifdef HAVE_DNSSEC
+ void cache_update_hwm(void);
+ #endif
+diff --git a/src/rfc1035.c b/src/rfc1035.c
+index d697896..015add1 100644
+--- a/src/rfc1035.c
++++ b/src/rfc1035.c
+@@ -1007,7 +1007,11 @@ int extract_addresses(struct dns_header *header, size_t qlen, char *name, time_t
+ 		      if (ipsets)
+ 			{
+ 			  if (daemon->pipe_to_parent != -1)
+-			    cache_send_ipset(PIPE_OP_IPSET, ipsets, flags, &addr);
++			    {
++			      pipe_hold_alarm(1);
++			      cache_send_ipset(PIPE_OP_IPSET, ipsets, flags, &addr);
++			      pipe_hold_alarm(0);
++			    }
+ 			  else
+ 			    for (ipsets_cur = ipsets->sets; *ipsets_cur; ipsets_cur++)
+ 			      if (add_to_ipset(*ipsets_cur, &addr, flags, 0) == 0)
+@@ -1018,7 +1022,11 @@ int extract_addresses(struct dns_header *header, size_t qlen, char *name, time_t
+ 		      if (nftsets)
+ 			{
+ 			  if (daemon->pipe_to_parent != -1)
+-			    cache_send_ipset(PIPE_OP_NFTSET, nftsets, flags, &addr);
++			    {
++			      pipe_hold_alarm(1);
++			      cache_send_ipset(PIPE_OP_NFTSET, nftsets, flags, &addr);
++			      pipe_hold_alarm(0);
++			    }
+ 			  else
+ 			    for (nftsets_cur = nftsets->sets; *nftsets_cur; nftsets_cur++)
+ 			      if (add_to_nftset(*nftsets_cur, &addr, flags, 0) == 0)
+-- 
+2.39.5
+
-- 
2.39.5

