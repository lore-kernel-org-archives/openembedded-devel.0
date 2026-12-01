Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.20830.1796157123254312843
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 12:32:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=cyUUDm8r;
 spf=pass (domain: konsulko.com, ip: 209.85.128.48, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso7541755e9.2
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 12:32:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796157121; x=1796761921; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sk+DWzkcfdrqSP9rrecgFytlPOHXaNO+4zJuySbGM/E=;
        b=cyUUDm8rG4IISV7x4RU6Jzr4lerp+Jg4y/G7pKye8Wvrf6+7b/AiTLkhdnZoNUHCxI
         brjXeSnhoLv3MHV3HzIxTpEqj8c2NeZqPCnlsFHlX8ooBY6YjrREtvxCy8lOUz4huEe4
         tWto0luZpb9r9gyqAm1kFqysssEX33Bu08z20=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157121; x=1796761921;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sk+DWzkcfdrqSP9rrecgFytlPOHXaNO+4zJuySbGM/E=;
        b=pVtRkwwM+n1JMqL9jC3uQeX8HhQb5MympU3cEYcyVMJZvvddIAyfBSK5D2yAVixta6
         IivC/X2rgup2kB+yjjwOgZKXZSMITRpU/vX4pbQnFRiC3pkS9M/0dUrr0b3z9HHPuSKz
         F75/8Pm3dwgnDogad51RczrgOETlnpSTKvWNnQx17urMzwRKa/urJLyI+mKoNmgfIplH
         atGFLIXolCqLw4Hpo5jLVf9gMp3iQO2yc5O3dZWKHF5La9zV4WU9IsZV7pJMT4lSXwXz
         chjPyK9yvpVYbIZrnm3wAUWewkVVQ9Ll5KjcP3kpkhtCA1OPd3ZQaUxhTcnbP8CMq7Lo
         RoDg==
X-Gm-Message-State: APuU4Z8cMKSFHC1MdF78NU8pSCXAoqZV5oAoJ5RjW2EriRCFPk2lbC0n
	MetqgHd8MUI09v6AYqiqyJjoH92br5RNc7H40AnoKiKbGxcviJ556aNl7lNrbv2Aovl8xl0X/ZE
	aU18+
X-Gm-Gg: AZFdTZfYJsNU0aR3js4L/a3qa45NhgJKu9UaoTAbT14OtKhf5qNQfnQ4aQQdk2zBThZ
	VUVM+6xUzHXbd0fVimGZL90ie3QslEWzb6LLBHY/aWdHa9lzylKbCMWlG6BjjQRjWY4QY7ncu03
	vJn14zhMhYs1noPCl7TLpz6yQjHkngg5BlMjy93RqSWYLy+j8qd76iIjRhApHcWa10tq9XYS/OD
	+ZKMFgwFXPT9e62HT/aVQVOsyPM+/ATj3xCTdAhlJ10t4EI0GsMb4ybJtv6vNwktM+tt5j0wBjo
	iK1OmGM9E+fICx5KKcelX/MkoYqrHdhvYksebanYyKeRyKm0+zLg3JI0YWULBZmDXJVIFmwEfzy
	zwadeX0Cvmq5LmsUrm3XB1Szc8ePUc16jk6wnnfjPtOVycsBPiqVOTyJwqFPYx6/VY+iJ1aVl5/
	atg9AsmiHAKThbE1zEe9O+twufHT4uK8qvjngg77sa1XQz+wgSEGGwX16pfEYR1tQTNch3+7vpb
	6gzM/Lz7TsekavEHuom98G06X1qG6fLLJ+Pwbl5gsZ0vAkhC7XfZ3EnkP8DJneeo/Z4TKa7cbGi
	jJiPQ4vUrqT98lyT+6sJAVBhhdfJCLUSo5aKkrifx+vCB71Ve4rezjdX7/Frdx8FhtsdL/uYjtf
	YkR69Sptdk0WGo7etLF8C8m0zS7Z1tFXwWyWrvPyr6NudTBltTtXiWg==
X-Received: by 2002:a05:600c:674f:b0:4bb:7e4e:de69 with SMTP id 5b1f17b1804b1-4bb88814c37mr726962415e9.20.1796157121491;
        Tue, 01 Dec 2026 12:32:01 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110d56sm73312377f8f.40.2026.12.01.12.31.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:32:00 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH 09/18] python3-httpx2: Upgrade 2.16.2 -> 2.17.0
Date: Tue,  1 Dec 2026 22:31:36 +0200
Message-ID: <20261201203145.3954930-9-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201203145.3954930-1-leon.anavi@konsulko.com>
References: <20261201203145.3954930-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 20:32:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133772
Content-Type: text/plain; charset="utf-8"

Upgrade to release 2.17.0:

Less CPU per request, and pools that scale:

httpx2 and httpcore2 2.17.0 are a minor release. Requests cost less CPU,
and the cost no longer climbs steeply with the number of pooled
connections. Proxy options, IPv6 zones and cookies also change behaviour
in a few places, so read those sections before you upgrade.

- Idle connections no longer slow down every request.
  httpcore2 polled every idle HTTP/1.1 socket at the start and end
  of each request. It now checks only the connection it is about to
  reuse. A connection that the server closed stays in the pool
  until it is reused, its keep-alive expires, or it is evicted.
- Repeated URLs are parsed once. The 128 most recent URL
  strings of up to 2,048 characters are cached. The cached strings,
  including any credentials in them, stay in memory until they are
  evicted.
- Less fixed work on every request. An empty cancellation shield, a
  copy of the client headers, and a repeated socket lookup are
  skipped.

Transport options now reach the proxy:

- uds, local_address, retries and socket_options apply to HTTP
  proxy connections. HTTPTransport and AsyncHTTPTransport
  silently ignored them when proxy was set. If you already pass
  them together with a proxy, they now take effect. For example,
  uds sends the proxy connection over the Unix socket.
- retries works with SOCKS proxies. The TCP connection to
  the proxy is retried with the same backoff as a direct
  connection. SOCKS proxies still do not support uds, local_address
  and socket_options.

IPv6 zones and cookies:

- [fe80::1%25en0] and [fe80::1%en0] are the same host.
  URL.host returns the zone decoded, as fe80::1%en0, and str(url)
  and URL.netloc always write %25. A URL in the %25 form failed to
  connect before. Cookies saved under a bare %en0 URL no longer
  match after upgrading.
- The zone is not sent in the Host header. A request to
  http://[fe80::1%en0]/ sent Host: [fe80::1%en0], which servers
  such as Apache and lighttpd reject.
- Cookie handling no longer slows down with long URLs. The
  cookie jar gets the request URL without userinfo, query or
  fragment, and with at most 1024 bytes of path. A response to a
  URL whose directory is longer than 1024 bytes sets and deletes no
  cookies, and http://user:pass@example.org/ now shares cookies
  with http://example.org/.
- Copying Cookies keeps its policy. A policy on the client
  jar, such as one with blocked_domains, was ignored on requests
  that passed cookies=.

Responses, timeouts and errors:

- Open streamed responses no longer raise at shutdown.
  RuntimeError: aclose(): asynchronous generator is already running
  could appear when the event loop shut down, or the garbage
  collector ran, with streamed responses still open.
  Response.aiter_bytes() no longer calls aiter_raw(), so overriding
  aiter_raw() no longer affects aiter_bytes(), aiter_text(),
  aiter_lines() and aread().
- Response.aclose() can be retried. After a close that was
  cancelled or raised, the response was already marked as closed
  and the stream stayed open. A second call now closes it.
- response.elapsed is set for responses that arrive closed.
  It raised RuntimeError when a transport returned a loaded
  response, such as a MockTransport handler returning Response(200,
  json=...).
- Timeout rejects unsupported values when it is built. A
  value such as an httpx.Timeout now raises TypeError up front.
  Before, the request failed later, while connecting.
- Header encoding errors name the header. The
  UnicodeEncodeError for a header value that cannot be encoded now
  ends with (header 'auth').

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../{python3-httpx2_2.16.2.bb => python3-httpx2_2.17.0.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-httpx2_2.16.2.bb => python3-httpx2_2.17.0.bb} (86%)

diff --git a/meta-python/recipes-devtools/python/python3-httpx2_2.16.2.bb b/meta-python/recipes-devtools/python/python3-httpx2_2.17.0.bb
similarity index 86%
rename from meta-python/recipes-devtools/python/python3-httpx2_2.16.2.bb
rename to meta-python/recipes-devtools/python/python3-httpx2_2.17.0.bb
index 7469a914d2..0226453c3a 100644
--- a/meta-python/recipes-devtools/python/python3-httpx2_2.16.2.bb
+++ b/meta-python/recipes-devtools/python/python3-httpx2_2.17.0.bb
@@ -2,7 +2,7 @@ SUMMARY = "The next generation HTTP client."
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE.md;md5=166cfc32dc0986f87a7e950553b52e5e"
 
-SRC_URI[sha256sum] = "748b615678f07d8e3b183efe81ad13b655ca88bfc56ce4589219b2d442860574"
+SRC_URI[sha256sum] = "807d9eb393c8d8c20accf33a6a596343dfda6c7cdbcb972ed4163c900dcdf89f"
 
 inherit pypi python_hatchling
 
-- 
2.47.3

