Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.76833.1797952043001685779
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 07:07:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=oI5uR4R8;
 spf=pass (domain: gmail.com, ip: 74.125.82.51, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so668910c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 07:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797952042; x=1798556842; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GDjhsub/rgQYEr47V7AyDH+cMZuishqjsgXwYvlXfCc=;
        b=oI5uR4R8+eDAQnN/t/IRi/3TQYg+E7RphtCS8quJYLK9VPw/uQ2pzmAHUzEP3IG6Ut
         MCLZ1schrmXVgt1GGauYkGojFdXom6Z+hvXi92+1/xg2wy/X6pZWlYZ+tFm/Cpe5YBIJ
         ayWEkLeskg5Vs20Xl4a0TMjaxnI/8s7VGLtnR7NFOy1/W0MErB+lJFQFdZlIBmS1oBw6
         RPP0PV2R0ybLYSuCvqxuEjcQ+xzu8Gy4UbrFxSnSwdtffzqtjewcbSF/6G4pU4GAsjOV
         7geQMgeCw7N1A3GH+IOz68TeOdfxmh3gLNHg1c4k6vdFSthgOt8A8HX1obgFHVOy4eyL
         8OGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952042; x=1798556842;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GDjhsub/rgQYEr47V7AyDH+cMZuishqjsgXwYvlXfCc=;
        b=cf5iKJymo+a64uY4fEPLizwsfSS2u/xNIsr4+qt662tXXXOBGI5pPRnow9/Rlp3DTR
         YjMfgCglUzLCbw6AVg6iSyz9zfimxfOw0zW8EvVCpPQ4zZSLvX9jPqLAOoOWg0LpZqNV
         sMkB7ZDUwAuq+gTLVFsN3UMjQ733FZHxbsPDgMIHm5X/6aRkEv8QC0nK8UJsTmEzRBTJ
         LONnbzbi7w4XEUFZtLSOuBMAJGxcKjV27tML/MLphsMvTDwPp9ok/2FVPNkGaI17b0KY
         bVqUrlzUQ9IDki6Js7iULkxum+rs+dU/Tx/C5vPJLwL5sjx/CgFLVFLOmagmXuSMp3zp
         bnng==
X-Gm-Message-State: AB4q+uG7Ngthf50tORsQIezlTi/FYWww+pIK3vrtn+jn9A4PkrhdtV6p
	OCUFWt77OV68x4pWuwlw0dlB60Pz26hTL0dNgHR73RTlaOAp2ekT6Qb5z6DCFUpMyHkEHlCg
X-Gm-Gg: AZFdTZfCOHjpdvz8Dtt7IqDLMQn/Cfx/xjbohIYyTvZS5CFWJl9cHvUv++JgdqWoPrk
	TDFt+xN2HcG/pTT3oEdbFjiF+vyJxqLLyS3nW3zKva2SShIL2pnUYpQDF5u4miziM8ExUWE71U9
	EpP/JTX1/P8yDoVivC7AMe4gXsO64ec8k8uSLvCCFERAi+RzLNzV01l9r9aNFOLV9XXozzN4v04
	wkFKXGDoFNNGoxZBFQlUjOCe6cJA6PnmbK6eXZjXqoIXDDue6F47TkzC57xoypnDvpplxEiNqZU
	umTlFSBUzcMjC1bSfUVfyRLe0+gjCk+NHvOc/1+2RaJ+c5GqwyGBxsNmHge2BVkRr2m1osN0r/L
	I9O66YDdotEXvFIM/LV4c9r/z74SgSLTUcGTJYcq+1qe7cqcqOaomJrdeZvF/5PXO/ruw+mtLQs
	GZ5zrGIcvYq7gLTbDPCoxa7QD6NcHtpVVfNOm1qrVK0A0IZMJC5DPvyWsOxvgCdUU4saV/+c5dJ
	0KsQh2vmSxa0BV8ygzo4nAmLaev0pZf7dwNSQV9WmpJs435Wpe+swaGc2KCIYOevdUCq3pYlzdm
	eb8cYTWxlz0l5MhWlaGOg9sG3DazUzgQUMpR1M+5soXXkBNRX2HlMBbQ+olydQN/f7ScM2mQa/x
	K+0y8+HX8cIcG97rv3bt8ihzHvfDP0uqTm68MJK+e+vH/o4eqBZgmun0ippW+ONyOmyUIjj4aM0
	n/iuP5npyn2gw0cVlS/Hzy2R8hFv1kHVSPFFVRdDrVtMEKZLRIHcH4J0cZdl/LNxRZ7+5HtdVdw
	hqY27Z6AjcynRScPskk43k3gUbZV3PWlDjzUN8TTGYMeR8k/3MlBmPm4gWqNRpESEp+MEMpOSnm
	+6S0N3kGgQeO6H55zQXBqw3Bag==
X-Received: by 2002:a05:701a:cc02:10b0:1b7:7e58:2643 with SMTP id a92af1059eb24-1c9b81869d0mr2155070c88.14.1797952041971;
        Tue, 22 Dec 2026 07:07:21 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm33884176c88.1.2026.12.22.07.07.20
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:07:21 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 4/4] python3-simple-websocket: Upgrade 1.1.0 -> 1.2.1
Date: Tue, 22 Dec 2026 07:07:16 -0800
Message-ID: <20261222150716.1731272-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222150716.1731272-1-khem.raj@oss.qualcomm.com>
References: <20261222150716.1731272-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 15:07:32 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134867
Content-Type: text/plain; charset="utf-8"

- Servers now validate the Origin header: by default only same-origin
  browser clients are accepted; cors_allowed_origins and
  cors_trust_forwarded_headers configure this
- Both backported test patches (Python 3.14 async tests, no network
  access in client tests) are part of this release; drop them
- The project moved from GitHub to code.miguelgrinberg.com; update
  HOMEPAGE

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...test-improvements-for-Python-3.14-48.patch | 422 ------------------
 ...ess-requirement-in-client-unit-tests.patch | 141 ------
 ...0.bb => python3-simple-websocket_1.2.1.bb} |   7 +-
 3 files changed, 2 insertions(+), 568 deletions(-)
 delete mode 100644 meta-python/recipes-devtools/python/python3-simple-websocket/0001-Async-test-improvements-for-Python-3.14-48.patch
 delete mode 100644 meta-python/recipes-devtools/python/python3-simple-websocket/0002-Removed-net-access-requirement-in-client-unit-tests.patch
 rename meta-python/recipes-devtools/python/{python3-simple-websocket_1.1.0.bb => python3-simple-websocket_1.2.1.bb} (52%)

diff --git a/meta-python/recipes-devtools/python/python3-simple-websocket/0001-Async-test-improvements-for-Python-3.14-48.patch b/meta-python/recipes-devtools/python/python3-simple-websocket/0001-Async-test-improvements-for-Python-3.14-48.patch
deleted file mode 100644
index 2be661c29e..0000000000
--- a/meta-python/recipes-devtools/python/python3-simple-websocket/0001-Async-test-improvements-for-Python-3.14-48.patch
+++ /dev/null
@@ -1,422 +0,0 @@
-From 03832db418f11a818051eefcd774495798b203af Mon Sep 17 00:00:00 2001
-From: Miguel Grinberg <miguel.grinberg@gmail.com>
-Date: Sun, 12 Apr 2026 10:38:44 +0100
-Subject: [PATCH] Async test improvements for Python 3.14 (#48)
-
-Python 3.14 no longer creates an event loop in asyncio.get_event_loop(),
-so the make_sync() test helper fails with "There is no current event
-loop in thread 'MainThread'". Run the async tests with pytest-asyncio.
-
-Upstream-Status: Backport [https://github.com/miguelgrinberg/simple-websocket/commit/2005dbb96b5b42a4ebf309d10ac1d33daaddb99f]
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
----
- tests/helpers.py        | 25 -------------------------
- tests/test_aioclient.py | 39 ++++++++++++++-------------------------
- tests/test_aioserver.py | 39 +++++++++++++--------------------------
- tests/test_server.py    |  2 +-
- 4 files changed, 28 insertions(+), 77 deletions(-)
- delete mode 100644 tests/helpers.py
-
-diff --git a/tests/helpers.py b/tests/helpers.py
-deleted file mode 100644
-index a7c1a46..0000000
---- a/tests/helpers.py
-+++ /dev/null
-@@ -1,25 +0,0 @@
--import asyncio
--from unittest import mock
--
--
--def AsyncMock(*args, **kwargs):
--    """Return a mock asynchronous function."""
--    m = mock.MagicMock(*args, **kwargs)
--
--    async def mock_coro(*args, **kwargs):
--        return m(*args, **kwargs)
--
--    mock_coro.mock = m
--    return mock_coro
--
--
--def _run(coro):
--    """Run the given coroutine."""
--    return asyncio.get_event_loop().run_until_complete(coro)
--
--
--def make_sync(coro):
--    """Wrap a coroutine so that it can be executed by pytest."""
--    def wrapper(*args, **kwargs):
--        return _run(coro(*args, **kwargs))
--    return wrapper
-diff --git a/tests/test_aioclient.py b/tests/test_aioclient.py
-index 01a772a..5ec12ff 100644
---- a/tests/test_aioclient.py
-+++ b/tests/test_aioclient.py
-@@ -1,15 +1,14 @@
- import asyncio
--import unittest
- from unittest import mock
- import pytest  # noqa: F401
- 
- from wsproto.events import AcceptConnection, CloseConnection, TextMessage, \
-     BytesMessage, Ping
- import simple_websocket
--from .helpers import make_sync, AsyncMock
- 
- 
--class AioSimpleWebSocketClientTestCase(unittest.TestCase):
-+@pytest.mark.asyncio
-+class TestAioSimpleWebSocketClient:
-     async def get_client(self, mock_wsconn, url, events=[], subprotocols=None,
-                          headers=None):
-         mock_wsconn().events.side_effect = \
-@@ -19,11 +18,10 @@ class AioSimpleWebSocketClientTestCase(unittest.TestCase):
-         return await simple_websocket.AioClient.connect(
-             url, subprotocols=subprotocols, headers=headers)
- 
--    @make_sync
-     @mock.patch('simple_websocket.aiows.asyncio.open_connection')
-     @mock.patch('simple_websocket.aiows.WSConnection')
-     async def test_make_client(self, mock_wsconn, mock_open_connection):
--        rsock = mock.MagicMock(read=AsyncMock(return_value=b'x'))
-+        rsock = mock.MagicMock(read=mock.AsyncMock(return_value=b'x'))
-         wsock = mock.MagicMock()
-         mock_open_connection.return_value = (rsock, wsock)
-         client = await self.get_client(mock_wsconn, 'ws://example.com/ws?a=1')
-@@ -40,12 +38,11 @@ class AioSimpleWebSocketClientTestCase(unittest.TestCase):
-         assert client.port == 80
-         assert client.path == '/ws?a=1'
- 
--    @make_sync
-     @mock.patch('simple_websocket.aiows.asyncio.open_connection')
-     @mock.patch('simple_websocket.aiows.WSConnection')
-     async def test_make_client_subprotocol(self, mock_wsconn,
-                                            mock_open_connection):
--        rsock = mock.MagicMock(read=AsyncMock(return_value=b'x'))
-+        rsock = mock.MagicMock(read=mock.AsyncMock(return_value=b'x'))
-         wsock = mock.MagicMock()
-         mock_open_connection.return_value = (rsock, wsock)
-         client = await self.get_client(mock_wsconn, 'ws://example.com/ws?a=1',
-@@ -55,12 +52,11 @@ class AioSimpleWebSocketClientTestCase(unittest.TestCase):
-             b"Request(host='example.com', target='/ws?a=1', extensions=[], "
-             b"extra_headers=[], subprotocols=['foo'])")
- 
--    @make_sync
-     @mock.patch('simple_websocket.aiows.asyncio.open_connection')
-     @mock.patch('simple_websocket.aiows.WSConnection')
-     async def test_make_client_subprotocols(self, mock_wsconn,
-                                             mock_open_connection):
--        rsock = mock.MagicMock(read=AsyncMock(return_value=b'x'))
-+        rsock = mock.MagicMock(read=mock.AsyncMock(return_value=b'x'))
-         wsock = mock.MagicMock()
-         mock_open_connection.return_value = (rsock, wsock)
-         client = await self.get_client(mock_wsconn, 'ws://example.com/ws?a=1',
-@@ -70,12 +66,11 @@ class AioSimpleWebSocketClientTestCase(unittest.TestCase):
-             b"Request(host='example.com', target='/ws?a=1', extensions=[], "
-             b"extra_headers=[], subprotocols=['foo', 'bar'])")
- 
--    @make_sync
-     @mock.patch('simple_websocket.aiows.asyncio.open_connection')
-     @mock.patch('simple_websocket.aiows.WSConnection')
-     async def test_make_client_headers(self, mock_wsconn,
-                                        mock_open_connection):
--        rsock = mock.MagicMock(read=AsyncMock(return_value=b'x'))
-+        rsock = mock.MagicMock(read=mock.AsyncMock(return_value=b'x'))
-         wsock = mock.MagicMock()
-         mock_open_connection.return_value = (rsock, wsock)
-         client = await self.get_client(mock_wsconn, 'ws://example.com/ws?a=1',
-@@ -84,12 +79,11 @@ class AioSimpleWebSocketClientTestCase(unittest.TestCase):
-             b"Request(host='example.com', target='/ws?a=1', extensions=[], "
-             b"extra_headers=[('Foo', 'Bar')], subprotocols=[])")
- 
--    @make_sync
-     @mock.patch('simple_websocket.aiows.asyncio.open_connection')
-     @mock.patch('simple_websocket.aiows.WSConnection')
-     async def test_make_client_headers2(self, mock_wsconn,
-                                         mock_open_connection):
--        rsock = mock.MagicMock(read=AsyncMock(return_value=b'x'))
-+        rsock = mock.MagicMock(read=mock.AsyncMock(return_value=b'x'))
-         wsock = mock.MagicMock()
-         mock_open_connection.return_value = (rsock, wsock)
-         client = await self.get_client(
-@@ -100,11 +94,10 @@ class AioSimpleWebSocketClientTestCase(unittest.TestCase):
-             b"extra_headers=[('Foo', 'Bar'), ('Foo', 'Baz')], "
-             b"subprotocols=[])")
- 
--    @make_sync
-     @mock.patch('simple_websocket.aiows.asyncio.open_connection')
-     @mock.patch('simple_websocket.aiows.WSConnection')
-     async def test_send(self, mock_wsconn, mock_open_connection):
--        rsock = mock.MagicMock(read=AsyncMock(return_value=b'x'))
-+        rsock = mock.MagicMock(read=mock.AsyncMock(return_value=b'x'))
-         wsock = mock.MagicMock()
-         mock_open_connection.return_value = (rsock, wsock)
-         client = await self.get_client(mock_wsconn, 'ws://example.com/ws')
-@@ -123,11 +116,10 @@ class AioSimpleWebSocketClientTestCase(unittest.TestCase):
-             b"Message(data=b'hello', frame_finished=True, "
-             b"message_finished=True)")
- 
--    @make_sync
-     @mock.patch('simple_websocket.aiows.asyncio.open_connection')
-     @mock.patch('simple_websocket.aiows.WSConnection')
-     async def test_receive(self, mock_wsconn, mock_open_connection):
--        rsock = mock.MagicMock(read=AsyncMock(return_value=b'x'))
-+        rsock = mock.MagicMock(read=mock.AsyncMock(return_value=b'x'))
-         wsock = mock.MagicMock()
-         mock_open_connection.return_value = (rsock, wsock)
-         client = await self.get_client(
-@@ -142,12 +134,11 @@ class AioSimpleWebSocketClientTestCase(unittest.TestCase):
-         assert await client.receive() == b'hello'
-         assert await client.receive(timeout=0) is None
- 
--    @make_sync
-     @mock.patch('simple_websocket.aiows.asyncio.open_connection')
-     @mock.patch('simple_websocket.aiows.WSConnection')
-     async def test_receive_after_close(self, mock_wsconn,
-                                        mock_open_connection):
--        rsock = mock.MagicMock(read=AsyncMock(return_value=b'x'))
-+        rsock = mock.MagicMock(read=mock.AsyncMock(return_value=b'x'))
-         wsock = mock.MagicMock()
-         mock_open_connection.return_value = (rsock, wsock)
-         client = await self.get_client(
-@@ -160,11 +151,10 @@ class AioSimpleWebSocketClientTestCase(unittest.TestCase):
-         with pytest.raises(simple_websocket.ConnectionClosed):
-             await client.receive()
- 
--    @make_sync
-     @mock.patch('simple_websocket.aiows.asyncio.open_connection')
-     @mock.patch('simple_websocket.aiows.WSConnection')
-     async def test_receive_ping(self, mock_wsconn, mock_open_connection):
--        rsock = mock.MagicMock(read=AsyncMock(return_value=b'x'))
-+        rsock = mock.MagicMock(read=mock.AsyncMock(return_value=b'x'))
- 
-         wsock = mock.MagicMock()
-         mock_open_connection.return_value = (rsock, wsock)
-@@ -176,11 +166,11 @@ class AioSimpleWebSocketClientTestCase(unittest.TestCase):
-             await asyncio.sleep(0.01)
-         wsock.write.assert_any_call(b"Pong(payload=b'hello')")
- 
--    @make_sync
-     @mock.patch('simple_websocket.aiows.asyncio.open_connection')
-     @mock.patch('simple_websocket.aiows.WSConnection')
-     async def test_receive_empty(self, mock_wsconn, mock_open_connection):
--        rsock = mock.MagicMock(read=AsyncMock(side_effect=[b'x', b'x', b'']))
-+        rsock = mock.MagicMock(read=mock.AsyncMock(
-+            side_effect=[b'x', b'x', b'']))
-         wsock = mock.MagicMock()
-         mock_open_connection.return_value = (rsock, wsock)
-         client = await self.get_client(
-@@ -193,11 +183,10 @@ class AioSimpleWebSocketClientTestCase(unittest.TestCase):
-         assert await client.receive() == 'hello'
-         assert await client.receive(timeout=0) is None
- 
--    @make_sync
-     @mock.patch('simple_websocket.aiows.asyncio.open_connection')
-     @mock.patch('simple_websocket.aiows.WSConnection')
-     async def test_close(self, mock_wsconn, mock_open_connection):
--        rsock = mock.MagicMock(read=AsyncMock(return_value=b'x'))
-+        rsock = mock.MagicMock(read=mock.AsyncMock(return_value=b'x'))
-         wsock = mock.MagicMock()
-         mock_open_connection.return_value = (rsock, wsock)
-         client = await self.get_client(
-diff --git a/tests/test_aioserver.py b/tests/test_aioserver.py
-index a274019..071e035 100644
---- a/tests/test_aioserver.py
-+++ b/tests/test_aioserver.py
-@@ -1,15 +1,14 @@
- import asyncio
--import unittest
- from unittest import mock
- import pytest  # noqa: F401
- 
- from wsproto.events import Request, CloseConnection, TextMessage, \
-     BytesMessage, Ping, Pong
- import simple_websocket
--from .helpers import make_sync, AsyncMock
- 
- 
--class AioSimpleWebSocketServerTestCase(unittest.TestCase):
-+@pytest.mark.asyncio
-+class TestAioSimpleWebSocketServer:
-     async def get_server(self, mock_wsconn, request, events=[],
-                          client_subprotocols=None, server_subprotocols=None,
-                          **kwargs):
-@@ -29,12 +28,11 @@ class AioSimpleWebSocketServerTestCase(unittest.TestCase):
-         return await simple_websocket.AioServer.accept(
-             aiohttp=request, subprotocols=server_subprotocols, **kwargs)
- 
--    @make_sync
-     @mock.patch('simple_websocket.aiows.asyncio.open_connection')
-     @mock.patch('simple_websocket.aiows.WSConnection')
-     async def test_aiohttp(self, mock_wsconn, mock_open_connection):
-         mock_request = mock.MagicMock(headers={})
--        rsock = mock.MagicMock(read=AsyncMock(return_value=b'x'))
-+        rsock = mock.MagicMock(read=mock.AsyncMock(return_value=b'x'))
-         wsock = mock.MagicMock()
-         mock_open_connection.return_value = (rsock, wsock)
-         server = await self.get_server(mock_wsconn, mock_request)
-@@ -53,19 +51,17 @@ class AioSimpleWebSocketServerTestCase(unittest.TestCase):
-             b'Sec-Websocket-Version: 13\r\n\r\n')
-         assert server.is_server
- 
--    @make_sync
-     async def test_invalid_request(self):
-         with pytest.raises(ValueError):
-             await simple_websocket.AioServer.accept(aiohttp='foo', asgi='bar')
-         with pytest.raises(ValueError):
-             await simple_websocket.AioServer.accept(asgi='bar', sock='baz')
- 
--    @make_sync
-     @mock.patch('simple_websocket.aiows.asyncio.open_connection')
-     @mock.patch('simple_websocket.aiows.WSConnection')
-     async def test_send(self, mock_wsconn, mock_open_connection):
-         mock_request = mock.MagicMock(headers={})
--        rsock = mock.MagicMock(read=AsyncMock(return_value=b'x'))
-+        rsock = mock.MagicMock(read=mock.AsyncMock(return_value=b'x'))
-         wsock = mock.MagicMock()
-         mock_open_connection.return_value = (rsock, wsock)
-         server = await self.get_server(mock_wsconn, mock_request)
-@@ -84,12 +80,11 @@ class AioSimpleWebSocketServerTestCase(unittest.TestCase):
-             b"Message(data=b'hello', frame_finished=True, "
-             b"message_finished=True)")
- 
--    @make_sync
-     @mock.patch('simple_websocket.aiows.asyncio.open_connection')
-     @mock.patch('simple_websocket.aiows.WSConnection')
-     async def test_receive(self, mock_wsconn, mock_open_connection):
-         mock_request = mock.MagicMock(headers={})
--        rsock = mock.MagicMock(read=AsyncMock(return_value=b'x'))
-+        rsock = mock.MagicMock(read=mock.AsyncMock(return_value=b'x'))
-         wsock = mock.MagicMock()
-         mock_open_connection.return_value = (rsock, wsock)
-         server = await self.get_server(mock_wsconn, mock_request, events=[
-@@ -103,13 +98,12 @@ class AioSimpleWebSocketServerTestCase(unittest.TestCase):
-         assert await server.receive() == b'hello'
-         assert await server.receive(timeout=0) is None
- 
--    @make_sync
-     @mock.patch('simple_websocket.aiows.asyncio.open_connection')
-     @mock.patch('simple_websocket.aiows.WSConnection')
-     async def test_receive_after_close(self, mock_wsconn,
-                                        mock_open_connection):
-         mock_request = mock.MagicMock(headers={})
--        rsock = mock.MagicMock(read=AsyncMock(return_value=b'x'))
-+        rsock = mock.MagicMock(read=mock.AsyncMock(return_value=b'x'))
-         wsock = mock.MagicMock()
-         mock_open_connection.return_value = (rsock, wsock)
-         server = await self.get_server(mock_wsconn, mock_request, events=[
-@@ -121,13 +115,12 @@ class AioSimpleWebSocketServerTestCase(unittest.TestCase):
-         with pytest.raises(simple_websocket.ConnectionClosed):
-             await server.receive()
- 
--    @make_sync
-     @mock.patch('simple_websocket.aiows.asyncio.open_connection')
-     @mock.patch('simple_websocket.aiows.WSConnection')
-     async def test_receive_split_messages(self, mock_wsconn,
-                                           mock_open_connection):
-         mock_request = mock.MagicMock(headers={})
--        rsock = mock.MagicMock(read=AsyncMock(return_value=b'x'))
-+        rsock = mock.MagicMock(read=mock.AsyncMock(return_value=b'x'))
-         wsock = mock.MagicMock()
-         mock_open_connection.return_value = (rsock, wsock)
-         server = await self.get_server(mock_wsconn, mock_request, events=[
-@@ -151,12 +144,11 @@ class AioSimpleWebSocketServerTestCase(unittest.TestCase):
-         assert await server.receive() == b'hello'
-         assert await server.receive(timeout=0) is None
- 
--    @make_sync
-     @mock.patch('simple_websocket.aiows.asyncio.open_connection')
-     @mock.patch('simple_websocket.aiows.WSConnection')
-     async def test_receive_ping(self, mock_wsconn, mock_open_connection):
-         mock_request = mock.MagicMock(headers={})
--        rsock = mock.MagicMock(read=AsyncMock(return_value=b'x'))
-+        rsock = mock.MagicMock(read=mock.AsyncMock(return_value=b'x'))
-         wsock = mock.MagicMock()
-         mock_open_connection.return_value = (rsock, wsock)
-         server = await self.get_server(mock_wsconn, mock_request, events=[
-@@ -166,12 +158,11 @@ class AioSimpleWebSocketServerTestCase(unittest.TestCase):
-             await asyncio.sleep(0.01)
-         wsock.write.assert_any_call(b"Pong(payload=b'hello')")
- 
--    @make_sync
-     @mock.patch('simple_websocket.aiows.asyncio.open_connection')
-     @mock.patch('simple_websocket.aiows.WSConnection')
-     async def test_receive_empty(self, mock_wsconn, mock_open_connection):
-         mock_request = mock.MagicMock(headers={})
--        rsock = mock.MagicMock(read=AsyncMock(return_value=b'x'))
-+        rsock = mock.MagicMock(read=mock.AsyncMock(return_value=b'x'))
-         wsock = mock.MagicMock()
-         mock_open_connection.return_value = (rsock, wsock)
-         server = await self.get_server(mock_wsconn, mock_request, events=[
-@@ -183,12 +174,11 @@ class AioSimpleWebSocketServerTestCase(unittest.TestCase):
-         assert await server.receive() == 'hello'
-         assert await server.receive(timeout=0) is None
- 
--    @make_sync
-     @mock.patch('simple_websocket.aiows.asyncio.open_connection')
-     @mock.patch('simple_websocket.aiows.WSConnection')
-     async def test_receive_large(self, mock_wsconn, mock_open_connection):
-         mock_request = mock.MagicMock(headers={})
--        rsock = mock.MagicMock(read=AsyncMock(return_value=b'x'))
-+        rsock = mock.MagicMock(read=mock.AsyncMock(return_value=b'x'))
-         wsock = mock.MagicMock()
-         mock_open_connection.return_value = (rsock, wsock)
-         server = await self.get_server(mock_wsconn, mock_request, events=[
-@@ -201,12 +191,11 @@ class AioSimpleWebSocketServerTestCase(unittest.TestCase):
-         assert await server.receive() == 'hello'
-         assert await server.receive(timeout=0) is None
- 
--    @make_sync
-     @mock.patch('simple_websocket.aiows.asyncio.open_connection')
-     @mock.patch('simple_websocket.aiows.WSConnection')
-     async def test_close(self, mock_wsconn, mock_open_connection):
-         mock_request = mock.MagicMock(headers={})
--        rsock = mock.MagicMock(read=AsyncMock(return_value=b'x'))
-+        rsock = mock.MagicMock(read=mock.AsyncMock(return_value=b'x'))
-         wsock = mock.MagicMock()
-         mock_open_connection.return_value = (rsock, wsock)
-         server = await self.get_server(mock_wsconn, mock_request)
-@@ -222,7 +211,6 @@ class AioSimpleWebSocketServerTestCase(unittest.TestCase):
-             b'CloseConnection(code=<CloseReason.NORMAL_CLOSURE: 1000>, '
-             b'reason=None)')
- 
--    @make_sync
-     @mock.patch('simple_websocket.aiows.asyncio.open_connection')
-     @mock.patch('simple_websocket.aiows.WSConnection')
-     @mock.patch('simple_websocket.aiows.time')
-@@ -230,7 +218,7 @@ class AioSimpleWebSocketServerTestCase(unittest.TestCase):
-     async def test_ping_pong(self, mock_wait_for, mock_time, mock_wsconn,
-                              mock_open_connection):
-         mock_request = mock.MagicMock(headers={})
--        rsock = mock.MagicMock(read=AsyncMock())
-+        rsock = mock.MagicMock(read=mock.AsyncMock())
-         wsock = mock.MagicMock()
-         mock_open_connection.return_value = (rsock, wsock)
-         server = await self.get_server(mock_wsconn, mock_request, events=[
-@@ -246,12 +234,11 @@ class AioSimpleWebSocketServerTestCase(unittest.TestCase):
-         assert wsock.write.call_args_list[2][0][0].startswith(b'Ping')
-         assert wsock.write.call_args_list[3][0][0].startswith(b'Close')
- 
--    @make_sync
-     @mock.patch('simple_websocket.aiows.asyncio.open_connection')
-     @mock.patch('simple_websocket.aiows.WSConnection')
-     async def test_subprotocols(self, mock_wsconn, mock_open_connection):
-         mock_request = mock.MagicMock(headers={})
--        rsock = mock.MagicMock(read=AsyncMock(return_value=b'x'))
-+        rsock = mock.MagicMock(read=mock.AsyncMock(return_value=b'x'))
-         wsock = mock.MagicMock()
-         mock_open_connection.return_value = (rsock, wsock)
- 
-diff --git a/tests/test_server.py b/tests/test_server.py
-index 7be5d15..ca5fe99 100644
---- a/tests/test_server.py
-+++ b/tests/test_server.py
-@@ -92,7 +92,7 @@ class SimpleWebSocketServerTestCase(unittest.TestCase):
-             b"message_finished=True)")
-         server.connected = True
-         server.send(b'hello')
--        mock_socket.send.assert_called_with(
-+        mock_socket.send.assert_any_call(
-             b"Message(data=b'hello', frame_finished=True, "
-             b"message_finished=True)")
- 
diff --git a/meta-python/recipes-devtools/python/python3-simple-websocket/0002-Removed-net-access-requirement-in-client-unit-tests.patch b/meta-python/recipes-devtools/python/python3-simple-websocket/0002-Removed-net-access-requirement-in-client-unit-tests.patch
deleted file mode 100644
index 7266ee57f3..0000000000
--- a/meta-python/recipes-devtools/python/python3-simple-websocket/0002-Removed-net-access-requirement-in-client-unit-tests.patch
+++ /dev/null
@@ -1,141 +0,0 @@
-From 159e030c7c23060de989cebec6d98d776c75bcbd Mon Sep 17 00:00:00 2001
-From: Miguel Grinberg <miguel.grinberg@gmail.com>
-Date: Sun, 13 Oct 2024 15:11:39 +0100
-Subject: [PATCH] Removed net access requirement in client unit tests (Fixes
- #40)
-
-Upstream-Status: Backport [https://github.com/miguelgrinberg/simple-websocket/commit/159e030c7c23060de989cebec6d98d776c75bcbd]
-Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
----
- tests/test_client.py | 34 +++++++++++++++++-----------------
- 1 file changed, 17 insertions(+), 17 deletions(-)
-
-diff --git a/tests/test_client.py b/tests/test_client.py
-index d986520..898b423 100644
---- a/tests/test_client.py
-+++ b/tests/test_client.py
-@@ -22,16 +22,16 @@ def get_client(self, mock_wsconn, url, events=[], subprotocols=None,
-     @mock.patch('simple_websocket.ws.WSConnection')
-     def test_make_client(self, mock_wsconn, mock_socket):
-         mock_socket.return_value.recv.return_value = b'x'
--        client = self.get_client(mock_wsconn, 'ws://example.com/ws?a=1')
-+        client = self.get_client(mock_wsconn, 'ws://localhost/ws?a=1')
-         assert client.sock == mock_socket()
-         assert client.receive_bytes == 4096
-         assert client.input_buffer == []
-         assert client.event.__class__.__name__ == 'Event'
-         client.sock.send.assert_called_with(
--            b"Request(host='example.com', target='/ws?a=1', extensions=[], "
-+            b"Request(host='localhost', target='/ws?a=1', extensions=[], "
-             b"extra_headers=[], subprotocols=[])")
-         assert not client.is_server
--        assert client.host == 'example.com'
-+        assert client.host == 'localhost'
-         assert client.port == 80
-         assert client.path == '/ws?a=1'
- 
-@@ -39,42 +39,42 @@ def test_make_client(self, mock_wsconn, mock_socket):
-     @mock.patch('simple_websocket.ws.WSConnection')
-     def test_make_client_subprotocol(self, mock_wsconn, mock_socket):
-         mock_socket.return_value.recv.return_value = b'x'
--        client = self.get_client(mock_wsconn, 'ws://example.com/ws?a=1',
-+        client = self.get_client(mock_wsconn, 'ws://localhost/ws?a=1',
-                                  subprotocols='foo')
-         assert client.subprotocols == ['foo']
-         client.sock.send.assert_called_with(
--            b"Request(host='example.com', target='/ws?a=1', extensions=[], "
-+            b"Request(host='localhost', target='/ws?a=1', extensions=[], "
-             b"extra_headers=[], subprotocols=['foo'])")
- 
-     @mock.patch('simple_websocket.ws.socket.socket')
-     @mock.patch('simple_websocket.ws.WSConnection')
-     def test_make_client_subprotocols(self, mock_wsconn, mock_socket):
-         mock_socket.return_value.recv.return_value = b'x'
--        client = self.get_client(mock_wsconn, 'ws://example.com/ws?a=1',
-+        client = self.get_client(mock_wsconn, 'ws://localhost/ws?a=1',
-                                  subprotocols=['foo', 'bar'])
-         assert client.subprotocols == ['foo', 'bar']
-         client.sock.send.assert_called_with(
--            b"Request(host='example.com', target='/ws?a=1', extensions=[], "
-+            b"Request(host='localhost', target='/ws?a=1', extensions=[], "
-             b"extra_headers=[], subprotocols=['foo', 'bar'])")
- 
-     @mock.patch('simple_websocket.ws.socket.socket')
-     @mock.patch('simple_websocket.ws.WSConnection')
-     def test_make_client_headers(self, mock_wsconn, mock_socket):
-         mock_socket.return_value.recv.return_value = b'x'
--        client = self.get_client(mock_wsconn, 'ws://example.com/ws?a=1',
-+        client = self.get_client(mock_wsconn, 'ws://localhost/ws?a=1',
-                                  headers={'Foo': 'Bar'})
-         client.sock.send.assert_called_with(
--            b"Request(host='example.com', target='/ws?a=1', extensions=[], "
-+            b"Request(host='localhost', target='/ws?a=1', extensions=[], "
-             b"extra_headers=[('Foo', 'Bar')], subprotocols=[])")
- 
-     @mock.patch('simple_websocket.ws.socket.socket')
-     @mock.patch('simple_websocket.ws.WSConnection')
-     def test_make_client_headers2(self, mock_wsconn, mock_socket):
-         mock_socket.return_value.recv.return_value = b'x'
--        client = self.get_client(mock_wsconn, 'ws://example.com/ws?a=1',
-+        client = self.get_client(mock_wsconn, 'ws://localhost/ws?a=1',
-                                  headers=[('Foo', 'Bar'), ('Foo', 'Baz')])
-         client.sock.send.assert_called_with(
--            b"Request(host='example.com', target='/ws?a=1', extensions=[], "
-+            b"Request(host='localhost', target='/ws?a=1', extensions=[], "
-             b"extra_headers=[('Foo', 'Bar'), ('Foo', 'Baz')], "
-             b"subprotocols=[])")
- 
-@@ -82,7 +82,7 @@ def test_make_client_headers2(self, mock_wsconn, mock_socket):
-     @mock.patch('simple_websocket.ws.WSConnection')
-     def test_send(self, mock_wsconn, mock_socket):
-         mock_socket.return_value.recv.return_value = b'x'
--        client = self.get_client(mock_wsconn, 'ws://example.com/ws')
-+        client = self.get_client(mock_wsconn, 'ws://localhost/ws')
-         while client.connected:
-             time.sleep(0.01)
-         with pytest.raises(simple_websocket.ConnectionClosed):
-@@ -102,7 +102,7 @@ def test_send(self, mock_wsconn, mock_socket):
-     @mock.patch('simple_websocket.ws.WSConnection')
-     def test_receive(self, mock_wsconn, mock_socket):
-         mock_socket.return_value.recv.return_value = b'x'
--        client = self.get_client(mock_wsconn, 'ws://example.com/ws', events=[
-+        client = self.get_client(mock_wsconn, 'ws://localhost/ws', events=[
-             [TextMessage('hello')],
-             [BytesMessage(b'hello')],
-         ])
-@@ -117,7 +117,7 @@ def test_receive(self, mock_wsconn, mock_socket):
-     @mock.patch('simple_websocket.ws.WSConnection')
-     def test_receive_after_close(self, mock_wsconn, mock_socket):
-         mock_socket.return_value.recv.return_value = b'x'
--        client = self.get_client(mock_wsconn, 'ws://example.com/ws', events=[
-+        client = self.get_client(mock_wsconn, 'ws://localhost/ws', events=[
-             [TextMessage('hello')],
-         ])
-         while client.connected:
-@@ -130,7 +130,7 @@ def test_receive_after_close(self, mock_wsconn, mock_socket):
-     @mock.patch('simple_websocket.ws.WSConnection')
-     def test_receive_ping(self, mock_wsconn, mock_socket):
-         mock_socket.return_value.recv.return_value = b'x'
--        client = self.get_client(mock_wsconn, 'ws://example.com/ws', events=[
-+        client = self.get_client(mock_wsconn, 'ws://localhost/ws', events=[
-             [Ping(b'hello')],
-         ])
-         while client.connected:
-@@ -141,7 +141,7 @@ def test_receive_ping(self, mock_wsconn, mock_socket):
-     @mock.patch('simple_websocket.ws.WSConnection')
-     def test_receive_empty(self, mock_wsconn, mock_socket):
-         mock_socket.return_value.recv.side_effect = [b'x', b'x', b'']
--        client = self.get_client(mock_wsconn, 'ws://example.com/ws', events=[
-+        client = self.get_client(mock_wsconn, 'ws://localhost/ws', events=[
-             [TextMessage('hello')],
-         ])
-         while client.connected:
-@@ -154,7 +154,7 @@ def test_receive_empty(self, mock_wsconn, mock_socket):
-     @mock.patch('simple_websocket.ws.WSConnection')
-     def test_close(self, mock_wsconn, mock_socket):
-         mock_socket.return_value.recv.return_value = b'x'
--        client = self.get_client(mock_wsconn, 'ws://example.com/ws')
-+        client = self.get_client(mock_wsconn, 'ws://localhost/ws')
-         while client.connected:
-             time.sleep(0.01)
-         with pytest.raises(simple_websocket.ConnectionClosed):
diff --git a/meta-python/recipes-devtools/python/python3-simple-websocket_1.1.0.bb b/meta-python/recipes-devtools/python/python3-simple-websocket_1.2.1.bb
similarity index 52%
rename from meta-python/recipes-devtools/python/python3-simple-websocket_1.1.0.bb
rename to meta-python/recipes-devtools/python/python3-simple-websocket_1.2.1.bb
index 2438495dd3..e9683ff2b9 100644
--- a/meta-python/recipes-devtools/python/python3-simple-websocket_1.1.0.bb
+++ b/meta-python/recipes-devtools/python/python3-simple-websocket_1.2.1.bb
@@ -1,14 +1,11 @@
 SUMMARY = "Simple WebSocket server and client for Python"
-HOMEPAGE = "https://github.com/miguelgrinberg/simple-websocket"
+HOMEPAGE = "https://code.miguelgrinberg.com/miguelgrinberg/simple-websocket"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=9d272c9fe2437531b5bbecf4fcc82e24"
 
 inherit pypi python_setuptools_build_meta ptest-python-pytest
 
-SRC_URI += "file://0001-Async-test-improvements-for-Python-3.14-48.patch \
-           file://0002-Removed-net-access-requirement-in-client-unit-tests.patch \
-           "
-SRC_URI[sha256sum] = "7939234e7aa067c534abdab3a9ed933ec9ce4691b0713c78acb195560aa52ae4"
+SRC_URI[sha256sum] = "f2a6041bbef09314e3d9a750c073d883a97712b18b9a6398575519cedf73c023"
 
 RDEPENDS:${PN} += " \
     python3-asyncio \
