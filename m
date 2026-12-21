Received: from rcdn-iport-9.cisco.com (rcdn-iport-9.cisco.com [173.37.86.80])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.51124.1797864583835899194
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 06:49:44 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=QmD86Pr1;
 spf=pass (domain: cisco.com, ip: 173.37.86.80, mailfrom: asparmar@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=29657; q=dns/txt;
  s=iport01; t=1797864583; x=1799074183;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=CFwmsooCebmOL4qCr7+xiKjShk/5HgKMnvmX3ahe4lc=;
  b=QmD86Pr1EKe2Ibcg1bUa415e4Y6JEznFuIe5Sjac7XviVkciQtpfn4Yx
   +owHXpMQiVODvE7SKgajE/uG+PQIvYCQIyHhQYpn8fCI7WfS672K0KvWF
   TLQ4VN2HsK14ziHlYcr36OQTF0B/IQcQ1Qab4+24Ts9K+cX+OvkABpc6x
   57gYEQpqDKmUMYUXgHtjEEX8/+g311ExuEw6Q7sDunQeIIUO+kGVzTYab
   AoxdaN/1s5i1dVSbMwAzk5w3+angU85o6y6tcvlhaEle/YwKgoUTeLDYu
   MidZLFGTNiSPVBqdyW0sld26F/OzU3+CIJPdhb2Hn6aK9XUCXrSrWmCas
   A==;
X-CSE-ConnectionGUID: KBZgkykGTjSCxqQftSJW/g==
X-CSE-MsgGUID: KIY5rhw7TgmypiQslE8ptw==
X-IPAS-Result: =?us-ascii?q?A0ACAADZOylr/43/Ja1aGQEBAQEBAQEBAQEBAQEBAQEBA?=
 =?us-ascii?q?RIBAQEBAQEBAQEBAQGBfAQBAQEBAQsBglZ1YUJJA4RWiBuHOIIhA4MdjjOMW?=
 =?us-ascii?q?RSBagsBAQEPNw0EAQGEP0YCjiYCJjQJDgECBgUBAQEBAQoBAQUBAQECAQcFg?=
 =?us-ascii?q?Q4ThhUIMg2QEgECAQMaCQQLARkbIgkTAgEBAgMCERUCAiQHIwgZgwIBgnEDA?=
 =?us-ascii?q?gERokabJHp/M4EBgyqBVNs0AQsUAYEKLgGBcoNPgyIBhQddGAFEhDwnGxuBc?=
 =?us-ascii?q?oEVg2qBBYFcAoEZHxBXgx2CagSCIoEMgVSBAYwJAoFHihlIgQIcA1ksAVUTD?=
 =?us-ascii?q?QoLBwWBaAM1EioVbjIdgSM7Fy9YGwYFgRyBHoESgQNbgSsmXiGBBoF1AoJQg?=
 =?us-ascii?q?gACAUZBDgdFUwklQxJHJCIIEgkBExosCoEaNTwJJj8VDGcLGgVgCAINDG85E?=
 =?us-ascii?q?DAcJC8FFyY8GweBDCccGhYOAiUGEx8LgQMYBQdoBxUnGQUYDUgRLDcVGQQ9A?=
 =?us-ascii?q?W4HlUOCdC0OLxwiEwEqARdAXTREDhQskmkBQ5F6oREKKIN7jCaVPBozhASBV?=
 =?us-ascii?q?5JDklULmH2OC4kIjF0gAxY3hGuBaDyBWXAVO4JnCUoZD4M4inMOC4NghWTId?=
 =?us-ascii?q?yQ1AgkDLwEBBwIHDgMLgWiQAAEDJIFYAQE?=
IronPort-Data: A9a23:xbwZS69ex+UF9X/bMS8HDrUD0H+TJUtcMsCJ2f8bNWPcYEJGY0x3x
 zZKDTrQbvfZMWP3c990adnn9xlQ78DTy9BhTVc4/HxEQiMRo6IpJzg2wmQcns+2BpeeJK6yx
 5xGMrEsFOhtEDmB4E/rYuK8xZVF/fngbqLmD+LZMTxGSwZhSSMw4TpugOdRbrRA2bBVOCvT/
 4mjyyHjEAX9gWAtaDhNs/vrRC5H5ZwehhtJ5jTSWtgT1LPuvyF9JI4SI6i3M0z5TuF8dsamR
 /zOxa2O5WjQ+REgELuNyt4XpWVTH9Y+lSDX4pZnc/DKbipq/0Te4Y5nXBYoUnq7vh3S9zxHJ
 HqhgrTrIeshFvWkdO3wyHC0GQkmVUFN0OevzXRSLaV/wmWeG0YAzcmCA2kVF78X+fd0Ll1Mz
 tcIMQkDciuhuKW5lefTpulE3qzPLeHxN48Z/3UlxjbDALN+HdbIQr7B4plT2zJYasJmRKmFI
 ZFGL2AyMVKZP0Qn1lQ/UPrSmM+hnWH2aThRsnqepLE85C7YywkZPL3FbYeLK4LWHZ8K9qqej
 kHnzjnjAg5FCNOa2CKEy2moq7/XgTyuDer+E5X9rJaGmma7wXQeDhATX1a3rfS1z0KzRd9bA
 0gV4TY1668q+UqmS9PwUxG1rDiDpBF0ZjZLO/cx5AfIzu/f5ByUQzBYCDVAc9ch8sQxQFTGy
 2O0oj8gPhQ32JX9dJ5X3u78Qe+aUcTNEVI/WA==
IronPort-HdrOrdr: A9a23:Z+stTqAV1AA2yHHlHemO55DYdb4zR+YMi2TDsHoBLiC9E/bo8/
 xG88506faZslsssTQb6LO90cq7MBbhHOBOgLX5VI3KNGKNhILrFvAB0WKI+VLd8kPFmtK1rZ
 0BT4FOTPvtEFN9kcH2pCO8E9om3Z271ZrAv5a585+oJjsaE52JKGxCe3+mLnE=
X-Talos-CUID: 9a23:x/zvV2EcdPAMuKwXqmJE3nwbGdEmXUHf91zAOna2FV1Ld/qaHAo=
X-Talos-MUID: =?us-ascii?q?9a23=3A4Ymmhw9LNX+IzFKKIxoUJvuQf+RJ0vm0CF9SrZo?=
 =?us-ascii?q?DqtGFDDd0FmeFkCviFw=3D=3D?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="556964027"
Received: from rcdn-l-core-04.cisco.com ([173.37.255.141])
  by rcdn-iport-9.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 21 Dec 2026 14:49:42 +0000
Received: from sjc-ads-20495.cisco.com (sjc-ads-20495.cisco.com [171.70.188.248])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (4096 bits) client-digest SHA256)
	(Client CN "ciscoit-managed-infra-smtp-auth.cisco.com", Issuer "Internal Private TLS SubCA" (verified OK))
	by rcdn-l-core-04.cisco.com (Postfix) with ESMTPS id 76A3A180005FF
	for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 14:49:42 +0000 (GMT)
Received: by sjc-ads-20495.cisco.com (Postfix, from userid 1877012)
	id 1F547CBF222; Mon, 21 Dec 2026 06:49:42 -0800 (PST)
From: "Ashishkumar Parmar X (asparmar - E INFOCHIPS PRIVATE LIMITED at Cisco)" <asparmar@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][scarthgap][PATCH 4/4] python3-aiohttp: fix CVE-2026-128132
Date: Mon, 21 Dec 2026 06:49:34 -0800
Message-Id: <20261221144934.2837943-4-asparmar@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261221144934.2837943-1-asparmar@cisco.com>
References: <20261221144934.2837943-1-asparmar@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: VERIFIED;sjc-ads-20495.cisco.com [171.70.188.248];TLSv1.3;TLS_AES_256_GCM_SHA384;256;ciscoit-managed-infra-smtp-auth.cisco.com
X-Outbound-SMTP-Client: 171.70.188.248, sjc-ads-20495.cisco.com
X-Outbound-Node: rcdn-l-core-04.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 14:49:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134761
Content-Type: text/plain; charset="utf-8"

From: Ashishkumar Parmar <asparmar@cisco.com>

This backports the upstream WebSocket queue limit to the current
parser. Each queued message carries a size charge, parsing stops at
the queue limit, and buffered frames resume as consumers drain it.
Client and server responses retain the parser across connection loss.
The patch includes adapted parser and socket regressions.

Charge decoded text by the UTF-8 payload byte count, including after
decompression. Add multibyte backpressure regressions for compressed
and uncompressed frames.

The aiohttp security advisory [2] lists commit [1] as the
stable-branch fix for this CVE.

[1] https://github.com/aio-libs/aiohttp/commit/0ae507423f681161efa77d20052b4054397c7fb6
[2] https://github.com/aio-libs/aiohttp/security/advisories/GHSA-5rmc-48h2-hvcm

Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
---
 .../python3-aiohttp/CVE-2026-128132.patch     | 845 ++++++++++++++++++
 .../python/python3-aiohttp_3.9.5.bb           |   1 +
 2 files changed, 846 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-128132.patch

diff --git a/meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-128132.patch b/meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-128132.patch
new file mode 100644
index 000000000..8704402c3
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-128132.patch
@@ -0,0 +1,845 @@
+From 1e8304a5db594ffb0dddf8389c1f1d182f7b884b Mon Sep 17 00:00:00 2001
+From: Sam Bull <git@sambull.org>
+Date: Fri, 28 Aug 2026 16:59:56 +0100
+Subject: [PATCH] Fix memory consumption on empty/small messages (#13393)
+ (#13545) (#13546)
+
+(cherry picked from commit 5e54037933fa8422be5fa8a2002d118ed2d4e5e0)
+
+CVE: CVE-2026-128132
+Upstream-Status: Backport [https://github.com/aio-libs/aiohttp/commit/0ae507423f681161efa77d20052b4054397c7fb6]
+
+Backport Changes:
+- The current source uses aiohttp/http_websocket.py rather than the
+  upstream aiohttp/_websocket/reader_py.py and reader_c.pxd. Port the
+  message overhead, incremental frame parsing, stashed-tail replay,
+  and response-owned parser lifetime to the current classes.
+- Preserve the current parser constructors and WebSocket response APIs.
+- Charge text messages by their post-decompression UTF-8 byte length
+  and cover multibyte frames with and without compression.
+- Adapt parser, high-water and low-water behavior, in-flight data,
+  raw client/server connection-loss and parser-lifetime, normal-close,
+  and error-path regressions to the current test framework.
+  Omit tests specific to the newer C-reader source layout.
+- Omit CHANGES/13393.breaking.rst and CHANGES/13393.bugfix.rst,
+  which contain upstream release notes only.
+
+Co-authored-by: J. Nick Koston <nick@koston.org>
+Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
+---
+ aiohttp/client.py                      |  18 ++-
+ aiohttp/client_ws.py                   |  22 ++-
+ aiohttp/http_websocket.py              |  78 +++++++--
+ aiohttp/web_ws.py                      |  10 +-
+ tests/test_client_ws_functional.py     |  90 ++++++++++-
+ tests/test_web_websocket_functional.py |  99 ++++++++++++
+ tests/test_websocket_parser.py         | 221 +++++++++++++++++++++++++++
+ 7 files changed, 511 insertions(+), 27 deletions(-)
+
+diff --git a/aiohttp/client.py b/aiohttp/client.py
+index 7a8b280..c36dba8 100644
+--- a/aiohttp/client.py
++++ b/aiohttp/client.py
+@@ -86,8 +86,13 @@ from .helpers import (
+     strip_auth_from_url,
+ )
+ from .http import WS_KEY, HttpVersion, WebSocketReader, WebSocketWriter
+-from .http_websocket import WSHandshakeError, WSMessage, ws_ext_gen, ws_ext_parse
+-from .streams import FlowControlDataQueue
++from .http_websocket import (
++    WebSocketDataQueue,
++    WSHandshakeError,
++    WSMessage,
++    ws_ext_gen,
++    ws_ext_parse,
++)
+ from .tracing import Trace, TraceConfig
+ from .typedefs import JSONEncoder, LooseCookies, LooseHeaders, StrOrURL
+ 
+@@ -948,10 +953,11 @@ class ClientSession:
+             assert conn_proto is not None
+             transport = conn.transport
+             assert transport is not None
+-            reader: FlowControlDataQueue[WSMessage] = FlowControlDataQueue(
++            reader: WebSocketDataQueue = WebSocketDataQueue(
+                 conn_proto, 2**16, loop=self._loop
+             )
+-            conn_proto.set_parser(WebSocketReader(reader, max_msg_size), reader)
++            parser = WebSocketReader(reader, max_msg_size)
++            conn_proto.set_parser(parser, reader)
+             writer = WebSocketWriter(
+                 conn_proto,
+                 transport,
+@@ -963,7 +969,7 @@ class ClientSession:
+             resp.close()
+             raise
+         else:
+-            return self._ws_response_class(
++            ws_resp = self._ws_response_class(
+                 reader,
+                 writer,
+                 protocol,
+@@ -977,6 +983,8 @@ class ClientSession:
+                 compress=compress,
+                 client_notakeover=notakeover,
+             )
++            ws_resp._parser = parser
++            return ws_resp
+ 
+     def _prepare_headers(self, headers: Optional[LooseHeaders]) -> "CIMultiDict[str]":
+         """Add default headers and transform it to CIMultiDict"""
+diff --git a/aiohttp/client_ws.py b/aiohttp/client_ws.py
+index d9c74a3..7bd3436 100644
+--- a/aiohttp/client_ws.py
++++ b/aiohttp/client_ws.py
+@@ -15,7 +15,7 @@ from .http import (
+     WSMessage,
+     WSMsgType,
+ )
+-from .http_websocket import WebSocketWriter  # WSMessage
++from .http_websocket import WebSocketReader, WebSocketWriter
+ from .streams import EofStream, FlowControlDataQueue
+ from .typedefs import (
+     DEFAULT_JSON_DECODER,
+@@ -52,6 +52,7 @@ class ClientWebSocketResponse:
+ 
+         self._writer = writer
+         self._reader = reader
++        self._parser: Optional[WebSocketReader] = None
+         self._protocol = protocol
+         self._closed = False
+         self._closing = False
+@@ -113,12 +114,16 @@ class ClientWebSocketResponse:
+                 else 5,
+             )
+ 
++    def _close_response(self) -> None:
++        self._parser = None
++        self._response.close()
++
+     def _pong_not_received(self) -> None:
+         if not self._closed:
+             self._closed = True
+             self._close_code = WSCloseCode.ABNORMAL_CLOSURE
+             self._exception = asyncio.TimeoutError()
+-            self._response.close()
++            self._close_response()
+ 
+     @property
+     def closed(self) -> bool:
+@@ -193,16 +198,16 @@ class ClientWebSocketResponse:
+                 await self._writer.close(code, message)
+             except asyncio.CancelledError:
+                 self._close_code = WSCloseCode.ABNORMAL_CLOSURE
+-                self._response.close()
++                self._close_response()
+                 raise
+             except Exception as exc:
+                 self._close_code = WSCloseCode.ABNORMAL_CLOSURE
+                 self._exception = exc
+-                self._response.close()
++                self._close_response()
+                 return True
+ 
+             if self._close_code:
+-                self._response.close()
++                self._close_response()
+                 return True
+ 
+             while True:
+@@ -211,17 +216,17 @@ class ClientWebSocketResponse:
+                         msg = await self._reader.read()
+                 except asyncio.CancelledError:
+                     self._close_code = WSCloseCode.ABNORMAL_CLOSURE
+-                    self._response.close()
++                    self._close_response()
+                     raise
+                 except Exception as exc:
+                     self._close_code = WSCloseCode.ABNORMAL_CLOSURE
+                     self._exception = exc
+-                    self._response.close()
++                    self._close_response()
+                     return True
+ 
+                 if msg.type == WSMsgType.CLOSE:
+                     self._close_code = msg.data
+-                    self._response.close()
++                    self._close_response()
+                     return True
+         else:
+             return False
+@@ -255,6 +260,7 @@ class ClientWebSocketResponse:
+                 await self.close()
+                 return WSMessage(WSMsgType.CLOSED, None, None)
+             except ClientError:
++                self._parser = None
+                 self._closed = True
+                 self._close_code = WSCloseCode.ABNORMAL_CLOSURE
+                 return WS_CLOSED_MESSAGE
+diff --git a/aiohttp/http_websocket.py b/aiohttp/http_websocket.py
+index 6d95f38..36048c1 100644
+--- a/aiohttp/http_websocket.py
++++ b/aiohttp/http_websocket.py
+@@ -6,6 +6,7 @@ import json
+ import random
+ import re
+ import sys
++import weakref
+ import zlib
+ from enum import IntEnum
+ from struct import Struct
+@@ -13,6 +14,7 @@ from typing import (
+     Any,
+     Callable,
+     Final,
++    Iterator,
+     List,
+     NamedTuple,
+     Optional,
+@@ -26,7 +28,8 @@ from typing import (
+ from .base_protocol import BaseProtocol
+ from .compression_utils import ZLibCompressor, ZLibDecompressor
+ from .helpers import NO_EXTENSIONS, set_exception
+-from .streams import DataQueue
++from .log import ws_logger
++from .streams import DataQueue, FlowControlDataQueue
+ 
+ __all__ = (
+     "WS_CLOSED_MESSAGE",
+@@ -105,6 +108,41 @@ PACK_LEN3 = Struct("!BBQ").pack
+ PACK_CLOSE_CODE = Struct("!H").pack
+ MSG_SIZE: Final[int] = 2**14
+ DEFAULT_LIMIT: Final[int] = 2**16
++MSG_SIZE_OVERHEAD: Final[int] = 128
++
++
++class WebSocketDataQueue(FlowControlDataQueue["WSMessage"]):
++    """Account for each message and retain backpressure while parsing stalls."""
++
++    def __init__(
++        self, protocol: BaseProtocol, limit: int, *, loop: asyncio.AbstractEventLoop
++    ) -> None:
++        super().__init__(protocol, limit, loop=loop)
++        self._stalled_reader: Optional["weakref.ReferenceType[WebSocketReader]"] = None
++
++    def feed_data(self, data: "WSMessage", size: int = 0) -> None:
++        super().feed_data(data, size + MSG_SIZE_OVERHEAD)
++
++    async def read(self) -> "WSMessage":
++        try:
++            return await DataQueue.read(self)
++        finally:
++            if self._stalled_reader is not None and self._size <= self._limit // 2:
++                reader = self._stalled_reader()
++                if reader is not None:
++                    reader.feed_data(b"")
++                else:
++                    self._stalled_reader = None
++                    message = "WebSocketReader was collected while parsing was stalled"
++                    ws_logger.warning(message)
++                    if self._exception is None:
++                        self.set_exception(RuntimeError(message))
++            if (
++                self._stalled_reader is None
++                and self._size < self._limit
++                and self._protocol._reading_paused
++            ):
++                self._protocol.resume_reading()
+ 
+ 
+ class WSMessage(NamedTuple):
+@@ -318,7 +356,12 @@ class WebSocketReader:
+             return True, b""
+ 
+     def _feed_data(self, data: bytes) -> Tuple[bool, bytes]:
+-        for fin, opcode, payload, compressed in self.parse_frame(data):
++        frames = (
++            self._iter_frames(data, backpressure=True)
++            if isinstance(self.queue, WebSocketDataQueue)
++            else self.parse_frame(data)
++        )
++        for fin, opcode, payload, compressed in frames:
+             if compressed and not self._decompressobj:
+                 self._decompressobj = ZLibDecompressor(suppress_deflate_header=True)
+             if opcode == WSMsgType.CLOSE:
+@@ -413,7 +456,7 @@ class WebSocketReader:
+                         try:
+                             text = payload_merged.decode("utf-8")
+                             self.queue.feed_data(
+-                                WSMessage(WSMsgType.TEXT, text, ""), len(text)
++                                WSMessage(WSMsgType.TEXT, text, ""), len(payload_merged)
+                             )
+                         except UnicodeDecodeError as exc:
+                             raise WebSocketError(
+@@ -431,7 +474,14 @@ class WebSocketReader:
+         self, buf: bytes
+     ) -> List[Tuple[bool, Optional[int], bytearray, Optional[bool]]]:
+         """Return the next frame from the socket."""
+-        frames = []
++        return list(self._iter_frames(buf))
++
++    def _iter_frames(
++        self, buf: bytes, *, backpressure: bool = False
++    ) -> Iterator[Tuple[bool, Optional[int], bytearray, Optional[bool]]]:
++        """Yield frames so queue pressure can stop parsing the current read."""
++        if backpressure:
++            self.queue._stalled_reader = None
+         if self._tail:
+             buf, self._tail = self._tail + buf, b""
+ 
+@@ -439,6 +489,14 @@ class WebSocketReader:
+         buf_length = len(buf)
+ 
+         while True:
++            if (
++                backpressure
++                and start_pos < buf_length
++                and self.queue._size > self.queue._limit
++            ):
++                self.queue._stalled_reader = weakref.ref(self)
++                break
++
+             # read header
+             if self._state == WSParserState.READ_HEADER:
+                 if buf_length - start_pos >= 2:
+@@ -598,19 +656,19 @@ class WebSocketReader:
+                         assert self._frame_mask is not None
+                         _websocket_mask(self._frame_mask, payload)
+ 
+-                    frames.append(
+-                        (self._frame_fin, self._frame_opcode, payload, self._compressed)
+-                    )
+-
+                     self._frame_payload = bytearray()
+                     self._state = WSParserState.READ_HEADER
++                    yield (
++                        self._frame_fin,
++                        self._frame_opcode,
++                        payload,
++                        self._compressed,
++                    )
+                 else:
+                     break
+ 
+         self._tail = buf[start_pos:]
+ 
+-        return frames
+-
+ 
+ class WebSocketWriter:
+     def __init__(
+diff --git a/aiohttp/web_ws.py b/aiohttp/web_ws.py
+index 9fe6652..7d86bc6 100644
+--- a/aiohttp/web_ws.py
++++ b/aiohttp/web_ws.py
+@@ -25,6 +25,7 @@ from .http import (
+     ws_ext_gen,
+     ws_ext_parse,
+ )
++from .http_websocket import WebSocketDataQueue
+ from .log import ws_logger
+ from .streams import EofStream, FlowControlDataQueue
+ from .typedefs import JSONDecoder, JSONEncoder
+@@ -76,6 +77,7 @@ class WebSocketResponse(StreamResponse):
+         self._ws_protocol: Optional[str] = None
+         self._writer: Optional[WebSocketWriter] = None
+         self._reader: Optional[FlowControlDataQueue[WSMessage]] = None
++        self._parser: Optional[WebSocketReader] = None
+         self._closed = False
+         self._closing = False
+         self._conn_lost = 0
+@@ -267,10 +269,11 @@ class WebSocketResponse(StreamResponse):
+ 
+         loop = self._loop
+         assert loop is not None
+-        self._reader = FlowControlDataQueue(request._protocol, 2**16, loop=loop)
+-        request.protocol.set_parser(
+-            WebSocketReader(self._reader, self._max_msg_size, compress=self._compress)
++        self._reader = WebSocketDataQueue(request._protocol, 2**16, loop=loop)
++        self._parser = WebSocketReader(
++            self._reader, self._max_msg_size, compress=self._compress
+         )
++        request.protocol.set_parser(self._parser)
+         # disable HTTP keepalive for WebSocket
+         request.protocol.keep_alive(False)
+ 
+@@ -431,6 +434,7 @@ class WebSocketResponse(StreamResponse):
+ 
+     def _close_transport(self) -> None:
+         """Close the transport."""
++        self._parser = None
+         if self._req is not None and self._req.transport is not None:
+             self._req.transport.close()
+ 
+diff --git a/tests/test_client_ws_functional.py b/tests/test_client_ws_functional.py
+index 6270675..f3c76e3 100644
+--- a/tests/test_client_ws_functional.py
++++ b/tests/test_client_ws_functional.py
+@@ -1,11 +1,14 @@
+ import asyncio
++import base64
++import gc
++import hashlib
+ import sys
+ 
+ import pytest
+ 
+ import aiohttp
+ from aiohttp import hdrs, web
+-from aiohttp.http import WSCloseCode
++from aiohttp.http import WS_KEY, WSCloseCode, WSMsgType
+ 
+ if sys.version_info >= (3, 11):
+     import asyncio as async_timeout
+@@ -13,6 +16,91 @@ else:
+     import async_timeout
+ 
+ 
++async def test_client_stashed_frames_survive_connection_loss() -> None:
++    sent = 2000
++    writers = []
++
++    async def raw_server(reader, writer) -> None:
++        writers.append(writer)
++        request = await reader.readuntil(b"\r\n\r\n")
++        key = next(
++            line.split(b":", 1)[1].strip()
++            for line in request.split(b"\r\n")
++            if line.lower().startswith(b"sec-websocket-key")
++        )
++        accept = base64.b64encode(hashlib.sha1(key + WS_KEY).digest())
++        writer.write(
++            b"HTTP/1.1 101 Switching Protocols\r\n"
++            b"Upgrade: websocket\r\n"
++            b"Connection: Upgrade\r\n"
++            b"Sec-WebSocket-Accept: " + accept + b"\r\n\r\n"
++            + b"\x81\x00" * sent
++        )
++        await writer.drain()
++
++    server = await asyncio.start_server(raw_server, "127.0.0.1", 0)
++    port = server.sockets[0].getsockname()[1]
++    try:
++        async with aiohttp.ClientSession() as session:
++            ws = await session.ws_connect(f"http://127.0.0.1:{port}/")
++            queue = ws._reader
++            for _ in range(1000):
++                if queue._stalled_reader is not None:
++                    break
++                await asyncio.sleep(0.01)
++            assert queue._stalled_reader is not None
++            assert ws._parser is queue._stalled_reader()
++            stalled = len(queue)
++
++            conn = ws._conn
++            assert conn is not None
++            protocol = conn.protocol
++            assert protocol is not None
++            assert protocol.transport is not None
++            protocol.transport.close()
++            for _ in range(1000):
++                if protocol._payload_parser is None:
++                    break
++                await asyncio.sleep(0)
++            assert protocol._payload_parser is None
++            for _ in range(3):
++                gc.collect()
++            assert ws._parser is queue._stalled_reader()
++
++            count = 0
++            for _ in range(sent):
++                message = await asyncio.wait_for(ws.receive(), 5)
++                if message.type is not WSMsgType.TEXT:
++                    break
++                count += 1
++            assert stalled < count == sent
++            terminal = await asyncio.wait_for(ws.receive(), 5)
++            assert terminal.type in (WSMsgType.CLOSED, WSMsgType.ERROR)
++            assert ws._parser is None
++    finally:
++        for writer in writers:
++            writer.close()
++            await writer.wait_closed()
++        server.close()
++        await server.wait_closed()
++
++
++async def test_client_close_releases_parser(aiohttp_client) -> None:
++    async def handler(request):
++        ws = web.WebSocketResponse()
++        await ws.prepare(request)
++        await ws.receive()
++        return ws
++
++    app = web.Application()
++    app.router.add_get("/", handler)
++    client = await aiohttp_client(app)
++    ws = await client.ws_connect("/")
++    assert ws._parser is not None
++    await ws.close()
++    assert ws._parser is None
++
++
+ async def test_send_recv_text(aiohttp_client) -> None:
+     async def handler(request):
+         ws = web.WebSocketResponse()
+diff --git a/tests/test_web_websocket_functional.py b/tests/test_web_websocket_functional.py
+index b471b13..6952097 100644
+--- a/tests/test_web_websocket_functional.py
++++ b/tests/test_web_websocket_functional.py
+@@ -2,6 +2,7 @@
+ 
+ import asyncio
+ import contextlib
++import gc
+ import sys
+ from typing import Any, Optional
+ 
+@@ -12,6 +13,104 @@ from aiohttp import web
+ from aiohttp.http import WSCloseCode, WSMsgType
+ 
+ 
++async def test_server_stashed_frames_survive_connection_loss() -> None:
++    sent = 2000
++    received = asyncio.get_running_loop().create_future()
++
++    async def handler(request):
++        ws = web.WebSocketResponse()
++        await ws.prepare(request)
++        try:
++            queue = ws._reader
++            assert queue is not None
++            for _ in range(1000):
++                if queue._stalled_reader is not None:
++                    break
++                await asyncio.sleep(0.01)
++            assert queue._stalled_reader is not None
++            assert ws._parser is queue._stalled_reader()
++            stalled = len(queue)
++
++            protocol = request.protocol
++            transport = protocol.transport
++            assert transport is not None
++            transport.close()
++            for _ in range(1000):
++                if protocol._payload_parser is None:
++                    break
++                await asyncio.sleep(0)
++            assert protocol._payload_parser is None
++            for _ in range(3):
++                gc.collect()
++            assert ws._parser is queue._stalled_reader()
++
++            count = 0
++            for _ in range(sent):
++                message = await asyncio.wait_for(ws.receive(), 5)
++                if message.type is not WSMsgType.TEXT:
++                    break
++                count += 1
++            if count == sent:
++                message = await asyncio.wait_for(ws.receive(), 5)
++            assert ws._parser is None
++            received.set_result((stalled, count, message.type))
++        except Exception as exc:
++            received.set_exception(exc)
++            raise
++        return ws
++
++    app = web.Application()
++    app.router.add_get("/ws", handler)
++    runner = web.AppRunner(app)
++    await runner.setup()
++    site = web.TCPSite(runner, "127.0.0.1", 0)
++    await site.start()
++    port = site._server.sockets[0].getsockname()[1]
++    try:
++        reader, writer = await asyncio.open_connection("127.0.0.1", port)
++        try:
++            writer.write(
++                b"GET /ws HTTP/1.1\r\n"
++                b"Host: localhost\r\n"
++                b"Upgrade: websocket\r\n"
++                b"Connection: Upgrade\r\n"
++                b"Sec-WebSocket-Key: dGhlIHNhbXBsZSBub25jZQ==\r\n"
++                b"Sec-WebSocket-Version: 13\r\n\r\n"
++            )
++            await writer.drain()
++            await asyncio.wait_for(reader.readuntil(b"\r\n\r\n"), 5)
++            writer.write(b"\x81\x80\x00\x00\x00\x00" * sent)
++            await writer.drain()
++            stalled, count, terminal_type = await asyncio.wait_for(received, 10)
++            assert stalled < count == sent
++            assert terminal_type in (WSMsgType.CLOSED, WSMsgType.CLOSING, WSMsgType.ERROR)
++        finally:
++            writer.close()
++            with contextlib.suppress(ConnectionResetError):
++                await writer.wait_closed()
++    finally:
++        await runner.cleanup()
++
++
++async def test_server_close_releases_parser(aiohttp_client) -> None:
++    released = asyncio.get_running_loop().create_future()
++
++    async def handler(request):
++        ws = web.WebSocketResponse()
++        await ws.prepare(request)
++        assert ws._parser is not None
++        await ws.close()
++        released.set_result(ws._parser is None)
++        return ws
++
++    app = web.Application()
++    app.router.add_get("/", handler)
++    client = await aiohttp_client(app)
++    ws = await client.ws_connect("/")
++    await ws.receive()
++    assert await asyncio.wait_for(released, 5)
++
++
+ async def test_websocket_can_prepare(loop, aiohttp_client) -> None:
+     async def handler(request):
+         ws = web.WebSocketResponse()
+diff --git a/tests/test_websocket_parser.py b/tests/test_websocket_parser.py
+index b9efe9d..6379fdd 100644
+--- a/tests/test_websocket_parser.py
++++ b/tests/test_websocket_parser.py
+@@ -1,3 +1,4 @@
++import gc
+ import pickle
+ import random
+ import struct
+@@ -15,6 +16,7 @@ from aiohttp.http_websocket import (
+     PACK_LEN1,
+     PACK_LEN2,
+     PACK_LEN3,
++    WebSocketDataQueue,
+     WebSocketReader,
+     _websocket_mask,
+ )
+@@ -86,6 +88,225 @@ def parser(out):
+     return WebSocketReader(out, 4 * 1024 * 1024)
+ 
+ 
++def make_backpressured_parser(loop, limit=512):
++    protocol = mock.Mock(_reading_paused=False)
++    protocol.pause_reading.side_effect = lambda: setattr(
++        protocol, "_reading_paused", True
++    )
++    protocol.resume_reading.side_effect = lambda: setattr(
++        protocol, "_reading_paused", False
++    )
++    queue = WebSocketDataQueue(protocol, limit=limit, loop=loop)
++    return protocol, queue, WebSocketReader(queue, 4 * 1024 * 1024)
++
++
++async def test_empty_message_burst_stalls_and_drains(loop) -> None:
++    protocol, queue, reader = make_backpressured_parser(loop)
++    frame = build_frame(b"", WSMsgType.BINARY)
++    reader.feed_data(frame * 30)
++
++    assert len(queue) == 9  # 9 * 128 exceeds the 1024-byte high water mark.
++    assert queue._stalled_reader is not None
++    assert len(reader._tail) == len(frame) * 21
++    assert protocol._reading_paused
++
++    for _ in range(30):
++        assert (await queue.read()).data == b""
++
++    assert len(queue) == 0
++    assert reader._tail == b""
++    assert queue._stalled_reader is None
++    assert not protocol._reading_paused
++    assert protocol.resume_reading.call_count == 1
++
++
++async def test_burst_below_high_water_is_parsed_in_one_read(loop) -> None:
++    protocol, queue, reader = make_backpressured_parser(loop)
++    frame = build_frame(b"hello", WSMsgType.BINARY)
++    reader.feed_data(frame * 7)
++
++    assert len(queue) == 7
++    assert queue._size == 7 * (len(b"hello") + http_websocket.MSG_SIZE_OVERHEAD)
++    assert queue._stalled_reader is None
++    assert reader._tail == b""
++    assert not protocol._reading_paused
++    assert [(await queue.read()).data for _ in range(7)] == [b"hello"] * 7
++
++
++@pytest.mark.parametrize("compress", (False, True))
++async def test_multibyte_text_counts_payload_bytes(loop, compress) -> None:
++    protocol, queue, reader = make_backpressured_parser(loop, limit=128)
++    text = "😀" * 100
++    payload = text.encode("utf-8")
++    reader.feed_data(build_frame(payload, WSMsgType.TEXT, compress=compress))
++
++    assert len(queue) == 1
++    assert queue._size == len(payload) + http_websocket.MSG_SIZE_OVERHEAD
++    assert protocol._reading_paused
++    protocol.pause_reading.assert_called_once_with()
++
++    assert (await queue.read()).data == text
++    assert queue._size == 0
++    assert not protocol._reading_paused
++    protocol.resume_reading.assert_called_once_with()
++
++
++async def test_stashed_frames_refill_only_at_low_water(loop) -> None:
++    protocol, queue, reader = make_backpressured_parser(loop)
++    frame = build_frame(b"", WSMsgType.BINARY)
++    reader.feed_data(frame * 30)
++    assert len(queue) == 9
++    tail_before = reader._tail
++
++    for _ in range(4):
++        await queue.read()
++    assert len(queue) == 5
++    assert queue._size == 640
++    assert reader._tail == tail_before
++
++    await queue.read()
++    assert len(queue) == 9
++    assert queue._size == 1152
++    assert len(reader._tail) == len(tail_before) - 5 * len(frame)
++    assert queue._stalled_reader is not None
++    assert protocol._reading_paused
++
++
++async def test_data_arriving_while_stalled_waits_for_tail_drain(loop) -> None:
++    protocol, queue, reader = make_backpressured_parser(loop)
++    frame = build_frame(b"", WSMsgType.BINARY)
++    reader.feed_data(frame * 20)
++    assert len(queue) == 9
++    assert len(reader._tail) == len(frame) * 11
++    assert protocol._reading_paused
++
++    # A data callback can already be in flight when pause_reading() runs.
++    reader.feed_data(frame * 20)
++    assert len(queue) == 9
++    assert len(reader._tail) == len(frame) * 31
++    assert protocol._reading_paused
++    protocol.resume_reading.assert_not_called()
++
++    received = 0
++    while reader._tail:
++        assert (await queue.read()).data == b""
++        received += 1
++        if reader._tail:
++            assert protocol._reading_paused
++            protocol.resume_reading.assert_not_called()
++
++    for _ in range(40 - received):
++        assert (await queue.read()).data == b""
++    assert reader._tail == b""
++    assert queue._stalled_reader is None
++    assert not protocol._reading_paused
++    assert protocol.resume_reading.call_count == 1
++
++
++async def test_compressed_burst_stops_before_queue_growth(loop) -> None:
++    protocol, queue, reader = make_backpressured_parser(loop)
++    compressor = zlib.compressobj(wbits=-9)
++    frames = []
++    for _ in range(20):
++        payload = compressor.compress(b"x" * 1000) + compressor.flush(zlib.Z_SYNC_FLUSH)
++        payload = payload[:-4]
++        frames.append(PACK_LEN1(0xC2, len(payload)) + payload)
++
++    reader.feed_data(b"".join(frames))
++    assert len(queue) == 1
++    assert queue._size == 1000 + 128
++    assert queue._stalled_reader is not None
++    assert protocol._reading_paused
++
++    for _ in range(20):
++        assert (await queue.read()).data == b"x" * 1000
++    assert reader._tail == b""
++    assert not protocol._reading_paused
++
++
++async def test_high_water_on_frame_boundary_does_not_stall(loop) -> None:
++    protocol, queue, reader = make_backpressured_parser(loop)
++    reader.feed_data(build_frame(b"", WSMsgType.BINARY) * 9)
++    assert len(queue) == 9
++    assert queue._size == 1152
++    assert queue._stalled_reader is None
++    assert reader._tail == b""
++    assert protocol._reading_paused
++    await queue.read()
++    assert queue._size == queue._limit
++    assert protocol._reading_paused
++    await queue.read()
++    assert queue._limit // 2 < queue._size < queue._limit
++    assert not protocol._reading_paused
++
++
++async def test_stashed_frames_survive_eof(loop) -> None:
++    protocol, queue, reader = make_backpressured_parser(loop, limit=8)
++    frame = build_frame(b"ok", WSMsgType.BINARY)
++    reader.feed_data(frame * 3)
++    queue.feed_eof()
++    assert queue._stalled_reader is not None
++    assert [(await queue.read()).data for _ in range(3)] == [b"ok"] * 3
++    assert queue._stalled_reader is None
++    assert reader._tail == b""
++    assert not protocol._reading_paused
++
++
++async def test_set_exception_still_delivers_stashed_frames(loop) -> None:
++    _, queue, reader = make_backpressured_parser(loop, limit=8)
++    reader.feed_data(build_frame(b"", WSMsgType.BINARY) * 3)
++    assert len(queue) == 1
++    assert queue._stalled_reader is not None
++
++    queue.set_exception(ConnectionResetError())
++
++    for _ in range(3):
++        assert (await queue.read()).type == WSMsgType.BINARY
++    with pytest.raises(ConnectionResetError):
++        await queue.read()
++
++
++async def test_parse_error_abandons_the_stash(loop) -> None:
++    _, queue, reader = make_backpressured_parser(loop, limit=8)
++    valid = build_frame(b"", WSMsgType.BINARY)
++    invalid = build_frame(b"", 0x3)
++    reader.feed_data(valid * 3 + invalid)
++    assert len(queue) == 1
++    assert queue._stalled_reader is not None
++
++    for _ in range(3):
++        assert (await queue.read()).type == WSMsgType.BINARY
++    with pytest.raises(WebSocketError):
++        await queue.read()
++    assert queue._stalled_reader is None
++
++
++async def test_collected_stalled_reader_reports_error(loop) -> None:
++    _, queue, reader = make_backpressured_parser(loop, limit=8)
++    reader.feed_data(build_frame(b"", WSMsgType.BINARY) * 3)
++    assert queue._stalled_reader is not None
++    del reader
++    gc.collect()
++
++    await queue.read()
++    with pytest.raises(RuntimeError, match="collected while parsing was stalled"):
++        await queue.read()
++
++
++async def test_collected_stalled_reader_preserves_existing_exception(loop) -> None:
++    _, queue, reader = make_backpressured_parser(loop, limit=8)
++    reader.feed_data(build_frame(b"", WSMsgType.BINARY) * 3)
++    assert len(queue) == 1
++    assert queue._stalled_reader is not None
++    del reader
++    gc.collect()
++
++    queue.set_exception(ConnectionResetError())
++    assert (await queue.read()).type == WSMsgType.BINARY
++    with pytest.raises(ConnectionResetError):
++        await queue.read()
++
++
+ def test_parse_frame(parser) -> None:
+     parser.parse_frame(struct.pack("!BB", 0b00000001, 0b00000001))
+     res = parser.parse_frame(b"1")
diff --git a/meta-python/recipes-devtools/python/python3-aiohttp_3.9.5.bb b/meta-python/recipes-devtools/python/python3-aiohttp_3.9.5.bb
index 2c1dde508..cc5f6b50c 100644
--- a/meta-python/recipes-devtools/python/python3-aiohttp_3.9.5.bb
+++ b/meta-python/recipes-devtools/python/python3-aiohttp_3.9.5.bb
@@ -53,6 +53,7 @@ SRC_URI += "file://CVE-2024-52304.patch \
            file://CVE-2026-128124.patch \
            file://CVE-2026-128125.patch \
            file://CVE-2026-128126.patch \
+           file://CVE-2026-128132.patch \
            "
 
 CVE_STATUS[CVE-2026-34515] = "not-applicable-platform: Vulnerability only affects applications running on Windows"
-- 
2.35.6

