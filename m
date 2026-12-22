Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71299.1797931810746308093
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:30:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=O8BjUEPy;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=PBF7P0DX;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BBOC1651588
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=VDifDTDUg4D
	LsjVH9/4NTCUnWT1XzOO60kvel7Jf6V4=; b=O8BjUEPyL/hKKTkg8RQQUfmPo+5
	fr8bnTJ5CtY3+Xk6B/Wg3UbtP6Gah0Ctpww8vx/8IKZIxkbYQYBvkesGHtDd12g/
	wflxkGXa2bmA085EyahW6A/ExiSQPQpXFfEf05qWow5vRulla/3yImFPbJkjB21B
	WKvOIO79TshnClz1msFhK8kV4kLkwJNqx5bAVPJS89oxpI15H7Zs5yDhhG7zKYzd
	1mxgfn45Gm2oeEg6GVfYq0qx+Ay6cYCTIJFTOc175x8SImXjcQ5LOQxh3OQ17fji
	2lszW2ntp58aJZ7QzwJMuMeJygHgpKbP8HZjLkUQ0H8qSSY+b1TQHoPw42A==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbtnj65s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:06 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b6202bd000so1337850c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:30:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931806; x=1798536606; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VDifDTDUg4DLsjVH9/4NTCUnWT1XzOO60kvel7Jf6V4=;
        b=PBF7P0DXsfjzSfO0B7Bp9EW4dw6V0mFL6yzsZYGxB+5VlcXh3FMXngVjJ5K31ZmXfT
         BCRV5DAyo0PPIJ0TVQ79ootXP/dj6PSGyaeKrjc/L8NwpC/CLBKSg6DlqZgXXFjFVZko
         JLOHt/NjBkFHKeGeVTRVZ3ouD/0ApTH73aKnB1jUWVnbq+ESBPWBGsqRnUp7U4f+zDfe
         1FABYISmezYBRvtSbbrpP3vHmZbtCO62OLhS/06V8k/joMfEKl8NcBAN2G76HTRkDGjH
         CoEkC1SUbkQoKuDajAI27BSQcNNMhuOM/KuXYlUP34PR00wdMMLthSiQJu3+5tLnF5ia
         M9OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931806; x=1798536606;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VDifDTDUg4DLsjVH9/4NTCUnWT1XzOO60kvel7Jf6V4=;
        b=bmhp8ocRyEW5RM+2egWQVKT2l5fA9ccopdps9MZgLwuZZhZmrUtaDecHACr8JYDEI6
         NyxPW6ouF7JfewPdNgzIkuZZJ73F/Smp3ldeHZm5VzPL/j4cSmXoHnhipylq+VKUdOGp
         yLqrmqNV01ZiP+I2P2abQb5Imwxt+7epKehgRGLqvaDei0f0QdBtJ9tBiJQTuVYzQt28
         x/BvEMj0VNfxlr9Hvrlecl4ExLKiwxT2e9BJAjo5rXKEQeV3Cl3YwxU6bygkqBMzDTrW
         sYd906fUzZRncmUIva3lCs7ZaHcGcQJo2vv27Q2YO/I88gFHlmdP380PeAgQceAgm5Ds
         ytqQ==
X-Gm-Message-State: AB4q+uHbrv0mvQp8AyEd3YBvE6n2ggZ1DxIsFS3USiQfCqJiRDUkbgZp
	q+b1c8jk7zvbyB9k8tnR8z9JlJXCNZvTS3SRCCm7Hcp/MQ3PF9yHAuv2P/jTeZMvSyJf4qFZK+V
	lVeeKi2CLuXWLiMJF4WZBBp+6n7ggBypEwoxrAkjhG8z168CSSXgK/6+0WiPuOOOfJ0QrO9iQOt
	okfcTVUk2j9F2OXGC+XJ6xUA==
X-Gm-Gg: AZFdTZcOZNtYvNqzxGdtGxCLXbwe9ShMWtEMdndwGu8/EfCjT3cltnhljOgaVZQ1MGx
	DDJOjcYpnD6YiulbbdO7eYt/0Kp8jxrlltKnrU7MOWfBixPk2tQvuTukxQdLmiSsL6uC+lbHIAa
	TVaKuFxyc9V7slwif22SjNmf0sT4wvlL7qi+6XSH6DbbbOgO/QSWG/qwWGuSHc5VEFiaAg8QNAr
	kGsz7C+d8CYEtzLELwCQQDIz3hTHEpjXYeDHHMok9fsrcRy/gR7jg9bmtU80d4DQWFAmH4X4RA9
	y72pHPBnOJUTm8a60kFqKKUJQRmji1hfEd7TmziQBlCbZG/y0HGr4DAkNVH6WECxVP4sNSSbo/J
	PtSyUlSNqMj32dJc2I3TnYdHf60kSR5/VLHvH2uLsrmEhIkU8wa41kUiHA2uGryaRhxyzP6nz6E
	PahqhRHqNR5Kb60kk=
X-Received: by 2002:a05:701a:6949:20b0:1b7:5dfe:be32 with SMTP id a92af1059eb24-1c9b76faceamr1342257c88.9.1797931806067;
        Tue, 22 Dec 2026 01:30:06 -0800 (PST)
X-Received: by 2002:a05:701a:6949:20b0:1b7:5dfe:be32 with SMTP id a92af1059eb24-1c9b76faceamr1342232c88.9.1797931805542;
        Tue, 22 Dec 2026 01:30:05 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.30.04
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:30:05 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-python][PATCH 46/56] python3-aenum: Upgrade 3.1.17 -> 3.1.18
Date: Tue, 22 Dec 2026 14:58:42 +0530
Message-ID: <20261222092853.1254691-46-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: RansSDT8oZpIlZ-tnQCVnQ0K4B__ITcs
X-Authority-Analysis: v=2.4 cv=UNxIjyfy c=1 sm=1 tr=0 ts=6b2a431e cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=CckQENj0AAAA:8
 a=EUspDBNiAAAA:8 a=kWKMyHKZbyWFOmuw5TMA:9 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX8nyunDd2CZ6h
 QrRUF5ird0FgjAi4VX2fUVNu0qL8ishZTY2JWY+fdTrM5uf2c6eiMCU0RvSracCFFKB32BmfsS9
 tCQ/yiWmWDcZwOLxN6vBtPHlikBeXXk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX/LhiSCEz0GpW
 9xldglwoaEAeQsoGA9PpbkjKGq5j76yx0jyvsjAguGiaxZo8rpKkiUuN7yrgMRsT4Uy65usUfRA
 5cuFkXcfZ34GkHvhvoW54/PT9ezSA6fW/bBQB6AU3J18AhL/7FV1NKwoipB+CDaZ6UbsbPiN571
 cnXM5TU4asMzwffYgu3rHGzA9vyGJkKBXLAc58A46b/CfcMXzhtRFbuvT1/7IUDjMMhTVSJ2R0/
 oy/MpTny0Gu7jo4Y0cg6FNgzu92pKVSA0mNIxGiZhHuXKmDYmr+wXSiu4i9O5dozAAunGoa3A3V
 HZip7MeXmJhgOfkJyphodb+rjq54tuzmsOhCMieoC7yn3l97yszfRY4SUus4js+oI52mqj8fP1q
 qMgl17l36uDB0c5jDsg/ztX/9pI/tQQRWv7rJ/RSyFtfOghExc+Vxq7Br0f2dtVjQcnvd9aC+Zm
 LRmP5pIx07lxJQTjfBA==
X-Proofpoint-GUID: RansSDT8oZpIlZ-tnQCVnQ0K4B__ITcs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 bulkscore=0 spamscore=0 malwarescore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134844
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Bug fix release.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 8d999f2487252216c56777b4b12842ab949a36ed)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../python/{python3-aenum_3.1.17.bb => python3-aenum_3.1.18.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-aenum_3.1.17.bb => python3-aenum_3.1.18.bb} (77%)

diff --git a/meta-python/recipes-devtools/python/python3-aenum_3.1.17.bb b/meta-python/recipes-devtools/python/python3-aenum_3.1.18.bb
similarity index 77%
rename from meta-python/recipes-devtools/python/python3-aenum_3.1.17.bb
rename to meta-python/recipes-devtools/python/python3-aenum_3.1.18.bb
index b6c292c268..b6fd9c4204 100644
--- a/meta-python/recipes-devtools/python/python3-aenum_3.1.17.bb
+++ b/meta-python/recipes-devtools/python/python3-aenum_3.1.18.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://pypi.org/project/aenum/"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://aenum/LICENSE;md5=c6a85477543f8b8591b9c1f82abebbe9"
 
-SRC_URI[sha256sum] = "a969a4516b194895de72c875ece355f17c0d272146f7fda346ef74f93cf4d5ba"
+SRC_URI[sha256sum] = "e02e12ea6606b5ff0a92a872933f4c22e9c0f51a43c436e97ae0eca3ee51c2c5"
 
 inherit pypi setuptools3
 
-- 
2.55.0

