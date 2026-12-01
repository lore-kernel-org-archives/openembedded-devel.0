Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5866.1796107480641878662
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:44:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=pHKHhIip;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=IMcjSzEZ;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12LRBG1946685
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:44:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=kAjHmhNBpxG
	WntyOQ1WrVpf6F+0tlMhrZfbmXbaDnms=; b=pHKHhIipkQxdFmCdiJ8g8WNunix
	LMnbkLf5Zfcdq8B2utFJTdeJ5Mg9U7l//ST3dgumP2zILrynNFiYLmUCXRKOR8w8
	cWNVGnjAp/L9fHYLfgzquNxrCoSn3e0e9SnMEpsse6GfLren3K3T5UHXf3kfHz/r
	ilBZRSykBL8Q9k4np8XTBozjjwx4BAWqZpgr1kMQDtWxCdMEbBxTRyZTevN44hMw
	Q4BAZjSvlsEr9IOhUdFkZBP3JAzoJwUxQv8S7mGdGWZmW3UfNia1vE9hvqTC8F0Z
	FCe/Jrzm0H8dilA1cbsSKxyLRAKr96+PgfkKFZixUiaH+eNi67CBKf52JEA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cphtwx6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:39 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386c3309469so8864986eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:44:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107478; x=1796712278; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kAjHmhNBpxGWntyOQ1WrVpf6F+0tlMhrZfbmXbaDnms=;
        b=IMcjSzEZRXVifISR8c7MgWwGf6T18K/IWOzatoQsbCxH/m8dMbgiOksFdXuJZXo7EY
         /DZkY6cJh5KS8XlqB9j2PZQBfvU2kOuJ8ASktgjRR6O0agRSgkHCWwyVF4YDfDq3yciH
         CGDdDgAjt/MUyAHctot25l8U8I3rExV7YKgNxYMzjBSgoY8s6I5GQcM6tKeQXB8IW7CP
         n5VsmuC+rOT5DBpidcbiYX0uGktxABRV0TEi8qRrevgOaihgrYxP0yWUVaUKZb9u3X9i
         jQuB8asK8NVcduJ0HaLathLPK+I+2tgoV+dHI51lIHDIRkgfojGtWPqUTARQXZ82wh/d
         Wgng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107478; x=1796712278;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kAjHmhNBpxGWntyOQ1WrVpf6F+0tlMhrZfbmXbaDnms=;
        b=VTnh+T2dqcCliZeL8whN73OXxXWlFlgLQBMZDDiJwlWNAWNDgCLSjwJJihnjEtczK6
         At6fZwoCZyNemy7NDbLusQ2vezYyMsZoTSEaPh7PxnYU26XB8GmgMM1ky5URrYr/UEH3
         MZcySk/0XFEbInkb3mnKAcs5OQkfFDFsCym7CY64O0EXguwHQyytQhNh6kNORJ8D7GYd
         B94vlxPTSNfKsxDpGgwoVAag5+Tds77FdTeYzuAhCcuqouV7kfZ6t8+8Yc+exSBc78gV
         RoIcWX8wVX2drb4VJeRkkNhURkgcZny3rXg1bmKJ97/+DjXPegOQLF3VzhJlJQUmW2b3
         FtyA==
X-Gm-Message-State: APuU4Z/+y7Jo59El+04KjQgHyJGfpBopttCem5A3kWsiLWpnCea52Dp4
	8C7fjLBwCupUeEb7YxyfbK3y+yqcIOpApK85zzmkiew0NJu05wXC2nC4KbQmC/ITxZVp2R1SALH
	pzfU13oqsLAnry9ZwhZRugE3LDkf8wosiPK42jI6H6KwZSEu6fcIJHzjsyg8Y9vmSWIU4a5fmEt
	33UogUj99CLBT/zcFaB4FK8w==
X-Gm-Gg: AZFdTZepGATYELO8d+9P3H4tzZInw35RG0/P7eRcD4l1nnM76c7iCDISLFywKm4+QiQ
	gz8pGg6Q/s9jAURL955vEcES9y0qMDq69aA5ZFl8wwYJQOCWLnShOJ9b4jOmowaiL1fMHnG2yPO
	AIzxz5bPvrQoKaH/dKohEZGVyeKvElERcSZM8lMtALCxrja/goasdy7QFaRZ7VV5SvMjHvKBi9q
	aYywDs2DwmDRWXvdFkZ2CyMUSTAVgrcRe8sGvs6jSn78aLjs3GMeoIsrdO74qCegW+7TZucWuQl
	zl3nOqRbNxHYf0s8wlWWEhTNgeOoYs+CJ6Ul8xN/+C3nTiNYN4SzAewiQuDO3xj6RnZlN5ME+Sc
	cU4KCzyga6UB2YM4mi249WzU3XJ1WmYKiyFbr1ldoZ5kxXVRC47JFBbd+TqURevNq6PiTKQpeoV
	Pethuf
X-Received: by 2002:a05:7300:51d3:b0:387:217d:98d with SMTP id 5a478bee46e88-387217d0b6fmr1061757eec.32.1796107477912;
        Mon, 30 Nov 2026 22:44:37 -0800 (PST)
X-Received: by 2002:a05:7300:51d3:b0:387:217d:98d with SMTP id 5a478bee46e88-387217d0b6fmr1061730eec.32.1796107477247;
        Mon, 30 Nov 2026 22:44:37 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.44.35
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:44:36 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 16/45] libsmi: Fix a parallel build race between bison and flex
Date: Tue,  1 Dec 2026 12:13:32 +0530
Message-ID: <20261201064402.3934788-16-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
References: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Op/aWC/t c=1 sm=1 tr=0 ts=6b0e6cd7 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=Jiz0tsSxAAAA:8
 a=EUspDBNiAAAA:8 a=qLwZEQx7R85S2nfrdosA:9 a=bBxd6f-gb0O0v-kibOvt:22
 a=oEGhEiiREdChoNBUNoSZ:22
X-Proofpoint-GUID: _UKstkYjzXKWHdvIsX_4rGt5bkeld5AT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX4SwoSvXmyl2r
 rCv6KNvNt0x7vcV7tcgUJ+2etjav5S2y/hveXKDLDdo12kB/Xgt52qbjBnatqDidGrM6m57x4SV
 bMiX3sns2/YKs2Yf2jbIIo6E1SQHmy8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX585ylxZwGDcv
 wlVlANuNQFuXHNcl1CS7o7b6wOOvTWRHOWpTtmZPDUVJfjULM4gnFctkHaZkYaGBvhVQ0IiIDHG
 X+4ApdrdCuoU66tcwKF9km/x14iQo3UYLcXJEg5Lp6NsiyY+rX1H4tkxJn3i1JyL9aIQOH0YmVQ
 3i7hechjyGdgCU0n+WtRl1OLZybqRJMiiHx8rrDDUz0E0dF4JO+RXOn0QV2CFTjQP8zYkQ8Wnu5
 3omcbKW13YVP10/4T/UcIiATxtcsScw7s6gbO2w1jb7iKveNd8WE0iSu9Bf51yjiA0wQsn2Flzk
 IbYNarau//KusYLuR4E8XUF0Uwf/JQGORlL1z8wrzks36HjKaXEFvWa5JimlMgNTorP3Xb1Rc5H
 Ww7XXvFFUdhiiI5yCycCSb4hSNQii+thHW4PhFFaf94ruh/MQA3nkGtXEfAhnFyMUoYH0rKhhDk
 YZhZBI124ok0aWCpriA==
X-Proofpoint-ORIG-GUID: _UKstkYjzXKWHdvIsX_4rGt5bkeld5AT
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
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133710
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Only the smi bison rule names its parser-*.tab.h header as an output, so
under parallel make scanner-yang.c could be generated and compiled while
bison was still rewriting parser-yang.tab.h, failing with "unknown type
name YYSTYPE". The recipe regenerates the parsers on every build, since a
patch touches parser-yang.y. Make each header depend on its parser.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 46ccec0535001a87d44c859228c9260633a55a44)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 ...the-scanners-after-the-bison-headers.patch | 41 +++++++++++++++++++
 .../recipes-support/libsmi/libsmi_0.5.0.bb    |  1 +
 2 files changed, 42 insertions(+)
 create mode 100644 meta-oe/recipes-support/libsmi/libsmi/0001-lib-Makefile.am-order-the-scanners-after-the-bison-headers.patch

diff --git a/meta-oe/recipes-support/libsmi/libsmi/0001-lib-Makefile.am-order-the-scanners-after-the-bison-headers.patch b/meta-oe/recipes-support/libsmi/libsmi/0001-lib-Makefile.am-order-the-scanners-after-the-bison-headers.patch
new file mode 100644
index 0000000000..2c86975617
--- /dev/null
+++ b/meta-oe/recipes-support/libsmi/libsmi/0001-lib-Makefile.am-order-the-scanners-after-the-bison-headers.patch
@@ -0,0 +1,41 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Sun, 22 Nov 2026 00:00:00 -0800
+Subject: [PATCH] lib/Makefile.am: order the scanners after the bison headers
+
+bison writes parser-*.tab.h together with parser-*.c, but only the smi
+rule names the header as an output, and that one as a second independent
+target, which can run bison twice. For sming and yang make has no rule
+for the header at all, so a scanner that includes it can be generated and
+compiled while bison is still rewriting it. Under parallel make this
+fails with errors such as "unknown type name 'YYSTYPE'" in
+scanner-yang.c.
+
+Make each header depend on its parser with no recipe of its own, so
+everything that needs a header waits for bison to finish.
+
+Upstream-Status: Pending
+AI-Generated: Uses Claude Code
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ lib/Makefile.am | 7 ++++++-
+ 1 file changed, 6 insertions(+), 1 deletion(-)
+
+--- a/lib/Makefile.am
++++ b/lib/Makefile.am
+@@ -45,9 +45,14 @@
+ 		  	  parser-yang.c scanner-yang.c
+ libsmi_la_LDFLAGS	= -version-info @VERSION_LIBTOOL@
+ 
+-parser-smi.c parser-smi.tab.h: parser-smi.y scanner-smi.h parser-smi.h error.h
++parser-smi.c: parser-smi.y scanner-smi.h parser-smi.h error.h
+ 	$(BISON) --defines=parser-smi.tab.h -t -psmi -o parser-smi.c parser-smi.y
+ 
++# bison writes the .tab.h headers together with the parsers
++parser-smi.tab.h: parser-smi.c
++parser-sming.tab.h: parser-sming.c
++parser-yang.tab.h: parser-yang.c
++
+ parser-sming.c: parser-sming.y scanner-sming.h parser-sming.h error.h
+ 	$(BISON) --defines=parser-sming.tab.h -t -psming -o parser-sming.c parser-sming.y
+ 
diff --git a/meta-oe/recipes-support/libsmi/libsmi_0.5.0.bb b/meta-oe/recipes-support/libsmi/libsmi_0.5.0.bb
index 99d0939b34..66791ee675 100644
--- a/meta-oe/recipes-support/libsmi/libsmi_0.5.0.bb
+++ b/meta-oe/recipes-support/libsmi/libsmi_0.5.0.bb
@@ -10,6 +10,7 @@ SRC_URI = "https://www.ibr.cs.tu-bs.de/projects/${BPN}/download/${BP}.tar.gz \
            file://0001-Define-createIdentifierRef-prototype-in-yang-complex.patch \
            file://0001-parser-yang-Define-_DEFAULT_SOURCE.patch \
            file://0001-Fix-build-failure-with-gcc-15.patch \
+           file://0001-lib-Makefile.am-order-the-scanners-after-the-bison-headers.patch \
           "
 
 SRC_URI[sha256sum] = "f21accdadb1bb328ea3f8a13fc34d715baac6e2db66065898346322c725754d3"
-- 
2.55.0

