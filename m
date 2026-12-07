Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10510.1796623462307538819
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 06 Dec 2026 22:04:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=DRf8u0RM;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=JRNBpAD3;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746MD53400273
	for <openembedded-devel@lists.openembedded.org>; Mon, 7 Dec 2026 06:04:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vrFeS4GGXOWtSpq6X5PUfFvNR38/v97/rcIp8ZeETRk=; b=DRf8u0RMpqM+7fYK
	l1e0ADC8Bbx6MSFaIB7zSIeCBtLbn1OzhZvQ11PnmZBZzFEjFhUoa4RxX6XJWe5V
	oJA6WUc5KImAFhOQcOwPka7aDnGK+UUvzfqOdwAC8LlVVp3lDTxL4+TthS0Gq5L2
	htT5wNMhvqFTJbvL0Hh0cY1LJNZCSyJZ8rVW5LmNKc3aETkO4/zVI8Nehqh7XF7/
	ZKxyBrxpIqo7Q4lXPCVcl0K5Lu+h91CXkjF+2QyImnYO+bqLh9yzIW2bodtyKzb5
	zZa6Cv8rxNaW7P81x5LnE8np5/fcILQwVqTzlQcQ/H2QYPSPEeZkc8Sqdqyd+jZ/
	FYaqzg==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjh5ukg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 06:04:21 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b0bf2140b7so46301357b3.3
        for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 22:04:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796623460; cv=none;
        d=google.com; s=arc-20260327;
        b=gAeyEQZNXgsvVLwjLuDG7EPHX1qwi18nyZqTlDB1KVlbC1V+hXFOm30cV6jSesDkiU
         y6FEI++AWcAn+6Kb6FjMVZOaaiKYy11Mj5G1KgWJQOHWIEDQC+oagUGESg1nYMy/79Fb
         /Og0I40jMgI1tBBlHN6IK1x6S6roFWSaEyYsUvu9ipTK7aimm2zxnCAgQQUARxEOdIb/
         2t5dp2hunnwbEds70MDR8fEsHak1qejGYjOVBk7M54kxW5fa2HsssUWl8VdIZDbnjnwd
         EPS1WY+moJQujLg+xtngJg0AivVwogrobGab3fB9Ci8cfD972GZ9mR9MHQEfG50Em+Vs
         V0Cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vrFeS4GGXOWtSpq6X5PUfFvNR38/v97/rcIp8ZeETRk=;
        fh=3L+f5Jby9JuCj0GaFfu8Sw1mouDsennGoBY0C/szd8g=;
        b=OnrBwVQ5nUQ8515UNJbiBgoGFFU2z/0q+R8VAQ/c3kgHNq8sW8NtJhtAdCVTEBSUVk
         V2dDZ+s4iw/B5dgsaeCn9G6t4cPEeV/b+wB2n2umkO3EIM5WuStisYiUmHKFssPTuqBR
         4f9X7nE0sBIcOXPnYVj2ya972bMwUp3TEln0ltyKpezZdOr7NGVz6u/aBeWGFur+I8EE
         dooteO9DPnciQOMoeqnokgO6zZNR2ATjMhhL5V0VSyId2Pt5QK+O2BTrOW16ZpEYCJ2F
         RD0/X7HdbwZZoe/G4gwV86GpWYcGEXo0L5GtbXZgDt0a8beSWKSD/dcNRUt+ncKdmZ4P
         HdSw==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796623460; x=1797228260; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vrFeS4GGXOWtSpq6X5PUfFvNR38/v97/rcIp8ZeETRk=;
        b=JRNBpAD3WwVl7LFOsHWyz08kpfpfcHBzaXGk5EbHxTaiS86MRi0M1vEroR41UQJ43Z
         KIVQlvvYExWuU0EoOsDD56cwZNv3j0kmeWlhXDcHmUk1iSPNM6luxBDtB5aTfzg6h2HW
         cxYlJSA3Gut45/DWpj+hA2L43BGKvlL/TsE8FyNwsXXon6DTzk+vbOeFRlCY5xuwHNZD
         HFYPev6S3JDZXaOyYq1LfKY+Z7NK1YNYC0cy0rFISTXCSuICm27GK2b50cu7aIoMR37Z
         OxyAiqK67+bzdLC1huBjDR+bSEgwpuKnSxA+yBV0EqH1r4IUlsHqw4DxSqBtMKGCm8eF
         ozKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796623460; x=1797228260;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vrFeS4GGXOWtSpq6X5PUfFvNR38/v97/rcIp8ZeETRk=;
        b=NxwWEYEVPze0+bbrnKKbvFghV8bDxYRjgAva/eENNUlvy4TNnTxfsj0Jngl5qDA8Yg
         hH7D9caUKCVcundti+PPtUUX7KehRdgY9fXtMUdVWzkxYe2w0czfU5fVzrAq4OiRj5mQ
         asRJrXw9Uftm9nBb/8N9uhUFmOUQ1XQkzD+w+xwcOkgT8ETPVC5NHzrF/e2O3ChSCO0l
         JgTYANyvtx1GLu3Tby3vNLwy1+icTUyTjFt9+fA4PfkPj/WU661qr6q23GvGCe8LVjfK
         DVMWNIp+HKS5F/soeHs5Mox24C3GKKSXyQk0DCVbbGlkSs3uTavwbD/iADuR80csXski
         VRyw==
X-Gm-Message-State: AB4q+uEwRehIGALp/M+lQPv6Axo/KlMDmJOtsG50qivKVHEtljkOWTZc
	BcIkNX2EI4TL9bAaeFpeTbmJnkxAnZUuGjTJgChyRiVDajn1XnmVO5Lfz6VZN5Xs5m1dhn1zrua
	Uyg8axzQzUkq9eLmxaYgR848poG7hIRnrktVpjf0eW9TIexoYjkCdWwmHahStRO1wyxeAe6ZhPY
	YWShG+jGkvsYKvcpLyv01SqqlZYKS5DxDmnu7GQ2i5RA6FPKRIGalcKyxlSfM=
X-Gm-Gg: AZFdTZf6bJTLL9C/UB7MqZaCID4urGfc11f6yS++6nKyNbfkROSho8E+MYTR1yoJ2Oo
	rH1cqxU1BJQJnMbWefjJU8aKfs0bIlDQ9I2BQUHwYJK6pNq6eX3iPXLHxa2yKSwQdxdc+QMG6nF
	EryFhy0ljJ1fR3VQHtprUEehVe+5NM5RpiUeKRm76pBa1cknI8gy90VFnZRg==
X-Received: by 2002:a05:690e:128d:b0:67c:ba1:b6ab with SMTP id 956f58d0204a3-67f6a3c32d4mr5507065d50.12.1796623460040;
        Sun, 06 Dec 2026 22:04:20 -0800 (PST)
X-Received: by 2002:a05:690e:128d:b0:67c:ba1:b6ab with SMTP id
 956f58d0204a3-67f6a3c32d4mr5507058d50.12.1796623459433; Sun, 06 Dec 2026
 22:04:19 -0800 (PST)
MIME-Version: 1.0
References: <20261126045850.28407-1-hprajapati@mvista.com>
In-Reply-To: <20261126045850.28407-1-hprajapati@mvista.com>
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 14:04:08 +0800
X-Gm-Features: Aa3M54rG-iUmOmEIGO8Amnzuo1_H151xGJ3DKCzII5ce_3h9XIVAYR7NxeUw3aE
Message-ID: <CA+s=J=yMG06G7rYTg2zgObeAbBEjkVSj3gZpAjyb_2=BLu7zsg@mail.gmail.com>
Subject: Re: [oe] [meta-python][scarthgap][PATCH 1/2] python3-pillow: Fix
 CVE-2026-54059 CVE-2026-54060 CVE-2026-55379
To: hprajapati@mvista.com
Cc: openembedded-devel@lists.openembedded.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMyBTYWx0ZWRfXzEMTJVqWI6bz
 jRJgnizvOLFB++JdxIv1V/KwgQFRvGpHp2e16OLRL6NI8Wxf7jr9d5E+n0/HXIDA4uHTNZ1paG7
 uUL/ivSkqQflV8qdmDDjmmiSPAnqLpiyPusdJWxVabuf6C5r/KzGSpSKaVLuwNJT9/jcpcc2ndS
 O+yU97wMpQhIkmlGv2cqu21WyNumupI7ZnlxIjyHPX2mrItoNwGLD6l4GeKAqlbivAu3eGVkTbW
 p0jvlScGZaHYBe72ESkyCn+ypS8Om76qFl/AjekcE4xvFE+XLcLFNeFkM5g46MipFu+JWg4e/0R
 16Q7cg8eJW/Mcz3FQ5ALN3YwPrI0AQ6f7yWj71tFDOFaKUXX88dlDjeNXwm1kttT11NdY5z1FGP
 Wnynmi8ow8Wvt+ppQpVrKDtpeeacJp+6Cz6W3w4uq0KJ9td3LQhQMmUfpeaeZFF/ztaY/m6hlh2
 LqfvPcyubJPoRjrbXIQ==
X-Authority-Analysis: v=2.4 cv=NYpzRGD4 c=1 sm=1 tr=0 ts=6b164c65 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=NEAV23lmAAAA:8 a=PYnjg3YJAAAA:8 a=xNf9USuDAAAA:8
 a=Q4-j1AaZAAAA:8 a=fk1lIlRQAAAA:8 a=EUspDBNiAAAA:8 a=xPEYHSXTRpCxTlnOh1IA:9
 a=QEXdDO2ut3YA:10 a=kLokIza1BN8a-hAJ3hfR:22 a=9H3Qd4_ONW2Ztcrla5EB:22
 a=U75ogvRika4pmaD_UPO0:22
X-Proofpoint-ORIG-GUID: 7Lzg4EFiWIFo77bf5W4k_USE2ga1O7Fm
X-Proofpoint-GUID: 7Lzg4EFiWIFo77bf5W4k_USE2ga1O7Fm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMyBTYWx0ZWRfXzh9iGeZzpCCw
 cJP2Bp6CSi9k9VDMeKbfp8X00GR7oCmei3md6EVcXUL8GH5R+mNUd4fP2LWrqC/zyOF4RzEM420
 25umcULxOO7k3OTnfUV4J79Ok7gin5g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 adultscore=0 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070013
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 06:04:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134163

On Thu, Nov 26, 2026 at 12:59=E2=80=AFPM Hitendra Prajapati via
openembedded-devel <hprajapati=3Dmvista.com@lists.openembedded.org>
wrote:
>
> This patch applies the upstream fix as referenced in [2], [3]
> and [4], using the commit shown in [1].
>
> [1] https://github.com/python-pillow/Pillow/commit/0a263e6264aa5399988d9a=
cd3bbfbca2ca3ec77d
> [2] https://nvd.nist.gov/vuln/detail/cve-2026-54059
> [3] https://nvd.nist.gov/vuln/detail/CVE-2026-54060
> [4] https://nvd.nist.gov/vuln/detail/cve-2026-55379
>
> Signed-off-by: Hitendra Prajapati <hprajapati@mvista.com>
> ---
>  ...-54059-CVE-2026-54060-CVE-2026-55379.patch | 169 ++++++++++++++++++
>  .../python/python3-pillow_10.3.0.bb           |   1 +
>  2 files changed, 170 insertions(+)
>  create mode 100644 meta-python/recipes-devtools/python/python3-pillow/CV=
E-2026-54059-CVE-2026-54060-CVE-2026-55379.patch
>
> diff --git a/meta-python/recipes-devtools/python/python3-pillow/CVE-2026-=
54059-CVE-2026-54060-CVE-2026-55379.patch b/meta-python/recipes-devtools/py=
thon/python3-pillow/CVE-2026-54059-CVE-2026-54060-CVE-2026-55379.patch
> new file mode 100644
> index 0000000000..d1575afac4
> --- /dev/null
> +++ b/meta-python/recipes-devtools/python/python3-pillow/CVE-2026-54059-C=
VE-2026-54060-CVE-2026-55379.patch
> @@ -0,0 +1,169 @@
> +From 7d525ae2ccf9109079f6f640ad88c8cb117853d9 Mon Sep 17 00:00:00 2001
> +From: Andrew Murray <3112309+radarhere@users.noreply.github.com>
> +Date: Tue, 23 Jun 2026 11:41:22 +1000
> +Subject: [PATCH] Add decompression bomb checks to FontFile classes (#971=
1)
> +
> +Backport Changes:
> +- scarthgap 10.3.0 handles standard and jumbo PCF metrics in separate lo=
ops,
> +  so the decompression-bomb check is added at both call sites in
> +  src/PIL/PcfFontFile.py file, upstream=E2=80=99s shared append helper n=
eeds only
> +  one check.
> +
> +Ref: https://security-tracker.debian.org/tracker/CVE-2026-54059
> +
> +(cherry picked from commit 0a263e6264aa5399988d9acd3bbfbca2ca3ec77d)
> +
> +CVE: CVE-2026-54059 CVE-2026-54060 CVE-2026-55379
> +Upstream-Status: Backport [https://github.com/python-pillow/Pillow/commi=
t/0a263e6264aa5399988d9acd3bbfbca2ca3ec77d]
> +Signed-off-by: Hitendra Prajapati <hprajapati@mvista.com>
> +---
> + Tests/test_font_bdf.py | 10 +++++++++-
> + Tests/test_font_pcf.py | 21 ++++++++++++++++++++-
> + Tests/test_fontfile.py |  7 +++++++
> + src/PIL/BdfFontFile.py |  1 +
> + src/PIL/FontFile.py    |  3 ++-
> + src/PIL/PcfFontFile.py |  2 ++
> + 6 files changed, 41 insertions(+), 3 deletions(-)
> +
> +diff --git a/Tests/test_font_bdf.py b/Tests/test_font_bdf.py
> +index 136070f9e..14e01f301 100644
> +--- a/Tests/test_font_bdf.py
> ++++ b/Tests/test_font_bdf.py
> +@@ -2,7 +2,7 @@ from __future__ import annotations
> +
> + import pytest
> +
> +-from PIL import BdfFontFile, FontFile
> ++from PIL import BdfFontFile, FontFile, Image
> +
> + filename =3D "Tests/images/courB08.bdf"
> +
> +@@ -15,6 +15,14 @@ def test_sanity() -> None:
> +     assert len([_f for _f in font.glyph if _f]) =3D=3D 190
> +
> +
> ++def test_decompression_bomb() -> None:
> ++    with open(filename, "rb") as fp:
> ++        data =3D fp.read()
> ++    b =3D io.BytesIO(data.replace(b"BBX 1 1", b"BBX 13378 13378"))

Can you please share if/how these backports were tested? It looks like
it is using io without importing it (done via a previous commit)
https://github.com/python-pillow/Pillow/commit/ff4f5d4cb68f6cfe9713dd72ad34=
3e505b57b1f5.

> ++    with pytest.raises(Image.DecompressionBombError):
> ++        BdfFontFile.BdfFontFile(b)
> ++
> ++
> + def test_invalid_file() -> None:
> +     with open("Tests/images/flower.jpg", "rb") as fp:
> +         with pytest.raises(SyntaxError):
> +diff --git a/Tests/test_font_pcf.py b/Tests/test_font_pcf.py
> +index 997809e46..3aba19a35 100644
> +--- a/Tests/test_font_pcf.py
> ++++ b/Tests/test_font_pcf.py
> +@@ -1,11 +1,12 @@
> + from __future__ import annotations
> +
> + import os
> ++from io import BytesIO
> + from pathlib import Path
> +
> + import pytest
> +
> +-from PIL import FontFile, Image, ImageDraw, ImageFont, PcfFontFile
> ++from PIL import FontFile, Image, ImageDraw, ImageFont, PcfFontFile, _bi=
nary
> +
> + from .helper import (
> +     assert_image_equal_tofile,
> +@@ -107,3 +108,21 @@ def test_high_characters(request: pytest.FixtureReq=
uest, tmp_path: Path) -> None
> +     _test_high_characters(request, tmp_path, message)
> +     # accept bytes instances.
> +     _test_high_characters(request, tmp_path, message.encode("latin1"))
> ++
> ++
> ++def test_decompression_bomb() -> None:
> ++    with open(fontname, "rb") as fp:
> ++        data =3D fp.read()
> ++    b =3D BytesIO(
> ++        data[:900]
> ++        + _binary.o32le(0)  # jumbo format
> ++        + _binary.o32le(1)  # number of metrics
> ++        + _binary.o16le(0)  # left
> ++        + _binary.o16le(65535)  # right
> ++        + _binary.o16le(0)  # width
> ++        + _binary.o16le(0)  # ascent
> ++        + _binary.o16le(65535)  # descent
> ++        + _binary.o16le(0)  # attributes
> ++    )
> ++    with pytest.raises(Image.DecompressionBombError):
> ++        PcfFontFile.PcfFontFile(b)
> +diff --git a/Tests/test_fontfile.py b/Tests/test_fontfile.py
> +index 206499a04..0908a9953 100644
> +--- a/Tests/test_fontfile.py
> ++++ b/Tests/test_fontfile.py
> +@@ -7,6 +7,13 @@ import pytest
> + from PIL import FontFile
> +
> +
> ++def test_decompression_bomb() -> None:
> ++    font =3D FontFile.FontFile()
> ++    font.glyph[0] =3D ((0, 0), (0, 0, 0, 0), (0, 0, 10000, 10000), Imag=
e.new("L", (0, 0)))
> ++    with pytest.raises(Image.DecompressionBombError):
> ++        font.compile()
> ++
> ++
> + def test_save(tmp_path: Path) -> None:
> +     tempname =3D str(tmp_path / "temp.pil")
> +
> +diff --git a/src/PIL/BdfFontFile.py b/src/PIL/BdfFontFile.py
> +index e3eda4fe9..ff71e236e 100644
> +--- a/src/PIL/BdfFontFile.py
> ++++ b/src/PIL/BdfFontFile.py
> +@@ -80,6 +80,7 @@ def bdf_char(
> +     # and x and y displacement (BBxoff0, BByoff0)
> +     # of the lower left corner from the origin of the character.
> +     width, height, x_disp, y_disp =3D (int(p) for p in props["BBX"].spl=
it())
> ++    Image._decompression_bomb_check((width, height))
> +
> +     # The word DWIDTH
> +     # followed by the width in x and y of the character in device pixel=
s.
> +diff --git a/src/PIL/FontFile.py b/src/PIL/FontFile.py
> +index 1e0c1c166..abd092e91 100644
> +--- a/src/PIL/FontFile.py
> ++++ b/src/PIL/FontFile.py
> +@@ -74,7 +74,7 @@ class FontFile:
> +             if glyph:
> +                 d, dst, src, im =3D glyph
> +                 h =3D max(h, src[3] - src[1])
> +-                w =3D w + (src[2] - src[0])
> ++                w +=3D src[2] - src[0]
> +                 if w > WIDTH:
> +                     lines +=3D 1
> +                     w =3D src[2] - src[0]
> +@@ -89,6 +89,7 @@ class FontFile:
> +         self.ysize =3D h
> +
> +         # paste glyphs into bitmap
> ++        Image._decompression_bomb_check((xsize, ysize))
> +         self.bitmap =3D Image.new("1", (xsize, ysize))
> +         self.metrics: list[
> +             tuple[tuple[int, int], tuple[int, int, int, int], tuple[int=
, int, int, int]]
> +diff --git a/src/PIL/PcfFontFile.py b/src/PIL/PcfFontFile.py
> +index 0d1968b14..48c5c3ab1 100644
> +--- a/src/PIL/PcfFontFile.py
> ++++ b/src/PIL/PcfFontFile.py
> +@@ -166,6 +166,7 @@ class PcfFontFile(FontFile.FontFile):
> +                 descent =3D i8(fp.read(1)) - 128
> +                 xsize =3D right - left
> +                 ysize =3D ascent + descent
> ++                Image._decompression_bomb_check((xsize, ysize))
> +                 append((xsize, ysize, left, right, width, ascent, desce=
nt, 0))
> +
> +         else:
> +@@ -179,6 +180,7 @@ class PcfFontFile(FontFile.FontFile):
> +                 attributes =3D i16(fp.read(2))
> +                 xsize =3D right - left
> +                 ysize =3D ascent + descent
> ++                Image._decompression_bomb_check((xsize, ysize))
> +                 append((xsize, ysize, left, right, width, ascent, desce=
nt, attributes))
> +
> +         return metrics
> +--
> +2.50.1
> +
> diff --git a/meta-python/recipes-devtools/python/python3-pillow_10.3.0.bb=
 b/meta-python/recipes-devtools/python/python3-pillow_10.3.0.bb
> index 240fec967f..55df58ef4b 100644
> --- a/meta-python/recipes-devtools/python/python3-pillow_10.3.0.bb
> +++ b/meta-python/recipes-devtools/python/python3-pillow_10.3.0.bb
> @@ -14,6 +14,7 @@ SRC_URI =3D "git://github.com/python-pillow/Pillow.git;=
branch=3Dmain;protocol=3Dhttps
>             file://CVE-2026-59198.patch \
>             file://CVE-2026-59204.patch \
>             file://CVE-2026-112393.patch \
> +           file://CVE-2026-54059-CVE-2026-54060-CVE-2026-55379.patch \
>             "
>  SRCREV =3D "5c89d88eee199ba53f64581ea39b6a1bc52feb1a"
>
> --
> 2.50.1
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#133085): https://lists.openembedded.org/g/openembedde=
d-devel/message/133085
> Mute This Topic: https://lists.openembedded.org/mt/122457710/3616702
> Group Owner: openembedded-devel+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-devel/unsub [a=
nuj.mittal@oss.qualcomm.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
