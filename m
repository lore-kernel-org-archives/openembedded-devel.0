Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6920.1796713172907309855
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 22:59:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=OT3HznnK;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=C89sHbbS;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B86jbYH3223326
	for <openembedded-devel@lists.openembedded.org>; Tue, 8 Dec 2026 06:59:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=sB9G4YGTFXh
	O9AJIAvBxRrSzyHlpd7NFLvsCPQ5N75k=; b=OT3HznnKpzq/SYWt7raUKF45yOh
	7/el4frwGEHfA6sU7TuGb1iv5QjorAl8O5oWflGL+CGGEx3B5MqMEumAqDtgPRMi
	q6RS8ugmBEXtSsyf0Xy7/Hqd8/v9jn9uP4woPYTiVu4phT/4ygEyYgUJpy4scz8r
	ridHgoNuvvAlcojL9iAvSFT0yNcjgMMajom/3D+vCshrrnCD9Gvwq6VpDW0DJlHn
	9HloXpPoo3tSmOP+6H1fn7PwOhj0CSHfWfSyRce1aYzyQrjo9LieLBCgMxYwoQSo
	G/SBaA6649YwhoSLktzV4ZZoWGIsuqWQR6w4y/9H0jAmKUfPPZL+KUL89bg==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsmpy8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 06:59:32 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-139b62317d0so13827653c88.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 22:59:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796713172; x=1797317972; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sB9G4YGTFXhO9AJIAvBxRrSzyHlpd7NFLvsCPQ5N75k=;
        b=C89sHbbSkmitzBWV78Wk1RiveSYEa4lpcwNxEE2mntEc8KmxCgVZSCcTRLw6SsZwcn
         EVCOYEtaO62vyYqLsbWECdFvEuMv2PpRPVbFQJLJG3gR4B00NeHq0j4S//oP0qM3prJ9
         oLudpItH9Fu1oAt4mp8OQeHspK6eaz5K8+0+LWwLu5c7wVEyw49dmmnenOlUVGAia2Lm
         30aiDEl3K/+b5J81hxIzM9q+4RgLJkhTydowAHZytNF2L9RTMg075N6XVSVqZX+pnHDx
         9OuzuxthSsr/xKN67xsKWFor/2qClsT1PxVZXqRrUnULndIHmPYJzRhjeTivkYkqYWna
         4nHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713172; x=1797317972;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=sB9G4YGTFXhO9AJIAvBxRrSzyHlpd7NFLvsCPQ5N75k=;
        b=jV7G7fXorwWmQmHydt0aEOTKK11YCrthCLEdBge9h/dk0OLcTxdFGLHC/zaFMQpdqC
         uIzfweBKoZK9VDk1aEFWPg6RN7M7xOndcFCyTjia/swm1MHw22Q7sYoesFMGRFj47NIn
         EMda2Phjge4mpyC+lMumSsWSjtDk5/pez42YipgxV6IX3cfHYnmQPmJqoXHj61KhlC55
         fYd7F5y0jwBIIffcFoI/aNgpwtC6KSO3lr/GOn7XA4Wl3rlyqtt/h/fIbh+Z8Dgnh2h0
         WcwV1xYzCCmlHCQ9GBlduEgVqouXk6GzGiNVNEmDE3y0RLqNgbcUwfL3do4zTzgAPwNX
         qjmQ==
X-Gm-Message-State: APuU4Z8q8lBazdL8EDKxgV80+0jOM12SowCWJ7pzoum3UjRkeYiTsw7J
	VbfURRQ76VuNKI6Ye/N+7+ZcifpCjdHAjXCIV04+FfC0Da0If+eZk57l7JyiuYCUoiAyzol0SPf
	vxiCZcMMVuGWLDoS0tO7SS+ifdLzJO3TKKZVi7dgoqGINUvMaQYdv7tR10uj8e9JrZuEK4uKdD0
	JiK+O4MqWG83yxmgbwudKDOA==
X-Gm-Gg: AZFdTZfoFQtO/Xm6CkjZAQXbSIZ23dP3eHaKiRgjLks1Zd3a69S00gggpiVjHUzRzqM
	zu58+rO9qnw4mZLjAFoFaV5SSXpBJa3C41/CMSsfTzjB6PIJJjwW+rzRWt+y4kQLgsdFLVezuN/
	IxFNQGHBhUciZyVBsqCPEUuA0EYkhZ9Z5LPgsIW7CRjkg/tcRZh2F2fsLRpa6bC3aIWPRPy4VrS
	zm70cLzAwPfAS9mCM9LQ6WwpZ5oxbX5NjIVKdUu+E8VxaiZca5L1ZdvLtOylcxefioIv8Ana1HB
	jehgKn7AaIV249fMUogfekglThOAmR2FbuHTZF9/GDYe8bVIsWL7I82CcG7yzljonygKIOaUbBz
	ih2P6t33qMehyDnRuMDdvtDhISnuiLFqEFYkbn0fLnTsh4n1m6vlspQUzgXHcdmdqxU79fCLdC6
	mtxu/W
X-Received: by 2002:a05:7022:7f06:b0:1b5:23c0:4f15 with SMTP id a92af1059eb24-1b5d711d083mr11630656c88.39.1796713171771;
        Mon, 07 Dec 2026 22:59:31 -0800 (PST)
X-Received: by 2002:a05:7022:7f06:b0:1b5:23c0:4f15 with SMTP id a92af1059eb24-1b5d711d083mr11630636c88.39.1796713171288;
        Mon, 07 Dec 2026 22:59:31 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d643dbd2sm42483998c88.6.2026.12.07.22.59.30
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:59:31 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [oe][scarthgap][meta-oe][PATCH 9/9] ttf-noto-emoji: disable git LFS fetching
Date: Tue,  8 Dec 2026 12:29:12 +0530
Message-ID: <20261208065913.3464820-9-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208065913.3464820-1-anuj.mittal@oss.qualcomm.com>
References: <20261208065913.3464820-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfX9LMwOjyy9hM1
 D9ZuDsoxGW/DbhqRXEjNafD7c5dbfhNrM7ZYpi7n+nFKAc9/ySpAAGhZPO6E7ohr7534EsPnN9v
 hr8R+jHkDssenkeuGrI90tirHIhYHSI=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b17aad4 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=NEAV23lmAAAA:8
 a=EUspDBNiAAAA:8 a=mqJmHQUiaPaRmLyODSMA:9 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-ORIG-GUID: 4LdyZjcDS1ZKkpgaBTNXniX-yFpX9uVD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfX/DoV0qq7lK5q
 uC/azcDQrRnfoOGPi4TYfUWQTNSLVCTAG3czl3fF3DRuJTakR6tHTAwpgU8LklNL+vyLZwcfuMp
 XFh3gzANIKpd6F0Zgdgv6yORSEpPC42ix9YwWzY5VpC8cnd/IhhsBAn7gQElS13/ELYkGCWi8j0
 lmkcrT472rn8gWc26qKQJoeSQGHyg6EnJD4zyvPgBKDQF/N44kUOIZUSHn/kRCDgtAUKc4pENo6
 Tiqw4fhMYVWZ36Tm2U3HDPOncaswytYH4JkUVcKkRLORI4UNJBdoRmicsY+7kMdm/2IzSh4GKeN
 7c1UHdvjE5j1dCgqg+pemwZ9Eb5w9p/8FsFy2sZg/EplgXEcZ6bAMfllr5cDZrZ7F8jyiOdS1Q3
 H0jn57PYVW62x2oYVJZ9CaLycGTfYt+6CIBcHLGMjdoxNqIvOon6z4WJjC4LquajVSzfE7cDq+2
 TU3Yj6LiZdta9EEMcMA==
X-Proofpoint-GUID: 4LdyZjcDS1ZKkpgaBTNXniX-yFpX9uVD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080025
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 06:59:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134220
Content-Type: text/plain; charset="utf-8"

From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>

The noto-emoji repository stores its 3D emoji fonts in Git LFS
(3D/fonts/*.ttf filter=lfs). On hosts without git-lfs, do_fetch then
fails:

  git: 'lfs' is not a git command.

The 3D fonts aren't packaged, so set lfs=0. This matches what master
does since 5ca9a90bcc ("ttf-noto-emoji: upgrade 2.051 -> 2.057").

Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-oe/recipes-graphics/ttf-fonts/ttf-noto-emoji_20200916.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-graphics/ttf-fonts/ttf-noto-emoji_20200916.bb b/meta-oe/recipes-graphics/ttf-fonts/ttf-noto-emoji_20200916.bb
index 9d6a9a6c2e..6698b9bdbc 100644
--- a/meta-oe/recipes-graphics/ttf-fonts/ttf-noto-emoji_20200916.bb
+++ b/meta-oe/recipes-graphics/ttf-fonts/ttf-noto-emoji_20200916.bb
@@ -5,7 +5,7 @@ HOMEPAGE = "https://github.com/googlefonts/noto-emoji"
 LICENSE = "OFL-1.1"
 LIC_FILES_CHKSUM = "file://fonts/LICENSE;md5=55719faa0112708e946b820b24b14097"
 
-SRC_URI = "git://github.com/googlefonts/noto-emoji;branch=main;protocol=https"
+SRC_URI = "git://github.com/googlefonts/noto-emoji;branch=main;protocol=https;lfs=0"
 SRCREV = "aac7ccaa4d1dea4543453b96f7d6fc47066a57ff"
 
 PACKAGES = "${PN}-color ${PN}-regular"
-- 
2.55.0

