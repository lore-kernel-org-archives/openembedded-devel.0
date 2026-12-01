Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5868.1796107485649734813
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:44:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=OK1rExAq;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=geOzcTT1;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B157huH3936333
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:44:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=FdCCSdhdq2q
	fxVcuFsHaS/ezMgVLH1B8TPikOmSrWhc=; b=OK1rExAqjXzUAA0hm76CdGGAONl
	m7+IWgDNuhbkdBm1zjySfX9GQIsWvceS1fPmdEYpvqP8oA2wiFOiWKDQMz7KlOgN
	wgMyXHLzSXqTdMy7pCkcCavZRroUv8S4LSfSOfYgRMX+osspOxUu0AqLn8hWqiGc
	YhlvtChmIne+dlJWfv8+p9IhxWi68WWDIQrtDtffkADtolE1fZ/bNSLAtuXB8She
	V7dVDay2z5+cf7Wh9C1lxbxFiM9L4BfW5ePu2wz3ckWC3g8OBPOAb+uDAtXVSCTq
	eikaULf/ONbaNRdnqKLD2ZM8BarhvN5TtB0h+wh6jgn+1flZVEEZUFkk1sg==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth0bd8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:45 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b587ffea77so3150929c88.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:44:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107484; x=1796712284; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FdCCSdhdq2qfxVcuFsHaS/ezMgVLH1B8TPikOmSrWhc=;
        b=geOzcTT1D7c/1gKyC47VZfqfg92OLv1YlxIxi8a5ebf2JQJIFIQyoE4jAN/CFm08tV
         vsn3UsO7ZHpdnh67IDstnWp/NIStl6BLGd68lylE+0uIYQpfAavsWcWpimKt68uP7S4E
         viHu6iYLPyeEqJ++UCImC4EOzixo30T7a+15q8ukynEdnMl4lG+GcEzuq7wIppiT811W
         JXeQbgPJ3Bo1rMifneAJSs73DpkkZc0eJiNxor52Qk1dS0zQej/b3SlpX38B+7JnspPK
         Qo8AMa2onYft5mSkLoCHBTSV0x36TW2XyNRwVXG8shuaxzauJRn2BRASsEM9LLnWRtQq
         +mlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107484; x=1796712284;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FdCCSdhdq2qfxVcuFsHaS/ezMgVLH1B8TPikOmSrWhc=;
        b=dmqbQije7U5zabcBbECjQnjMsmdkl6X2CHqKmGPvtnqBMYrtS8E7FMCttoSNPaDgdO
         kzFrJUXv2+3Snlxl2lrfmADP4PRQQA7egtVDwmEU6UGufp5UVJlgDKQJHi3CE3U7TtbJ
         sHX3iM5yop5iAit5bbxok1qHrVAsbWi4fJXj5fVPiXibLY2+o8WqBsUlwX7Gxl6YzZtJ
         Gj7fQq31nxRxiy6GMv9e/lO1zPx3LUaR/vuwRO1A0j9mtWiupPkKkKqdt/BSkpAkMxIj
         xR0jVJ8ioxPowbnv0/NGxTSDsj+bUSdxdgpvKeH3GR85u+rIEKqkA3fnp86fpHs1AhrD
         uCUA==
X-Gm-Message-State: APuU4Z+puIiAg7wQdUvOv4RXDr+0CEAGtEDYBpLQsPbYLqXzvzhL9ihy
	U8k9Bg8XYYlLirtPBo04lQ1b6n+CR/DRGf3p76dBshj0jaIsKFDj96ZP/c749JjxLadB6EA/4Ox
	x2VXwXnB0H76sFXe5tCrOZCT/XarCBizDjIMcHwp1cxJGZIUZWr/RZ4HLLGqnOY5SkfHdvRU6nE
	xKeE2sXsRtstIZiT96s1+NnQ==
X-Gm-Gg: AZFdTZcmVKmaemz5VLJ9NntZjyd4uvYPj6eMfvmQsHA/jRPSk5QvsnJETRJf+wA+gR2
	BVao3ypuUgCH6SJ+gmnRAq8flfBkzaS3R6kcPDDwKpweWYmrWbd3WZrwyPiha2svBQcZx2zP60t
	Y7M/d29RqaH6aAZOiCL9LvsaRRuLO24uDYfeuWHqsLy30xeQrAweiP9VItRZs5tFMS2byIGCpvz
	OH7MdDFzPHNVd4SEmIW3tia0nQJzehGtNBu4m+7FBsKz2JaEnXGXJNdbvCeLarhsJuguTsUz+x/
	gRfWTHjPde3f9ugJRfEqYQHRkPtX54y2uRVLEVIA2dJL7PC41kmyyVg3CARQ501N+kVZDF4vg5U
	iqjy3LgImlf3PXpzKqm5hyhsn56Uj6LSO15Kn+GphCOo+lD9iWllvY/wOrzfqKe8NS+7dCP1J2S
	rmSHq2
X-Received: by 2002:a05:7022:906:b0:1a4:c892:b14f with SMTP id a92af1059eb24-1b556904c50mr46539888c88.29.1796107484461;
        Mon, 30 Nov 2026 22:44:44 -0800 (PST)
X-Received: by 2002:a05:7022:906:b0:1a4:c892:b14f with SMTP id a92af1059eb24-1b556904c50mr46539866c88.29.1796107483775;
        Mon, 30 Nov 2026 22:44:43 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.44.42
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:44:43 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-python][PATCH 20/45] python3-httplib2: Upgrade 0.32.0 -> 0.32.1
Date: Tue,  1 Dec 2026 12:13:36 +0530
Message-ID: <20261201064402.3934788-20-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
References: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: yH-x-EUGtFZE8uhSlk8mMi5MVy1vqCXi
X-Proofpoint-GUID: yH-x-EUGtFZE8uhSlk8mMi5MVy1vqCXi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX5m2cR0kK70ZG
 mwNj8AhhXh9tne8fJBad3eNiE/mXtZxEk38GcWGaNBVp7XkLF+q1w4UWxT0KAz+xACBQeDYo1DM
 L32ob1/1fL2RLpHsad4CJC9HtN5xeAY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfXxYlGVq4YAIbN
 ZYBxfYWr9SngXIKvsxWSJ+d69yn2FqFW1YmpOLMM0AenUnTZ4cV0PiCtXU9RUxc1m3i4Yf12/U/
 cqul0p4LpNRgitAJoc6GvjJVDO/iVDUhlmBKShRA9IhzvHOku1jtSyqFJAir7qhNmir2Fbim8ve
 gQK+zaz4nwgx+jbRuzBV7I7hrA/9WFatKeYPGNqkCL7jrOHKr86SgoxLAIc/y8tKFSdGHXmO47r
 3T8Q+VTwZg3DRK2ip5/VoyjxCYePAQuPq0asoOO6QUrffgCZ7Azggu/Pzs86j8QHsa17QeNLKbz
 ajTQNMPHH21yFBYFRaX4N+3bDL3j3jTXwOHMgDsB319h19Zq/VJTbl1ysiswDbbPhcy3CWsXagg
 dpnUT1yJyplTNJUIu95hTTIlHdo9or/tkkJo4Nx/ev9JyD7Y0Z3HpwqsXMcO4VwfCu3WBXO9bbM
 2YCBDL6WhLtjI08RGQg==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0e6cdd cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=-VINok9lAAAA:8
 a=k-42gJp3AAAA:8 a=EUspDBNiAAAA:8 a=pYWY4HoA70SsLGPqKegA:9
 a=Fk4IpSoW4aLDllm1B1p-:22 a=u5lqgLRgOhU_413jC3zP:22 a=uCSXFHLys93vLW5PjgO_:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010026
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133714
Content-Type: text/plain; charset="utf-8"

From: Leon Anavi <leon.anavi@konsulko.com>

Upgrade to release 0.32.1:

- cacerts: remove distrusted Comodo AAA Certificate Services root
  CA due to eMudhra incident https://emudhra.we-have-a-problem.com/

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit cbeb9338439eb0f017e82d74d2e28add8edc9bd3)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../{python3-httplib2_0.32.0.bb => python3-httplib2_0.32.1.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-httplib2_0.32.0.bb => python3-httplib2_0.32.1.bb} (84%)

diff --git a/meta-python/recipes-devtools/python/python3-httplib2_0.32.0.bb b/meta-python/recipes-devtools/python/python3-httplib2_0.32.1.bb
similarity index 84%
rename from meta-python/recipes-devtools/python/python3-httplib2_0.32.0.bb
rename to meta-python/recipes-devtools/python/python3-httplib2_0.32.1.bb
index a2b8f8634f..1c02a7e8ec 100644
--- a/meta-python/recipes-devtools/python/python3-httplib2_0.32.0.bb
+++ b/meta-python/recipes-devtools/python/python3-httplib2_0.32.1.bb
@@ -4,7 +4,7 @@ SECTION = "devel/python"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=56e5e931172b6164b62dc7c4aba6c8cf"
 
-SRC_URI[sha256sum] = "48a0ef30a42db65d8f3399045e1d09ab0ba66e3b9efc360d07f80ea55d286025"
+SRC_URI[sha256sum] = "37900eb8a74576bd99fc39ae1dc8409f95f965d45b56cbcb2194bb55f58a90e1"
 
 inherit pypi python_setuptools_build_meta
 
-- 
2.55.0

