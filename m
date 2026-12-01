Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5884.1796107513123472745
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:45:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=Kr3yQRUi;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=Fuh4m/Fn;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12LVe61946713
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:45:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=PLex30codYL
	h31EeJmPHoxma5Zd+z5I1/FvVCrKUQjY=; b=Kr3yQRUiQT8NzVPTLfkpoIGqAu0
	u4JSloIkqRyn1kOA2CamuFEMcu/1/sXQJntx/LZJFaEBTpUxkGpQ1z3+xH7iXLIH
	uV49/CdiRCgJZeN8TADzSXw/aEKZvsP4SkE1vTcHIDLeb5MN8ziX7hBzNFTsw3DV
	S/6BMBJAu9rgfakIrB70efsDA7fO49nSlc4v3sjg4KDkKoVtFL6AvFSYVvFZGk8B
	8u/vtnPiB3AxNV1qPyP93BcKCrQFMlHoL8tU0yJ+gv4/PJSFGduYJay7155WYrM2
	UKP+5Lcm+0AIt09S/uyXqCzuVjyhPqKp0lj7V6hrUenTkfKnaxaw15nZ2Lg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cphtx1p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:45:11 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38355b03cb8so10525310eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:45:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107511; x=1796712311; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PLex30codYLh31EeJmPHoxma5Zd+z5I1/FvVCrKUQjY=;
        b=Fuh4m/FnlW9qd/OQB776o1rb69kPNbKXScoFVfaAldLqpfG2EQwAkh36+POAtbFB5o
         NkYLR0w8kPyAgh3HwBqtr/CXFSOsPN6jj/Ox6GZ7waAcO0HBuLd4+8qVL5gmftUhIXFw
         V0GNxymhmFIK2C6GJIvmzN/oC84kcYbbxKVaq2ZcSZyU2tCatQ+9edMgbbUHuHV2h0tw
         TsTRelwCSEv59LOrKvqHncICnrvOMY21k/vx6te7QJpBPZrfYwvHYVKeZfbe0ll3hNx/
         SgBsAJ5b/OXE1KfWQarSHzdeh7xwaFD5YUynbw3d+ww5Ejb616foO5FwYlJoxNbmnIGI
         CdGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107511; x=1796712311;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PLex30codYLh31EeJmPHoxma5Zd+z5I1/FvVCrKUQjY=;
        b=zVe3VeAbMVkEXBVqnLkasnmSsIl7YVNelYz1ocSYIM4pNYsMnEwivPaxsm2nhm0Ds+
         np9HqMFqieUgW74mimGvkWaKRd6aOZuMFgduRDO4CzUio8TBjI8EmaO6ZKj7qnK4VeGY
         CxFy2rN6cTbX4G8NV/P9wcxJfKTEhRRyKCafr0ktw+vLoEsT4JGXCfh2XgVCTV4gnJ9+
         JBor7L/oF6J6G3BX4gxNGB0526yrh41murGC1y6jedog9ArSNgpWqmHKos1hDVu6Jh3/
         4HeW+CH+rjFjm3Ik1iHAeTQOE07FAzT3sm2RUD3R6svSy5RLWVKJZnXHQsLmpkiMCkQJ
         ZNrQ==
X-Gm-Message-State: APuU4Z+LodGNBSUSQjJqpSg4BF/1+rr3eSlBHQmxgSG0fWTPxMIRRDGr
	erL3v7vkqa5n9kDewxtFyZJLaKV1VOrKl8Hmytk+OrjHxqkWZcfebRQKvhaFisGF6cVi2Xo2v/a
	gcoF/CQLgjwNtx9BIOgeYpjmSdSKT7c/uMukIT7vBN9ebXVd4hOFj6I8AEw0od1JMsmAO6ULjAa
	5WgBdIYzsmMXC/58ihWp/zvg==
X-Gm-Gg: AZFdTZdgnqOGshrn+K3+giDZk+drYiMcEWbsBVn7abtYa83jl+jqqiA1PEFKrr7+ckH
	2Ek8BcIQ90YeAAwLUwDanoRmUWpklQh5Gwf8MVXQ7qaWdH3bUf0wD3sOQtWg3jcOgvsmwmaLUHU
	JBFpy7ohZWbIQfL3gz5MPHGx4evV4YXWs2yGM8uHsHJFZeCcrpfITEuJT0c9wN3RnX+HuVkBvTY
	FosdHh4or4j6Cpjk7szT8ZOIzYZUhX2yrm01T37wpuMCBGBJ6QOTLlz6wX1P5BLREz8v1Z0ozIb
	3cH5GM79TmgZfUz0vw24l82YZgRFq0JKNOqmILufKpsfKGfkPMEU1WnMaW3pCOp51b79iOof07y
	wj3U1Iue1aZEYxcG3GK/ptVyc77MsSHypKuDYn/j+NiXWh/pp80ct7guboInX2pWLZOVTR/g75g
	3SHsoh
X-Received: by 2002:a05:7301:e0c8:b0:386:c724:cc68 with SMTP id 5a478bee46e88-386c724ceb2mr19656533eec.2.1796107510671;
        Mon, 30 Nov 2026 22:45:10 -0800 (PST)
X-Received: by 2002:a05:7301:e0c8:b0:386:c724:cc68 with SMTP id 5a478bee46e88-386c724ceb2mr19656517eec.2.1796107510127;
        Mon, 30 Nov 2026 22:45:10 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.45.08
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:45:09 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-perl][PATCH 36/45] libmozilla-ca-perl: upgrade 20250602 -> 20260813
Date: Tue,  1 Dec 2026 12:13:52 +0530
Message-ID: <20261201064402.3934788-36-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
References: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Op/aWC/t c=1 sm=1 tr=0 ts=6b0e6cf7 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=mP_egMChev3D75q4C1wA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: C1a4O6i1ornPFd9WfAwwAHqJz0pcDgbA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfXxdmqPF/TjO5q
 0NDMAL4P7liOAElVd6a/pbcS3rmVs2RNIBto0ZpQRa6m6eGJzE39at9OFNN8gYTaMvwRbK0TJjX
 L6YoFJA2bPKMOf30O9X+mHnepv4UNXA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX8ba5hDgoSG1R
 QVPRmkt2xFRoQv2oKBth8J8m2e8dXFxuG/BmQ/u7yYBi4Y0d018SGZ4LTWLjYGDSQLBWzGi/L8C
 eSn9hzCYEGxqg7h+flGEnY3IjDb3pzq3z+gzdqWQriCF+n9snjWz4s7vQYZGwQD6H4SYqV2s1pv
 pSSjVwyv5+exJOTJrlaCxan2Pp02eKEeedf2W+cXyuemMM31HP8iBdeVAxdnpjliIhHI3r6sYI5
 tzb4MWpeepVTc5lpTI5uTqptDFljk82g2Av+3AXXpOW2IrxqcW4C0k1uvYieHHGa5o29riJrD6+
 2x38wC1yiVwixEW2ImJONmyAKXSUS08TjT/8bGaMAQ32CXS6rKFrVINY8gDYpdS934OBYF5qnla
 i6htTJD7MCxiS+UWi8bw/3gcUMuo0FzAQECPK8i+LynbqAsBmuOq8BvtyYjxA0rvOsx+gNRXTVD
 w/OI91BIi0A1QoZ9JHA==
X-Proofpoint-ORIG-GUID: C1a4O6i1ornPFd9WfAwwAHqJz0pcDgbA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010026
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:45:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133730
Content-Type: text/plain; charset="utf-8"

From: Jason Schonberg <schonm@gmail.com>

Changelog
---------
Changes for version 20260813

    Update from Mozilla repository to 2026-08-13
    Added certificates:
        OISTE Server Root ECC G1
        OISTE Server Root RSA G1
        SECOM TLS ECC Root CA 2024
        SECOM TLS RSA Root CA 2024
        SwissSign RSA TLS Root CA 2022 - 1
        Telia EC TLS Root CA v3
        Telia RSA TLS Root CA v3
        TrustAsia TLS ECC Root CA
        TrustAsia TLS RSA Root CA
        e-Szigno TLS Root CA 2023
    Removed certificates:
        AffirmTrust Commercial
        AffirmTrust Networking
        AffirmTrust Premium
        AffirmTrust Premium ECC
        Atos TrustedRoot 2011
        COMODO Certification Authority
        Certigna
        CommScope Public Trust ECC Root-01
        CommScope Public Trust ECC Root-02
        CommScope Public Trust RSA Root-01
        CommScope Public Trust RSA Root-02
        DigiCert Assured ID Root CA
        DigiCert Global Root CA
        DigiCert High Assurance EV Root CA
        Entrust Root Certification Authority
        Entrust Root Certification Authority - EC1
        Entrust Root Certification Authority - G2
        FIRMAPROFESIONAL CA ROOT-A WEB
        GLOBALTRUST 2020
        GTS Root R2
        QuoVadis Root CA 2
        QuoVadis Root CA 3
        Secure Global CA
        SecureSign Root CA12
        SecureTrust CA
        SwissSign Gold CA - G2
        TeliaSonera Root CA v1
        Trustwave Global Certification Authority
        Trustwave Global ECC P256 Certification Authority
        Trustwave Global ECC P384 Certification Authority
        certSIGN ROOT CA
        ePKI Root Certification Authority

Signed-off-by: Jason Schonberg <schonm@gmail.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit d8cf946e49d370d2daf3c16fa12a6d57d90e027f)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 ...zilla-ca-perl_20250602.bb => libmozilla-ca-perl_20260813.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-perl/recipes-perl/libmozilla/{libmozilla-ca-perl_20250602.bb => libmozilla-ca-perl_20260813.bb} (88%)

diff --git a/meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20250602.bb b/meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20260813.bb
similarity index 88%
rename from meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20250602.bb
rename to meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20260813.bb
index d5c7db4764..45eea1db89 100644
--- a/meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20250602.bb
+++ b/meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20260813.bb
@@ -10,7 +10,7 @@ LICENSE = "MPL-2.0"
 LIC_FILES_CHKSUM = "file://README;beginline=32;endline=39;md5=51e666dce556490a1132e937ad3f8729"
 
 SRC_URI = "${CPAN_MIRROR}/authors/id/L/LW/LWP/Mozilla-CA-${PV}.tar.gz"
-SRC_URI[sha256sum] = "adeac0752440b2da094e8036bab6c857e22172457658868f5ac364f0c7b35481"
+SRC_URI[sha256sum] = "81f0bd9665eacbb6feef13b0fa16fbb30162c09292542b1206434e569196dd9b"
 
 S = "${UNPACKDIR}/Mozilla-CA-${PV}"
 
-- 
2.55.0

