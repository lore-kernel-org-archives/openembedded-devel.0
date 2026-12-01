Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5863.1796107469707998919
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:44:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=FNovjnyY;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=T9XmXh+S;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L6VA1043581
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:44:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=J+w/4dXWt2s
	15r3Gakk9RwotldCBxsyekvfKne9vd4U=; b=FNovjnyYhU+9LvQvmYusqF66qt5
	Peu/WqHcbQxGCvco6BR21UiA7MXlaEI52JQftDfA+vVQHBFru4TUHkUPAcH6X8Pg
	X9xge+JHLDcXuLaVmManfdig1cxW3+wNhBcxmnR8VUTeX5h064vNJsde1AX+7o+n
	n3Se5P6hUdY7uBAekBHRNHJI5idc8Esujq2ZzdCJgKJb8UST2N5lKL1emvYxkaFf
	8WOzJ0PzV7I78MJQOIb6yDoyczqGLKkkHI3oo655B6E9FjaK7WAChwhCdHcAcsrs
	R5hlu/cV2IdzH5MHH/NCocDj0xeae+8T7kPrv72oXynqG7+AUK0VzZReG1g==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke318gb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:27 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386ad819860so6518793eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:44:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107467; x=1796712267; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=J+w/4dXWt2s15r3Gakk9RwotldCBxsyekvfKne9vd4U=;
        b=T9XmXh+SBrfNEm4mll1pWBK37nqw9Q+GZQyre+MC0z58W5NWbcKRyd68x1nThuVyGV
         saZN+OKczON6dnw5JNN5Skl6/i0ihiF7d4opmu21R3LdTb7IeIb6VSkVzjou3tlu7NuX
         DesBitACV+xK6uPghZvIOKvDCV9O/gcuU3wB8+N56+YVPbnV04M8oX0qhhD7oQyORW3V
         ii7ZWlDx2H+8jDzbUibhoP/sCZeH4IuZtOzF/mg5xKcsvMIjBMp9F8haFrCVVlDQnKNw
         gE9nSTkUs+F/LBTJx+E3VDcKZq9+0XTp6YAjmxbORGSG1GJFTIv59t8zl8eLwFNP2g1k
         flkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107467; x=1796712267;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=J+w/4dXWt2s15r3Gakk9RwotldCBxsyekvfKne9vd4U=;
        b=Nlohf8yroDjz/L09N/0ganXAcxNnn7KIDUnYwoISwTeOP1HVZrn06B7A1JoXh2yKqW
         qQ5YCRdWrRcp+JRoSW5SDS8r9sw9b70+wOSzuCUmmesADPAVkCneDDRUv9buX3KkvisL
         OtWE1I0LrLImRXppAmkyUBJx7A3PthdK6d5ko2MqoIs2UUpi5lU3lojBTDiU8VqXspjr
         eVU66Px8tN5Yw0JN9HcVJsvbVruxQoYpmCnmjN+hAivro764PwMLUHHxNesDqO9r988W
         3DGapro8051R/LAGUN+wc4u17K/pEy/oDiGEqTdkWZ4AAlwShjD/dIg0/PH4MQf98h9n
         Xkbg==
X-Gm-Message-State: APuU4Z+/m4ZlIEDP1Pftbr8rXBU9+MtVWmExS0BN3iBEV85kMrWeF96+
	g7bOZ2FRcr4mUyoiiyTWHGGt/A/dq/bNbQT6PsF/ZVwlRN6iAn3FzAFpBIBFXTHA+pmvyNmvwX0
	nJEa23CmO1ptwMSgqQuYdqR/a/MEkvT+5SnNejbdT0uItMVnyAUkHrDyjYWRs4oxrDOmB2hF6p5
	18sEXeUzDL+EYCC0pM0BISlA==
X-Gm-Gg: AZFdTZfO5UwhhA8zllpGFmn+Xbt0DAqEBEZzWyuvkVQEy5/S3ml2ECtgqwCM1JOJnCu
	QY0D5+904OiqtD+pEGKjbH6Tks1qBWOTGmxB1+zcjJQvj//94bbENPYEz6XBPsYGTOjLe6pdvo5
	9k3RhxtUoeKNrxkfWWk8+5Y6FzFG+RrKvpm3u4ceGaxTb202aq+xYqW1sdklvz3oPuHPLY98V2S
	xP55Ssv08ByD1toms/eBcqag0+Y4HnxtkJwLrEh95WEOCMfHnuTyHE5EgEBEYQtHZJRNHi+gRF0
	Wgn9w4/3d22K5517Wsvt/9XTnaWz42s0mwTZe1D2njQmqjjw9VJobsdgan3UJwvdJIkGML8r4Ol
	ZHD1/s4JG5jU4aNAepkNX9FYKgSkspg0QJEtyVugF4rtwNnv0bJsyffzFuN/U0NINq+MzyNORiT
	uvmy40
X-Received: by 2002:a05:693c:8083:b0:377:678:2309 with SMTP id 5a478bee46e88-3856ef47a98mr38267110eec.15.1796107466965;
        Mon, 30 Nov 2026 22:44:26 -0800 (PST)
X-Received: by 2002:a05:693c:8083:b0:377:678:2309 with SMTP id 5a478bee46e88-3856ef47a98mr38267086eec.15.1796107466401;
        Mon, 30 Nov 2026 22:44:26 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.44.25
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:44:26 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 10/45] khronos-cts: Add leading space to SRC_URI appends
Date: Tue,  1 Dec 2026 12:13:26 +0530
Message-ID: <20261201064402.3934788-10-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
References: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 4CsnpP2cziNGGcJ-_XooHKBcciGI0ong
X-Proofpoint-GUID: 4CsnpP2cziNGGcJ-_XooHKBcciGI0ong
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX29KoCmrhz7WV
 0CZwNiSwutZ9Ingv1lCrArsx2FObP53HlxvRLQtuRytN+zQdionJg5O57k6G4Y4oh4tiNzYOsTj
 UfhdyTNyy9WPMJHOmN8ZH9hOakU9n3Eo3+qRsq3jLBEcRoqr2GLIZYE5YNjTpUhdBxyMoiRfYBL
 f+TkSnctx7tT0Is+lQSCEIxVUtq8pK0ir9DtycIjFkTT6pR4cz20+uqdtQGHzR5a7nHdLEGWN4p
 cdDdyMBICpF4RGvgiO4rTQrmrSoLrto9tlvvQtThAMLOA7vO+be7AKWEkmbUDz4xnhGCi4Wl2Ep
 iJJj73fu8Dwc1/fOWgXpPDU1UI4xaYCdZNvXrILnlc7AWod8bt9VdJcTag1fb92L5BGYniLPOwv
 slmQopqawyCwfXL7UwLaBR3nDLZZvyyG++KvJhMoQ0WLDzonhI6eHGuIZtWTI1G0YznuFLBPcPg
 IOrw8OWV4bYnmTObvSg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX/CkUP6fJGasT
 2A09N8nVXB52k3QrYbi5ayZ12MJcJAd2jQzJb5YCmxQxQyvwiNxv4yqD1Xw3gtuthcd2ZX4CQgg
 0ozLLn5Ob29XOKPSkqTSVx0At2mfPEQ=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0e6ccb cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=NEAV23lmAAAA:8 a=VLSJctugopUa6YUQHXcA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010026
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133704
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

The libc-musl and toolchain-clang appends have no leading space. They
work alone only because SRC_URI ends in whitespace, but with musl and
clang together both apply and the two URIs run into each other:

  file://fix-musl.patchfile://fix-clang-private-operator.patch

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit d84693e930e187d65f30b058925cf2915762f0be)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-oe/recipes-graphics/vk-gl-cts/khronos-cts.inc | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta-oe/recipes-graphics/vk-gl-cts/khronos-cts.inc b/meta-oe/recipes-graphics/vk-gl-cts/khronos-cts.inc
index 02f777926e..bfaaf294bc 100644
--- a/meta-oe/recipes-graphics/vk-gl-cts/khronos-cts.inc
+++ b/meta-oe/recipes-graphics/vk-gl-cts/khronos-cts.inc
@@ -6,8 +6,8 @@ SRC_URI = "git://github.com/KhronosGroup/VK-GL-CTS.git;protocol=https;name=vk-gl
            file://generate-srcuri.py \
            "
 
-SRC_URI:append:libc-musl = "file://fix-musl.patch"
-SRC_URI:append:toolchain-clang = "file://fix-clang-private-operator.patch"
+SRC_URI:append:libc-musl = " file://fix-musl.patch"
+SRC_URI:append:toolchain-clang = " file://fix-clang-private-operator.patch"
 
 SRCREV_FORMAT = "vk-gl-cts"
 
-- 
2.55.0

