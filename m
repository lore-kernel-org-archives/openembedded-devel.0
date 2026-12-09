Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5919.1796806141023225572
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 00:49:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=aABQGnWv;
 spf=pass (domain: gmail.com, ip: 209.85.160.42, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-4f5baa543baso183831fac.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 00:49:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796806140; cv=none;
        d=google.com; s=arc-20260327;
        b=hnp61QEqaFRa5PGmC2/+9mt0Tp0Wu2zxoGlKz0M7XBeZNaXC5s88IM22yd7bvbzOKx
         7vQfdt7r2T5nKlg5tFXygxl5F4YWCkijzK1L5mIBGT36XDRA0ZXdmcoPEi/ZjGqeXH7s
         UBN9jsavrGp/ZvOf6i22HfPwW7cTys6TyiF9aI9tUctW1fOWt3Wy31w1kpPB3dOLgRew
         LkNIzO7azVQulD8eH5ZOR0sqwEGcsLv9uvUE5D8fycvgjYh18l1FgrSFeivgjRhkFcJn
         jc6YSgWgqBXrg3h/8kUYG9nM3D+RjcjT4E+D7Pu0hrC2iBLFxSxr+1RO/c0GhXHLoBAq
         SZ3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=SU4XJA1Y7o6U/3H1P07XyS/hKvlNci56BmG9+U2KdtY=;
        fh=vkr7YPPLq0YbppSQp0TtrKen0dEAY1LdhSOblqUwwJc=;
        b=ThVV++lR5xtyffB0/xIEOol61Zkxr186mbVb8YZTtadGjOuQDIcVygZ403yApMmcpb
         XctD1hCzPShS6+Tkq2kvGkNpOoxZ2NIVSUJt17xLH81e3cj3pMGVrgqu+RZK1l851+1B
         vJqk5U8/XJwvnSikfPLKENkUByEyEVEHGOh1gsfb+WK/Vox7gqnRsi8W/gqFSVG15Hwg
         +X/7plRmQ8bMZKTO3c9ufkM47k8h6RAy4ZMJl00Nw6h6W44IdeTW+yYhq/UzhSqySx2x
         QDrqWd8IM0lvIV1RFde55f7xdSqQWwjukcPbmwn8qQudc3kP+qvK4F9ULZyNX1JNHbRW
         IokA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796806140; x=1797410940; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SU4XJA1Y7o6U/3H1P07XyS/hKvlNci56BmG9+U2KdtY=;
        b=aABQGnWvl/e5B5K0Qh7HY/iTTcKORfLcRodpGQgGaYjGRvCiCMyfpezL0ii8Kz+R23
         jr6UypufIyeIVqsLw9iidn1K7pVySqgoazAi+ZR2VsyiALCqId1Sufo+u13sMc9ic26P
         56WD4y98vcH9aL4XVUGWIOJBTf4Exl912Giv7CiGfgwaqveMV22SosjgTXp+MI/+7VrP
         ejprhYEucKoOv89dg/c9V8jgOWIJdhlmthJfU5SH+vdSrCKAsXEFesjIMqhFU1zaG/Tj
         rBqxn3A+DXb3NwfQ9rirB7Am2SPT53BnAu0R19Qx2L3WKTZOkwsePKbJ9uzmQIbOsT5w
         7xrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806140; x=1797410940;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SU4XJA1Y7o6U/3H1P07XyS/hKvlNci56BmG9+U2KdtY=;
        b=XpoWm/lqPXALExZvEmK9hRoonNst8fEtUqMjpUC7CK8+UNh2H/mgI6xWbqMG34fjb8
         wW+J+O9/yluymAcDyy12oBlu4Qg2Io6TFzTlqaFEPekJmra/CIb0Fh5W3gqgc+EJyZAh
         0YSwvWsqYuD/FNNb3m/JSZDr/pkZLPxdkEPu6Du57Eg9gf49xQctQJ7LuuXTqqnKXAGT
         YJsjAUfu9yr9SpT0OE11XD56dbMM33smvWHK6p33dDEGjgxFE/YpZixv873kwSP1M1+T
         +TPv6cbBqSmqZO3dn1QibzB0tuKrTwXrPdlnLh1+3XroEHJQRjFd3R70S48UnApS9aSa
         +6LQ==
X-Gm-Message-State: AB4q+uF94y7idE+LEf1nKVJQX/dbE23CZKH24+nCTD1ATBlNn92jMZim
	U63L/1ZHFgTrPEWy+vOjDiZH3qakTQ3iZjg7d3MUhYVnSoi9hKLpE5hB/2aRd6WePMBvynqDehH
	uWbvDFxea47uEsHvGGTd64Dn/M0x7DMI=
X-Gm-Gg: AZFdTZda4XRHSXjR2kjXPIKmAmx+Lfw3yVMm/aJ3Bh5J7w5Rws4ZbWYpDTWvImZkuOB
	9QxgqrRDGCpilPm5ZhJY//rmvudD9COxm/M28IE+xak3eDqinDdyOsvEVTI0uJtIBo9PB2CrqA3
	4g5HendZH5Koe/fTeUBIkjl3Dv1QrS3MMH8usasVoN24i3YADtMQyS/7xgYX0ynK2KrYhNdlspW
	pxRGrvJjp6Gm+bfHqo2lVbma8Djy/Hlh6nR62LB/4ZK+gMotZXrCI3RqlzBitjSYUlBwtyRX3PS
	xpR5wM4Uo9faxkxFzwjC5RvHFYWXCKsdtsyFcsr/KbJ7PnuGWisiLDDQlZYu3uPkNNZjuO5GhDy
	2KMA8PjycNkWN926jBVY/ACfxfXd4+LTqvpwzJC+l4iWl3hfuZB6sBMgmx5XWT6Cf8d9DCoXPVD
	5P2LVEj3Oqb9y2M8M1i3xz
X-Received: by 2002:a05:6870:f614:b0:4a7:4cd1:6f37 with SMTP id
 586e51a60fabf-4f510c6d034mr1234093fac.19.1796806140134; Wed, 09 Dec 2026
 00:49:00 -0800 (PST)
MIME-Version: 1.0
References: <20261204072340.1645263-1-braychur@cisco.com> <20261204072340.1645263-2-braychur@cisco.com>
In-Reply-To: <20261204072340.1645263-2-braychur@cisco.com>
From: Ankur Tyagi <ankur.tyagi85@gmail.com>
Date: Wed, 9 Dec 2026 21:48:48 +1300
X-Gm-Features: Aa3M54pKRHJ86URiGzg4xQPaPc_ex4ty4RDVcG7sWhK7uAB7GdRGWy6yeSz33L0
Message-ID: <CADySD0GpUm2FeC7nEOokuKusJRRqoXVjwYN+Cuj41dnid-bkgg@mail.gmail.com>
Subject: Re: [oe] [meta-python][blacksail][PATCH 2/2] python3-gunicorn: fix CVE-2026-134821
To: braychur@cisco.com
Cc: openembedded-devel@lists.openembedded.org
Content-Type: multipart/alternative; boundary="000000000000b68aac06622f8793"
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 08:49:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134252

--000000000000b68aac06622f8793
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Bansi,

Thanks for the patch. Can you please resend after rebasing on the new
version?

cheers
Ankur

On Fri, Dec 4, 2026 at 8:23=E2=80=AFPM Bansi Raychura via openembedded-deve=
l
<braychur=3Dcisco.com@lists.openembedded.org> wrote:

> Backport the Gunicorn 27.0.0 fixes for CVE-2026-134821 to 26.2.0.
> The upstream fixes are in [1] and the public CVE record is in
> [2]. The embedded patches preserve individual commit provenance.
>
> The python3-gunicorn package built successfully with this patch, and
> its ptest suite passed.
>
> [1]
> https://github.com/benoitc/gunicorn/commit/3007d5240e55190f85fff7180168d5=
aaa8377f30
> [2] https://nvd.nist.gov/vuln/detail/CVE-2026-134821
>
> Signed-off-by: Bansi Raychura <braychur@cisco.com>
> ---
>  .../python3-gunicorn/CVE-2026-134821.patch    | 222 ++++++++++++++++++
>  .../python/python3-gunicorn_26.2.0.bb         |   1 +
>  2 files changed, 223 insertions(+)
>  create mode 100644
> meta-python/recipes-devtools/python/python3-gunicorn/CVE-2026-134821.patc=
h
>
> diff --git
> a/meta-python/recipes-devtools/python/python3-gunicorn/CVE-2026-134821.pa=
tch
> b/meta-python/recipes-devtools/python/python3-gunicorn/CVE-2026-134821.pa=
tch
> new file mode 100644
> index 0000000000..784dfedbc0
> --- /dev/null
> +++
> b/meta-python/recipes-devtools/python/python3-gunicorn/CVE-2026-134821.pa=
tch
> @@ -0,0 +1,222 @@
> +From b3a3520f173b6f5f80b7e5c532e10f4dc20126c7 Mon Sep 17 00:00:00 2001
> +From: Benoit Chesneau <bchesneau@gmail.com>
> +Date: Sat, 7 Nov 2026 19:17:21 +0100
> +Subject: [PATCH] asgi: bound lines that never get their CRLF
> +
> +PythonProtocol buffered a request line, header, chunk-size line or trail=
er
> +until a CRLF arrived, with no limit, and rescanned the whole buffer on
> every
> +read. Apply the request limits before the terminator, scan only new byte=
s,
> +and count trailer lines against limit_request_fields.
> +
> +CVE: CVE-2026-134821
> +Upstream-Status: Backport [
> https://github.com/benoitc/gunicorn/commit/3007d5240e55190f85fff7180168d5=
aaa8377f30
> ]
> +
> +Backport Changes:
> +- Backported upstream commit 3007d5240e55190f85fff7180168d5aaa8377f30.
> +  The From hash identifies this adapted 26.2.0 backport commit.
> +- Adapt the line-limit tests to 26.2.0 using independent configured
> +  and fallback bounds plus raw unterminated requests.
> +
> +Signed-off-by: Bansi Raychura <braychur@cisco.com>
> +---
> + gunicorn/asgi/parser.py              | 51 +++++++++++++++++++++---
> + tests/test_asgi_parser_validation.py | 59 ++++++++++++++++++++++++++++
> + 2 files changed, 105 insertions(+), 5 deletions(-)
> +
> +diff --git a/gunicorn/asgi/parser.py b/gunicorn/asgi/parser.py
> +index e02a590..fb6af2d 100644
> +--- a/gunicorn/asgi/parser.py
> ++++ b/gunicorn/asgi/parser.py
> +@@ -116,6 +116,12 @@ RFC9110_5_3_SINGLETON_FIELDS =3D frozenset((
> +     b'content-type',
> + ))
> +
> ++# Bounds used while waiting for a line terminator when the matching
> limit is
> ++# 0 (unlimited): the same values the WSGI parser and the C parser fall
> back to.
> ++MAX_UNLIMITED_REQUEST_LINE =3D 1024 * 1024
> ++DEFAULT_MAX_FIELD_LINE =3D 8190
> ++DEFAULT_MAX_FIELDS =3D 32768
> ++
> +
> + class PythonProtocol:
> +     """Callback-based HTTP/1.1 parser (pure Python fallback).
> +@@ -142,7 +148,7 @@ class PythonProtocol:
> +         '_chunk_state', '_chunk_size', '_chunk_remaining',
> +         '_limit_request_line', '_limit_request_fields',
> '_limit_request_field_size',
> +         '_permit_unconventional_http_method',
> '_permit_unconventional_http_version',
> +-        '_header_count',
> ++        '_header_count', '_scan_from',
> +         '_proxy_protocol', '_proxy_protocol_info',
> '_proxy_protocol_done',
> +     )
> +
> +@@ -175,6 +181,7 @@ class PythonProtocol:
> +         self._permit_unconventional_http_method =3D
> permit_unconventional_http_method
> +         self._permit_unconventional_http_version =3D
> permit_unconventional_http_version
> +         self._header_count =3D 0
> ++        self._scan_from =3D 0
> +
> +         # Proxy protocol
> +         self._proxy_protocol =3D proxy_protocol
> +@@ -276,6 +283,7 @@ class PythonProtocol:
> +         self._chunk_size =3D 0
> +         self._chunk_remaining =3D 0
> +         self._header_count =3D 0
> ++        self._scan_from =3D 0
> +
> +     def finish(self):
> +         """Mark parsing complete for EOF handling.
> +@@ -491,9 +499,31 @@ class PythonProtocol:
> +         self._state =3D 'request_line'
> +         return True
> +
> ++    def _find_line(self, limit, error):
> ++        """Return the index of the next CRLF in the buffer, or -1.
> ++
> ++        Only bytes not scanned on a previous call are scanned again, an=
d
> a
> ++        buffer that can no longer hold a line of at most ``limit`` byte=
s
> ++        raises ``error`` instead of growing until a terminator arrives.
> ++        """
> ++        idx =3D self._buffer.find(b'\r\n', self._scan_from)
> ++        if idx =3D=3D -1:
> ++            if len(self._buffer) > limit + 1:
> ++                raise error
> ++            # keep a trailing CR: it may be the start of the terminator
> ++            self._scan_from =3D max(len(self._buffer) - 1, 0)
> ++            return -1
> ++        self._scan_from =3D 0
> ++        return idx
> ++
> ++    def _line_limit(self):
> ++        return self._limit_request_field_size or DEFAULT_MAX_FIELD_LINE
> ++
> +     def _parse_request_line(self):
> +         """Parse request line, return True if complete."""
> +-        idx =3D self._buffer.find(b'\r\n')
> ++        idx =3D self._find_line(
> ++            self._limit_request_line or MAX_UNLIMITED_REQUEST_LINE,
> ++            LimitRequestLine("Request line is too large"))
> +         if idx =3D=3D -1:
> +             return False
> +
> +@@ -558,7 +588,9 @@ class PythonProtocol:
> +     def _parse_headers(self):
> +         """Parse headers, return True if headers are complete."""
> +         while True:
> +-            idx =3D self._buffer.find(b'\r\n')
> ++            idx =3D self._find_line(
> ++                self._line_limit(),
> ++                LimitRequestHeaders("Request header field is too large"=
))
> +             if idx =3D=3D -1:
> +                 return False
> +
> +@@ -757,7 +789,9 @@ class PythonProtocol:
> +         while self._buffer:
> +             if self._chunk_state =3D=3D 'size':
> +                 # Looking for chunk size line
> +-                idx =3D self._buffer.find(b'\r\n')
> ++                idx =3D self._find_line(
> ++                    self._line_limit(),
> ++                    InvalidChunkSize("chunk size line has no
> terminator"))
> +                 if idx =3D=3D -1:
> +                     return False
> +
> +@@ -829,7 +863,9 @@ class PythonProtocol:
> +
> +             elif self._chunk_state =3D=3D 'trailer':
> +                 # Skip trailer headers
> +-                idx =3D self._buffer.find(b'\r\n')
> ++                idx =3D self._find_line(
> ++                    self._line_limit(),
> ++                    LimitRequestHeaders("Request trailer field is too
> large"))
> +                 if idx =3D=3D -1:
> +                     return False
> +
> +@@ -844,6 +880,11 @@ class PythonProtocol:
> +                         self._on_message_complete()
> +                     return True
> +
> ++                # Trailer lines count against the same field limit as
> headers.
> ++                self._header_count +=3D 1
> ++                if self._header_count > (self._limit_request_fields or
> DEFAULT_MAX_FIELDS):
> ++                    raise LimitRequestHeaders("Too many trailer fields"=
)
> ++
> +                 # RFC 9110 section 6.5.1: reject fields that must not
> appear
> +                 # in trailers.
> +                 colon =3D line.find(b':')
> +diff --git a/tests/test_asgi_parser_validation.py
> b/tests/test_asgi_parser_validation.py
> +index e80ceda..6b7fa1d 100644
> +--- a/tests/test_asgi_parser_validation.py
> ++++ b/tests/test_asgi_parser_validation.py
> +@@ -14,6 +14,7 @@ from gunicorn.asgi.parser import (
> +     PythonProtocol,
> +     InvalidHeader,
> +     InvalidHeaderName,
> ++    LimitRequestHeaders,
> +     InvalidChunkSize,
> +     ChunkMissingTerminator,
> +     UnsupportedTransferCoding,
> +@@ -529,3 +530,61 @@ class TestChunkTerminator:
> +
> +         assert parser.is_complete
> +         assert b"".join(body_chunks) =3D=3D b"helloABC"
> ++
> ++
> ++@pytest.mark.parametrize("limit", [0, 32])
> ++@pytest.mark.parametrize("step, chunk_state, fallback, error_name", [
> ++    ("_parse_request_line", None, 1_048_576, "LimitRequestLine"),
> ++    ("_parse_headers", None, 8190, "LimitRequestHeaders"),
> ++    ("_parse_chunked_body", "size", 8190, "InvalidChunkSize"),
> ++    ("_parse_chunked_body", "trailer", 8190, "LimitRequestHeaders"),
> ++])
> ++def test_line_readers_enforce_bounds(limit, step, chunk_state, fallback=
,
> error_name):
> ++    from gunicorn.asgi import parser as parser_module
> ++
> ++    protocol =3D PythonProtocol(limit_request_line=3Dlimit,
> limit_request_field_size=3Dlimit)
> ++    if chunk_state is not None:
> ++        protocol._chunk_state =3D chunk_state
> ++    # One extra byte may be the first byte of a split separator.
> ++    protocol._buffer =3D bytearray(b"X" * ((limit or fallback) + 1))
> ++    read_line =3D getattr(protocol, step)
> ++    assert read_line() is False
> ++
> ++    protocol._buffer.extend(b"X")
> ++    with pytest.raises(getattr(parser_module, error_name)):
> ++        read_line()
> ++
> ++
> ++@pytest.mark.parametrize("raw_request,error_name", [
> ++    (b"X" * 34, "LimitRequestLine"),
> ++    (b"GET / HTTP/1.1\r\nHost: a\r\nX-Long: " + b"X" * 34,
> ++     "LimitRequestHeaders"),
> ++    (b"POST / HTTP/1.1\r\nHost: a\r\nTransfer-Encoding: chunked\r\n\r\n=
"
> ++     + b"F" * 34, "InvalidChunkSize"),
> ++    (b"POST / HTTP/1.1\r\nHost: a\r\nTransfer-Encoding: chunked\r\n\r\n=
"
> ++     b"0\r\nX-Long: " + b"X" * 34, "LimitRequestHeaders"),
> ++])
> ++def test_unterminated_lines_rejected_from_requests(raw_request,
> error_name):
> ++    from gunicorn.asgi import parser as parser_module
> ++
> ++    parser =3D PythonProtocol(limit_request_line=3D32,
> limit_request_field_size=3D32)
> ++    with pytest.raises(getattr(parser_module, error_name)):
> ++        parser.feed(raw_request)
> ++
> ++
> ++class TestUnterminatedLineBounds:
> ++    def test_trailer_count(self):
> ++        parser =3D PythonProtocol(limit_request_fields=3D10)
> ++        parser.feed(b"POST / HTTP/1.1\r\nHost: a\r\n"
> ++                    b"Transfer-Encoding: chunked\r\n\r\n0\r\n")
> ++        with pytest.raises(LimitRequestHeaders):
> ++            for _ in range(20):
> ++                parser.feed(b"X: 1\r\n")
> ++
> ++    def test_line_split_across_feeds(self):
> ++        """A terminator split between two reads is still found."""
> ++        done =3D []
> ++        parser =3D PythonProtocol(on_message_complete=3Dlambda:
> done.append(1))
> ++        for byte in b"GET / HTTP/1.1\r\nHost: a\r\n\r\n":
> ++            parser.feed(bytes([byte]))
> ++        assert done =3D=3D [1]
> +--
> +2.35.6
> +
> diff --git a/meta-python/recipes-devtools/python/
> python3-gunicorn_26.2.0.bb b/meta-python/recipes-devtools/python/
> python3-gunicorn_26.2.0.bb
> index 1ec1c92809..b9c3d52667 100644
> --- a/meta-python/recipes-devtools/python/python3-gunicorn_26.2.0.bb
> +++ b/meta-python/recipes-devtools/python/python3-gunicorn_26.2.0.bb
> @@ -15,6 +15,7 @@ SRC_URI +=3D " \
>         file://CVE-2026-134820_p2.patch \
>         file://CVE-2026-134820_p3.patch \
>         file://CVE-2026-134820_p4.patch \
> +       file://CVE-2026-134821.patch \
>  "
>
>  # python-misc for wsgiref
> --
> 2.35.6
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#134014):
> https://lists.openembedded.org/g/openembedded-devel/message/134014
> Mute This Topic: https://lists.openembedded.org/mt/122587557/3619737
> Group Owner: openembedded-devel+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-devel/unsub [
> ankur.tyagi85@gmail.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
>

--000000000000b68aac06622f8793
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div class=3D"gmail_default" style=3D"fon=
t-family:verdana,sans-serif">Hi Bansi,</div><div class=3D"gmail_default" st=
yle=3D"font-family:verdana,sans-serif"><br></div><div class=3D"gmail_defaul=
t" style=3D"font-family:verdana,sans-serif">Thanks for the patch. Can you p=
lease resend after rebasing on the new version?</div><div class=3D"gmail_de=
fault" style=3D"font-family:verdana,sans-serif"><br></div><div class=3D"gma=
il_default" style=3D"font-family:verdana,sans-serif">cheers</div><div class=
=3D"gmail_default" style=3D"font-family:verdana,sans-serif">Ankur</div></di=
v><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" cla=
ss=3D"gmail_attr">On Fri, Dec 4, 2026 at 8:23=E2=80=AFPM Bansi Raychura via=
 openembedded-devel &lt;braychur=3D<a href=3D"mailto:cisco.com@lists.openem=
bedded.org">cisco.com@lists.openembedded.org</a>&gt; wrote:<br></div><block=
quote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1=
px solid rgb(204,204,204);padding-left:1ex">Backport the Gunicorn 27.0.0 fi=
xes for CVE-2026-134821 to 26.2.0.<br>
The upstream fixes are in [1] and the public CVE record is in<br>
[2]. The embedded patches preserve individual commit provenance.<br>
<br>
The python3-gunicorn package built successfully with this patch, and<br>
its ptest suite passed.<br>
<br>
[1] <a href=3D"https://github.com/benoitc/gunicorn/commit/3007d5240e55190f8=
5fff7180168d5aaa8377f30" rel=3D"noreferrer" target=3D"_blank">https://githu=
b.com/benoitc/gunicorn/commit/3007d5240e55190f85fff7180168d5aaa8377f30</a><=
br>
[2] <a href=3D"https://nvd.nist.gov/vuln/detail/CVE-2026-134821" rel=3D"nor=
eferrer" target=3D"_blank">https://nvd.nist.gov/vuln/detail/CVE-2026-134821=
</a><br>
<br>
Signed-off-by: Bansi Raychura &lt;<a href=3D"mailto:braychur@cisco.com" tar=
get=3D"_blank">braychur@cisco.com</a>&gt;<br>
---<br>
=C2=A0.../python3-gunicorn/CVE-2026-134821.patch=C2=A0 =C2=A0 | 222 +++++++=
+++++++++++<br>
=C2=A0.../python/<a href=3D"http://python3-gunicorn_26.2.0.bb" rel=3D"noref=
errer" target=3D"_blank">python3-gunicorn_26.2.0.bb</a>=C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0|=C2=A0 =C2=A01 +<br>
=C2=A02 files changed, 223 insertions(+)<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-gunico=
rn/CVE-2026-134821.patch<br>
<br>
diff --git a/meta-python/recipes-devtools/python/python3-gunicorn/CVE-2026-=
134821.patch b/meta-python/recipes-devtools/python/python3-gunicorn/CVE-202=
6-134821.patch<br>
new file mode 100644<br>
index 0000000000..784dfedbc0<br>
--- /dev/null<br>
+++ b/meta-python/recipes-devtools/python/python3-gunicorn/CVE-2026-134821.=
patch<br>
@@ -0,0 +1,222 @@<br>
+From b3a3520f173b6f5f80b7e5c532e10f4dc20126c7 Mon Sep 17 00:00:00 2001<br>
+From: Benoit Chesneau &lt;<a href=3D"mailto:bchesneau@gmail.com" target=3D=
"_blank">bchesneau@gmail.com</a>&gt;<br>
+Date: Sat, 7 Nov 2026 19:17:21 +0100<br>
+Subject: [PATCH] asgi: bound lines that never get their CRLF<br>
+<br>
+PythonProtocol buffered a request line, header, chunk-size line or trailer=
<br>
+until a CRLF arrived, with no limit, and rescanned the whole buffer on eve=
ry<br>
+read. Apply the request limits before the terminator, scan only new bytes,=
<br>
+and count trailer lines against limit_request_fields.<br>
+<br>
+CVE: CVE-2026-134821<br>
+Upstream-Status: Backport [<a href=3D"https://github.com/benoitc/gunicorn/=
commit/3007d5240e55190f85fff7180168d5aaa8377f30" rel=3D"noreferrer" target=
=3D"_blank">https://github.com/benoitc/gunicorn/commit/3007d5240e55190f85ff=
f7180168d5aaa8377f30</a>]<br>
+<br>
+Backport Changes:<br>
+- Backported upstream commit 3007d5240e55190f85fff7180168d5aaa8377f30.<br>
+=C2=A0 The From hash identifies this adapted 26.2.0 backport commit.<br>
+- Adapt the line-limit tests to 26.2.0 using independent configured<br>
+=C2=A0 and fallback bounds plus raw unterminated requests.<br>
+<br>
+Signed-off-by: Bansi Raychura &lt;<a href=3D"mailto:braychur@cisco.com" ta=
rget=3D"_blank">braychur@cisco.com</a>&gt;<br>
+---<br>
+ gunicorn/asgi/parser.py=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=
 51 +++++++++++++++++++++---<br>
+ tests/test_asgi_parser_validation.py | 59 ++++++++++++++++++++++++++++<br=
>
+ 2 files changed, 105 insertions(+), 5 deletions(-)<br>
+<br>
+diff --git a/gunicorn/asgi/parser.py b/gunicorn/asgi/parser.py<br>
+index e02a590..fb6af2d 100644<br>
+--- a/gunicorn/asgi/parser.py<br>
++++ b/gunicorn/asgi/parser.py<br>
+@@ -116,6 +116,12 @@ RFC9110_5_3_SINGLETON_FIELDS =3D frozenset((<br>
+=C2=A0 =C2=A0 =C2=A0b&#39;content-type&#39;,<br>
+ ))<br>
+ <br>
++# Bounds used while waiting for a line terminator when the matching limit=
 is<br>
++# 0 (unlimited): the same values the WSGI parser and the C parser fall ba=
ck to.<br>
++MAX_UNLIMITED_REQUEST_LINE =3D 1024 * 1024<br>
++DEFAULT_MAX_FIELD_LINE =3D 8190<br>
++DEFAULT_MAX_FIELDS =3D 32768<br>
++<br>
+ <br>
+ class PythonProtocol:<br>
+=C2=A0 =C2=A0 =C2=A0&quot;&quot;&quot;Callback-based HTTP/1.1 parser (pure=
 Python fallback).<br>
+@@ -142,7 +148,7 @@ class PythonProtocol:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&#39;_chunk_state&#39;, &#39;_chunk_size=
&#39;, &#39;_chunk_remaining&#39;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&#39;_limit_request_line&#39;, &#39;_lim=
it_request_fields&#39;, &#39;_limit_request_field_size&#39;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&#39;_permit_unconventional_http_method&=
#39;, &#39;_permit_unconventional_http_version&#39;,<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 &#39;_header_count&#39;,<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 &#39;_header_count&#39;, &#39;_scan_from&#39;=
,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&#39;_proxy_protocol&#39;, &#39;_proxy_p=
rotocol_info&#39;, &#39;_proxy_protocol_done&#39;,<br>
+=C2=A0 =C2=A0 =C2=A0)<br>
+ <br>
+@@ -175,6 +181,7 @@ class PythonProtocol:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0self._permit_unconventional_http_method =
=3D permit_unconventional_http_method<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0self._permit_unconventional_http_version=
 =3D permit_unconventional_http_version<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0self._header_count =3D 0<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 self._scan_from =3D 0<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0# Proxy protocol<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0self._proxy_protocol =3D proxy_protocol<=
br>
+@@ -276,6 +283,7 @@ class PythonProtocol:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0self._chunk_size =3D 0<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0self._chunk_remaining =3D 0<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0self._header_count =3D 0<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 self._scan_from =3D 0<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0def finish(self):<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;&quot;&quot;Mark parsing complete =
for EOF handling.<br>
+@@ -491,9 +499,31 @@ class PythonProtocol:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0self._state =3D &#39;request_line&#39;<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return True<br>
+ <br>
++=C2=A0 =C2=A0 def _find_line(self, limit, error):<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;&quot;&quot;Return the index of the nex=
t CRLF in the buffer, or -1.<br>
++<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 Only bytes not scanned on a previous call are=
 scanned again, and a<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 buffer that can no longer hold a line of at m=
ost ``limit`` bytes<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 raises ``error`` instead of growing until a t=
erminator arrives.<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;&quot;&quot;<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 idx =3D self._buffer.find(b&#39;\r\n&#39;, se=
lf._scan_from)<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 if idx =3D=3D -1:<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if len(self._buffer) &gt; limit=
 + 1:<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 raise error<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 # keep a trailing CR: it may be=
 the start of the terminator<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 self._scan_from =3D max(len(sel=
f._buffer) - 1, 0)<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return -1<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 self._scan_from =3D 0<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 return idx<br>
++<br>
++=C2=A0 =C2=A0 def _line_limit(self):<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 return self._limit_request_field_size or DEFA=
ULT_MAX_FIELD_LINE<br>
++<br>
+=C2=A0 =C2=A0 =C2=A0def _parse_request_line(self):<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;&quot;&quot;Parse request line, re=
turn True if complete.&quot;&quot;&quot;<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 idx =3D self._buffer.find(b&#39;\r\n&#39;)<br=
>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 idx =3D self._find_line(<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 self._limit_request_line or MAX=
_UNLIMITED_REQUEST_LINE,<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 LimitRequestLine(&quot;Request =
line is too large&quot;))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if idx =3D=3D -1:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return False<br>
+ <br>
+@@ -558,7 +588,9 @@ class PythonProtocol:<br>
+=C2=A0 =C2=A0 =C2=A0def _parse_headers(self):<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;&quot;&quot;Parse headers, return =
True if headers are complete.&quot;&quot;&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0while True:<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 idx =3D self._buffer.find(b&#39=
;\r\n&#39;)<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 idx =3D self._find_line(<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 self._line_limit(=
),<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 LimitRequestHeade=
rs(&quot;Request header field is too large&quot;))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if idx =3D=3D -1:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return False=
<br>
+ <br>
+@@ -757,7 +789,9 @@ class PythonProtocol:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0while self._buffer:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if self._chunk_state =3D=
=3D &#39;size&#39;:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0# Looking fo=
r chunk size line<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 idx =3D self._buf=
fer.find(b&#39;\r\n&#39;)<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 idx =3D self._fin=
d_line(<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sel=
f._line_limit(),<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Inv=
alidChunkSize(&quot;chunk size line has no terminator&quot;))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if idx =3D=
=3D -1:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0return False<br>
+ <br>
+@@ -829,7 +863,9 @@ class PythonProtocol:<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0elif self._chunk_state =3D=
=3D &#39;trailer&#39;:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0# Skip trail=
er headers<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 idx =3D self._buf=
fer.find(b&#39;\r\n&#39;)<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 idx =3D self._fin=
d_line(<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sel=
f._line_limit(),<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Lim=
itRequestHeaders(&quot;Request trailer field is too large&quot;))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if idx =3D=
=3D -1:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0return False<br>
+ <br>
+@@ -844,6 +880,11 @@ class PythonProtocol:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0self._on_message_complete()<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0return True<br>
+ <br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 # Trailer lines c=
ount against the same field limit as headers.<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 self._header_coun=
t +=3D 1<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if self._header_c=
ount &gt; (self._limit_request_fields or DEFAULT_MAX_FIELDS):<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 rai=
se LimitRequestHeaders(&quot;Too many trailer fields&quot;)<br>
++<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0# RFC 9110 s=
ection 6.5.1: reject fields that must not appear<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0# in trailer=
s.<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0colon =3D li=
ne.find(b&#39;:&#39;)<br>
+diff --git a/tests/test_asgi_parser_validation.py b/tests/test_asgi_parser=
_validation.py<br>
+index e80ceda..6b7fa1d 100644<br>
+--- a/tests/test_asgi_parser_validation.py<br>
++++ b/tests/test_asgi_parser_validation.py<br>
+@@ -14,6 +14,7 @@ from gunicorn.asgi.parser import (<br>
+=C2=A0 =C2=A0 =C2=A0PythonProtocol,<br>
+=C2=A0 =C2=A0 =C2=A0InvalidHeader,<br>
+=C2=A0 =C2=A0 =C2=A0InvalidHeaderName,<br>
++=C2=A0 =C2=A0 LimitRequestHeaders,<br>
+=C2=A0 =C2=A0 =C2=A0InvalidChunkSize,<br>
+=C2=A0 =C2=A0 =C2=A0ChunkMissingTerminator,<br>
+=C2=A0 =C2=A0 =C2=A0UnsupportedTransferCoding,<br>
+@@ -529,3 +530,61 @@ class TestChunkTerminator:<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0assert parser.is_complete<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0assert b&quot;&quot;.join(body_chunks) =
=3D=3D b&quot;helloABC&quot;<br>
++<br>
++<br>
++@pytest.mark.parametrize(&quot;limit&quot;, [0, 32])<br>
++@pytest.mark.parametrize(&quot;step, chunk_state, fallback, error_name&qu=
ot;, [<br>
++=C2=A0 =C2=A0 (&quot;_parse_request_line&quot;, None, 1_048_576, &quot;Li=
mitRequestLine&quot;),<br>
++=C2=A0 =C2=A0 (&quot;_parse_headers&quot;, None, 8190, &quot;LimitRequest=
Headers&quot;),<br>
++=C2=A0 =C2=A0 (&quot;_parse_chunked_body&quot;, &quot;size&quot;, 8190, &=
quot;InvalidChunkSize&quot;),<br>
++=C2=A0 =C2=A0 (&quot;_parse_chunked_body&quot;, &quot;trailer&quot;, 8190=
, &quot;LimitRequestHeaders&quot;),<br>
++])<br>
++def test_line_readers_enforce_bounds(limit, step, chunk_state, fallback, =
error_name):<br>
++=C2=A0 =C2=A0 from gunicorn.asgi import parser as parser_module<br>
++<br>
++=C2=A0 =C2=A0 protocol =3D PythonProtocol(limit_request_line=3Dlimit, lim=
it_request_field_size=3Dlimit)<br>
++=C2=A0 =C2=A0 if chunk_state is not None:<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 protocol._chunk_state =3D chunk_state<br>
++=C2=A0 =C2=A0 # One extra byte may be the first byte of a split separator=
.<br>
++=C2=A0 =C2=A0 protocol._buffer =3D bytearray(b&quot;X&quot; * ((limit or =
fallback) + 1))<br>
++=C2=A0 =C2=A0 read_line =3D getattr(protocol, step)<br>
++=C2=A0 =C2=A0 assert read_line() is False<br>
++<br>
++=C2=A0 =C2=A0 protocol._buffer.extend(b&quot;X&quot;)<br>
++=C2=A0 =C2=A0 with pytest.raises(getattr(parser_module, error_name)):<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 read_line()<br>
++<br>
++<br>
++@pytest.mark.parametrize(&quot;raw_request,error_name&quot;, [<br>
++=C2=A0 =C2=A0 (b&quot;X&quot; * 34, &quot;LimitRequestLine&quot;),<br>
++=C2=A0 =C2=A0 (b&quot;GET / HTTP/1.1\r\nHost: a\r\nX-Long: &quot; + b&quo=
t;X&quot; * 34,<br>
++=C2=A0 =C2=A0 =C2=A0&quot;LimitRequestHeaders&quot;),<br>
++=C2=A0 =C2=A0 (b&quot;POST / HTTP/1.1\r\nHost: a\r\nTransfer-Encoding: ch=
unked\r\n\r\n&quot;<br>
++=C2=A0 =C2=A0 =C2=A0+ b&quot;F&quot; * 34, &quot;InvalidChunkSize&quot;),=
<br>
++=C2=A0 =C2=A0 (b&quot;POST / HTTP/1.1\r\nHost: a\r\nTransfer-Encoding: ch=
unked\r\n\r\n&quot;<br>
++=C2=A0 =C2=A0 =C2=A0b&quot;0\r\nX-Long: &quot; + b&quot;X&quot; * 34, &qu=
ot;LimitRequestHeaders&quot;),<br>
++])<br>
++def test_unterminated_lines_rejected_from_requests(raw_request, error_nam=
e):<br>
++=C2=A0 =C2=A0 from gunicorn.asgi import parser as parser_module<br>
++<br>
++=C2=A0 =C2=A0 parser =3D PythonProtocol(limit_request_line=3D32, limit_re=
quest_field_size=3D32)<br>
++=C2=A0 =C2=A0 with pytest.raises(getattr(parser_module, error_name)):<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 parser.feed(raw_request)<br>
++<br>
++<br>
++class TestUnterminatedLineBounds:<br>
++=C2=A0 =C2=A0 def test_trailer_count(self):<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 parser =3D PythonProtocol(limit_request_field=
s=3D10)<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 parser.feed(b&quot;POST / HTTP/1.1\r\nHost: a=
\r\n&quot;<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 b&q=
uot;Transfer-Encoding: chunked\r\n\r\n0\r\n&quot;)<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 with pytest.raises(LimitRequestHeaders):<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 for _ in range(20):<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 parser.feed(b&quo=
t;X: 1\r\n&quot;)<br>
++<br>
++=C2=A0 =C2=A0 def test_line_split_across_feeds(self):<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;&quot;&quot;A terminator split between =
two reads is still found.&quot;&quot;&quot;<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 done =3D []<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 parser =3D PythonProtocol(on_message_complete=
=3Dlambda: done.append(1))<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 for byte in b&quot;GET / HTTP/1.1\r\nHost: a\=
r\n\r\n&quot;:<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 parser.feed(bytes([byte]))<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 assert done =3D=3D [1]<br>
+-- <br>
+2.35.6<br>
+<br>
diff --git a/meta-python/recipes-devtools/python/<a href=3D"http://python3-=
gunicorn_26.2.0.bb" rel=3D"noreferrer" target=3D"_blank">python3-gunicorn_2=
6.2.0.bb</a> b/meta-python/recipes-devtools/python/<a href=3D"http://python=
3-gunicorn_26.2.0.bb" rel=3D"noreferrer" target=3D"_blank">python3-gunicorn=
_26.2.0.bb</a><br>
index 1ec1c92809..b9c3d52667 100644<br>
--- a/meta-python/recipes-devtools/python/<a href=3D"http://python3-gunicor=
n_26.2.0.bb" rel=3D"noreferrer" target=3D"_blank">python3-gunicorn_26.2.0.b=
b</a><br>
+++ b/meta-python/recipes-devtools/python/<a href=3D"http://python3-gunicor=
n_26.2.0.bb" rel=3D"noreferrer" target=3D"_blank">python3-gunicorn_26.2.0.b=
b</a><br>
@@ -15,6 +15,7 @@ SRC_URI +=3D &quot; \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 file://CVE-2026-134820_p2.patch \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 file://CVE-2026-134820_p3.patch \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 file://CVE-2026-134820_p4.patch \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0file://CVE-2026-134821.patch \<br>
=C2=A0&quot;<br>
<br>
=C2=A0# python-misc for wsgiref<br>
-- <br>
2.35.6<br>
<br>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#134014): <a href=3D"https://lists.openembedded.org/g/op=
enembedded-devel/message/134014" rel=3D"noreferrer" target=3D"_blank">https=
://lists.openembedded.org/g/openembedded-devel/message/134014</a><br>
Mute This Topic: <a href=3D"https://lists.openembedded.org/mt/122587557/361=
9737" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/m=
t/122587557/3619737</a><br>
Group Owner: <a href=3D"mailto:openembedded-devel%2Bowner@lists.openembedde=
d.org" target=3D"_blank">openembedded-devel+owner@lists.openembedded.org</a=
><br>
Unsubscribe: <a href=3D"https://lists.openembedded.org/g/openembedded-devel=
/unsub" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org=
/g/openembedded-devel/unsub</a> [<a href=3D"mailto:ankur.tyagi85@gmail.com"=
 target=3D"_blank">ankur.tyagi85@gmail.com</a>]<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
<br>
</blockquote></div></div>

--000000000000b68aac06622f8793--
