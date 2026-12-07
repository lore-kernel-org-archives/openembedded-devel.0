Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10714.1796623817179662227
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 06 Dec 2026 22:10:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=hxQiHx7L;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=SvdhkHwa;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B75LLqd1708399
	for <openembedded-devel@lists.openembedded.org>; Mon, 7 Dec 2026 06:10:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uKlNPcEeO9M7LB56JMX6Y2TrJElW27X+8pGs8QFVmfg=; b=hxQiHx7LVYb3YbSO
	9AhXyldthRhvyOyxp68Q0ZrFrUIz+xy/9qzKjcVVqD5jdALwImthq/dpJ+USoHc5
	VyIeRQuSWTE+AdsX64Q+TkluT3yElez/Zzn7Z1MGdxXydiNmxT5HwTeiTn21Zb4x
	0EGfsUtHtmOmq/wieNsdKpEgcWBYNvdU89ZqfOMyMA//insHt+E5/9Oyjgswm4v+
	L8YHuapWhOsjBSEjruGtZZAK9JmM3kUwR9g5GCklI5G9gVHk8zu36cF7LazYJc0u
	qsPR9PoP8bjlxV9jyHslKTZvH4h9MHapXH9M4HcG0eFQ4Fpt10k0sk5FQ9VyiHSP
	EKHJBg==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0r5xa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 06:10:16 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-6755fef4f96so4696123d50.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 22:10:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796623816; cv=none;
        d=google.com; s=arc-20260327;
        b=UC2flK+/10hDcTLaO8RVlUPtXWFf2uhOVOMV0DpJnlTbPn7Xl0rgsq5eN6K6lBt6uW
         he6UMeM3ZIaP+FMMBC7tCjXY4geYlApW+uHRk2GCdEru8627M5TTrjK6MRQ+nUK7LOF6
         NiqlGIqmlvbBG+okqQpnqwizs4Pa/BR5pbgk+9hoOLR/bM9MZdW4PwIXHmggCvSmoz1A
         N0sRCYKof9XKjyCHVHv4SZrVvzRhPwsSNIL4OvDgK6CSvc8yMaPkZInfTiWx9G6D59fc
         FLeQrzpies8aKqjxBGkVCMADkpqGa7H8qIcY3pEjBdduwBw9yTprgG7TQWTl9gywPylK
         e+gA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uKlNPcEeO9M7LB56JMX6Y2TrJElW27X+8pGs8QFVmfg=;
        fh=zDV/DJKlvtgdBhH596m+CAdizR6eZ4xdrOYuUQ4WjP4=;
        b=oDqeCUeq99LbrQ2fCwkVt770bByF0Xyc4l4mhD2LF/wtofbSC0S1UXDk0kgm4HiIAT
         zeB4orXG1VKI69SFCf4yavriMQ6BnwyWeg8OjVLPd/eYcMbglm3FE+xJA2wpFN3Gi0O6
         iwVIIqvLrun59MUQpgz89fLqmH7E+iYsXxdzfAjJGQbvHiWoadqGO8bf3J6Ah958YQE0
         Peoiwy33OmbbiQEcFiZdAl+mbFINt+miNf3+kxIKfXgSxPc9cB++Xgn4j/vkqc5mt/Qo
         AGXOJzXYK/nsRcN30iVzo1kcJOPk/YZ7hmsr27wP7fl12oSPsNhKmmIJeFaTdgQ1xTN+
         dZ1A==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796623816; x=1797228616; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uKlNPcEeO9M7LB56JMX6Y2TrJElW27X+8pGs8QFVmfg=;
        b=SvdhkHwaBF1kPOBam324iMiUz38AILqaw7D1SCHUX/Bgu0SU/rxrjKxE/qKt9vc3pp
         qGCyWyzdgQuacpkmyQLGx5Mvi57vKntwtixnWXZjNMq2LOSTOiNJ/H2WNN2Wr7UEy9s+
         IZrIXp5JF9IKvgObm3renaewNIjZGRLtcmpLmuk5ZBHW9xh+/2OKJoDKiXzcLd7Y5sSe
         GMoFAagIe0zCY5I9mhe3fe47sd99W+wy30m0Z7X5+CaJgVglCti+fP4AULekq2fnpzTC
         p/NwROHnMXNGu7B63uRa0wusC+FJ9E1PqYf78XUmP49GJ80TrJGXDu8CMXJL+iEfwm9h
         K/Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796623816; x=1797228616;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uKlNPcEeO9M7LB56JMX6Y2TrJElW27X+8pGs8QFVmfg=;
        b=YpQ/xg5RSYN+kYRAMoiOP2hsyu8S8X0AHrnSR2qOwvmtNyHRYQIzp4dl+RW90Qih68
         vsFbVKrM8b3OGEI76qhEYMM1S8O5Wez7JbfkXiu0rMUsMV1/z6YS8PWg4JlUz0m73Pqc
         rwPOTNoLZxIW/fVR1LT+XjxhwH+MLOJL8FNU4CeYM6OqKhfDC0c+m6F2jD+k7RIacECq
         tIvf4JNQPn1VPMA0Hy9C6uQJpwQ+JQ5AqA8P4yK2AEGO7S9JUAAJspxPIuyjQavogXIQ
         nVIAT+1y0GueHe3mZ6S9rteMwutG1L2tXMu72aqpm0pqlM5dZlhYscByiirsh7VLP9du
         vA+Q==
X-Gm-Message-State: AB4q+uHXpyJ36KxNRdtDwDtxKexFyK97MRIi9gGvbWgNO0qprLbU8sNE
	bVkNhbvsbHr+1jcET76iCqhFG+jZTOK+sivK2WJmjDfNKyiPqXErKrZIeFT4NvyiE8mya97syEo
	tkzgwBuM/YRKp07ijhAd0DjQdpTxki94cVuF+oNdZWr54KJBs5eGr+dePLAbPLhzVgjFg074Jh6
	XVCL0UdBIMdMs8qmqEKhET5lNvfePlysbgKzI7DwLrJXdzG1QcHdV50rvQQzOsQDPSXtgPHQkP
X-Gm-Gg: AZFdTZcrVzIeA1EQf9hrsGzjR6nqDZ2rdV/2RSAZ+mZnoz5K2FYVOt7hx8vu4ZF8nLB
	uvmQfkMxcRrlssyfBCIPKVzmvh4u/64fKxJSwkb5fWi3boT4E/r+c7ATHqjxdI8qIc4Ciins0W+
	JGiRhNUfsfUtKIBg0ynEpgieKSzigViEc1wqvulgXg5YBDy3zW56xz6DkiAA==
X-Received: by 2002:a05:690e:16a0:b0:67d:e499:b288 with SMTP id 956f58d0204a3-67f6f1743dcmr4192409d50.53.1796623815372;
        Sun, 06 Dec 2026 22:10:15 -0800 (PST)
X-Received: by 2002:a05:690e:16a0:b0:67d:e499:b288 with SMTP id
 956f58d0204a3-67f6f1743dcmr4192401d50.53.1796623814772; Sun, 06 Dec 2026
 22:10:14 -0800 (PST)
MIME-Version: 1.0
References: <20261125005144.869543-1-schonm@gmail.com>
In-Reply-To: <20261125005144.869543-1-schonm@gmail.com>
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 14:10:02 +0800
X-Gm-Features: Aa3M54of3rMjW1qdL54dw4eFa5hwGkhu_LYK1mNXoepd1zpLWw7OyGYpipnKb7w
Message-ID: <CA+s=J=zmav01REN6FC5tnmQPBhLNgDCaZ6_P3Jv2oOnR7b5eKA@mail.gmail.com>
Subject: Re: [oe] [meta-oe][scarthgap][PATCH] php: upgrade 8.2.35 -> 8.2.36
To: schonm@gmail.com
Cc: openembedded-devel@lists.openembedded.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxNCBTYWx0ZWRfX7tdFlso7zmU1
 Rid59K27DuCEC2JALtQYoIKPcj6OV5GFtx0vWI5daYlTxxyhgmaMs/IW0ljupsXE8IJ5pJUIWBA
 yu8DQFoclMTVFFHmUc2w1H6qv+UMMp4aiodqSeB72JgC6jCoH8WhBixm4tD2H2eQ1rxCLhiDIoo
 /ArXYExEioWAB3jgQde+qTNmEhwOkfLBC8jfF1NC5NISVWaaHiwicC/yhkv9A+HbyQPnF/IQokx
 bazp02Vw0SMUT9gpmfmtX5G3T4OnwfNaVaPUNGk18NL5bWXkyQoIcFcFLQAaJAHNwP56rydP8NB
 0NJcStbYVOXv6QB8kWJAmlTKlJMMj0V2/eC0/M3YTKqCxq3EH6un1jNNP4LtPHGCg/HslnSAiwo
 9D83kUSd+S5K5INlpy4O4BYkgLE5FY7F+oNHdiusrqIazZwDbpvru9EvbwhQYO7ek3hvqPZLAQZ
 TSUXt9fmcfpwaPiLZSw==
X-Proofpoint-ORIG-GUID: V2X9AhKuRkez2mTlcTqOb91ovAwrmEbF
X-Proofpoint-GUID: V2X9AhKuRkez2mTlcTqOb91ovAwrmEbF
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b164dc8 cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=xNf9USuDAAAA:8 a=67BIL_jfAAAA:8 a=Q4-j1AaZAAAA:8
 a=pGLkceISAAAA:8 a=NEAV23lmAAAA:8 a=t7CeM3EgAAAA:8 a=svO6gwnVAAAA:8
 a=GNEw3xDRAAAA:8 a=EUspDBNiAAAA:8 a=hiTOe05odU0DKIgQPagA:9 a=QEXdDO2ut3YA:10
 a=uujmmnXaIg8lM0-o0HFK:22 a=9H3Qd4_ONW2Ztcrla5EB:22 a=FdTzh2GWekK77mhwV6Dw:22
 a=5awQwY9Y38-QVGG67zo_:22 a=Gbt7yw0KH3r5R2uzA50C:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxNCBTYWx0ZWRfX1fFswnC0RRRz
 YL4HAUAh/GkV46q5rZkTtVzkU/i3PicL02qu9nQpYIQD1EnrBSXMolmVvNKfu1POl7ClBp3Yji3
 vT2CQ0nNUM/WYFugng2SL1yqKYXzDso=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070014
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 06:10:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134164

On Wed, Nov 25, 2026 at 8:51=E2=80=AFAM J. S. via openembedded-devel
<schonm=3Dgmail.com@lists.openembedded.org> wrote:
>
> This is a security release.
>
> CVE-2026-15353  CVE-2026-115560 CVE-2026-126714 CVE-2026-127960 CVE-2026-=
128064 CVE-2026-128090
> CVE-2026-129289 CVE-2026-129291 CVE-2026-129292 CVE-2026-129496 CVE-2026-=
129506 CVE-2026-129538
>
> Signed-off-by: Jason Schonberg <schonm@gmail.com>
> ---
>  ...er-to-inline-XXH3_hashLong_withSecret-to.patch |  5 +----
>  ...001-ext-opcache-config.m4-enable-opcache.patch |  7 ++-----
>  ...build-php.m4-don-t-unset-cache-variables.patch | 11 ++++-------
>  ...move-host-specific-info-from-header-file.patch | 11 ++++-------
>  ...figure.ac-don-t-include-build-libtool.m4.patch |  9 +++------
>  .../0005-pear-fix-Makefile.frag-for-Yocto.patch   | 15 +++++----------
>  ...xt-phar-Makefile.frag-Fix-phar-packaging.patch |  8 +++++---
>  ...7-sapi-cli-config.m4-fix-build-directory.patch |  9 +++------
>  ...008-ext-imap-config.m4-fix-include-paths.patch | 13 +++++--------
>  ...9-php-don-t-use-broken-wrapper-for-mkdir.patch | 11 +++--------
>  .../php/php/0010-iconv-fix-detection.patch        | 11 ++++-------
>  .../php/{php_8.2.35.bb =3D> php_8.2.36.bb}          |  2 +-
>  12 files changed, 40 insertions(+), 72 deletions(-)
>  rename meta-oe/recipes-devtools/php/{php_8.2.35.bb =3D> php_8.2.36.bb} (=
99%)
>
> diff --git a/meta-oe/recipes-devtools/php/php/0001-Change-whether-to-inli=
ne-XXH3_hashLong_withSecret-to.patch b/meta-oe/recipes-devtools/php/php/000=
1-Change-whether-to-inline-XXH3_hashLong_withSecret-to.patch
> index 5b8c76209a..46453b2b86 100644
> --- a/meta-oe/recipes-devtools/php/php/0001-Change-whether-to-inline-XXH3=
_hashLong_withSecret-to.patch
> +++ b/meta-oe/recipes-devtools/php/php/0001-Change-whether-to-inline-XXH3=
_hashLong_withSecret-to.patch
> @@ -1,4 +1,4 @@
> -From 1eeb59366d6140a799f6051fb9f57d988b81fd5b Mon Sep 17 00:00:00 2001
> +From d2b832f14e792ba75e9be372c9914820afb0e69b Mon Sep 17 00:00:00 2001
>  From: easyaspi314 <easyaspi314@users.noreply.github.com>
>  Date: Wed, 12 Apr 2023 13:33:07 +0800
>  Subject: [PATCH] Change whether to inline XXH3_hashLong_withSecret to a =
config
> @@ -88,6 +88,3 @@ index b5bd2864..8e816c05 100644
>   XXH3_hashLong_128b_withSecret(const void* XXH_RESTRICT input, size_t le=
n,
>                                 XXH64_hash_t seed64,
>                                 const void* XXH_RESTRICT secret, size_t s=
ecretLen)
> ---
> -2.25.1
> -
> diff --git a/meta-oe/recipes-devtools/php/php/0001-ext-opcache-config.m4-=
enable-opcache.patch b/meta-oe/recipes-devtools/php/php/0001-ext-opcache-co=
nfig.m4-enable-opcache.patch
> index 496213540b..7ee5a9f99b 100644
> --- a/meta-oe/recipes-devtools/php/php/0001-ext-opcache-config.m4-enable-=
opcache.patch
> +++ b/meta-oe/recipes-devtools/php/php/0001-ext-opcache-config.m4-enable-=
opcache.patch
> @@ -1,7 +1,7 @@
> -From aa99f9db92817358d6b91040cc555f5ca31b727c Mon Sep 17 00:00:00 2001
> +From ed7e21855da82e39b28ce0a437db2fb27479588c Mon Sep 17 00:00:00 2001
>  From: Yogita Urade <yogita.urade@windriver.com>
>  Date: Mon, 25 Nov 2024 07:07:38 +0000
> -Subject: [PATCH 01/11] ext/opcache/config.m4: enable opcache
> +Subject: [PATCH] ext/opcache/config.m4: enable opcache
>
>  We can't use AC_TRY_RUN to run programs in a cross compile
>  environment. Set the variables directly instead since we know
> @@ -252,6 +252,3 @@ index b3929382..ba1a9aff 100644
>
>     AX_CHECK_COMPILE_FLAG([-Wno-implicit-fallthrough],
>       [PHP_OPCACHE_CFLAGS=3D"$PHP_OPCACHE_CFLAGS -Wno-implicit-fallthroug=
h"],,
> ---
> -2.40.0
> -
> diff --git a/meta-oe/recipes-devtools/php/php/0002-build-php.m4-don-t-uns=
et-cache-variables.patch b/meta-oe/recipes-devtools/php/php/0002-build-php.=
m4-don-t-unset-cache-variables.patch
> index 6183f49c28..6c54548fdf 100644
> --- a/meta-oe/recipes-devtools/php/php/0002-build-php.m4-don-t-unset-cach=
e-variables.patch
> +++ b/meta-oe/recipes-devtools/php/php/0002-build-php.m4-don-t-unset-cach=
e-variables.patch
> @@ -1,7 +1,7 @@
> -From 1af203e8e385d46ad3e33b1c253b1c564aa99034 Mon Sep 17 00:00:00 2001
> +From fbcb3a6ebf2ac290561ff2563d111111523b595e Mon Sep 17 00:00:00 2001
>  From: Claude Bing <cbing@cybernetics.com>
>  Date: Tue, 9 Nov 2021 13:01:55 -0500
> -Subject: [PATCH 02/11] build/php.m4: don't unset cache variables
> +Subject: [PATCH] build/php.m4: don't unset cache variables
>
>  Unsetting prevents cache variable from being passed to configure.
>
> @@ -19,7 +19,7 @@ Signed-off-by: Claude Bing <cbing@cybernetics.com>
>   1 file changed, 4 deletions(-)
>
>  diff --git a/build/php.m4 b/build/php.m4
> -index 9746ba28f3..93551d9ca7 100644
> +index e13fc336..b88073e0 100644
>  --- a/build/php.m4
>  +++ b/build/php.m4
>  @@ -1568,8 +1568,6 @@ dnl PHP_CHECK_FUNC_LIB
> @@ -31,7 +31,7 @@ index 9746ba28f3..93551d9ca7 100644
>     unset found
>     AC_CHECK_LIB($2, $1, [found=3Dyes], [
>       AC_CHECK_LIB($2, __$1, [found=3Dyes], [found=3Dno])
> -@@ -1601,8 +1599,6 @@ dnl and as a fall back in the specified library. D=
efines HAVE_func and
> +@@ -1604,8 +1602,6 @@ dnl and as a fall back in the specified library. D=
efines HAVE_func and
>   dnl HAVE_library if found and adds the library to LIBS.
>   dnl
>   AC_DEFUN([PHP_CHECK_FUNC],[
> @@ -40,6 +40,3 @@ index 9746ba28f3..93551d9ca7 100644
>     unset found
>
>     AC_CHECK_FUNC($1, [found=3Dyes],[ AC_CHECK_FUNC(__$1,[found=3Dyes],[f=
ound=3Dno]) ])
> ---
> -2.25.1
> -
> diff --git a/meta-oe/recipes-devtools/php/php/0003-php-remove-host-specif=
ic-info-from-header-file.patch b/meta-oe/recipes-devtools/php/php/0003-php-=
remove-host-specific-info-from-header-file.patch
> index 9637ed9516..297b6304b8 100644
> --- a/meta-oe/recipes-devtools/php/php/0003-php-remove-host-specific-info=
-from-header-file.patch
> +++ b/meta-oe/recipes-devtools/php/php/0003-php-remove-host-specific-info=
-from-header-file.patch
> @@ -1,7 +1,7 @@
> -From c81d0bd3491a6c6371d9df2f43956d109f984310 Mon Sep 17 00:00:00 2001
> +From d0c06f11f7465b8b6accbec1e9d47cb7c0b68b66 Mon Sep 17 00:00:00 2001
>  From: Claude Bing <cbing@cybernetics.com>
>  Date: Tue, 9 Nov 2021 13:02:29 -0500
> -Subject: [PATCH 03/11] php: remove host specific info from header file
> +Subject: [PATCH] php: remove host specific info from header file
>
>  Based on:
>  https://sources.debian.org/data/main/p/php7.3/7.3.6-1/debian/patches/
> @@ -19,10 +19,10 @@ Signed-off-by: Claude Bing <cbing@cybernetics.com>
>   1 file changed, 1 insertion(+), 1 deletion(-)
>
>  diff --git a/configure.ac b/configure.ac
> -index 1eafd62a44..90c94323aa 100644
> +index c999a1e0..653ece48 100644
>  --- a/configure.ac
>  +++ b/configure.ac
> -@@ -1289,7 +1289,7 @@ PHP_REMOVE_USR_LIB(LDFLAGS)
> +@@ -1462,7 +1462,7 @@ PHP_REMOVE_USR_LIB(LDFLAGS)
>   EXTRA_LDFLAGS=3D"$EXTRA_LDFLAGS $PHP_LDFLAGS"
>   EXTRA_LDFLAGS_PROGRAM=3D"$EXTRA_LDFLAGS_PROGRAM $PHP_LDFLAGS"
>
> @@ -31,6 +31,3 @@ index 1eafd62a44..90c94323aa 100644
>   PHP_UNAME=3D${PHP_UNAME:-$UNAME}
>   AC_DEFINE_UNQUOTED(PHP_UNAME,"$PHP_UNAME",[uname -a output])
>   PHP_OS=3D`uname | xargs`
> ---
> -2.25.1
> -
> diff --git a/meta-oe/recipes-devtools/php/php/0004-configure.ac-don-t-inc=
lude-build-libtool.m4.patch b/meta-oe/recipes-devtools/php/php/0004-configu=
re.ac-don-t-include-build-libtool.m4.patch
> index 19a8bf8e4f..886a76e37c 100644
> --- a/meta-oe/recipes-devtools/php/php/0004-configure.ac-don-t-include-bu=
ild-libtool.m4.patch
> +++ b/meta-oe/recipes-devtools/php/php/0004-configure.ac-don-t-include-bu=
ild-libtool.m4.patch
> @@ -1,7 +1,7 @@
> -From 41ef1121682c245b10df7de4b78c45baf9114c04 Mon Sep 17 00:00:00 2001
> +From b5a636198f1399cd7786bd97d0a1d84b06efbbb8 Mon Sep 17 00:00:00 2001
>  From: Claude Bing <cbing@cybernetics.com>
>  Date: Tue, 9 Nov 2021 13:03:46 -0500
> -Subject: [PATCH 04/11] configure.ac: don't include build/libtool.m4
> +Subject: [PATCH] configure.ac: don't include build/libtool.m4
>
>  we delete build/libtool.m4 before do_configure,
>  we will use libtool.m4 under ACLOCALDIR
> @@ -17,7 +17,7 @@ Signed-off-by: Claude Bing <cbing@cybernetics.com>
>   1 file changed, 1 deletion(-)
>
>  diff --git a/configure.ac b/configure.ac
> -index 90c94323aa..161e7c3f53 100644
> +index 653ece48..280b5608 100644
>  --- a/configure.ac
>  +++ b/configure.ac
>  @@ -6,7 +6,6 @@ dnl ----------------------------------------------------=
------------------------
> @@ -28,6 +28,3 @@ index 90c94323aa..161e7c3f53 100644
>   m4_include([build/php_cxx_compile_stdcxx.m4])
>   m4_include([build/php.m4])
>   m4_include([build/pkg.m4])
> ---
> -2.25.1
> -
> diff --git a/meta-oe/recipes-devtools/php/php/0005-pear-fix-Makefile.frag=
-for-Yocto.patch b/meta-oe/recipes-devtools/php/php/0005-pear-fix-Makefile.=
frag-for-Yocto.patch
> index 37752ef949..aefb8f1938 100644
> --- a/meta-oe/recipes-devtools/php/php/0005-pear-fix-Makefile.frag-for-Yo=
cto.patch
> +++ b/meta-oe/recipes-devtools/php/php/0005-pear-fix-Makefile.frag-for-Yo=
cto.patch
> @@ -1,24 +1,22 @@
> -From f22958b4c1348eec3bb4c0f2cbe2d22676e0ad23 Mon Sep 17 00:00:00 2001
> +From 2a4b86e361823a1088adda0c3ccb788cb0d37676 Mon Sep 17 00:00:00 2001
>  From: Claude Bing <cbing@cybernetics.com>
>  Date: Tue, 9 Nov 2021 13:04:29 -0500
> -Subject: [PATCH 05/11] pear: fix Makefile.frag for Yocto
> +Subject: [PATCH] pear: fix Makefile.frag for Yocto
>
>  Signed-off-by: Koen Kooi <koen@dominion.thruhere.net>
>
>  update patch to 8.0.12
>  Signed-off-by: Claude Bing <cbing@cybernetics.com>
>  ---
> -Upstream-Status: Pending
> -

This is dropping Upstream-Status from here and 0009. I will fix it locally.

>   pear/Makefile.frag | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
>
>  diff --git a/pear/Makefile.frag b/pear/Makefile.frag
> -index 9408757a3a..69072f39e0 100644
> +index 366ad4a9..793e9484 100644
>  --- a/pear/Makefile.frag
>  +++ b/pear/Makefile.frag
> -@@ -10,7 +10,7 @@ PEAR_SUFFIX =3D -ds a$(program_suffix)
> - PEAR_INSTALLER_URL =3D https://pear.php.net/install-pear-nozlib.phar
> +@@ -7,7 +7,7 @@ PEAR_PREFIX =3D -dp a${program_prefix}
> + PEAR_SUFFIX =3D -ds a$(program_suffix)
>
>   install-pear-installer: $(SAPI_CLI_PATH)
>  -      @$(top_builddir)/sapi/cli/php $(PEAR_INSTALL_FLAGS) pear/install-=
pear-nozlib.phar -d "$(peardir)" -b "$(bindir)" ${PEAR_PREFIX} ${PEAR_SUFFI=
X}
> @@ -26,6 +24,3 @@ index 9408757a3a..69072f39e0 100644
>
>   install-pear:
>         @echo "Installing PEAR environment:      $(INSTALL_ROOT)$(peardir=
)/"
> ---
> -2.25.1
> -
> diff --git a/meta-oe/recipes-devtools/php/php/0006-ext-phar-Makefile.frag=
-Fix-phar-packaging.patch b/meta-oe/recipes-devtools/php/php/0006-ext-phar-=
Makefile.frag-Fix-phar-packaging.patch
> index acf2940839..dd0ea6ef30 100644
> --- a/meta-oe/recipes-devtools/php/php/0006-ext-phar-Makefile.frag-Fix-ph=
ar-packaging.patch
> +++ b/meta-oe/recipes-devtools/php/php/0006-ext-phar-Makefile.frag-Fix-ph=
ar-packaging.patch
> @@ -1,7 +1,7 @@
> -From eab5babdadea487bbbef025068c553f5ba741774 Mon Sep 17 00:00:00 2001
> +From 69bd918d434bca236db5b679d68ebafe38e12c8d Mon Sep 17 00:00:00 2001
>  From: Claude Bing <cbing@cybernetics.com>
>  Date: Tue, 9 Nov 2021 13:07:25 -0500
> -Subject: [PATCH 06/11] ext/phar/Makefile.frag: Fix phar packaging
> +Subject: [PATCH] ext/phar/Makefile.frag: Fix phar packaging
>
>  Inherited from OE-Classic, with some additions to fix host paths leaking
>  into the target package.
> @@ -18,9 +18,11 @@ Signed-off-by: Claude Bing <cbing@cybernetics.com>
>   ext/phar/Makefile.frag | 17 +++--------------
>   1 file changed, 3 insertions(+), 14 deletions(-)
>
> +diff --git a/ext/phar/Makefile.frag b/ext/phar/Makefile.frag
> +index 7a867dd7..4dbcafd4 100644
>  --- a/ext/phar/Makefile.frag
>  +++ b/ext/phar/Makefile.frag
> -@@ -10,20 +10,9 @@ pharcmd: $(builddir)/phar.php $(builddir
> +@@ -10,20 +10,9 @@ pharcmd: $(builddir)/phar.php $(builddir)/phar.phar
>
>   PHP_PHARCMD_SETTINGS =3D -n -d 'open_basedir=3D' -d 'output_buffering=
=3D0' -d 'memory_limit=3D-1' -d phar.readonly=3D0
>   PHP_PHARCMD_EXECUTABLE =3D ` \
> diff --git a/meta-oe/recipes-devtools/php/php/0007-sapi-cli-config.m4-fix=
-build-directory.patch b/meta-oe/recipes-devtools/php/php/0007-sapi-cli-con=
fig.m4-fix-build-directory.patch
> index 9776e7f6db..79c8fbb418 100644
> --- a/meta-oe/recipes-devtools/php/php/0007-sapi-cli-config.m4-fix-build-=
directory.patch
> +++ b/meta-oe/recipes-devtools/php/php/0007-sapi-cli-config.m4-fix-build-=
directory.patch
> @@ -1,7 +1,7 @@
> -From 03aa51625e0d1aa156c2f7cd71503b1f435d35a4 Mon Sep 17 00:00:00 2001
> +From 2e941785139745116fc525164511e8b29cb9363e Mon Sep 17 00:00:00 2001
>  From: Claude Bing <cbing@cybernetics.com>
>  Date: Tue, 9 Nov 2021 13:08:06 -0500
> -Subject: [PATCH 07/11] sapi/cli/config.m4: fix build directory
> +Subject: [PATCH] sapi/cli/config.m4: fix build directory
>
>  Upstream-Status: Inappropriate
>
> @@ -15,7 +15,7 @@ Signed-off-by: Claude Bing <cbing@cybernetics.com>
>   1 file changed, 1 insertion(+), 1 deletion(-)
>
>  diff --git a/sapi/cli/config.m4 b/sapi/cli/config.m4
> -index d17d531683..f2f87f9164 100644
> +index 1b8e67f0..f0249194 100644
>  --- a/sapi/cli/config.m4
>  +++ b/sapi/cli/config.m4
>  @@ -47,7 +47,7 @@ if test "$PHP_CLI" !=3D "no"; then
> @@ -27,6 +27,3 @@ index d17d531683..f2f87f9164 100644
>     PHP_SUBST(PHP_EXECUTABLE)
>
>     dnl Expose to Makefile.
> ---
> -2.25.1
> -
> diff --git a/meta-oe/recipes-devtools/php/php/0008-ext-imap-config.m4-fix=
-include-paths.patch b/meta-oe/recipes-devtools/php/php/0008-ext-imap-confi=
g.m4-fix-include-paths.patch
> index 78bae58e00..b51231628a 100644
> --- a/meta-oe/recipes-devtools/php/php/0008-ext-imap-config.m4-fix-includ=
e-paths.patch
> +++ b/meta-oe/recipes-devtools/php/php/0008-ext-imap-config.m4-fix-includ=
e-paths.patch
> @@ -1,7 +1,7 @@
> -From c3c20db4415e0f6c4a601d6f9da1f3746a96b301 Mon Sep 17 00:00:00 2001
> +From 91168e75221d7c48946c124abe1027016365cf7f Mon Sep 17 00:00:00 2001
>  From: Claude Bing <cbing@cybernetics.com>
>  Date: Tue, 9 Nov 2021 13:08:58 -0500
> -Subject: [PATCH 08/11] ext/imap/config.m4: fix include paths
> +Subject: [PATCH] ext/imap/config.m4: fix include paths
>
>  Upstream-Status: Pending
>  Signed-off-by: Koen Kooi <koen@dominion.thruhere.net>
> @@ -13,10 +13,10 @@ Signed-off-by: Claude Bing <cbing@cybernetics.com>
>   1 file changed, 2 insertions(+), 8 deletions(-)
>
>  diff --git a/ext/imap/config.m4 b/ext/imap/config.m4
> -index 5086a312d0..0e938bd544 100644
> +index 3c4782cd..8621d9ef 100644
>  --- a/ext/imap/config.m4
>  +++ b/ext/imap/config.m4
> -@@ -110,7 +110,7 @@ if test "$PHP_IMAP" !=3D "no"; then
> +@@ -122,7 +122,7 @@ if test "$PHP_IMAP" !=3D "no"; then
>       PHP_NEW_EXTENSION(imap, php_imap.c, $ext_shared,, -DZEND_ENABLE_STA=
TIC_TSRMLS_CACHE=3D1)
>       AC_DEFINE(HAVE_IMAP,1,[ ])
>
> @@ -25,7 +25,7 @@ index 5086a312d0..0e938bd544 100644
>         IMAP_INC_CHK()
>         el[]IMAP_INC_CHK(/include/c-client)
>         el[]IMAP_INC_CHK(/include/imap)
> -@@ -199,13 +199,7 @@ if test "$PHP_IMAP" !=3D "no"; then
> +@@ -211,13 +211,7 @@ if test "$PHP_IMAP" !=3D "no"; then
>         AC_MSG_ERROR(Cannot find rfc822.h. Please check your c-client ins=
tallation.)
>       fi
>
> @@ -40,6 +40,3 @@ index 5086a312d0..0e938bd544 100644
>         IMAP_LIB=3D$lib
>         IMAP_LIB_CHK($PHP_LIBDIR)
>         IMAP_LIB_CHK(c-client)
> ---
> -2.25.1
> -
> diff --git a/meta-oe/recipes-devtools/php/php/0009-php-don-t-use-broken-w=
rapper-for-mkdir.patch b/meta-oe/recipes-devtools/php/php/0009-php-don-t-us=
e-broken-wrapper-for-mkdir.patch
> index b5a33cca7f..d1146bbe24 100644
> --- a/meta-oe/recipes-devtools/php/php/0009-php-don-t-use-broken-wrapper-=
for-mkdir.patch
> +++ b/meta-oe/recipes-devtools/php/php/0009-php-don-t-use-broken-wrapper-=
for-mkdir.patch
> @@ -1,7 +1,7 @@
> -From 8707720c0aea405f0e06d67354f239232cc823cc Mon Sep 17 00:00:00 2001
> +From 56b0a53255b4507f64b9023d0be788097a86e7f6 Mon Sep 17 00:00:00 2001
>  From: Claude Bing <cbing@cybernetics.com>
>  Date: Tue, 9 Nov 2021 13:10:02 -0500
> -Subject: [PATCH 09/11] php: don't use broken wrapper for mkdir
> +Subject: [PATCH] php: don't use broken wrapper for mkdir
>
>  Signed-off-by: Koen Kooi <koen@dominion.thruhere.net>
>
> @@ -11,13 +11,11 @@ Signed-off-by: Changqing Li <changqing.li@windriver.c=
om>
>  update patch to version 8.0.12
>  Signed-off-by: Claude Bing <cbing@cybernetics.com>
>  ---
> -Upstream-Status: Pending
> -
>   build/Makefile.global | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
>
>  diff --git a/build/Makefile.global b/build/Makefile.global
> -index 6566d052de..eb39421f2a 100644
> +index b11ce20a..94e6c7b1 100644
>  --- a/build/Makefile.global
>  +++ b/build/Makefile.global
>  @@ -1,4 +1,4 @@
> @@ -26,6 +24,3 @@ index 6566d052de..eb39421f2a 100644
>   INSTALL =3D $(top_srcdir)/build/shtool install -c
>   INSTALL_DATA =3D $(INSTALL) -m 644
>
> ---
> -2.25.1
> -
> diff --git a/meta-oe/recipes-devtools/php/php/0010-iconv-fix-detection.pa=
tch b/meta-oe/recipes-devtools/php/php/0010-iconv-fix-detection.patch
> index e3b8cd4707..e31c93aa9e 100644
> --- a/meta-oe/recipes-devtools/php/php/0010-iconv-fix-detection.patch
> +++ b/meta-oe/recipes-devtools/php/php/0010-iconv-fix-detection.patch
> @@ -1,7 +1,7 @@
> -From a04aabc5b80371e579fbaffdd417627390d22722 Mon Sep 17 00:00:00 2001
> +From be0c051a094b9104e3b308b02f80c9844eb5f3c8 Mon Sep 17 00:00:00 2001
>  From: Claude Bing <cbing@cybernetics.com>
>  Date: Tue, 9 Nov 2021 13:10:33 -0500
> -Subject: [PATCH 10/11] iconv: fix detection
> +Subject: [PATCH] iconv: fix detection
>
>  Upstream-Status: Pending
>
> @@ -17,10 +17,10 @@ Signed-off-by: Claude Bing <cbing@cybernetics.com>
>   1 file changed, 2 insertions(+), 1 deletion(-)
>
>  diff --git a/build/php.m4 b/build/php.m4
> -index 93551d9ca7..dba50825fb 100644
> +index b88073e0..131973b2 100644
>  --- a/build/php.m4
>  +++ b/build/php.m4
> -@@ -1919,7 +1919,8 @@ AC_DEFUN([PHP_SETUP_ICONV], [
> +@@ -1945,7 +1945,8 @@ AC_DEFUN([PHP_SETUP_ICONV], [
>     unset ICONV_DIR
>
>     dnl Check libc first if no path is provided in --with-iconv.
> @@ -30,6 +30,3 @@ index 93551d9ca7..dba50825fb 100644
>       dnl Reset LIBS temporarily as it may have already been included -li=
conv in.
>       LIBS_save=3D"$LIBS"
>       LIBS=3D
> ---
> -2.25.1
> -
> diff --git a/meta-oe/recipes-devtools/php/php_8.2.35.bb b/meta-oe/recipes=
-devtools/php/php_8.2.36.bb
> similarity index 99%
> rename from meta-oe/recipes-devtools/php/php_8.2.35.bb
> rename to meta-oe/recipes-devtools/php/php_8.2.36.bb
> index 282427d8b3..c7bffa3087 100644
> --- a/meta-oe/recipes-devtools/php/php_8.2.35.bb
> +++ b/meta-oe/recipes-devtools/php/php_8.2.36.bb
> @@ -34,7 +34,7 @@ SRC_URI:append:class-target =3D " \
>            "
>
>  S =3D "${WORKDIR}/php-${PV}"
> -SRC_URI[sha256sum] =3D "0f43efd1ac24d4f90002c8d4d570bf4c4d59fa14313bf270=
aae8cf04d9dfdef3"
> +SRC_URI[sha256sum] =3D "f4306b4ada602637ef35df2e0f4aa059d559952bc87926ed=
746fad2b0a777b72"
>
>  CVE_STATUS_GROUPS +=3D "CVE_STATUS_PHP"
>  CVE_STATUS_PHP[status] =3D "fixed-version: The name of this product is e=
xactly the same as github.com/emlog/emlog. CVE can be safely ignored."
> --
> 2.43.0
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#132961): https://lists.openembedded.org/g/openembedde=
d-devel/message/132961
> Mute This Topic: https://lists.openembedded.org/mt/122438930/3616702
> Group Owner: openembedded-devel+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-devel/unsub [a=
nuj.mittal@oss.qualcomm.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
