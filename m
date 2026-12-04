Received: from aer-iport-2.cisco.com (aer-iport-2.cisco.com [173.38.203.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4420.1796376765084045632
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 01:32:45 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=VDtLUnio;
 spf=pass (domain: cisco.com, ip: 173.38.203.52, mailfrom: cvirendr@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=5387; q=dns/txt;
  s=iport01; t=1796376765; x=1797586365;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=GF8bm6CRmmXx1U0/cAOcZXwQoubhc68gpe2VG58Jttg=;
  b=VDtLUnioMWwItsCsu+QLdoIJXT0NlqFC+nJrzRzVmGzLH+22u7OVkj1q
   FZAqfPRads+37B1QOcSuaeg/PJgj6qWiL9MxhANZOU2mtf/vTgzAVs2tP
   pLl/MlkacSukPLYEKLqFm5TnyEoWYPEzCniyM2nTH2zO6hr5mSjZGSXBT
   xI5d9q8bcWMbpyk0ZqBgrj/hHKvku7TBef0NrPApbg629qiY1VHMjQyHN
   bojMUNKGXKDEIqW6P/VNX7sh7LQEk59KN7o0AnGZXLoReVOk37ffkJsL8
   Ix7sLNrWfEz8iITjuNH9AAxT5aHdfhMnbnCNuDd+DOolYbjNPOQPEkhWc
   A==;
X-CSE-ConnectionGUID: oqe8HEBURDKr/Zxp312X0Q==
X-CSE-MsgGUID: +lc+QIXXSl+rulBVhC8SQQ==
X-IPAS-Result: =?us-ascii?q?A0BcAgBNhxJr/9JK/pBaglmCV3VhQkkDlCmCIYEWimOSN?=
 =?us-ascii?q?IF+DwEBAQ9EDQQBAYQ/jmwCJjQJDgECBAMCAwEBAQEBAQEBAQEBAQoBAQUBA?=
 =?us-ascii?q?QECAQcFgQ4Thk8NkBIBLQsBcgMBAlojIYMCAYJ0AgERuBcbN4F5M4EBg2kCA?=
 =?us-ascii?q?z8BUNszAQsUAYE4hUKIJ10YAYR+Jxt9gRCBFYJ0doEFgVwBAQKIJASDLoFUG?=
 =?us-ascii?q?AZkjA8CgUiJVUiBHgNZLAFVEw0KCwcFgWgDNRIqFW4yHYEjOxeBBxsGBYEcg?=
 =?us-ascii?q?R6BEoEDW4ErJl4hgQaBdgKCUYIAAgFGQQ4HRVMJJUMSRyQiCBIJARMaLAqBG?=
 =?us-ascii?q?jU8CSY/FQxnCxoFYQgCDQxyORAwHCQvBRcmPBsHgQwnHRsXDgIoBhUhC4ELG?=
 =?us-ascii?q?gUHNBgNSBEsNxUZBD5uB5R6giN1BgEBPBw1ASuCLCKTA5AvgiGhEYQthHaHL?=
 =?us-ascii?q?5U7GjOFW6UYC5h9iRyEb4EXlT2Ea4FoPIFHCwdNIxU7gmcJShkPjjmCA4Fog?=
 =?us-ascii?q?X+CCIJJxxIkNQIJAy8BAQcCBw4DC4FokgABAQ?=
IronPort-Data: A9a23:CnMve6Lcl94+1uhhFE+RhpQlxSXFcZb7ZxGr2PjKsXjdYENShjICy
 GocXWHQa/aLM2D1LdBwaIm08hsAsZPWz4c3HAUd+CA2RRqmiyZq6fd1j6vUF3nPRiEWZBs/t
 63yUvGZcoZpCCea9k3wWlTYhSEU/bmSQbbhA/LzNCl0RAt1IA8skhsLd9QR2uaEuvDnRVnc0
 T/Oi5eHYgH8gWYoajt8B5+r8XuDgtyj4Fv0gXRmDRx7lAe2v2UYCpsZOZawIxPQKqFIHvS3T
 vr017qw+GXU5X8FUrtJRZ6iLyXm6paLVeS/oiI+t5qK23CulQRuukoPD8fwXG8M49m/c3+d/
 /0W3XC4YV9B0qQhA43xWTEAe811FfUuFLMqvRFTvOTLp3AqfUcAzN1pFUxmHaAyx9xbInsJx
 +wAc2lXXki60rfeLLKTEoGAh+wqIdOuOMYUvWttiGmIS/0nWpvEBa7N4Le03h9p2pwIR6uCI
 ZVFL2A2NHwsYDUXUrsTIJkgnf2lgHXlWzZZs1mS46Ew5gA/ySQvjOW8aIGPKrRmQ+0Wmk3bn
 0P2z1/9QQsHMPahyRHVyUuV07qncSTTHdh6+KeD3vlyjVuew2YeBBEbWR63rOe0jma6WslDM
 AoT4icooK04+UCnQ9W7WAe3yENopTYVVsAVF6gx7xuAj/KFpQ2YHWMDCDVGbbTKqfMLeNDj7
 XfR9/uBONClmOf9pa61nltMkQ6PBA==
IronPort-HdrOrdr: A9a23:Xg2Hv6uZlts5QopGwn6jkTbL7skDRtV00zEX/kB9WHVpm6uj5q
 KTdZsguyMc5Ax9ZJhCo6HiBEDjexLhHPdOiOF7V4tKNzOIhILHFu1fBPPZowHIKmnZ6vNX07
 tmfuxVDd39CkU/sOPBiTPIdurJBLK8gceVbSC09QYIcT1X
X-Talos-CUID: 9a23:lH0wZWNDMXp05O5DXzBqpG45MP0fXl7Hi0XAOxThU1YxcejA
X-Talos-MUID: 9a23:OcLmeAtlnfCzDPzzjM2nxzVpd/5J05SVDAMXjJEshcmvZRdJAmLI
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,78,1794873600"; 
   d="scan'208";a="64590328"
Received: from aer-l-core-09.cisco.com ([144.254.74.210])
  by aer-iport-2.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 04 Dec 2026 09:32:43 +0000
Received: from sjc-ads-22317.cisco.com (sjc-ads-22317.cisco.com [171.70.24.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-09.cisco.com (Postfix) with ESMTPS id BD9BE18000839
	for <openembedded-devel@lists.openembedded.org>; Fri,  4 Dec 2026 09:32:42 +0000 (GMT)
Received: by sjc-ads-22317.cisco.com (Postfix, from userid 1893823)
	id 5F51CCC1288; Fri,  4 Dec 2026 01:32:41 -0800 (PST)
From: "Virendrasinh Chauhan" <cvirendr@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][scarthgap][PATCH] rsyslog: fix CVE-2026-129837
Date: Fri,  4 Dec 2026 01:32:39 -0800
Message-ID: <20261204093239.4073066-1-cvirendr@cisco.com>
X-Mailer: git-send-email 2.44.1
MIME-Version: 1.0
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-22317.cisco.com [171.70.24.49];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 171.70.24.49, sjc-ads-22317.cisco.com
X-Outbound-Node: aer-l-core-09.cisco.com
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:48:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134030
Content-Type: text/plain; charset="utf-8"

This patch applies the upstream fix as referenced in [2], using the
commit shown in [1]. NVD details for this CVE are in [3].

[1] https://github.com/rsyslog/rsyslog/commit/59c3657b02ae81426220ec6dd504dff2b395ce6e
[2] https://github.com/rsyslog/rsyslog/security/advisories/GHSA-5pc2-f2v7-5w5p
[3] https://nvd.nist.gov/vuln/detail/CVE-2026-129837

Signed-off-by: Virendrasinh Chauhan <cvirendr@cisco.com>
---
 .../rsyslog/rsyslog/CVE-2026-129837.patch     | 109 ++++++++++++++++++
 .../rsyslog/rsyslog_8.2402.0.bb               |   1 +
 2 files changed, 110 insertions(+)
 create mode 100644 meta-oe/recipes-extended/rsyslog/rsyslog/CVE-2026-129837.patch

diff --git a/meta-oe/recipes-extended/rsyslog/rsyslog/CVE-2026-129837.patch b/meta-oe/recipes-extended/rsyslog/rsyslog/CVE-2026-129837.patch
new file mode 100644
index 000000000..bff228acc
--- /dev/null
+++ b/meta-oe/recipes-extended/rsyslog/rsyslog/CVE-2026-129837.patch
@@ -0,0 +1,109 @@
+From 59c3657b02ae81426220ec6dd504dff2b395ce6e Mon Sep 17 00:00:00 2001
+From: Rainer Gerhards <rgerhards@adiscon.com>
+Date: Sat, 14 Nov 2026 08:12:38 +0000
+Subject: [PATCH] Fix weekday formatting for low-year timestamps
+
+CVE: CVE-2026-129837
+Upstream-Status: Backport [https://github.com/rsyslog/rsyslog/commit/59c3657b02ae81426220ec6dd504dff2b395ce6e]
+
+Backport Changes:
+- Adapt test registration in tests/Makefile.am to the 8.2402.0
+  TESTS/TESTRUNS layout because it has no TESTS_DEFAULT list; the
+  regression test itself is unchanged.
+- Omit runtime/AGENTS.md because it contains contributor guidance and
+  does not affect runtime behavior.
+- Preserve datetime.c's target-version final newline; the upstream
+  newline-only change is not needed for the fix.
+
+Signed-off-by: Virendrasinh Chauhan <cvirendr@cisco.com>
+---
+ runtime/datetime.c                  |  1 +
+ tests/Makefile.am                   |  4 ++++
+ tests/timereported-weekday-range.sh | 36 +++++++++++++++++++++++++++++
+ 3 files changed, 41 insertions(+)
+ create mode 100755 tests/timereported-weekday-range.sh
+
+diff --git a/runtime/datetime.c b/runtime/datetime.c
+index 22dc7d0..1334808 100644
+--- a/runtime/datetime.c
++++ b/runtime/datetime.c
+@@ -1204,6 +1204,7 @@ int getWeekdayNbr(struct syslogTime *ts)
+ 	}
+ 	wday = ((36525*g)/100) + ((306*f)/10) + ts->day - 621049;
+ 	wday %= 7;
++    if (wday < 0) wday += 7;
+ 	return wday;
+ }
+ 
+diff --git a/tests/Makefile.am b/tests/Makefile.am
+index 70b0a60..6ebaeaf 100644
+--- a/tests/Makefile.am
++++ b/tests/Makefile.am
+@@ -1,4 +1,5 @@
+ TEST_EXTENSIONS=.sh
++TESTS_WEEKDAY_RANGE = timereported-weekday-range.sh
+ 
+ if ENABLE_TESTBENCH
+ 
+@@ -56,6 +57,7 @@ check_PROGRAMS += journal_print
+ endif
+ endif # if ENABLE_JOURNAL_TESTS
+ TESTS = $(TESTRUNS)
++TESTS += $(TESTS_WEEKDAY_RANGE)
+ 
+ if ENABLE_ELASTICSEARCH_TESTS_MINIMAL
+ TESTS +=  \
+@@ -3085,6 +3087,8 @@ EXTRA_DIST= \
+ 	omamqp1-basic.sh \
+ 	omamqp1-basic-vg.sh
+ 
++EXTRA_DIST += $(TESTS_WEEKDAY_RANGE)
++
+ ourtail_SOURCES = ourtail.c
+ msleep_SOURCES = msleep.c
+ omrelp_dflt_port_SOURCES = omrelp_dflt_port.c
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
+
diff --git a/meta-oe/recipes-extended/rsyslog/rsyslog_8.2402.0.bb b/meta-oe/recipes-extended/rsyslog/rsyslog_8.2402.0.bb
index 26cee77cb..91759ad55 100644
--- a/meta-oe/recipes-extended/rsyslog/rsyslog_8.2402.0.bb
+++ b/meta-oe/recipes-extended/rsyslog/rsyslog_8.2402.0.bb
@@ -27,6 +27,7 @@ SRC_URI = "https://www.rsyslog.com/files/download/rsyslog/${BPN}-${PV}.tar.gz \
            file://0001-tests-disable-the-check-for-inotify.patch \
            file://CVE-2026-19654.patch \
            file://CVE-2026-19654-regression.patch \
+           file://CVE-2026-129837.patch \
 "
 
 SRC_URI:append:libc-musl = " \
-- 
2.44.1

