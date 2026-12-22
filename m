Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.71924.1797931781534799370
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=I73vNsyn;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=Rvqwhu3z;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BAp33022118
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=sYult+yNyTh
	HpejRejsJSc9+G10SnuMsikYsFU2YVFg=; b=I73vNsynKGY00w9f0+OybOQkJo5
	+IxDe6tXOq7WZ6nKy/5vwdY0jUiGRYZlEmron6I9kGpL5XtQJW472AjvuGcHLM4M
	/Qq7rRUXZ23PZ8yRjv+H5V95gHOkpUnQaTtIheyuRi6os9AgHZDzr6wOc9iAWvI1
	rmqNhcIjrBiuV83IJ3bEao7gHq+JEamuos2Fsr/3OQUXFo0catYqAqJZs9P8v15l
	UfQ5aoMHLauQx8OBm0DTn85cfu4Ud98OuSlUhZynGlxN/fxiyxZA2kZHD4wVTAKf
	6/xL0xIIHQ7YkMH16jpk+5r5S+NC+bx7qXUUceAeNgsaHT39Kd8DZTuHc1Q==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj2992kj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:40 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f5190fso270032c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931780; x=1798536580; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sYult+yNyThHpejRejsJSc9+G10SnuMsikYsFU2YVFg=;
        b=Rvqwhu3zEBoTUuePKt/HGZtXWoM+YgHNLNnD5yOheqSE/a2mj/mKLw6HjY1A1Xy4dh
         2FElQPXk9T0geyUEY1Th9dmHNMhB8vMQ3yd8PKbNNDG8mjZ8QPzVwv9Xgqee5SoerQQd
         yxS/dcur/aFwjQtXlbKA0G71/drKfEnhE3/1MWiyNWovgqR7wgW67kxyWZs6pYcEygeF
         LC5WQhYLN4AUxTkTFtDGkYBQr9G5JHFcycGw+ryqxCZFS/hV/4NYttccXsKDAe/35Buj
         w+VtWQq0VdX4MJI5M3MDrWqyIdnsfg3kp8KA4T9/xgfjDrMAdKp9zqWhuYbP1PYPnHTv
         Y65Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931780; x=1798536580;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=sYult+yNyThHpejRejsJSc9+G10SnuMsikYsFU2YVFg=;
        b=JxApmPGw24SbfFVzTGugsGU8oQXBzGeVN4e7iiXJ9qV1QblukE90vWR9MuGr1ZTpw0
         FTyLbSb5sjcxjATDxX7ncUONeJLkI4Y1QjdI0/fz65w/w8GJuHCrHPr30v/h+NY5VedE
         WYogAZV3Al6xvbFW1vFQDyY804LTltGs3EJwMUsuRPhAFLp2tnNurFXX7RVdRgVjbKlC
         iw6wcbEmVD3N0qiS8pKEYlvQlPugM1tgzZ7C1dzQ01fbGGyvdHqltZadp6Wa0CKhPEmx
         xWfboWItgKrMFehu3833V9IagBiR1vQp0mXQcn8f7LO7ttQVb5fZRo/w9Bfv/O5D7YVz
         aVcw==
X-Gm-Message-State: AB4q+uE03cMbq3lDc9MoOGBapc2f6HNQHNlP2lUTszMX1RzkzRRB2e7l
	EKuNxbYoerijHjNl9HkuFQ1qQTfm9imzbrsDgY9BFIm/72WUP+JjQWQWRuocnp3sTC+VS7XRU3q
	utHfQamxy51YAPSXa8EKTawRVOPPzP2obOsrdIiLjTzMBuFsZExngIW2SiIyX0+w8G+dNmMn9Wb
	svwqOGm6KtyMjeGBbD0vnrpA==
X-Gm-Gg: AZFdTZf0s8XQV0gNLmJyEc9VSdSSASz6I6v9/2jD0teyNJIReV2LVOniMVZ9ueHGoms
	HYthz2Wc5mtANYQKXk1mTNmGZysMtNFLl/pHH2+8pektViY9+nenTCoL5+1/VLANfmFIJix3ELp
	yNvBrgX6WOOdKg9YJU6v/+sQ/QiuQJFMsrJ0lo9D4gNX5zGtVpG4B2+gsHqBvgixjtIbgyFchyg
	9g4MlYgYbvb6zikAu7bemtSIabzfvUkzwil1sl2KPH8al9jRGaWwx65woM0HMExFxaO8UJq//ne
	VHXPKsbPzDKpS1/ID3u9bQWXNjtc4OvIdcuSRqGS8JK2POf0jjQ9jCSs85yPFctSt6Q/nvoHTlH
	EXv7TPaXDzDFpY4EwFZEyRJgltLTd9/76XH5pl9yNTeTaAKALVqkuUKZoSY11/KUhSChhTjfIHc
	ZNLgYhVfXUQluafu0=
X-Received: by 2002:a05:701b:4518:10b0:1b7:7922:68b8 with SMTP id a92af1059eb24-1c9b5de42edmr1350551c88.5.1797931779487;
        Tue, 22 Dec 2026 01:29:39 -0800 (PST)
X-Received: by 2002:a05:701b:4518:10b0:1b7:7922:68b8 with SMTP id a92af1059eb24-1c9b5de42edmr1350529c88.5.1797931778918;
        Tue, 22 Dec 2026 01:29:38 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.37
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:38 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 28/56] cryptsetup: upgrade 2.8.8 -> 2.8.9
Date: Tue, 22 Dec 2026 14:58:24 +0530
Message-ID: <20261222092853.1254691-28-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX3HXMo2pl8BUK
 OUEM2KSv1/vIHLe9VPhZ2XjEp77Nx90DO60l6IxJhzouF5e0k5WN/cIsfK/bbLS9ZMDDDCFLJbw
 jGdTY8YrrIF8pJnpkWlBx4eo1E3LW/Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX7DwT+kgT03wj
 B99Gaef+G2Afr+i/QUDrNIr0+nanYheNPglGgHaUZW4gLrVN5aVj4EYFxtuZoVv62DROtByPFvG
 eQtEAWKLkWF0uc2GSBF+p6iyBXnQzRODMvhlDLxGo/kmo7cpMrwyvv/3jHD5Bjq6CIqRP1Ksanx
 2DD745auY/WFjgAJ+7WnJID0Eq7T6PHnWsPxGknrKTzrp5CsZdMZ+j5m0e7gdFO4SBiN/GmanuY
 mXz+OGIIgQvFnW8siDjZOZbMqTRME6CCFnq4iPcBuLEhm/5uDpwcWFjx3ktVF8MFvPDmuBMmghL
 G204SLgdBnDyw0FPGfPuE1zjd5atQ/X35A93pziL3NCyULHpiiRDJzn0zEwrl4TpjrxA4L6MMFd
 YRUdeB7l2+qkPjmS9df5ywFGRhycF4EGQOU9BTatAu9fxa7lphL6AdSl54utfFJJ1mftLO6jyqJ
 yQm0exvM8QmZyLfp/Tg==
X-Proofpoint-ORIG-GUID: U0R_eLNkeL4Y6dshHLAk9xGB90RiVJeO
X-Proofpoint-GUID: U0R_eLNkeL4Y6dshHLAk9xGB90RiVJeO
X-Authority-Analysis: v=2.4 cv=B9EsQ+tM c=1 sm=1 tr=0 ts=6b2a4304 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=p0WdMEafAAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=OXP98HTtY7TMGGrFvo8A:9
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 adultscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134824
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Security bug-fix release (fixes found by the OSS Scanner project):
- LUKS2 OPAL segment digest is now authenticated (new devices use OPAL
  requirement version 2 and cannot be opened by older cryptsetup).
- Validate that the PBKDF2 digest in LUKS2 metadata is complete, which
  partially reintroduced CVE-2021-4122.
- Accept keyring keys only if owned by the calling user.
- Harden null cipher detection, minimum key sizes, BITLK key entries
  and LUKS metadata (segments, cipher specification) validation.

Add UPSTREAM_CHECK_URI/REGEX using the gitlab tag list, since the
kernel.org listing is split into per-series directories.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 22393fcb92bae38e45e5cef2807c3818324e76c3)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../cryptsetup/{cryptsetup_2.8.8.bb => cryptsetup_2.8.9.bb}  | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-crypto/cryptsetup/{cryptsetup_2.8.8.bb => cryptsetup_2.8.9.bb} (96%)

diff --git a/meta-oe/recipes-crypto/cryptsetup/cryptsetup_2.8.8.bb b/meta-oe/recipes-crypto/cryptsetup/cryptsetup_2.8.9.bb
similarity index 96%
rename from meta-oe/recipes-crypto/cryptsetup/cryptsetup_2.8.8.bb
rename to meta-oe/recipes-crypto/cryptsetup/cryptsetup_2.8.9.bb
index 36d66c79a8..b6da0fea67 100644
--- a/meta-oe/recipes-crypto/cryptsetup/cryptsetup_2.8.8.bb
+++ b/meta-oe/recipes-crypto/cryptsetup/cryptsetup_2.8.9.bb
@@ -24,7 +24,10 @@ DEPENDS:append:libc-musl = " argp-standalone"
 LDFLAGS:append:libc-musl = " -largp"
 
 SRC_URI = "${KERNELORG_MIRROR}/linux/utils/${BPN}/v${@d.getVar('PV').split('.')[0]}.${@d.getVar('PV').split('.')[1]}/${BP}.tar.xz"
-SRC_URI[sha256sum] = "3acfa685f2dd7fcc832e0b77bc7093aa7da554a51ce8dafbb4138eaa854eee35"
+SRC_URI[sha256sum] = "8667085a4f59174928948b501b4a2a68f7f1cce1cfe46170b8f40fa6534742b3"
+
+UPSTREAM_CHECK_URI = "https://gitlab.com/cryptsetup/cryptsetup/-/tags"
+UPSTREAM_CHECK_REGEX = "/-/tags/v(?P<pver>\d+(\.\d+)+)$"
 
 inherit autotools gettext pkgconfig
 
-- 
2.55.0

