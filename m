Received: from rcdn-iport-4.cisco.com (rcdn-iport-4.cisco.com [173.37.86.75])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.51125.1797864584148417723
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 06:49:44 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=KGTsM58h;
 spf=pass (domain: cisco.com, ip: 173.37.86.75, mailfrom: asparmar@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=57528; q=dns/txt;
  s=iport01; t=1797864584; x=1799074184;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=PpFLN5lNSM8tb58mk7mNUaO1KOAA11ClvYFf0zXvGGI=;
  b=KGTsM58hiky29zRSnTH1u+1U9ssjfS05PP4alZJ2JoIoNQINUUql7rL2
   CIiKhS3PzkpmokSyy+eC4vwYjBVpnbdCuCgbF7aC2mAoJ772pxjysM2hU
   uENohSwg7ga6F12WNdwH3BdNBzWrd+jMzeXH8uMIGwn9Yr8Ian043MlmO
   9NXr4aBJbGaZK4Q+hnPVN/9Y8GyGRFFQO1FvMnibdLair8aUdL53Ika3W
   i+SIWVzRLLAN0DvnAri9pD0ygxuRrpZ6OZgEoRgWTTN5+0t2zV01vnfuw
   DJwBzuu7+E3D8CeWJupoBseZUxUQ6Q7ND6bmsWvmBxndiM9UZ213wk007
   Q==;
X-CSE-ConnectionGUID: mxXrgP9qQT2kTunBHZMeQg==
X-CSE-MsgGUID: /3bd1wvVSJWvFdmQWJKK3w==
X-IPAS-Result: =?us-ascii?q?A0AbAABZOylr/5H/Ja1RCRwBAQEBAQEHAQESAQEEBAEBg?=
 =?us-ascii?q?XwHAQELAYIXP3VhQkkDjHGHOIIhA4ETggqOM4xZgX4LAQEBDzcNBAEBhD9GA?=
 =?us-ascii?q?o4mAiY0CQ4BAgYFAQEBAQEKAQEFAQEBAgEHBYEOE4ZPDZASAQIBAxoBDAsBG?=
 =?us-ascii?q?T0cAgEBAi8kByMIGYIqWAGCcQMCARG9aoF5M4EBgypDQVDbNAELFAGBOAGBc?=
 =?us-ascii?q?oNPiCpdGAFEhDwnGxuBcoEVgnR2gQWBXAEBAgGBMQQQAoZcBIIigQyBVB5jC?=
 =?us-ascii?q?YUphlcCgUeKGUiBHgNZLAFVEw0KCwcFgWgDNRIqFW4yHYEjOxeBBxsGBYEcg?=
 =?us-ascii?q?R6BEoEDW4ErJl4hgQaBdQKCUIIAAgFGQQ4HRVMJJUMSRyQiCBIJARMaLAqBG?=
 =?us-ascii?q?jU8CSY/FQxnCxoFYAgCDQxvORAwHCQvBRcmPBsHgQwnHBoWDgIlBhMfC4EDG?=
 =?us-ascii?q?AUHaAcVJxkFGA1IESw3FRkEPm4HlUOCGRZyDh8EDCQgDQEbCgQBAQQTaAYMD?=
 =?us-ascii?q?w8lDAwBFwcCGgUFCRAEAiqSXgkCAZAcgiGBNZ9cCiiDe4wmlTwaM4QEgVeke?=
 =?us-ascii?q?R8LmH2CWYJ6gy6CN4JTiQgNjEMDKhk3hGuBaDyBWXAVO4JnCUoZD1iNVgEKC?=
 =?us-ascii?q?4NghFBDUch3JDUCAQgDLwEBBwIHDgMLgWiQAAEBJgQDcWABAQ?=
IronPort-Data: A9a23:1XGBPaghuB60qzCYR1K4JmZEX161MBEKZh0ujC45NGQN5FlHY01je
 htvXGiCOv2NYzH3eox/OY/gp0hV6pLSyYNlHANspS09Q3xjpJueD7x1DKtf0wB+jyHnZBg6h
 ynLQoCYdKjYdleF+FHwdOCn/SMhvU2xbuKUIPbePSxsThNTRi4kiBZy88Y0mYcAbeKRW2thg
 vus5ZeOULOZ82QsaDxNsfja8EoHUMna4Vv0gHRvPZing3eG/5UlJMp3Db28KXL+Xr5VEoaSL
 87fzKu093/u5BwkDNWoiN7TKiXmlZaLYGBiIlIPM0STqkAqSh4ai87XB9JAAatjsAhlqvgqo
 Dl7WTNcfi9yVkHEsLx1vxC1iEiSN4UekFPMCSDXXcB+UyQqflO0q8iCAn3aMqUd6tZtDlkf7
 MUkcjMxcxapp9CTzYu0H7wEasQLdKEHPasFsX1miDWcBvE8TNWbE+PB5MRT23E7gcUm8fT2P
 pVCL2EwKk6dPlsWZgp/5JEWxI9EglH2aCVRslecv4I84nPYy0p6172F3N/9J4HVFZUFwx3Dz
 o7A1yOiCB1DK8Kh8hi67Fygg9bwvwDYA51HQdVU8dYv2jV/3Fc7DwUbU1a+q/S1hkOyHt5SN
 UEQ0i4vtrQpskuzQ9/wWhe1rHKJslgbQdU4LgEhwBuGxqyR50OSAXIJC2YRLtcnr8QxAzct0
 zdlgu/UONCmi5XNIVr1y1tehWra1fQ9RYPaWRI5cA==
IronPort-HdrOrdr: A9a23:2Zlh4K4lvQXjvqiWsgPXwOTXdLJyesId70hD6qkXc20wTiX2ra
 6TdZgguCMczQxhO03I+urwXZVoP0m8yXcd2+B4Vt2ftUvdyQmVxepZgrcKrQeNJ8SHzI5g/J
 YlVbRiA9vtClU/p8P77A6kV+sE+rC8gceVbSO09QYVcemsAJsQiTtENg==
X-Talos-CUID: =?us-ascii?q?9a23=3AOwfpI2luODAbJGuIPPz6SzzZt+7XOXjN/G3fGx6?=
 =?us-ascii?q?hMFozS4GIT3WwyoZpqsU7zg=3D=3D?=
X-Talos-MUID: =?us-ascii?q?9a23=3A1Nf0nQ0YVanH0LQseyeM/1EsfzUjpP+kBBkSj6s?=
 =?us-ascii?q?9mfaaGyB1Agi/rxfsXdpy?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="557888533"
Received: from rcdn-l-core-08.cisco.com ([173.37.255.145])
  by rcdn-iport-4.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 21 Dec 2026 14:49:42 +0000
Received: from sjc-ads-20495.cisco.com (sjc-ads-20495.cisco.com [171.70.188.248])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (4096 bits) client-digest SHA256)
	(Client CN "ciscoit-managed-infra-smtp-auth.cisco.com", Issuer "Internal Private TLS SubCA" (verified OK))
	by rcdn-l-core-08.cisco.com (Postfix) with ESMTPS id 70FE618000477
	for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 14:49:42 +0000 (GMT)
Received: by sjc-ads-20495.cisco.com (Postfix, from userid 1877012)
	id 18FF3CC2EF1; Mon, 21 Dec 2026 06:49:42 -0800 (PST)
From: "Ashishkumar Parmar X (asparmar - E INFOCHIPS PRIVATE LIMITED at Cisco)" <asparmar@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][scarthgap][PATCH 2/4] python3-aiohttp: fix CVE-2026-128125
Date: Mon, 21 Dec 2026 06:49:32 -0800
Message-Id: <20261221144934.2837943-2-asparmar@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261221144934.2837943-1-asparmar@cisco.com>
References: <20261221144934.2837943-1-asparmar@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: VERIFIED;sjc-ads-20495.cisco.com [171.70.188.248];TLSv1.3;TLS_AES_256_GCM_SHA384;256;ciscoit-managed-infra-smtp-auth.cisco.com
X-Outbound-SMTP-Client: 171.70.188.248, sjc-ads-20495.cisco.com
X-Outbound-Node: rcdn-l-core-08.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 14:49:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134762
Content-Type: text/plain; charset="utf-8"

From: Ashishkumar Parmar <asparmar@cisco.com>

This patch backports the upstream stable-branch cookie limits to
response parsing, CookieJar storage, and outgoing Cookie headers.
Focused regressions cover the adapted code paths.

The aiohttp security advisory [2] lists commit [1] as the
stable-branch fix for this CVE.

[1] https://github.com/aio-libs/aiohttp/commit/6963ee0befec1502b6bb7b4db6c72d044c08f4fa
[2] https://github.com/aio-libs/aiohttp/security/advisories/GHSA-5pv8-vvhc-h7jv

Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
---
 .../python3-aiohttp/CVE-2026-128125.patch     | 1556 +++++++++++++++++
 .../python/python3-aiohttp_3.9.5.bb           |    1 +
 2 files changed, 1557 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-128125.patch

diff --git a/meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-128125.patch b/meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-128125.patch
new file mode 100644
index 000000000..a6453bc65
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-128125.patch
@@ -0,0 +1,1556 @@
+From a8a7002ac39b4de5ab3caf8bc1a244cb6f392de0 Mon Sep 17 00:00:00 2001
+From: "J. Nick Koston" <nick@koston.org>
+Date: Sun, 4 Oct 2026 16:03:11 -0500
+Subject: [PATCH] [PR #13930/b1f6c87b backport][3.14] Add limits for client
+ cookie handling (#13942)
+
+CVE: CVE-2026-128125
+Upstream-Status: Backport [https://github.com/aio-libs/aiohttp/commit/6963ee0befec1502b6bb7b4db6c72d044c08f4fa]
+
+Backport Changes:
+- The current source lacks aiohttp/_cookie_helpers.py and uses a
+  different CookieJar layout. Put the same limits in the current jar
+  and aiohttp/_cookie_security.py instead.
+- Apply Set-Cookie response limits in aiohttp/client_reqrep.py, where
+  the current response parser exposes raw headers.
+- Rebase onto the earlier Scarthgap cookie fixes for
+  CVE-2026-111749, CVE-2026-111063, and CVE-2026-111065, keeping
+  their host-only scope and trusted secure-origin behavior.
+- Exercise the new header-ingestion method in the connection-cleanup
+  regression and scope the expected constructor warning in the
+  synchronous cookie-limit tests.
+- Preserve upstream mixed Secure-cookie eviction and global-limit
+  insertion behavior in the older jar; add boundary regressions.
+- Bound legacy pickle loads and use bounded JSON persistence so a
+  saved jar cannot bypass the storage limits.
+- Adapt the existing CookieJar tests to assert normalized stored
+  cookies and bounded persistence. Use a non-Secure Morsel for the
+  HTTP attribute-stripping test; Secure is filtered on HTTP.
+- Omit CHANGES/13930.*, CONTRIBUTORS.txt,
+  docs/client_reference.rst, and docs/spelling_wordlist.txt;
+  these do not affect the fix.
+- Omit tests/test_benchmarks_cookiejar.py, which is an upstream
+  benchmark. Cover the response and helper paths from upstream
+  tests/test_client_response.py and tests/test_cookie_helpers.py in
+  tests/test_cookie_limits.py for this source layout.
+
+Co-authored-by: iamibi <8592115+iamibi@users.noreply.github.com>
+Fixes
+#123
+Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
+---
+ aiohttp/_cookie_security.py     | 180 +++++++++++++
+ aiohttp/client.py               |  28 +-
+ aiohttp/client_reqrep.py        |  34 ++-
+ aiohttp/cookiejar.py            | 311 ++++++++++++++++++---
+ tests/test_client_functional.py |  24 +-
+ tests/test_cookie_limits.py     | 581 ++++++++++++++++++++++++++++++++++++++++
+ tests/test_cookiejar.py         |  20 +-
+ 7 files changed, 1105 insertions(+), 73 deletions(-)
+ create mode 100644 aiohttp/_cookie_security.py
+ create mode 100644 tests/test_cookie_limits.py
+
+diff --git a/aiohttp/_cookie_security.py b/aiohttp/_cookie_security.py
+new file mode 100644
+index 0000000..e6a54cd
+--- /dev/null
++++ b/aiohttp/_cookie_security.py
+@@ -0,0 +1,180 @@
++"""Bounded parsing of untrusted Set-Cookie response headers."""
++
++import re
++from http.cookies import CookieError, Morsel, SimpleCookie
++from typing import Iterable, List, Optional, Tuple
++
++from .log import internal_logger
++
++
++_MAX_COOKIES_PER_RESPONSE = 50
++_MAX_COOKIE_PAIR_LENGTH = 4096
++_MAX_COOKIE_ATTRIBUTE_VALUE_LENGTH = 1024
++_MAX_COOKIE_ATTRIBUTES = 32
++
++_COOKIE_NAME_RE = re.compile(r"^[!#$%&'()*+\-./0-9:<=>?@A-Z\[\]^_`a-z{|}~]+$")
++_COOKIE_FORBIDDEN_CTL_RE = re.compile(r"[\x00-\x08\x0a-\x1f\x7f]")
++_COOKIE_CTL_RE = re.compile(r"[\x00-\x1f\x7f]")
++_COOKIE_BOOL_ATTRS = frozenset(("secure", "httponly", "partitioned"))
++_UNQUOTE_SUB = re.compile(r"\\(?:([0-3][0-7][0-7])|(.))").sub
++_ATTRIBUTE_START_RE = re.compile(r"[^;\s]", re.ASCII)
++_COOKIE_PATTERN = re.compile(
++    r"""
++    \s*
++    (?P<key>[\w\d!#%&'~_`><@,:/\$\*\+\-\.\^\|\)\(\?\}\{\[\]]+)
++    (?:
++        \s*=\s*
++        (?P<val>
++            "(?:[^\\"]|\\.)*"
++            |"[^";]*
++            |(?:\w{3,6}day|\w{3}),\s[\w\d\s-]{9,11}\s[\d:]{8}\s(?:GMT|[+-]\d{4})
++            |\w{3}\s+\w{3}\s+[\s\d]\d\s+\d{2}:\d{2}:\d{2}\s+\d{4}
++            |[\w\d!#%&'~_`><@,:/\$\*\+\-\.\^\|\)\(\?\}\{\=\[\]]*
++        )
++    )?
++    \s*(?:\s+|;|$)
++    """,
++    re.VERBOSE | re.ASCII,
++)
++
++
++def _encoded_length(value: str) -> Optional[int]:
++    """Return the UTF-8 byte length, rejecting unencodable text."""
++    try:
++        return len(value.encode("utf-8"))
++    except UnicodeEncodeError:
++        return None
++
++
++def _unquote(value: str) -> str:
++    if len(value) < 2 or value[0] != '"' or value[-1] != '"':
++        return value
++
++    def replace(match: re.Match[str]) -> str:
++        return chr(int(match[1], 8)) if match[1] else match[2]
++
++    return _UNQUOTE_SUB(replace, value[1:-1])
++
++
++def preserve_morsel_with_coded_value(
++    cookie: Morsel[str], coded_value: Optional[str] = None
++) -> Morsel[str]:
++    """Copy a cookie without mistaking its name for a Morsel attribute."""
++    encoded = cookie.coded_value if coded_value is None else coded_value
++    text = f"{cookie.key}={cookie.value}{encoded}"
++    if (
++        not _COOKIE_NAME_RE.fullmatch(cookie.key)
++        or _COOKIE_CTL_RE.search(text)
++        or _encoded_length(text) is None
++    ):
++        raise CookieError("Illegal cookie name or value")
++    copied: Morsel[str] = Morsel()
++    copied.__setstate__(  # type: ignore[attr-defined]
++        {"key": cookie.key, "value": cookie.value, "coded_value": encoded}
++    )
++    return copied
++
++
++def _next_segment(header: str, start: int) -> Tuple[str, int]:
++    """Preserve quoted semicolons only when the first value has closed quotes."""
++    first_semicolon = header.find(";", start)
++    if first_semicolon == -1:
++        return header[start:], len(header)
++    if '"' in header[start:first_semicolon]:
++        match = _COOKIE_PATTERN.match(header, start)
++        if match is not None:
++            value = match.group("val")
++            if (
++                value
++                and value.startswith('"')
++                and value.endswith('"')
++                and ";" in value
++            ):
++                tail = header[match.end("val") :].lstrip(" \t")
++                if not tail or tail.startswith(";"):
++                    next_semicolon = header.find(";", match.end("val"))
++                    if next_semicolon == -1:
++                        return header[start:], len(header)
++                    return header[start:next_semicolon], next_semicolon + 1
++    return header[start:first_semicolon], first_semicolon + 1
++
++
++def _apply_cookie_attributes(morsel: Morsel[str], attributes: str) -> None:
++    """Parse recognized attributes, including whitespace-separated ones."""
++    index = 0
++    for _ in range(_MAX_COOKIE_ATTRIBUTES):
++        if index >= len(attributes):
++            break
++        match = _COOKIE_PATTERN.match(attributes, index)
++        if match is None:
++            next_index = attributes.find(";", index) + 1
++            if not next_index:
++                break
++            start = _ATTRIBUTE_START_RE.search(attributes, next_index)
++            if start is None:
++                break
++            index = start.start()
++            continue
++        index = match.end()
++        attr_name = match.group("key").lower()
++        if attr_name not in morsel._reserved:  # type: ignore[attr-defined]
++            continue
++        if attr_name in _COOKIE_BOOL_ATTRS:
++            dict.__setitem__(morsel, attr_name, True)
++            continue
++        attr_value = match.group("val") or ""
++        length = _encoded_length(attr_value)
++        if length is None or length > _MAX_COOKIE_ATTRIBUTE_VALUE_LENGTH:
++            continue
++        value = _unquote(attr_value)
++        if _COOKIE_CTL_RE.search(value) is None:
++            dict.__setitem__(morsel, attr_name, value)
++
++
++def parse_set_cookie_fields(headers: Iterable[str]) -> List[Tuple[str, Morsel[str]]]:
++    """Parse bounded fields while retaining repeated cookie names."""
++    parsed: List[Tuple[str, Morsel[str]]] = []
++    accepted = 0
++    for header in headers:
++        if accepted >= _MAX_COOKIES_PER_RESPONSE:
++            break
++        if not header or _COOKIE_FORBIDDEN_CTL_RE.search(header):
++            continue
++
++        pair, next_index = _next_segment(header, 0)
++        name, sep, coded_value = pair.partition("=")
++        name = name.strip(" \t")
++        coded_value = coded_value.strip(" \t")
++        if not sep or not _COOKIE_NAME_RE.fullmatch(name) or "\t" in coded_value:
++            continue
++        pair_length = _encoded_length(name + coded_value)
++        if pair_length is None or pair_length > _MAX_COOKIE_PAIR_LENGTH:
++            continue
++        value = _unquote(coded_value)
++        if _COOKIE_CTL_RE.search(value):
++            continue
++
++        morsel: Morsel[str] = Morsel()
++        try:
++            morsel.__setstate__(  # type: ignore[attr-defined]
++                {"key": name, "value": value, "coded_value": coded_value}
++            )
++        except CookieError:
++            continue
++
++        _apply_cookie_attributes(morsel, header[next_index:])
++
++        parsed.append((name, morsel))
++        accepted += 1
++
++    if accepted >= _MAX_COOKIES_PER_RESPONSE:
++        internal_logger.debug("Stopped Set-Cookie parsing at %d fields", accepted)
++    return parsed
++
++
++def parse_set_cookie_headers(headers: Iterable[str]) -> SimpleCookie:
++    """Expose bounded response cookies through the legacy mapping API."""
++    cookies = SimpleCookie()
++    for name, morsel in parse_set_cookie_fields(headers):
++        dict.__setitem__(cookies, name, morsel)
++    return cookies
+diff --git a/aiohttp/client.py b/aiohttp/client.py
+index 103858a..2343e89 100644
+--- a/aiohttp/client.py
++++ b/aiohttp/client.py
+@@ -72,7 +72,7 @@ from .connector import (
+     TCPConnector as TCPConnector,
+     UnixConnector as UnixConnector,
+ )
+-from .cookiejar import CookieJar
++from .cookiejar import CookieJar, DummyCookieJar, _UnlimitedCookieJar
+ from .helpers import (
+     _SENTINEL,
+     DEBUG,
+@@ -540,11 +540,20 @@ class ClientSession:
+                     all_cookies = self._cookie_jar.filter_cookies(url)
+ 
+                     if cookies is not None:
+-                        tmp_cookie_jar = CookieJar(
+-                            treat_as_secure_origin=frozenset(
+-                                self._cookie_jar.treat_as_secure_origin
+-                            ),
+-                        )
++                        if isinstance(self._cookie_jar, CookieJar):
++                            tmp_cookie_jar = _UnlimitedCookieJar(
++                                unsafe=self._cookie_jar._unsafe,
++                                quote_cookie=self._cookie_jar._quote_cookie,
++                                treat_as_secure_origin=(
++                                    self._cookie_jar.treat_as_secure_origin
++                                ),
++                            )
++                        else:
++                            tmp_cookie_jar = _UnlimitedCookieJar(
++                                treat_as_secure_origin=(
++                                    self._cookie_jar.treat_as_secure_origin
++                                ),
++                            )
+                         tmp_cookie_jar.update_cookies(cookies)
+                         req_cookies = tmp_cookie_jar.filter_cookies(url)
+                         if req_cookies:
+@@ -631,7 +640,12 @@ class ClientSession:
+                             raise
+                         raise ClientOSError(*exc.args) from exc
+ 
+-                    self._cookie_jar.update_cookies(resp.cookies, resp.url)
++                    if isinstance(self._cookie_jar, CookieJar):
++                        self._cookie_jar.update_cookies_from_headers(
++                            resp.headers.getall(hdrs.SET_COOKIE, ()), resp.url
++                        )
++                    elif not isinstance(self._cookie_jar, DummyCookieJar):
++                        self._cookie_jar.update_cookies(resp.cookies, resp.url)
+ 
+                     # redirects
+                     if resp.status in (301, 302, 303, 307, 308) and allow_redirects:
+diff --git a/aiohttp/client_reqrep.py b/aiohttp/client_reqrep.py
+index 9abfc79..4f7aea9 100644
+--- a/aiohttp/client_reqrep.py
++++ b/aiohttp/client_reqrep.py
+@@ -8,7 +8,7 @@ import sys
+ import traceback
+ import warnings
+ from hashlib import md5, sha1, sha256
+-from http.cookies import CookieError, Morsel, SimpleCookie
++from http.cookies import Morsel, SimpleCookie
+ from types import MappingProxyType, TracebackType
+ from typing import (
+     TYPE_CHECKING,
+@@ -30,6 +30,10 @@ from multidict import CIMultiDict, CIMultiDictProxy, MultiDict, MultiDictProxy
+ from yarl import URL
+ 
+ from . import hdrs, helpers, http, multipart, payload
++from ._cookie_security import (
++    parse_set_cookie_headers,
++    preserve_morsel_with_coded_value,
++)
+ from .abc import AbstractStreamWriter
+ from .client_exceptions import (
+     ClientConnectionError,
+@@ -60,7 +64,6 @@ from .http import (
+     HttpVersion11,
+     StreamWriter,
+ )
+-from .log import client_logger
+ from .streams import StreamReader
+ from .typedefs import (
+     DEFAULT_JSON_DECODER,
+@@ -478,9 +481,7 @@ class ClientRequest:
+         for name, value in iter_cookies:
+             if isinstance(value, Morsel):
+                 # Preserve coded_value
+-                mrsl_val = value.get(value.key, Morsel())
+-                mrsl_val.set(value.key, value.value, value.coded_value)
+-                c[name] = mrsl_val
++                c[name] = preserve_morsel_with_coded_value(value)
+             else:
+                 c[name] = value  # type: ignore[assignment]
+ 
+@@ -802,7 +803,7 @@ class ClientResponse(HeadersMixin):
+         assert isinstance(url, URL)
+ 
+         self.method = method
+-        self.cookies = SimpleCookie()
++        self._cookies: Optional[SimpleCookie] = SimpleCookie()
+ 
+         self._real_url = url
+         self._url = url.with_fragment(None)
+@@ -867,6 +868,18 @@ class ClientResponse(HeadersMixin):
+     def headers(self) -> "CIMultiDictProxy[str]":
+         return self._headers
+ 
++    @property
++    def cookies(self) -> SimpleCookie:
++        if self._cookies is None:
++            self._cookies = parse_set_cookie_headers(
++                self._headers.getall(hdrs.SET_COOKIE, ())
++            )
++        return self._cookies
++
++    @cookies.setter
++    def cookies(self, cookies: SimpleCookie) -> None:
++        self._cookies = cookies
++
+     @reify
+     def raw_headers(self) -> RawHeaders:
+         return self._raw_headers
+@@ -1007,12 +1020,9 @@ class ClientResponse(HeadersMixin):
+         # payload
+         self.content = payload
+ 
+-        # cookies
+-        for hdr in self.headers.getall(hdrs.SET_COOKIE, ()):
+-            try:
+-                self.cookies.load(hdr)
+-            except CookieError as exc:
+-                client_logger.warning("Can not load response cookies: %s", exc)
++        # Parse Set-Cookie only when response.cookies is accessed. A dummy jar
++        # never needs to parse headers while following redirects.
++        self._cookies = None
+         return self
+ 
+     def _response_eof(self) -> None:
+diff --git a/aiohttp/cookiejar.py b/aiohttp/cookiejar.py
+index 60131c9..f2a7ef1 100644
+--- a/aiohttp/cookiejar.py
++++ b/aiohttp/cookiejar.py
+@@ -3,6 +3,7 @@ import calendar
+ import contextlib
+ import datetime
+ import json
++import math
+ import os  # noqa
+ import pathlib
+ import pickle
+@@ -21,11 +22,15 @@ from typing import (  # noqa
+     Set,
+     Tuple,
+     Union,
+-    cast,
+ )
+ 
+ from yarl import URL
+ 
++from ._cookie_security import (
++    _COOKIE_NAME_RE,
++    parse_set_cookie_fields,
++    preserve_morsel_with_coded_value,
++)
+ from .abc import AbstractCookieJar, ClearCookiePredicate
+ from .helpers import is_ip_address
+ from .typedefs import LooseCookies, PathLike, StrOrURL
+@@ -38,6 +43,16 @@ CookieItem = Union[str, "Morsel[str]"]
+ # Not persisted; the absolute deadline is saved instead.
+ _RELATIVE_EXPIRY_ATTRS = frozenset(("max-age", "expires"))
+ 
++# RFC 6265 permits fixed bounds on cookie storage and request headers.
++_MAX_COOKIES_PER_DOMAIN = 180
++_COOKIE_QUOTA_PER_DOMAIN = 150
++_MAX_COOKIES_TOTAL = 3300
++_COOKIE_QUOTA_TOTAL = 3000
++_MAX_COOKIES_PER_REQUEST = 150
++_MAX_COOKIE_HEADER_LENGTH = 8190
++_COOKIE_CTL_RE = re.compile(r"[\x00-\x1f\x7f]")
++_SIMPLE_COOKIE = SimpleCookie()
++
+ 
+ class _RestrictedCookieUnpickler(pickle.Unpickler):
+     """A restricted unpickler that only allows cookie-related types.
+@@ -77,6 +92,8 @@ class _RestrictedCookieUnpickler(pickle.Unpickler):
+ class CookieJar(AbstractCookieJar):
+     """Implements cookie storage adhering to RFC 6265."""
+ 
++    _limits_enabled = True
++
+     DATE_TOKENS_RE = re.compile(
+         r"[\x09\x20-\x2F\x3B-\x40\x5B-\x60\x7B-\x7E]*"
+         r"(?P<token>[\x00-\x08\x0A-\x1F\d:a-zA-Z\x7F-\xFF]+)"
+@@ -144,6 +161,10 @@ class CookieJar(AbstractCookieJar):
+             )
+         self._next_expiration: float = ceil(time.time())
+         self._expirations: Dict[Tuple[str, str, str], float] = {}
++        self._domain_counts: Dict[str, int] = {}
++        self._cookie_count = 0
++        self._access_generations: Dict[Tuple[str, str, str], int] = {}
++        self._next_access_generation = 0
+ 
+     @property
+     def treat_as_secure_origin(self) -> frozenset[URL]:
+@@ -180,7 +201,12 @@ class CookieJar(AbstractCookieJar):
+                 if (exp := self._expirations.get((domain, path, name))) is not None:
+                     morsel_data["expires_timestamp"] = exp
+                 data[key][name] = morsel_data
+-        with file_path.open(mode="w", encoding="utf-8") as f:
++        with open(
++            file_path,
++            mode="w",
++            encoding="utf-8",
++            opener=lambda path, flags: os.open(path, flags, 0o600),
++        ) as f:
+             json.dump(data, f, indent=2)
+ 
+     def load(self, file_path: PathLike) -> None:
+@@ -191,30 +217,68 @@ class CookieJar(AbstractCookieJar):
+         compatibility with existing cookie files.
+ 
+         Replaces the current jar contents; loaded cookies pass through the
+-        same acceptance rules as :meth:`update_cookies`.
++        same acceptance rules as :meth:`update_cookies`. A malformed file
++        raises and leaves the jar unchanged.
+ 
+         :param file_path: Path to file from where cookies will be
+             imported, :class:`str` or :class:`pathlib.Path` instance.
+         """
+         file_path = pathlib.Path(file_path)
+-        # Try JSON format first
++        # Only a file that is not JSON can be a legacy pickle.
+         try:
+             with file_path.open(mode="r", encoding="utf-8") as f:
+                 data = json.load(f)
+-            self._load_json_data(data)
+         except (json.JSONDecodeError, UnicodeDecodeError, ValueError):
+-            # Fall back to legacy pickle format with restricted unpickler
+-            with file_path.open(mode="rb") as f:
+-                self._cookies = _RestrictedCookieUnpickler(f).load()
++            pass
++        else:
++            self._load_json_data(data)
++            return
++        with file_path.open(mode="rb") as f:
++            saved_cookies = _RestrictedCookieUnpickler(f).load()
++        loaded = self._new_loading_jar()
++        for (domain, path), cookies in saved_cookies.items():
++            response_url = (
++                URL.build(scheme="https", host=domain, path=path)
++                if domain
++                else URL()
++            )
++            loaded.update_cookies(cookies, response_url)
++        self._replace_contents(loaded)
++
++    def _new_loading_jar(self) -> "CookieJar":
++        return CookieJar(
++            unsafe=self._unsafe,
++            quote_cookie=self._quote_cookie,
++            treat_as_secure_origin=self._treat_as_secure_origin,
++            loop=self._loop,
++        )
++
++    def _replace_contents(self, loaded: "CookieJar") -> None:
++        cookies = self._cookies
++        cookies.clear()
++        cookies.update(loaded._cookies)
++        self.__dict__.update(loaded.__dict__)
++        self._cookies = cookies
+ 
+     def _load_json_data(
+         self, data: dict[str, dict[str, dict[str, str | bool | float]]]
+     ) -> None:
+-        """Replace contents, routing cookies through update_cookies()."""
+-        self.clear()
++        """Replace contents after every saved cookie is validated."""
++        loaded = self._new_loading_jar()
+         for compound_key, cookie_data in data.items():
+             domain, path = compound_key.split("|", 1)
+             for name, morsel_data in cookie_data.items():
++                expiration: Optional[float] = None
++                if (raw_expiration := morsel_data.get("expires_timestamp")) is not None:
++                    try:
++                        expiration = float(raw_expiration)
++                        if not math.isfinite(expiration):
++                            raise ValueError(expiration)
++                    except (OverflowError, TypeError, ValueError) as exc:
++                        raise ValueError(
++                            f"Cookie {name!r} in {compound_key!r}: "
++                            "expiration timestamp must be a finite number"
++                        ) from exc
+                 morsel: Morsel[str] = Morsel()
+                 # Use __setstate__ to bypass validation, same pattern
+                 # used in _build_morsel and _cookie_helpers.
+@@ -239,11 +303,12 @@ class CookieJar(AbstractCookieJar):
+                 response_url = (
+                     URL.build(scheme="https", host=domain) if domain else URL()
+                 )
+-                self.update_cookies({name: morsel}, response_url)
+-                # Restore the absolute deadline; update_cookies() schedules none.
+-                if (exp := morsel_data.get("expires_timestamp")) is not None:
+-                    self._expire_cookie(float(exp), domain, path, name)
+-        self._do_expiration()
++                loaded.update_cookies(
++                    {name: morsel},
++                    response_url,
++                    _absolute_expiration=expiration,
++                )
++        self._replace_contents(loaded)
+ 
+     def clear(self, predicate: Optional[ClearCookiePredicate] = None) -> None:
+         if predicate is None:
+@@ -251,6 +316,9 @@ class CookieJar(AbstractCookieJar):
+             self._cookies.clear()
+             self._host_only_cookies.clear()
+             self._expirations.clear()
++            self._domain_counts.clear()
++            self._cookie_count = 0
++            self._access_generations.clear()
+             return
+ 
+         to_del = []
+@@ -264,11 +332,7 @@ class CookieJar(AbstractCookieJar):
+                     to_del.append(key)
+ 
+         for domain, path, name in to_del:
+-            self._host_only_cookies.discard((domain, path, name))
+-            key = (domain, path, name)
+-            if key in self._expirations:
+-                del self._expirations[(domain, path, name)]
+-            self._cookies[(domain, path)].pop(name, None)
++            self._delete_cookie(domain, path, name)
+ 
+         self._next_expiration = (
+             min(*self._expirations.values(), self.SUB_MAX_TIME) + 1
+@@ -285,7 +349,81 @@ class CookieJar(AbstractCookieJar):
+             yield from val.values()
+ 
+     def __len__(self) -> int:
+-        return sum(1 for i in self)
++        self._do_expiration()
++        return self._cookie_count
++
++    def _delete_cookie(self, domain: str, path: str, name: str) -> None:
++        key = (domain, path)
++        bucket = self._cookies.get(key)
++        if bucket is not None and bucket.pop(name, None) is not None:
++            self._cookie_count -= 1
++            domain_count = self._domain_counts[domain] - 1
++            if domain_count:
++                self._domain_counts[domain] = domain_count
++            else:
++                del self._domain_counts[domain]
++            if not bucket:
++                del self._cookies[key]
++        self._host_only_cookies.discard((domain, path, name))
++        self._expirations.pop((domain, path, name), None)
++        self._access_generations.pop((domain, path, name), None)
++
++    def _evict_for_new_cookie(self, domain: str, secure: bool) -> bool:
++        """Make room at the same thresholds as upstream's bounded jar."""
++        self._do_expiration()
++        if self._domain_counts.get(domain, 0) >= _MAX_COOKIES_PER_DOMAIN:
++            candidates = []
++            for (stored_domain, path), bucket in self._cookies.items():
++                if stored_domain == domain:
++                    for name, cookie in bucket.items():
++                        key = (domain, path, name)
++                        candidates.append(
++                            (bool(cookie["secure"]), self._access_generations[key], key)
++                        )
++            excess = self._domain_counts[domain] - _COOKIE_QUOTA_PER_DOMAIN + 1
++            non_secure_candidates = [item for item in candidates if not item[0]]
++            if non_secure_candidates:
++                candidates = non_secure_candidates
++            elif not secure:
++                return False
++            candidates.sort()
++            for _, _, key in candidates[:excess]:
++                self._delete_cookie(*key)
++        if self._cookie_count >= _MAX_COOKIES_TOTAL:
++            excess = self._cookie_count - _COOKIE_QUOTA_TOTAL
++            for key in sorted(
++                self._access_generations,
++                key=self._access_generations.__getitem__,
++            )[:excess]:
++                self._delete_cookie(*key)
++        return True
++
++    @staticmethod
++    def _can_send(cookie: Morsel[str]) -> bool:
++        # LooseCookies may contain an unset Morsel, whose fields are None.
++        if (
++            not isinstance(cookie.key, str)
++            or not isinstance(cookie.value, str)
++            or not isinstance(cookie.coded_value, str)
++            or not _COOKIE_NAME_RE.fullmatch(cookie.key)
++        ):
++            return False
++        text = f"{cookie.key}={cookie.value}{cookie.coded_value}"
++        try:
++            text.encode("utf-8")
++        except UnicodeEncodeError:
++            return False
++        return _COOKIE_CTL_RE.search(text) is None
++
++    def _build_morsel(self, cookie: Morsel[str]) -> Morsel[str]:
++        """Quote an unquoted value before adding it to a Cookie header."""
++        if self._quote_cookie and cookie.coded_value and cookie.coded_value[0] == '"':
++            return preserve_morsel_with_coded_value(cookie)
++        if self._quote_cookie:
++            coded_value = _SIMPLE_COOKIE.value_encode(cookie.value)[1]
++        else:
++            coded_value = cookie.value
++        return preserve_morsel_with_coded_value(cookie, coded_value)
+ 
+     def _do_expiration(self) -> None:
+         self.clear(lambda x: False)
+@@ -294,7 +432,13 @@ class CookieJar(AbstractCookieJar):
+         self._next_expiration = min(self._next_expiration, when)
+         self._expirations[(domain, path, name)] = when
+ 
+-    def update_cookies(self, cookies: LooseCookies, response_url: URL = URL()) -> None:
++    def update_cookies(
++        self,
++        cookies: LooseCookies,
++        response_url: URL = URL(),
++        *,
++        _absolute_expiration: Optional[float] = None,
++    ) -> None:
+         """Update cookies."""
+         hostname = response_url.raw_host
+ 
+@@ -310,6 +454,10 @@ class CookieJar(AbstractCookieJar):
+                 tmp = SimpleCookie()
+                 tmp[name] = cookie  # type: ignore[assignment]
+                 cookie = tmp[name]
++            else:
++                # Morsel.key is the serialized cookie name. Use the same name
++                # for storage, host-only scope, and eviction bookkeeping.
++                name = cookie.key
+ 
+             domain = cookie["domain"]
+ 
+@@ -327,6 +475,9 @@ class CookieJar(AbstractCookieJar):
+                 # Setting cookies for different domains is not allowed
+                 continue
+ 
++            if self._limits_enabled and not self._can_send(cookie):
++                continue
++
+             path = cookie["path"]
+             if not path or not path.startswith("/"):
+                 # Set the cookie's path to the response path
+@@ -338,28 +489,24 @@ class CookieJar(AbstractCookieJar):
+                     path = "/" + path[1 : path.rfind("/")]
+                 cookie["path"] = path
+ 
+-            if not domain and hostname is not None:
+-                self._host_only_cookies.add((hostname, path, name))
++            host_only = not domain and hostname is not None
++            if host_only:
+                 domain = cookie["domain"] = hostname
+-            else:
+-                # A cookie with an explicit Domain attribute replaces any
+-                # host-only cookie with the same (domain, path, name) identity.
+-                self._host_only_cookies.discard((domain, path, name))
+ 
++            deadline = None
+             max_age = cookie["max-age"]
+             if max_age:
+                 try:
+                     delta_seconds = int(max_age)
+                     # https://datatracker.ietf.org/doc/html/rfc6265#section-5.2.2
+                     if delta_seconds <= 0:
+-                        max_age_expiration = 0.0
++                        deadline = 0.0
+                     else:
+                         # Cap first to protect against OverflowError on next line.
+                         delta_seconds = min(delta_seconds, self.MAX_TIME)
+-                        max_age_expiration = min(
++                        deadline = min(
+                             time.time() + delta_seconds, self.MAX_TIME
+                         )
+-                    self._expire_cookie(max_age_expiration, domain, path, name)
+                 except ValueError:
+                     cookie["max-age"] = ""
+ 
+@@ -368,14 +515,56 @@ class CookieJar(AbstractCookieJar):
+                 if expires:
+                     expire_time = self._parse_date(expires)
+                     if expire_time:
+-                        self._expire_cookie(expire_time, domain, path, name)
++                        deadline = expire_time
+                     else:
+                         cookie["expires"] = ""
+ 
++            if _absolute_expiration is not None:
++                deadline = _absolute_expiration
++            key = (domain, path, name)
++            stored = name in self._cookies.get((domain, path), ())
++            if deadline is not None and deadline <= time.time():
++                if stored:
++                    self._delete_cookie(*key)
++                continue
++            if (
++                not stored
++                and self._limits_enabled
++                and (
++                    self._domain_counts.get(domain, 0) >= _MAX_COOKIES_PER_DOMAIN
++                    or self._cookie_count >= _MAX_COOKIES_TOTAL
++                )
++                and not self._evict_for_new_cookie(domain, bool(cookie["secure"]))
++            ):
++                continue
++            if host_only:
++                self._host_only_cookies.add(key)
++            else:
++                # An explicit Domain attribute replaces a host-only cookie
++                # with the same (domain, path, name) identity.
++                self._host_only_cookies.discard(key)
++            if deadline is not None:
++                self._expire_cookie(deadline, domain, path, name)
++            else:
++                self._expirations.pop(key, None)
++            if not stored:
++                self._cookie_count += 1
++                self._domain_counts[domain] = self._domain_counts.get(domain, 0) + 1
+             self._cookies[(domain, path)][name] = cookie
++            if self._limits_enabled:
++                self._next_access_generation += 1
++                self._access_generations[key] = self._next_access_generation
+ 
+         self._do_expiration()
+ 
++    def update_cookies_from_headers(
++        self, headers: Iterable[str], response_url: URL
++    ) -> None:
++        """Store bounded response cookies, including distinct path variants."""
++        if not self._unsafe and is_ip_address(response_url.raw_host):
++            return
++        self.update_cookies(parse_set_cookie_fields(headers), response_url)
++
+     def filter_cookies(self, request_url: URL = URL()) -> "BaseCookie[str]":
+         """Returns this jar's cookies filtered by their attributes."""
+         filtered: Union[SimpleCookie, "BaseCookie[str]"] = (
+@@ -399,7 +588,12 @@ class CookieJar(AbstractCookieJar):
+             is_not_secure = request_origin not in self._treat_as_secure_origin
+ 
+         # Point 2: https://www.rfc-editor.org/rfc/rfc6265.html#section-5.4
+-        for cookie in sorted(self, key=lambda c: len(c["path"])):
++        selected: Dict[str, Tuple[Morsel[str], Tuple[str, str, str], int]] = {}
++        # Parent domains precede the request host; within each domain, less
++        # specific paths precede deeper paths. The last matching name wins.
++        for cookie in sorted(
++            self, key=lambda c: (len(c["domain"]), len(c["path"]))
++        ):
+             name = cookie.key
+             domain = cookie["domain"]
+ 
+@@ -407,7 +601,15 @@ class CookieJar(AbstractCookieJar):
+             if not domain:
+                 if is_not_secure and cookie["secure"]:
+                     continue
+-                filtered[name] = cookie.value
++                outgoing = self._build_morsel(cookie)
++                coded = outgoing.coded_value
++                pair_len = (
++                    len(f"{name}={coded}".encode("utf-8"))
++                    if self._limits_enabled
++                    else 0
++                )
++                selected.pop(name, None)
++                selected[name] = (outgoing, (domain, cookie["path"], name), pair_len)
+                 continue
+ 
+             if not self._unsafe and is_ip_address(hostname):
+@@ -425,11 +627,36 @@ class CookieJar(AbstractCookieJar):
+             if is_not_secure and cookie["secure"]:
+                 continue
+ 
+-            # It's critical we use the Morsel so the coded_value
+-            # (based on cookie version) is preserved
+-            mrsl_val = cast("Morsel[str]", cookie.get(cookie.key, Morsel()))
+-            mrsl_val.set(cookie.key, cookie.value, cookie.coded_value)
+-            filtered[name] = mrsl_val
++            # Measure the same encoded Morsel that will go into the header.
++            outgoing = self._build_morsel(cookie)
++            coded = outgoing.coded_value
++            pair_len = (
++                len(f"{name}={coded}".encode("utf-8"))
++                if self._limits_enabled
++                else 0
++            )
++            selected.pop(name, None)
++            selected[name] = (outgoing, (domain, cookie["path"], name), pair_len)
++
++        if self._limits_enabled:
++            admitted = []
++            header_len = len("Cookie: ") - 2
++            # Prefer cookies with the most specific matching paths.
++            for name, (cookie, key, pair_len) in reversed(selected.items()):
++                if len(admitted) >= _MAX_COOKIES_PER_REQUEST:
++                    break
++                if header_len + 2 + pair_len > _MAX_COOKIE_HEADER_LENGTH:
++                    continue
++                header_len += 2 + pair_len
++                admitted.append((name, cookie, key))
++            admitted.reverse()
++        else:
++            admitted = [(name, cookie, key) for name, (cookie, key, _) in selected.items()]
++        for name, cookie, key in admitted:
++            filtered[name] = cookie
++            if self._limits_enabled:
++                self._next_access_generation += 1
++                self._access_generations[key] = self._next_access_generation
+ 
+         return filtered
+ 
+@@ -533,6 +760,12 @@ class CookieJar(AbstractCookieJar):
+         return calendar.timegm((year, month, day, hour, minute, second, -1, -1, -1))
+ 
+ 
++class _UnlimitedCookieJar(CookieJar):
++    """Preserve explicitly supplied per-request cookies without jar limits."""
++
++    _limits_enabled = False
++
++
+ class DummyCookieJar(AbstractCookieJar):
+     """Implements a dummy cookie storage.
+ 
+diff --git a/tests/test_client_functional.py b/tests/test_client_functional.py
+index d321d82..1a76d9a 100644
+--- a/tests/test_client_functional.py
++++ b/tests/test_client_functional.py
+@@ -2285,6 +2285,7 @@ async def test_morsel_with_attributes(aiohttp_client) -> None:
+     async def handler(request):
+         assert request.cookies.keys() == {"test3"}
+         assert request.cookies["test3"] == "456"
++        assert request.headers["Cookie"] == "test3=456"
+         return web.Response()
+ 
+     c = http.cookies.Morsel()
+@@ -2372,13 +2373,14 @@ async def test_set_cookies(aiohttp_client) -> None:
+     app.router.add_get("/", handler)
+     client = await aiohttp_client(app)
+ 
+-    with mock.patch("aiohttp.client_reqrep.client_logger") as m_log:
+-        async with client.get("/") as resp:
+-            assert 200 == resp.status
+-            cookie_names = {c.key for c in client.session.cookie_jar}
+-        assert cookie_names == {"c1", "c2"}
+-
+-        m_log.warning.assert_called_with("Can not load response cookies: %s", mock.ANY)
++    async with client.get("/") as resp:
++        assert 200 == resp.status
++        cookie_names = {c.key for c in client.session.cookie_jar}
++    assert cookie_names == {
++        "c1",
++        "c2",
++        "ISAWPLB{A7F52349-3531-4DA9-8776-F74BC6F4F1BB}",
++    }
+ 
+ 
+ async def test_set_cookies_expired(aiohttp_client) -> None:
+@@ -2458,12 +2460,12 @@ async def test_connection_released_when_cookie_processing_fails(
+     aiohttp_client: AiohttpClient,
+ ) -> None:
+     class EvilJar(aiohttp.CookieJar):
+-        def update_cookies(
+-            self, cookies: Any, response_url: URL = URL()
++        def update_cookies_from_headers(
++            self, headers: Any, response_url: URL
+         ) -> None:
+-            if cookies:
++            if headers:
+                 raise RuntimeError("boom")
+-            super().update_cookies(cookies, response_url)
++            super().update_cookies_from_headers(headers, response_url)
+ 
+     hold = asyncio.Event()
+ 
+diff --git a/tests/test_cookie_limits.py b/tests/test_cookie_limits.py
+new file mode 100644
+index 0000000..c9771c3
+--- /dev/null
++++ b/tests/test_cookie_limits.py
+@@ -0,0 +1,581 @@
++"""Regression coverage for bounded client cookie handling."""
++
++import asyncio
++import json
++import os
++import pickle
++import stat
++import tempfile
++import unittest
++from http.cookies import Morsel, SimpleCookie
++from pathlib import Path
++from unittest.mock import patch
++
++import pytest
++from yarl import URL
++
++from aiohttp._cookie_security import parse_set_cookie_headers
++from aiohttp.client import ClientSession
++from aiohttp.cookiejar import CookieJar, DummyCookieJar, _UnlimitedCookieJar
++
++
++class TestResponseCookieLimits(unittest.TestCase):
++    def test_one_cookie_per_field_and_response_limit(self) -> None:
++        headers = [f"c{i}=v{i}; shadow=ignored" for i in range(51)]
++        parsed = parse_set_cookie_headers(headers)
++        self.assertEqual(len(parsed), 50)
++        self.assertNotIn("shadow", parsed)
++        self.assertNotIn("c50", parsed)
++
++    def test_pair_and_attribute_limits(self) -> None:
++        parsed = parse_set_cookie_headers(
++            [
++                "oversized=" + "x" * 4097,
++                "ok=value; Domain=" + "x" * 1025,
++                "good=value; Path=/normal",
++                "bad=\x00value",
++            ]
++        )
++        self.assertEqual(set(parsed), {"ok", "good"})
++        self.assertEqual(parsed["ok"]["domain"], "")
++        self.assertEqual(parsed["good"]["path"], "/normal")
++
++    def test_quoted_semicolon_does_not_create_second_cookie(self) -> None:
++        parsed = parse_set_cookie_headers(['sid="a;b"; Domain=example.com'])
++        self.assertEqual(set(parsed), {"sid"})
++        self.assertEqual(parsed["sid"].value, "a;b")
++
++    def test_unmatched_quote_does_not_hide_security_attributes(self) -> None:
++        parsed = parse_set_cookie_headers(['sid="abc; Secure; Path=/private'])
++        self.assertEqual(set(parsed), {"sid"})
++        self.assertTrue(parsed["sid"]["secure"])
++        self.assertEqual(parsed["sid"]["path"], "/private")
++
++    def test_quoted_value_with_trailing_text_ends_at_first_semicolon(self) -> None:
++        parsed = parse_set_cookie_headers(['sid="a;b" junk; Secure; Path=/private'])
++        self.assertEqual(set(parsed), {"sid"})
++        self.assertEqual(parsed["sid"].coded_value, '"a')
++        self.assertTrue(parsed["sid"]["secure"])
++        self.assertEqual(parsed["sid"]["path"], "/private")
++
++    def test_legacy_whitespace_separated_attributes(self) -> None:
++        parsed = parse_set_cookie_headers(
++            ["sid=value; HttpOnly; Path=/ Max-Age=1"]
++        )
++        self.assertEqual(parsed["sid"]["path"], "/")
++        self.assertEqual(parsed["sid"]["max-age"], "1")
++        parsed = parse_set_cookie_headers(
++            ["sid=value; Path=/private Secure; Unknown=x HttpOnly"]
++        )
++        self.assertEqual(parsed["sid"]["path"], "/private")
++        self.assertTrue(parsed["sid"]["secure"])
++        self.assertTrue(parsed["sid"]["httponly"])
++
++    def test_empty_delimiters_do_not_hide_security_attributes(self) -> None:
++        parsed = parse_set_cookie_headers(
++            ["sid=v;" + ";" * 32 + " Secure; HttpOnly; Path=/private"]
++        )
++        self.assertTrue(parsed["sid"]["secure"])
++        self.assertTrue(parsed["sid"]["httponly"])
++        self.assertEqual(parsed["sid"]["path"], "/private")
++
++
++@pytest.mark.filterwarnings(
++    "ignore:The object should be created within an async function:DeprecationWarning"
++)
++class TestJarCookieLimits(unittest.TestCase):
++    def setUp(self) -> None:
++        self.loop = asyncio.new_event_loop()
++        asyncio.set_event_loop(self.loop)
++
++    def tearDown(self) -> None:
++        asyncio.set_event_loop(None)
++        self.loop.close()
++
++    def test_per_domain_eviction_and_host_only_scope(self) -> None:
++        url = URL("https://example.com/")
++        jar = CookieJar()
++        jar.update_cookies({f"c{i}": "v" for i in range(181)}, url)
++        self.assertEqual(len(jar), 150)
++        self.assertNotIn("c0", jar.filter_cookies(url))
++        self.assertEqual(len(jar.filter_cookies(url)), 150)
++        self.assertFalse(jar.filter_cookies(URL("https://sub.example.com/")))
++
++    def test_total_eviction_across_domains(self) -> None:
++        cookies = []
++        for index in range(3301):
++            cookie = SimpleCookie("sid=v")["sid"]
++            cookie["domain"] = f"d{index}.example"
++            cookies.append(("sid", cookie))
++        jar = CookieJar()
++        jar.update_cookies(cookies)
++        self.assertEqual(len(jar), 3001)
++        self.assertFalse(jar.filter_cookies(URL("https://d0.example/")))
++        self.assertFalse(jar.filter_cookies(URL("https://d299.example/")))
++        self.assertIn("sid", jar.filter_cookies(URL("https://d300.example/")))
++        self.assertIn("sid", jar.filter_cookies(URL("https://d3300.example/")))
++
++    def test_request_count_and_byte_limits(self) -> None:
++        url = URL("https://example.com/")
++        jar = CookieJar()
++        jar.update_cookies({f"n{i}": "v" for i in range(150)}, url)
++        self.assertEqual(len(jar.filter_cookies(url)), 150)
++
++        jar.clear()
++        jar.update_cookies({f"n{i}": "v" * 100 for i in range(150)}, url)
++        filtered = jar.filter_cookies(url)
++        self.assertLess(len(filtered), 150)
++        header = filtered.output(header="", sep=";").strip()
++        self.assertLessEqual(len(("Cookie: " + header).encode("utf-8")), 8190)
++
++    def test_explicit_request_cookies_remain_unlimited(self) -> None:
++        jar = _UnlimitedCookieJar()
++        jar.update_cookies({f"c{i}": "v" for i in range(200)})
++        self.assertEqual(len(jar.filter_cookies()), 200)
++
++    def test_unset_morsel_is_rejected_without_raising(self) -> None:
++        jar = CookieJar()
++        empty = Morsel()
++        jar.update_cookies({"alias": empty}, URL("https://example.com/"))
++        self.assertEqual(len(jar), 0)
++        self.assertEqual(jar._host_only_cookies, set())
++        self.assertIsNone(empty.key)
++
++    def test_morsel_name_controls_scope_and_eviction_keys(self) -> None:
++        url = URL("https://example.com/")
++        jar = CookieJar()
++        first = SimpleCookie("real0=v")["real0"]
++        jar.update_cookies({"alias0": first}, url)
++        self.assertIn("real0", jar.filter_cookies(url))
++        self.assertNotIn("real0", jar.filter_cookies(URL("https://sub.example.com/")))
++        self.assertEqual(jar._host_only_cookies, {("example.com", "/", "real0")})
++
++        with (
++            patch("aiohttp.cookiejar._MAX_COOKIES_TOTAL", 2),
++            patch("aiohttp.cookiejar._COOKIE_QUOTA_TOTAL", 1),
++        ):
++            second = SimpleCookie("real1=v")["real1"]
++            jar.update_cookies({"alias1": second}, url)
++            jar.filter_cookies(url)
++            for index in range(3):
++                jar.update_cookies({f"plain{index}": "v"}, url)
++                self.assertLessEqual(len(jar), 2)
++                self.assertEqual(jar._cookie_count, len(jar))
++                self.assertEqual(
++                    len(jar._access_generations), len(jar)
++                )
++
++    def test_large_max_age_and_expired_cookie_do_not_evict(self) -> None:
++        url = URL("https://example.com/")
++        jar = CookieJar()
++        jar.update_cookies({f"c{i}": "v" for i in range(180)}, url)
++        huge_age = SimpleCookie("long=v")["long"]
++        huge_age["max-age"] = "9" * 1000
++        jar.update_cookies({"long": huge_age}, url)
++        self.assertEqual(len(jar), 150)
++
++        expired = SimpleCookie("expired=v")["expired"]
++        expired["max-age"] = "0"
++        jar.update_cookies({"expired": expired}, url)
++        self.assertEqual(len(jar), 150)
++
++    def test_secure_cookies_are_not_evicted_for_nonsecure_cookie(self) -> None:
++        url = URL("https://example.com/")
++        jar = CookieJar()
++        secure = SimpleCookie()
++        for index in range(180):
++            secure[f"s{index}"] = "v"
++            secure[f"s{index}"]["secure"] = True
++        jar.update_cookies(secure, url)
++        jar.update_cookies({"new": "v"}, url)
++        self.assertEqual(len(jar), 180)
++        self.assertNotIn("new", jar.filter_cookies(url))
++
++    def test_mixed_domain_evicts_regular_before_secure_cookies(self) -> None:
++        url = URL("https://example.com/")
++        secure_names = {f"s{index}" for index in range(179)}
++        for new_cookie_secure in (False, True):
++            with self.subTest(new_cookie_secure=new_cookie_secure):
++                jar = CookieJar()
++                secure = SimpleCookie()
++                for name in secure_names:
++                    secure[name] = "v"
++                    secure[name]["secure"] = True
++                jar.update_cookies(secure, url)
++                jar.update_cookies({"old_regular": "v"}, url)
++
++                incoming = SimpleCookie("new=v")
++                incoming["new"]["secure"] = new_cookie_secure
++                jar.update_cookies(incoming, url)
++
++                names = {cookie.key for cookie in jar}
++                self.assertEqual(len(jar), 180)
++                self.assertNotIn("old_regular", names)
++                self.assertIn("new", names)
++                self.assertTrue(secure_names <= names)
++
++    def test_host_only_scope_survives_path_specific_deletion(self) -> None:
++        issuer = URL("https://example.com/")
++        jar = CookieJar()
++        jar.update_cookies({"sid": "root"}, issuer)
++        deeper = SimpleCookie("sid=private; Path=/private")
++        jar.update_cookies(deeper, issuer)
++        jar.clear(lambda morsel: morsel["path"] == "/private")
++        self.assertIn("sid", jar.filter_cookies(issuer))
++        self.assertNotIn("sid", jar.filter_cookies(URL("https://sub.example.com/")))
++
++    def test_host_only_name_wins_over_parent_domain_cookie(self) -> None:
++        origin = URL("https://sub.example.com/private/item")
++        for parent_path in ("/", "/private"):
++            with self.subTest(parent_path=parent_path):
++                jar = CookieJar()
++                jar.update_cookies(SimpleCookie("sid=host; Path=/"), origin)
++                parent = SimpleCookie("sid=parent")
++                parent["sid"]["domain"] = "example.com"
++                parent["sid"]["path"] = parent_path
++                jar.update_cookies(parent, origin)
++                self.assertEqual(jar.filter_cookies(origin)["sid"].value, "host")
++
++    def test_shared_secure_cookie_is_not_sent_over_http(self) -> None:
++        secure = SimpleCookie("sid=secret")
++        secure["sid"]["secure"] = True
++        jar = CookieJar()
++        jar.update_cookies(secure)
++        self.assertNotIn("sid", jar.filter_cookies(URL("http://example.com/")))
++        self.assertIn("sid", jar.filter_cookies(URL("https://example.com/")))
++
++    def test_unquoted_coded_value_is_encoded_before_sending(self) -> None:
++        cookie = Morsel()
++        cookie.__setstate__(
++            {"key": "sid", "value": "a; evil=1", "coded_value": "a; evil=1"}
++        )
++        jar = CookieJar()
++        url = URL("https://example.com/")
++        jar.update_cookies({"sid": cookie}, url)
++        outgoing = jar.filter_cookies(url)["sid"]
++        self.assertTrue(outgoing.coded_value.startswith('"'))
++        self.assertNotEqual(outgoing.coded_value, cookie.coded_value)
++        self.assertNotIn("sid=a; evil=1", outgoing.OutputString())
++
++    def test_pickle_load_applies_limits(self) -> None:
++        import tempfile
++        from pathlib import Path
++
++        jar = CookieJar()
++        jar.update_cookies({f"c{i}": "v" for i in range(200)}, URL("https://example.com/"))
++        # Simulate a legacy file that bypasses current in-memory limits.
++        saved = jar._cookies.copy()
++        bucket = saved[("example.com", "/")].copy()
++        for index in range(200, 350):
++            bucket[f"c{index}"] = "v"
++        saved[("example.com", "/")] = bucket
++        with tempfile.TemporaryDirectory() as directory:
++            file_path = Path(directory) / "cookies.pickle"
++            file_path.write_bytes(pickle.dumps(saved))
++            loaded = CookieJar()
++            loaded.load(file_path)
++            self.assertLessEqual(len(loaded), 180)
++
++    def test_json_load_rejection_does_not_leave_expiry_metadata(self) -> None:
++        records = {}
++        for index in range(180):
++            name = f"secure{index}"
++            records[name] = {
++                "key": name,
++                "value": "v",
++                "coded_value": "v",
++                "secure": True,
++                "expires_timestamp": 4102444800.0,
++            }
++        for index in range(100):
++            name = f"plain{index}"
++            records[name] = {
++                "key": name,
++                "value": "v",
++                "coded_value": "v",
++                "expires_timestamp": 4102444800.0,
++            }
++        with tempfile.TemporaryDirectory() as directory:
++            file_path = Path(directory) / "cookies.json"
++            file_path.write_text(json.dumps({"example.com|/": records}))
++            jar = CookieJar()
++            jar.load(file_path)
++            self.assertEqual(len(jar), 180)
++            self.assertEqual(len(jar._expirations), 180)
++            self.assertEqual(set(jar._expirations), {
++                ("example.com", "/", name) for name in list(records)[:180]
++            })
++
++    def test_expired_json_cookie_does_not_evict_valid_cookies(self) -> None:
++        records = {
++            f"valid{index}": {
++                "key": f"valid{index}",
++                "value": "v",
++                "coded_value": "v",
++                "expires_timestamp": 4102444800.0,
++            }
++            for index in range(180)
++        }
++        records["expired"] = {
++            "key": "expired",
++            "value": "v",
++            "coded_value": "v",
++            "expires_timestamp": 0,
++        }
++        with tempfile.TemporaryDirectory() as directory:
++            file_path = Path(directory) / "cookies.json"
++            file_path.write_text(json.dumps({"example.com|/": records}))
++            jar = CookieJar()
++            jar.load(file_path)
++            self.assertEqual(len(jar), 180)
++            self.assertEqual(len(jar._expirations), 180)
++            self.assertNotIn("expired", jar._cookies[("example.com", "/")])
++            self.assertIn("valid0", jar._cookies[("example.com", "/")])
++
++    def test_invalid_json_expiration_preserves_existing_jar(self) -> None:
++        for invalid in (float("nan"), float("inf"), float("-inf"), "bad", 10**1000):
++            with self.subTest(invalid=invalid):
++                jar = CookieJar()
++                url = URL("https://example.com/")
++                jar.update_cookies({"existing": "v"}, url)
++                record = {
++                    "key": "invalid",
++                    "value": "v",
++                    "coded_value": "v",
++                    "expires_timestamp": invalid,
++                }
++                with tempfile.TemporaryDirectory() as directory:
++                    file_path = Path(directory) / "cookies.json"
++                    file_path.write_text(
++                        json.dumps({"example.com|/": {"invalid": record}})
++                    )
++                    with self.assertRaisesRegex(
++                        ValueError, "expiration timestamp must be a finite number"
++                    ):
++                        jar.load(file_path)
++                self.assertEqual(len(jar), 1)
++                self.assertIn("existing", jar.filter_cookies(url))
++
++    @unittest.skipUnless(os.name == "posix", "POSIX permission bits are required")
++    def test_saved_cookie_file_is_private(self) -> None:
++        with tempfile.TemporaryDirectory() as directory:
++            file_path = Path(directory) / "cookies.json"
++            jar = CookieJar()
++            jar.update_cookies({"sid": "secret"}, URL("https://example.com/"))
++            jar.save(file_path)
++            self.assertEqual(stat.S_IMODE(file_path.stat().st_mode), 0o600)
++            file_path.chmod(0o644)
++            jar.save(file_path)
++            self.assertEqual(stat.S_IMODE(file_path.stat().st_mode), 0o644)
++
++
++class TestClientCookieLimits(unittest.IsolatedAsyncioTestCase):
++    async def test_explicit_cookies_inherit_secure_origin_and_quote_mode(self) -> None:
++        requests = []
++
++        async def handle(reader: asyncio.StreamReader, writer: asyncio.StreamWriter) -> None:
++            requests.append(await reader.readuntil(b"\r\n\r\n"))
++            writer.write(
++                b"HTTP/1.1 200 OK\r\nContent-Length: 0\r\n"
++                b"Connection: close\r\n\r\n"
++            )
++            await writer.drain()
++            writer.close()
++
++        server = await asyncio.start_server(handle, "127.0.0.1", 0)
++        try:
++            port = server.sockets[0].getsockname()[1]
++            url = f"http://127.0.0.1:{port}/"
++            secure = SimpleCookie("sid=secret")
++            secure["sid"]["domain"] = "127.0.0.1"
++            secure["sid"]["secure"] = True
++            trusted_jar = CookieJar(unsafe=True, treat_as_secure_origin=url)
++            async with ClientSession(cookie_jar=trusted_jar) as session:
++                async with session.get(url, cookies=secure) as response:
++                    self.assertEqual(response.status, 200)
++
++            unquoted = SimpleCookie()
++            unquoted["q"] = "with space"
++            async with ClientSession(
++                cookie_jar=CookieJar(unsafe=True, quote_cookie=False)
++            ) as session:
++                async with session.get(url, cookies=unquoted) as response:
++                    self.assertEqual(response.status, 200)
++            self.assertIn(b"sid=secret", requests[0])
++            self.assertIn(b"q=with space", requests[1])
++            self.assertNotIn(b'q="with space"', requests[1])
++        finally:
++            server.close()
++            await server.wait_closed()
++
++    async def test_explicit_ip_cookie_respects_session_unsafe(self) -> None:
++        requests = []
++
++        async def handle(reader: asyncio.StreamReader, writer: asyncio.StreamWriter) -> None:
++            requests.append(await reader.readuntil(b"\r\n\r\n"))
++            writer.write(
++                b"HTTP/1.1 200 OK\r\nContent-Length: 0\r\n"
++                b"Connection: close\r\n\r\n"
++            )
++            await writer.drain()
++            writer.close()
++
++        server = await asyncio.start_server(handle, "127.0.0.1", 0)
++        try:
++            port = server.sockets[0].getsockname()[1]
++            cookie = SimpleCookie("sid=explicit")
++            cookie["sid"]["domain"] = "127.0.0.1"
++            for unsafe in (True, False):
++                async with ClientSession(cookie_jar=CookieJar(unsafe=unsafe)) as session:
++                    async with session.get(
++                        f"http://127.0.0.1:{port}/", cookies=cookie
++                    ) as response:
++                        self.assertEqual(response.status, 200)
++            self.assertIn(b"sid=explicit", requests[0])
++            self.assertNotIn(b"sid=explicit", requests[1])
++        finally:
++            server.close()
++            await server.wait_closed()
++
++    async def test_unused_response_cookies_are_not_parsed(self) -> None:
++        async def handle(reader: asyncio.StreamReader, writer: asyncio.StreamWriter) -> None:
++            await reader.readuntil(b"\r\n\r\n")
++            writer.write(
++                b"HTTP/1.1 200 OK\r\nContent-Length: 0\r\n"
++                b"Connection: close\r\nSet-Cookie: sid=value\r\n\r\n"
++            )
++            await writer.drain()
++            writer.close()
++
++        server = await asyncio.start_server(handle, "127.0.0.1", 0)
++        try:
++            port = server.sockets[0].getsockname()[1]
++            with (
++                patch(
++                    "aiohttp.client_reqrep.parse_set_cookie_headers",
++                    side_effect=AssertionError("eager response parse"),
++                ),
++                patch(
++                    "aiohttp.cookiejar.parse_set_cookie_fields",
++                    side_effect=AssertionError("eager jar parse"),
++                ),
++            ):
++                for jar in (DummyCookieJar(), CookieJar()):
++                    async with ClientSession(cookie_jar=jar) as session:
++                        async with session.get(f"http://127.0.0.1:{port}/") as response:
++                            self.assertEqual(response.status, 200)
++                            self.assertIsNone(response._cookies)
++            self.assertEqual(response.cookies["sid"].value, "value")
++        finally:
++            server.close()
++            await server.wait_closed()
++
++    async def test_same_name_on_distinct_paths_is_retained(self) -> None:
++        async def handle(reader: asyncio.StreamReader, writer: asyncio.StreamWriter) -> None:
++            await reader.readuntil(b"\r\n\r\n")
++            writer.write(
++                b"HTTP/1.1 200 OK\r\nContent-Length: 0\r\n"
++                b"Connection: close\r\n"
++                b"Set-Cookie: sid=root; Path=/\r\n"
++                b"Set-Cookie: sid=private; Path=/private\r\n\r\n"
++            )
++            await writer.drain()
++            writer.close()
++
++        server = await asyncio.start_server(handle, "127.0.0.1", 0)
++        try:
++            port = server.sockets[0].getsockname()[1]
++            base = f"http://127.0.0.1:{port}"
++            jar = CookieJar(unsafe=True)
++            async with ClientSession(cookie_jar=jar) as session:
++                async with session.get(base + "/") as response:
++                    self.assertEqual(len(response.cookies), 1)
++            self.assertEqual(len(jar), 2)
++            self.assertEqual(jar.filter_cookies(URL(base + "/"))["sid"].value, "root")
++            self.assertEqual(
++                jar.filter_cookies(URL(base + "/private"))["sid"].value,
++                "private",
++            )
++        finally:
++            server.close()
++            await server.wait_closed()
++
++    async def test_reserved_and_extended_cookie_names_roundtrip(self) -> None:
++        requests = []
++
++        async def handle(reader: asyncio.StreamReader, writer: asyncio.StreamWriter) -> None:
++            requests.append(await reader.readuntil(b"\r\n\r\n"))
++            headers = (
++                b"Set-Cookie: path=one; Path=/\r\n"
++                b"Set-Cookie: secure=two\r\n"
++                b"Set-Cookie: ISAWPLB{A}=three\r\n"
++                if len(requests) == 1
++                else b""
++            )
++            writer.write(
++                b"HTTP/1.1 200 OK\r\nContent-Length: 0\r\nConnection: close\r\n"
++                + headers
++                + b"\r\n"
++            )
++            await writer.drain()
++            writer.close()
++
++        server = await asyncio.start_server(handle, "127.0.0.1", 0)
++        try:
++            address = server.sockets[0].getsockname()
++            url = URL(f"http://127.0.0.1:{address[1]}/")
++            async with ClientSession(cookie_jar=CookieJar(unsafe=True)) as session:
++                async with session.get(url) as response:
++                    self.assertEqual(len(response.cookies), 3)
++                async with session.get(url) as response:
++                    self.assertEqual(response.status, 200)
++            self.assertEqual(len(requests), 2)
++            self.assertIn(b"path=one", requests[1])
++            self.assertIn(b"secure=two", requests[1])
++            self.assertIn(b"ISAWPLB{A}=three", requests[1])
++        finally:
++            server.close()
++            await server.wait_closed()
++
++    async def test_response_and_request_limits_over_http(self) -> None:
++        received_headers = []
++
++        async def handle(reader: asyncio.StreamReader, writer: asyncio.StreamWriter) -> None:
++            received_headers.append(await reader.readuntil(b"\r\n\r\n"))
++            headers = b"".join(
++                f"Set-Cookie: response{i}=v\r\n".encode("ascii")
++                for i in range(55)
++            )
++            writer.write(
++                b"HTTP/1.1 200 OK\r\nContent-Length: 0\r\n"
++                + headers
++                + b"\r\n"
++            )
++            await writer.drain()
++            writer.close()
++
++        server = await asyncio.start_server(handle, "127.0.0.1", 0)
++        try:
++            address = server.sockets[0].getsockname()
++            url = URL(f"http://127.0.0.1:{address[1]}/")
++            jar = CookieJar(unsafe=True)
++            jar.update_cookies({f"request{i}": "v" for i in range(160)}, url)
++            async with ClientSession(cookie_jar=jar) as session:
++                async with session.get(url) as response:
++                    self.assertEqual(len(response.cookies), 50)
++                    self.assertNotIn("response54", response.cookies)
++            self.assertEqual(len(received_headers), 1)
++            cookie_line = next(
++                line
++                for line in received_headers[0].split(b"\r\n")
++                if line.lower().startswith(b"cookie:")
++            )
++            self.assertLessEqual(cookie_line.count(b"="), 150)
++            self.assertLessEqual(len(cookie_line), 8190)
++        finally:
++            server.close()
++            await server.wait_closed()
++
++
++if __name__ == "__main__":
++    unittest.main()
+diff --git a/tests/test_cookiejar.py b/tests/test_cookiejar.py
+index f248de5..1555422 100644
+--- a/tests/test_cookiejar.py
++++ b/tests/test_cookiejar.py
+@@ -183,8 +183,14 @@ async def test_constructor(loop, cookies_to_send, cookies_to_receive) -> None:
+     jar_cookies = SimpleCookie()
+     for cookie in jar:
+         dict.__setitem__(jar_cookies, cookie.key, cookie)
+-    expected_cookies = cookies_to_send
+-    assert jar_cookies == expected_cookies
++    assert set(jar_cookies) == set(cookies_to_send)
++    assert {name: cookie.value for name, cookie in jar_cookies.items()} == {
++        name: cookie.value for name, cookie in cookies_to_send.items()
++    }
++    assert jar_cookies["dotted-domain-cookie"]["domain"] == "example.com"
++    assert jar_cookies["no-path-cookie"]["path"] == "/"
++    assert jar_cookies["invalid-max-age-cookie"]["max-age"] == ""
++    assert jar_cookies["invalid-expires-cookie"]["expires"] == ""
+     assert jar._loop is loop
+ 
+ 
+@@ -216,7 +222,10 @@ async def test_save_load(tmp_path, loop, cookies_to_send, cookies_to_receive) ->
+     for cookie in jar_load:
+         jar_test[cookie.key] = cookie
+ 
+-    assert jar_test == cookies_to_receive
++    saved_cookies = SimpleCookie()
++    for cookie in jar_save:
++        saved_cookies[cookie.key] = cookie
++    assert jar_test == saved_cookies
+ 
+ 
+ async def test_update_cookie_with_unicode_domain(loop) -> None:
+@@ -991,7 +1000,10 @@ async def test_load_falls_back_to_pickle(
+     for cookie in jar_load:
+         jar_test[cookie.key] = cookie
+ 
+-    assert jar_test == cookies_to_receive
++    saved_cookies = SimpleCookie()
++    for cookie in jar_save:
++        saved_cookies[cookie.key] = cookie
++    assert jar_test == saved_cookies
+ 
+ 
+ async def test_save_load_json_roundtrip(
diff --git a/meta-python/recipes-devtools/python/python3-aiohttp_3.9.5.bb b/meta-python/recipes-devtools/python/python3-aiohttp_3.9.5.bb
index 7730d53bd..d6fcf26f7 100644
--- a/meta-python/recipes-devtools/python/python3-aiohttp_3.9.5.bb
+++ b/meta-python/recipes-devtools/python/python3-aiohttp_3.9.5.bb
@@ -51,6 +51,7 @@ SRC_URI += "file://CVE-2024-52304.patch \
            file://CVE-2026-69243_CVE-2026-128129.patch \
            file://CVE-2026-69244.patch \
            file://CVE-2026-128124.patch \
+           file://CVE-2026-128125.patch \
            "
 
 CVE_STATUS[CVE-2026-34515] = "not-applicable-platform: Vulnerability only affects applications running on Windows"
-- 
2.35.6

