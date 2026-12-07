Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10242.1796622257915829909
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 06 Dec 2026 21:44:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=VBR//5Ki;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=hstKkxYZ;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746KnN1962688
	for <openembedded-devel@lists.openembedded.org>; Mon, 7 Dec 2026 05:44:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0Nl53f96os5CuJhTxoeyfgf/NmkIRFMIiTFgehzROTQ=; b=VBR//5Ki6p6ez3m+
	0jK/tpMKlq5IYC4h1NSdeLSvtokuUho58qJf22NvNq9IHpmIkUm2aZSWPWvBwc/l
	d3ZSTH/EH6OAx+M4UJaFU9LhbRAUe5R2DpLz9SfJaf2wQnoYCrus+vRDWoPOrYLO
	lbMpCy6Gs3q+tnRao3GJ7oPJtgpIIqxx3r8sjHd2n1lyY77T9FOVG1ivhIiR3hka
	XWJdJ7DEEEManwglaipsM46C+NN/AIp3Kjg1mZ7WPmnGlz+xTcdPUYWTYyizC9AG
	ggg6QpD/zTtwO7M1tTVwOm337z0KXEchuS2JkwRzbnsuvlw9JMm5+K6e22YFJmYf
	aqBYuw==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs5saq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 05:44:16 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b4f7d6b98eso45590737b3.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 21:44:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796622256; cv=none;
        d=google.com; s=arc-20260327;
        b=IA5oa8iY4XVEGS/zAVIyW4LvBef+60pbRfVP0+VUYO1D01yAII2ovLsDfP7+Kx2bNK
         dxiO49moSYCK2IiazhD00ccRJDknN4aUWY7h3cp7/yIl4aBpkVrfMxMFI2hbwLJY5XER
         Gs1saq+6pfFH//xXF/pnLwdNBCkLr/wVKmXPuyZYb+PwUQUXy3FuF7QvmM9n1Gm6fSAX
         kFZZA3nskf9EB+DIcvf9j9nf7kgAxOKm7FwgF6vZOOwev/my0ttRIkt4ptK2MWduMkZc
         w+bNlyaWW71UQXsCWsryBLBb9Az7xuA2MxAyViOPDZGCf9+ZCeoy01G2r6VckBhEnpqk
         6lAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0Nl53f96os5CuJhTxoeyfgf/NmkIRFMIiTFgehzROTQ=;
        fh=dyb8jzX7311e8vtxhwNxZaiwyZNqo929jCKnFCNX2BM=;
        b=p39hKrzc/cxsBtuKX+lIHkmXvg4hW0N8T7Ks3zdCrE0bZtQ09GdYhHUF9eBsANhfcM
         WPFkVOJ2vU6Uy1tQu4SZv5KprSRI3lOsMHVP0v18fMmcXhqKBQ10Ad+26snA/3YitYnZ
         9AKojH1v87Dg03PZPlIxYlJqbDdlqNTwol85UhATVeOi45MBBs7hFkchF6UTfVqqecBJ
         1sbXcjRUjImsfZSMVvf6/B9Xq2Dx7X4piNBjsnaF6opbwOpnA6PTfZGDQOW/hWh43yZK
         8In+j8TCxOpXE4fG76wA5cZZaQl5LhSHNqhW/pKmcVcXEUc6cBhrNdDSUz+zuHYUlbpz
         c9ow==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796622256; x=1797227056; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0Nl53f96os5CuJhTxoeyfgf/NmkIRFMIiTFgehzROTQ=;
        b=hstKkxYZ39Ke8pQLgxTwFuqddzaCTjDMhVa/y0qWomb0ZMUBmmfnzV0K/qCWTFKufr
         v4ak0iQE2EaSUvF8knUdh3sv/0r7G+4urY/ZogrOLp2yQhU2dqbDgGjTOzeusMPk/ACS
         ftGQjrpO6ymXTRPQxMtgWpTB/7o71PuVxybfIdu1bC8/k5X90xUYFTg+KyqGPeOHJxYy
         /x+VSUGtL447E9uPb6XQsaQK8XOxsBm/b8i3PhQG6C89ETmKEjFiLFZmGeJ0Lsd0VFcl
         Wf9CUkkkYTZeBJhA+t1YfoMGbcwlx549sQ8pxUp0eA2Gz5Lk8Fcs92eveXsSR4ksQgqn
         ANxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796622256; x=1797227056;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0Nl53f96os5CuJhTxoeyfgf/NmkIRFMIiTFgehzROTQ=;
        b=BIlM4jsAHIlsSeHy1Dql1X5JHzSoR+j4Kz7Smf4bHK2Z0ggqU7pLbLFMTMxAvw9VD/
         RDCDlLntLso7LrST0kJYK6cYmX4S3AvH3IkqnLUhwy68hwXU0FRLe2HD121lwjFzvCZ1
         HTw77TIuCN1KIvFli6LhSqf7eD0p6I67+LHQlkzAkXFQB8ISQzQBQuYHSXhYMGuN4Yr/
         JmWES6R7xCcPH1TJCZHZOJkUXX3B7byILGsJp+q2cOxhgDasjQPb+iX2OTJAIzlzJONv
         b/QN+ClJxK0VYnOKr6y9xnvJHa21O3q0rHP1N2/YwLp6RbU6iz3D0+ne1BBlS7UHdxIF
         ChEA==
X-Gm-Message-State: AB4q+uEi7CRtItH6CxOOMPBqBrDKWJfH68zGEQwK2ajt6F1URtI39+wa
	cME/7Fsa3x4DHpx9UHAIsdTq4mQsTdaCx2tPI96bhUoQb+N4uwoXczqnRlZ+f9bymDFsctoS1bz
	6a+eqtlV3DogNJDXdf9tFxufVfta8TUfRHXqwmW8buv9yFNs2ZKczvQgCPE+IQG2qrCDfH0r1Ow
	ffzPN4bwq25azeH31lkR3O+xz/Zu8KS42BkrihmtNd1OaaJcHyIVG2kuc1zgt5FchGAW2fLYaSJ
	TI=
X-Gm-Gg: AZFdTZettwnH30vYjlDVeoG3PdwQNfEJ5mylu1n75utDGp9AwaeM2AWbHjX6Kn6dS7o
	Pyj3IVWI4tAb/zktoXK8rqYgAxTnhoBs9VCP/kydqf5EPft6oY3arMwYJ0Ev5JCmcuBTTLI/kWa
	neESgVNNs9aXN7Q9YfVSy53Sf3kefRRwD/eu4Vdktbp1tP2TketmG3sPbdWg==
X-Received: by 2002:a05:690e:80d:10b0:67c:2350:f9f with SMTP id 956f58d0204a3-67f7241ddbamr2521565d50.45.1796622255699;
        Sun, 06 Dec 2026 21:44:15 -0800 (PST)
X-Received: by 2002:a05:690e:80d:10b0:67c:2350:f9f with SMTP id
 956f58d0204a3-67f7241ddbamr2521560d50.45.1796622255218; Sun, 06 Dec 2026
 21:44:15 -0800 (PST)
MIME-Version: 1.0
References: <20261201074220.264375-1-rsangam@mvista.com>
In-Reply-To: <20261201074220.264375-1-rsangam@mvista.com>
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:44:03 +0800
X-Gm-Features: Aa3M54qr-4IxSAuilxm-I0qRsIjiXnAi6tDNnxE70jfQlFsrDbKnJkmPYlBhe2k
Message-ID: <CA+s=J=xT8XAbqpCMqZJtLt=HBSJHwqLzbChmOGwxcSnBg_0uiw@mail.gmail.com>
Subject: Re: [oe] [meta-python][scarthgap][PATCH] python3-pillow: Security fix
 for CVE-2026-59197.patch
To: rsangam@mvista.com
Cc: openembedded-devel@lists.openembedded.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMiBTYWx0ZWRfX5TGIVJ/bEkHu
 nfrFGRPw2Tq7yazUdt17QloCDB8ujPXEBAqb8QI2SqZPGaCHKIPmHJQsxpI4OQVKM72HtOaJfWV
 ma+KLHSuKZpKEkf3X7W2Yuod2W9SbE4etv1POoUdoHLNwY2WnmnHkPQa9v7bIQEXYU1tpWfEBZM
 7aWVYMg0Fg0dOr9C6elzD+j49gnt5kc2QhdHbizq/HuAewdye1yd+drZDiZbBey5GH+SLsFlNeX
 7NZ2dJhl3/DIgTfwPmMYBy/SARE5XeDkXGqIOzLEmGAA4E8PjJEwNhzOyMXWHbtlrNu6WxnqOGs
 OZnhcshP3JhI21gxfATKIaCAJqza6Pbaikf2UcH9HXvujVUsUYuihxlEaASMAcpmUy8TWkZOuIh
 EQIMyCGyjSZTNYA2AQ18Y5tb0WQDnCoFCsMqAXkwfKjZgwrQ8os6w7yg0PLYGvtE4lx8HpYW41e
 87yQ+lSyFYYnI2b3w2g==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b1647b0 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=NEAV23lmAAAA:8 a=xNf9USuDAAAA:8 a=Q4-j1AaZAAAA:8
 a=fk1lIlRQAAAA:8 a=EUspDBNiAAAA:8 a=HnNhdigEGLyTzuJFJ5gA:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22 a=9H3Qd4_ONW2Ztcrla5EB:22 a=U75ogvRika4pmaD_UPO0:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMiBTYWx0ZWRfX4rcorxU2UoU7
 N32SMnLeA9Lk10PhnuPlJ82LZIaMBh+CydzKh2onenGEu7DKqZ8WC47D1hrlpyPzfNUguhww9dj
 4sid/AiheXq6mJsrXnx0RzzM9Aq2L2Q=
X-Proofpoint-ORIG-GUID: Fv0yk8PzMJzS7H8Gw9SoAqCrQCrXE14-
X-Proofpoint-GUID: Fv0yk8PzMJzS7H8Gw9SoAqCrQCrXE14-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070012
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 05:44:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134161

On Tue, Dec 1, 2026 at 3:42=E2=80=AFPM Rohini Sangam via openembedded-devel
<rsangam=3Dmvista.com@lists.openembedded.org> wrote:
>
> Pick patch from [1] also mentioned at Debian tracker in [2]
>
> [1] https://github.com/python-pillow/Pillow/commit/cce3bdb867c77a3420261e=
d1bfdb6b0787ec8fc1
> [2] https://security-tracker.debian.org/tracker/CVE-2026-59197
>
> Signed-off-by: Rohini Sangam <rsangam@mvista.com>
> ---
>  .../python3-pillow/CVE-2026-59197.patch       | 65 +++++++++++++++++++
>  .../python/python3-pillow_10.3.0.bb           |  1 +
>  2 files changed, 66 insertions(+)
>  create mode 100644 meta-python/recipes-devtools/python/python3-pillow/CV=
E-2026-59197.patch
>
> diff --git a/meta-python/recipes-devtools/python/python3-pillow/CVE-2026-=
59197.patch b/meta-python/recipes-devtools/python/python3-pillow/CVE-2026-5=
9197.patch
> new file mode 100644
> index 0000000000..4fc6763262
> --- /dev/null
> +++ b/meta-python/recipes-devtools/python/python3-pillow/CVE-2026-59197.p=
atch
> @@ -0,0 +1,65 @@
> +From a94def348a72786e433e19dbc7c8cdd5bef02e11 Mon Sep 17 00:00:00 2001
> +From: Andrew Murray <radarhere@users.noreply.github.com>
> +Date: Sat, 20 Jun 2026 11:53:14 +1000
> +Subject: [PATCH] Validate large filter sizes when initializing RankFilte=
r
> +
> +CVE: CVE-2026-59197
> +Upstream-Status: Backport [https://github.com/python-pillow/Pillow/commi=
t/cce3bdb867c77a3420261ed1bfdb6b0787ec8fc1]
> +
> +Signed-off-by: Rohini Sangam <rsangam@mvista.com>
> +---
> + Tests/test_image_filter.py | 6 ++++++
> + src/PIL/ImageFilter.py     | 3 +++
> + src/libImaging/Filter.c    | 3 +++
> + 3 files changed, 12 insertions(+)
> +
> +diff --git a/Tests/test_image_filter.py b/Tests/test_image_filter.py
> +index 47f9ffa3d..cb4c3108f 100644
> +--- a/Tests/test_image_filter.py
> ++++ b/Tests/test_image_filter.py
> +@@ -132,6 +132,12 @@ def test_rankfilter_properties() -> None:
> +     assert rankfilter.size =3D=3D 1
> +     assert rankfilter.rank =3D=3D 2
> +
> ++    with pytest.raises(ValueError, match=3D"filter size too large"):
> ++        ImageFilter.RankFilter(23171, 1)
> ++    im =3D Image.new("1", (1, 1))
> ++    with pytest.raises(ValueError, match=3D"filter size too large"):
> ++        im.im.expand(23171)
> ++
> +
> + def test_builtinfilter_p() -> None:
> +     builtin_filter =3D ImageFilter.BuiltinFilter()
> +diff --git a/src/PIL/ImageFilter.py b/src/PIL/ImageFilter.py
> +index b2c4950d6..1a64b3c98 100644
> +--- a/src/PIL/ImageFilter.py
> ++++ b/src/PIL/ImageFilter.py
> +@@ -61,6 +61,9 @@ class Kernel(BuiltinFilter):
> +             msg =3D "not enough coefficients in kernel"
> +             raise ValueError(msg)
> +         self.filterargs =3D size, scale, offset, kernel
> ++        if size * size * 4 > (2**31 - 1):
> ++            msg =3D "filter size too large"
> ++            raise ValueError(msg)

This is not same as upstream patch. Please share how this was tested.

> +
> +
> + class RankFilter(Filter):
> +diff --git a/src/libImaging/Filter.c b/src/libImaging/Filter.c
> +index 4dcd368ca..f1d75fa3f 100644
> +--- a/src/libImaging/Filter.c
> ++++ b/src/libImaging/Filter.c
> +@@ -57,6 +57,11 @@ ImagingExpand(Imaging imIn, int xmargin, int ymargin)=
 {
> +     if (xmargin < 0 && ymargin < 0) {
> +         return (Imaging)ImagingError_ValueError("bad kernel size");
> +     }
> ++
> ++    int margin =3D xmargin > ymargin ? xmargin : ymargin;
> ++    if (margin > INT_MAX / (margin * (int)sizeof(FLOAT32))) {
> ++        return (Imaging)ImagingError_ValueError("filter size too large"=
);
> ++    }
> +

This would also need: https://github.com/python-pillow/Pillow/commit/89ef6b=
1a17

> +     imOut =3D ImagingNewDirty(
> +         imIn->mode, imIn->xsize + 2 * xmargin, imIn->ysize + 2 * ymargi=
n);
> +--
> +2.44.4
> +
> diff --git a/meta-python/recipes-devtools/python/python3-pillow_10.3.0.bb=
 b/meta-python/recipes-devtools/python/python3-pillow_10.3.0.bb
> index 240fec967f..0b3ac947f2 100644
> --- a/meta-python/recipes-devtools/python/python3-pillow_10.3.0.bb
> +++ b/meta-python/recipes-devtools/python/python3-pillow_10.3.0.bb
> @@ -14,6 +14,7 @@ SRC_URI =3D "git://github.com/python-pillow/Pillow.git;=
branch=3Dmain;protocol=3Dhttps
>             file://CVE-2026-59198.patch \
>             file://CVE-2026-59204.patch \
>             file://CVE-2026-112393.patch \
> +           file://CVE-2026-59197.patch \
>             "
>  SRCREV =3D "5c89d88eee199ba53f64581ea39b6a1bc52feb1a"
>
> --
> 2.34.1
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#133744): https://lists.openembedded.org/g/openembedde=
d-devel/message/133744
> Mute This Topic: https://lists.openembedded.org/mt/122530884/3616702
> Group Owner: openembedded-devel+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-devel/unsub [a=
nuj.mittal@oss.qualcomm.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
