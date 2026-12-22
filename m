Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71294.1797931802547609353
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:30:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=ZHFMDr64;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=HUYqGVBJ;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BS6q3964953
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=A6ZGkAP6oC8
	spl8tZBlL103YeSgVh/vq420d6iOyjJk=; b=ZHFMDr64sueqlv0v9jeg4dtU+Zf
	8zX4tFmLtonemPI8trngzlt9iyepxZpQ0VB3dbEgLvwX7UtLee0wTozI5G1uU5ap
	2ux/nK7d0hB+uIcEBMvO+KX+zGa6A4op0hDHbVwa82nfNE8l6ORckXMmutQR5yjS
	csWv7lb1bIqgJ40zSyXjjQ2sNDofx4KgHFGTOBTVq6Be9xuqOUzTTYib+OBqrYGn
	8GaDJM+0TuS6u27quBNhdWxOh6HZayrnNTbwD46dXsf2xo33Mn2ORzZFSfIu7ugA
	3f9sntmoVfiMqdTEQQrBElZWcB059795rPKqVeypCM5+tlBsQ1dh4nQVi4Q==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqm1tgn6r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:02 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b6202bd000so1337667c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:30:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931801; x=1798536601; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=A6ZGkAP6oC8spl8tZBlL103YeSgVh/vq420d6iOyjJk=;
        b=HUYqGVBJMlw2TawqOTQ1ifcmunlOZ4xXO8bTCV1Q4IIFdfAWdT5fgJNmnszzP7fTdr
         pIFW/ANcj0u89rCoDcvJyk+p5uQnxJ6TTinty5jymcGdxmZLGfBhPfBZC6HvB6lNjsBG
         TGpbH9G25r1kdObZWdkk7Sxn7jHc826QI2uImYfm7a/RUvmuSmRcB9mqF1qkkV3Nq2VN
         Md0VwqG1FHmcd+zpsxDcAxeD3zPymHCPT2zncpVV3GqG+1cjZLHupuwEjaw7spfsAN8y
         xrWEICPohO/8yTdaVA0ion/lroHlY41VrMSo71D2mTUyNnGtvblp9XpzlqQbCPRXHgow
         /N5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931801; x=1798536601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=A6ZGkAP6oC8spl8tZBlL103YeSgVh/vq420d6iOyjJk=;
        b=fbQ6WqNf8zqpFow4fEhlYdHqU3u02AC7MUZh29V6sPBvzQdsJ2Xd8g0UIAIyDqexoS
         ugQSdFc3Ho71EFP+tSUFQg1kxvQYdrSuMnFzHNwePyPXOECcvi9scMvmtPuhuGJKEtsD
         /L6hb9Pb9VAJw69tqB8swg0OYgOwbDDYIxWvQ+vnJOARGzQ0sx2INkBIcr1/gHHvwyJb
         iDG3nccNIcT5tmzXqypgKDVfDNXsd9ak/LzHuNXWIixjc3E+j3DOxMl7LAEnEusprhd3
         hdAcfyINywj+5KvkQx3mZiXcDb+lQBVbzLeJkydsWefnHiCEE68907pY7lpBr9fX4Qsa
         hE6w==
X-Gm-Message-State: AB4q+uEuCT0QEFBNnbMQDp+BusRm9wPTJY4OvzkfpVFfL0BRrXk8uOgM
	38fK8gJNloh0YNFnU9aFa5Xmz2OiOV3aW1l8hZuPyykiko1H0/echNtN767vDe1NJ6DjSw0EMoJ
	fSviSOGlYCwti8MOr0ojHXHGWMnTQx1JNdanm4wRMD6xRHlZv93u9dEjezN2t+hkrvSITafMLK9
	e564fEBFZZ6e7z7lC8xal0nA==
X-Gm-Gg: AZFdTZdhEmximfBGWzOWbzCpBrm9YCLJx6Y541JsOkLkTlZJtyLP7bExJ0T35tADo3p
	coaNX8fRpBX2GBj9DnWzDLhfKzFPnD/sTDw77jbFeFHmrhAMI4T7JgDXcsI+VsbW4zmuS3ZixLP
	6eIPqwEsvhRPwm05XXVyh1cgLhXvz3+fUvxl4J356eL5mtCVFLJAu7gysBbyhVqk6xRw9/qYDfE
	FS57sDOhlqeYqssbytrY10QCdqFm+UlpsuKdzwL5gOUQoMfkn1freiAYXJs5VdIDpUCTzPTJ4U7
	X5LU3lDk2Yo4Bhi82OAnPTmoiDV1aE30D0YNl5pZdlQ3mIbTvtKLeJjt1frzS/O+OUASc5GRROg
	zfSOZ//6pevWgNw/+51oWSGRZKwqPjJ/DGtg+QKdsqBKMtFjn6aJJNBgLZwC1yGrysZFcaY0i9m
	mlIMjtkNfxqPOu84w=
X-Received: by 2002:a05:7022:296:10b0:1c3:de26:3b97 with SMTP id a92af1059eb24-1c9b81886bbmr1387221c88.14.1797931801390;
        Tue, 22 Dec 2026 01:30:01 -0800 (PST)
X-Received: by 2002:a05:7022:296:10b0:1c3:de26:3b97 with SMTP id a92af1059eb24-1c9b81886bbmr1387200c88.14.1797931800840;
        Tue, 22 Dec 2026 01:30:00 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.59
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:30:00 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-gnome][PATCH 43/56] libgtop: Upgrade 2.41.4 -> 2.41.5
Date: Tue, 22 Dec 2026 14:58:39 +0530
Message-ID: <20261222092853.1254691-43-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX6VDGDgTcdDLj
 59VneId+O18DqCpBcab7jmyTJdhBFi8zmJ7n65JAn9LlNFeZdvLE+Zg3NwTyDVR8c/kCFcfb05M
 bdyFe8N8+9yKd/TtkRvdBFyWtBxmXJI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfXwLbX88Q3laCr
 jVJjTXxqDGBP+MuaMGqLOPNdf/luRpZ114pT2pMr2KhTCY/4JAkWSBtVoQCcdCtyCJsDtELHJwS
 v1duyvJEGwTS6XJjeZxE6Tf7zNVY+5cyb+/DL5jJoVc7jQnG5NCvicwIXf37P9mCQtxbWE+URTo
 BruNy58fdzCJaS+8yHdNmy8KPNHxKj9PhIsTEpwe03B18JNJAoNYzI5WSvSEk1b1k8aTXk9VC5t
 R4a50JctaC1pB95yMkdXwcTf1jUnKzTyYtNefdC5vzLDZrypE3PYDGLUs0JsyGqCtOlP0cocMfd
 Z23Jwyj3gZXnxp69lWOpjbrIbWs7Sc9md+aecSQHDVRo5kiTFa11gbK98TZL50wW0ZuDNA6A/Mx
 /HZwxlKpWblKuvTrJ/YTQgTcxnj+Y/s+bON/MWTOg57f3sLoEITsjbehhlnmF18Wahkf8IFX22V
 ndcz6nR5HmeZI7GwG6g==
X-Authority-Analysis: v=2.4 cv=FpuQbGrq c=1 sm=1 tr=0 ts=6b2a431a cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=E3wcjC8J0IuGbnQdZ-gA:9 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-GUID: Xxb363aWlXKDWqve590G2qKE74dG_kO3
X-Proofpoint-ORIG-GUID: Xxb363aWlXKDWqve590G2qKE74dG_kO3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134839
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

- Gather the CPU model name from lscpu
- Bound the inline parameter copy by the parameter size (fixes #79)

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit d1a8bd68184c104e73971217384873138cda5f3c)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../libgtop/{libgtop_2.41.4.bb => libgtop_2.41.5.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-gnome/recipes-gnome/libgtop/{libgtop_2.41.4.bb => libgtop_2.41.5.bb} (85%)

diff --git a/meta-gnome/recipes-gnome/libgtop/libgtop_2.41.4.bb b/meta-gnome/recipes-gnome/libgtop/libgtop_2.41.5.bb
similarity index 85%
rename from meta-gnome/recipes-gnome/libgtop/libgtop_2.41.4.bb
rename to meta-gnome/recipes-gnome/libgtop/libgtop_2.41.5.bb
index 31cd8ccdd1..46ce62274d 100644
--- a/meta-gnome/recipes-gnome/libgtop/libgtop_2.41.4.bb
+++ b/meta-gnome/recipes-gnome/libgtop/libgtop_2.41.5.bb
@@ -7,7 +7,7 @@ inherit gnomebase lib_package gtk-doc gobject-introspection gettext upstream-ver
 
 ANY_OF_DISTRO_FEATURES = "${GTK3DISTROFEATURES}"
 
-SRC_URI[archive.sha256sum] = "d3c18158549218835a00517d9c454a2de825ac7808efe84101a8b7e2a8ab6663"
+SRC_URI[archive.sha256sum] = "e23e58345c8cd4db99138ca4fd68ea9030f8f68f74cca9d5a88dd480e5d42482"
 
 UPSTREAM_CHECK_REGEX = "libgtop-(?P<pver>\d+(\.\d+)+).tar"
 
-- 
2.55.0

