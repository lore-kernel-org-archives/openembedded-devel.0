Received: from rcdn-iport-1.cisco.com (rcdn-iport-1.cisco.com [173.37.86.72])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11057.1798613177289047232
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 22:46:17 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=bOwTCuXD;
 spf=pass (domain: cisco.com, ip: 173.37.86.72, mailfrom: braychur@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=18688; q=dns/txt;
  s=iport01; t=1798613177; x=1799822777;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=sewoRJhahmvCBN/oj5UV9XUILgaTEvhmvQ19zK6Bt3I=;
  b=bOwTCuXDNppS1ljfAgKB17gCgeJ6CfcKBmleiDayeGexH04ObBzvJi4j
   rSXdFYH5Pi20X4RQwdCtTo//ulDeIXuKJNU01BR8nThOqk6h+KywsQbML
   CcmxPp/BAQ7OGhZocaeS5jSG7w8sa//E6jdwelzK/eFizewYm9YaOlYRR
   shY+P+lnCjWM8hQBUzSu8ym/nRcxDTHo9T9NjNL/k9ESWtAK0WMnFbomF
   u+2QXL1d+rFQOPoj8P8He5eKqGGiAQfICrT93lCtrgdRdvPuNlPNBgc8b
   X9IHVhbI6eBRkCAbJFl3iJd3wIZs5MnKXt/4itdIgyOqeGTqC64yJj88v
   g==;
X-CSE-ConnectionGUID: Dr/UjO7vTpytRVtcuwjYzg==
X-CSE-MsgGUID: IaNOJuwrTbqgsdGUdbm31A==
X-IPAS-Result: =?us-ascii?q?A0AbAAAIqDRr/4r/Ja1aHAEBAQEBAQcBARIBAQQEAQGBf?=
 =?us-ascii?q?AcBAQsBglZ1YUJJjHSHOIE1bIt5hVqMWYF+CwEBAQ89BwQBAYQ/RgKOKgImN?=
 =?us-ascii?q?AkOAQIGBQEBAQEBCgEBBQEBAQIBBwWBDhOGTw2QEgE4ARgBWQMBAlojGAmDA?=
 =?us-ascii?q?gGCdAIBEbkPgiyBAYMpAUNBUNlLgWkBCxQBgTgBhUGIKl0YAYUAJxuBSUSBF?=
 =?us-ascii?q?YNqgQWBXAEBAgGBJBEQhl4Egy6BVB5jjAkCgUWKQkiBHgNZLAFVEw0KCwcFg?=
 =?us-ascii?q?WgDNRIqFW4yHYEjOxeBBxsGBYEcgR6BEoEDW4ErJl4hgQaBdQKCUIIAAgFGQ?=
 =?us-ascii?q?Q4HRVMJJUMSRyQiCBIJARMaLAqBGjU8CSY/FQxnCxoFYAgCDQxxORAwHCQvB?=
 =?us-ascii?q?RcmPBsHgQwnHBoWDgIlBhMfC4EAGAUHZgcVJyhHDUgRLDcVGQQ+bgeVbYMHI?=
 =?us-ascii?q?IEOAQciAQEXZAQ1TwFGBJMVOo9jgiGBNZ9chC2MJpU8GjOEBIFXkkOSVQuYf?=
 =?us-ascii?q?Ys4glOVZQgLDQ5ChGuBaDyBWU0jFTuCZwkKQBkPjisECguDYIUTUb04JDUCA?=
 =?us-ascii?q?QEBBjIBAQcCBw4DC4FohGGLHwEBJgeBUQEB?=
IronPort-Data: A9a23:4cg2KK573ZwQy/oTUvG1SwxRtGjGchMFZxGqfqrLsTDasY5as4F+v
 jQdWT2Ea/qKa2L9c9wkbYSz9RwH78TVzNRkSQNprX8xZn8b8sCt6fZ1gavT04J+CuWZESqLO
 u1HMoGowPgcFyGa+1H1dOi78BGQ7InQLpLkEunIJyttcgFtTSYlmHpLlvUw6mJSqYDR7zil5
 5Wo8qUzBHf/g2QqazhOuvrYwP9SlK2aVA0w7wRWic9j5Dcyp1FNZLoDKKe4KWfPQ4U8NoaSW
 +bZwbilyXjS9hErB8nNuu6TnpoiG+O60aCm0xK6aoD66vRwjnVaPpUTaJLwXXxqZwChxLid/
 jniWauYEm/FNoWU8AgUvoIx/ytWZcWq85efSZSzXFD6I0DuKxPRL/tS4E4eEZdfx+RQXn9y7
 e0EEg4RZQ2chdOkz+fuIgVsrpxLwMjDJogTvDRkiDreF/tjGcmFSKTR7tge1zA17ixMNa+BP
 IxCNnw1MUmGOkYfUrsUIMpWcOOAjGP2YjZYtUi9rqss6G+Vxwt0uFToGIeLIoLaGJwFwy50o
 Ern9kLeIAwFLuCV0DWe/l2RiuXKxnrSDdd6+LqQs6QCbEeo7msLBRsbUFG2rfW0hguyVsxSL
 2QQ+zEytu417EGtQ9z3UhG0rXLCuQQTM+e8CMUg4w2Lj66R6AGDCy1cF3hKaccts4k9QjlCO
 kK1ou4FzAdH6NW9IU9xPJ/Nxd9uEUD59VM/WBI=
IronPort-HdrOrdr: A9a23:5bFpeKlQG2OT7R4aXWASO6GeHSLpDfIc3DAbv31ZSRFFG/Fw8P
 re/sjzuiWbtN98YhwdcLO7Scq9qA3nlKKdiLN5VdzJYOCMggSVxe9ZgbcKuweBJwTOsshAyK
 xnb69yTPf0DVR8kILGxTPQKadE/DFCm5rY4ts3CBxWPGVXV50=
X-Talos-CUID: 9a23:CCKusG2hW7HGoG834BICF7xfNtpiT3/6k2nsO16kM1h1Q6CKS26C9/Yx
X-Talos-MUID: =?us-ascii?q?9a23=3Ap0qosQ8Tel+lzn1MouxdLp6Qf+ZhxYOMFV8XrZ8?=
 =?us-ascii?q?ftNKIGhF8MTLG1R3iFw=3D=3D?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,135,1794873600"; 
   d="scan'208";a="560685185"
Received: from rcdn-l-core-01.cisco.com ([173.37.255.138])
  by rcdn-iport-1.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 30 Dec 2026 06:46:16 +0000
Received: from sjc-ads-1731.cisco.com (sjc-ads-1731.cisco.com [171.70.60.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-01.cisco.com (Postfix) with ESMTPS id 1466D180001E8
	for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 06:46:16 +0000 (GMT)
Received: by sjc-ads-1731.cisco.com (Postfix, from userid 1893719)
	id A9C42CC1280; Tue, 29 Dec 2026 22:46:15 -0800 (PST)
From: Bansi Raychura <braychur@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][blacksail][PATCH v2 1/2] python3-gunicorn: fix CVE-2026-134820
Date: Tue, 29 Dec 2026 22:46:13 -0800
Message-Id: <20261230064614.1429522-1-braychur@cisco.com>
X-Mailer: git-send-email 2.35.6
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-1731.cisco.com [171.70.60.172];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 171.70.60.172, sjc-ads-1731.cisco.com
X-Outbound-Node: rcdn-l-core-01.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 06:46:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135170
Content-Type: text/plain; charset="utf-8"

Backport the four Gunicorn 27.0.0 fixes for CVE-2026-134820 to
Gunicorn 26.2.2 on Blacksail. References [1] through [4] are in
recipe patch order.

Advisory [5] cites [1], [3] and [4] and links to upstream PR [6].
That PR also contains [2], which restricts the ASGI and WSGI
parsers to HTTP optional whitespace and directly precedes [3].
Include the ASGI and WSGI regression tests from follow-up [7].

[1] https://github.com/benoitc/gunicorn/commit/6f4c2193a7f68106c88635933c2be5772fae1f3d
[2] https://github.com/benoitc/gunicorn/commit/a284791c0b03d752a6b2e3d1f176c6c80d5f70f2
[3] https://github.com/benoitc/gunicorn/commit/400f5ec95abf3aac0f1f0f0bc9a6a001660085c4
[4] https://github.com/benoitc/gunicorn/commit/8e00028d37261500557c04ceb68ae7de01f56a28
[5] https://www.vulncheck.com/advisories/gunicorn-25.2.0-before-27.0.0-http-request-smuggling-via-asgi-python-parser
[6] https://github.com/benoitc/gunicorn/pull/3786
[7] https://github.com/benoitc/gunicorn/commit/614508e5c4169d32fc294e3745e5bef9ffb52bb7

Signed-off-by: Bansi Raychura <braychur@cisco.com>
---
Changes in v2:
- Rebase the recipe and four source patches onto Blacksail's 26.2.2.
- Move the regression tests into the matching parser test sections
  where available and put the WSGI whitespace test at the new EOF.
---

 .../python3-gunicorn/CVE-2026-134820_p1.patch |  92 +++++++++++++++
 .../python3-gunicorn/CVE-2026-134820_p2.patch | 105 +++++++++++++++++
 .../python3-gunicorn/CVE-2026-134820_p3.patch |  77 +++++++++++++
 .../python3-gunicorn/CVE-2026-134820_p4.patch | 109 ++++++++++++++++++
 .../python/python3-gunicorn_26.2.2.bb         |   4 +
 5 files changed, 387 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-gunicorn/CVE-2026-134820_p1.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-gunicorn/CVE-2026-134820_p2.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-gunicorn/CVE-2026-134820_p3.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-gunicorn/CVE-2026-134820_p4.patch

diff --git a/meta-python/recipes-devtools/python/python3-gunicorn/CVE-2026-134820_p1.patch b/meta-python/recipes-devtools/python/python3-gunicorn/CVE-2026-134820_p1.patch
new file mode 100644
index 0000000000..12e4a9c85f
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-gunicorn/CVE-2026-134820_p1.patch
@@ -0,0 +1,92 @@
+From 6f4c2193a7f68106c88635933c2be5772fae1f3d Mon Sep 17 00:00:00 2001
+From: zayeem shaikh <zayeem@bugqore.com>
+Date: Wed, 14 Oct 2026 16:45:55 +0530
+Subject: [PATCH] reject whitespace between header name and colon in asgi
+ PythonProtocol
+
+CVE: CVE-2026-134820
+Upstream-Status: Backport [https://github.com/benoitc/gunicorn/commit/6f4c2193a7f68106c88635933c2be5772fae1f3d]
+
+Signed-off-by: Bansi Raychura <braychur@cisco.com>
+---
+ gunicorn/asgi/parser.py              | 10 ++++++++-
+ tests/test_asgi_parser_validation.py | 41 ++++++++++++++++++++++++++++++++++++
+ 2 files changed, 50 insertions(+), 1 deletion(-)
+
+diff --git a/gunicorn/asgi/parser.py b/gunicorn/asgi/parser.py
+index 665088a..c1eecca 100644
+--- a/gunicorn/asgi/parser.py
++++ b/gunicorn/asgi/parser.py
+@@ -580,7 +580,15 @@ class PythonProtocol:
+             if colon == -1:
+                 raise InvalidHeader("Missing colon in header")
+ 
+-            name = line[:colon].strip()
++            # RFC 9112 section 5.1: no whitespace is allowed between the field
++            # name and the colon, and a server must reject a message that has
++            # it. Do not strip the name: a stripped "Transfer-Encoding :" or a
++            # leading-space " Content-Length:" would be read as a framing header
++            # here while the WSGI parser (TOKEN_RE) and a well-behaved proxy
++            # reject or fold it, which desyncs the two and smuggles a request.
++            # _is_valid_token already rejects SP/HTAB, so leaving them in place
++            # makes such a name fail validation instead of being accepted.
++            name = line[:colon]
+             if not self._is_valid_token(name):
+                 raise InvalidHeaderName(name.decode('latin-1'))
+ 
+diff --git a/tests/test_asgi_parser_validation.py b/tests/test_asgi_parser_validation.py
+index 48d5d0b..06be6a9 100644
+--- a/tests/test_asgi_parser_validation.py
++++ b/tests/test_asgi_parser_validation.py
+@@ -13,6 +13,7 @@ import pytest
+ from gunicorn.asgi.parser import (
+     PythonProtocol,
+     InvalidHeader,
++    InvalidHeaderName,
+     InvalidChunkSize,
+     UnsupportedTransferCoding,
+     ParseError,
+@@ -416,3 +417,43 @@ class TestMultipleTransferEncodingHeaders:
+                 b"Transfer-Encoding: chunked\r\n"
+                 b"\r\n"
+             )
++
++
++class TestHeaderNameWhitespace:
++    """Whitespace between field name and colon must be rejected (RFC 9112 5.1)."""
++
++    def test_space_before_colon_rejected(self):
++        """A space before the colon must not be stripped into a valid name."""
++        parser = PythonProtocol()
++
++        with pytest.raises(InvalidHeaderName):
++            parser.feed(
++                b"POST /test HTTP/1.1\r\n"
++                b"Host: localhost\r\n"
++                b"Transfer-Encoding : chunked\r\n"
++                b"\r\n"
++            )
++
++    def test_tab_before_colon_rejected(self):
++        """A tab before the colon must not be stripped into a valid name."""
++        parser = PythonProtocol()
++
++        with pytest.raises(InvalidHeaderName):
++            parser.feed(
++                b"POST /test HTTP/1.1\r\n"
++                b"Host: localhost\r\n"
++                b"Content-Length\t: 10\r\n"
++                b"\r\n"
++            )
++
++    def test_leading_whitespace_name_rejected(self):
++        """A leading-space line must not be accepted as a framing header."""
++        parser = PythonProtocol()
++
++        with pytest.raises(InvalidHeaderName):
++            parser.feed(
++                b"POST /test HTTP/1.1\r\n"
++                b"Host: localhost\r\n"
++                b" Content-Length: 10\r\n"
++                b"\r\n"
++            )
diff --git a/meta-python/recipes-devtools/python/python3-gunicorn/CVE-2026-134820_p2.patch b/meta-python/recipes-devtools/python/python3-gunicorn/CVE-2026-134820_p2.patch
new file mode 100644
index 0000000000..5d8c33a033
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-gunicorn/CVE-2026-134820_p2.patch
@@ -0,0 +1,105 @@
+From a284791c0b03d752a6b2e3d1f176c6c80d5f70f2 Mon Sep 17 00:00:00 2001
+From: aoright <102943475+aoright@users.noreply.github.com>
+Date: Fri, 11 Sep 2026 16:17:51 +0800
+Subject: [PATCH] Fix HTTP request smuggling via unsafe whitespace stripping
+
+CVE: CVE-2026-134820
+Upstream-Status: Backport [https://github.com/benoitc/gunicorn/commit/a284791c0b03d752a6b2e3d1f176c6c80d5f70f2]
+
+Backport Changes:
+- Include the ASGI and WSGI regression tests from upstream commit
+  614508e5c4169d32fc294e3745e5bef9ffb52bb7. Place the WSGI test
+  at the end of the 26.2.2 test file, where its upstream anchor is
+  absent. The follow-up's changelog updates are outside this backport.
+
+Signed-off-by: Bansi Raychura <braychur@cisco.com>
+---
+ gunicorn/asgi/parser.py              |  4 ++--
+ gunicorn/http/message.py             |  2 +-
+ tests/test_asgi_parser_validation.py | 14 ++++++++++++++
+ tests/test_http.py                   | 15 +++++++++++++++
+ 4 files changed, 32 insertions(+), 3 deletions(-)
+
+diff --git a/gunicorn/asgi/parser.py b/gunicorn/asgi/parser.py
+index c1eecca..3c2abc2 100644
+--- a/gunicorn/asgi/parser.py
++++ b/gunicorn/asgi/parser.py
+@@ -592,7 +592,7 @@ class PythonProtocol:
+             if not self._is_valid_token(name):
+                 raise InvalidHeaderName(name.decode('latin-1'))
+ 
+-            value = line[colon + 1:].strip()
++            value = line[colon + 1:].strip(b" \t")
+             if self._has_invalid_header_chars(value):
+                 raise InvalidHeader("Invalid characters in header value")
+ 
+@@ -646,7 +646,7 @@ class PythonProtocol:
+             elif name == b'transfer-encoding':
+                 # Properly parse comma-separated Transfer-Encoding values
+                 # per RFC 9112 Section 6.1
+-                vals = [v.strip() for v in value.split(b',')]
++                vals = [v.strip(b" \t") for v in value.split(b',')]
+                 for val in vals:
+                     val_lower = val.lower()
+                     if val_lower == b'chunked':
+diff --git a/gunicorn/http/message.py b/gunicorn/http/message.py
+index a155cbb..c5ccbe9 100644
+--- a/gunicorn/http/message.py
++++ b/gunicorn/http/message.py
+@@ -413,7 +413,7 @@ class Message(HeaderPolicy):
+             elif name == "TRANSFER-ENCODING":
+                 # T-E can be a list
+                 # https://datatracker.ietf.org/doc/html/rfc9112#name-transfer-encoding
+-                vals = [v.strip() for v in value.split(',')]
++                vals = [v.strip(" \t") for v in value.split(',')]
+                 for val in vals:
+                     if val.lower() == "chunked":
+                         # DANGER: transfer codings stack, and stacked chunking is never intended
+diff --git a/tests/test_asgi_parser_validation.py b/tests/test_asgi_parser_validation.py
+index 06be6a9..0d80540 100644
+--- a/tests/test_asgi_parser_validation.py
++++ b/tests/test_asgi_parser_validation.py
+@@ -149,6 +149,20 @@ class TestChunkedInHTTP10:
+ class TestTransferEncodingValidation:
+     """Test proper validation of Transfer-Encoding header values."""
+ 
++    @pytest.mark.parametrize("ws", [b"\x0b", b"\x0c", b"\x85", b"\xa0"])
++    def test_non_http_whitespace_rejected(self, ws):
++        """Only SP/HTAB are whitespace around Transfer-Encoding tokens."""
++        parser = PythonProtocol()
++
++        with pytest.raises(ParseError):
++            parser.feed(
++                b"POST /test HTTP/1.1\r\n"
++                b"Host: localhost\r\n"
++                b"Transfer-Encoding: chunked" + ws + b"\r\n"
++                b"\r\n"
++                b"0\r\n\r\n"
++            )
++
+     def test_stacked_chunked_rejected(self):
+         """Stacked chunked encoding must be rejected."""
+         parser = PythonProtocol()
+diff --git a/tests/test_http.py b/tests/test_http.py
+index aafa400..76fdb03 100644
+--- a/tests/test_http.py
++++ b/tests/test_http.py
+@@ -539,3 +539,18 @@ def test_chunked_message_split_across_reads():
+     assert req.parse_headers.call_args[0][0] == b"X-Sum: 1"
+     # Whatever followed the message is left for the next request
+     assert b"".join(iter(unreader.read, b"")) == b"leftover"
++
++
++@pytest.mark.parametrize("ws", [b"\x0b", b"\x0c", b"\x85", b"\xa0"])
++def test_transfer_encoding_non_http_whitespace_rejected(ws):
++    """Only SP/HTAB are whitespace around Transfer-Encoding tokens."""
++    from gunicorn.config import Config
++    from gunicorn.http.errors import UnsupportedTransferCoding
++    from gunicorn.http.parser import RequestParser
++
++    cfg = Config()
++    cfg.set('http_parser', 'python')
++    data = (b"POST / HTTP/1.1\r\nHost: x\r\nTransfer-Encoding: chunked" + ws
++            + b"\r\n\r\n0\r\n\r\n")
++    with pytest.raises((InvalidHeader, UnsupportedTransferCoding)):
++        next(RequestParser(cfg, [data], None))
diff --git a/meta-python/recipes-devtools/python/python3-gunicorn/CVE-2026-134820_p3.patch b/meta-python/recipes-devtools/python/python3-gunicorn/CVE-2026-134820_p3.patch
new file mode 100644
index 0000000000..cc65ee18f9
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-gunicorn/CVE-2026-134820_p3.patch
@@ -0,0 +1,77 @@
+From 400f5ec95abf3aac0f1f0f0bc9a6a001660085c4 Mon Sep 17 00:00:00 2001
+From: zayeem shaikh <zayeem@bugqore.com>
+Date: Tue, 6 Oct 2026 10:06:13 +0530
+Subject: [PATCH] require digits only in Content-Length in the asgi python
+ parser
+
+CVE: CVE-2026-134820
+Upstream-Status: Backport [https://github.com/benoitc/gunicorn/commit/400f5ec95abf3aac0f1f0f0bc9a6a001660085c4]
+
+Backport Changes:
+- Keep the 26.2.2 ValueError-to-InvalidHeader conversion around
+  int(value), since digit-only values can exceed Python's integer
+  conversion limit. Assign content_length inside that try block.
+
+Signed-off-by: Bansi Raychura <braychur@cisco.com>
+---
+ gunicorn/asgi/parser.py              | 10 ++++++----
+ tests/test_asgi_parser_validation.py | 15 ++++++++++++++-
+ 2 files changed, 20 insertions(+), 5 deletions(-)
+
+diff --git a/gunicorn/asgi/parser.py b/gunicorn/asgi/parser.py
+index 3c2abc2..e6a12e9 100644
+--- a/gunicorn/asgi/parser.py
++++ b/gunicorn/asgi/parser.py
+@@ -635,13 +635,15 @@ class PythonProtocol:
+                 # Reject duplicate Content-Length headers (request smuggling vector)
+                 if content_length is not None:
+                     raise InvalidHeader("Duplicate Content-Length header")
++                # RFC 9110 section 8.6: Content-Length = 1*DIGIT. int() on
++                # its own also takes a sign and underscores, which a proxy
++                # framing by the same header will not.
++                if not value.isdigit():
++                    raise InvalidHeader("Invalid Content-Length value")
+                 try:
+-                    cl_value = int(value)
++                    content_length = int(value)
+                 except ValueError:
+                     raise InvalidHeader("Invalid Content-Length value")
+-                if cl_value < 0:
+-                    raise InvalidHeader("Negative Content-Length")
+-                content_length = cl_value
+ 
+             elif name == b'transfer-encoding':
+                 # Properly parse comma-separated Transfer-Encoding values
+diff --git a/tests/test_asgi_parser_validation.py b/tests/test_asgi_parser_validation.py
+index 0d80540..6cdfd63 100644
+--- a/tests/test_asgi_parser_validation.py
++++ b/tests/test_asgi_parser_validation.py
+@@ -97,7 +97,7 @@ class TestDuplicateContentLength:
+         """Negative Content-Length must be rejected."""
+         parser = PythonProtocol()
+ 
+-        with pytest.raises(InvalidHeader, match="Negative Content-Length"):
++        with pytest.raises(InvalidHeader, match="Invalid Content-Length"):
+             parser.feed(
+                 b"POST /test HTTP/1.1\r\n"
+                 b"Host: localhost\r\n"
+@@ -105,6 +105,19 @@ class TestDuplicateContentLength:
+                 b"\r\n"
+             )
+ 
++    @pytest.mark.parametrize("value", [b"+5", b"1_0"])
++    def test_non_digit_cl_rejected(self, value):
++        """Content-Length is 1*DIGIT; forms int() alone would take are rejected."""
++        parser = PythonProtocol()
++
++        with pytest.raises(InvalidHeader, match="Invalid Content-Length"):
++            parser.feed(
++                b"POST /test HTTP/1.1\r\n"
++                b"Host: localhost\r\n"
++                b"Content-Length: " + value + b"\r\n"
++                b"\r\n"
++            )
++
+     def test_non_numeric_cl_rejected(self):
+         """Non-numeric Content-Length must be rejected."""
+         parser = PythonProtocol()
diff --git a/meta-python/recipes-devtools/python/python3-gunicorn/CVE-2026-134820_p4.patch b/meta-python/recipes-devtools/python/python3-gunicorn/CVE-2026-134820_p4.patch
new file mode 100644
index 0000000000..c6b8e93639
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-gunicorn/CVE-2026-134820_p4.patch
@@ -0,0 +1,109 @@
+From 8e00028d37261500557c04ceb68ae7de01f56a28 Mon Sep 17 00:00:00 2001
+From: zayeem shaikh <zayeem@bugqore.com>
+Date: Thu, 8 Oct 2026 22:07:26 +0530
+Subject: [PATCH] validate chunk data terminator is CRLF in PythonProtocol
+
+CVE: CVE-2026-134820
+Upstream-Status: Backport [https://github.com/benoitc/gunicorn/commit/8e00028d37261500557c04ceb68ae7de01f56a28]
+
+Signed-off-by: Bansi Raychura <braychur@cisco.com>
+---
+ gunicorn/asgi/parser.py              | 12 +++++++++-
+ tests/test_asgi_parser_validation.py | 45 ++++++++++++++++++++++++++++++++++++
+ 2 files changed, 56 insertions(+), 1 deletion(-)
+
+diff --git a/gunicorn/asgi/parser.py b/gunicorn/asgi/parser.py
+index e6a12e9..e02a590 100644
+--- a/gunicorn/asgi/parser.py
++++ b/gunicorn/asgi/parser.py
+@@ -103,6 +103,10 @@ class InvalidChunkExtension(ParseError):
+     """Invalid chunk extension per RFC 9112."""
+ 
+ 
++class ChunkMissingTerminator(ParseError):
++    """Chunk data not followed by the required CRLF per RFC 9112."""
++
++
+ # RFC 9110 section 5.3: fields whose grammar admits only a single member, so a
+ # second occurrence cannot be merged and makes the message ambiguous. Lowercase
+ # because that is how _finalize_headers() stores names. content-length belongs
+@@ -811,9 +815,15 @@ class PythonProtocol:
+                     self._chunk_state = 'crlf'
+ 
+             elif self._chunk_state == 'crlf':
+-                # Skip CRLF after chunk data
++                # RFC 9112 7.1: chunk-data is terminated by CRLF. Accepting
++                # anything else here lets a peer frame the body one way while a
++                # strict upstream frames it another (request smuggling vector),
++                # so the two bytes must be exactly CRLF.
+                 if len(self._buffer) < 2:
+                     return False
++                if self._buffer[:2] != b'\r\n':
++                    raise ChunkMissingTerminator(
++                        "chunk data not terminated by CRLF")
+                 del self._buffer[:2]  # Skip \r\n
+                 self._chunk_state = 'size'
+ 
+diff --git a/tests/test_asgi_parser_validation.py b/tests/test_asgi_parser_validation.py
+index 6cdfd63..912aced 100644
+--- a/tests/test_asgi_parser_validation.py
++++ b/tests/test_asgi_parser_validation.py
+@@ -15,6 +15,7 @@ from gunicorn.asgi.parser import (
+     InvalidHeader,
+     InvalidHeaderName,
+     InvalidChunkSize,
++    ChunkMissingTerminator,
+     UnsupportedTransferCoding,
+     ParseError,
+ )
+@@ -409,6 +410,50 @@ class TestChunkSizeValidation:
+         assert b"".join(body_chunks) == b"hello"
+ 
+ 
++class TestChunkTerminator:
++    """Test strict validation of the CRLF that terminates chunk data."""
++
++    def test_bad_chunk_terminator_rejected(self):
++        """Non-CRLF bytes after chunk data must be rejected, not skipped."""
++        body_chunks = []
++        parser = PythonProtocol(
++            on_body=lambda chunk: body_chunks.append(chunk),
++        )
++
++        parser.feed(
++            b"POST /test HTTP/1.1\r\n"
++            b"Host: localhost\r\n"
++            b"Transfer-Encoding: chunked\r\n"
++            b"\r\n"
++        )
++
++        # "hello" is 5 bytes, followed by "XX" instead of CRLF. A lax parser
++        # would treat "XX" as the terminator and keep reading "3\r\nABC..."
++        # as a second chunk, framing the body differently from a strict peer.
++        with pytest.raises(ChunkMissingTerminator):
++            parser.feed(b"5\r\nhelloXX3\r\nABC\r\n0\r\n\r\n")
++
++    def test_valid_chunk_terminator_accepted(self):
++        """A proper CRLF terminator between chunks still works."""
++        body_chunks = []
++        parser = PythonProtocol(
++            on_body=lambda chunk: body_chunks.append(chunk),
++        )
++
++        parser.feed(
++            b"POST /test HTTP/1.1\r\n"
++            b"Host: localhost\r\n"
++            b"Transfer-Encoding: chunked\r\n"
++            b"\r\n"
++            b"5\r\nhello\r\n"
++            b"3\r\nABC\r\n"
++            b"0\r\n\r\n"
++        )
++
++        assert parser.is_complete
++        assert b"".join(body_chunks) == b"helloABC"
++
++
+ class TestMultipleTransferEncodingHeaders:
+     """Test handling of multiple Transfer-Encoding headers."""
+ 
diff --git a/meta-python/recipes-devtools/python/python3-gunicorn_26.2.2.bb b/meta-python/recipes-devtools/python/python3-gunicorn_26.2.2.bb
index 497a8f11b4..3fb64f474e 100644
--- a/meta-python/recipes-devtools/python/python3-gunicorn_26.2.2.bb
+++ b/meta-python/recipes-devtools/python/python3-gunicorn_26.2.2.bb
@@ -5,6 +5,10 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=5dc9171ccd8fcbd7827c850148b3ca98"
 
 SRC_URI = "git://github.com/benoitc/gunicorn.git;branch=master;protocol=https;tag=${PV} \
            file://run-ptest \
+           file://CVE-2026-134820_p1.patch \
+           file://CVE-2026-134820_p2.patch \
+           file://CVE-2026-134820_p3.patch \
+           file://CVE-2026-134820_p4.patch \
 "
 SRCREV = "8d98faa9a13d3399a7bea81b5169e5cd72225395"
 

base-commit: ead6eacf6420ac9ba8695776dcd5208721ea6a88
-- 
2.35.6

