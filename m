Received: from rcdn-iport-3.cisco.com (rcdn-iport-3.cisco.com [173.37.86.74])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6121.1798012271276843699
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 23:51:11 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=En7A7QUe;
 spf=pass (domain: cisco.com, ip: 173.37.86.74, mailfrom: cvirendr@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=15278; q=dns/txt;
  s=iport01; t=1798012271; x=1799221871;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=tmBd5paGSYbnvOzapxVMSgsBpYPnVyJE25IcW0bnnX4=;
  b=En7A7QUeqx0ASR3OpGv2I3Rgr+PjgXdNOGGMKybJI89LEvN1fqNqO5ee
   e4WSG+bS/DcX2zMaFrlv+pV0cFvwf2enXmabIUd7h14hAFLlleRM3veDf
   LL9fbpH8/0KOFp3WOf2M8wYky+OXgkZ744wD7P9mopG4nptTZkBSXoeVU
   bb/dSNgrqqwQ8pdDH5dmAI+FpzhsC3G1SYASlSsr1vWYTJ3r56W9xiKS1
   1+GJz0UskBAYM8MIFpg+a87G2WqG3SriL4o+L7DDPSRLnQH+RP6hlTOqR
   v+8lFmEiXRgWvkWwFPMio1FqRe55dInWLvMsqUL2g2c0ccQYY2niD/j3A
   g==;
X-CSE-ConnectionGUID: TQ2ZAoV9QTex45N/EblKXw==
X-CSE-MsgGUID: uiU2XFN0RrGEnyswNkqWqQ==
X-IPAS-Result: =?us-ascii?q?A0BeAgBXfCtr/5D/Ja1aglmCGD91YUJJlCyBNWwDgROKY?=
 =?us-ascii?q?5IzFIFqCwEBAQ83DQQBAYQ/RgKOKAImNAkOAQIGBQEBAQEBCgEBBQEBAQIBB?=
 =?us-ascii?q?wWBDhOGTw2QEgECAQMnCwEYAT0cAwECLysjCBmCKlgBgnQCARG8X4F5M4EBg?=
 =?us-ascii?q?ykBPwJDUNs0AQsUAYE4hUKIKl0YAYUAJxt9gRCBFYJ0doEFgVwCAhiBLIZgB?=
 =?us-ascii?q?IMugVSNCgKBRYosSIEeA1ksAVUTDQoLBwWBaAM1EioVbjIdgSM7F4EHGwYFg?=
 =?us-ascii?q?RyBHoESgQNbgSsmXiGBBoF1AoJQggACAUZBDgdFUwklQxJHJCIIEgkBExosC?=
 =?us-ascii?q?oEaNTwJJj8VDGcLGgVgCAINDHE5EDAcJC8FFyY8GweBDCccGhYOAiUGEx8Lg?=
 =?us-ascii?q?QIYBQdmBxUnKCINSBEsFCMVGQQ+bgeVVIJKWD0+EwEqASKBKxcHKGeSYAcKE?=
 =?us-ascii?q?5IjgTWfXIQthHaHMJU8GjOEBJQaklULmH2OC5VARVCEa4FoPIFZTSMVgyIJS?=
 =?us-ascii?q?hkPji8KC4NghRPDBSQ1AgkyAQEHAgcOAwuBaJIAAQE?=
IronPort-Data: A9a23:l6Lucqm1c6ljjJKpubk5o+3o5gzRJ0RdPkR7XQ2eYbSJt1+Wr1Gzt
 xJND2HXOaqPYDHwf9B+at+0oBhUuZfXmtRrQFM4/3wwHltH+JHPbTi7wugcHM8zwunrFh8PA
 xA2M4GYRCwMZiaC4Errav6x9yQUOZigHtLUEPTDNj16WThqQSIgjQMLs+Mii+aEu/Dha++2k
 Y20+Zy31GONgWYubDtOsfnb8XuDgdyr0N8mlg1mDRx0lAe2e0k9VPo3Oay3Jn3kdYhYdsbSb
 /rD1ryw4lTC9B4rDN6/+p6jGqHdauePVeQmoiM+t5mK2nCulARrukoIHKZ0hXNsttm8t4sZJ
 OOhGnCHYVxB0qXkwIzxWvTDes10FfUuFLTveRBTvSEPpqHLWyOE/hlgMK05FbEhoNReBl8fz
 MAVOGxQSFeujeaV8K3uH4GAhux7RCXqFJkUtnclyXTSCuwrBMicBa7L/tRfmjw3g6iiH96HO
 JFfMmUpNkmdJUQTZj/7C7pm9AusrnLhcidVrl6PjaE2+GPUigd21dABNfKIJ43RHZsLxxvwS
 mTu4mXEWCE0EoSl0xWo9GO3mcnMhBziYddHfFG/3rsw6LGJ/UQUEBAQWF6xrPW1h0L7V99BJ
 kg8/is1sbN081SmSNT4VRC0rHOI+BkGVLJt//YS8gqBzO/Qpg2eHGVBFmEHY909v8hwTjsvv
 rOUo+7U6fVUmOX9YRqgGn289Fte5QB9wbc+WBI5
IronPort-HdrOrdr: A9a23:0Nb1nq8+T9gF5QWRdYhuk+D0I+orL9Y04lQ7vn2ZLiYlFvBw+P
 rBoB1273LJYXMqKRIdcLO7Scy9qBHnlKKdiLN5VdzJYOClghrLEGgI1+TfKlPbdxEWjtQ86Y
 5QN45jFdb3EV92yez+4AW+DpIc5ePvytHOuQ8bpE0dND2DrMpbnmFENjo=
X-Talos-CUID: =?us-ascii?q?9a23=3AY8k4tmkqV1Ss9I2/mgGGpMf8ZG3XOUHklkX5JHH?=
 =?us-ascii?q?pMFpkWOHIbxi98qdHo9U7zg=3D=3D?=
X-Talos-MUID: 9a23:0IZjiAbwm/B7HeBTqj7R3gFMEp9S+YuDDlEWjrMFovadDHkl
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,122,1794873600"; 
   d="scan'208";a="559306615"
Received: from rcdn-l-core-07.cisco.com ([173.37.255.144])
  by rcdn-iport-3.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 23 Dec 2026 07:51:10 +0000
Received: from sjc-ads-22317.cisco.com (sjc-ads-22317.cisco.com [171.70.24.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-07.cisco.com (Postfix) with ESMTPS id 126C718000236
	for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 07:51:10 +0000 (GMT)
Received: by sjc-ads-22317.cisco.com (Postfix, from userid 1893823)
	id A986ACC128A; Tue, 22 Dec 2026 23:51:09 -0800 (PST)
From: Virendrasinh Chauhan <cvirendr@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [Internal Review][meta-oe][wrynose][PATCH 3/7] nginx: fix CVE-2026-141128
Date: Tue, 22 Dec 2026 23:51:00 -0800
Message-ID: <20261223075108.1415446-3-cvirendr@cisco.com>
X-Mailer: git-send-email 2.44.1
In-Reply-To: <20261223075108.1415446-1-cvirendr@cisco.com>
References: <20261223075108.1415446-1-cvirendr@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-22317.cisco.com [171.70.24.49];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 171.70.24.49, sjc-ads-22317.cisco.com
X-Outbound-Node: rcdn-l-core-07.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 07:51:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134949
Content-Type: text/plain; charset="utf-8"

Backport the TLS event handler fix for keepalive connections.
Refresh context while retaining all upstream source changes.

[1] https://github.com/nginx/nginx/commit/3a78ba90e97649d54014a21a997ffe86a268d6ee
[2] https://www.cve.org/CVERecord?id=CVE-2026-141128

Signed-off-by: Virendrasinh Chauhan <cvirendr@cisco.com>
---
 .../nginx/files/CVE-2026-141128.patch         | 506 ++++++++++++++++++
 .../recipes-httpd/nginx/nginx_1.28.3.bb       |   1 +
 .../recipes-httpd/nginx/nginx_1.29.7.bb       |   1 +
 3 files changed, 508 insertions(+)
 create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-141128.patch

diff --git a/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141128.patch b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141128.patch
new file mode 100644
index 0000000000..b4807c47d7
--- /dev/null
+++ b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-141128.patch
@@ -0,0 +1,506 @@
+From 3a78ba90e97649d54014a21a997ffe86a268d6ee Mon Sep 17 00:00:00 2001
+From: Roman Arutyunyan <arut@nginx.com>
+Date: Fri, 13 Nov 2026 15:58:37+0000
+Subject: [PATCH] SSL: fixed handling of event handlers overwritten by the application
+
+On SSL_ERROR_WANT_WRITE from SSL_read(), ngx_ssl_handle_recv() saves
+c->write->handler and installs ngx_ssl_write_handler.  The saved handler
+is restored once SSL_read() no longer needs to write.  The application,
+however, can replace c->write->handler while it is substituted, notably
+on the transition to HTTP keepalive.
+
+Previously, restoring the saved handler could reinstate a handler that
+no longer matched the connection.  A request finishing with a pending
+WANT_WRITE left the saved handler pointing at ngx_http_request_handler,
+while ngx_http_set_keepalive() had already changed c->data from
+ngx_http_request_t to ngx_http_connection_t and installed
+ngx_http_empty_handler.  Restoring ngx_http_request_handler then
+dereferenced c->data as the wrong type and crashed the worker process.
+Now the saved handler is restored only if the current handler is still
+ngx_ssl_write_handler.
+
+Previously, the handler was also substituted only if no handler was
+saved yet.  Once the application had replaced c->write->handler, the
+substitute was not reinstalled, and a write event no longer resumed
+SSL.  Now the handler is substituted whenever it is not already
+ngx_ssl_write_handler.
+
+The same applies to the saved read handler.
+
+CVE: CVE-2026-141128
+Upstream-Status: Backport [https://github.com/nginx/nginx/commit/3a78ba90e97649d54014a21a997ffe86a268d6ee]
+
+Backport Changes:
+- Refresh context for the repeated SSL handler blocks. The
+  unmodified patch failed four hunks on both Wrynose versions.
+  All upstream added and removed source lines are retained.
+
+(cherry picked from commit 3a78ba90e97649d54014a21a997ffe86a268d6ee)
+Signed-off-by: Virendrasinh Chauhan <cvirendr@cisco.com>
+---
+ src/event/ngx_event_openssl.c | 48 ++++++++++++++++++++++++++++++++------------
+
+diff --git a/src/event/ngx_event_openssl.c b/src/event/ngx_event_openssl.c
+index defffa5..316558a 100644
+--- a/src/event/ngx_event_openssl.c
++++ b/src/event/ngx_event_openssl.c
+@@ -2449,91 +2449,97 @@ ngx_ssl_handle_recv(ngx_connection_t *c, int n)
+             ngx_ssl_error(NGX_LOG_DEBUG, c->log, 0,
+                           "ignoring stale global SSL error");
+         }
+
+         ERR_clear_error();
+
+         c->ssl->no_wait_shutdown = 1;
+         c->ssl->no_send_shutdown = 1;
+
+         return NGX_ERROR;
+     }
+
+ #endif
+
+     if (n > 0) {
+
+         if (c->ssl->saved_write_handler) {
+
+-            c->write->handler = c->ssl->saved_write_handler;
++            if (c->write->handler == ngx_ssl_write_handler) {
++                c->write->handler = c->ssl->saved_write_handler;
++            }
++
+             c->ssl->saved_write_handler = NULL;
+             c->write->ready = 1;
+
+             if (ngx_handle_write_event(c->write, 0) != NGX_OK) {
+                 return NGX_ERROR;
+             }
+
+             ngx_post_event(c->write, &ngx_posted_events);
+         }
+
+         return NGX_OK;
+     }
+
+     sslerr = SSL_get_error(c->ssl->connection, n);
+
+     err = (sslerr == SSL_ERROR_SYSCALL) ? ngx_errno : 0;
+
+     ngx_log_debug1(NGX_LOG_DEBUG_EVENT, c->log, 0, "SSL_get_error: %d", sslerr);
+
+     if (sslerr == SSL_ERROR_WANT_READ) {
+
+         if (c->ssl->saved_write_handler) {
+
+-            c->write->handler = c->ssl->saved_write_handler;
++            if (c->write->handler == ngx_ssl_write_handler) {
++                c->write->handler = c->ssl->saved_write_handler;
++            }
++
+             c->ssl->saved_write_handler = NULL;
+             c->write->ready = 1;
+
+             if (ngx_handle_write_event(c->write, 0) != NGX_OK) {
+                 return NGX_ERROR;
+             }
+
+             ngx_post_event(c->write, &ngx_posted_events);
+         }
+
+         c->read->ready = 0;
+         return NGX_AGAIN;
+     }
+
+     if (sslerr == SSL_ERROR_WANT_WRITE) {
+
+         ngx_log_debug0(NGX_LOG_DEBUG_EVENT, c->log, 0,
+                        "SSL_read: want write");
+
+         c->write->ready = 0;
+
+         if (ngx_handle_write_event(c->write, 0) != NGX_OK) {
+             return NGX_ERROR;
+         }
+
+         /*
+          * we do not set the timer because there is already the read event timer
+          */
+
+-        if (c->ssl->saved_write_handler == NULL) {
++        if (c->write->handler != ngx_ssl_write_handler) {
+             c->ssl->saved_write_handler = c->write->handler;
+             c->write->handler = ngx_ssl_write_handler;
+         }
+
+         return NGX_AGAIN;
+     }
+
+     c->ssl->no_wait_shutdown = 1;
+     c->ssl->no_send_shutdown = 1;
+
+     if (sslerr == SSL_ERROR_ZERO_RETURN || ERR_peek_error() == 0) {
+         ngx_log_debug0(NGX_LOG_DEBUG_EVENT, c->log, 0,
+                        "peer shutdown SSL cleanly");
+         return NGX_DONE;
+     }
+
+     ngx_ssl_connection_error(c, sslerr, err, "SSL_read() failed");
+
+@@ -2759,37 +2765,40 @@ ngx_ssl_write(ngx_connection_t *c, u_char *data, size_t size)
+ #ifdef SSL_READ_EARLY_DATA_SUCCESS
+     if (c->ssl->in_early) {
+         return ngx_ssl_write_early(c, data, size);
+     }
+ #endif
+
+     ngx_ssl_clear_error(c->log);
+
+     ngx_log_debug1(NGX_LOG_DEBUG_EVENT, c->log, 0, "SSL to write: %uz", size);
+
+     n = SSL_write(c->ssl->connection, data, size);
+
+     ngx_log_debug1(NGX_LOG_DEBUG_EVENT, c->log, 0, "SSL_write: %d", n);
+
+     if (n > 0) {
+
+         if (c->ssl->saved_read_handler) {
+
+-            c->read->handler = c->ssl->saved_read_handler;
++            if (c->read->handler == ngx_ssl_read_handler) {
++                c->read->handler = c->ssl->saved_read_handler;
++            }
++
+             c->ssl->saved_read_handler = NULL;
+             c->read->ready = 1;
+
+             if (ngx_handle_read_event(c->read, 0) != NGX_OK) {
+                 return NGX_ERROR;
+             }
+
+             ngx_post_event(c->read, &ngx_posted_events);
+         }
+
+         c->sent += n;
+
+         return n;
+     }
+
+     sslerr = SSL_get_error(c->ssl->connection, n);
+
+     if (sslerr == SSL_ERROR_ZERO_RETURN) {
+@@ -2797,68 +2806,71 @@ ngx_ssl_write(ngx_connection_t *c, u_char *data, size_t size)
+         /*
+          * OpenSSL 1.1.1 fails to return SSL_ERROR_SYSCALL if an error
+          * happens during SSL_write() after close_notify alert from the
+          * peer, and returns SSL_ERROR_ZERO_RETURN instead,
+          * https://git.openssl.org/?p=openssl.git;a=commitdiff;h=8051ab2
+          */
+
+         sslerr = SSL_ERROR_SYSCALL;
+     }
+
+     err = (sslerr == SSL_ERROR_SYSCALL) ? ngx_errno : 0;
+
+     ngx_log_debug1(NGX_LOG_DEBUG_EVENT, c->log, 0, "SSL_get_error: %d", sslerr);
+
+     if (sslerr == SSL_ERROR_WANT_WRITE) {
+
+         if (c->ssl->saved_read_handler) {
+
+-            c->read->handler = c->ssl->saved_read_handler;
++            if (c->read->handler == ngx_ssl_read_handler) {
++                c->read->handler = c->ssl->saved_read_handler;
++            }
++
+             c->ssl->saved_read_handler = NULL;
+             c->read->ready = 1;
+
+             if (ngx_handle_read_event(c->read, 0) != NGX_OK) {
+                 return NGX_ERROR;
+             }
+
+             ngx_post_event(c->read, &ngx_posted_events);
+         }
+
+         c->write->ready = 0;
+         return NGX_AGAIN;
+     }
+
+     if (sslerr == SSL_ERROR_WANT_READ) {
+
+         ngx_log_debug0(NGX_LOG_DEBUG_EVENT, c->log, 0,
+                        "SSL_write: want read");
+
+         c->read->ready = 0;
+
+         if (ngx_handle_read_event(c->read, 0) != NGX_OK) {
+             return NGX_ERROR;
+         }
+
+         /*
+          * we do not set the timer because there is already
+          * the write event timer
+          */
+
+-        if (c->ssl->saved_read_handler == NULL) {
++        if (c->read->handler != ngx_ssl_read_handler) {
+             c->ssl->saved_read_handler = c->read->handler;
+             c->read->handler = ngx_ssl_read_handler;
+         }
+
+         return NGX_AGAIN;
+     }
+
+     c->ssl->no_wait_shutdown = 1;
+     c->ssl->no_send_shutdown = 1;
+     c->write->error = 1;
+
+     ngx_ssl_connection_error(c, sslerr, err, "SSL_write() failed");
+
+     return NGX_ERROR;
+ }
+
+
+ #ifdef SSL_READ_EARLY_DATA_SUCCESS
+@@ -2870,71 +2882,77 @@ ngx_ssl_write_early(ngx_connection_t *c, u_char *data, size_t size)
+     size_t     written;
+     ngx_err_t  err;
+
+     ngx_ssl_clear_error(c->log);
+
+     ngx_log_debug1(NGX_LOG_DEBUG_EVENT, c->log, 0, "SSL to write: %uz", size);
+
+     written = 0;
+
+     n = SSL_write_early_data(c->ssl->connection, data, size, &written);
+
+     ngx_log_debug2(NGX_LOG_DEBUG_EVENT, c->log, 0,
+                    "SSL_write_early_data: %d, %uz", n, written);
+
+     if (n > 0) {
+
+         if (c->ssl->saved_read_handler) {
+
+-            c->read->handler = c->ssl->saved_read_handler;
++            if (c->read->handler == ngx_ssl_read_handler) {
++                c->read->handler = c->ssl->saved_read_handler;
++            }
++
+             c->ssl->saved_read_handler = NULL;
+             c->read->ready = 1;
+
+             if (ngx_handle_read_event(c->read, 0) != NGX_OK) {
+                 return NGX_ERROR;
+             }
+
+             ngx_post_event(c->read, &ngx_posted_events);
+         }
+
+         if (c->ssl->write_blocked) {
+             c->ssl->write_blocked = 0;
+             ngx_post_event(c->read, &ngx_posted_events);
+         }
+
+         c->sent += written;
+
+         return written;
+     }
+
+     sslerr = SSL_get_error(c->ssl->connection, n);
+
+     err = (sslerr == SSL_ERROR_SYSCALL) ? ngx_errno : 0;
+
+     ngx_log_debug1(NGX_LOG_DEBUG_EVENT, c->log, 0, "SSL_get_error: %d", sslerr);
+
+     if (sslerr == SSL_ERROR_WANT_WRITE) {
+
+         ngx_log_debug0(NGX_LOG_DEBUG_EVENT, c->log, 0,
+                        "SSL_write_early_data: want write");
+
+         if (c->ssl->saved_read_handler) {
+
+-            c->read->handler = c->ssl->saved_read_handler;
++            if (c->read->handler == ngx_ssl_read_handler) {
++                c->read->handler = c->ssl->saved_read_handler;
++            }
++
+             c->ssl->saved_read_handler = NULL;
+             c->read->ready = 1;
+
+             if (ngx_handle_read_event(c->read, 0) != NGX_OK) {
+                 return NGX_ERROR;
+             }
+
+             ngx_post_event(c->read, &ngx_posted_events);
+         }
+
+         /*
+          * OpenSSL 1.1.1a fails to handle SSL_read_early_data()
+          * if an SSL_write_early_data() call blocked on writing,
+          * see https://github.com/openssl/openssl/issues/7757
+          */
+
+         c->ssl->write_blocked = 1;
+
+@@ -2943,37 +2961,37 @@ ngx_ssl_write_early(ngx_connection_t *c, u_char *data, size_t size)
+     }
+
+     if (sslerr == SSL_ERROR_WANT_READ) {
+
+         ngx_log_debug0(NGX_LOG_DEBUG_EVENT, c->log, 0,
+                        "SSL_write_early_data: want read");
+
+         c->read->ready = 0;
+
+         if (ngx_handle_read_event(c->read, 0) != NGX_OK) {
+             return NGX_ERROR;
+         }
+
+         /*
+          * we do not set the timer because there is already
+          * the write event timer
+          */
+
+-        if (c->ssl->saved_read_handler == NULL) {
++        if (c->read->handler != ngx_ssl_read_handler) {
+             c->ssl->saved_read_handler = c->read->handler;
+             c->read->handler = ngx_ssl_read_handler;
+         }
+
+         return NGX_AGAIN;
+     }
+
+     c->ssl->no_wait_shutdown = 1;
+     c->ssl->no_send_shutdown = 1;
+     c->write->error = 1;
+
+     ngx_ssl_connection_error(c, sslerr, err, "SSL_write_early_data() failed");
+
+     return NGX_ERROR;
+ }
+
+ #endif
+
+@@ -3001,37 +3019,40 @@ ngx_ssl_sendfile(ngx_connection_t *c, ngx_buf_t *file, size_t size)
+
+     if (file->file->directio) {
+         flags |= SF_NOCACHE;
+     }
+
+ #else
+     flags = 0;
+ #endif
+
+     n = SSL_sendfile(c->ssl->connection, file->file->fd, file->file_pos,
+                      size, flags);
+
+     ngx_log_debug1(NGX_LOG_DEBUG_EVENT, c->log, 0, "SSL_sendfile: %z", n);
+
+     if (n > 0) {
+
+         if (c->ssl->saved_read_handler) {
+
+-            c->read->handler = c->ssl->saved_read_handler;
++            if (c->read->handler == ngx_ssl_read_handler) {
++                c->read->handler = c->ssl->saved_read_handler;
++            }
++
+             c->ssl->saved_read_handler = NULL;
+             c->read->ready = 1;
+
+             if (ngx_handle_read_event(c->read, 0) != NGX_OK) {
+                 return NGX_ERROR;
+             }
+
+             ngx_post_event(c->read, &ngx_posted_events);
+         }
+
+ #if (NGX_HAVE_SENDFILE_NODISKIO)
+         c->busy_count = 0;
+ #endif
+
+         c->sent += n;
+
+         return n;
+     }
+@@ -3069,37 +3090,40 @@ ngx_ssl_sendfile(ngx_connection_t *c, ngx_buf_t *file, size_t size)
+     {
+         /*
+          * OpenSSL fails to return SSL_ERROR_SYSCALL if an error
+          * happens in sendfile(), and returns SSL_ERROR_SSL with
+          * SSL_R_UNINITIALIZED reason instead
+          */
+
+         sslerr = SSL_ERROR_SYSCALL;
+     }
+
+     err = (sslerr == SSL_ERROR_SYSCALL) ? ngx_errno : 0;
+
+     ngx_log_debug1(NGX_LOG_DEBUG_EVENT, c->log, 0, "SSL_get_error: %d", sslerr);
+
+     if (sslerr == SSL_ERROR_WANT_WRITE) {
+
+         if (c->ssl->saved_read_handler) {
+
+-            c->read->handler = c->ssl->saved_read_handler;
++            if (c->read->handler == ngx_ssl_read_handler) {
++                c->read->handler = c->ssl->saved_read_handler;
++            }
++
+             c->ssl->saved_read_handler = NULL;
+             c->read->ready = 1;
+
+             if (ngx_handle_read_event(c->read, 0) != NGX_OK) {
+                 return NGX_ERROR;
+             }
+
+             ngx_post_event(c->read, &ngx_posted_events);
+         }
+
+ #if (NGX_HAVE_SENDFILE_NODISKIO)
+
+         if (ngx_errno == EBUSY) {
+             c->busy_count++;
+
+             ngx_log_debug1(NGX_LOG_DEBUG_EVENT, c->log, 0,
+                            "SSL_sendfile() busy, count:%d", c->busy_count);
+
+@@ -3117,37 +3141,37 @@ ngx_ssl_sendfile(ngx_connection_t *c, ngx_buf_t *file, size_t size)
+     }
+
+     if (sslerr == SSL_ERROR_WANT_READ) {
+
+         ngx_log_debug0(NGX_LOG_DEBUG_EVENT, c->log, 0,
+                        "SSL_sendfile: want read");
+
+         c->read->ready = 0;
+
+         if (ngx_handle_read_event(c->read, 0) != NGX_OK) {
+             return NGX_ERROR;
+         }
+
+         /*
+          * we do not set the timer because there is already
+          * the write event timer
+          */
+
+-        if (c->ssl->saved_read_handler == NULL) {
++        if (c->read->handler != ngx_ssl_read_handler) {
+             c->ssl->saved_read_handler = c->read->handler;
+             c->read->handler = ngx_ssl_read_handler;
+         }
+
+         return NGX_AGAIN;
+     }
+
+     c->ssl->no_wait_shutdown = 1;
+     c->ssl->no_send_shutdown = 1;
+     c->write->error = 1;
+
+     ngx_ssl_connection_error(c, sslerr, err, "SSL_sendfile() failed");
+
+ #else
+     ngx_log_error(NGX_LOG_ALERT, c->log, 0,
+                   "SSL_sendfile() not available");
+ #endif
+
+--
diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb b/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb
index 7a0626846e..900865210e 100644
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.28.3.bb
@@ -38,6 +38,7 @@ SRC_URI:append = " \
     file://CVE-2026-132779_p1.patch \
     file://CVE-2026-132779_p2.patch \
     file://CVE-2026-137663.patch \
+    file://CVE-2026-141128.patch \
 "
 
 LIC_FILES_CHKSUM = "file://LICENSE;md5=3dc49537b08b14c8b66ad247bb4c4593"
diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb b/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb
index 1c85747f57..49b41be087 100644
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.29.7.bb
@@ -38,6 +38,7 @@ SRC_URI:append = " \
     file://CVE-2026-132779_p1.patch \
     file://CVE-2026-132779_p2.patch \
     file://CVE-2026-137663.patch \
+    file://CVE-2026-141128.patch \
 "
 
 # 1.28.x branch is the current stable branch, the recommended default
-- 
2.44.1

