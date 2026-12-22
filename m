Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.71903.1797931739799135839
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:28:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=Lm0fdzwt;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=g2i78F2O;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BKno3260018
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:28:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=JF6yJQSPHXTJ0ry1Y6Qw/ybw5cFl7EbmlNf
	jchBeCrY=; b=Lm0fdzwt/FSVhin1iznSLijlkXFEZCWPmrgiGaqF9H58jLEN8IC
	9xEJPaUBQT5rMeCdbRSuvbbYK4K+Ita1gg6py+gM7hC8JCFsgkgTTk0dQ7ZWpu0q
	guULhKON5TOailFegnXE1Vg19hnm5aERVDXwLHjsWV+P4Fu3dn9J4JbxhU2eZeZe
	RDu6uTl3p94u46SMhj6FMP2JevNINoBRsi85hnojOLEETMvIFzn5pdpG2XpY9ZSu
	lrI4WY13k+AQVUmeH8XqSv0V0pyNo04NfP/mFVKSVxTMJP8ibJJ6NVdvcSNv7A9+
	16g91f34kEYSupmvRjIBq9b+QrlGH+Fh0Vw==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbuga4wv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:28:59 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f0e191so364431c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:28:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931738; x=1798536538; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JF6yJQSPHXTJ0ry1Y6Qw/ybw5cFl7EbmlNfjchBeCrY=;
        b=g2i78F2O8RBOrxjdOkBCK0rhHSXzjRe6isFE7cB7/KlzMzfCEqKRkFJQ9vVQS3I6iN
         /zm8HS9r/kByAXyuXmgXP9zqsoPQUNT8+ws22gsOTGvTCxl8s2arTokKXL0/G094fFwo
         MxfIjQWOwlL7+nLwXhajUeHwNCN9hoYZf2qRgke1RlbmT/6+lYRJuXcu3+S+uMEW3CNu
         EMBW/aX+5WlnJvWisX3iJIOLgfML2F4Ly8if0En1JTxcXLKKRAmwSA43J2YMdnsgLJzK
         QA/h6szK3MJUVASX9ozzHaj8ATbtyQNUQKyPJoSl0RQzzh50PQX+5eR3r2/A9O08H4d3
         EPgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931738; x=1798536538;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JF6yJQSPHXTJ0ry1Y6Qw/ybw5cFl7EbmlNfjchBeCrY=;
        b=JZIoJqvqcscMJs2c5ZD2P/tjV9RDvi0q5Cn9nl5eQm4M1s1KcMqSI4alBzm+nai82A
         xHo+1tKTaIT+g4aZufXu9zLxLvB+UAu+fcU5taeCppy6DT8tldFVY9ufeQm3g3/Q7Ang
         F/veVPsyeh0SvmZueVgGyGshBb195HkrMkGO5Hhu7LdKCrllA0m7fT7TPYVo9Mbag1Wh
         ST79LfTKUZwncP0BXSI0BUy1mCmte9jI1yzYiDvMW9LYcgKntl2nrMrTN7OmqVC2Naen
         pMxVE/BaiDUT0tJ604IsxT9wlYX2+oY8tdzkRph5CtT42kWTcQx5Ze8olaCI/lAT/Uf2
         gP9A==
X-Gm-Message-State: AB4q+uEctiIVc/aZtEISFizdRwNFijFtNT125mKqRV60lmXDVgyzBIDL
	I0rMJQpOPYxYqKbg4FPzzglGekXWhYCZtlpxuV1Bk0EapM+ZQ5ak2PooHIjad6vr4xLb/IhFZGy
	XySGkvDBWPb0W0j6ge45lryCPzfd7vaLhY+ReZnTRXUcvTY1QtMF+PdUfKQr2ues4yd9eMPk48I
	fepl6xRCg36AEY+0t4Af4mfA==
X-Gm-Gg: AZFdTZcjU3tmvdO2jKfNEDvO8QemjnFzCic6FtuwJaL2IcZ3LW8mP6bWZxtXRgUJORg
	lrHo8YkmMQkDL02HP9ZWqNsfdZ4CNaiupYmMRvHpgziDjzXeVhGjIfVDe56wgw9shwNPMR77CZi
	8EQqhCHlE1RP23+99fUjnorPusgJZ4F6uT30hnZXM4/B+RbUv6a64BLJUcZXrtFHIIFfpS1CBDa
	G7n6aYw4G4P36mruOYXppDB/UFSY2F8nHnCyNv50NT/qheLAvhKveqaPnN//o113ouZ6wSZb7NI
	gUn8o9ZPz4axcNp5q9a1lBg4KGHiREAtOzpayatl4bYAEHX6guPVbcOa+fsdFCAhVyuBLYxUF8p
	wp60UM/gkcTDWQC7Nh0wsLEbyWSrJd/znezkuSAG5o/iPko4K1H+xZFA7qTgPsECKFIUYuXKVUv
	/JZrWmWQ1ho8VzCZE=
X-Received: by 2002:a05:7022:787:b0:1c6:a641:1b77 with SMTP id a92af1059eb24-1c9b8c29458mr1976213c88.25.1797931738441;
        Tue, 22 Dec 2026 01:28:58 -0800 (PST)
X-Received: by 2002:a05:7022:787:b0:1c6:a641:1b77 with SMTP id a92af1059eb24-1c9b8c29458mr1976176c88.25.1797931737685;
        Tue, 22 Dec 2026 01:28:57 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.28.56
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:28:57 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 01/56] dash: upgrade 0.5.13.2 -> 0.5.13.3
Date: Tue, 22 Dec 2026 14:57:57 +0530
Message-ID: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: w16U5_p-nl-C6LjCLZxtFszHDN3nYem3
X-Proofpoint-ORIG-GUID: w16U5_p-nl-C6LjCLZxtFszHDN3nYem3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX3SLGJ3g8gu62
 Ppnfal1z9i2a5y4mTFD+gFhSrs0QM4cfGRGXQJ5Tb4JyAZIv0qo5UFJ4bf2A0CADN+q3kZYr7RO
 zFKHF2Bi9cr59hF4+qOYkUNEB0m/kq8=
X-Authority-Analysis: v=2.4 cv=R4KWitRX c=1 sm=1 tr=0 ts=6b2a42db cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=FNyBlpCuAAAA:8
 a=omOdbC7AAAAA:8 a=EUspDBNiAAAA:8 a=hTKegDsNKNvXJLCNnEIA:9
 a=Fk4IpSoW4aLDllm1B1p-:22 a=RlW-AWeGUCXs_Nkyno-6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX1z9jOlsEEl62
 DSPv4r9DrhnMSq+utuFoChXEsyrNoWF8phBVgcv7Y8mCGTE1lYdYqnaKUTrcJgm50/pKPwxCkEP
 fkfkK6ufvTRSTvvochW7d1LSOjXinlNrfN2PR/6io3iXk6NHz7KHjRPE2YLEfrjYG1ShfV4mwz4
 NZHqLsScFKLbnWLMYQJ/U+B8P6wWHyWd6GblFipuNTaMOf86pk3PqpZsIpgOCnngoob714lvato
 NxspGy00RgKkoe3n3zlJM1DkTBX1hh8m3MaGQuu/ec+hPMyBCHkTyqsYg2Nz9SZZIBBfmKq3ctq
 DUXPoPAR36rtEMm9RtKp8xxcAFhbtbvCBOqtCCyq0gMqKRkoxsk2pOOQF9UbsxQ8rQs+6RBw/6U
 XAqgE4tDW/dDnDDI35jvcyq2L9ZlWDIWyH9gBcvUDb8RnpctEqechhYE+KzzEPv8LxgmX6lX3WO
 1cFooz+rGaMjzBql/MQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 phishscore=0
 adultscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134797
Content-Type: text/plain; charset="utf-8"

From: Wang Mingyu <wangmy@fujitsu.com>

Signed-off-by: Wang Mingyu <wangmy@fujitsu.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit e953ab856dd2fbf75cc259b6f2e0e37ee5065421)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../recipes-shells/dash/{dash_0.5.13.2.bb => dash_0.5.13.3.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-shells/dash/{dash_0.5.13.2.bb => dash_0.5.13.3.bb} (90%)

diff --git a/meta-oe/recipes-shells/dash/dash_0.5.13.2.bb b/meta-oe/recipes-shells/dash/dash_0.5.13.3.bb
similarity index 90%
rename from meta-oe/recipes-shells/dash/dash_0.5.13.2.bb
rename to meta-oe/recipes-shells/dash/dash_0.5.13.3.bb
index 94a5d87c5d..48533e908a 100644
--- a/meta-oe/recipes-shells/dash/dash_0.5.13.2.bb
+++ b/meta-oe/recipes-shells/dash/dash_0.5.13.3.bb
@@ -8,7 +8,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=b5262b4a1a1bff72b48e935531976d2e"
 inherit autotools update-alternatives
 
 SRC_URI = "http://gondor.apana.org.au/~herbert/${BPN}/files/${BP}.tar.gz"
-SRC_URI[sha256sum] = "e7136826b1eed6ce3193e8affa2f70b1b2b9168dd91ffa7ddb4f46e9e62054fe"
+SRC_URI[sha256sum] = "a83727c1299ac4c3d9d43979393b3a4eb00275d5636ae02526e7979d51d6fbd1"
 
 CVE_PRODUCT = "dash:dash"
 
-- 
2.55.0

