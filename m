Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4156.1797568054851675167
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 20:27:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=Pxdw8e35;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=MGCJBQHC;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI4A8j03608827
	for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 04:27:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7JjW7Cp3xu1RqHQCgU68EjD9RgFwQJ9+IPm7v/y6nS8=; b=Pxdw8e35JeghL/kR
	KK/hMotwQbY2xCiXpSq69NVRJPIqBBu8Mkds2qB1esP2SEy3Yn+y1bxDXxv+nT+Q
	mMoDz1I/0OgpwJojvBrtARoqnvumkQjaH2C1IrLkZa9FYX7JNNx3siwTVaicEQk3
	BM07ed9ICTGnPgMMT+tsfpoUYWjTNfymMQu5vhK5zeTMgQCL7vzvEyQ2EF4WxAGM
	zA7xeQFunmBPz9cpOovliLqRsexK1QVaZkXgz6t9rRODHLF6E53KfT/aI8SoR8EB
	7/dsoTNDHwuIjIoMNwL83PeKxqml0wcpbIPkZEBR2SCSg8FtLsTSGeRspgdBvKow
	nasl7Q==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp81ct-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 04:27:33 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b4d9d2e261so22823137b3.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 20:27:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797568053; cv=none;
        d=google.com; s=arc-20260327;
        b=llmKso4pHNFu9AG0O7DHmkFyOSq0dAfPXWERd0ShoiBCm88b3/3RWBNnBSljCCwyTd
         ja7f3DBV83WleIVDx1p6WY8wVOJYMDmb6PDi5UcJtMXzKfPe9a5IcuApF/rH2e+llXHs
         iD//IiJgPApCsmc4m0CJccEYYF+UvV9Uj9L5nkIYj7IHcmFlpo9Ryd6sTGThBA2qLKfI
         oQfTf4iMue8fl4EuGGapOLkC5p5w0dJpobN5xGf15wCkR+RA8Iok1nePjlFyU0q4lkCx
         l4s8Lj3j43wc6FinguyV984v8eFbkPo79JuGsNiZAShAHZgxIYfwXebCfd1KZ6fkcfht
         FuBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7JjW7Cp3xu1RqHQCgU68EjD9RgFwQJ9+IPm7v/y6nS8=;
        fh=LV9nHKo3va+gY7dTE/smXBt15OtbL+Z2m4pkC6QM8Bo=;
        b=pwTZIbJvd9M7OF0y3sWN6VXnlZxhKlK148nZM3NXaSGB9xAAU1rgl4yIVkIeEHat3K
         8zk86N97QVjYKZi+QZZuc+wobDxeeUOknZfHpcyE19g5UZ3OVcyyXKbhVXsQXhiXkN+c
         xUdhClmB9MLXXUv1cBZoqNoIgFbDQm7ORgiUtkXJyy4d5shIaW2DGFArFXV2M+9QRXXe
         HwqKQRemPC5sv+dsd22GBBkCEZZP4l42bcyhT0uFqEjSoFwI5CMpVd+O8LbquMZY0rZa
         XX0Zg9XStcxyLNIxke/oUPX4WWpFtuGRXExpOqWjR1tebau0fF34goZiNZBdGp4aFfwt
         OI9w==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797568053; x=1798172853; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7JjW7Cp3xu1RqHQCgU68EjD9RgFwQJ9+IPm7v/y6nS8=;
        b=MGCJBQHCjmly1jq990C4maC4uOlcIfKhiEHFlnPprCb7q964SSsAMiP9Lbf0CLe+Iy
         4CWmGwElaIsXIgmAgOEeLGdtZC5VmLy8c5Da0v0r9+lN9WL137PrhSAhfXUWlgH15D1R
         0OUTxr58BR43goPif0aKoyaAkp5Se5v25wGhVEVRPcydJyvHKYDgOAcEwyNTX1uGu/is
         agCZnIe5j+b6qEwqQ6GYIU4rtnfbgD4kn5r3rN9cY9SpFW3YzyAYoMhU5WG1OIULhx2q
         93rGtqje6RIiRW8ss25vGKCTJG8qlQJoOW36IX8xKRAL20v7mN3QeN5Fu/Uz6U4dsA/d
         vN9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797568053; x=1798172853;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7JjW7Cp3xu1RqHQCgU68EjD9RgFwQJ9+IPm7v/y6nS8=;
        b=M4qyKSI7z1OfhUsWzGkWYCvYeypOLIvPuPlbLZU3+StPO6rqnh5tdlalH0Zwgu0FKz
         kYLMpNgWbZittMahzWN7SeVPSEQmGNnvQp19PvkZ4aMR8PYR3I5InwZezzX0bsBtyo83
         LEjioqYCuXCHcxr8lFY9WTQVSESPUl9GeDadeWPQpNiaY/Jh1fYM5bmYTg2xnZqo+mV+
         PXVghj5KnS+M4s0mUyICx+e9qaVatxyK8lkhxFm8zc5hwVBjfOtu1ceFOENJuqyR12wj
         5l1sw6uT8ZGV7pHyH9/L1Wv2KNasTyEGHwdrBLfEHAp2q6F97hPa0SXiyHev6JshldRA
         qwfg==
X-Gm-Message-State: AB4q+uGOlBSBtuxyLdJUtpZ7XYxwhjWQ4me43O1HfAg616STIENDBz0+
	0MzWfSBNsmf8KRn8e+qhCcX7WMPaFZHBBfwKu220uMX8/HoBhocD0PU6OT0OGgWgWYaPUS+XuSV
	yBB0daXJsmXDTd/V0/QartCh9liuK26fWKTXmcjK4A+Ekrhvv8PGl+uRd3fw03MKdU0ZDXwPOhX
	26jWBIqxJmo7Fqw9jJJKkNNl/UuJrLxErH3FdkI5L8Kih1RrXuBotVTwP59Cs=
X-Gm-Gg: AZFdTZfhbcw4d3Zh82f5/SdV5GetABbK74RWxYyntxza/wr3dDnd1K6yqBcj/FwjYBz
	Jn3zVoqOA088F3tiY6YVGiwIzyi/Es+FyGB8D75OkiJJhbykRfao65o68qAGf8W3eXFtNbWlPxH
	82WnK2AKBzDgo489DsSMIPp6cIVptTkJJWnVxyMT0bm4DONp6NtsLMEcNE5tYL5lCFzZKB
X-Received: by 2002:a05:690c:2613:b0:8b7:7934:a481 with SMTP id 00721157ae682-8b7d88d653bmr15115417b3.4.1797568052990;
        Thu, 17 Dec 2026 20:27:32 -0800 (PST)
X-Received: by 2002:a05:690c:2613:b0:8b7:7934:a481 with SMTP id
 00721157ae682-8b7d88d653bmr15115357b3.4.1797568052569; Thu, 17 Dec 2026
 20:27:32 -0800 (PST)
MIME-Version: 1.0
References: <20261217162733.1083057-1-egaspar.opensource@witekio.com> <20261217162733.1083057-2-egaspar.opensource@witekio.com>
In-Reply-To: <20261217162733.1083057-2-egaspar.opensource@witekio.com>
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:27:20 +0800
X-Gm-Features: Aa3M54rlrm28tXDbqzbon4BE-YgjrkJodFAL2wuUCwxdd8WmdA_1nZ3J5rKtyRU
Message-ID: <CA+s=J=wRakfcHr9pcwbTm+pL5nAGVWXLYQp0sy2PzmPBMJG3xQ@mail.gmail.com>
Subject: =?UTF-8?B?UmU6IFtvZV0gW+KAnG1ldGEtb2VdW3dyeW5vc2VdW1BBVENI4oCdIDIvMl0gbHZnbDogbA==?=
	=?UTF-8?B?di1jb25mLmluYzogYWRhcHQgd2F5bGFuZCBwYWNrYWdlY29uZmlnIGZvciBMVkdMIHZlcnNpb24gPCA5?=
	=?UTF-8?B?LjY=?=
To: egaspar.opensource@witekio.com
Cc: openembedded-devel@lists.openembedded.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxNyBTYWx0ZWRfX9jiIuv3U1hsw
 IUu3a2C2ERjBWFL7N5/Rcsd5ixot54z6VwfLFdanqvxpvp54ZfKNeUmKYV2TyZm4lE6sbLpuASu
 B4b4677qrD5U4lmjK+/KU8Bqng1RAgQ=
X-Proofpoint-GUID: Ie04poorr4832OyU3ZwpE3l1E5ubR8yh
X-Proofpoint-ORIG-GUID: Ie04poorr4832OyU3ZwpE3l1E5ubR8yh
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b24b635 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=5KLPUuaC_9wA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=u8tZN5zBAAAA:20
 a=Q4-j1AaZAAAA:8 a=Crg_IfaRAAAA:8 a=EUspDBNiAAAA:8 a=87yXmHhW-jIlUrIBWTMA:9
 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22 a=9H3Qd4_ONW2Ztcrla5EB:22
 a=WKt6puP8o2WZ-s9Jsdj1:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxNyBTYWx0ZWRfX9kOv/3HHb6lf
 oXZvQdlxgVM9RmspmaWz1OBoEbJMZDa9eDOeC89biqzdMA4XheC6ZjtYyqJX8A23ePTdPVfTUgb
 1VFuXJbbRdCLWMPWtI1QWn2eGz91z7CJ83PKSKLJvSryWU07rkRCKIbphNwaFlus1wTU31jkZm/
 IzB4i0qf1+hqFxbBGdHkmTqfyulzOiYESMw52Zy9jRHUPSzBrkpnzEl0yTYRTo2iYQ2GHivBspC
 CKT7FHH6/RSkhebm47I2DcKOrglcpdEWSgPu+RrhTNmuFlOKMUNLISobUWjNukZfz7drs96k93c
 CCmifdsN4BzRoAVAED6K29yauun8ubh8tWD0kOdyPPW+ll5W7W75X+4ss28dxWuyDP/ggoK/W0v
 DKS9lH5vql0czr/gYr4qDpJpL+owPr6tB5Gtb3bQJcsIzbsuBTq9MVG0qpouxy+MiZA9BwKCiTR
 fERfme8er5kZ6macrOQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180017
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 04:27:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134631

This is missing your Signed-off-by and seems will break lvgl-demo-fb.
Please test.

On Fri, Dec 18, 2026 at 12:28=E2=80=AFAM egaspar.opensource via
openembedded-devel
<egaspar.opensource=3Dwitekio.com@lists.openembedded.org> wrote:
>
> From: Emilie GASPAR <egaspar.opensource@witekio.com>
>
> When LVGL version is < 9.6, the xdg-shell protocols are not generated by =
LVGL,
> so it is necessary to generate them: https://github.com/lvgl/lvgl/blob/re=
lease/v9.5/docs/src/integration/embedded_linux/drivers/wayland.rst#building=
-the-wayland-driver
> ---
>  meta-oe/recipes-graphics/lvgl/lv-conf.inc | 11 +++++++----
>  1 file changed, 7 insertions(+), 4 deletions(-)
>
> diff --git a/meta-oe/recipes-graphics/lvgl/lv-conf.inc b/meta-oe/recipes-=
graphics/lvgl/lv-conf.inc
> index 89a716b380..618611cbb6 100644
> --- a/meta-oe/recipes-graphics/lvgl/lv-conf.inc
> +++ b/meta-oe/recipes-graphics/lvgl/lv-conf.inc
> @@ -36,16 +36,19 @@ LVGL_FLAGS +=3D " \
>  CFLAGS +=3D "${LVGL_FLAGS}"
>  CXXFLAGS +=3D "${LVGL_FLAGS}"
>
> -# needed for finding wayland protocols
> -export SYSROOT
> -SYSROOT =3D "${RECIPE_SYSROOT}"
> -
>  KCONFIG_CONFIG_ROOTDIR ?=3D "${S}"
>  KCONFIG_FILE ?=3D "${KCONFIG_CONFIG_ROOTDIR}/Kconfig"
>  export KCONFIG_CONFIG ?=3D "${KCONFIG_CONFIG_ROOTDIR}/.config"
>  KCONFIG_CONFIG_COMMAND ?=3D "menuconfig ${KCONFIG_FILE}"
>
>  do_configure() {
> +    # Generate the xdg-shell protocol needed by the Wayland driver
> +    if ${@bb.utils.contains('PACKAGECONFIG','wayland','true','false',d)}=
; then
> +        xdg_shell_xml=3D"${STAGING_DATADIR}/wayland-protocols/stable/xdg=
-shell/xdg-shell.xml"
> +        wayland-scanner client-header "$xdg_shell_xml" ${S}/wayland_xdg_=
shell.h
> +        wayland-scanner private-code  "$xdg_shell_xml" ${S}/src/drivers/=
wayland/wayland_xdg_shell.c
> +    fi
> +
>      cat ${UNPACKDIR}/defconfig ${@" ".join(find_cfgs(d))} > ${B}/defconf=
ig
>      defconfig --kconfig ${KCONFIG_FILE} ${B}/defconfig
>
> --
> 2.56.1
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#134618): https://lists.openembedded.org/g/openembedde=
d-devel/message/134618
> Mute This Topic: https://lists.openembedded.org/mt/122810930/3616702
> Group Owner: openembedded-devel+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-devel/unsub [a=
nuj.mittal@oss.qualcomm.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
