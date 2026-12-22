Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.71935.1797931797842341901
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=kLyjE+gM;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=fjGPD/2l;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BEU22023086
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=PKrSnmXTacq
	ifjA3+xCY0+O+QuVCBwl4PTUhKumxSAw=; b=kLyjE+gMr1UyeWLwQ/YtzXN7zNp
	3Nw1CHRxDfLhCAvdNU+mWhcgm0iWnxuLncbXxRt6ouiRfPJi4KHy6JJ8yH4l9XlR
	n1/irT/e0PE4PDcJpKGTmOQ+ICffCoKTGrKRtt97t8MtDSwIuGP8x59o/avQhOjN
	DU4WSbT6tpLEjIv++eBcvx45JzDY8ML7FybuXzFqHzsS0WKVOPibEW2dVvrytd8p
	vsQB4VtrYpVTkNPRg74j6jf25qi+KQR6FWJm1Bo93jjE7c8Pv98VN/lo8etbxHxp
	S5HBdPzfA+uzcmbLbb8ruDSQ+9xL/wKzz1tuM9fIC4CZIUChnOqzokE/8Hg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbvat58w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:56 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-30bcb065bfdso878393eec.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931796; x=1798536596; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PKrSnmXTacqifjA3+xCY0+O+QuVCBwl4PTUhKumxSAw=;
        b=fjGPD/2lKMdKur2PflrNUGvhSQYyhUm8qOp/GKscDgXQ5TiJ8sbY4hyEnQu3Mpq87T
         nyj74rS7Pi05cSz2tDe8gFYKiYkse/YJTvbYKovR+goiU2PmrrRXwJkQKyE0xOeS6Pme
         +3Hz2S8ReaDf6webjx1NgvNhOxpzsME4iAvUFisejF3U0jj421K1Ema75L14mCXS1pTD
         ahIM1qxg8FEQKpGq4gTWVGm9hAQa8HVpn7JPjQOgmS8Y9zVpj8qg1Wq9NRgG+ut96L6B
         JN9CRPq9Gg4+XKesjVhKg/ncI/wBnx2v4W/0zng4x48MgzkQKFvM8YUiXa4dXsn8nrJ/
         LcTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931796; x=1798536596;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PKrSnmXTacqifjA3+xCY0+O+QuVCBwl4PTUhKumxSAw=;
        b=e5GePWqpgT2/MblaHRjn2v8oGTWU9uYugJIo/TqGjH6nUpDvGkRPn3dKTHofTe4JXl
         /zLiLgM0VuzpsAorV4g7/Vqa/Ivyfh+7QMAcMYHMSkkO4DWCQpylY25OTAS/uCpDj/pu
         rmt+yWT1bhOvp6+wGEKyClycH29mfWSn6arPqwQ0XogSu/uOSMra8RVHyn2jxhomZdv7
         OwnZMfSIN0YSMQBBbjf2TH67L9Nff1MauF685acqQdqzPOuTyq8VPPvLOxPgMhc+FJif
         YfTzDwIwYPxL1hwPzlk5ducDn5t1HmMx44kOw+AYjXxNIL65iixHIzM7kVhS1p7XxjDN
         cc9A==
X-Gm-Message-State: AB4q+uG4Ou+REXd81BSdzBGIDzVTRttjDxaLW5Rv/wBu8PHYhUeifG9S
	1A4uSGB2aTXhdE1Q8matLOgy0ZsJsiKCz8ZWJHkl28k5H0vw13uIxm1avnfc8ZXmsRPmA+FP8xZ
	Z708SO6V9VlyuPEHZgzCH2oJRH4/JDtWCx6FoDcM4JJeCY6i+PWuJcvHPdkyvqOISMZDAdBDlnY
	etoz5icGydNvQeGeYLuowkAQ==
X-Gm-Gg: AZFdTZf/clHGNtvYh6f0TksVeFExIcHaBqI0giFzQNDkfyIAqwVIrMU6ebNGrA6CLPT
	P5YmUmdUlg397RobvutzCeLe3cerqUmLEz1qvDnKRQZBR/kLHFGJ/OlsmyelfYJuk0NniMrZa1T
	2bUpJEt5yW5+IfXdHROc7yL2ew1F+ZAq1Ez+Y50veg8Ift03cno2yPYlUUrNUwG+Rbh+NgI738Q
	BZtO/3Ml6Ol6svfOw830S+k7sdqMt2N9NRvrxTlDw5p5UdrNqwW/Zkfv8CopaqDsmFel9ve65Ut
	zDI487uNZCx0FzeyUQPxlGO+tbgb9xoRNMHSiaThrODUhZYWqMbtunHdH8TakdrmMU6AkZB/a3k
	EsDm+lLs6dayB5N92Idg0dPXJBAWbITIOxuooZUVgVgoAHmaI50lt8SLxjb8RoVWoSC7AP4sOkX
	6SED/Ay0nUfCNzb7A=
X-Received: by 2002:a05:701a:cbc5:20b0:1b5:1005:682b with SMTP id a92af1059eb24-1c9b8375e1bmr1248262c88.7.1797931795782;
        Tue, 22 Dec 2026 01:29:55 -0800 (PST)
X-Received: by 2002:a05:701a:cbc5:20b0:1b5:1005:682b with SMTP id a92af1059eb24-1c9b8375e1bmr1248246c88.7.1797931795191;
        Tue, 22 Dec 2026 01:29:55 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.53
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:54 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-python][PATCH 39/56] python3-a2wsgi: Upgrade 1.10.10 -> 1.10.11
Date: Tue, 22 Dec 2026 14:58:35 +0530
Message-ID: <20261222092853.1254691-39-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=NZtzRGD4 c=1 sm=1 tr=0 ts=6b2a4314 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=sWSzPWqfIflY9ipXLE8A:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfXyZjW5DaiiTId
 p6SgJG/rl8vfkLSarXRdhndIcGNeuNDoQW2C1r6UX7Gq7k/3SnsflNy7SG2e0o9azOs/qBq5NNP
 ST8vDS5ap0AMmtRkETb78+bucRL+KvOZ3jQLetpUitaVB494J4Zmp4FbfzoEp+f+uEQC3hVhHcd
 lEDbLQ2XBTPDMDrCPyBC5X6sP+EyT/diigHneDaI0UbTDEUMq7ABlch0lm6B2fWoJSg8BJZA+ji
 Dl15bGWPMR8IUIs8jv9/5aqYKEAHl1UWaqIq9VfFYsJZrsX74+Yv0BFpQGjYfs9CdnDHJlFOeCW
 /z4vl2d5lYCAI6aCoVv9WT5k6mO8yA5PxnzHvxBTtU8h8dgs661qlM7u9OOLo5jr4CCQnUAVEOF
 SSMO5qepJwrAze1AbkrsKj93HmqYu7CAYkMhlM1C3R5FD9yckulSI85tyHltxYKgmNW56WG3tkx
 MP3c/Qsc1FvHxxne0ZA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX2fP8M17PYd8h
 Z/YP05h7bkfUlSMd3qMvRaQM7/x0cfHfIUAsFaa+/aujkGk5VrnYuZNAHpRPdOjAnawbfQqwLVR
 FbxQr4xjxqjSNVoMqi9uhEaD3HM9Heg=
X-Proofpoint-GUID: l3A_eOlvb_Wx9lP5IjIQyPspOPE7oHtd
X-Proofpoint-ORIG-GUID: l3A_eOlvb_Wx9lP5IjIQyPspOPE7oHtd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 spamscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134835
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

- WSGI: a bounded readline() now waits until the requested size is
  buffered before returning a partial line, fixing truncated reads of
  fragmented request bodies

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 6c30eb32d41743cbe341eec6bcf95e6d79216f73)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../{python3-a2wsgi_1.10.10.bb => python3-a2wsgi_1.10.11.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-a2wsgi_1.10.10.bb => python3-a2wsgi_1.10.11.bb} (87%)

diff --git a/meta-python/recipes-devtools/python/python3-a2wsgi_1.10.10.bb b/meta-python/recipes-devtools/python/python3-a2wsgi_1.10.11.bb
similarity index 87%
rename from meta-python/recipes-devtools/python/python3-a2wsgi_1.10.10.bb
rename to meta-python/recipes-devtools/python/python3-a2wsgi_1.10.11.bb
index 5833b13401..d8b49a572a 100644
--- a/meta-python/recipes-devtools/python/python3-a2wsgi_1.10.10.bb
+++ b/meta-python/recipes-devtools/python/python3-a2wsgi_1.10.11.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=e10d05d29ec6d8be8bfc503683f1bc9a"
 
 inherit pypi python_pdm ptest
 
-SRC_URI[sha256sum] = "a5bcffb52081ba39df0d5e9a884fc6f819d92e3a42389343ba77cbf809fe1f45"
+SRC_URI[sha256sum] = "a0e9a63d8120138cdaf63548a6cb4ea477d82bd8037a37ebf7f69448f5946653"
 
 SRC_URI += " \
         file://run-ptest \
-- 
2.55.0

