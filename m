Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5885.1796107514694420193
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:45:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=nRJS6tS2;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=d6SS+F7n;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L2XW4080666
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:45:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=BoePrQ3DSWT
	z1smxIDVljMcgBnxqp2kf+NsqETqbLkE=; b=nRJS6tS2QWtxgGEoUk9k0PuamEd
	lCp4hXGn2QMNMapvqUoilPbOZJKIWQr7JNZAcSdURQWcj0Msu6vP+i/vKW1oIA7H
	fRAG9bg9qFolIr1OiO3U6JXUSlZz1YadptLlMjrj5d/+r7Dxeg5zt1E2fYWDnvll
	O6r3TDM+Y7yJaIvE3l7Xx3H+kEy/0ep/g/dXVktWYs0g2ul08QaUkfgIX7vHEC/8
	k71FU5LJUO2sEFJ1UsE6pz4mUe7HEU67NzfNelAAAkzUamXonGHawExE/mgFw7WE
	PqlJIQBqhf9g4DG4ZiyfziomZfLsJ2ztZpwxjboNMBhiOpkJ4m0gy0AodAg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793mfv7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:45:13 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3846d5f54c1so12378962eec.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:45:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107512; x=1796712312; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BoePrQ3DSWTz1smxIDVljMcgBnxqp2kf+NsqETqbLkE=;
        b=d6SS+F7nnXq6bazZqFHMV7SoL2Olc6ricQ1cKM341HdrbvBzNYyNrl7wJPXltgzcy4
         jG6J7UvtDb//Xvb1J2bEEinlwCQdsJBVuCnyUoYkZezXngJH1oH/+P4A1JiBS640keg4
         gjwPeeEP5wgtFUtb1k3pJC1PrG+/3X5eUU58YeQW3sAsKntUp076KWdbHIOdJhNr1U0y
         D222Diwe8fPNT+GT3ksxBdsQSTH2Bzji2pwtpw5l2oEU9/FTlq+phgIGJ7/Nfpyv5bj7
         7WGfAnRdh3BuVyq/FXb1KXLKldeQT54ZydzVuDWsmzMR10GwbKqTtPKvTiWezgPV6FS2
         GKoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107512; x=1796712312;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BoePrQ3DSWTz1smxIDVljMcgBnxqp2kf+NsqETqbLkE=;
        b=h3gG/mgopc7vYHH4b8vQ243JoLUpLDIExZgKuVJCXHirv0IQz6dbtxWx6ZHgcwCxP7
         htfA7R593mmaFmpDNWMtRJnmpS8kdbO5DBp77CpL6jMNIDYPQhXX7fVUM/QeprUVjLzk
         0KVYUIBS1HQZ0FJcXogAKv1lksZey4hTwL7eYWS+TYfB3Xb2Ekby1LXwkmUE/rRa/ABq
         5TVDiwDFxclTmzl7QElDDDxx8+JnbEp+hDoXxzIrZfG6p7WRpL85efZFI3KTX+VElh6o
         1qTJYNnnojGg2I4Ue19DSBP56wX2aeSNayyGK0QWfHNjGzsvy5F3nZFVrfMlYiWELHd2
         N+Ng==
X-Gm-Message-State: APuU4Z+bXZL6pI2ifo+hEJULVCEUWrJ/Qh2W1MCNoS42fMa6XTmKVu7w
	5fTYV1GW6uYLTMc8hVn6skwscXOaNVBfN0cFET6MogNMEKE2I5Gb2sVamz4MEwhPxkgjgP6hc4m
	b6ZYHDK5/OlpwqYvi1YWxnKk7dU2bCGRs4+5CLgIsMsStB5nyJc2F1wWlBgxT8sEdI9bAdLSIUm
	Zw5Y5Y6CLSgHYemjVyaGYDxA==
X-Gm-Gg: AZFdTZcI+aRABCdFltA/nusznnKjDNmmuxf0KHpEuK9XEZgsbTwEPDFxfrC/myiiWoX
	zUSMAFp711ILn44QYB8vwMnh6Sb75s//BsrmP00yhIX9W4etmh5ixE3FuePNqF48oiwHh1e2ugH
	K4GcQyxz++4I3GkFrTWy5kYp4N03i2EIAsUPybijf0K/WKHN5WOdfGtsIsCu892eKv0y+iuZXFL
	zDgUww6mo76OoYFpjxJftcRL1IxL6ZD00nxZJax0UB3ZxxcSvqjmbH/yar9hgetbkiFO2wGZz7m
	AALHBjOiW8xuDEDMEiaoGHzSp8UU4C/T0apr5fzK9Xa5MDpBcQKpHAo1h72Yw+WwCILFdiOX6nQ
	P/pniZG5nkmxvoClXMVGFwkBBxVtt2cSaPbCV30qL74NOtMh0vNW5aLcywTYcRJeifkH4+dekm9
	mb8Mhv
X-Received: by 2002:a05:7300:a986:b0:386:c6e4:5732 with SMTP id 5a478bee46e88-386c6e458eamr28200675eec.3.1796107512227;
        Mon, 30 Nov 2026 22:45:12 -0800 (PST)
X-Received: by 2002:a05:7300:a986:b0:386:c6e4:5732 with SMTP id 5a478bee46e88-386c6e458eamr28200640eec.3.1796107511715;
        Mon, 30 Nov 2026 22:45:11 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.45.10
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:45:11 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-perl][PATCH 37/45] libmozilla-ca-perl: upgrade 20260813 -> 20261020
Date: Tue,  1 Dec 2026 12:13:53 +0530
Message-ID: <20261201064402.3934788-37-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
References: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfXwjdJGAN18QwX
 1BCGsXd/PPvsIn+0nVod2SonxAZOYHVH4alDI+LObWmuNnr3BIa4z0fqtubLPmh9sI4m672mrY+
 GZuraIzyODwabuJxOIPJVnPqMBlZ7dA=
X-Proofpoint-ORIG-GUID: iwLHfgCMaJVeFrPxMxbMX9ePAUuWrWtW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX3gu/uZJN90xo
 nPUUW6v3G5OrVLmmovehkHLYbA89l5rqz+UCWqLjXcQBkpV8XuXpZpwoZJfbXuqIrXZS/FAsxwf
 5y/kmjH70kP09+TudYnhXMnVANmGVr+U2Fw69miTZe4JVQVvVMEdMD9DU+/xdaFrA9DYbdzSiMH
 qJUrxGH+6hAnKdw5rK3lQA92ZB2vl+OmKIrJt+ZbFUA1hfuhNHUsWEqTNQ8kE1ODDaPX+geT4C8
 hGCLz3XX4VbvN4XkIboalttn4eJ+pEwT2BN+sdw1mZvXjL67cp3wDBVVq8St+ss+tDaIOYiC0EY
 Tlj6Q4HZ1xz/c2yGGnMnPbLNSMb4rC/FmC3osixD3fd3SCqoq67C+ZFtZZvMsaO8a9p5eqB+/Uz
 opwYgA1fEFrEV9GG7yTg6FOETa+w4xEeon9f7jwKeYOLd8A3tU4ji7vK3O9rK1nxv8i3eeG16yj
 DkBiRu5SQrGBp1anzNQ==
X-Proofpoint-GUID: iwLHfgCMaJVeFrPxMxbMX9ePAUuWrWtW
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0e6cf9 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=sEPIobBADc0wC0Yg0RwA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010026
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:45:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133731
Content-Type: text/plain; charset="utf-8"

From: Jason Schonberg <schonm@gmail.com>

Changelog
---------
Changes for version 20261020

    Update from Mozilla repository to 2026-10-20
    Denylisted certificates:
        emSign ECC Root CA - G3

Signed-off-by: Jason Schonberg <schonm@gmail.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 3b951a756053c9e236df53191720d719051a9d56)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 ...zilla-ca-perl_20260813.bb => libmozilla-ca-perl_20261020.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-perl/recipes-perl/libmozilla/{libmozilla-ca-perl_20260813.bb => libmozilla-ca-perl_20261020.bb} (88%)

diff --git a/meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20260813.bb b/meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20261020.bb
similarity index 88%
rename from meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20260813.bb
rename to meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20261020.bb
index 45eea1db89..7a37f9567d 100644
--- a/meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20260813.bb
+++ b/meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20261020.bb
@@ -10,7 +10,7 @@ LICENSE = "MPL-2.0"
 LIC_FILES_CHKSUM = "file://README;beginline=32;endline=39;md5=51e666dce556490a1132e937ad3f8729"
 
 SRC_URI = "${CPAN_MIRROR}/authors/id/L/LW/LWP/Mozilla-CA-${PV}.tar.gz"
-SRC_URI[sha256sum] = "81f0bd9665eacbb6feef13b0fa16fbb30162c09292542b1206434e569196dd9b"
+SRC_URI[sha256sum] = "1aeed97a463389e582e085e82de03ae0bffae74d46cf8ee4c511341e5508c21d"
 
 S = "${UNPACKDIR}/Mozilla-CA-${PV}"
 
-- 
2.55.0

