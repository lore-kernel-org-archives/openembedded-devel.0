Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4919.1796800642256195099
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 08 Dec 2026 23:17:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=gDTtmF+U;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=Chel5rLp;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9203U33945829
	for <openembedded-devel@lists.openembedded.org>; Wed, 9 Dec 2026 07:17:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	shGausuc5z+CF+Qn3qoLNJGWnX5qB7zDaoLLahAEuB4=; b=gDTtmF+U3PP0XRew
	twXchC60kkxndym7zXtxDC9Hh1MV6yZKZrYwgeN8qErRqsBpNHmdhDRJSGhz5uI1
	PJHTylViNQzaOQfHMabPp1Mgpwx7dCwg9//EVWeJCFRihGa2n84vBAJEhJhaFdht
	9K746AwuIh24XatXudPD1b5Ixc4i71yM5NEStTbTy1rYJGQXpDba6SQKQjZBifvg
	EzXQr4tvlktMGggS6WUIanNNyQqiBCDaIUUj6c9IBBPAHLJJxF2Erbt+U6Ajvj0A
	SKjnu3d6+f9LPmp19rPhQLLQyYPF9m1zbxxjmYvQtNq4W9gJPx240gjYRxZI/ZVd
	TsORiQ==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtms0pf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 07:17:21 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b501e92b97so7757157b3.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 23:17:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796800640; cv=none;
        d=google.com; s=arc-20260327;
        b=HJjTocXqKGogNKJTMeF89PH7rabYxzSBSsLD4ProY9ho0miHE5wwewDsC0/fEJ2AZ8
         V0DM81meQSF24C8/bs6MyQkF2zcKU4jgXWePKoJTFnClsuwdwoN6A6767+jjKNN5phjZ
         dAr38JJLYj7OP47FiTKC30LUSwt5y/6Rlb6nBhErDi+6eGNmOqPqfXZmilR+mLCGFS/o
         g1AAA5b1F8v6FD9s+xnmo/c0YCyqjLu3J4pUjMrAYjpVVWNcIkFtokBv3dfW2RTllPuX
         S0LQhLwHAYzzEieUXIymGeG0v8lKX7N8bjVt2tUQn3xmonaJsdRe4MA7RzGIGzq9HgnP
         3dhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=shGausuc5z+CF+Qn3qoLNJGWnX5qB7zDaoLLahAEuB4=;
        fh=jgVeGHrozm8azKL2HVjLSMHDfxbMwjDO4mq9stzUw5Y=;
        b=Ga+dDuZU1QlaGY9Sy/KND3aYr12MCubT791mAbqIiAvNqDokTfNoBzUsYa/Y/j4kw5
         O779CeTdxCdAQt8A3O9x26aKV7Tg5mUxj1P4NQdy7d0LY0YKm9oJDEh1Fp81IwuWM9Tm
         L5kNjlJZDB2IQ4QUZ0XrbCHmXu4LuYPDU8clQyLzQpp0oxYhgmsYmuK70XThBciMvc5/
         TLfITg19BEQo52hTzvsRQ+tQysyYqCc2TJzNQpwTcd2hIZCjvCk2md73BtlrDyaQd1+I
         IkheLN31yZ4d0vL54Q1cVEtOVix/hqTLzfdjy5vKvxVqkfH0IHfIo8NbI++YdpdZyX71
         uxLA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796800640; x=1797405440; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=shGausuc5z+CF+Qn3qoLNJGWnX5qB7zDaoLLahAEuB4=;
        b=Chel5rLpDjRe0W0/bcUrX/H58s1ps+RZEH7iPmkovs2FMgupkzWJZDbC5MNqQaJS7u
         Z9NdnyGjngRxlELTt9ujb8Y0RSo9BFnAl+w6u2mbAX990RAgyU9V5lCPjTxOpklwoFZo
         HMvjXxJmixzZgKCxYgzQ5Kpv+7LRPuqpkwXSwhh+o5WygrAFdLwkrGW0Xtzra01wdRd7
         CaF2hFDGe2Tj0MjJrnOkF61Znt1mFESzFzddg8HG9u4si5J8fqydS+3m0TLzZk8okKFU
         Ts2iMmAPsE+k6UMQIOOb7DpViW+tKAsx8x2uWiYHvnjwArmBPaa39HgggPGH2p5TuSJQ
         pBlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796800640; x=1797405440;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=shGausuc5z+CF+Qn3qoLNJGWnX5qB7zDaoLLahAEuB4=;
        b=OuJJ/AcKgJPpUEIrw7ai/VgfAC5vvgDH5t07rruU+y+vA0AvdHqN1nPPTzBcnZ4DEg
         ZBFtHsxbxeJtmXWlRsbCKQCxw8sWkFHhhdEDt1ShyhnyC9rKJ6LsmB8E/bCBiB3iD3uR
         xze1Xf7EWcwMZ4e2fhKjEFkVO0vPSWcxNt9nv9ZTqFur9LEpmr7IVYubUcIyCen7Q2Ub
         iIyVcYPMDyw7+v9NPTwAI7VML4HkRG6yJeJwNG/WV+PuuS2jEW90EVltuveX8q0xBqCn
         lADZyOwdpa+BqDCCjVnec0GsklFzRW+JHk763hMLjnWSH4jYWWeWjg3Ym4+/Qu2AdgJm
         xZog==
X-Gm-Message-State: APuU4Z9Mt5syl1+lZfjZ8vEwIsZCwrDgbDLpQalYsObHTZ4K5L6P8GK4
	2Oso8wJ3Csd5zup0TiDOLTIxnIIUTssYhKyb0gSnhUb27v6CWf/7hUBI9cOzTuYBHKbMXhDuYZR
	f7H/vi4VURUhZ5iyTd4HaQ770WneKu7WStYuUtF4G41iJXtyogpoVwEj7wUsAHBV+5j+avrGnyH
	0gP0IQdeAEW+sU3uzzYoGHjC90Noe9DFxUplIGgbmgiOQjsrz21yGSpHT/5Zc=
X-Gm-Gg: AZFdTZdYzHYd4GtDvIZYV5uWxz2jZ0HLzaJgzMWyLtCnMDbGWHVzovrbvLPEjyT7sNz
	wIfFN4Csg9Xvx8O2MdVJt2BG8erX9Pkzl9nP+IHuM+OEuq8mvukA7r8QYUBVw40bfMl7vleRXd6
	5DUt+0LvA4yClCRxyaHYPP2Buj53H6IuIGi//X+Trjlf91UT9CEnBay6JRMQ==
X-Received: by 2002:a05:690c:6604:b0:8b4:c545:7c67 with SMTP id 00721157ae682-8b735b6fa6emr7449017b3.92.1796800640122;
        Tue, 08 Dec 2026 23:17:20 -0800 (PST)
X-Received: by 2002:a05:690c:6604:b0:8b4:c545:7c67 with SMTP id
 00721157ae682-8b735b6fa6emr7448937b3.92.1796800639596; Tue, 08 Dec 2026
 23:17:19 -0800 (PST)
MIME-Version: 1.0
References: <20261130082811.124016-1-sympthicode@gmail.com>
In-Reply-To: <20261130082811.124016-1-sympthicode@gmail.com>
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:17:07 +0800
X-Gm-Features: Aa3M54p-tbtQyao_MpbNLO9Az4V31xMzbNWRWNYpjiwr3TNq8fv4OrvRtZScVXg
Message-ID: <CA+s=J=wUJcxLV-hJsjkJSSFCz5umuSCLFgUa1FVbzDETm1A3gA@mail.gmail.com>
Subject: Re: [oe] [meta-oe][wrynose][PATCH 0/2] gpsd: backport upgrade to 3.28
To: sympthicode@gmail.com
Cc: openembedded-devel@lists.openembedded.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=EvZHPicA c=1 sm=1 tr=0 ts=6b190081 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=yby2R_YiAAAA:20 a=Q4-j1AaZAAAA:8 a=EUspDBNiAAAA:8
 a=H_LH0Kuu3aio8AExJBYA:9 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22
 a=9H3Qd4_ONW2Ztcrla5EB:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-ORIG-GUID: -a784axPs6DAXnge_hrxXbWbowZDLpUV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNSBTYWx0ZWRfX1/vAPa4Rr4RZ
 IELLQRHu61HKslKccV8I7Q8k1UCyqhyfBWlXlJlCeOBVj2uhNAc12/Er2MrGKmIjvJh2+pwSLdP
 M6etUa6Ui0LLTpavOBipqk22sW5SNMo=
X-Proofpoint-GUID: -a784axPs6DAXnge_hrxXbWbowZDLpUV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNSBTYWx0ZWRfX/fibYpjkRhN1
 7lG4zQV3WtK8SUdkwFfS4JOsK7BYrbOyTO2OsiR8WGYZVyqIeqV8/2VyEg5ieHggppko/BmmVN2
 fwROnuIIH2aY14YOUBR7JkTBpe4Ch+jvVO0SmP6FroszxDNn/E0dec3uGoiilf389ADnw764b8L
 aA3pVEPgUImJredTPM9P2uyl/IgM3tW+pgDHMl2dN/rQ+jUnuNpdo1NuE+PIBjs41PV9hbly6/0
 dw80NLvMYZWzCaJtWZDJm0NlLp8JEjWIGpxsoS6UsnR5ymEGl6DYsjKRIutdCyzNeigCRm07BlT
 NG7Aq/01AEV63NsT3JXHhMpZCkM7M4Sl54G1kO9r4ko/0zKavUKxo0gSU79FJKO0nxMLUUi2qV0
 h4vFbmYVL7GRdf0qL4/miFXnODr9m9r3KL6qMPXhyez4YDhsvJ11/xGFN0EQoGSWpGoCsHmkAVc
 gRNgN3bnIEyCofQq5Rw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015
 lowpriorityscore=0 adultscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090025
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 07:17:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134250

Hi,

On Mon, Nov 30, 2026 at 4:28=E2=80=AFPM Krzysztof Kaszubski via
openembedded-devel <sympthicode=3Dgmail.com@lists.openembedded.org>
wrote:
>
> Please backport the gpsd upgrade to 3.28 along with the follow-up upstrea=
m
> version check fix to the wrynose branch.
>
> The gpsd 3.28 release includes upstream commit 8f7a59f7
> ("include/gpsd.h: revert shmTime Sec fields back to time_t"),
> which restores the 96-byte struct shmTime layout on 32-bit architectures
> built with -D_TIME_BITS=3D64 and fixes SHM compatibility with chrony.
>
> Commits included:
> =E2=80=A2 2b91faf222 gpsd: upgrade 3.27.5 -> 3.28

This isn't suitable for stable branch:
https://github.com/ntpsec/gpsd/blob/bfbe7280f8d01f6df63fe982be916f76b194250=
e/NEWS#L22

> =E2=80=A2 ceb3fd7abf gpsd: Fix upstream version check

This isn't a bug fix and we don't usually update version on stable
branch, unless this regex only checks for stale/LTS versions.

>
> Thanks,
> Krzysztof
>
> --
>
> Khem Raj (1):
>   gpsd: Fix upstream version check
>
> Krzysztof Kaszubski (1):
>   gpsd: upgrade 3.27.5 -> 3.28
>
>  .../gpsd/gpsd/CVE-2026-58459-1.patch          | 48 ---------------
>  .../gpsd/gpsd/CVE-2026-58459-2.patch          | 46 ---------------
>  .../gpsd/gpsd/CVE-2026-58459-3.patch          | 58 -------------------
>  .../gpsd/gpsd/CVE-2026-60122.patch            | 45 --------------
>  .../gpsd/{gpsd_3.27.5.bb =3D> gpsd_3.28.bb}     |  9 ++-
>  5 files changed, 4 insertions(+), 202 deletions(-)
>  delete mode 100644 meta-oe/recipes-navigation/gpsd/gpsd/CVE-2026-58459-1=
.patch
>  delete mode 100644 meta-oe/recipes-navigation/gpsd/gpsd/CVE-2026-58459-2=
.patch
>  delete mode 100644 meta-oe/recipes-navigation/gpsd/gpsd/CVE-2026-58459-3=
.patch
>  delete mode 100644 meta-oe/recipes-navigation/gpsd/gpsd/CVE-2026-60122.p=
atch
>  rename meta-oe/recipes-navigation/gpsd/{gpsd_3.27.5.bb =3D> gpsd_3.28.bb=
} (95%)
>
> --
> 2.43.0
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#133435): https://lists.openembedded.org/g/openembedde=
d-devel/message/133435
> Mute This Topic: https://lists.openembedded.org/mt/122512171/3616702
> Group Owner: openembedded-devel+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-devel/unsub [a=
nuj.mittal@oss.qualcomm.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
