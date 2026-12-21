Received: from rcdn-iport-7.cisco.com (rcdn-iport-7.cisco.com [173.37.86.78])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.51400.1797864583753023107
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 06:49:43 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=akOMh7mv;
 spf=pass (domain: cisco.com, ip: 173.37.86.78, mailfrom: asparmar@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=21539; q=dns/txt;
  s=iport01; t=1797864583; x=1799074183;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=hSHxY6N4GbDvPNeCC9ASR5nqHvS0J72/RbjhG36kpvo=;
  b=akOMh7mvnA9HvDL06jUHUdVSzPQQWUQQCrjenPdnmEYSFgIgQOx81GY9
   AAWX1nTZbVBZdH6krFtSxHKaVenwMFCBoteEUOT+pR+4YDQAHYCXsbPok
   ayTJ8SPU/SjCITioR1nHpYMDzRjXfZaxFchKeR7oO1bcHhg/J29Lnstua
   2LD0LonEOwtaqxoDH2WFHlWozxM/H0cY14YMGkCDWC3tu/ur8DbGSk63c
   JK1yC545r/gbtProS4TquKbOKMN8/T4xruT+sMT9M+h5W4ESQRhfWgH5v
   KIhZ3M//XjQEE5ppsCayjvQ79BCbpF6yMoAKAYb8X3xxADY5s8bDnKLv7
   A==;
X-CSE-ConnectionGUID: GnfTzP6kTO2o1nylpoo2bA==
X-CSE-MsgGUID: yRV8fP39TK2iDmPEh+ZpSQ==
X-IPAS-Result: =?us-ascii?q?A0BHAgDZOylr/47/Ja1agRWBRIIYP3VhQkkDlCmCIQOBE?=
 =?us-ascii?q?50WgX4LAQEBDzcNBAEBhD9GAk8VjUICJjQJDgECBgUBAQEBAQoBAQUBAQECA?=
 =?us-ascii?q?QcFgQ4Thk8NkBIBAgEDGg0LARgBPRwDAQIvKyMIGYIqWAGCdAIBEb1qgXkzg?=
 =?us-ascii?q?QGDKQGBVNs0AQsUAYE4hUKIKl0YAUSEPCcbG4FygRWCdHaBBUsBgRACgS0LE?=
 =?us-ascii?q?IZeBIINFYEMgVSBAYUvA4ZXAoFHihlIgR4DWSwBVRMNCgsHBYFoAzUSKhVuM?=
 =?us-ascii?q?h2BIzsXgQcbBgWBHIEegRKBA1uBKyZeIYEGgXUCglCCAAIBRkEOB0VTCSVDE?=
 =?us-ascii?q?kckIggSCQETGiwKgRo1PAkmPxUMZwsaBWAIAg0MbzkQMBwkLwUXJjwbB4EMJ?=
 =?us-ascii?q?xwaFg4CJQYTHwuBAxgFB2gHFScZBRgNSBEsNxUZBD5uB5VDgyExDB0HCQoaA?=
 =?us-ascii?q?QoGGgGBBRYFFFAoEZMmAZAcgiGhEQoog3uMJpU8GjOEBIFXkkOSVQuYfY4Lh?=
 =?us-ascii?q?VqPX0xQhGuBaDyBWXAVO4JnCUoZD4RRiVoOC4NggjaBUYFHyQ0kNQIJAy8BA?=
 =?us-ascii?q?QcCBw4DC4FokAABJwSBVAEB?=
IronPort-Data: A9a23:6toa3Kwb6KNNbsxN7VF6t+dnxyrEfRIJ4+MujC+fZmUNrF6WrkVVx
 2VNWTyBM/7ZN2L3L413aYq/pEIF7ZTcy9Y1S1Fo/1hgHilAwSbn6Xt1DatR0we6dJCroJdPt
 p1GAjX4BJlqCCKa/lH9aOWJQUBUjcmgXqD7BPPPJhd/TAplTDZJoR94kobVuKYw6TSCK13L4
 4KaT/H3Ygf/hWcuaDtMsspvlTs21BjMkGJA1rABTagjUG/2zxE9EJ8ZLKetGHr0KqE8NvK6X
 evK0Iai9Wrf+Ro3Yvv9+losWhRXKlJ6FVHmZkt+A8BOsDAbzsAB+vpT2M4nVKtio27hc+adZ
 zl6ncfYpQ8BZsUgkQmGOvVSO3kW0aZuoNcrLZUj2CCe5xWuTpfi/xlhJG4wM7EKwrh0PUYU8
 qUeOTQVaRfZjcvjldpXSsE07igiBNPgMIVavjRryivUSK57B5vCWK7No9Rf2V/chOgXQq2YP
 JVfM2cyKk2cOXWjOX9PYH46tO6znnDldjRCgFmUvqEwpWPUyWSd1ZCwbYWMJIbbFJ89ckCwt
 1j4r2rBWUAmF4ae5T+933LvtPf0pHauMG4VPPjinhJwu3WU3mEVBRgcWFe3rPX8hkOgVtZ3L
 00P5jFoqrA/8kGuRNTxUxC05nmesXYht8F4CeY27kSJj6HT+QvcXjVCRT9aY9tgv8gzLdA36
 mK0cxrSLWQHmNWopbi1rN94cRva1fApEFI/
IronPort-HdrOrdr: A9a23:vPBs26xUG2GX2y62eJY8KrPwAL1zdoMgy1knxilNoHtuA6ilfq
 +V8sjzuSWYtN9VYgBCpTniAtjkfZqjz/9ICOAqVN/INjUO+lHYTr2KhrGM/9SPIUHDH5ZmtZ
 tIQuxZFMD6C0R8gILR5Qm1FMtl/fy8mZrY4ts3CxxWPHhXg2YK1XYeNjqm
X-Talos-CUID: 9a23:0nVkl24YOAILQseno9ss20gaJtIdLH7h6y3XekmpDX5uT+efYArF
X-Talos-MUID: =?us-ascii?q?9a23=3A2Uce2AxTSGdAKA1TL4YyQT8fuTGaqLWUNhADqc5?=
 =?us-ascii?q?Xh+reNAB1AxqdzwavebZyfw=3D=3D?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="557162992"
Received: from rcdn-l-core-05.cisco.com ([173.37.255.142])
  by rcdn-iport-7.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 21 Dec 2026 14:49:42 +0000
Received: from sjc-ads-20495.cisco.com (sjc-ads-20495.cisco.com [171.70.188.248])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (4096 bits) client-digest SHA256)
	(Client CN "ciscoit-managed-infra-smtp-auth.cisco.com", Issuer "Internal Private TLS SubCA" (verified OK))
	by rcdn-l-core-05.cisco.com (Postfix) with ESMTPS id 7428D180007D3
	for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 14:49:42 +0000 (GMT)
Received: by sjc-ads-20495.cisco.com (Postfix, from userid 1877012)
	id 1B5F5CBF221; Mon, 21 Dec 2026 06:49:42 -0800 (PST)
From: "Ashishkumar Parmar X (asparmar - E INFOCHIPS PRIVATE LIMITED at Cisco)" <asparmar@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][scarthgap][PATCH 3/4] python3-aiohttp: fix CVE-2026-128126
Date: Mon, 21 Dec 2026 06:49:33 -0800
Message-Id: <20261221144934.2837943-3-asparmar@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261221144934.2837943-1-asparmar@cisco.com>
References: <20261221144934.2837943-1-asparmar@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: VERIFIED;sjc-ads-20495.cisco.com [171.70.188.248];TLSv1.3;TLS_AES_256_GCM_SHA384;256;ciscoit-managed-infra-smtp-auth.cisco.com
X-Outbound-SMTP-Client: 171.70.188.248, sjc-ads-20495.cisco.com
X-Outbound-Node: rcdn-l-core-05.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 14:49:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134760
Content-Type: text/plain; charset="utf-8"

From: Ashishkumar Parmar <asparmar@cisco.com>

This patch applies the upstream stable-branch form-field limit.
Request.post() now limits both URL-encoded and multipart fields by
default and returns HTTP 413 when the configured limit is exceeded.
The source patch includes request and functional regressions.

The aiohttp security advisory [2] lists commit [1] as the
stable-branch fix for this CVE.

[1] https://github.com/aio-libs/aiohttp/commit/615fec3d4f088f30d2ee72cad760152e92aa1c53
[2] https://github.com/aio-libs/aiohttp/security/advisories/GHSA-xgw8-8ccx-rmqh

Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
---
 .../python3-aiohttp/CVE-2026-128126.patch     | 563 ++++++++++++++++++
 .../python/python3-aiohttp_3.9.5.bb           |   1 +
 2 files changed, 564 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-128126.patch

diff --git a/meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-128126.patch b/meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-128126.patch
new file mode 100644
index 000000000..e2ae5ca8a
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-128126.patch
@@ -0,0 +1,563 @@
+From 87c66aa910a6aeb9b4d85a4d2812ca5e3f790403 Mon Sep 17 00:00:00 2001
+From: "J. Nick Koston" <nick@koston.org>
+Date: Wed, 16 Sep 2026 11:27:29 -0500
+Subject: [PATCH] [PR #13738/8b010057 backport][3.14] Add client_max_fields
+ option to Application (#13741)
+
+Fixes
+#123
+
+CVE: CVE-2026-128126
+Upstream-Status: Backport [https://github.com/aio-libs/aiohttp/commit/615fec3d4f088f30d2ee72cad760152e92aa1c53]
+
+Backport Changes:
+- The current yarl lacks query_to_pairs; use parse_qsl with
+  max_num_fields while preserving existing charset decoding.
+- Pass actual_size to HTTPRequestEntityTooLarge as required by the
+  current exception constructor.
+- Rebase request initialization and multipart field counting on the
+  earlier Scarthgap CVE-2026-111748 and CVE-2026-111066 fixes,
+  preserving transport metadata and payload-size enforcement.
+- Adapt the functional test to the available FormData interface,
+  retaining default-limit and disabled-limit HTTP cases.
+- Omit upstream 3.14.4 versionadded directives from the docs; they
+  do not describe this older backport version.
+- Omit upstream AGENTS.md and CHANGES/13738.feature.rst; neither
+  affects the security fix or package behavior.
+
+Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
+---
+ aiohttp/test_utils.py        |  10 +++-
+ aiohttp/web_app.py           |   4 ++
+ aiohttp/web_request.py       |  42 +++++++++++--
+ docs/web_advanced.rst        |   3 +-
+ docs/web_quickstart.rst      |   5 +-
+ docs/web_reference.rst       |  23 ++++++-
+ tests/test_web_functional.py |  61 +++++++++++++++++++
+ tests/test_web_request.py    | 140 ++++++++++++++++++++++++++++++++++++++++++-
+ 8 files changed, 276 insertions(+), 12 deletions(-)
+
+diff --git a/aiohttp/test_utils.py b/aiohttp/test_utils.py
+index a12bb05..4beadbc 100644
+--- a/aiohttp/test_utils.py
++++ b/aiohttp/test_utils.py
+@@ -585,6 +585,7 @@ def make_mocked_request(
+     payload: Any = sentinel,
+     sslcontext: Optional[SSLContext] = None,
+     client_max_size: int = 1024**2,
++    client_max_fields: int = 1000,
+     loop: Any = ...,
+ ) -> Request:
+     """Creates mocked web.Request testing purposes.
+@@ -658,7 +659,14 @@ def make_mocked_request(
+         payload = mock.Mock()
+ 
+     req = Request(
+-        message, payload, protocol, writer, task, loop, client_max_size=client_max_size
++        message,
++        payload,
++        protocol,
++        writer,
++        task,
++        loop,
++        client_max_size=client_max_size,
++        client_max_fields=client_max_fields,
+     )
+ 
+     match_info = UrlMappingMatchInfo(
+diff --git a/aiohttp/web_app.py b/aiohttp/web_app.py
+index 91bf5fd..4240d24 100644
+--- a/aiohttp/web_app.py
++++ b/aiohttp/web_app.py
+@@ -98,6 +98,7 @@ class Application(MutableMapping[Union[str, AppKey[Any]], Any]):
+             "_on_shutdown",
+             "_on_cleanup",
+             "_client_max_size",
++            "_client_max_fields",
+             "_cleanup_ctx",
+         ]
+     )
+@@ -110,6 +111,7 @@ class Application(MutableMapping[Union[str, AppKey[Any]], Any]):
+         middlewares: Iterable[Middleware] = (),
+         handler_args: Optional[Mapping[str, Any]] = None,
+         client_max_size: int = 1024**2,
++        client_max_fields: int = 1000,
+         loop: Optional[asyncio.AbstractEventLoop] = None,
+         debug: Any = ...,  # mypy doesn't support ellipsis
+     ) -> None:
+@@ -156,6 +158,7 @@ class Application(MutableMapping[Union[str, AppKey[Any]], Any]):
+         self._on_startup.append(self._cleanup_ctx._on_startup)
+         self._on_cleanup.append(self._cleanup_ctx._on_cleanup)
+         self._client_max_size = client_max_size
++        self._client_max_fields = client_max_fields
+ 
+     def __init_subclass__(cls: Type["Application"]) -> None:
+         warnings.warn(
+@@ -490,6 +493,7 @@ class Application(MutableMapping[Union[str, AppKey[Any]], Any]):
+             task,
+             self._loop,
+             client_max_size=self._client_max_size,
++            client_max_fields=self._client_max_fields,
+         )
+ 
+     def _prepare_middleware(self) -> Iterator[Tuple[Middleware, bool]]:
+diff --git a/aiohttp/web_request.py b/aiohttp/web_request.py
+index ef6bf36..0194131 100644
+--- a/aiohttp/web_request.py
++++ b/aiohttp/web_request.py
+@@ -147,6 +147,14 @@ _FORWARDED_PAIR_RE: Final[Pattern[str]] = re.compile(_FORWARDED_PAIR)
+ ############################################################
+ 
+ 
++def _too_many_fields(max_fields: int) -> HTTPRequestEntityTooLarge:
++    return HTTPRequestEntityTooLarge(
++        max_fields,
++        max_fields + 1,
++        text=f"Maximum number of form fields {max_fields} exceeded.",
++    )
++
++
+ class BaseRequest(MutableMapping[str, Any], HeadersMixin):
+ 
+     POST_METHODS = {
+@@ -173,6 +181,7 @@ class BaseRequest(MutableMapping[str, Any], HeadersMixin):
+             "_cache",
+             "_task",
+             "_client_max_size",
++            "_client_max_fields",
+             "_loop",
+             "_transport_sslcontext",
+             "_transport_peername",
+@@ -189,6 +198,7 @@ class BaseRequest(MutableMapping[str, Any], HeadersMixin):
+         loop: asyncio.AbstractEventLoop,
+         *,
+         client_max_size: int = 1024**2,
++        client_max_fields: int = 1000,
+         state: Optional[Dict[str, Any]] = None,
+         scheme: Optional[str] = None,
+         host: Optional[str] = None,
+@@ -235,6 +245,7 @@ class BaseRequest(MutableMapping[str, Any], HeadersMixin):
+         self._state = state
+         self._task = task
+         self._client_max_size = client_max_size
++        self._client_max_fields = client_max_fields
+         self._loop = loop
+ 
+         if scheme is not None:
+@@ -254,6 +265,7 @@ class BaseRequest(MutableMapping[str, Any], HeadersMixin):
+         host: Union[str, _SENTINEL] = sentinel,
+         remote: Union[str, _SENTINEL] = sentinel,
+         client_max_size: Union[int, _SENTINEL] = sentinel,
++        client_max_fields: Union[int, _SENTINEL] = sentinel,
+     ) -> "BaseRequest":
+         """Clone itself with replacement some attributes.
+ 
+@@ -289,6 +301,8 @@ class BaseRequest(MutableMapping[str, Any], HeadersMixin):
+             kwargs["remote"] = remote
+         if client_max_size is sentinel:
+             client_max_size = self._client_max_size
++        if client_max_fields is sentinel:
++            client_max_fields = self._client_max_fields
+ 
+         return self.__class__(
+             message,
+@@ -298,6 +312,7 @@ class BaseRequest(MutableMapping[str, Any], HeadersMixin):
+             self._task,
+             self._loop,
+             client_max_size=client_max_size,
++            client_max_fields=client_max_fields,
+             state=self._state.copy(),
+             **kwargs,
+         )
+@@ -324,6 +339,10 @@ class BaseRequest(MutableMapping[str, Any], HeadersMixin):
+     def client_max_size(self) -> int:
+         return self._client_max_size
+ 
++    @property
++    def client_max_fields(self) -> int:
++        return self._client_max_fields
++
+     @reify
+     def message(self) -> RawRequestMessage:
+         warnings.warn("Request.message is deprecated", DeprecationWarning, stacklevel=3)
+@@ -756,6 +775,7 @@ class BaseRequest(MutableMapping[str, Any], HeadersMixin):
+         if content_type == "multipart/form-data":
+             multipart = await self.multipart()
+             max_size = self._client_max_size
++            max_fields = self._client_max_fields
+ 
+             payload = self._payload
+             while (field := await multipart.next()) is not None:
+@@ -765,6 +785,8 @@ class BaseRequest(MutableMapping[str, Any], HeadersMixin):
+                     raise HTTPRequestEntityTooLarge(
+                         max_size=max_size, actual_size=payload.total_bytes
+                     )
++                if 0 < max_fields <= len(out):
++                    raise _too_many_fields(max_fields)
+ 
+                 field_ct = field.headers.get(hdrs.CONTENT_TYPE)
+ 
+@@ -847,13 +869,19 @@ class BaseRequest(MutableMapping[str, Any], HeadersMixin):
+             data = await self.read()
+             if data:
+                 charset = self.charset or "utf-8"
+-                out.extend(
+-                    parse_qsl(
+-                        data.rstrip().decode(charset),
+-                        keep_blank_values=True,
+-                        encoding=charset,
++                max_fields = self._client_max_fields
++                query = data.rstrip().decode(charset)
++                try:
++                    out = MultiDict(
++                        parse_qsl(
++                            query,
++                            keep_blank_values=True,
++                            encoding=charset,
++                            max_num_fields=max_fields if max_fields > 0 else None,
++                        )
+                     )
+-                )
++                except ValueError:
++                    raise _too_many_fields(max_fields) from None
+ 
+         self._post = MultiDictProxy(out)
+         return self._post
+@@ -926,6 +954,7 @@ class Request(BaseRequest):
+         host: Union[str, _SENTINEL] = sentinel,
+         remote: Union[str, _SENTINEL] = sentinel,
+         client_max_size: Union[int, _SENTINEL] = sentinel,
++        client_max_fields: Union[int, _SENTINEL] = sentinel,
+     ) -> "Request":
+         ret = super().clone(
+             method=method,
+@@ -935,6 +964,7 @@ class Request(BaseRequest):
+             host=host,
+             remote=remote,
+             client_max_size=client_max_size,
++            client_max_fields=client_max_fields,
+         )
+         new_ret = cast(Request, ret)
+         new_ret._match_info = self._match_info
+diff --git a/docs/web_advanced.rst b/docs/web_advanced.rst
+index d2ba301..798b7eb 100644
+--- a/docs/web_advanced.rst
++++ b/docs/web_advanced.rst
+@@ -1164,7 +1164,8 @@ That's why *aiohttp server* should setup *forwarded* headers in custom
+ middleware in tight conjunction with *reverse proxy configuration*.
+ 
+ For changing :attr:`BaseRequest.scheme` :attr:`BaseRequest.host`
+-:attr:`BaseRequest.remote` and :attr:`BaseRequest.client_max_size`
++:attr:`BaseRequest.remote`, :attr:`BaseRequest.client_max_size` and
++:attr:`BaseRequest.client_max_fields`
+ the middleware might use :meth:`BaseRequest.clone`.
+ 
+ .. seealso::
+diff --git a/docs/web_quickstart.rst b/docs/web_quickstart.rst
+index c36a995..9fe5b18 100644
+--- a/docs/web_quickstart.rst
++++ b/docs/web_quickstart.rst
+@@ -473,8 +473,9 @@ To access form data with ``"POST"`` method use
+ :meth:`aiohttp.web.BaseRequest.post` accepts both
+ ``'application/x-www-form-urlencoded'`` and ``'multipart/form-data'``
+ form's data encoding (e.g. ``<form enctype="multipart/form-data">``).
+-It stores files data in temporary directory. If `client_max_size` is
+-specified `post` raises `ValueError` exception.
++It stores files data in temporary directory. If the body exceeds
++`client_max_size` or the form has more than `client_max_fields` fields,
++`post` raises `HTTPRequestEntityTooLarge`.
+ For efficiency use :meth:`aiohttp.web.BaseRequest.multipart`, It is especially effective
+ for uploading large files (:ref:`aiohttp-web-file-upload`).
+ 
+diff --git a/docs/web_reference.rst b/docs/web_reference.rst
+index 1f93402..c4d4bd2 100644
+--- a/docs/web_reference.rst
++++ b/docs/web_reference.rst
+@@ -157,6 +157,16 @@ and :ref:`aiohttp-web-signals` handlers.
+ 
+       Read-only :class:`int` property.
+ 
++   .. attribute:: client_max_fields
++
++      The maximum number of fields accepted by :meth:`post` for
++      URL-encoded and multipart forms. The default is ``1000``;
++      ``0`` disables the limit. Empty URL-encoded segments count.
++
++      The value could be overridden by :meth:`~BaseRequest.clone`.
++
++      Read-only :class:`int` property.
++
+    .. attribute:: path_qs
+ 
+       The URL including PATH_INFO and the query string. e.g.,
+@@ -492,6 +502,10 @@ and :ref:`aiohttp-web-signals` handlers.
+       *application/x-www-form-urlencoded* or *multipart/form-data*
+       returns empty multidict.
+ 
++      Raises ``HTTPRequestEntityTooLarge`` if the body exceeds
++      :attr:`client_max_size` or the form has more than
++      :attr:`client_max_fields` fields.
++
+       .. note::
+ 
+          The method **does** store read data internally, subsequent
+@@ -1339,7 +1353,7 @@ Application and Router
+ 
+ .. class:: Application(*, logger=<default>, router=None, middlewares=(), \
+                        handler_args=None, client_max_size=1024**2, \
+-                       loop=None, debug=...)
++                       client_max_fields=1000, loop=None, debug=...)
+ 
+    Application is a synonym for web-server.
+ 
+@@ -1392,6 +1406,13 @@ Application and Router
+                            value, it raises an
+                            `HTTPRequestEntityTooLarge` exception.
+ 
++   :param client_max_fields: maximum number of form fields accepted by
++                             :meth:`BaseRequest.post`. Empty URL-encoded
++                             segments count toward the limit. If the
++                             limit is exceeded, it raises an
++                             `HTTPRequestEntityTooLarge` exception.
++                             ``0`` disables the limit. Default is ``1000``.
++
+    :param loop: event loop
+ 
+       .. deprecated:: 2.0
+diff --git a/tests/test_web_functional.py b/tests/test_web_functional.py
+index 5c382e1..4dc9221 100644
+--- a/tests/test_web_functional.py
++++ b/tests/test_web_functional.py
+@@ -1932,6 +1932,67 @@ async def test_app_max_client_size(aiohttp_client: AiohttpClient) -> None:
+     await resp.release()
+ 
+ 
++async def test_app_max_client_fields(aiohttp_client: AiohttpClient) -> None:
++    async def handler(request: web.Request) -> web.Response:
++        form = await request.post()
++        return web.Response(text=str(len(form)))
++
++    app = web.Application(client_max_fields=2)
++    app.router.add_post("/", handler)
++    client = await aiohttp_client(app)
++
++    resp = await client.post("/", data={"a": "1", "b": "2"})
++    assert resp.status == 200
++    assert await resp.text() == "2"
++    await resp.release()
++
++    resp = await client.post("/", data={"a": "1", "b": "2", "c": "3"})
++    assert resp.status == 413
++    assert "Maximum number of form fields 2 exceeded." in await resp.text()
++    await resp.release()
++
++    form = FormData()
++    form.add_field("a", "1", content_type="text/plain")
++    form.add_field("b", "2")
++    form.add_field("c", "3")
++    resp = await client.post("/", data=form)
++    assert resp.status == 413
++    assert "Maximum number of form fields 2 exceeded." in await resp.text()
++    await resp.release()
++
++
++async def test_app_default_max_client_fields(aiohttp_client: AiohttpClient) -> None:
++    async def handler(request: web.Request) -> web.Response:
++        form = await request.post()
++        return web.Response(text=str(len(form)))
++
++    app = web.Application()
++    app.router.add_post("/", handler)
++    client = await aiohttp_client(app)
++    data = {f"f{i}": "v" for i in range(1001)}
++
++    resp = await client.post("/", data=data)
++    assert resp.status == 413
++    assert "Maximum number of form fields 1000 exceeded." in await resp.text()
++    await resp.release()
++
++
++async def test_app_disabled_max_client_fields(aiohttp_client: AiohttpClient) -> None:
++    async def handler(request: web.Request) -> web.Response:
++        form = await request.post()
++        return web.Response(text=str(len(form)))
++
++    app = web.Application(client_max_fields=0)
++    app.router.add_post("/", handler)
++    client = await aiohttp_client(app)
++    data = {f"f{i}": "v" for i in range(1001)}
++
++    resp = await client.post("/", data=data)
++    assert resp.status == 200
++    assert await resp.text() == "1001"
++    await resp.release()
++
++
+ async def test_app_max_client_size_adjusted(aiohttp_client: AiohttpClient) -> None:
+     async def handler(request: web.Request) -> web.Response:
+         await request.post()
+diff --git a/tests/test_web_request.py b/tests/test_web_request.py
+index 79ddcde..0f03f58 100644
+--- a/tests/test_web_request.py
++++ b/tests/test_web_request.py
+@@ -2,7 +2,7 @@ import asyncio
+ import datetime
+ import socket
+ from collections.abc import MutableMapping
+-from typing import Any
++from typing import Any, List, Optional, Tuple
+ from unittest import mock
+ 
+ import pytest
+@@ -577,6 +577,15 @@ def test_clone_override_client_max_size() -> None:
+     assert req2.client_max_size == 2048
+ 
+ 
++def test_client_max_fields_default_and_clone() -> None:
++    req = make_mocked_request("GET", "/path")
++    assert req.client_max_fields == 1000
++
++    req = make_mocked_request("GET", "/path", client_max_fields=5)
++    assert req.clone().client_max_fields == 5
++    assert req.clone(client_max_fields=10).client_max_fields == 10
++
++
+ def test_clone_method() -> None:
+     req = make_mocked_request("GET", "/path")
+     req2 = req.clone(method="POST")
+@@ -669,6 +678,135 @@ async def test_multipart_formdata(protocol) -> None:
+     assert dict(result) == {"a": "b", "c": "d"}
+ 
+ 
++async def test_multipart_formdata_field_limit(protocol: BaseProtocol) -> None:
++    body = b"".join(
++        b"--b\r\nContent-Disposition: form-data; name=\"f%d\"\r\n\r\nv\r\n" % i
++        for i in range(3)
++    ) + b"--b--\r\n"
++    payload = StreamReader(protocol, 2**16, loop=asyncio.get_running_loop())
++    payload.feed_data(body)
++    payload.feed_eof()
++    req = make_mocked_request(
++        "POST",
++        "/",
++        headers={"Content-Type": "multipart/form-data; boundary=b"},
++        payload=payload,
++        client_max_fields=2,
++    )
++    with pytest.raises(HTTPRequestEntityTooLarge) as err:
++        await req.post()
++    assert err.value.status_code == 413
++    assert err.value.text == "Maximum number of form fields 2 exceeded."
++
++
++@pytest.mark.parametrize("max_fields", [0, -1, 3])
++async def test_multipart_formdata_within_field_limit(
++    protocol: BaseProtocol, max_fields: int
++) -> None:
++    body = b"".join(
++        b"--b\r\nContent-Disposition: form-data; name=\"f%d\"\r\n\r\nv\r\n" % i
++        for i in range(3)
++    ) + b"--b--\r\n"
++    payload = StreamReader(protocol, 2**16, loop=asyncio.get_running_loop())
++    payload.feed_data(body)
++    payload.feed_eof()
++    req = make_mocked_request(
++        "POST",
++        "/",
++        headers={"Content-Type": "multipart/form-data; boundary=b"},
++        payload=payload,
++        client_max_fields=max_fields,
++    )
++    assert len(await req.post()) == 3
++
++
++@pytest.mark.parametrize(
++    ("body", "max_fields", "expected_count"),
++    [
++        (b"a=1&b=2", 2, 2),
++        (b"a=1&b=2&c=3", 2, None),
++        (b"a=1&&b=2", 2, None),
++        (b"a=1&b=2&c=3", 0, 3),
++        (b"a=1&b=2&c=3", -1, 3),
++    ],
++)
++async def test_urlencoded_form_field_limit(
++    protocol: BaseProtocol, body: bytes, max_fields: int, expected_count: Optional[int]
++) -> None:
++    payload = StreamReader(protocol, 2**16, loop=asyncio.get_running_loop())
++    payload.feed_data(body)
++    payload.feed_eof()
++    req = make_mocked_request(
++        "POST",
++        "/",
++        headers={"Content-Type": "application/x-www-form-urlencoded"},
++        payload=payload,
++        client_max_fields=max_fields,
++    )
++    if expected_count is None:
++        with pytest.raises(HTTPRequestEntityTooLarge) as err:
++            await req.post()
++        assert err.value.status_code == 413
++        assert err.value.text == "Maximum number of form fields 2 exceeded."
++    else:
++        assert len(await req.post()) == expected_count
++
++
++async def test_urlencoded_duplicate_keys_default_field_limit(
++    protocol: BaseProtocol,
++) -> None:
++    body = b"&".join([b"k=v"] * 1001)
++    payload = StreamReader(protocol, 2**16, loop=asyncio.get_running_loop())
++    payload.feed_data(body)
++    payload.feed_eof()
++    req = make_mocked_request(
++        "POST",
++        "/",
++        headers={"Content-Type": "application/x-www-form-urlencoded"},
++        payload=payload,
++    )
++    with pytest.raises(HTTPRequestEntityTooLarge) as err:
++        await req.post()
++    assert err.value.text == "Maximum number of form fields 1000 exceeded."
++
++
++@pytest.mark.parametrize(
++    ("body", "content_type", "expected"),
++    [
++        (
++            b"a=1+2&b=&&c&d=%zz&e=%C3%A9&f=%FF",
++            "application/x-www-form-urlencoded",
++            [
++                ("a", "1 2"),
++                ("b", ""),
++                ("c", ""),
++                ("d", "%zz"),
++                ("e", "\u00e9"),
++                ("f", "\ufffd"),
++            ],
++        ),
++        (
++            b"a=%E9&b=\xe9",
++            "application/x-www-form-urlencoded; charset=latin-1",
++            [("a", "\u00e9"), ("b", "\u00e9")],
++        ),
++    ],
++)
++async def test_urlencoded_form_decoding_unchanged(
++    protocol: BaseProtocol,
++    body: bytes,
++    content_type: str,
++    expected: List[Tuple[str, str]],
++) -> None:
++    payload = StreamReader(protocol, 2**16, loop=asyncio.get_running_loop())
++    payload.feed_data(body)
++    payload.feed_eof()
++    req = make_mocked_request(
++        "POST", "/", headers={"Content-Type": content_type}, payload=payload
++    )
++    assert list((await req.post()).items()) == expected
++
++
+ async def test_multipart_formdata_field_missing_name(protocol: BaseProtocol) -> None:
+     # Ensure ValueError is raised when Content-Disposition has no name
+     payload = StreamReader(protocol, 2**16, loop=asyncio.get_event_loop())
diff --git a/meta-python/recipes-devtools/python/python3-aiohttp_3.9.5.bb b/meta-python/recipes-devtools/python/python3-aiohttp_3.9.5.bb
index d6fcf26f7..2c1dde508 100644
--- a/meta-python/recipes-devtools/python/python3-aiohttp_3.9.5.bb
+++ b/meta-python/recipes-devtools/python/python3-aiohttp_3.9.5.bb
@@ -52,6 +52,7 @@ SRC_URI += "file://CVE-2024-52304.patch \
            file://CVE-2026-69244.patch \
            file://CVE-2026-128124.patch \
            file://CVE-2026-128125.patch \
+           file://CVE-2026-128126.patch \
            "
 
 CVE_STATUS[CVE-2026-34515] = "not-applicable-platform: Vulnerability only affects applications running on Windows"
-- 
2.35.6

