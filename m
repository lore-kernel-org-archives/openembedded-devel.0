Received: from aer-iport-8.cisco.com (aer-iport-8.cisco.com [173.38.203.70])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6870.1796387381540419000
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 04:29:42 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=LLdlZubS;
 spf=pass (domain: cisco.com, ip: 173.38.203.70, mailfrom: yurade@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=6291; q=dns/txt;
  s=iport01; t=1796387381; x=1797596981;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=wAU6dMGOMYAz+HPx8/GpmtKaOnhNLXklbBqnDs6PXks=;
  b=LLdlZubSJgTpxdystYovjYYvHSjhKirnjZvUEyoqs4umCyXqjXoVa6Qz
   3aU8CrWyGtoxkazh7RwH757DGdd+klSHjvAh2JC5q2IgNytOagcvFxhiw
   DzfIcMYy9aoieRtLMe/q35UXXw/J5zsjt27Fw7q9C4rXZkzTir5BX6TdA
   jU6/iCRSORMTSsEiNPwewNb5q0GDGvyS3bB7ePRwt1AbsU3ZX3HjEvbmx
   kE0whunZLb8ll3jFUncMig8f/QecuYveWAOYirJQXtTCeEGtFOlaXbIEa
   b3Z/MeE5MJfXIecCrPioYKx8cv7W4ZHMVIOS8Dh4MFjQ7wLF9Og/4YmD3
   Q==;
X-CSE-ConnectionGUID: xUGglYhcQ0y8NZ1xCrD7Yw==
X-CSE-MsgGUID: GG82sGQOQC29QgkeAn9l5g==
X-IPAS-Result: =?us-ascii?q?A0DJAgBhsRJr/9NK/pBRCYJZgld1YENJlCyCIYEWilOSR?=
 =?us-ascii?q?BSBag8BAQEPRA0EAQGEP45sAiY1CA4BAgQDAgMBAQEBAQEBAQEBAQEKAQEFA?=
 =?us-ascii?q?QEBAgEHBYEOE4ZPDZASATgBGAFZAwECFjkLIyGDAgGCOgM3AxG4V4IsgQGDK?=
 =?us-ascii?q?QE/AkNQ2EwNcoFoAQsUAYE4hUKDAIUnXRgBRIQ6JxuBSUSBFYJ0doEFgRpCA?=
 =?us-ascii?q?QGBGRtrhgcEgy6BVH0FjA8CgUiJVUiBHgNZLAFVEw0KCwcFgWgDNRIqFW4yH?=
 =?us-ascii?q?YEjOxeBBxsGBYEcgR6BEoEDW4ErJl4hgQaBdgKCUYIAAgFGQQ4HRVMJJUMSR?=
 =?us-ascii?q?yQiCBIJARMaLAqBGjU8CSY/FQxnCxoFYQgCDQxyORAwHCQvBRcmPBsHgQwnH?=
 =?us-ascii?q?RsXDgIoBhUhC4ELGgUHNBgNSBEsNxUZBD5uB5R6eIIVCwctBAxRARMYfwZzD?=
 =?us-ascii?q?Cgykl+SZKAgcYQtjCWPPwSFeBozhVulGAuYfY4LhAuSSYRrgWoBOYFHCwczG?=
 =?us-ascii?q?ggbFTuCZwlKGQ+OOYNrgX+DZcdZJzICCTIBAQcCBw4DC4FokgABAQ?=
IronPort-Data: A9a23:kfBYHa2O1J0h98PmHPbD5YZwkn2cJEfYwER7XKvMYLTBsI5bpzVRz
 WcdCmyAO6mDY2Wnfop1bI61oxlSsceBzYc3GgFt3Hw8FHgiRegpqji6wuYcGwvIc6UvmWo+t
 512huHodZ5yEzmE4Ef3b9ANlFEkvYmQXL3wFeXYDS54QA5gWU8JhAlq8wIDqtYAbeORXUXX6
 Lsen+WFYAX7gmQsbjpNg06+gEoHUMra6WtwUmMWPZinjHeG/1EJAZQWI72GLneQauF8Au6gS
 u/f+6qy92Xf8g1FIovNfmHTKxBirhb6ZGBiu1IOM0SQqkEqSh8ajs7XAMEhhXJ/0F1lqTzeJ
 OJl7vRcQS9xVkHFdX90vxNwS0mSNoUekFPLzOTWXcG7lyX7n3XQL/pGHHwZMokp+u1OWXAe0
 85BOBsXQk+ymLfjqF67YrEEasULJcTxeYdasXZ6wHSAVbAtQIvIROPB4towMDUY35wSW6yDO
 4xGNXw1NU2ojx5nYj/7DLovgf2hinTXeDxDo1XTrq0yi4TW5FIriOS2a4GJEjCMbep6zhyDi
 Vvhxk+jUygVN9G2z2uBr33504cjmgu+Aur+DoaQ8eZnhlCWzGEfBBAaEFe2v/S9okq/QM5Eb
 UsM9ywjqKI/+ECmQp/6RRLQnZKflhcRQZ9UVuY98gzIk/KS6AeCDW9CRTlEADA7iPILqfUR/
 gfht7vU6fZH6dV5lVr1Gm+okA6P
IronPort-HdrOrdr: A9a23:ynNX+aHZIU/3lZx2pLqE2MeALOsnbusQ8zAXPidKOH5om6Oj+f
 xG8M536faWskdzZJhfo7G90cC7KBu2n6KdirN/AV7NZmXbUROTTL1K3M/F3yDqHTH4+6p20K
 dtdLU7NfjLZGIK6PoTJGKDYrEdKB7tytHNudvj
X-Talos-CUID: 9a23:zj8hLWOvxSVQwu5DSBRI+0olGsscKmyN6kWJM2SiJTlYV+jA
X-Talos-MUID: 9a23:HPeScAvu3Q2z+IC3zs2nqx4ybtxH2oOXIxpcqJoFtuCCZCgtNGLI
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,78,1794873600"; 
   d="scan'208";a="62043334"
Received: from aer-l-core-10.cisco.com ([144.254.74.211])
  by aer-iport-8.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 04 Dec 2026 12:29:37 +0000
Received: from sjc-ads-7871.cisco.com (sjc-ads-7871.cisco.com [10.30.222.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-10.cisco.com (Postfix) with ESMTPS id 6EA6B18000B59
	for <openembedded-devel@lists.openembedded.org>; Fri,  4 Dec 2026 12:29:37 +0000 (GMT)
Received: by sjc-ads-7871.cisco.com (Postfix, from userid 1889728)
	id 2047DCC1611; Fri,  4 Dec 2026 04:29:36 -0800 (PST)
From: Yogita Urade <yurade@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [oe][meta-python][wrynose][PATCH 1/2] python3-sqlparse: Fix CVE-2026-84305
Date: Fri,  4 Dec 2026 04:29:34 -0800
Message-Id: <20261204122935.2451864-1-yurade@cisco.com>
X-Mailer: git-send-email 2.35.6
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-7871.cisco.com [10.30.222.158];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.30.222.158, sjc-ads-7871.cisco.com
X-Outbound-Node: aer-l-core-10.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 12:29:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134031
Content-Type: text/plain; charset="utf-8"

Backport upstream's reindent fix, which measures offsets by
walking backward through tokens [1] for CVE-2026-84305 [2].

[1] https://github.com/andialbrecht/sqlparse/commit/a51df6d9e2d31b44be9adb6bc8732517db6bf96b
[2] https://nvd.nist.gov/vuln/detail/cve-2026-84305

Signed-off-by: Yogita Urade <yurade@cisco.com>
---
 .../python3-sqlparse/CVE-2026-84305.patch     | 119 ++++++++++++++++++
 .../python/python3-sqlparse_0.5.5.bb          |   1 +
 2 files changed, 120 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-sqlparse/CVE-2026-84305.patch

diff --git a/meta-python/recipes-devtools/python/python3-sqlparse/CVE-2026-84305.patch b/meta-python/recipes-devtools/python/python3-sqlparse/CVE-2026-84305.patch
new file mode 100644
index 0000000000..2955dcfd3d
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-sqlparse/CVE-2026-84305.patch
@@ -0,0 +1,119 @@
+From a51df6d9e2d31b44be9adb6bc8732517db6bf96b Mon Sep 17 00:00:00 2001
+From: Andi Albrecht <albrecht.andi@gmail.com>
+Date: Sat, 25 Jul 2026 08:52:26 +0200
+Subject: [PATCH] Measure reindent offsets backwards to avoid quadratic CPU use
+
+ReindentFilter._get_offset() reports the column a token starts on and is
+called once per group. It rebuilt the statement prefix from the start of
+the statement on every call, so reindenting a list of N parenthesized
+tuples cost O(N^2). A ~12 KB payload sized just below MAX_GROUPING_TOKENS
+occupied a worker for seconds (CWE-1333, GHSA-cfqr-cjx5-5jcm).
+
+Measure the current line by walking backwards from the token and counting
+characters instead, which stops at the preceding line break rather than
+touching the whole statement. Formatting output is unchanged, verified
+byte for byte over the test corpus and 147 option combinations.
+
+Both vectors reaching the offset calculation are covered by the new
+benchmark: IN (...) tuple lists via _process_parenthesis() and
+_process_identifierlist(), VALUES lists via _process_values().
+
+CVE: CVE-2026-84305
+Upstream-Status: Backport [https://github.com/andialbrecht/sqlparse/commit/a51df6d9e2d31b44be9adb6bc8732517db6bf96b]
+
+Backport Changes:
+- Omitted CHANGELOG because its upstream master hunk conflicts with the
+  wrynose 0.5.5 changelog history; the entry is documentation-only and
+  is not needed for the security fix.
+- Omitted the upstream benchmark script; it is development tooling and is
+  not required for the production fix.
+
+Co-Authored-By: Claude Opus 5 <noreply@anthropic.com>
+Signed-off-by: Yogita Urade <yurade@cisco.com>
+---
+ sqlparse/filters/reindent.py | 66 +++++++++++++++----
+ 1 file changed, 53 insertions(+), 13 deletions(-)
+
+diff --git a/sqlparse/filters/reindent.py b/sqlparse/filters/reindent.py
+index 9fb232f..96b603a 100644
+--- a/sqlparse/filters/reindent.py
++++ b/sqlparse/filters/reindent.py
+@@ -25,25 +25,65 @@ class ReindentFilter:
+         self._last_stmt = None
+         self._last_func = None
+ 
+-    def _flatten_up_to_token(self, token):
+-        """Yields all tokens up to token but excluding current."""
+-        if token.is_group:
+-            token = next(token.flatten())
+-
+-        for t in self._curr_stmt.flatten():
+-            if t == token:
+-                break
+-            yield t
+-
+     @property
+     def leading_ws(self):
+         return self.offset + self.indent * self.width
+ 
++    def _current_line_len(self, token):
++        """Returns the width of what's already emitted on *token*'s line.
++
++        The tokens preceding *token* are visited last one first, so the walk
++        stops at the line break that starts the current line.  Rebuilding the
++        statement prefix from its start instead made every caller
++        O(statement), and the callers running once per group (tuple lists,
++        identifier lists) quadratic in the number of groups -- a CPU
++        exhaustion vector (GHSA-cfqr-cjx5-5jcm).  The walk is inlined and
++        counts characters rather than collecting them: both matter, since a
++        line without any break still has to be measured token by token.
++        """
++        length = 0
++        node = token
++        while node is not self._curr_stmt and node.parent is not None:
++            parent = node.parent
++            # ``Token`` doesn't implement ``__eq__``, so ``index()`` is an
++            # identity lookup and safe against tokens sharing a value.
++            stack = parent.tokens[:parent.tokens.index(node)]
++            while stack:
++                prev_ = stack.pop()
++                if prev_.is_group:
++                    stack.extend(prev_.tokens)
++                    continue
++
++                value = prev_.value
++                size = len(value)
++                if not size:
++                    continue
++                lines = value.splitlines()
++                if len(lines) == 1 and len(lines[0]) == size:
++                    # No break in here.  ``splitlines()`` hands back the value
++                    # itself in that case, so this costs a scan but no copy --
++                    # which is what keeps a long break-free line affordable.
++                    length += size
++                    continue
++
++                # ``value`` holds the break that starts the current line.  The
++                # sentinel keeps a trailing break from collapsing, so ``lines``
++                # always has one entry more than the number of breaks.
++                lines = (value + '.').splitlines()
++                tail = len(lines[-1]) - 1 + length
++                if tail:
++                    return tail
++                # Nothing but a break to our right, and ``splitlines()`` drops
++                # that empty line -- so the line to measure is the one before.
++                if len(lines) > 2:
++                    return len(lines[-2])
++                length = len(lines[0])
++            node = parent
++        return length
++
+     def _get_offset(self, token):
+-        raw = ''.join(map(str, self._flatten_up_to_token(token)))
+-        line = (raw or '\n').splitlines()[-1]
+         # Now take current offset into account and return relative offset.
+-        return len(line) - len(self.char * self.leading_ws)
++        return self._current_line_len(token) - len(self.char * self.leading_ws)
+ 
+     def nl(self, offset=0):
+         return sql.Token(
diff --git a/meta-python/recipes-devtools/python/python3-sqlparse_0.5.5.bb b/meta-python/recipes-devtools/python/python3-sqlparse_0.5.5.bb
index 61fe759ede..62d0318f84 100644
--- a/meta-python/recipes-devtools/python/python3-sqlparse_0.5.5.bb
+++ b/meta-python/recipes-devtools/python/python3-sqlparse_0.5.5.bb
@@ -11,6 +11,7 @@ SRC_URI += "file://CVE-2026-54284-1.patch \
             file://CVE-2026-59893.patch \
             file://CVE-2026-59894.patch \
             file://CVE-2026-71491.patch \
+            file://CVE-2026-84305.patch \
 "
 
 CVE_PRODUCT = "sqlparse"
-- 
2.35.6

