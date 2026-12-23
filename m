Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3858.1797998877840392778
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:07:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=zII1Nlqw;
 spf=pass (domain: gmail.com, ip: 209.85.214.182, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f3f8e00920so8552225ad.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:07:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998877; x=1798603677; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cPx6ptrrakP5QxJy26hmSyxsUveNiw4ixr7YDiTEbYc=;
        b=zII1NlqwsN3snh22axJ42CmCAILDW7OO32J6uvT2reazPp76Mx+YBwNttuFKmWrn/K
         RHCvta3USXXcqT3A8Cm9VijGRDE6SfVonMuhqUcjdD1UhelLjkKx94bC3DDc+raOeBuN
         aJzvOl4Z4SgaTa5zdzc/qrrLOY68VnL9EPKNnT2XDBPWDJqY3vY8+tiqwXOXL/wjoaNF
         NpH+JIEoDnQbwSJnBPvlZUnK2dGk6CPkJgeKlaVeT1W3f4zq1aRDSs1lsdMR/yZwbp6f
         V1cW2lodIyCPBv9GoXgr0LZPTLJZOotTiDqj94CIAjVS0MOElCKpKaH3E5KqpvKFqByl
         X4Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998877; x=1798603677;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cPx6ptrrakP5QxJy26hmSyxsUveNiw4ixr7YDiTEbYc=;
        b=eSrVZy6vQ9HsZWnClivF3LrpCmJ+akQRav/i2zJ57bTyo/cgzHqGKq4fwY6DUXnL93
         oD+aOPY1lu95OU4t4T8H9/Bz6i9Y69g+0ZGGk7atoIOPLv/lryncPYy1WZTTpTgloxnG
         ebdbeMMNDPGrlZ+Y1JTMH9DApvl1jU+dn3XuyYHxTtYNaNG485T7B2q1Ut9YmVaam58X
         uO01Be1ezfERYzwLzvpD7My6SE0gdra7RpPW8ubE7cGJJfUoc9U0mvq1O1NzM7R6carB
         bc4wozFBeFh2oVUtMrk5G+RJWMn7NcA8fm5mkTW47nDhGzBcQ0RwON5JSHwdcMUmYH7W
         9rcw==
X-Gm-Message-State: AB4q+uEdRKZRNvTLVFfAQlvjeWEscDiu0Nq2/bL2buKMOrkmxOrO6rax
	I2aUTkb9chsbKkun6gLdBmxTZdwsZkcsdOhW50klwg39Vt79Fh0JI1OR0VGBZg==
X-Gm-Gg: AZFdTZcyVUZxbfecNKFYdriE1Te6tsAMRKui7E5xy6upv0P1jQP40+JGbUd0kOypfRY
	jsMFwPsKJ0BDcRHqg1OaKROvNRosSkL01Bdt4qN19ymuu0xqeU85Xa4kZ9k3m+sSeI2WiPzs5Fl
	sfAP+af6D8lAI8K/YwcqMr99Yfcel8Yi5icT+eutuMMLGigV77MFsa5act1Kh5n0k7BrixtEPyA
	Dq9PaxbWHDjBCe4re8d8avsvGiPhXUOT9JCYvPcvdVcnmN3JzmcEP0LaVb1tcLGeYL5hDlJHulN
	XmlgdtDjnBOyodf+XkrO0lBBkCGlo80J1lYs1Q4hKWuHQoeW0Yx99km1UFDKcQzLkAHNRXwThrj
	ZXhPYqv7KImN7McIL2G1cQksIV13zsPdT8zWlencRuU3IX9znp9jhLX4yjJnjow7m99xlofSWSw
	8BgsanyCEcRx9kMPwHxlTWmLuGAQ9t6TnI2TSmEvJKZ9kZlkf8NRO3e7DlAo5BW0UUtwptuAJct
	ynShWptHvaENZPFuhF+NLeQiyX2UsJtr0Ud6C1t/W4+PHK1D2m4SrZzsghjOyddJEAXoY2rTlnj
	t0czgvw99EJ9nboCE3Eptc6FxCoqyVNLscb0Z4WlbBTASfH9k/Eugo3HGhLBQ1pOOINluOLpX96
	2XeG+4bnA19Ghxq46FUr43ulO+1yh0L9w3ielUmLpuJB4CA==
X-Received: by 2002:a17:902:f64c:b0:2f3:fd5a:8c8 with SMTP id d9443c01a7336-2f77225920bmr26109705ad.26.1797998877136;
        Tue, 22 Dec 2026 20:07:57 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm81808485ad.52.2026.12.22.20.07.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:07:56 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-networking][blacksail][PATCH 6/39] memcached: patch CVE-2026-151645
Date: Wed, 23 Dec 2026 17:07:00 +1300
Message-ID: <20261223040733.814184-6-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
References: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:08:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134899
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Details:
https://nvd.nist.gov/vuln/detail/cve-2026-151645

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../memcached/memcached/CVE-2026-151645.patch | 107 ++++++++++++++++++
 .../memcached/memcached_1.6.45.bb             |   4 +-
 2 files changed, 110 insertions(+), 1 deletion(-)
 create mode 100644 meta-networking/recipes-support/memcached/memcached/CVE-2026-151645.patch

diff --git a/meta-networking/recipes-support/memcached/memcached/CVE-2026-151645.patch b/meta-networking/recipes-support/memcached/memcached/CVE-2026-151645.patch
new file mode 100644
index 0000000000..486648918d
--- /dev/null
+++ b/meta-networking/recipes-support/memcached/memcached/CVE-2026-151645.patch
@@ -0,0 +1,107 @@
+From cff2b86d7829385301f93937d67e72aae2d23d37 Mon Sep 17 00:00:00 2001
+From: dormando <dormando@rydia.net>
+Date: Thu, 3 Dec 2026 12:45:28 -0800
+Subject: [PATCH] proto: segfault on failed set with logs enabled
+
+If `watch mutations` is going when an mset fails the daemon may
+segfault. How did this not get reported before? Was passing a pointer
+instead of the command number into the logger.
+
+Incidentally noticed three of the four callsites to LOGGER_ITEM_STORE
+weren't using the right number of arguments or arguments in the right
+places at all. Fixed alongside.
+
+Reported by Steve Loeb (research@admiraltylabs.com)
+
+(cherry picked from commit 00b9fe459032593bac530db230ec34adece9619b)
+
+CVE: CVE-2026-151645
+Upstream-Status: Backport [https://github.com/memcached/memcached/commit/00b9fe459032593bac530db230ec34adece9619b]
+Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
+---
+ proto_bin.c    | 3 +--
+ proto_parser.c | 8 ++++----
+ proto_parser.h | 2 +-
+ proto_text.c   | 2 +-
+ 4 files changed, 7 insertions(+), 8 deletions(-)
+
+diff --git a/proto_bin.c b/proto_bin.c
+index 66612f8..88e6619 100644
+--- a/proto_bin.c
++++ b/proto_bin.c
+@@ -1151,8 +1151,7 @@ static void process_bin_update(conn *c, char *extbuf) {
+         }
+         /* FIXME: losing c->cmd since it's translated below. refactor? */
+         LOGGER_LOG(c->thread->l, LOG_MUTATIONS, LOGGER_ITEM_STORE,
+-                NULL, status, 0, key, nkey, req->message.body.expiration,
+-                0, c->sfd);
++                NULL, status, 0, key, nkey, 0, 0, 0, c->sfd);
+ 
+         /* Avoid stale data persisting in cache because we failed alloc.
+          * Unacceptable for SET. Anywhere else too? */
+diff --git a/proto_parser.c b/proto_parser.c
+index 163cbf4..1f7ba88 100644
+--- a/proto_parser.c
++++ b/proto_parser.c
+@@ -794,7 +794,7 @@ item *process_update_cmd_start(LIBEVENT_THREAD *t, mcp_parser_t *pr, mc_resp *re
+             pthread_mutex_unlock(&t->stats.mutex);
+         }
+         LOGGER_LOG(t->l, LOG_MUTATIONS, LOGGER_ITEM_STORE,
+-                NULL, status, comm, key, nkey, 0, 0, t->cur_sfd);
++                NULL, status, comm, key, nkey, 0, 0, 0, t->cur_sfd);
+ 
+         /* Avoid stale data persisting in cache because we failed alloc.
+          * Unacceptable for SET. Anywhere else too? */
+@@ -1288,7 +1288,7 @@ error:
+ }
+ 
+ item *process_mset_cmd_start(LIBEVENT_THREAD *t, mcp_parser_t *pr, mc_resp *resp,
+-        uint64_t *cas_in, bool *has_cas_in, short *comm) {
++        uint64_t *cas_in, bool *has_cas_in, int *comm) {
+     char binkey[KEY_MAX_LENGTH]; // if we decode a binary key, put it here.
+     item *it;
+     *comm = NREAD_SET;
+@@ -1377,7 +1377,7 @@ item *process_mset_cmd_start(LIBEVENT_THREAD *t, mcp_parser_t *pr, mc_resp *resp
+         }
+         // FIXME: LOGGER_LOG specific to mset, include options.
+         LOGGER_LOG(t->l, LOG_MUTATIONS, LOGGER_ITEM_STORE,
+-                NULL, status, comm, key, nkey, 0, t->cur_sfd);
++                NULL, status, *comm, key, nkey, 0, 0, 0, t->cur_sfd);
+ 
+         /* Avoid stale data persisting in cache because we failed alloc. */
+         // NOTE: only if SET mode?
+@@ -1425,7 +1425,7 @@ error:
+ void process_mset_cmd(LIBEVENT_THREAD *t, mcp_parser_t *pr, mc_resp *resp) {
+     bool has_cas_in = false;
+     uint64_t cas_in = 0;
+-    short comm = 0;
++    int comm = 0;
+     item *it = process_mset_cmd_start(t, pr, resp, &cas_in, &has_cas_in, &comm);
+     char *errstr = "CLIENT_ERROR bad command line format";
+ 
+diff --git a/proto_parser.h b/proto_parser.h
+index b4e2c5b..cbf461c 100644
+--- a/proto_parser.h
++++ b/proto_parser.h
+@@ -114,7 +114,7 @@ void process_touch_cmd(LIBEVENT_THREAD *t, mcp_parser_t *pr, mc_resp *resp);
+ 
+ void process_mget_cmd(LIBEVENT_THREAD *t, mcp_parser_t *pr, mc_resp *resp, parser_storage_get_cb storage_cb);
+ item *process_mset_cmd_start(LIBEVENT_THREAD *t, mcp_parser_t *pr, mc_resp *resp,
+-        uint64_t *cas_in, bool *has_cas_in, short *comm);
++        uint64_t *cas_in, bool *has_cas_in, int *comm);
+ void process_mset_cmd(LIBEVENT_THREAD *t, mcp_parser_t *pr, mc_resp *resp);
+ void process_mdelete_cmd(LIBEVENT_THREAD *t, mcp_parser_t *pr, mc_resp *resp);
+ void process_marithmetic_cmd(LIBEVENT_THREAD *t, mcp_parser_t *pr, mc_resp *resp);
+diff --git a/proto_text.c b/proto_text.c
+index 3ca81f4..23bbb9c 100644
+--- a/proto_text.c
++++ b/proto_text.c
+@@ -690,7 +690,7 @@ static void process_meta_command(conn *c, mcp_parser_t *pr) {
+ static void process_mset_command(conn *c, mcp_parser_t *pr, mc_resp *resp) {
+     bool has_cas_in = false;
+     uint64_t cas_in = 0;
+-    short comm = 0;
++    int comm = 0;
+     item *it;
+     char *errstr = "CLIENT_ERROR bad command line format";
+     c->item = it = process_mset_cmd_start(c->thread, pr, resp, &cas_in, &has_cas_in, &comm);
diff --git a/meta-networking/recipes-support/memcached/memcached_1.6.45.bb b/meta-networking/recipes-support/memcached/memcached_1.6.45.bb
index 516b97def2..d3b9576bdc 100644
--- a/meta-networking/recipes-support/memcached/memcached_1.6.45.bb
+++ b/meta-networking/recipes-support/memcached/memcached_1.6.45.bb
@@ -19,7 +19,9 @@ RDEPENDS:${PN} += "perl perl-module-posix perl-module-autoloader \
     perl-module-tie-hash bash \
     "
 
-SRC_URI = "http://www.memcached.org/files/${BP}.tar.gz"
+SRC_URI = "http://www.memcached.org/files/${BP}.tar.gz \
+           file://CVE-2026-151645.patch \
+"
 SRC_URI[sha256sum] = "d362c64e6d8d5287153501eabf7c85b4a761432fbf53f5d7b085d0bb1653c1dd"
 
 CVE_STATUS[CVE-2022-26635] = "disputed: this is a problem of applications using php-memcached inproperly"
