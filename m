Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.47414.1797848322534839633
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 02:18:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=NKY7y3t8;
 spf=pass (domain: gmail.com, ip: 209.85.215.177, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so3597758a12.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 02:18:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848322; x=1798453122; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lUsatTKyhymiM5aUqdJBm6artvwEEYetjYcqS6/ksDo=;
        b=NKY7y3t8ED+Rjyeaks24bSlD6M+nnlfEKGWtKHho0VHB++fF0CxdCCpraXtJd3FgeX
         WzG4CLkjRDXVDR8QV0qyDoWMMO7jqV0koYsDMTSiqwuSlUK1iJQM1W96vWN7TL2wykh8
         B0JNhw1A60LkT6/7ZXaaZ1+03XW95RZR9d/QTgvtdiHVPUJMkRiYjMyOc+aTPygwfbPy
         ORYpjGf3MPme2qV0VkL0K/LC0ln4ShuxcFO96YfHlkpLN5GcA4PFsYGtiICswqE+ch9j
         CtehdsDkIfkIIk9YlDMqgyziakOvREMh8ggNbfjHq1FuWDq/qDLloqwsZi+HJSIpIWS7
         jxbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848322; x=1798453122;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lUsatTKyhymiM5aUqdJBm6artvwEEYetjYcqS6/ksDo=;
        b=nsguvIfDN9zDgvOERw7QXs/f8wqbHvdI+JB1JOq4gJWQyitvbobi8C23H48p/fdS4o
         7uuOXz9uE6AN6HDqaUWt0pSxlkhpZj618ffe5+zYqcu4weAFJ2cVESS3NBN+DubLFGkt
         L4LLm/fRJI0NSohSTHbfGt8c8/GU/qP579jzQ/1WJGQ1I1Q6ULfzYxv5eolAwL39ZNS/
         NUEPutIH479TFRVt7Tu5WuIPQpa7AMFWrjbYZjtmR1t3nRHPBIJUbmjNNDAptDqfiWlY
         KavnShPVhzpN3KwMrYabYwfsHIixWz2FvMJOGoWrEa2KjU306VNLnTEIv5OByEGhd9ZJ
         4Y1w==
X-Gm-Message-State: AB4q+uGqfhsB/SXxlBi83wZgq8q2ldigFJA7uQmAAAatTAudm2c0rh81
	Mmn51OXe9izsljDml1LVjKJGi8FqsFOkFwK7kezFu2nGd2jxf9KWgYfR4fXP5Q==
X-Gm-Gg: AZFdTZfzFHYybYhDYxD2vgf6xiBsiy3cuUuHPyWQWCojSKBukFUe5tApHwFax2w56Ie
	iAlklAn0ACWHAtPHA0+KcanqxD4TGi4yCvTKLUlyKib7EuvgO5ZmIThIaWbOsQmTx7OOh3nDNqI
	UMiy+oCg9FwboxKPKOfPBFepicISO64EmcIPTS/XgTyRQM4cwy/mVH0gc3lyoF5XV3xNirdDsrv
	sIczJKgpqRtGVxLMlFEaesrly7CFZlsZ1hsdMV95Wo10kU3EwFUSkN8zCTpF59VYJKdLAyZXPjf
	16HQS+HM7/g9kGo7O1w8Vk9SD/R8Ooq9DjQuuW+IMBdkuPYYjgaEOnz0Ur9lxlSUZAayOvfdt+6
	dJ8HOJKeguz4qJYXZhmIlyyiiUnWQpEhMOP6SeeS0p+5Lz6gOQlxCy1tCjODveWmSTQR4J4kZAl
	uHyY+r96hTLo6uwhS+QgpbDE4bHfQ9oL0p0AwPz9178QQxpOciOH09l1E9N5Jq2STRXF1cR/FxC
	vu1juyjPGt2BLTnlqb4nMZa7PznPEeTJ/6+gnPv87X3DT7qTiMczIZ5DhFxU2s32VKkrIhD3RaZ
	2wLRf6W2M2u8nGFnEvkSxQOe/k6hwFQjblka19bGWPlaBpl6hXxMoQW5AN6IAVk8oNgjss2+kTF
	/5hAErAIVECOt6+MFJxe4PGC6XgRpgsKibppF8nMpMgKh
X-Received: by 2002:a05:6a20:3ca3:b0:426:5005:f8ca with SMTP id adf61e73a8af0-42cb08c5b1cmr5583427637.0.1797848321834;
        Mon, 21 Dec 2026 02:18:41 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm5374566a12.11.2026.12.21.02.18.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:18:41 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-networking][blacksail][PATCH 22/25] dnsmasq: patch CVE-2026-149676
Date: Mon, 21 Dec 2026 23:17:32 +1300
Message-ID: <20261221101736.2032361-22-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
References: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 10:18:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134753
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Backport 1/2 commit mentioned in the NVD[1], commit 2/2 is already part of
the recipe version.

$ git tag --contains c090f1d17
v2.93

[1]https://nvd.nist.gov/vuln/detail/cve-2026-149676

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../recipes-support/dnsmasq/dnsmasq_2.93.bb   |   1 +
 .../dnsmasq/files/CVE-2026-149676.patch       | 163 ++++++++++++++++++
 2 files changed, 164 insertions(+)
 create mode 100644 meta-networking/recipes-support/dnsmasq/files/CVE-2026-149676.patch

diff --git a/meta-networking/recipes-support/dnsmasq/dnsmasq_2.93.bb b/meta-networking/recipes-support/dnsmasq/dnsmasq_2.93.bb
index 551b3884d6..7cea585f82 100644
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
index 0000000000..68f18c533e
--- /dev/null
+++ b/meta-networking/recipes-support/dnsmasq/files/CVE-2026-149676.patch
@@ -0,0 +1,163 @@
+From 0b0a416791fcdb9632ba11c5233a4da7956dcea1 Mon Sep 17 00:00:00 2001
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
+(cherry picked from commit 295d5467055ecdbad118748fde788c13d2966887)
+
+CVE: CVE-2026-149676
+Upstream-Status: Backport [https://thekelleys.org.uk/gitweb-noai/?p=dnsmasq.git;a=commit;h=295d5467055ecdbad118748fde788c13d2966887]
+Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
+---
+ src/cache.c   |  2 ++
+ src/dnsmasq.c | 23 +++++++++++++++++++++--
+ src/dnsmasq.h |  1 +
+ src/rfc1035.c | 12 ++++++++++--
+ 4 files changed, 34 insertions(+), 4 deletions(-)
+
+diff --git a/src/cache.c b/src/cache.c
+index e51f289..9ba8cc8 100644
+--- a/src/cache.c
++++ b/src/cache.c
+@@ -850,6 +850,7 @@ void cache_end_insert(void)
+   if (daemon->pipe_to_parent != -1)
+     {
+       unsigned char op = PIPE_OP_INSERT;
++      pipe_hold_alarm(1);
+       read_write(daemon->pipe_to_parent, &op, sizeof(op), RW_WRITE);
+     }
+ 
+@@ -913,6 +914,7 @@ void cache_end_insert(void)
+     {
+       ssize_t m = -1;
+       read_write(daemon->pipe_to_parent, (unsigned char *)&m, sizeof(m), RW_WRITE);
++      pipe_hold_alarm(0);
+     }
+ }
+ 
+diff --git a/src/dnsmasq.c b/src/dnsmasq.c
+index adaa692..b56969c 100644
+--- a/src/dnsmasq.c
++++ b/src/dnsmasq.c
+@@ -1364,7 +1364,7 @@ static void sig_handler(int sig)
+ 	  else
+ 	    {
+ 	      /* udp_to_tcp transfer.
+-		 If daemon->header_to_tcp is NULL the waiting is over and
++		 If daemon->header_to_tcp is NULL we're in debug mode and
+ 		 we can let things take their course, otherwise, send a failure
+ 		 return down the pipe to unblock the UDP transaction and kill
+ 		 the process. */
+@@ -1433,6 +1433,17 @@ void send_alarm(time_t event, time_t now)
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
+@@ -2208,7 +2219,9 @@ static void do_tcp_connection(struct listener *listener, time_t now, int slot)
+   if (!option_bool(OPT_DEBUG))
+     {
+ #ifdef HAVE_DNSSEC
++       pipe_hold_alarm(1);
+        cache_update_hwm(); /* Sneak out possibly updated crypto HWM values. */
++       pipe_hold_alarm(0);
+ #endif
+ 
+       close(daemon->pipe_to_parent);
+@@ -2322,6 +2335,8 @@ int swap_to_tcp(struct frec *forward, time_t now, int status, struct dns_header
+      {
+        unsigned char op = PIPE_OP_RESULT;
+ 
++       pipe_hold_alarm(1); /* Released below, once the pipe is closed. */
++
+        /* tell our parent we're done, and what the result was then exit. */
+        read_write(daemon->pipe_to_parent, &op, sizeof(op), RW_WRITE);
+        read_write(daemon->pipe_to_parent, (unsigned char *)&status, sizeof(status), RW_WRITE);
+@@ -2337,7 +2352,11 @@ int swap_to_tcp(struct frec *forward, time_t now, int status, struct dns_header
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
+index ebb8d15..491e088 100644
+--- a/src/dnsmasq.h
++++ b/src/dnsmasq.h
+@@ -1382,6 +1382,7 @@ void cache_end_insert(void);
+ void cache_start_insert(void);
+ unsigned int cache_remove_uid(const unsigned int uid);
+ int cache_recv_insert(time_t now, int fd);
++void pipe_hold_alarm(int hold);
+ #ifdef HAVE_DNSSEC
+ void cache_update_hwm(void);
+ #endif
+diff --git a/src/rfc1035.c b/src/rfc1035.c
+index 16df1b1..776d95d 100644
+--- a/src/rfc1035.c
++++ b/src/rfc1035.c
+@@ -1021,7 +1021,11 @@ int extract_addresses(struct dns_header *header, size_t qlen, char *name, time_t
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
+@@ -1032,7 +1036,11 @@ int extract_addresses(struct dns_header *header, size_t qlen, char *name, time_t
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
