Received: from aer-iport-1.cisco.com (aer-iport-1.cisco.com [173.38.203.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3036.1796369026457032493
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 23:23:47 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=WocnIT0m;
 spf=pass (domain: cisco.com, ip: 173.38.203.51, mailfrom: braychur@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=9832; q=dns/txt;
  s=iport01; t=1796369026; x=1797578626;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=ZBPcsm/bCDWGsE+3cqj1aBkauJhEGW8HxC5TdWML/k0=;
  b=WocnIT0mIjS7g+x2K9TcPfOb1UlhMJfg3VWG1Ar9+nZiUgJBb6ntpMjR
   FdpsnkeMAeystg2A+LvsUy/G+KAifH7oSlRdTMUsAGaG9gyLiHcGJszsn
   XMCc0XDlpZWjN2E4eD+9JNZ5AJrvueP1K0COaWYR8MTkYW60+5AyBWdwg
   Z4vHY6hdcZNaMI69Gkj/8OZkTtFDgDARo4qQChQ9QsLasSUZgLKiBsUon
   DgM/3A5sFUZHxFMReSMracm9tX8jsrHuXC4zelBmSeTf5nSLew1lZoGVg
   NVJXoXXNg0QmU7OtELtihsTu2aDY27Bxbbmq3we4lNMVYwFUC0tXQIQ5Y
   Q==;
X-CSE-ConnectionGUID: 35P54BzoQwGCxWjnq76Nmw==
X-CSE-MsgGUID: +2ydj/F/RJup8avxNoamlg==
X-IPAS-Result: =?us-ascii?q?A0AoAAD3aBJr/9VK/pBaHQEBAQEJARIBBQUBgXwIAQsBg?=
 =?us-ascii?q?lZ1YUJJjHSHOIIhA4tmEJI0gX4PAQEBD0QNBAEBhD9GAo4kAiY0CQ4BAgQDA?=
 =?us-ascii?q?gMBAQEBAQEBAQEBAQEKAQEFAQEBAgEHBYEOE4ZPDZASAQIBAzIBGAE9HAMBA?=
 =?us-ascii?q?i8gCyMIEAmDAgGCOgM3AgERuHWCLIEBgykBPwJDUNhMDXKBaAELFAGBOAGFQ?=
 =?us-ascii?q?YMAhSddGAGEficbgUlEgRWDaoEFgRpCAQGBOIZuBIMugVSNEQKBSIlVSIEeA?=
 =?us-ascii?q?1ksAVUTDQoLBwWBaAM1EioVbjIdgSM7F4EHGwYFgRyBHoESgQNbgSsmXiGBB?=
 =?us-ascii?q?oF2AoJRggACAUZBDgdFUwklQxJHJCIIEgkBExosCoEaNTwJJj8VDGcLGgVhC?=
 =?us-ascii?q?AINDHI5EDAcJC8FFyY8GweBDCcdGxcOAigGFSELgQsaBQc0GA1IESw3FRkEP?=
 =?us-ascii?q?m4HlHqDHxZlEwElBQGBGxk4OJM/kj6gIHGELYwljz+FfBozhASBV5JDklULm?=
 =?us-ascii?q?H2OC4QLkWEYUIRrgWg8gUcLB00jFYMiCUoZD44rAgwLg2CBf4NlyCkkNQIJM?=
 =?us-ascii?q?gEBBwIHDgMLgWiEYYsggX8BAQ?=
IronPort-Data: A9a23:tOB5BaJKMy6+gydqFE+RhpQlxSXFcZb7ZxGr2PjKsXjdYENShD1Um
 2MWUG6POq3bM2T3f4wgbNu/oEwAsZSBx4IxGlQd+CA2RRqmiyZq6fd1j6vUF3nPRiEWZBs/t
 63yUvGZcoZpCCea9k3wWlTYhSEU/bmSQbbhA/LzNCl0RAt1IA8skhsLd9QR2uaEuvDnRVnc0
 T/Oi5eHYgH8gWYoajt8B5+r8XuDgtyj4Fv0gXRmDRx7lAe2v2UYCpsZOZawIxPQKqFIHvS3T
 vr017qw+GXU5X8FUrtJRZ6iLyXm6paLVeS/oiI+t5qK23CulQRuukoPD8fwXG8M49m/c3+d/
 /0W3XC4YV9B0qQhA43xWTEAe811FfUuFLMqvRFTvOTLp3AqfUcAzN01UXlrYacK/d9oLkpey
 v4eMW9TSBWc0rfeLLKTEoGAh+wqIdOuOMYUvWttiGiDS/0nWpvEBa7N4Le03h9p2pwIR6uCI
 ZVFL2A2N3wsYDUXUrsTIJgklfajhmTlWzZZs1mS46Ew5gA/ySQvjOWwaoSOIbRmQ+0WxFeUp
 CXouF7bHwlKPcKP7z2M93aj07qncSTTHdh6+KeD3vlyjVuew2YeBBEbWR63rOe0jma6WslDM
 AoT4icooK04+UCnQ9W7WAe3yENopTYVVsAVF6gx7xuAj/OOpQ2YHWMDCDVGbbTKqfMLeNDj7
 XfR9/uBONClmOT9pa61nltMkQ6PBA==
IronPort-HdrOrdr: A9a23:Hxp/4Kn63jxY1DM0RrxSE+ZJrs7pDfIA3DAbv31ZSRFFG/Fw8P
 re+MjzuiWbtN98YhwdcJW7Scq9qBDnhPtICPcqXItKNTOO0ADDEGgh1/qB/9SKIULDH4BmuZ
 uIC5IfNPTASX5nkM39/A60V/wkwNWB7eSUoN229QYLcemvAJsQljuQzW2gYytLeDU=
X-Talos-CUID: 9a23:XHlkAG02C6iPT3J78Yjpo7xfQZ0dLyH33nDpPGCTGVlrTqTKF3mV5/Yx
X-Talos-MUID: 9a23:ri+JtwY8bBKz8OBT9GX9iDMlGoBSwbm2WEkTgbMBssyAOnkl
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,78,1794873600"; 
   d="scan'208";a="64552633"
Received: from aer-l-core-12.cisco.com ([144.254.74.213])
  by aer-iport-1.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 04 Dec 2026 07:23:42 +0000
Received: from sjc-ads-22316.cisco.com (sjc-ads-22316.cisco.com [171.70.24.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-12.cisco.com (Postfix) with ESMTPS id 76E7518000210
	for <openembedded-devel@lists.openembedded.org>; Fri,  4 Dec 2026 07:23:42 +0000 (GMT)
Received: by sjc-ads-22316.cisco.com (Postfix, from userid 1893719)
	id 1C2AECC1289; Thu,  3 Dec 2026 23:23:41 -0800 (PST)
From: Bansi Raychura <braychur@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][blacksail][PATCH 2/2] python3-gunicorn: fix CVE-2026-134821
Date: Thu,  3 Dec 2026 23:23:40 -0800
Message-Id: <20261204072340.1645263-2-braychur@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261204072340.1645263-1-braychur@cisco.com>
References: <20261204072340.1645263-1-braychur@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-22316.cisco.com [171.70.24.48];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 171.70.24.48, sjc-ads-22316.cisco.com
X-Outbound-Node: aer-l-core-12.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 07:23:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134014
Content-Type: text/plain; charset="utf-8"

Backport the Gunicorn 27.0.0 fixes for CVE-2026-134821 to 26.2.0.
The upstream fixes are in [1] and the public CVE record is in
[2]. The embedded patches preserve individual commit provenance.

The python3-gunicorn package built successfully with this patch, and
its ptest suite passed.

[1] https://github.com/benoitc/gunicorn/commit/3007d5240e55190f85fff7180168d5aaa8377f30
[2] https://nvd.nist.gov/vuln/detail/CVE-2026-134821

Signed-off-by: Bansi Raychura <braychur@cisco.com>
---
 .../python3-gunicorn/CVE-2026-134821.patch    | 222 ++++++++++++++++++
 .../python/python3-gunicorn_26.2.0.bb         |   1 +
 2 files changed, 223 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-gunicorn/CVE-2026-134821.patch

diff --git a/meta-python/recipes-devtools/python/python3-gunicorn/CVE-2026-134821.patch b/meta-python/recipes-devtools/python/python3-gunicorn/CVE-2026-134821.patch
new file mode 100644
index 0000000000..784dfedbc0
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-gunicorn/CVE-2026-134821.patch
@@ -0,0 +1,222 @@
+From b3a3520f173b6f5f80b7e5c532e10f4dc20126c7 Mon Sep 17 00:00:00 2001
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
+Backport Changes:
+- Backported upstream commit 3007d5240e55190f85fff7180168d5aaa8377f30.
+  The From hash identifies this adapted 26.2.0 backport commit.
+- Adapt the line-limit tests to 26.2.0 using independent configured
+  and fallback bounds plus raw unterminated requests.
+
+Signed-off-by: Bansi Raychura <braychur@cisco.com>
+---
+ gunicorn/asgi/parser.py              | 51 +++++++++++++++++++++---
+ tests/test_asgi_parser_validation.py | 59 ++++++++++++++++++++++++++++
+ 2 files changed, 105 insertions(+), 5 deletions(-)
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
+index e80ceda..6b7fa1d 100644
+--- a/tests/test_asgi_parser_validation.py
++++ b/tests/test_asgi_parser_validation.py
+@@ -14,6 +14,7 @@ from gunicorn.asgi.parser import (
+     PythonProtocol,
+     InvalidHeader,
+     InvalidHeaderName,
++    LimitRequestHeaders,
+     InvalidChunkSize,
+     ChunkMissingTerminator,
+     UnsupportedTransferCoding,
+@@ -529,3 +530,61 @@ class TestChunkTerminator:
+ 
+         assert parser.is_complete
+         assert b"".join(body_chunks) == b"helloABC"
++
++
++@pytest.mark.parametrize("limit", [0, 32])
++@pytest.mark.parametrize("step, chunk_state, fallback, error_name", [
++    ("_parse_request_line", None, 1_048_576, "LimitRequestLine"),
++    ("_parse_headers", None, 8190, "LimitRequestHeaders"),
++    ("_parse_chunked_body", "size", 8190, "InvalidChunkSize"),
++    ("_parse_chunked_body", "trailer", 8190, "LimitRequestHeaders"),
++])
++def test_line_readers_enforce_bounds(limit, step, chunk_state, fallback, error_name):
++    from gunicorn.asgi import parser as parser_module
++
++    protocol = PythonProtocol(limit_request_line=limit, limit_request_field_size=limit)
++    if chunk_state is not None:
++        protocol._chunk_state = chunk_state
++    # One extra byte may be the first byte of a split separator.
++    protocol._buffer = bytearray(b"X" * ((limit or fallback) + 1))
++    read_line = getattr(protocol, step)
++    assert read_line() is False
++
++    protocol._buffer.extend(b"X")
++    with pytest.raises(getattr(parser_module, error_name)):
++        read_line()
++
++
++@pytest.mark.parametrize("raw_request,error_name", [
++    (b"X" * 34, "LimitRequestLine"),
++    (b"GET / HTTP/1.1\r\nHost: a\r\nX-Long: " + b"X" * 34,
++     "LimitRequestHeaders"),
++    (b"POST / HTTP/1.1\r\nHost: a\r\nTransfer-Encoding: chunked\r\n\r\n"
++     + b"F" * 34, "InvalidChunkSize"),
++    (b"POST / HTTP/1.1\r\nHost: a\r\nTransfer-Encoding: chunked\r\n\r\n"
++     b"0\r\nX-Long: " + b"X" * 34, "LimitRequestHeaders"),
++])
++def test_unterminated_lines_rejected_from_requests(raw_request, error_name):
++    from gunicorn.asgi import parser as parser_module
++
++    parser = PythonProtocol(limit_request_line=32, limit_request_field_size=32)
++    with pytest.raises(getattr(parser_module, error_name)):
++        parser.feed(raw_request)
++
++
++class TestUnterminatedLineBounds:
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
+-- 
+2.35.6
+
diff --git a/meta-python/recipes-devtools/python/python3-gunicorn_26.2.0.bb b/meta-python/recipes-devtools/python/python3-gunicorn_26.2.0.bb
index 1ec1c92809..b9c3d52667 100644
--- a/meta-python/recipes-devtools/python/python3-gunicorn_26.2.0.bb
+++ b/meta-python/recipes-devtools/python/python3-gunicorn_26.2.0.bb
@@ -15,6 +15,7 @@ SRC_URI += " \
 	file://CVE-2026-134820_p2.patch \
 	file://CVE-2026-134820_p3.patch \
 	file://CVE-2026-134820_p4.patch \
+	file://CVE-2026-134821.patch \
 "
 
 # python-misc for wsgiref
-- 
2.35.6

