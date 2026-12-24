Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2951.1798086691511946116
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 20:31:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=m58plF9Q;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=huqSfnsS;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO40oR0083313
	for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 04:31:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DIGXYYGGdTONHY2/pGNXio0lor3DMBpqX2A0MtL+YkE=; b=m58plF9QanqxQXHo
	QMab03jg+UGcdKY41lM549DIWS4Y9YaGDx/KinaZS6p+WLkVVXFsNFinZo4xSPlX
	efs4udamgomEas1q7g1Jno0gHiW8HH4iPDnfR9KEOQBFZveQTbKbXBO6loldOq1k
	6K4N3KLNl4dpbcXPNY3zfg/cNsb8v91eX729kh6C/Ne36fXocJYsoIwwvF4AIBDZ
	UA3+kwccjgxYXw37nRwpWxQ29rPfOXM8zNrTb/XsuVhlB4GgSeGaVi5EUR/WFx3o
	4Oxo1JDxJwGhC2TE4GyH7fZDwvw1UpHIRXfTM+vRe6JB81afyfRnpVdeIm8SyFBu
	hy8lFQ==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbaxb5j3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 04:31:30 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b8eed4c86bso30804497b3.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 20:31:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798086689; cv=none;
        d=google.com; s=arc-20260327;
        b=mC5ieXR9PdUL4eqwAOVI2Vv3na/QhiCVAbkO/UAxxFE+t9fyMaNocVV+TE/cJp9QqQ
         d1JDSn0LJn1RENvEY6mPSt80m5KwHH7Tjv9D996cSJ6AKej3yVjPuDfRUjiTQmfmNObs
         YrYipFaWbNfLIZpaYz4GA6XoOu5aDadjxk3N9JqoFjspmRDwDAZnEFm5bFhpd22Jc+1f
         u9igiqN2bMDDHgRnshqbXdy/RUXqQucbDk9jUX9UCMcm4kXqRZT6mkO9O1QL+gn8tLKR
         ZCDlBr3wp0RESLH8dxHdVhbOY7XoWYzThZzze3IYAJJjn15pXahHLoelOPa2OumTG6Ke
         WEmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DIGXYYGGdTONHY2/pGNXio0lor3DMBpqX2A0MtL+YkE=;
        fh=MghezReCCXQjHF/kDmIx7wNt2gkyZSjclvLvoSRAF1c=;
        b=SfjHVyS+8TRIenjBnZfUUh6npr/vgu7VSAkb704Lqt89VnfLQb1JfWArMcha+NpyKF
         jgwK6XnsnEgYer1J97W7eSd3+8t3ksFggi+8aoueAd4tX8H7A8u96wZAX3xFub9SoPgy
         fGI7KFkfuKnow+NbFEY9I+oIafG3wXbiudzeFHliu8wSRyEwruaAzoAkS4kjJxqLGzCh
         e9AITw0qutqdde34MbySoHK/NKiPrPVWml6jrzJPpIxKBgwv0vaDt1oUeLk14cGXIHN8
         2DtecZ9miAHyXeHMD2EpMalgwHc/HIaOpKh6JJ8ZwWGwymYPqyehsGdI899+ltBexN9J
         2aow==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798086689; x=1798691489; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DIGXYYGGdTONHY2/pGNXio0lor3DMBpqX2A0MtL+YkE=;
        b=huqSfnsS8K9JC7UE0pMBdCwk7JYlKz5K6s8jMEAXO0G79YVx/wYq0RhjB4Km0ZE5bX
         1nNEIqqaRiLwXpvyMIt2MXde37Om+bbFUM+hRty8FMAjqg2zSG6fcAZqdSwluspt0TuS
         A+F+dGC094svsfcuiISSx0KFusLHx4AH3cPYL9NCq5DaBEe6iOObuUGEGJoiAIfu5VJO
         OswLLUZpGdXD0x6xTvwEa1oM68VoyrzXdAiR24P6R4Evy+o62P/WdEeEuQIqY0uh+Uq4
         m07J6IXvyyoozBgy9HmqqJthff1FHwrDWNOWdfxe1eSyy2Vfh5WZgKybSKE4ejmd19Cf
         S0MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798086689; x=1798691489;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DIGXYYGGdTONHY2/pGNXio0lor3DMBpqX2A0MtL+YkE=;
        b=WhfvjVNERF7a4d7xULk8Z303Fh4YGgXcEEpfqdRxq0Ze7gZmr+FS6aI8JmR3NTPNoz
         tSco0X9RLx1X+jtL7ozuV80/CMBdNEzeE83nzsd8iPmueP4qTd80zyzmu7aRUQvwCAYX
         W398peTaf0fxLUPbbyghu5roZqBLoMCcSJ9eixeVrtiJth+LqJTQQxSGkizecTTlWO6H
         /ogDKibSAbUfwcd3pKyCgLe28eG/3CRfFHSmyFrPQH9ZGsgGktoDYATEXTtB/S2bGOqI
         jWVpu42L+W5S9Abue8lH5cqX76pjbVT9Wrr+5kJyC0yksYXIZY4ZWe7gZPn5TC6Nhuc1
         Lilw==
X-Gm-Message-State: AB4q+uEQdQ6oTa4DzgWsO4uvvRKXrTmKxKW/GQ1dMWUBfe5oBdoNJpqo
	dBVbCGMaWjxs1/5AC7dOxbRJzCwG4RIvVHGAzI4Lc2aU9OHa1WVoCzOFjcCHu1s+0syxV/gy/f8
	HLPkUj6y5gEdsywDXsUctWTbNWdE/C/1qCkVrN8NRn6IzsjEI8cdUrJKTN7UUlJVpykgDVyJ1B+
	LByJ3jTcNYMAueKDxM5VFOOg1wI0B3Nwxkn+HzUK7a6YAXTgyj4DUZZRo12HDt2bsXWaHVpRFVJ
	PM=
X-Gm-Gg: AZFdTZdqOgtBRr6FyFEJd5A5hZ1apkvercWRuFU01Ct4s4Gmm8k3zfFLuGpscAwnYeo
	UFMhCwZKc7aIUhZAH0j8qYKg0Lcd6a58GO0N767DCd+nty8h454g4DlLtf/6huI/DUPP2RdnHL0
	fBO6Rg8YOCFrLIJAbvuYaZf+PUoQ8t9QfooKMGNgUofXSyi2Azt17DPM3E0jXBO+EmIwWa
X-Received: by 2002:a05:690c:a65c:b0:8b5:3578:f44a with SMTP id 00721157ae682-8b91920a95bmr16483897b3.37.1798086689552;
        Wed, 23 Dec 2026 20:31:29 -0800 (PST)
X-Received: by 2002:a05:690c:a65c:b0:8b5:3578:f44a with SMTP id
 00721157ae682-8b91920a95bmr16483847b3.37.1798086689071; Wed, 23 Dec 2026
 20:31:29 -0800 (PST)
MIME-Version: 1.0
References: <20261223174055.3311715-1-Kanksha.Paturi@windriver.com>
In-Reply-To: <20261223174055.3311715-1-Kanksha.Paturi@windriver.com>
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 12:31:18 +0800
X-Gm-Features: Aa3M54rKyg7rhFsdrOHW7-VIqTpwWWonKvyLqFZkCHsVVf6sgYyiDCYF8lQtRps
Message-ID: <CA+s=J=zVcHZjNOZ4xDBpwQ1ihe6F5ZRVLQjAzCDcG9gkO6ZOUQ@mail.gmail.com>
Subject: Re: [oe] [wrynose][PATCH] php: fix build of the bundled xxHash with -Og
To: Kanksha.Paturi@windriver.com
Cc: openembedded-devel@lists.openembedded.org,
        Sumanth Gavini <sumanth.gavini@windriver.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: CffUBy3XX--Mgx9lCqpCc-En9MUkW5Ec
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAxNyBTYWx0ZWRfX49GToKWNDCQH
 mubaMyrmHggg0Jf3e+TRVK+ASM7eGu/IMumYBOUqhq4j6PZMWeXglER0AYPd54RiW1rbnopt6+W
 7RTsUH31jKI60jAb8CklqdZycel7V4A=
X-Authority-Analysis: v=2.4 cv=Q+NHcI2a c=1 sm=1 tr=0 ts=6b2ca022 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=Q4-j1AaZAAAA:8 a=NEAV23lmAAAA:8 a=67BIL_jfAAAA:8
 a=EUspDBNiAAAA:8 a=t7CeM3EgAAAA:8 a=MqCT-5YsfZjNF8GlNnwA:9 a=QEXdDO2ut3YA:10
 a=kA6IBgd4cpdPkAWqgNAz:22 a=9H3Qd4_ONW2Ztcrla5EB:22 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-ORIG-GUID: CffUBy3XX--Mgx9lCqpCc-En9MUkW5Ec
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAxNyBTYWx0ZWRfX6ohlRyHjHusj
 gfvAYv2iKuALjZqv0Fg+7hsMENrH8QX72gtKMx35xQc8EL+ZEizMdmIJecrex3wBLH/l9V+c2Uf
 3FOEne85V4lBkIbROcN2AdVpsMDYfuEnDiWZfc6seuoYQJ2pgHBMF6+U2Ep4nX5YyoQfT/2AKMY
 7SWatQO5Zpff7nd2n7CLnRc/vF4LJEE9oC9+rrVD+yaasFGRvdMp1xq2k/ZjulvlwOQzkrc3W3l
 /SieKYD1A4qxmsGWk9dBYjBQu/AWaFHSKn/kCh7ROwl8kQPCj9qw72GKXqV244eq4LrFY1iGzRh
 F51JkQGnomiNcbUFu/tK0dU56lqOzGxC4Px8FCZiuk2cbBLRS8Aio2Y33IzGs+Fvk9Ru9luWY9/
 uYtBBMqtLsYg/e3vxGmiAh/USw4+AtXw0Ty7/TBjwsQGltvRG4PRYljW0zvNhYadE+OkiJ6a2cd
 wXjNiCdcah9xtSrc7+A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240017
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 04:31:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134980

It's in my branch:
https://git.openembedded.org/meta-openembedded-contrib/log/?h=3Danujm/wryno=
se
and part of the pull request I sent out this week.

On Thu, Dec 24, 2026 at 1:41=E2=80=AFAM Paturi, Kanksha via openembedded-de=
vel
<Kanksha.Paturi=3Dwindriver.com@lists.openembedded.org> wrote:
>
> From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
>
> With DEBUG_BUILD enabled, php and php-native fail to compile
> ext/hash/hash_xxhash.c with GCC 14 and newer:
>
>   ext/hash/xxhash/xxhash.h:4786:1: error: inlining failed in call to
>   'always_inline' 'XXH3_accumulate_512_sse2': function not considered
>   for inlining
>
> The bundled xxHash marks its XXH3 vector paths always_inline but only
> reaches them through function pointers. It drops the inline hints when
> __NO_INLINE__ is defined (-O0, -fno-inline) but not for -Og, which
> can't be detected at compile time. Upstream xxHash closed this as not
> fixable in code [1] and documents XXH_NO_INLINE_HINTS as the way to
> compile with -Og [2].
>
> Define XXH_NO_INLINE_HINTS when DEBUG_BUILD is selected.
>
> [1] https://github.com/Cyan4973/xxHash/issues/943
> [2] https://github.com/Cyan4973/xxHash#binary-size-control
>
> Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
> Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
> (cherry picked from commit 8214a11d320dff9121ec622b45b2d1fbeeb71473)
> Adjusted for php_8.5.13.bb: the same CFLAGS line, applied to the wrynose =
recipe.
>
> Signed-off-by: Kanksha Paturi <Kanksha.Paturi@windriver.com>
> ---
> This keeps wrynose in line with master by backporting the same fix.
> The flag is only added when DEBUG_BUILD is set, so normal builds stay
> the same.
>
>  meta-oe/recipes-devtools/php/php_8.5.13.bb | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/meta-oe/recipes-devtools/php/php_8.5.13.bb b/meta-oe/recipes=
-devtools/php/php_8.5.13.bb
> index 0fbcfd6ea2..55dcc07786 100644
> --- a/meta-oe/recipes-devtools/php/php_8.5.13.bb
> +++ b/meta-oe/recipes-devtools/php/php_8.5.13.bb
> @@ -127,6 +127,9 @@ CFLAGS +=3D " -D_GNU_SOURCE -D_LARGEFILE64_SOURCE -g =
-DPTYS_ARE_GETPT -DPTYS_ARE_S
>  # default when cross compiling
>  # See https://bugs.php.net/bug.php?id=3D60109
>  CFLAGS +=3D " -DHAVE_LIBDL "
> +
> +CFLAGS +=3D "${@oe.utils.vartrue('DEBUG_BUILD', '-DXXH_NO_INLINE_HINTS=
=3D1', '', d)}"
> +
>  LDFLAGS +=3D " -ldl "
>  LDFLAGS:append:libc-musl =3D " -lucontext "
>  LDFLAGS:append:riscv64 =3D " -latomic"
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#134974): https://lists.openembedded.org/g/openembedde=
d-devel/message/134974
> Mute This Topic: https://lists.openembedded.org/mt/122914190/3616702
> Group Owner: openembedded-devel+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-devel/unsub [a=
nuj.mittal@oss.qualcomm.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
