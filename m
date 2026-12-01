Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5893.1796107523333984107
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:45:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=YloqOlB3;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=iTlxQs6p;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12KnGM305491
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:45:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Z2CXwvqIlqY
	PiPB00ab2F3v12QdJBeMqXT9iUgOzSTg=; b=YloqOlB3WKxpa0Hgl1F1zOx2xyL
	UCXXQ2ykIoA2D16rpnkUguYw7xHJCqS4K5fzLBEC3q8OJgygPijakz60L6FVz3mI
	g2YokWD49BjBOaenwxf1yr8kzp2MhKKdeBthJhN6qMRCBuhAwlRs+jv3g2GvoRkV
	2DFF35K2wPsAFubtQsfCr/VDVqZhs6pR5sSbgXtBo8y6ZBQhKXlR1aW7XdTUBP4X
	ybAdRh8ulvVehaX6cQg0eRIyeTSOY/jAkYm6ISKut8LzPeEiDx8gSTitCJEXSTL1
	/OdbldjevR4Jek3o8dzAYcdNf9/1ynNrLaFTJLn+I6066fiSFRsWI55vzeg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbhu1p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:45:22 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33713e5e6daso16957716eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:45:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107522; x=1796712322; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Z2CXwvqIlqYPiPB00ab2F3v12QdJBeMqXT9iUgOzSTg=;
        b=iTlxQs6pTEfZxlrJYzyuPmwhGBGe+LIB4sHgmzc2ru3KRcKg4n3313N8K2fglbVmI4
         Gxq2LhxlbsCkmT9rqT3nM2QhdM5luiJqN55UZ7fYqW6wjTzMgGnnb9QGEN62bXgnXUYs
         FbBPzeBmdLKK8EdJgW+3cFi+KS9Mw80oTMObctz9FItYAexMgbdJJvhzPrt59MHe59f/
         6zDul0kznvNMW65G1/rAy0cyVzmY+N1uYVD0qIk2IElWqly/+1mHATbzHq6ypgRYP+2D
         hvA0clWIeBzVBdHNWD9TQ/HoIaJ65nnZqxrNNRt6BeODgEkZpFsslmMUA2JYKmoOc/u3
         JySQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107522; x=1796712322;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Z2CXwvqIlqYPiPB00ab2F3v12QdJBeMqXT9iUgOzSTg=;
        b=TB55W1WPrLMq/bR3CKEnZ7yEE3kq3Jdsq2ScwwIEwYI2Xw8kcb/UMF05KVRh5AWWbu
         4CVXDs8Oehmw1/ydy7gEd0U7PaC/6sx4OButJDWv1lCsKFtlXBu7uWgXOG/h/2WhsM3B
         r5VxcbSsQobElVOlbooEBqA7TxgtOtkND7MPdbzfKZReO4AaJUOaqfQALUjs3On35MLR
         5jchFN2P0T4RJN0ey0kP0ivC6aBncDsQ2012a9m8TOBKGQjSE+shk3fRZ1DXS0D3W3Al
         RC7t44VNyeEbTvmJIbGO48Hs/et9c03fyk0lJQD78idWAymbM8209FfkPNp4u5jkdu7g
         ikiA==
X-Gm-Message-State: APuU4Z/O+kFIGLmijdozULbkkmV5d9w9xjrtfnOG8AfaDQEvKx6g1rmr
	C0bwDp8/sYXeRJVtmekEW+XvUNV16WgxSk7SQ75VXdug3ASMsdem1AHO+WD8hl53ZQyOWCdi4c+
	Yk7PzH2Fu1RS+Ga3zP0kQvpr4V5sY0ThXlPvTkwM0vkAnIbOkIUOyWtK/srcxl2amhrd6Ie/9OP
	SiHS6i0xSzMEYGOJE5gbkS3w==
X-Gm-Gg: AZFdTZeK/IbmXS4br9kU3uyMoRNOANmj12QzQfK6j8wo3kR1eg1q3LD+7wc94jOQmyF
	+d7F4IAgImu4XNYUGw/uRFrNsNQ9jIWXu9Dvdd/7iBUhJc250R5dcmxBPPsQo4NMAY3d4MH/nIm
	pZz2DrczxSjFlhEWjfL3GmfcJzVv9Pd1tOKZ26P/aCd7BUiqxmwEl9D+OHAatOXtSBa4UdjvLK2
	oXNj0yM/I5Lk0JETceAgTmJfSzL1fkuZT5PgcsQELJ0QC7+cLVkzUF7eeq97ES0GwNaU39wPDTs
	5ZKSrjsGTDAKhLN1jQft6dbmJbuw5IktmrKO3/FNBjsbqV5QDZCoNNIq/iknysw0Rjrv5rEPs1E
	CCiMCo8VWNgJby2IVHq4oNLBH2IgDzVmc1sRQh8RXaJESJsOTraPXemKNUZm6itPDFJZ4DU3Oxl
	HIFsxD
X-Received: by 2002:a05:693c:87d8:b0:386:b896:319c with SMTP id 5a478bee46e88-386b8963d3amr24574871eec.35.1796107522136;
        Mon, 30 Nov 2026 22:45:22 -0800 (PST)
X-Received: by 2002:a05:693c:87d8:b0:386:b896:319c with SMTP id 5a478bee46e88-386b8963d3amr24574835eec.35.1796107521444;
        Mon, 30 Nov 2026 22:45:21 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.45.20
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:45:21 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 43/45] libubox: Fetch over https
Date: Tue,  1 Dec 2026 12:13:59 +0530
Message-ID: <20261201064402.3934788-43-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
References: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0e6d02 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=jdP34snFAAAA:8 a=3LPY47YWpCNqy34Q_DgA:9 a=scEy_gLbYbu1JhEsrz4S:22
 a=jlphF6vWLdwq7oh3TaWq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX0hc96EvJt/ad
 ceYj5ngs7RPPKopOxReKs8rj5fmn2ucn/ucr5JggHAZWoMEn+OABWEffGjOgMkQIPo2t96xXiTF
 jKttKg7+M86Z+9s+bHRww85SeUMGEmg=
X-Proofpoint-GUID: nd7dc5TyDSc4pyMJ-8P7OwvQ0OnqvKMi
X-Proofpoint-ORIG-GUID: nd7dc5TyDSc4pyMJ-8P7OwvQ0OnqvKMi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX9Gi70YyaBpU2
 9wLJJ3tVDJwAq2ypL6Yijl+vQ/NiMmNsscQ+blpSvvtpM5t5qXamitmhk431C+aTsIlXL58rhBe
 SWJs/YW8cj1stebMHlM7YXvu7hgt+WQoCPmBoRU80qBNvqxGMeBI5hm9XsbYPHlRSk2ZR5S16oN
 j+9LdMgzIuJWA3NIo4nlntdwF7v/k7pDU9v9Iwq9quCYXdFWcLiJMWkw3q1hYWEEl2QPweqBFph
 aNvaM8XUEfANjvkmzfbUV6PixfOYnID/V0hQDffuXzLiLzZlQuiI1VpSjRyeHmvYoJCp4R3CELB
 Swg0b2+gYrOJdRswYLtL62yqYIwBCqQKIuaSlR5hWWfdDDzF5Rz6Y5CnlHZgeULKpWIrAmXzXKO
 aCQKwxHGasuVzOoRYX5N84Wi8ZDvkbOeq4YFjTE/w+V8J004Q3V+F/51J6ErjduSJ/Z5zjt202B
 d5Oh0nHhVfwrardvNxg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010026
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:45:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133737
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

git.openwrt.org no longer accepts git:// connections.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit df719ef5a60d1bb750dde98e455a220951882af3)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-oe/recipes-devtools/libubox/libubox_git.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-devtools/libubox/libubox_git.bb b/meta-oe/recipes-devtools/libubox/libubox_git.bb
index 3c51d36848..5b24cdc31d 100644
--- a/meta-oe/recipes-devtools/libubox/libubox_git.bb
+++ b/meta-oe/recipes-devtools/libubox/libubox_git.bb
@@ -13,7 +13,7 @@ LIC_FILES_CHKSUM = "\
 "
 
 SRC_URI = "\
-    git://git.openwrt.org/project/libubox.git;branch=master \
+    git://git.openwrt.org/project/libubox.git;protocol=https;branch=master \
     file://0001-cmake-Set-library-version.patch \
     file://0002-cmake-fix-the-CMAKE_INSTALL_LIBDIR.patch \
     file://0003-cmake-Don-t-include-lua-and-examples-directories-if-.patch \
-- 
2.55.0

