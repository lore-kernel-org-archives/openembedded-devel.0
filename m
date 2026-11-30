Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25527.1796010766760239932
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 29 Nov 2026 19:52:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=kZ+o/6fl;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=WstfF98w;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU0lHcY1240631
	for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 03:52:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rtPU9Atnv+JZXmXJGOLXLB0zDCq5ryr0RyffRviTeGo=; b=kZ+o/6fluPX/JeFu
	zSboetnz51inb1RLV6VXURvLhYOXqwA9DtKg1WfUZX4LWpr7pNFwGT4e8KGoXxp0
	na3rqkUgGaZQEjdwODHPMsFbsE6y/5VYoWS2CWyufIQCNRjV+ETCpsUzBG7nfOiz
	XvAG38Xf5+oGBqbmF7eyNdEPrf40q/FVQXlvlBeBdJw54Enwhj7YZ5aKf3CEv9Xj
	lHhJqVcfxGmcLScGuXJKTVVdz8KMzOyHUxjA4LhccQ5h6gmmAb2pvhzjYKG9HRlv
	pv03f6kumMkzkaTyHe0KxWYF33mb5Kbc60BMYtZPfoMZxZG2UanLgJ1KLfm/q9nE
	TgsyIw==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q1u4gyt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 03:52:45 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-67dcb5f084cso17110054d50.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 19:52:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796010765; cv=none;
        d=google.com; s=arc-20260327;
        b=liUQ80sbh02xlvfalQ58CBo7mBU9vAP6mh6gAafwp0pKn7Dx2s0DD6N3YUjLmrTLcf
         P9efwgHTg0e7OgLL7fqi5y+kLmexH8sdlhJf/WqdHqHBnrJZn33xH/2Vpp0w4EZcD0CU
         uq0gMkCJJU+/MWgkgz8lXwol1LhM5s8eqorl0UenJTDDhdZs+O2OsYcaWUo2GOzmv4Vs
         TYh8HoCw8DlHJnlhM0BTErtefqWswCTGILrTG1IEpQE78c1ilveeKNUz7Maq34Jh2GO9
         xRF3r5R4S3kV6x9HqlLaweaIwFqY0GyQrGEx7uI5mBKnHAq3fBxSLpnwZUOC02SY185c
         mDqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rtPU9Atnv+JZXmXJGOLXLB0zDCq5ryr0RyffRviTeGo=;
        fh=eFhVW1eL9A3oUqtyuL47y2LjnEqOu+fh1vlUmBgMj60=;
        b=VP4mwS+s4dSOKnLZ8pmSjw4dTjGEOTp1Ra+Bsi52az6BWVOZFiRRSKjo0iWIRz3Wc1
         TTvcUXKckn9R8qAO1usfDaBwYSb7O/3QVb7KLZCRnjobxUGYF+aEIopOzJW5pYc78lzD
         rHLhmrYPxM8XmeMLIb4Vw4BbGEOcJ/3DTCNV0ydCWEAyBWHNHedytXjOSi9wbxTKfZzP
         D4VyKTy9rZzA3a8ICDZcXbymjdttVj8hlQDO0trMHfPhOyTqJiYIdnf1BLKnDvBKcPGQ
         jGiWbFJHYZE7ypaaz0fcHD8bG/WtFg/JSL8O7PmA1w7WRvwSCypgxFho+mq+9PGNhdzP
         r1MA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796010765; x=1796615565; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rtPU9Atnv+JZXmXJGOLXLB0zDCq5ryr0RyffRviTeGo=;
        b=WstfF98w9KvwYC11rDUSesVOVDo1Otz7CAYow/QkXlvtPhO8JlOwM89EN+ectKunPN
         0Rp3eaCbGdPmtN1ISWfsRjNyMqjSm1CM/GYKTlUiLPsqvxQMmnkEsqaX+uaT9cm68vlm
         izuNZjsEpnxJ2veamsDBLhXOghuCuv+TCKiMpOPtJuv+sY1Onov2ETrGulgxmH7e6uoI
         CKzo89tY4qNMt60rE9BbZCHIcol7XgFCWK+vJZs1tJuXPhNBM1jgT+M0Fg2hOq5U5iHn
         rowrBYu5CaStevZnXOBaOP1mtE6hU8cW6uGUOK0hA3FAaSauv2b3TApSh52j5P324cZv
         DmDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796010765; x=1796615565;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rtPU9Atnv+JZXmXJGOLXLB0zDCq5ryr0RyffRviTeGo=;
        b=MXf88IvUgQ+CCgxyyDC/+CJp/drmXjRMr/atXjx3B745H+I41r+/1X3yLYj3apg8yA
         MWkenROXpUjM2JUtrBKAzjlHROUzKOXWl6894nkI15/enj7gV8s3RIe5bwt+C9dl3Ex9
         W+mEzYK/qa35H2wsU7ggMLPqE1vzgfcFmAkez1gyXvl79hNJur0rUk2MFDV2CrZ1R6LL
         nwY5uYB7YvGSTV1Qx77NWa4W/aRMaumEb67X4EoTjClAXKpi01DrwhaHny0fejLv6nxs
         B6blGWpZymigp9iMViPPsC0bpHX/i2XRMbVxYE1ack/CRUB0T2KUBFaul/Vuv1CvL5vQ
         cOpQ==
X-Gm-Message-State: APuU4Z/8QXTKWZXyAnIcLBC43vtIN2gNGbfrqRFK/3RyLQuw2qDe4GDQ
	6A8nxPXkejEyJAF755LWVfCPAo4Io+t9GpbqL5t9UGd9qlS+i2mMfSuJ5Ma8BLMu1gT5qPMSzQJ
	0ms3nrWRGE89LSWnMwWTV7Wo+nG3t98/i9OsSlP0LipE5kIQ3Jf1q+s/+0kthi00O8zcNtZPo7P
	WLqIkM39yB8PQdJiDut6emEjbvusJS9rabTBiTVGV76YAZL3fMrk6b3VV5T+k=
X-Gm-Gg: AZFdTZfiwmRXk74zXjipO9Fx2yyuc5z7h64Y9OWMdRiyVqPPy3z5Vn2t3Q868J6pe4q
	afOzSTBjrYZn+DUQp+bpUwXumVdNfZYt5MEK6dwFMWvn1bvcb/fjEY7w177q5SG5AK9YmDQ2ARF
	eQOlzaqx63iacakej/RxlZU6EsF+1Ef9lXwtLTb0gXOzJ/wxa8YFHWVmpkjw==
X-Received: by 2002:a05:690e:14c1:b0:67c:2984:5b64 with SMTP id 956f58d0204a3-67df43f3283mr12982782d50.51.1796010764447;
        Sun, 29 Nov 2026 19:52:44 -0800 (PST)
X-Received: by 2002:a05:690e:14c1:b0:67c:2984:5b64 with SMTP id
 956f58d0204a3-67df43f3283mr12982778d50.51.1796010763833; Sun, 29 Nov 2026
 19:52:43 -0800 (PST)
MIME-Version: 1.0
References: <20261125052345.3120371-1-asparmar@cisco.com> <20261125052345.3120371-2-asparmar@cisco.com>
In-Reply-To: <20261125052345.3120371-2-asparmar@cisco.com>
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:52:32 +0800
X-Gm-Features: Aa3M54rdA0Ci0Bqce81nf3cn9dH3MjcsPjuEKAUZHba3_dAZCw7j0i_71owMFN4
Message-ID: <CA+s=J=z+4K+hKCfq9Nph1gDZ6By_DX5FRxH3zd8ywmJbL4OHVA@mail.gmail.com>
Subject: Re: [oe] [meta-networking][wrynose][PATCH 2/2] python3-scapy: fix CVE-2025-71463
To: asparmar@cisco.com
Cc: openembedded-devel@lists.openembedded.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAxNSBTYWx0ZWRfX31DXg2t1wO4a
 H8/E+7cAAdl4bjDcBUhqatvntTWJsJtwzVSEWZiLCd1sXlOFS6DnUmG3rLvvOoXbYu7lfdR0a0i
 j5weDVW1MHEVYgx31yETrAEsZ7cyVRWsq2pIu7CNc7pefgHqu2Yo++RmOrlX8yo6dKzv1B+dy1s
 TKt9bQxWb2or9iCnTkExuymZo/T8EAK52X+qlABrfHuvQj8+NLVfksd4ZR8y9gtv2SvlJoxYRFk
 dbZyNwl3jumwwtyQfJbWbHEka2VyRlfOf2aHPUHz1VnVWbLfVdk6msOxpEWpFW0PVznYX6Gikvu
 Gvg0FrXb1nrEvfeLoPfAkeqvuZNVq7ExVb/IW/tMX+CQQTPmav8+xniPyN7PuYxdH6BoFRP+86f
 AASqkSG1fdq3cRyV0Z23d+T5RL9KVd82s+qPbU56zLkBf2sxGmSeY560XBFUXNL5dnJM+oHi4Ft
 4TaCntpiqpH5cMlfA+g==
X-Authority-Analysis: v=2.4 cv=Dv3Da2/+ c=1 sm=1 tr=0 ts=6b0cf30d cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=NEAV23lmAAAA:8 a=Q4-j1AaZAAAA:8 a=AUd_NHdVAAAA:8
 a=BX1mj6ErAAAA:8 a=zvf0HzS0AAAA:8 a=entbqR8bAAAA:8 a=0bEyDlMcAAAA:8
 a=qV09NasGAAAA:8 a=EUspDBNiAAAA:8 a=Wx7P1yPvKII64ndoxP0A:9 a=QEXdDO2ut3YA:10
 a=yHXA93iunegOHmWoMUFd:22 a=9H3Qd4_ONW2Ztcrla5EB:22 a=qKmepHqndm8QS9DfC9t3:22
 a=IrxLvE8SOVKnJfTlBOUR:22 a=v-tyT26dI7K65ecbgdgJ:22 a=GlicbclHOgpI_Rq0ze_Y:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAxNSBTYWx0ZWRfX18JErhfpTwZa
 faiNHkKdVBZ2E4NBqIzYADpKE1EitMQ2/er5hQ0GaBqSWRcuEBrderALPo6sieBYH61GLfNa127
 6RN3vNs82wbHg1p//2H/ih2WuUIQ3y8=
X-Proofpoint-GUID: ZP5L3oiUqfsE2u1uKb1QA9I3X7u7dXs1
X-Proofpoint-ORIG-GUID: ZP5L3oiUqfsE2u1uKb1QA9I3X7u7dXs1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 malwarescore=0 adultscore=0 bulkscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300015
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 03:52:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133433

This just removes the 'sessions' feature. I am not sure if this is a
good candidate for stable branch. Users can also choose not to use the
-s option instead?

On Wed, Nov 25, 2026 at 1:24=E2=80=AFPM Ashishkumar Parmar X (asparmar - E
INFOCHIPS PRIVATE LIMITED at Cisco) via openembedded-devel
<asparmar=3Dcisco.com@lists.openembedded.org> wrote:
>
> From: Ashishkumar Parmar <asparmar@cisco.com>
>
> This patch applies the upstream backport for CVE-2025-71463 to the
> current version. The upstream fix merge or commit is referenced in [1],
> and the public CVE advisory is referenced in [2]. The individual
> backported commit links are recorded in the embedded patch headers when
> the fix expands to multiple commits.
>
> This patch also removes stale session persistence examples and obsolete
> man-page limitations. The introduction cleanup is taken from [3].
>
> [1] https://github.com/secdev/scapy/commit/13621d1145b3435e9d03caf2099710=
7a84435c0b
> [2] https://github.com/secdev/scapy/security/advisories/GHSA-cq46-m9x9-j8=
w2
> [3] https://github.com/secdev/scapy/commit/5376fcc86aaba7c516fb4aa19576b0=
3b387d217a
>
> Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
> ---
>  .../python/python3-scapy/CVE-2025-71463.patch | 468 ++++++++++++++++++
>  .../python/python3-scapy_2.6.1.bb             |   1 +
>  2 files changed, 469 insertions(+)
>  create mode 100644 meta-networking/recipes-devtools/python/python3-scapy=
/CVE-2025-71463.patch
>
> diff --git a/meta-networking/recipes-devtools/python/python3-scapy/CVE-20=
25-71463.patch b/meta-networking/recipes-devtools/python/python3-scapy/CVE-=
2025-71463.patch
> new file mode 100644
> index 0000000..e1277c9
> --- /dev/null
> +++ b/meta-networking/recipes-devtools/python/python3-scapy/CVE-2025-7146=
3.patch
> @@ -0,0 +1,468 @@
> +From 8df000ba71082f90902ef8f971b0ca1f881edf17 Mon Sep 17 00:00:00 2001
> +From: Guillaume Valadon <guillaume.valadon@gitguardian.com>
> +Date: Wed, 1 Oct 2025 21:58:56 +0200
> +Subject: [PATCH] Sessions removed
> +
> +CVE: CVE-2025-71463
> +Upstream-Status: Backport [https://github.com/secdev/scapy/commit/13621d=
1145b3435e9d03caf20997107a84435c0b]
> +
> +Backport Changes:
> +- The removed temporary-file test uses the current version's
> +  AppVeyor-specific Windows path assertion instead of the newer upstream
> +  assertion.
> +- Include only the introduction documentation cleanup from upstream
> +  https://github.com/secdev/scapy/commit/5376fcc86aaba7c516fb4aa19576b03=
b387d217a
> +  to remove obsolete session save/reload examples. Its unrelated autorun
> +  and session bookkeeping changes are omitted.
> +- Remove the obsolete session-saving limitation from doc/scapy.1 because
> +  session persistence is removed by this fix.
> +
> +Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
> +---
> + doc/scapy.1                |  12 +--
> + doc/scapy/introduction.rst |  14 +---
> + doc/scapy/usage.rst        |  18 ----
> + scapy/main.py              | 166 ++-----------------------------------
> + test/regression.uts        |  67 +--------------
> + 5 files changed, 11 insertions(+), 266 deletions(-)
> +
> +diff --git a/doc/scapy.1 b/doc/scapy.1
> +index 395871a8..1e8d6d4f 100644
> +--- a/doc/scapy.1
> ++++ b/doc/scapy.1
> +@@ -17,10 +17,7 @@ arping, tcpdump, tshark, p0f, ...
> + .PP
> + \fBScapy\fP uses the Python interpreter as a command board. That means =
that
> + you can use directly Python language (assign variables, use loops,
> +-define functions, etc.) If you give a file a parameter when you run
> +-\fBScapy\fP, your session (variables, functions, instances, ...) will b=
e saved
> +-when you leave the interpreter and restored the next time you launch
> +-\fBScapy\fP.
> ++define functions, etc.)
> + .PP
> + The idea is simple. Those kinds of tools do two things : sending packet=
s
> + and receiving answers. That's what \fBScapy\fP does : you define a set =
of
> +@@ -48,9 +45,6 @@ header-less mode, also reduces verbosity.
> + \fB\-d\fR
> + increase log verbosity. Can be used many times.
> + .TP
> +-\fB\-s\fR FILE
> +-use FILE to save/load session values (variables, functions, instances, =
...)
> +-.TP
> + \fB\-p\fR PRESTART_FILE
> + use PRESTART_FILE instead of $HOME/.config/scapy/prestart.py as pre-sta=
rtup file
> + .TP
> +@@ -194,10 +188,6 @@ Does not give the right source IP for routes that u=
se interface aliases.
> +
> + May miss packets under heavy load. This is a restriction from python it=
self
> +
> +-Session saving is limited by Python ability to marshal objects. As a
> +-consequence, lambda functions and generators can't be saved, which seri=
ously
> +-reduce the usefulness of this feature.
> +-
> + BPF filters don't work on Point-to-point interfaces.
> +
> +
> +diff --git a/doc/scapy/introduction.rst b/doc/scapy/introduction.rst
> +index ab8b97cf..b308755c 100644
> +--- a/doc/scapy/introduction.rst
> ++++ b/doc/scapy/introduction.rst
> +@@ -62,10 +62,9 @@ Interpreting results can help users that don't know w=
hat a port scan is, but it
> + Quick demo
> + =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +-First, we play a bit and create four IP packets at once. Let's see how =
it works. We first instantiate the IP class. Then, we instantiate it again =
and we provide a destination that is worth four IP addresses (/30 gives the=
 netmask). Using a Python idiom, we develop this implicit packet in a set o=
f explicit packets. Then, we quit the interpreter. As we provided a session=
 file, the variables we were working on are saved, then reloaded::
> ++First, we play a bit and create four IP packets at once. Let's see how =
it works. We first instantiate the IP class. Then, we instantiate it again =
and we provide a destination that is worth four IP addresses (/30 gives the=
 netmask). Using a Python idiom, we develop this implicit packet in a set o=
f explicit packets::
> +
> +-    # ./run_scapy -s mysession
> +-    New session [mysession]
> ++    # ./run_scapy
> +     Welcome to Scapy (2.4.0)
> +     >>> IP()
> +     <IP |>
> +@@ -76,15 +75,6 @@ First, we play a bit and create four IP packets at on=
ce. Let's see how it works.
> +     >>> [p for p in ip]
> +     [<IP dst=3D207.171.175.28 |>, <IP dst=3D207.171.175.29 |>,
> +      <IP dst=3D207.171.175.30 |>, <IP dst=3D207.171.175.31 |>]
> +-    >>> ^D
> +-
> +-::
> +-
> +-    # ./run_scapy -s mysession
> +-    Using session [mysession]
> +-    Welcome to Scapy (2.4.0)
> +-    >>> ip
> +-    <IP dst=3D<Net www.target.com/30> |>
> +
> + Now, let's manipulate some packets::
> +
> +diff --git a/doc/scapy/usage.rst b/doc/scapy/usage.rst
> +index a32792db..990aa5f4 100644
> +--- a/doc/scapy/usage.rst
> ++++ b/doc/scapy/usage.rst
> +@@ -1019,24 +1019,6 @@ The output above can be reimported back into Scap=
y using ``import_object()``::
> +     \x0b\x0c\r\x0e\x0f\x10\x11\x12\x13\x14\x15\x16\x17\x18\x19\x1a\x1b\=
x1c\x1d\x1e\x1f
> +     !"#$%&\'()*+,-./01234567' |>>>>
> +
> +-Sessions
> +-^^^^^^^^
> +-
> +-At last Scapy is capable of saving all session variables using the ``sa=
ve_session()`` function:
> +-
> +->>> dir()
> +-['__builtins__', 'conf', 'new_pkt', 'pkt', 'pkt_export', 'pkt_hex', 'pk=
t_raw', 'pkts']
> +->>> save_session("session.scapy")
> +-
> +-Next time you start Scapy you can load the previous saved session using=
 the ``load_session()`` command::
> +-
> +-    >>> dir()
> +-    ['__builtins__', 'conf']
> +-    >>> load_session("session.scapy")
> +-    >>> dir()
> +-    ['__builtins__', 'conf', 'new_pkt', 'pkt', 'pkt_export', 'pkt_hex',=
 'pkt_raw', 'pkts']
> +-
> +-
> + Making tables
> + -------------
> +
> +diff --git a/scapy/main.py b/scapy/main.py
> +index c5ad0c74..c7ef726b 100644
> +--- a/scapy/main.py
> ++++ b/scapy/main.py
> +@@ -14,14 +14,11 @@ import sys
> + import os
> + import getopt
> + import code
> +-import gzip
> + import glob
> + import importlib
> + import io
> + from itertools import zip_longest
> + import logging
> +-import pickle
> +-import types
> + import warnings
> + from random import choice
> +
> +@@ -230,7 +227,7 @@ conf.color_theme =3D DefaultTheme()
> + def _usage():
> +     # type: () -> None
> +     print(
> +-        "Usage: scapy.py [-s sessionfile] [-c new_startup_file] "
> ++        "Usage: scapy.py [-c new_startup_file] "
> +         "[-p new_prestart_file] [-C] [-P] [-H]\n"
> +         "Args:\n"
> +         "\t-H: header-less start\n"
> +@@ -439,116 +436,8 @@ def _scapy_exts():
> +     return res
> +
> +
> +-def save_session(fname=3D"", session=3DNone, pickleProto=3D-1):
> +-    # type: (str, Optional[Dict[str, Any]], int) -> None
> +-    """Save current Scapy session to the file specified in the fname ar=
g.
> +-
> +-    params:
> +-     - fname: file to save the scapy session in
> +-     - session: scapy session to use. If None, the console one will be =
used
> +-     - pickleProto: pickle proto version (default: -1 =3D latest)"""
> +-    from scapy import utils
> +-    from scapy.config import conf, ConfClass
> +-    if not fname:
> +-        fname =3D conf.session
> +-        if not fname:
> +-            conf.session =3D fname =3D utils.get_temp_file(keep=3DTrue)
> +-    log_interactive.info("Saving session into [%s]", fname)
> +-
> +-    if not session:
> +-        if conf.interactive_shell in ["ipython", "ptipython"]:
> +-            from IPython import get_ipython
> +-            session =3D get_ipython().user_ns
> +-        else:
> +-            session =3D builtins.__dict__["scapy_session"]
> +-
> +-    if not session:
> +-        log_interactive.error("No session found ?!")
> +-        return
> +-
> +-    ignore =3D session.get("_scpybuiltins", [])
> +-    hard_ignore =3D ["scapy_session", "In", "Out", "open"]
> +-    to_be_saved =3D session.copy()
> +-
> +-    for k in list(to_be_saved):
> +-        i =3D to_be_saved[k]
> +-        if k[0] =3D=3D "_":
> +-            del to_be_saved[k]
> +-        elif hasattr(i, "__module__") and i.__module__.startswith("IPyt=
hon"):
> +-            del to_be_saved[k]
> +-        elif isinstance(i, ConfClass):
> +-            del to_be_saved[k]
> +-        elif k in ignore or k in hard_ignore:
> +-            del to_be_saved[k]
> +-        elif isinstance(i, (type, types.ModuleType, types.FunctionType)=
):
> +-            if k[0] !=3D "_":
> +-                log_interactive.warning("[%s] (%s) can't be saved.", k,=
 type(i))
> +-            del to_be_saved[k]
> +-        else:
> +-            try:
> +-                pickle.dumps(i)
> +-            except Exception:
> +-                log_interactive.warning("[%s] (%s) can't be saved.", k,=
 type(i))
> +-
> +-    try:
> +-        os.rename(fname, fname + ".bak")
> +-    except OSError:
> +-        pass
> +-
> +-    f =3D gzip.open(fname, "wb")
> +-    pickle.dump(to_be_saved, f, pickleProto)
> +-    f.close()
> +-
> +-
> +-def load_session(fname=3DNone):
> +-    # type: (Optional[Union[str, None]]) -> None
> +-    """Load current Scapy session from the file specified in the fname =
arg.
> +-    This will erase any existing session.
> +-
> +-    params:
> +-     - fname: file to load the scapy session from"""
> +-    from scapy.config import conf
> +-    if fname is None:
> +-        fname =3D conf.session
> +-    try:
> +-        s =3D pickle.load(gzip.open(fname, "rb"))
> +-    except IOError:
> +-        try:
> +-            s =3D pickle.load(open(fname, "rb"))
> +-        except IOError:
> +-            # Raise "No such file exception"
> +-            raise
> +-
> +-    scapy_session =3D builtins.__dict__["scapy_session"]
> +-    s.update({k: scapy_session[k] for k in scapy_session["_scpybuiltins=
"]})
> +-    scapy_session.clear()
> +-    scapy_session.update(s)
> +-    update_ipython_session(scapy_session)
> +-
> +-    log_loading.info("Loaded session [%s]", fname)
> +-
> +-
> +-def update_session(fname=3DNone):
> +-    # type: (Optional[Union[str, None]]) -> None
> +-    """Update current Scapy session from the file specified in the fnam=
e arg.
> +-
> +-    params:
> +-     - fname: file to load the scapy session from"""
> +-    from scapy.config import conf
> +-    if fname is None:
> +-        fname =3D conf.session
> +-    try:
> +-        s =3D pickle.load(gzip.open(fname, "rb"))
> +-    except IOError:
> +-        s =3D pickle.load(open(fname, "rb"))
> +-    scapy_session =3D builtins.__dict__["scapy_session"]
> +-    scapy_session.update(s)
> +-    update_ipython_session(scapy_session)
> +-
> +-
> + @overload
> +-def init_session(session_name,  # type: Optional[Union[str, None]]
> +-                 mydict,  # type: Optional[Union[Dict[str, Any], None]]
> ++def init_session(mydict,  # type: Optional[Union[Dict[str, Any], None]]
> +                  ret,  # type: Literal[True]
> +                  ):
> +     # type: (...) -> Dict[str, Any]
> +@@ -556,21 +445,18 @@ def init_session(session_name,  # type: Optional[U=
nion[str, None]]
> +
> +
> + @overload
> +-def init_session(session_name,  # type: Optional[Union[str, None]]
> +-                 mydict=3DNone,  # type: Optional[Union[Dict[str, Any],=
 None]]
> ++def init_session(mydict=3DNone,  # type: Optional[Union[Dict[str, Any],=
 None]]
> +                  ret=3DFalse,  # type: Literal[False]
> +                  ):
> +     # type: (...) -> None
> +     pass
> +
> +
> +-def init_session(session_name,  # type: Optional[Union[str, None]]
> +-                 mydict=3DNone,  # type: Optional[Union[Dict[str, Any],=
 None]]
> ++def init_session(mydict=3DNone,  # type: Optional[Union[Dict[str, Any],=
 None]]
> +                  ret=3DFalse,  # type: bool
> +                  ):
> +     # type: (...) -> Union[Dict[str, Any], None]
> +     from scapy.config import conf
> +-    SESSION =3D {}  # type: Optional[Dict[str, Any]]
> +
> +     # Load Scapy
> +     scapy_builtins =3D _scapy_builtins()
> +@@ -578,39 +464,7 @@ def init_session(session_name,  # type: Optional[Un=
ion[str, None]]
> +     # Load exts
> +     scapy_builtins.update(_scapy_exts())
> +
> +-    if session_name:
> +-        try:
> +-            os.stat(session_name)
> +-        except OSError:
> +-            log_loading.info("New session [%s]", session_name)
> +-        else:
> +-            try:
> +-                try:
> +-                    SESSION =3D pickle.load(gzip.open(session_name, "rb=
"))
> +-                except IOError:
> +-                    SESSION =3D pickle.load(open(session_name, "rb"))
> +-                log_loading.info("Using existing session [%s]", session=
_name)
> +-            except ValueError:
> +-                msg =3D "Error opening Python3 pickled session on Pytho=
n2 [%s]"
> +-                log_loading.error(msg, session_name)
> +-            except EOFError:
> +-                log_loading.error("Error opening session [%s]", session=
_name)
> +-            except AttributeError:
> +-                log_loading.error("Error opening session [%s]. "
> +-                                  "Attribute missing", session_name)
> +-
> +-        if SESSION:
> +-            if "conf" in SESSION:
> +-                conf.configure(SESSION["conf"])
> +-                conf.session =3D session_name
> +-                SESSION["conf"] =3D conf
> +-            else:
> +-                conf.session =3D session_name
> +-        else:
> +-            conf.session =3D session_name
> +-            SESSION =3D {"conf": conf}
> +-    else:
> +-        SESSION =3D {"conf": conf}
> ++    SESSION =3D {"conf": conf}  # type: Dict[str, Any]
> +
> +     SESSION.update(scapy_builtins)
> +     SESSION["_scpybuiltins"] =3D scapy_builtins.keys()
> +@@ -623,6 +477,7 @@ def init_session(session_name,  # type: Optional[Uni=
on[str, None]]
> +         return SESSION
> +     return None
> +
> ++
> + ################
> + #     Main     #
> + ################
> +@@ -751,8 +606,6 @@ def interact(mydict=3DNone, argv=3DNone, mybanner=3D=
None, loglevel=3Dlogging.INFO):
> +     STARTUP_FILE =3D DEFAULT_STARTUP_FILE
> +     PRESTART_FILE =3D DEFAULT_PRESTART_FILE
> +
> +-    session_name =3D None
> +-
> +     if argv is None:
> +         argv =3D sys.argv
> +
> +@@ -765,8 +618,6 @@ def interact(mydict=3DNone, argv=3DNone, mybanner=3D=
None, loglevel=3Dlogging.INFO):
> +                 conf.fancy_banner =3D False
> +                 conf.verb =3D 1
> +                 conf.logLevel =3D logging.WARNING
> +-            elif opt =3D=3D "-s":
> +-                session_name =3D param
> +             elif opt =3D=3D "-c":
> +                 STARTUP_FILE =3D param
> +             elif opt =3D=3D "-C":
> +@@ -798,7 +649,7 @@ def interact(mydict=3DNone, argv=3DNone, mybanner=3D=
None, loglevel=3Dlogging.INFO):
> +             default=3DDEFAULT_PRESTART,
> +         )
> +
> +-    SESSION =3D init_session(session_name, mydict=3Dmydict, ret=3DTrue)
> ++    SESSION =3D init_session(mydict=3Dmydict, ret=3DTrue)
> +
> +     if STARTUP_FILE:
> +         _read_config_file(
> +@@ -1018,9 +869,6 @@ def interact(mydict=3DNone, argv=3DNone, mybanner=
=3DNone, loglevel=3Dlogging.INFO):
> +     else:
> +         raise ValueError("Invalid conf.interactive_shell")
> +
> +-    if conf.session:
> +-        save_session(conf.session, SESSION)
> +-
> +
> + if __name__ =3D=3D "__main__":
> +     interact()
> +diff --git a/test/regression.uts b/test/regression.uts
> +index 67cd2870..ea01eb2d 100644
> +--- a/test/regression.uts
> ++++ b/test/regression.uts
> +@@ -622,72 +622,6 @@ try:
> + except SystemExit:
> +     assert True
> +
> +-=3D Session test
> +-
> +-import builtins
> +-
> +-# This is automatic when using the console
> +-def get_var(var):
> +-    return builtins.__dict__["scapy_session"][var]
> +-
> +-def set_var(var, value):
> +-    builtins.__dict__["scapy_session"][var] =3D value
> +-
> +-def del_var(var):
> +-    del builtins.__dict__["scapy_session"][var]
> +-
> +-init_session(None, {"init_value": 123})
> +-set_var("test_value", "8.8.8.8") # test_value =3D "8.8.8.8"
> +-save_session()
> +-del_var("test_value")
> +-load_session()
> +-update_session()
> +-assert get_var("test_value") =3D=3D "8.8.8.8" #test_value =3D=3D "8.8.8=
.8"
> +-assert get_var("init_value") =3D=3D 123
> +-
> +-=3D Session test with fname
> +-
> +-session_name =3D tempfile.mktemp()
> +-init_session(session_name)
> +-set_var("test_value", IP(dst=3D"192.168.0.1")) # test_value =3D IP(dst=
=3D"192.168.0.1")
> +-save_session(fname=3D"%s.dat" % session_name)
> +-del_var("test_value")
> +-
> +-set_var("z", True) #z =3D True
> +-load_session(fname=3D"%s.dat" % session_name)
> +-try:
> +-    get_var("z")
> +-    assert False
> +-except:
> +-    pass
> +-
> +-set_var("z", False) #z =3D False
> +-update_session(fname=3D"%s.dat" % session_name)
> +-assert get_var("test_value").dst =3D=3D "192.168.0.1" #test_value.dst =
=3D=3D "192.168.0.1"
> +-assert not get_var("z")
> +-
> +-=3D Clear session files
> +-
> +-os.remove("%s.dat" % session_name)
> +-
> +-=3D Test temporary file creation
> +-~ ci_only
> +-
> +-scapy_delete_temp_files()
> +-
> +-tmpfile =3D get_temp_file(autoext=3D".ut")
> +-tmpfile
> +-if WINDOWS:
> +-    assert "scapy" in tmpfile and tmpfile.lower().startswith('c:\\users=
\\appveyor\\appdata\\local\\temp')
> +-else:
> +-    import platform
> +-    BYPASS_TMP =3D platform.python_implementation().lower() =3D=3D "pyp=
y" or DARWIN
> +-    assert "scapy" in tmpfile and (BYPASS_TMP =3D=3D True or "/tmp/" in=
 tmpfile)
> +-
> +-assert conf.temp_files[0].endswith(".ut")
> +-scapy_delete_temp_files()
> +-assert len(conf.temp_files) =3D=3D 0
> +-
> + =3D Emulate interact()
> + ~ interact
> +
> +@@ -2186,6 +2120,7 @@ p.show()
> +
> + =3D Variable creations
> + from io import BytesIO
> ++import base64
> + pcapfile =3D BytesIO(b'\xd4\xc3\xb2\xa1\x02\x00\x04\x00\x00\x00\x00\x00=
\x00\x00\x00\x00\xff\xff\x00\x00e\x00\x00\x00\xcf\xc5\xacVo*\n\x00(\x00\x00=
\x00(\x00\x00\x00E\x00\x00(\x00\x01\x00\x00@\x06|\xcd\x7f\x00\x00\x01\x7f\x=
00\x00\x01\x00\x14\x00P\x00\x00\x00\x00\x00\x00\x00\x00P\x02 \x00\x91|\x00\=
x00\xcf\xc5\xacV_-\n\x00\x1c\x00\x00\x00\x1c\x00\x00\x00E\x00\x00\x1c\x00\x=
01\x00\x00@\x11|\xce\x7f\x00\x00\x01\x7f\x00\x00\x01\x005\x005\x00\x08\x01r=
\xcf\xc5\xacV\xf90\n\x00\x1c\x00\x00\x00\x1c\x00\x00\x00E\x00\x00\x1c\x00\x=
01\x00\x00@\x01|\xde\x7f\x00\x00\x01\x7f\x00\x00\x01\x08\x00\xf7\xff\x00\x0=
0\x00\x00')
> + pcapngfile =3D BytesIO(b'\n\r\r\n\\\x00\x00\x00M<+\x1a\x01\x00\x00\x00\=
xff\xff\xff\xff\xff\xff\xff\xff\x01\x00,\x00File created by merging: \nFile=
1: test.pcap \n\x04\x00\x08\x00mergecap\x00\x00\x00\x00\\\x00\x00\x00\x01\x=
00\x00\x00\\\x00\x00\x00e\x00\x00\x00\xff\xff\x00\x00\x02\x006\x00Unknown/n=
ot available in original file format(libpcap)\x00\x00\t\x00\x01\x00\x06\x00=
\x00\x00\x00\x00\x00\x00\\\x00\x00\x00\x06\x00\x00\x00H\x00\x00\x00\x00\x00=
\x00\x00\x8d*\x05\x00/\xfc[\xcd(\x00\x00\x00(\x00\x00\x00E\x00\x00(\x00\x01=
\x00\x00@\x06|\xcd\x7f\x00\x00\x01\x7f\x00\x00\x01\x00\x14\x00P\x00\x00\x00=
\x00\x00\x00\x00\x00P\x02 \x00\x91|\x00\x00H\x00\x00\x00\x06\x00\x00\x00<\x=
00\x00\x00\x00\x00\x00\x00\x8d*\x05\x00\x1f\xff[\xcd\x1c\x00\x00\x00\x1c\x0=
0\x00\x00E\x00\x00\x1c\x00\x01\x00\x00@\x11|\xce\x7f\x00\x00\x01\x7f\x00\x0=
0\x01\x005\x005\x00\x08\x01r<\x00\x00\x00\x06\x00\x00\x00<\x00\x00\x00\x00\=
x00\x00\x00\x8d*\x05\x00\xb9\x02\\\xcd\x1c\x00\x00\x00\x1c\x00\x00\x00E\x00=
\x00\x1c\x00\x01\x00\x00@\x01|\xde\x7f\x00\x00\x01\x7f\x00\x00\x01\x08\x00\=
xf7\xff\x00\x00\x00\x00<\x00\x00\x00')
> + pcapnanofile =3D BytesIO(b"M<\xb2\xa1\x02\x00\x04\x00\x00\x00\x00\x00\x=
00\x00\x00\x00\xff\xff\x00\x00e\x00\x00\x00\xcf\xc5\xacV\xc9\xc1\xb5'(\x00\=
x00\x00(\x00\x00\x00E\x00\x00(\x00\x01\x00\x00@\x06|\xcd\x7f\x00\x00\x01\x7=
f\x00\x00\x01\x00\x14\x00P\x00\x00\x00\x00\x00\x00\x00\x00P\x02 \x00\x91|\x=
00\x00\xcf\xc5\xacV-;\xc1'\x1c\x00\x00\x00\x1c\x00\x00\x00E\x00\x00\x1c\x00=
\x01\x00\x00@\x11|\xce\x7f\x00\x00\x01\x7f\x00\x00\x01\x005\x005\x00\x08\x0=
1r\xcf\xc5\xacV\x9aL\xcf'\x1c\x00\x00\x00\x1c\x00\x00\x00E\x00\x00\x1c\x00\=
x01\x00\x00@\x01|\xde\x7f\x00\x00\x01\x7f\x00\x00\x01\x08\x00\xf7\xff\x00\x=
00\x00\x00")
> diff --git a/meta-networking/recipes-devtools/python/python3-scapy_2.6.1.=
bb b/meta-networking/recipes-devtools/python/python3-scapy_2.6.1.bb
> index 8dcca1f..8cc4002 100644
> --- a/meta-networking/recipes-devtools/python/python3-scapy_2.6.1.bb
> +++ b/meta-networking/recipes-devtools/python/python3-scapy_2.6.1.bb
> @@ -20,6 +20,7 @@ SRCREV =3D "8e08cbf759de6709a5b4af6bea3655d293129bb4"
>  SRC_URI =3D "git://github.com/secdev/scapy.git;branch=3Dmaster;protocol=
=3Dhttps;tag=3Dv${PV} \
>             file://0001-python3-scapy-skip-ICMP-regression-tests-in-ptest=
.patch \
>             file://CVE-2026-128237_CVE-2026-128238.patch \
> +           file://CVE-2025-71463.patch \
>             file://run-ptest"
>
>  UPSTREAM_CHECK_COMMITS =3D "1"
> --
> 2.35.6
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#132986): https://lists.openembedded.org/g/openembedde=
d-devel/message/132986
> Mute This Topic: https://lists.openembedded.org/mt/122441426/3616702
> Group Owner: openembedded-devel+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-devel/unsub [a=
nuj.mittal@oss.qualcomm.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
