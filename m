Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.71910.1797931752384640414
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=SHuxzU2a;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=bcOtuiB/;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BA933322316
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=+0iLwDVei+I
	uwcky4/t8pj2WiJkVZBDZpwKT0GiZNx8=; b=SHuxzU2afGolqZvVRksYatCLRBw
	6IUQGrDUMP3XJ5Sprtpj2skzuqK6Ylw8mZuG6nO0jFjKyFEdndbZdwjGhpBxkYmb
	DB8kaVxo9M3ybQLaT6IhOuPAp24YSCVbt1sgHw12f2useErukxvYXXaOhGEDMoto
	cl5dR2Og5AjxU0qQ0JBaMU5WOijti8euYo7b2wOTLBmuB5gYoCUB6zmixrrsuvWH
	5X75FNeJVbdKAVmShFw3vqay+CoNCM37S1Yo8B4EQYVRAvOTxy5gKiYHbmXWbN0W
	e1UN5Rm50p/uDkPqMGzLzeK3PlOP0gpsBw3hKXtwA94YUgImCqp7Sx6y2mw==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq3gec8wy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:11 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b620482f57so529174c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931750; x=1798536550; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+0iLwDVei+Iuwcky4/t8pj2WiJkVZBDZpwKT0GiZNx8=;
        b=bcOtuiB/DWUo3BSF/ra6y/xT6pabRY9OpCSNFYek4/292mDBH0THXgVpm+1iCIN6jW
         GcUrO91kwISLV6CIqoIcmmFyyK0quWCI9axuwZ1819/Acsy8sikqJiD4iSEqORvx2wxy
         PZ6RRXBW00WMO3AZd+9oF0xG552tLHoPqhBJEES0+DbQ0X4dpswBUnszz4Nbo8Sk6Nxb
         Vqctj2RZfqKKO/6CBRFSEh/gyRsrLticvxsDp3Dx9CiF82G3k5v29E5QKIBSB6n75lRe
         H2WNYdNMqa3YheEWx3v1hGygN8jrXlnt7HIoN8vfR9DkD7ernFomO3AeLndV//1Ubd43
         fbmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931750; x=1798536550;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+0iLwDVei+Iuwcky4/t8pj2WiJkVZBDZpwKT0GiZNx8=;
        b=ykVjGFsHaipuH3DfjX7RwBrBwq9iMOFSUVqDvLJaLq0suDK4cPL9hzG0dh5phSaGOZ
         xzjs0sI2Xy0I7VfQEgmtXz9hRzaCi8QMF4LLCAOfXgz0xVpIdEM9sNZ1EjxXVelb0Msr
         Ki58KYLMiDABmLs2A5aZQxecHkb3Sz+nuIzRYfyOpxQC6iHB1fudmqvby9gLG/dG2Lg8
         fjDTyR0GM0PdS6XZbcGtV1szTsyGKdQlUNXVWfndE6teZ8uIqZFka8/MC5BymWJDMj4C
         Vlp8dxzt4laWOW0+u+xnaCDb8BMEZ94KVwzlXME9mNUp5+qzJ7J1Tcp7aMJrX+65DdI2
         1YPw==
X-Gm-Message-State: AB4q+uGARUvUBBhu1CEjENdW2hr9WOXxjCd+kA881Yu7y28MnlpAX1qX
	BdEKBOaXF6Orrko05PuX7b0SgRzuH7GSqb9cwwyGm1zC6c3ZcAvNyvk3Q6Ip8EsuppkRXBEbQhu
	eQbxCIMOrE36Q/BVAIp4qIkS305j4k6TOqPWZbPFvCayxm5y8OHdIV7CK6odLSvks/gGZw/lD+w
	HdUonReixICgZ0xoIICwpABA==
X-Gm-Gg: AZFdTZdnVbyf/QywoQZTt8oi4y5kJnxrNFPgfDKI24CyPTxypiTxgK/gASvVgVuxgjn
	0TGKeD+TFApyW+RD9DehjZoFFIkrMaSjlTakc+ppFnV1OfIO4FFuc2cFfEqdH6TplI1TLY9/Ru0
	jY1zWRcPjvVA+5WMEuPr25UnO8VNAdDC1nPx0HubtbO2Gc5YhN27sG/YCz8WrXaP4z1HQ5y68T7
	ggKVZith10G0kkvRCACnrlXfi4GYT79woZsQbarvWZ1ckBoZbAFOxEIYBkX4iuzpl4gUMS4ZLh8
	us1AkfkQ/1kGRW+7ZTkhGV8q8RfTJE7+FkkKGGeHxBfTBrpy3fW5Lv5aFAPutv0zbEGg2KQjF9/
	lGTbW5orII7ZexfjWeY8ww9PuP2c+VBWQjLWgS8V4tTW8jzIjZaGUXc6qIF3VILDf8UDJ+8+PsV
	nX/c0KBrmYADsuHFA=
X-Received: by 2002:a05:701a:8155:20b0:1b7:7abc:76f9 with SMTP id a92af1059eb24-1c9b6b6c45cmr1318079c88.12.1797931750324;
        Tue, 22 Dec 2026 01:29:10 -0800 (PST)
X-Received: by 2002:a05:701a:8155:20b0:1b7:7abc:76f9 with SMTP id a92af1059eb24-1c9b6b6c45cmr1318054c88.12.1797931749581;
        Tue, 22 Dec 2026 01:29:09 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.08
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:09 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 09/56] cxxtest: Fix LICENSE to LGPL-3.0-only
Date: Tue, 22 Dec 2026 14:58:05 +0530
Message-ID: <20261222092853.1254691-9-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: K-c7SoCP7dSlxTL-Vh8GsUT86T_hDwEu
X-Proofpoint-GUID: K-c7SoCP7dSlxTL-Vh8GsUT86T_hDwEu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX0W30ZR9Hk7bY
 FVgaczsJm40bh08KC1qqWofbfJq1BEpJH+53f3dqkWiBBLc35ZH/4d1ibiNBz0SQQQLwJlo5qYq
 0MW1GmyeRAd3eCX/tFPtXuQ7VnOOiOjA+/wqJ0aLQVzr9Rmc98oPxCY9Gx8JVCURjsHEC7WJgOr
 CAj86yKoLypMdgwoUnlMY4uZLlNtO9zWv7XXdQIcqsaHVbg0nmKtv8BnrGe0bDgIBuGKplDw6gf
 QF4gATmOR7wDhXjz7cg8B2TV78ITVxwYqpWeGQgMHgGWZbe3u9nD8UvU3vJu/NzRXLx+QJU4eBu
 oienWLj5UdMbbIX/XwmGAlCvIL2+Y2ppP08FDmKyQ6eoJn5pEXmZM/c3XgV+Ry+aQZQiNmEzoz6
 LrRx9sy3IXhq+Q+h0dFIgEuAUOb6yQqkzkQ562MMDO1ARGbjQ68hUgfzrFyClaiK2+ZcWPErtPV
 IOpvoCRmilqELjiVhUQ==
X-Authority-Analysis: v=2.4 cv=RecFmFtv c=1 sm=1 tr=0 ts=6b2a42e7 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=mGNKIruTAAAA:8
 a=FP58Ms26AAAA:8 a=EUspDBNiAAAA:8 a=28M2GEMZMoZhfKidk-UA:9
 a=vBUdepa8ALXHeOFLBtFW:22 a=EKpUpZLUh0beb4bXLN77:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfXzkKc0ggmaWDR
 CjwChQBbhvje9kvAZik37YUfR52H0FP0+u0NmAgQ5oxGW6LjmECznV5nbCf1b1rpYrUQtQaasb/
 Z9joXrCX+PAO0yQnUs6Z9TIP1uR6VO4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015
 phishscore=0 impostorscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134805
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

CxxTest 4.x sources state 'distributed under the LGPL License v3' and
COPYING is the LGPL-3.0 text.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit d2805ded58aa6a6984b04942c3fcb0e7c63f57ed)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-oe/recipes-test/cxxtest/cxxtest_4.4.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-test/cxxtest/cxxtest_4.4.bb b/meta-oe/recipes-test/cxxtest/cxxtest_4.4.bb
index 4eb4e8ecbf..bd4cc62486 100644
--- a/meta-oe/recipes-test/cxxtest/cxxtest_4.4.bb
+++ b/meta-oe/recipes-test/cxxtest/cxxtest_4.4.bb
@@ -1,7 +1,7 @@
 DESCRIPTION = "CxxTest is a unit testing framework for C++ that is similar in spirit to JUnit, CppUnit, and xUnit."
 HOMEPAGE = "http://cxxtest.com/"
 SECTION = "devel"
-LICENSE = "LGPL-2.0-only"
+LICENSE = "LGPL-3.0-only"
 LIC_FILES_CHKSUM = "file://COPYING;md5=e6a600fd5e1d9cbde2d983680233ad02"
 
 SRC_URI = "http://downloads.sourceforge.net/project/cxxtest/cxxtest/${PV}/${BP}.tar.gz"
-- 
2.55.0

