Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3976.1797566386482819621
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 19:59:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=Jl/PMDhr;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=FdraRrho;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bmbh4144787
	for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 03:59:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aT/9uG5CrEuJSleA/WqKuLbmQ1WxAb1Pt61DCqKoc+8=; b=Jl/PMDhrdiWKt9S6
	/GSptQzDo0OaDRhBoj/+zjFr7xPmHfaVf9Givqj1f+A5daEDeW2zcNgtLvrYro7o
	DrVR0WtUhtDnKAEjjCSBlOqz485xOYWFX5WnWxBWa+yriQ5mRd3Untdp2ErxbPfy
	UmVxVhxg8MQvhb9urY3umcFBzJ/3qSXPdl1qbZcmMrKaMyrHPSqjDTCryZAlJChl
	Wr8Qrwrl4edW82i+ohLpItw88gt0sqqqvCGV0p3UsuQiUaUvfg3BBb13fftBrNQ2
	3iXDFyeneA/9UBJLM+UEvKYeKLxNBiaPkiod40jU2narRfcWrvKKXnqNv5Ajo1mI
	6dmWXw==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7h9nwf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 03:59:45 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b51464f007so22723447b3.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 19:59:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797566385; cv=none;
        d=google.com; s=arc-20260327;
        b=LyF2UXgG0Bq0IrMXW7FCTMHGnR/LvmSXyANAp5ybIH724TOOs+vPdypDWCgnoXHn4Y
         nkb7lVw0ktB6INpGbdxN3sy3zeh3b9YpQZItB8S22OxOC0mxkwgPgKh868qrEch+KRvh
         G71IoRQd4zVACP9WD/FzCn8nIXhEDJJXoR13OENnUHRnlFJTpEskGDO2c552c9AvgBnx
         rfOVkbu1Jq0KkGa1uQ+W73++O5dPV01unmTFiGvX9oZNrQAGxN3K3Gy40fDDy8DT1EsB
         SBVANKeqIrJKGwRKQ4jyQzgM/rBQ+OhZkYPpMDK5/0oOQD3HfDPMezjXrIBd+YkChEa0
         FvvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aT/9uG5CrEuJSleA/WqKuLbmQ1WxAb1Pt61DCqKoc+8=;
        fh=jgVeGHrozm8azKL2HVjLSMHDfxbMwjDO4mq9stzUw5Y=;
        b=E0bHpmJBkL0gZfk6/6Xw9wYD2eerOi2Zq+XrVKpoomSi2eIpqZdQLI5xz8Kiv6ZOrM
         gK1k7uq9jd5QV07ep4ygi56LtKtaLHH9rgL6VaQVvysgW304MLes7XW6WeM3hYwNCoPX
         V/g+Zg82r9TxZRZfYH4OGqtF9CJm1ZUmJy4lCaqxe+DLMAvw93vVdEO+XZO8SVLWdlKg
         FEESvl791GedeMCB/++LVSgxeDzA0PX52M8F78TnRWQvd41eyoFZbj37FP4cJnPp9uf9
         VztJgEKKkDDHVntC51EUh70ZjaM1y7NI24hEAHrM1wGr4XKH8wi1nQ85ztnxvhlVCL20
         kpkA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797566385; x=1798171185; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aT/9uG5CrEuJSleA/WqKuLbmQ1WxAb1Pt61DCqKoc+8=;
        b=FdraRrhokN0DoCyrHSGWAizprTDUGC/1s3TYyfbnhYzHNpYpfJtmCOBTUzAt+eozfc
         WkGEVvYDCFCp5VSdyWuqJvMj7GYlQIMM9bnrwhnZuv8W8LmYmv7LpwalIsC4H4fyPKJq
         RMWHEE6Lr1b58IeWCQoP1oButvxyrO4vvctfA1trtZxoy5BbBKrtlvuuhCChF5g3zyVA
         lWUg4KqSKDGlwgO/oByXMYDb80G26cQYQ/PB21DuaRIOiqlZ/yLF5Ksc9PeSuJmI0b7M
         KfIln2D84TwQuq7VOl9NrHlSw1C0uD6qkX4DOkhNNgtuM8okhgcA8Zito47zxOHb9SNd
         8q0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566385; x=1798171185;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aT/9uG5CrEuJSleA/WqKuLbmQ1WxAb1Pt61DCqKoc+8=;
        b=MYR7N1DDmiqja3gqBgbTlmvQe8WF3x96veOgHwf3dZtE9qwN0VsT2ooKOopP2qlspL
         7g2Td4ru2qoIwxvkF/rVWB7bGS8hEirhRhkz0PK/+CLbgbAhL96qR8iaF5HXgU7uiK+G
         w4gQ8wFgAKSCWP5foFZ+MajiolDWRw0TcIrPcNAtFnvF5rSihorygTCDg0E8o60wpfNO
         F/sf1C2PrpwLWwqPeD71PKPIoC/My+QMw5UGRPDl5AtpAJaKBd9kU1wM1YZGsLTr3bi/
         a9TCYCV+9OUZ7gpnEHkfG6V8dpHJRM69INdy9+asodEC+R1LkyKrv3tclAHQ57p+FPX7
         afKQ==
X-Gm-Message-State: AB4q+uH5dwEAPIA3ZLzOZiqUejiN+EHf+aaJ084GtlEYPnoyZb/mvSd7
	PgsrJgrz0I/l5Re+GkTyFM3RpQ93Iay4j6JBukjkU9D3fzKgcCyTcQA4Qxqb9R7Wkha9kJ8vpGx
	Ln/UCI9b8xqRUDou393gkTns1CJvC42trrbQJNzpP3fMBt2vIxZ0g96UFoJEt5kw3YtS7Jl+N5i
	Um6+MwXj1XU7mhceB2tIFmtpRbrZ0DLNlY9pPeKd7/7w+yb2uVGt+Vz3Ir/vk=
X-Gm-Gg: AZFdTZfFmC/Z5u62DrpwZ+EDzkaEj1zqP6qM/i6RjXAqzmooXU9kl3i51l/4JXq76z1
	ToErcfSmFC+ldgBY+duUSpP429gbEzpe86HWuHRwh/4hcvTFdwh54ng0ggxYHa4jbnci4RjqcPd
	kmfResTufQue3vJ4umUta9M23H5Dd0JQXDWbVEUWdfquLo6mD+aPr1Rx6C85SWVDdZ1IB4
X-Received: by 2002:a05:690c:fcc:b0:8b2:e7dc:dff5 with SMTP id 00721157ae682-8b7f3d4ed8fmr2729027b3.50.1797566384504;
        Thu, 17 Dec 2026 19:59:44 -0800 (PST)
X-Received: by 2002:a05:690c:fcc:b0:8b2:e7dc:dff5 with SMTP id
 00721157ae682-8b7f3d4ed8fmr2728927b3.50.1797566383853; Thu, 17 Dec 2026
 19:59:43 -0800 (PST)
MIME-Version: 1.0
References: <20261209083729.128355-1-sympthicode@gmail.com>
In-Reply-To: <20261209083729.128355-1-sympthicode@gmail.com>
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:59:32 +0800
X-Gm-Features: Aa3M54oeIBvpC0JQv9V6JZJmdTpDsgAoHl697UeBBvSjZFRaCecoe3QRoWGPofM
Message-ID: <CA+s=J=wJCJjyAkznXDQPhT43v=hS-H8Wg6CPZxBRzMgh+E++8A@mail.gmail.com>
Subject: Re: [oe] [meta-oe][wrynose][PATCH] gpsd: fix time_t size on 32 bit kernel
To: sympthicode@gmail.com
Cc: openembedded-devel@lists.openembedded.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxNSBTYWx0ZWRfX/u0K9YRW/PDQ
 YUQkYlW99lOSxrn3tzXe/Hu3eWgX0nYl2vYhLkU3NFxLuD2ruTzsYnLqaFnLSdwCJQsrHDpLSJz
 3kC7EhRubkyc45LIMfQB76s/7gTSi0GPOg+xZgZICyLPh6kbVZGi1WRti1V/pBJtrsFCA0XxnWx
 JYgDTaSFx8R4SRktdbzKZXInIs1ZXEkDUKHjbg6RfXYQKAW0iqjeNmumZuBMTtO+WHDqSh+JKZ8
 EUsSGkmBh3/JdgVTBAWjVcAwt0L1QUwydjw+boTO+mYpdW0HgqdTt6KOCePqjSyChACE2+AUz8H
 XhaC6D8S/RUb0yYFfS/3La2PcXv92jOI8MsjHu/TRI4q2euvbxctbOYL5BR8aU1cCD1HEfLGbC8
 5IPW6HVO5b+xqmmXDRZ7LVvh7kR4rVv/VOoJZwEm2eBcf9qBsXu+ZoA6TzyWzvrA0GTGIwANMzn
 n6GjThYZBaj+GERoMTA==
X-Proofpoint-ORIG-GUID: q_ElWOaaKOlcGr6LNkn_17J7ALGqhYnP
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b24afb1 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=p0WdMEafAAAA:8 a=Q4-j1AaZAAAA:8 a=pGLkceISAAAA:8
 a=92nO639oAAAA:8 a=EUspDBNiAAAA:8 a=xZoeX2hMegBtYfR34CIA:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22 a=9H3Qd4_ONW2Ztcrla5EB:22 a=pN20C1INMN7QP9mcRVHm:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxNSBTYWx0ZWRfXzk29IpGJoEWT
 HBMFwfa39C/RmUxlmZSAxBSUJ5yllGV5TVvXoXnhy24UxvEl5vRgcTLzryQm8GlNI2YeLDZMnTM
 EqbitEsc6T4EDkkXqTdLkuL9oNGkf1A=
X-Proofpoint-GUID: q_ElWOaaKOlcGr6LNkn_17J7ALGqhYnP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180015
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 03:59:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134629

On Wed, Dec 9, 2026 at 4:37=E2=80=AFPM Krzysztof Kaszubski via
openembedded-devel <sympthicode=3Dgmail.com@lists.openembedded.org>
wrote:
>
> Partially revert upstream 42309b8f, that includes:
>
> "include/gpsd.h: revert shmTime Sec fields back to time_t"),
> which restores the 96-byte struct shmTime layout on 32-bit architectures
> built with -D_TIME_BITS=3D64 and fixes SHM compatibility with chrony.
>
> Signed-off-by: Krzysztof Kaszubski <sympthicode@gmail.com>
> ---
>  ...e-ntpshm.h-Partially-revert-42309b8f.patch | 52 +++++++++++++++++++
>  .../recipes-navigation/gpsd/gpsd_3.27.5.bb    |  1 +
>  2 files changed, 53 insertions(+)
>  create mode 100644 meta-oe/recipes-navigation/gpsd/gpsd/0001-include-ntp=
shm.h-Partially-revert-42309b8f.patch
>
> diff --git a/meta-oe/recipes-navigation/gpsd/gpsd/0001-include-ntpshm.h-P=
artially-revert-42309b8f.patch b/meta-oe/recipes-navigation/gpsd/gpsd/0001-=
include-ntpshm.h-Partially-revert-42309b8f.patch
> new file mode 100644
> index 0000000000..ab93244e26
> --- /dev/null
> +++ b/meta-oe/recipes-navigation/gpsd/gpsd/0001-include-ntpshm.h-Partiall=
y-revert-42309b8f.patch
> @@ -0,0 +1,52 @@
> +From 8f7a59f768a87d45f546643ec7ea0546be4e0dbf Mon Sep 17 00:00:00 2001
> +From: "Gary E. Miller" <gem@rellim.com>
> +Date: Tue, 30 Jun 2026 20:32:13 -0700
> +Subject: [PATCH] inclide/ntpshm.h: Partially revert 42309b8f.
> +
> +Armian uses 64 bit time_t on 32 bit kernel, but does not
> +set _TIME_BITS.
> +
> +Upstream-Status: Backport [https://gitlab.com/gpsd/gpsd/-/commit/8f7a59f=
768a87d45f546643ec7ea0546be4e0dbf]
> +

This patch needs submitter's Signed-off-by as well.

> +---
> + include/ntpshm.h | 18 +++---------------
> + 1 file changed, 3 insertions(+), 15 deletions(-)
> +
> +diff --git a/include/ntpshm.h b/include/ntpshm.h
> +index c8d5128ad..1c118525d 100644
> +--- a/include/ntpshm.h
> ++++ b/include/ntpshm.h
> +@@ -1,5 +1,5 @@
> + /*
> +- * This file is Copyright 2015 by the GPSD project
> ++ * This file is Copyright by the GPSD project
> +  * SPDX-License-Identifier: BSD-2-clause
> +  */
> +
> +@@ -39,23 +39,11 @@ struct shmTime
> +                  *       clear valid
> +                  */
> +     volatile int count;
> +-#if defined(_TIME_BITS) && 64 =3D=3D _TIME_BITS
> +-    /* libc default time_t is 32-bits, but we are using 64-bits.
> +-     * glibc 2.34 and later.
> +-     * Lower 31 bits, no sign bit, are here. */
> +-    unsigned clockTimeStampSec;
> +-#else
> ++    // time_t may be 32 or 64-bit, depending
> +     time_t clockTimeStampSec;
> +-#endif
> +     int clockTimeStampUSec;
> +-#if defined(_TIME_BITS) && 64 =3D=3D _TIME_BITS
> +-    /* libc default time_t is 32-bits, but we are using 64-bits.
> +-     * glibc 2.34 and later.
> +-     * Lower 31 bits, no sign bit, are here. */
> +-    unsigned receiveTimeStampSec;
> +-#else
> ++    // time_t may be 32 or 64-bit, depending
> +     time_t receiveTimeStampSec;
> +-#endif
> +     int receiveTimeStampUSec;
> +     int leap;                   // not leapsecond offset, a notificatio=
n code
> +     int precision;              // log(2) of source jitter
> +
> diff --git a/meta-oe/recipes-navigation/gpsd/gpsd_3.27.5.bb b/meta-oe/rec=
ipes-navigation/gpsd/gpsd_3.27.5.bb
> index ed16ee4fc1..b63a6c43c7 100644
> --- a/meta-oe/recipes-navigation/gpsd/gpsd_3.27.5.bb
> +++ b/meta-oe/recipes-navigation/gpsd/gpsd_3.27.5.bb
> @@ -13,6 +13,7 @@ SRC_URI =3D "${SAVANNAH_GNU_MIRROR}/${BPN}/${BP}.tar.gz=
 \
>             file://CVE-2026-58459-3.patch \
>             file://CVE-2026-60122.patch \
>             file://gpsd.init \
> +           file://0001-include-ntpshm.h-Partially-revert-42309b8f.patch =
\
>             "
>  SRC_URI[sha256sum] =3D "409873f5048462ef1ac413a51ab35caa8b50b31be62b3347=
bee1cc2994e7c649"
>
> --
> 2.43.0
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#134251): https://lists.openembedded.org/g/openembedde=
d-devel/message/134251
> Mute This Topic: https://lists.openembedded.org/mt/122668435/3616702
> Group Owner: openembedded-devel+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-devel/unsub [a=
nuj.mittal@oss.qualcomm.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
