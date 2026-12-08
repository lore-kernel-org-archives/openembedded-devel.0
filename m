Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6918.1796713170035473380
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 22:59:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=PKmfIIzu;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=OIvzkAG0;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B864jjP3223317
	for <openembedded-devel@lists.openembedded.org>; Tue, 8 Dec 2026 06:59:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=sVGemntNfm4
	U8eFq3iOtluWa1wwASziHAp3YWob3Sq4=; b=PKmfIIzuqZgfQF/aqxAbetrBnHM
	Qcc0Th96KfUOwNVLkCJ4NM8k1PNLkhpVyuz/gGyxbBpu5CYqhYR1h8LAOAWXnymJ
	FKQsvgJAqqpn2NsCPZvAA128+IdNy3r6xIxsU4tevqrk6Qt+/yYN5P+xvbb6nsr2
	I/Pte3NCiYfgqJPWNat2+sjaywoh4YdDzhaeCM5uCf7B6snxaeRCv9OwcMB4dTg/
	5cTVgWWS6z+y0beUx2Lvy1PNwDbhBQ2iCZNFBxWRdKbmBpiKZy2O1unls+eskdyW
	IewAPG8BDKA4UZy3SeUTxWuEpDESxEwEDQxMD8Oi7AWH2bOkmd1SGyA3hkw==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsmpy2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 06:59:29 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5fa8e99so11540391c88.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 22:59:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796713169; x=1797317969; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sVGemntNfm4U8eFq3iOtluWa1wwASziHAp3YWob3Sq4=;
        b=OIvzkAG0EwXnsmPNKrOA4oWRyxNSOXsvIHS3pAap6YiXlqDb1DW7l3XCS2iQGlgXxv
         Wq0ne/aPMCw3SUIW4H41WssqCx+/GFETKiHYX7zOW58f37kjYGA/TFe91mJ96+WW6/RY
         tyaybC2uAYSdZO/PX8176A1PoePWRwIq5vWXoj3LHHyD1cpSpTmAkmUOUGtgZGkZVam+
         3cNgQ/15YQCTaX/dDRb8zB/gQQejBiDUm+ivs3uHI1CiUlN0dHi0wOw26l2EKWGdfR6q
         6bV6UaMwDm1Mxjf63pGUALTJ4tKU9Vq4RFQgtY73ylY141kH15GY/CWoRsu4YW1ok+H/
         zo2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713169; x=1797317969;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=sVGemntNfm4U8eFq3iOtluWa1wwASziHAp3YWob3Sq4=;
        b=ZBAi1XY+Cop5titsVZlzaSV6i7LjI5YDjcFvbs8yrrlV3P1DaUPD1GDUo9gEZjipEj
         efL4WJsGFyNpbqHk1iLPAqf1Ow1xBg3jTh372Ffm5vFjDRKYOiETv2FID2hT8NvgmBkI
         37tt/DAzSpdXsei8DuHoxiHEzPQHLSpjukvukPjrg3F/xQhLfP2HZiH08PeE7EfEfj+b
         V0/HIZAHaCb0/0EszDN0XVhfVQNfMcyOJ9llNZXQx04D8Bi1Sa/zFl35xEv4sw4frhdm
         uU9yfdvxSroDJdkqaUPxIOHm+Ikhp7NqvBZy4jNvnIHFyIUFO/S6oFyqWWJHHnUbE7Ap
         FA6A==
X-Gm-Message-State: APuU4Z/YfV6FCB6V2XsfBhctfDQSLaqNBXN7WKXxw5pZdfZI0O2xTR0p
	Tu6xWhHz6hQywq46Qd7k650YyaeUqjPBHF0BW9cP9Cwg9oLF5zFflOrruKqpv+t2h30CNwJf9I6
	i9IZ60b0y/Ha/BNjv4WZvieMSgl58kYezIIsnUi7npNSnbWaNPhhwBmvySEv1q2dmz2Ec6Jqv3N
	mUve7ww++7RWsdHHk1fTbLNQ==
X-Gm-Gg: AZFdTZfgySGb6oQkEGS+YpRVL8thSuds0Gq1Eqga5Ltdr1aQovGyWNCzMR6hhweBYeF
	a+juQfUGuPv+aDdpKAJV0fSEvfc2PRfBYVDAw0D2zFEUZPUB9cRsf1fOl52pll9Npf+p4NJKdPA
	KGd4XCDDBXOeTvlxTYF2E0CJXRg1M5KNz0yzsgoYDzlGqOHAYTWMQbtskiQlLg4/RPbVyKQZnp+
	WwjI9Oqy8N5O6XzrGXiS6nzYsEHp22lA1jpjPKIN8ZOeJFyyfMkZu79zcOP/hngyQhMKbQ/FCFq
	i+5lq5pl1U2/lCPBkLi6/7VGC+cGcI8482tXUKXSJ2KDkvwvk03Y5Leb0K8GBGKImKNaAWVM6KN
	5Sokj2rvwRpcHjNfyV0DDblEiVfoAutB0RqsBLLSTiCb+VTIV26m2/dfvQIxY2Qhk7+YH84vswq
	d27Rz5
X-Received: by 2002:a05:701b:4518:10b0:1b5:a9e0:7f with SMTP id a92af1059eb24-1b5d70cc621mr11814335c88.6.1796713168976;
        Mon, 07 Dec 2026 22:59:28 -0800 (PST)
X-Received: by 2002:a05:701b:4518:10b0:1b5:a9e0:7f with SMTP id a92af1059eb24-1b5d70cc621mr11814316c88.6.1796713168291;
        Mon, 07 Dec 2026 22:59:28 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d643dbd2sm42483998c88.6.2026.12.07.22.59.27
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:59:28 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [oe][scarthgap][meta-oe][PATCH 7/9] phoronix-test-suite: Fetch from GitHub releases
Date: Tue,  8 Dec 2026 12:29:10 +0530
Message-ID: <20261208065913.3464820-7-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208065913.3464820-1-anuj.mittal@oss.qualcomm.com>
References: <20261208065913.3464820-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfX2vRXQbiV2SXm
 hTOY+48UA+rcaNWYsqqBgm6L8424ojyiENanZLGBgmAeoMRYDQBugFxGIYktWhXxR3NLynHMao5
 A5XH6xWGSY90Nb6cKqIL/OBWvQtQGv4=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b17aad1 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=3bPUzTNpAAAA:8
 a=dKgX8ydXAAAA:20 a=EUspDBNiAAAA:8 a=LmXOcaGWudtZjnCbGLsA:9
 a=vr4QvYf-bLy2KjpDp97w:22 a=flVYgzd6Q7QEbYCOpeq7:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-ORIG-GUID: gLwDK4iZ0KTtoSZ3BENQCHkOkjQYqXtS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfXxRHzQ1KroQwb
 H4yQS/EXVdSVLPHzM8sWSmT0HTrA4bP2pTg7vMK7EwW9Peu+baXUb3RCnxpbPto69Zv0wQmo1N+
 f8BGQBBrMcCr0e20r39Jl2v4sscJR3KbhU4UvfYL/IlgGh3tjfzP5w8/P6RAs1/ErTxKveKGw5V
 Lad2R3vcrnR0wWPv31i7K3C4XsKq7k4dGf/a9vzoVo6cv/CWf1M1Lz+zMfVT71YeOC4NAmxUIfY
 DbooIh1xwU/5ew5r/oDaiLvdh5ktlS981Y77WFz95CZZ6HqN6A+4eHA7X7lzdqyRo7dJmnUiSir
 /IOf1yr1KZVioWyqVI+gkqyffG7IKnI2I2Ep40lAJWuKizBthlVxiN2kTMHCb4InYv7uX4H9xht
 J7ciXPvFEHy3dhYQpZS6rKfdJwGbULuJ+m6lCsJwA6Pe/MHkmn8vdFk1LjxiV06KEoVNgpIZRWp
 dhE+df19gdn/11NE6Pg==
X-Proofpoint-GUID: gLwDK4iZ0KTtoSZ3BENQCHkOkjQYqXtS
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
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 06:59:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134218
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

www.phoronix-test-suite.com/releases no longer serves 10.8.4. The GitHub
release asset is the same tarball (same sha256).

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 814cecfcebe0bed699747523062b27999216fcbf)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
(cherry picked from commit 71ff6d888822528a1a77440807a276ef060f6e6e)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../phoronix-test-suite/phoronix-test-suite_10.8.4.bb           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-benchmark/phoronix-test-suite/phoronix-test-suite_10.8.4.bb b/meta-oe/recipes-benchmark/phoronix-test-suite/phoronix-test-suite_10.8.4.bb
index 8de3314b3c..16ee76021a 100644
--- a/meta-oe/recipes-benchmark/phoronix-test-suite/phoronix-test-suite_10.8.4.bb
+++ b/meta-oe/recipes-benchmark/phoronix-test-suite/phoronix-test-suite_10.8.4.bb
@@ -5,7 +5,7 @@ LICENSE = "GPL-3.0-only"
 LIC_FILES_CHKSUM = "file://COPYING;md5=d32239bcb673463ab874e80d47fae504"
 SECTION = "console/tests"
 
-SRC_URI = "http://www.phoronix-test-suite.com/releases/${BP}.tar.gz \
+SRC_URI = "https://github.com/phoronix-test-suite/phoronix-test-suite/releases/download/v${PV}/${BP}.tar.gz \
            file://CVE-2022-40704.patch \
           "
 
-- 
2.55.0

