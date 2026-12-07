Received: from aer-iport-4.cisco.com (aer-iport-4.cisco.com [173.38.203.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13871.1796641957959878239
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 03:12:38 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=DHX2jzpK;
 spf=pass (domain: cisco.com, ip: 173.38.203.54, mailfrom: cvirendr@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=5272; q=dns/txt;
  s=iport01; t=1796641958; x=1797851558;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=7G1kTxbWgfDXvNHn2f3KezKe7N0EElVErw4SQRFz7lc=;
  b=DHX2jzpKfsdHK27ww0r22cpz5lRkU8MIxrD/gpPOBX1wQYN1kXIN3e6m
   ixyjdTE9ENwIXN2xBlAOdF9XhUPLMOeoXtRhANW0SYaafvfgg5STjE0E0
   qXhHeSUUL/i6JF4gkSnoID00JTiW+XovpwSYYB77FrFNBhOe3J6cSgzpi
   5PCpqN+AEwQtG9nZJccwWW2Nktpa2lxVWQhZYiqxaF/wz3DLk5OuNeHF2
   q1q5/Oc+SgojfA7nluyPCZjjnidD2ca7/QhEIibSwbmoAtGS345mrmoA7
   5+vwtemwxOhLRVoQ29Ndeubxpl14FCdPjWSEWhJTSGVPzmvzN/RuZ4fOA
   w==;
X-CSE-ConnectionGUID: g0cNh7gGSAWbpG+JqfmFZQ==
X-CSE-MsgGUID: KyuwO3/2S/uSiN2EAlWtEQ==
X-IPAS-Result: =?us-ascii?q?A0BcAgBekxZr/9VK/pBaglmCV3VhQkkDlCmCIYEWimOSN?=
 =?us-ascii?q?IF+DwEBAQ9EDQQBAYQ/jmwCJjQJDgECBAMCAwEBAQEBAQEBAQEBAQoBAQUBA?=
 =?us-ascii?q?QECAQcFgQ4Thk8NkBIBLQsBcgMBAlojIYMCAYJ0AgERuU8bN4F5M4EBg2kCA?=
 =?us-ascii?q?z8BUNszAQsUAYE4hUKIJ10YAYR+Jxt9gRCBFYJ0doEFgVwBAQKIJASDLoFUG?=
 =?us-ascii?q?AZkjA8CgUiJckiBHgNZLAFVEw0KCwcFgWgDNRIqFW4yHYEjOxeBBxsGBYEcg?=
 =?us-ascii?q?R6BEoEDW4ErJl4hgQaBdgKCUYIAAgFGQQ4HRVMJJUMSRyQiCBIJARMaLAqBG?=
 =?us-ascii?q?jU8CSY/FQxnCxoFYQgCDQxyORAwHCQvBRcmPBsHgQwnHRsXDgIoBhUhC4ELG?=
 =?us-ascii?q?gUHZhgNSBEsNxUZBD5uB5UBGYIjdQYBPRw1ASuCLCKTAwmQJoIhgTWfXIQth?=
 =?us-ascii?q?HaHL5U7GjOEBIFXpRgLmH2CWYZDhG+BF5U9hGuBaDyBRwsHTSMVO4JnCUoZD?=
 =?us-ascii?q?445ggOBaIF/ggiCScgLJDUCCQMvAQEHAgcOAwuBaJIAAQE?=
IronPort-Data: A9a23:XkW8GKOxBiWR8+PvrR3ylsFynXyQoLVcMsEvi/4bfWQNrUorgT1Vn
 TdKDz2EO6yLZTOgf9x1a9yy8x8Pup/RzdFqTnM5pCpnJ55oRWUpJjg4wmPYZX76whjrFRo/h
 ykmQoCeap1yFjmM/ErF3oHJ9RFUzbuPSqf3FNnKMyVwQR4MYCo6gHqPocZh6mJTqYb/WVLlV
 e/a+ZWFZgb/g2Esawr41orawP9RlKWq0N8nlgRWicBj5Df2i3QTBZQDEqC9R1OQapVUBOOzW
 9HYx7i/+G7Dlz91Yj9yuu+mGqGiaue60Tmm0hK6aYD76vRxjnBaPpIACRYpQRw/ZwNlMDxG4
 I4lWZSYEW/FN0BX8QgXe0Ew/ypWZcWq9FJbSJSymZT78qHIT5fj6/o2B2c2YoI3wc9IC3lht
 t4BJjUjXCnW0opawJrjIgVtrs0uNozveYgYoHwllGufBvc9SpeFSKLPjTNa9G5s2oYUQKqYO
 JZfM2M0BPjDS0Un1lM/A4w/huquimPXeDxDo1XTrq0yi4TW5FItgeS3aIONEjCMbeZEg1m//
 SWcxCPkORA8bvG2zQWZ30v504cjmgu+Aur+DoaQ8eZnhlCWzGEfBBAaEFe2v/S9okq/QM5Eb
 UsM9ywjqKI/+ECmQp/6RRLQnZKflhcRQZ9UVuY98gzIk/CS6AeCDW9CRTlEADA7iPILqfUR/
 gfht7vU6fZH6dV5lVr1Gm+okA6P
IronPort-HdrOrdr: A9a23:Ytb1YKtsQ87ZlE52ibp3DJDq7skDRtV00zEX/kB9WHVpm6uj5q
 KTdZsguyMc5Ax9ZJhCo6HiBEDjexLhHPdOiOF7V4tKNzOIhILHFu1fBPPZowHIKmnZ6vNX07
 tmfuxVDd39CkU/sOPBiTPIdurJBLK8gceVbSC09QYIcT1X
X-Talos-CUID: 9a23:/Z1dGmCoZXhHPzz6EyY//2gURc8KSVTixm//YG2hB2NHeoTAHA==
X-Talos-MUID: =?us-ascii?q?9a23=3Atfk27g75njeTbjCh5jd7h0eyxoxL8rmxLxtKy65?=
 =?us-ascii?q?BpvKFE3ZdEjOikBmOF9o=3D?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,83,1794873600"; 
   d="scan'208";a="64942010"
Received: from aer-l-core-12.cisco.com ([144.254.74.213])
  by aer-iport-4.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 07 Dec 2026 11:12:35 +0000
Received: from sjc-ads-22317.cisco.com (sjc-ads-22317.cisco.com [171.70.24.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-12.cisco.com (Postfix) with ESMTPS id 8654F18000206
	for <openembedded-devel@lists.openembedded.org>; Mon,  7 Dec 2026 11:12:35 +0000 (GMT)
Received: by sjc-ads-22317.cisco.com (Postfix, from userid 1893823)
	id 24BBECC1288; Mon,  7 Dec 2026 03:12:34 -0800 (PST)
From: Virendrasinh Chauhan <cvirendr@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][wrynose][PATCH] rsyslog: fix CVE-2026-129837
Date: Mon,  7 Dec 2026 03:12:32 -0800
Message-ID: <20261207111232.2498049-1-cvirendr@cisco.com>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-22317.cisco.com [171.70.24.49];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 171.70.24.49, sjc-ads-22317.cisco.com
X-Outbound-Node: aer-l-core-12.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 11:12:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134196
Content-Type: text/plain; charset="utf-8"

This patch applies the upstream fix as referenced in [2], using the
commit shown in [1]. NVD details for this CVE are in [3].

[1] https://github.com/rsyslog/rsyslog/commit/59c3657b02ae81426220ec6dd504dff2b395ce6e
[2] https://github.com/rsyslog/rsyslog/security/advisories/GHSA-5pc2-f2v7-5w5p
[3] https://nvd.nist.gov/vuln/detail/CVE-2026-129837

Signed-off-by: Virendrasinh Chauhan <cvirendr@cisco.com>
---
 .../rsyslog/rsyslog/CVE-2026-129837.patch     | 96 +++++++++++++++++++
 .../rsyslog/rsyslog_8.2512.0.bb               |  1 +
 2 files changed, 97 insertions(+)
 create mode 100644 meta-oe/recipes-extended/rsyslog/rsyslog/CVE-2026-129837.patch

diff --git a/meta-oe/recipes-extended/rsyslog/rsyslog/CVE-2026-129837.patch b/meta-oe/recipes-extended/rsyslog/rsyslog/CVE-2026-129837.patch
new file mode 100644
index 0000000000..657fee432a
--- /dev/null
+++ b/meta-oe/recipes-extended/rsyslog/rsyslog/CVE-2026-129837.patch
@@ -0,0 +1,96 @@
+From 59c3657b02ae81426220ec6dd504dff2b395ce6e Mon Sep 17 00:00:00 2001
+From: Rainer Gerhards <rgerhards@adiscon.com>
+Date: Sat, 14 Nov 2026 08:12:38 +0000
+Subject: [PATCH] Fix weekday formatting for low-year timestamps
+
+CVE: CVE-2026-129837
+Upstream-Status: Backport [https://github.com/rsyslog/rsyslog/commit/59c3657b02ae81426220ec6dd504dff2b395ce6e]
+
+Backport Changes:
+- Adapt test registration in tests/Makefile.am to the 8.2512.0
+  ENABLE_DEFAULT_TESTS list after upstream hunks #1 and #2 failed at lines
+  1 and 15; also add the script to EXTRA_DIST so generated source archives
+  include it.
+- Omit the upstream documentation-only runtime/AGENTS.md update.
+- Preserve the target source file's existing final newline; the upstream
+  newline-only change is not needed for this backport.
+
+Signed-off-by: Virendrasinh Chauhan <cvirendr@cisco.com>
+---
+ runtime/datetime.c                  |  1 +
+ tests/Makefile.am                   |  2 +
+ tests/timereported-weekday-range.sh | 36 ++++++++++++++++++++++++++++++++++++
+ 3 files changed, 39 insertions(+)
+
+diff --git a/runtime/datetime.c b/runtime/datetime.c
+index 977e07b..4e985b7 100644
+--- a/runtime/datetime.c
++++ b/runtime/datetime.c
+@@ -1122,6 +1122,7 @@ int getWeekdayNbr(struct syslogTime *ts) {
+     }
+     wday = ((36525 * g) / 100) + ((306 * f) / 10) + ts->day - 621049;
+     wday %= 7;
++    if (wday < 0) wday += 7;
+     return wday;
+ }
+ 
+diff --git a/tests/Makefile.am b/tests/Makefile.am
+index 7468586..7a24e9479f687f25b8d5d1bf59c91fb5f34b2a36 100644
+--- a/tests/Makefile.am
++++ b/tests/Makefile.am
+@@ -178,6 +178,7 @@ TESTS +=  \
+ 	prop-programname.sh \
+ 	prop-programname-with-slashes.sh \
+ 	hostname-with-slash-pmrfc5424.sh \
++	timereported-weekday-range.sh \
+ 	hostname-with-slash-pmrfc3164.sh \
+ 	hostname-with-slash-dflt-invld.sh \
+ 	func-substring-invld-startpos.sh \
+@@ -3431,2 +3432,3 @@
+ #rscript_LDADD = $(RSRT_LIBS) $(ZLIB_LIBS) $(PTHREADS_LIBS) $(SOL_LIBS)
+ #rscript_LDFLAGS = -export-dynamic
++EXTRA_DIST += timereported-weekday-range.sh
+diff --git a/tests/timereported-weekday-range.sh b/tests/timereported-weekday-range.sh
+new file mode 100755
+index 0000000..c8a45ef
+--- /dev/null
++++ b/tests/timereported-weekday-range.sh
+@@ -0,0 +1,36 @@
++#!/bin/bash
++# SPDX-License-Identifier: Apache-2.0
++# Regression for low-year RFC5424 timestamps reaching weekday formatters.
++# A negative C remainder previously indexed before wdayNames/one_digit and
++# could crash rsyslogd. Exact formatted output and processing of later valid
++# messages are the oracle.
++# shellcheck disable=SC1091,SC2086
++. ${srcdir:=.}/diag.sh init
++export NUMMESSAGES=6
++export QUEUE_EMPTY_CHECK_FUNC=wait_file_lines
++generate_conf
++add_conf '
++template(name="weekday" type="string"
++         string="%msg%:%timereported:::date-wdayname%/%timereported:::date-wday%\n")
++:msg, contains, "case:" action(type="omfile" template="weekday"
++                              file="'$RSYSLOG_OUT_LOG'")
++'
++startup
++injectmsg_literal "<165>1 0001-01-02T00:00:00Z h a - - - case:low2"
++injectmsg_literal "<165>1 0001-01-06T00:00:00Z h a - - - case:low6"
++injectmsg_literal "<165>1 0001-01-07T00:00:00Z h a - - - case:low7"
++injectmsg_literal "<165>1 1970-01-01T00:00:00Z h a - - - case:epoch"
++injectmsg_literal "<165>1 2026-11-13T00:00:00Z h a - - - case:current"
++injectmsg_literal "<165>1 2024-02-29T00:00:00Z h a - - - case:leap"
++shutdown_when_empty
++wait_shutdown
++LC_ALL=C sort "$RSYSLOG_OUT_LOG" > "$RSYSLOG_DYNNAME.sorted"
++mv "$RSYSLOG_DYNNAME.sorted" "$RSYSLOG_OUT_LOG"
++export EXPECTED="case:current:Fri/5
++case:epoch:Thu/4
++case:leap:Thu/4
++case:low2:Mon/1
++case:low6:Fri/5
++case:low7:Sat/6"
++cmp_exact
++exit_test
+-- 
+2.39.5
diff --git a/meta-oe/recipes-extended/rsyslog/rsyslog_8.2512.0.bb b/meta-oe/recipes-extended/rsyslog/rsyslog_8.2512.0.bb
index 23fa7b7146..75a8657b9c 100644
--- a/meta-oe/recipes-extended/rsyslog/rsyslog_8.2512.0.bb
+++ b/meta-oe/recipes-extended/rsyslog/rsyslog_8.2512.0.bb
@@ -29,6 +29,7 @@ SRC_URI = "https://www.rsyslog.com/files/download/rsyslog/${BPN}-${PV}.tar.gz \
            file://CVE-2026-19654-regression.patch \
            file://CVE-2026-55556.patch \
            file://CVE-2026-61548.patch \
+           file://CVE-2026-129837.patch \
 "
 
 SRC_URI:append:libc-musl = " \
-- 
2.53.0

