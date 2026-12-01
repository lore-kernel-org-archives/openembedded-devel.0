Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5865.1796107478313890570
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:44:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=EwEbyZ5B;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=jg+V3aiM;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L8PO024645
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:44:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=keFUVmGiXhQ
	6cZWP6Ma7+MvtdyD7pn53bEA2cMjhnAM=; b=EwEbyZ5B5Al0jQsqe3uTby0Xx4h
	NOIxyx6I6gKgPGEdX4ogLwp9yNyOHsnScHOJpjQa7IkdwGvH+Cx5wCLMT8aGcvhQ
	Fxl4u9+PrPObDz12TmKLCCr92x7BWZIRIbDvDxeJIWmUzJ1HWlCUnE4yqSGUGzVu
	t4V3q+ix/1lY2U+kK5tJNueD3XqAEz5UZNOtFwD4WUoKs7XXoJtlsU6KU4rkfQ0d
	8iVuKv9ZypkOGWFuWoXM/OWml46lJFTUq6edM72DPD7/XPaVX9xsl5UDlBr76Fqx
	X9uO+ZLgUm0BMhPF5oSu8qoRS4JFDwMNxlY7X7clZ6/4Q8XDN3rZzp22Jwg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ffgt3te-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:37 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-30bcb065bfdso11260569eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:44:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107476; x=1796712276; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=keFUVmGiXhQ6cZWP6Ma7+MvtdyD7pn53bEA2cMjhnAM=;
        b=jg+V3aiMIPNX5/ROqLfBhFwuD7mBs4N/3MlAPuneCsvmqL14hgf73+HTo7zHeyKZJi
         SWIxSYG+xb/9Y+BMXcIC+e2kBJCxj5aCPZNODmw+R3Hdl2Oe3ovmJIOMeL1eyQSj8Y5a
         LrJzANdlEESfyP1bt7r73CxP1Ku8DU/5ib0QHBDHvnGh8jvicR5bsOAfKNIh6HlkK2ja
         LUJnqogIDovTVG97uOhX+AkCwKNFtvzRIDiqNxf8yYrzHhGQ9OBjxCLKNE2lEzTniqol
         ZsVW8Goq3O/8pu+RZIqwpb4QFLSomnORi4rkLBfhodtx1eclEGFCgiGHmlrlWaCWSzIY
         5O7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107476; x=1796712276;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=keFUVmGiXhQ6cZWP6Ma7+MvtdyD7pn53bEA2cMjhnAM=;
        b=2jFlv5VFGLmkEM0WO43NDgGepHXBzeLck/GYZ+kE2T3nImHPfYUWLkUSNaIU7id4n5
         Gs0kICUgq4H14miPbGta0uTrKJC0K0GoGhQf8J3fRu224EqGyUb3E0O8MEKjsN0PCTsv
         gAU7NWdJAzrEVS9joKhBorSMqZefz1J+6XXpLomvBeSGtLByauJXBlo/PC/oxAvulypz
         yj9URmbcYiF7+R3x3CcmO7iZmy+wdSpCBNvIaPUTaY4uDEw4nz2TsbzrEYQQ+y7lGeqp
         5BwnyusK9bndqQvvm2Opf+Dsf6zMjzqQeoHZlNu9VNbc+gyJWpXjtvMNhc7NgmH6fLiB
         yQ4Q==
X-Gm-Message-State: APuU4Z8jRG3PqqKJpGZV/YI0gMl5RTrVwvIRwRnTcwzJt3y6wiLfDgOL
	92hdmtqvz/wjirAu/A/Ksz/QsyyaCrZv8DYiywGWVxE6cnqfa3iBYj/lDR7TBwBWmTAV5I6tY5i
	3lUBk1FtWr7QsofElJcz1OwgOFLKzKj/Baf9ErVzgIT43gIGDqogYENWu7RLxPYBc9uSIDn817e
	2fg4Xx6CwWHfD3LMxZ9vLipQ==
X-Gm-Gg: AZFdTZfUdt22mNq0x3V43BySe4fqSbU2087BngDPsbvDfrwBgyHDftSC4sQ/zXmv/iR
	gKY6NxKYv6cj49GI3cYfOsc8+KovNP7La/gTIunCFpB9LAGyPSUKpaf72y/BwHapHt7JVEzuU6j
	tN/X76EytMbgEld+7JR0oB6RzmbxAm91mwzv44JHMGpUlQHwm3Tl+9FK4ywqaV6QNWCwtqKEOPy
	4HIUEFC32EIfmK57Yxj1n8YFRpGI5AWHCfsV7iinbstCRU46P06DbZqJbIt/M9sVaFBVoe+jo8s
	p9UVOITizvS65chd6Y9NvnSd5GYEBf2M+9OG1Vb+qlXLxdeBsC46QkQCylGIds2DlYlrV52Olp7
	eX2BeMbATQBqpnCpeg8RMaIDSXjag1klXddMrNRmQAXQVllsVPax8ZHQbERrHfpu5/gktRu6898
	cZj4xG
X-Received: by 2002:a05:7301:6e9a:b0:383:71a:2b14 with SMTP id 5a478bee46e88-3856f14bb69mr33614056eec.10.1796107476027;
        Mon, 30 Nov 2026 22:44:36 -0800 (PST)
X-Received: by 2002:a05:7301:6e9a:b0:383:71a:2b14 with SMTP id 5a478bee46e88-3856f14bb69mr33614035eec.10.1796107475377;
        Mon, 30 Nov 2026 22:44:35 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.44.33
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:44:34 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 15/45] musl-nscd: Fix parallel build race on generated sources
Date: Tue,  1 Dec 2026 12:13:31 +0530
Message-ID: <20261201064402.3934788-15-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
References: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfXwKd90JnAN/Sc
 tzwWJt1hIwkU6oYTpJAqSo6y5dLuDT5IaHmBLezORGQiA95gALjnLkyyQo39bwdxDSC/HrRP0Lk
 Mu6lfUJA1lGTe7+Q7eBX0sRXvNyGXYl2iuqZqTBzZWqSUuRWfiMWKb7x4RD929Rd/9WgTIE7KdT
 N86GAAF+TJtzPsOUhdCHgC9VwD7cW6i/xKygAfYcY6bDRFXPVVr4JDO9YvNmVMxr7tcmTykHaX9
 IlAP0o+HBBrgARjpipRqlrG/5xr07vXS1hOxwbFggKtguBg/WPSH4xsCeZieQLPdh84ofuQMPub
 F11kbuu+kt856gN2pMuHvtHQrNUpUjCBWBfKBuKraFDWIVA3zmrqoNnRxaCWaie1JiE8zKb8zPb
 mrgyElqhmzlGORJv2e48xvUGI0M/rowWh6jccKio9wiIw3a62SmKdvRkI86HXFWOgQwuSdRyMQc
 Yg0ftc9ClfXpYLt5fgA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX1oBFIUt8JoCi
 6YHAquftfQjrW9lYSSrD2zH98oMLtvMtkl/EB8+fayJjQeyxruqAV5emVP2YQ3DLDp+oS9RT4WP
 WTDbKbg/iTimJ8uZpg3FN9NBpFTR0cw=
X-Proofpoint-GUID: OujoD6B5rjcQfTLvSxXv8Anwm6E1la5D
X-Authority-Analysis: v=2.4 cv=dvpOmFg4 c=1 sm=1 tr=0 ts=6b0e6cd5 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=NEAV23lmAAAA:8
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=-xK1O5hfhttarsd4evoA:9
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: OujoD6B5rjcQfTLvSxXv8Anwm6E1la5D
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 adultscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010026
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133709
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

lex/yacc output in obj/src has no order-only dependency on the object
directories, so with parallel make lex can run before obj/src exists:

  /bin/sh: 1: cannot create obj/src/nsswitch.yy.c: Directory nonexistent

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 96229556573ed03aa864cd44e01bf3bd6a9ebc2d)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 ...object-directories-before-generating.patch | 34 +++++++++++++++++++
 .../recipes-devtools/musl/musl-nscd_git.bb    |  1 +
 2 files changed, 35 insertions(+)
 create mode 100644 meta-oe/recipes-devtools/musl/musl-nscd/0001-Makefile-Create-object-directories-before-generating.patch

diff --git a/meta-oe/recipes-devtools/musl/musl-nscd/0001-Makefile-Create-object-directories-before-generating.patch b/meta-oe/recipes-devtools/musl/musl-nscd/0001-Makefile-Create-object-directories-before-generating.patch
new file mode 100644
index 0000000000..57f121f917
--- /dev/null
+++ b/meta-oe/recipes-devtools/musl/musl-nscd/0001-Makefile-Create-object-directories-before-generating.patch
@@ -0,0 +1,34 @@
+From 140313750a1e5e36aefa50b0c6b8e63336435ef8 Mon Sep 17 00:00:00 2001
+From: Khem Raj <raj.khem@gmail.com>
+Date: Thu, 19 Nov 2026 22:36:18 -0800
+Subject: [PATCH] Makefile: Create object directories before generating sources
+
+obj/src/nsswitch.yy.c and obj/src/nsswitch.tab.c are written by lex and
+yacc into obj/src, but only the objects, binaries, tests and generated
+headers have an order-only dependency on the object directories. A
+parallel build can therefore run lex before obj/src exists:
+
+  /bin/sh: 1: cannot create obj/src/nsswitch.yy.c: Directory nonexistent
+
+Add the generated sources to the order-only dependency on $(OBJ_DIRS).
+
+Upstream-Status: Submitted [https://github.com/pikhq/musl-nscd/pull/43]
+
+Signed-off-by: Khem Raj <raj.khem@gmail.com>
+---
+ Makefile | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/Makefile b/Makefile
+index 1c69255..9de221e 100644
+--- a/Makefile
++++ b/Makefile
+@@ -40,7 +40,7 @@ all: $(TOOLS)
+ 
+ OBJ_DIRS = $(sort $(patsubst %/,%,$(dir $(BINS) $(OBJS) $(TESTS) $(GENH))) obj/src obj/include)
+ 
+-$(TESTS) $(BINS) $(OBJS) $(GENH): | $(OBJ_DIRS)
++$(TESTS) $(BINS) $(OBJS) $(GENH) $(GEN_SRCS): | $(OBJ_DIRS)
+ 
+ $(OBJ_DIRS):
+ 	mkdir -p $@
diff --git a/meta-oe/recipes-devtools/musl/musl-nscd_git.bb b/meta-oe/recipes-devtools/musl/musl-nscd_git.bb
index ef2553760d..94a404bb7e 100644
--- a/meta-oe/recipes-devtools/musl/musl-nscd_git.bb
+++ b/meta-oe/recipes-devtools/musl/musl-nscd_git.bb
@@ -14,6 +14,7 @@ PV = "1.1.0"
 SRCREV = "cddd6be6c629ca96f2d2e74ee52daf12bbef1f83"
 SRC_URI = "git://github.com/pikhq/musl-nscd;branch=master;protocol=https \
            file://0001-nsswitch.y-Replace-empty-bison-extension.patch \
+           file://0001-Makefile-Create-object-directories-before-generating.patch \
           "
 
 UPSTREAM_CHECK_COMMITS = "1"
-- 
2.55.0

