Received: from rcdn-iport-5.cisco.com (rcdn-iport-5.cisco.com [173.37.86.76])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11052.1798613177180476010
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 22:46:17 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=f6fr87Vu;
 spf=pass (domain: cisco.com, ip: 173.37.86.76, mailfrom: braychur@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=9315; q=dns/txt;
  s=iport01; t=1798613177; x=1799822777;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=K5887mEJEu3T04kSKeASGNoON314SqakxjkEYjdpQlw=;
  b=f6fr87Vuld0W5fUknHvdnNuofu0Y9WmGwaRgNE53uahpwcVYHLYookjA
   9XKAnXRqikS7+8gyD6zHIfdg36i8wniyHUC2qRGLLg1NEWs+o5XyJIDDW
   6kDldkbR6RzlHG1h8p5MnpTJ1N4p2l6Q+MJeV7bSP1tsnLW2Xmx9U5++8
   8GMKpk1qnB3pdd09UyHjIQ77GfYgGQiCNGIFjxOcGzD0x58ShsChU4n0E
   zVXVvMwmWRSspsobHWQwA2hG4KvflKpMhTqaJVfDBGwSwu22PN/HN+zrp
   iBw0bzepiQSq1eEksAHFGg5ZJpH3fauEfpAUROU9vhZggWaglio+e/4ih
   A==;
X-CSE-ConnectionGUID: /n3Soks2S3KK/gQmT8AAXg==
X-CSE-MsgGUID: jckchaTZSjWDSZR6GOl4+w==
X-IPAS-Result: =?us-ascii?q?A0CeAgAIqDRr/4r/Ja1aHgEBCxIMggULgld1YUJJlCyCI?=
 =?us-ascii?q?QOLZhCSM4F+CwEBAQ89BwQBAYQ/RgKOKgImNAkOAQIGBQEBAQEBCgEBBQEBA?=
 =?us-ascii?q?QIBBwWBDhOGTw2QEgECAQMyARgBPRwDAQIvIAsjCBAJgwIBgjoDNwIBEbkPg?=
 =?us-ascii?q?iyBAYMpAYFU2EwNcoFpAQsUAYE4hUKDAoUoXRgBRIQ8JxuBSUSBFYNqgQWBG?=
 =?us-ascii?q?kICgTiGbgSDHBKBVI0KAoFFikJIgR4DWSwBVRMNCgsHBYFoAzUSKhVuMh2BI?=
 =?us-ascii?q?zsXgQcbBgWBHIEegRKBA1uBKyZeIYEGgXUCglCCAAIBRkEOB0VTCSVDEkckI?=
 =?us-ascii?q?ggSCQETGiwKgRo1PAkmPxUMZwsaBWAIAg0McTkQMBwkLwUXJjwbB4EMJxwaF?=
 =?us-ascii?q?g4CJQYTHwuBABgFB2YHFScoRw1IESw3FRkEPm4HlW2DJxZlEwElBQGBNHCTP?=
 =?us-ascii?q?5I+oCBxhC2MJo9AhXwaM4QEgVeSQ5JVC5h9iziCU4QLkWIYUIRrgWg8gVlNI?=
 =?us-ascii?q?xWDIglKGQ+OKw4Lg2CFZL04JDUCAQEBBjIBAQcCBw4DC4FohGGLIIF/AQE?=
IronPort-Data: A9a23:rTK+/q83JF19Nbb8j1YODrUD0H+TJUtcMsCJ2f8bNWPcYEJGY0x3n
 DAYD2+Fa/yONmD0fYgjOtjk8hkGuJXWnYJiG1BqqSFEQiMRo6IpJzg2wmQcns+2BpeeJK6yx
 5xGMrEsFOhtEDmB4E/rYuK8xZVF/fngbqLmD+LZMTxGSwZhSSMw4TpugOdRbrRA2bBVOCvT/
 4mjyyHjEAX9gWAtaDhFs/nrRC5H5ZwehhtJ5jTSWtgT1LPuvyF9JI4SI6i3M0z5TuF8dsamR
 /zOxa2O5WjQ+REgELuNyt4XpWVTH9Y+lSDX4pZnc/DKbipq/0Te4Y5nXBYoUnq7vh3S9zxHJ
 HqhgrTrIeshFvWkdO3wyHC0GQkmVUFN0OevzXRSLaV/wmWeG0YAzcmCA2lxO9Yj/eVsW1oV1
 t9fJwkIUkCqrtK5lefTpulE3qzPLeHxN48Z/3UlxjbDALN+GNbIQr7B4plT2zJYasJmRKmFI
 ZFGL2AyMVKZOE0n1lQ/UPrSmM+inHDueD1FsnqepLE85C7YywkZPL3FbYSMIIfXGpgF9qqej
 mDN/G/5Cy0oD96g5QG3yCyDoeuT3jyuDer+E5X9rJaGmma7wXQeDhATX1a3rfS1z0KzRd9bA
 0gV4TY1668q+UqmS9PwUxG1rDiDpBF0ZjZLO/cx5AfIzu/f5ByUQzBdCDVAc9ch8sQxQFTGy
 2O0oj8gPhQ32JX9dJ5X3u78Qe+aUcTNEVI/WA==
IronPort-HdrOrdr: A9a23:Y7aqx6sS5WfEH+ce7aZ1D20H7skDWtV00zEX/kB9WHVpm6uj5q
 STdZsguyMc5Ax9ZJhko6HiBEDiewK4yXcK2+gs1N6ZNWGM0ldAbrsSj7cKqAeOJ8SRzIJgPN
 9bE5RWOZnXEUVwi9r87U2TFtYtx8TCzYWT7N2uqEuEiWpRGthdB8ATMHf8LnFL
X-Talos-CUID: 9a23:nwNBfGD7ZypPfw76E25hr3UTGdt/SSb+7zDfGkqEWU9AeLLAHA==
X-Talos-MUID: 9a23:zL2V8AVp/Yc/Oynq/D3nhzpiPfta2KaRJHs/q8spnM3YdjMlbg==
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,135,1794873600"; 
   d="scan'208";a="561235758"
Received: from rcdn-l-core-01.cisco.com ([173.37.255.138])
  by rcdn-iport-5.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 30 Dec 2026 06:46:16 +0000
Received: from sjc-ads-1731.cisco.com (sjc-ads-1731.cisco.com [171.70.60.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-01.cisco.com (Postfix) with ESMTPS id 1483F18000283
	for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 06:46:16 +0000 (GMT)
Received: by sjc-ads-1731.cisco.com (Postfix, from userid 1893719)
	id AC2DECC1281; Tue, 29 Dec 2026 22:46:15 -0800 (PST)
From: Bansi Raychura <braychur@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][blacksail][PATCH v2 2/2] python3-gunicorn: fix CVE-2026-134821
Date: Tue, 29 Dec 2026 22:46:14 -0800
Message-Id: <20261230064614.1429522-2-braychur@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261230064614.1429522-1-braychur@cisco.com>
References: <20261230064614.1429522-1-braychur@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-1731.cisco.com [171.70.60.172];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 171.70.60.172, sjc-ads-1731.cisco.com
X-Outbound-Node: rcdn-l-core-01.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 06:46:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135169
Content-Type: text/plain; charset="utf-8"

Backport the Gunicorn 27.0.0 ASGI parser fix [1] for CVE-2026-134821
[2] to Gunicorn 26.2.2 on Blacksail. Bound lines while the parser
waits for a terminator and count trailers against the field limit.

[1] https://github.com/benoitc/gunicorn/commit/3007d5240e55190f85fff7180168d5aaa8377f30
[2] https://www.vulncheck.com/advisories/gunicorn-25.2.0-before-27.0.0-memory-exhaustion-via-asgi-http-1-parser

Signed-off-by: Bansi Raychura <braychur@cisco.com>
---
Changes in v2:
- Rebase on Blacksail's 26.2.2 recipe and refresh the source context.
---

 .../python3-gunicorn/CVE-2026-134821.patch    | 215 ++++++++++++++++++
 .../python/python3-gunicorn_26.2.2.bb         |   1 +
 2 files changed, 216 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-gunicorn/CVE-2026-134821.patch

diff --git a/meta-python/recipes-devtools/python/python3-gunicorn/CVE-2026-134821.patch b/meta-python/recipes-devtools/python/python3-gunicorn/CVE-2026-134821.patch
new file mode 100644
index 0000000000..c9818704b3
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-gunicorn/CVE-2026-134821.patch
@@ -0,0 +1,215 @@
+From 3007d5240e55190f85fff7180168d5aaa8377f30 Mon Sep 17 00:00:00 2001
+From: Benoit Chesneau <bchesneau@gmail.com>
+Date: Sat, 7 Nov 2026 19:17:21 +0100
+Subject: [PATCH] asgi: bound lines that never get their CRLF
+
+PythonProtocol buffered a request line, header, chunk-size line or trailer
+until a CRLF arrived, with no limit, and rescanned the whole buffer on every
+read. Apply the request limits before the terminator, scan only new bytes,
+and count trailer lines against limit_request_fields.
+
+CVE: CVE-2026-134821
+Upstream-Status: Backport [https://github.com/benoitc/gunicorn/commit/3007d5240e55190f85fff7180168d5aaa8377f30]
+
+Signed-off-by: Bansi Raychura <braychur@cisco.com>
+---
+ gunicorn/asgi/parser.py              | 51 +++++++++++++++++++++++++++---
+ tests/test_asgi_parser_validation.py | 61 ++++++++++++++++++++++++++++++++++++
+ 2 files changed, 107 insertions(+), 5 deletions(-)
+
+diff --git a/gunicorn/asgi/parser.py b/gunicorn/asgi/parser.py
+index e02a590..fb6af2d 100644
+--- a/gunicorn/asgi/parser.py
++++ b/gunicorn/asgi/parser.py
+@@ -116,6 +116,12 @@ RFC9110_5_3_SINGLETON_FIELDS = frozenset((
+     b'content-type',
+ ))
+ 
++# Bounds used while waiting for a line terminator when the matching limit is
++# 0 (unlimited): the same values the WSGI parser and the C parser fall back to.
++MAX_UNLIMITED_REQUEST_LINE = 1024 * 1024
++DEFAULT_MAX_FIELD_LINE = 8190
++DEFAULT_MAX_FIELDS = 32768
++
+ 
+ class PythonProtocol:
+     """Callback-based HTTP/1.1 parser (pure Python fallback).
+@@ -142,7 +148,7 @@ class PythonProtocol:
+         '_chunk_state', '_chunk_size', '_chunk_remaining',
+         '_limit_request_line', '_limit_request_fields', '_limit_request_field_size',
+         '_permit_unconventional_http_method', '_permit_unconventional_http_version',
+-        '_header_count',
++        '_header_count', '_scan_from',
+         '_proxy_protocol', '_proxy_protocol_info', '_proxy_protocol_done',
+     )
+ 
+@@ -175,6 +181,7 @@ class PythonProtocol:
+         self._permit_unconventional_http_method = permit_unconventional_http_method
+         self._permit_unconventional_http_version = permit_unconventional_http_version
+         self._header_count = 0
++        self._scan_from = 0
+ 
+         # Proxy protocol
+         self._proxy_protocol = proxy_protocol
+@@ -276,6 +283,7 @@ class PythonProtocol:
+         self._chunk_size = 0
+         self._chunk_remaining = 0
+         self._header_count = 0
++        self._scan_from = 0
+ 
+     def finish(self):
+         """Mark parsing complete for EOF handling.
+@@ -491,9 +499,31 @@ class PythonProtocol:
+         self._state = 'request_line'
+         return True
+ 
++    def _find_line(self, limit, error):
++        """Return the index of the next CRLF in the buffer, or -1.
++
++        Only bytes not scanned on a previous call are scanned again, and a
++        buffer that can no longer hold a line of at most ``limit`` bytes
++        raises ``error`` instead of growing until a terminator arrives.
++        """
++        idx = self._buffer.find(b'\r\n', self._scan_from)
++        if idx == -1:
++            if len(self._buffer) > limit + 1:
++                raise error
++            # keep a trailing CR: it may be the start of the terminator
++            self._scan_from = max(len(self._buffer) - 1, 0)
++            return -1
++        self._scan_from = 0
++        return idx
++
++    def _line_limit(self):
++        return self._limit_request_field_size or DEFAULT_MAX_FIELD_LINE
++
+     def _parse_request_line(self):
+         """Parse request line, return True if complete."""
+-        idx = self._buffer.find(b'\r\n')
++        idx = self._find_line(
++            self._limit_request_line or MAX_UNLIMITED_REQUEST_LINE,
++            LimitRequestLine("Request line is too large"))
+         if idx == -1:
+             return False
+ 
+@@ -558,7 +588,9 @@ class PythonProtocol:
+     def _parse_headers(self):
+         """Parse headers, return True if headers are complete."""
+         while True:
+-            idx = self._buffer.find(b'\r\n')
++            idx = self._find_line(
++                self._line_limit(),
++                LimitRequestHeaders("Request header field is too large"))
+             if idx == -1:
+                 return False
+ 
+@@ -757,7 +789,9 @@ class PythonProtocol:
+         while self._buffer:
+             if self._chunk_state == 'size':
+                 # Looking for chunk size line
+-                idx = self._buffer.find(b'\r\n')
++                idx = self._find_line(
++                    self._line_limit(),
++                    InvalidChunkSize("chunk size line has no terminator"))
+                 if idx == -1:
+                     return False
+ 
+@@ -829,7 +863,9 @@ class PythonProtocol:
+ 
+             elif self._chunk_state == 'trailer':
+                 # Skip trailer headers
+-                idx = self._buffer.find(b'\r\n')
++                idx = self._find_line(
++                    self._line_limit(),
++                    LimitRequestHeaders("Request trailer field is too large"))
+                 if idx == -1:
+                     return False
+ 
+@@ -844,6 +880,11 @@ class PythonProtocol:
+                         self._on_message_complete()
+                     return True
+ 
++                # Trailer lines count against the same field limit as headers.
++                self._header_count += 1
++                if self._header_count > (self._limit_request_fields or DEFAULT_MAX_FIELDS):
++                    raise LimitRequestHeaders("Too many trailer fields")
++
+                 # RFC 9110 section 6.5.1: reject fields that must not appear
+                 # in trailers.
+                 colon = line.find(b':')
+diff --git a/tests/test_asgi_parser_validation.py b/tests/test_asgi_parser_validation.py
+index 912aced..9e33a95 100644
+--- a/tests/test_asgi_parser_validation.py
++++ b/tests/test_asgi_parser_validation.py
+@@ -16,6 +16,8 @@ from gunicorn.asgi.parser import (
+     InvalidHeaderName,
+     InvalidChunkSize,
+     ChunkMissingTerminator,
++    LimitRequestHeaders,
++    LimitRequestLine,
+     UnsupportedTransferCoding,
+     ParseError,
+ )
+@@ -529,3 +531,62 @@ class TestHeaderNameWhitespace:
+                 b" Content-Length: 10\r\n"
+                 b"\r\n"
+             )
++
++
++class TestUnterminatedLineBounds:
++    """A line that never gets its CRLF must not grow the buffer past the limit
++    that applies to it."""
++
++    @staticmethod
++    def _feed_forever(parser, prefix, n=64):
++        parser.feed(prefix)
++        for _ in range(n):
++            parser.feed(b"a" * 1024)
++
++    def test_request_line(self):
++        parser = PythonProtocol(limit_request_line=4094)
++        with pytest.raises(LimitRequestLine):
++            self._feed_forever(parser, b"GET /")
++        assert len(parser._buffer) <= 4094 + 1024 + 1
++
++    def test_request_line_unlimited_is_bounded(self):
++        parser = PythonProtocol(limit_request_line=0)
++        with pytest.raises(LimitRequestLine):
++            self._feed_forever(parser, b"GET /", n=2048)
++
++    def test_header_line(self):
++        parser = PythonProtocol(limit_request_field_size=8190)
++        with pytest.raises(LimitRequestHeaders):
++            self._feed_forever(parser, b"GET / HTTP/1.1\r\nX: ")
++
++    def test_chunk_size_line(self):
++        parser = PythonProtocol(limit_request_field_size=8190)
++        with pytest.raises(InvalidChunkSize):
++            self._feed_forever(
++                parser,
++                b"POST / HTTP/1.1\r\nHost: a\r\n"
++                b"Transfer-Encoding: chunked\r\n\r\n1;")
++
++    def test_trailer_line(self):
++        parser = PythonProtocol(limit_request_field_size=8190)
++        with pytest.raises(LimitRequestHeaders):
++            self._feed_forever(
++                parser,
++                b"POST / HTTP/1.1\r\nHost: a\r\n"
++                b"Transfer-Encoding: chunked\r\n\r\n0\r\nX: ")
++
++    def test_trailer_count(self):
++        parser = PythonProtocol(limit_request_fields=10)
++        parser.feed(b"POST / HTTP/1.1\r\nHost: a\r\n"
++                    b"Transfer-Encoding: chunked\r\n\r\n0\r\n")
++        with pytest.raises(LimitRequestHeaders):
++            for _ in range(20):
++                parser.feed(b"X: 1\r\n")
++
++    def test_line_split_across_feeds(self):
++        """A terminator split between two reads is still found."""
++        done = []
++        parser = PythonProtocol(on_message_complete=lambda: done.append(1))
++        for byte in b"GET / HTTP/1.1\r\nHost: a\r\n\r\n":
++            parser.feed(bytes([byte]))
++        assert done == [1]
diff --git a/meta-python/recipes-devtools/python/python3-gunicorn_26.2.2.bb b/meta-python/recipes-devtools/python/python3-gunicorn_26.2.2.bb
index 3fb64f474e..e68586dda5 100644
--- a/meta-python/recipes-devtools/python/python3-gunicorn_26.2.2.bb
+++ b/meta-python/recipes-devtools/python/python3-gunicorn_26.2.2.bb
@@ -9,6 +9,7 @@ SRC_URI = "git://github.com/benoitc/gunicorn.git;branch=master;protocol=https;ta
            file://CVE-2026-134820_p2.patch \
            file://CVE-2026-134820_p3.patch \
            file://CVE-2026-134820_p4.patch \
+           file://CVE-2026-134821.patch \
 "
 SRCREV = "8d98faa9a13d3399a7bea81b5169e5cd72225395"
 
-- 
2.35.6

