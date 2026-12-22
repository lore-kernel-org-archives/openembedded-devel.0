Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71267.1797931755190310587
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=J61a0+gD;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=OeRvRwbw;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BMlk010259
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Q6TbKVKapfQ
	bZdHPRTRqBs7OLN+p6UjefWQoIgkfFCM=; b=J61a0+gDUVzuD4Q78AwYxsHCZVf
	uD4JEtFlOhNnwGqrMByhQ2QS6H6ihIGgJgZh3FM9uDMF8tLRE5E5r5F/Geb9IUkI
	WCq4Y6oNn5n39iS3ofD0sVdjYUByrOZmZXjB8GhR25gXqSkgjc+KGAyn4RMA7zRv
	HgI9zj2ZQgdp4R8TTrPMNqDvjG7UoCGyBMosUSXWD9gi9IMMiPjy2oOOJ6xi/UgT
	Ka8fnO6pL5qfQlZdxLfhOQVkRhbH4yq/KSgwpePO7u4OT9ERa1IVO1L+syfWk656
	NCBxHJmkwOQPatlud1yYe+e88A05XQ5ASBGoPNvNT4wLoRNjk2hGWU8jFyQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq63pkqds-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:14 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so1257468eec.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931754; x=1798536554; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Q6TbKVKapfQbZdHPRTRqBs7OLN+p6UjefWQoIgkfFCM=;
        b=OeRvRwbwrZ+nyf0nMC+/OVN1XGjWHPDJ34OIw4vo6n69joe/b33ymESaJ7wezZZ0KF
         wH6K9rVlj3D0YFfApuHWTt6lHxcZWS2ASVCwPu+wOAwum/VAdF3j7mU9XlED7bcQ+aUc
         ZxoKoGuydaA32rJdP2Vjs53/0Q+3KhROdoz5eSY24GEOPyRMzviDt+WD3eTzyt+8Lbot
         SsU+73CeIdVydtA9a68sZ4Dt3gTFtMT6FpqViFgCcQMcvc+jrNONOtVpK7vho5CoVO31
         BCccLJw6peA3kMiJritgjCVAsqG0zAn0QOwsfYFBMwH51S/p+6EstuKDsWSAoMmulIAq
         7BHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931754; x=1798536554;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Q6TbKVKapfQbZdHPRTRqBs7OLN+p6UjefWQoIgkfFCM=;
        b=R+jLYijl5UQddSheAYo/1mupLVETi0z8/wZOvMqTAKTMorf/RoPhB0+7Hq6fp8g1kc
         viaEzNicQW3ourgSjWyUFINTWNxEBfl5f7FrbF9hu5GQ862NWqHiFoxT+QSIE9qVnD4p
         JeqcCcVsauq+g0F8Q6/wbDIrY7ld2A59EOXBXvC9Bi9GCkCsk2akx6ayOV9/gN4KK990
         59jWsvEUmm2NM/DHhRHjzvrM1GpQCngUTElBCKWRaZWYpP2rDq2bukXh5J4Be/truLpk
         TsPAPOpx0sO5sqivdznXi57cL7GLfGkZhQS9lFxC3xOUweUZSKYcA0B8YrekLHTWrH+3
         hgjw==
X-Gm-Message-State: AB4q+uFLnE1/ft4SlqEHN7OmmQ1UM0vsZmXw+heB8o6o3GzLhEeOpJxn
	ZsWd/CQRsIiGb+zGSHlzvNfXnRaH1yK//DbaW5VcVb035+I0JcnRLWwa4QjcUA7bLvfNGQ+eXJJ
	y5o+G3UGh0aiw8ckiKPzQ/jX9XKg0ZtHMDG0PDM9gwxGndCuLxriyYT1dXyIfv0PlV28wZQv7nB
	aet/HI4EjBeqbALh6jT/EKdA==
X-Gm-Gg: AZFdTZcQ0CskONhg2/GuwInLFXGem16HstEyfxift81IZ7QGhuHk31v9AVDKM0BVLBc
	qsBk8XjeCHnp/J3cfLMB5kOHeVObXrQuU+nLGhPwmqKSpTzawJSVV4Uumpo1pjamSPKkGQiGDup
	2C/YHf9i9MAMRmN6DvsouKTzGfZnt1CndiWDOAev43QSN7QSrXqfpAWQSCZ+X9btkBje0mVnyG2
	7eaVtg9WIfIz4Q/ke9L2Tef2LZsAFylsZ654kRDwvtjq6RfMICDmWKQ2io736Z0qT+H5GuDrFxD
	KlOpTWCtqXqrK58jyJ5d2Uimk/n06LgHIMoyPUXFvEn3bLOaHLp2jkC91gZPhZyVhkraFzdcFY/
	s4LS286LC66tGpGtbrC8NVJSAq3m8Av/tKcFQFrRxYRAG3cmMPPwmbRkDE22Ifay5EafsRDdhk1
	f9izWQOwnNC+Dk8bI=
X-Received: by 2002:a05:701a:cc5d:20b0:1c4:aa60:2f49 with SMTP id a92af1059eb24-1c9b7db3f34mr1370526c88.14.1797931753958;
        Tue, 22 Dec 2026 01:29:13 -0800 (PST)
X-Received: by 2002:a05:701a:cc5d:20b0:1c4:aa60:2f49 with SMTP id a92af1059eb24-1c9b7db3f34mr1370504c88.14.1797931753417;
        Tue, 22 Dec 2026 01:29:13 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.12
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:13 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 11/56] libmspack: Upgrade 0.11alpha -> 0.12alpha
Date: Tue, 22 Dec 2026 14:58:07 +0530
Message-ID: <20261222092853.1254691-11-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Su0Fe/O0 c=1 sm=1 tr=0 ts=6b2a42ea cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=NEAV23lmAAAA:8
 a=vlfEKXvPAAAA:8 a=k-42gJp3AAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8
 a=at6msK70YEYAJtzJSqgA:9 a=6Ab_bkdmUrQuMsNx7PHu:22 a=PnTDuSQR5rMvcWp5Oz0h:22
 a=uCSXFHLys93vLW5PjgO_:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX3aWutBRxXhR8
 VNoXNVjPjujbaO2XgE+DDwXQp0Sp6RVzeVB8h+4ZcPRXjRVJ68L81YgfKSwB/Sscd2bK5mzLOd8
 02Gk/rC+FlryomMAz+Vc3uVskae1Fww=
X-Proofpoint-GUID: vk4CPRbyf9OJ5ykfw8mnyaMia5ovFKQY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX7HRPT6gHog6H
 lFB75rRc57ZMSebyEf3u3BqemQ3Gj5KviBVjagkLviXWe9tQafudytnRMNEfKuSBCWpOAclA00q
 v8f56sFNSWcTwVTIo3BpJa+OOAs9hdZvIaArCYpA1VXzmgL4I87i8t1XahWLxgI1zkSxt5WGiuL
 uJY+zlogHhFrRHMHqNwjrbw/xgMoJMY8N6rtdFxoZmMTbbd+ykOyNEE4lqTEXU2eSpgOTl84HFp
 8dy+FC1tAdw9G1dAxuAEjO74gSawsMs9icFnHeCKYE/PTv1GfQvXBqkRG7OHv+zJcem9d3tfq9M
 dz1sHDt47ne4V+2aEHse7jm4XMLuwDE7Lmo5Ur4FI6RFUg5kMVgQI8K3mLBtKuQIBxRt3cg2ZAv
 HE0SZyFAyYtqP6NQo3CP87DBeiVwN8DmsiBpCrtmVDHLonXCUrE3+LA0i5H4/TFHD/ajwhJsziG
 lwmoYgNgihPEXHYTkfw==
X-Proofpoint-ORIG-GUID: vk4CPRbyf9OJ5ykfw8mnyaMia5ovFKQY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 impostorscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134807
Content-Type: text/plain; charset="utf-8"

From: Leon Anavi <leon.anavi@konsulko.com>

- test/chminfo.c: add various guards to stop out-of-bounds reads
  when reading CHM files with unusual structure sizes.
- cabd_read_files(): Don't set merge_next/merge_prev if the file is
  skipped, which happens if salvage mode is enabled and the file's
  filename is blank or overlong. Otherwise, cabd_can_merge_folders()
  will read from the skipped file's freed memory when comparing file
  lists, which typically crashes.
- cabd_read_files(): now rejects cabs for having file folder index
  0xFFFF ("continued previous and next"), but more than one folder.
- cabd_read_string(): seek to the byte after a string if it's
  null-terminated but empty (when it's not allowed to be), so that
  salvage mode can continue reading if that was the only problem.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit f83ccc6c32e11e19ba92d537767b8dc30decc69e)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../libmspack/CVE-2026-110602.patch           | 41 -------------------
 ...ck_0.11alpha.bb => libmspack_0.12alpha.bb} |  6 +--
 2 files changed, 2 insertions(+), 45 deletions(-)
 delete mode 100644 meta-oe/recipes-support/cabextract/libmspack/CVE-2026-110602.patch
 rename meta-oe/recipes-support/cabextract/{libmspack_0.11alpha.bb => libmspack_0.12alpha.bb} (78%)

diff --git a/meta-oe/recipes-support/cabextract/libmspack/CVE-2026-110602.patch b/meta-oe/recipes-support/cabextract/libmspack/CVE-2026-110602.patch
deleted file mode 100644
index 15d690945f..0000000000
--- a/meta-oe/recipes-support/cabextract/libmspack/CVE-2026-110602.patch
+++ /dev/null
@@ -1,41 +0,0 @@
-From aca3603bed20772fd86ce5b901005668cee835ad Mon Sep 17 00:00:00 2001
-From: Stuart Caie <kyzer@cabextract.org.uk>
-Date: Mon, 15 Jun 2026 16:33:33 +0000
-Subject: [PATCH] kwajd_read_headers(): initialise pointers before returning
- any error
-
-CVE: CVE-2026-110602
-Upstream-Status: Backport [https://github.com/kyz/libmspack/commit/4d868504114346aa767d435fbb89a8b76603493f]
-
-Dropped changes for test and ChangeLog file.
-
-Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
----
- mspack/kwajd.c | 7 +++++--
- 1 file changed, 5 insertions(+), 2 deletions(-)
-
-diff --git a/mspack/kwajd.c b/mspack/kwajd.c
-index 30caa89..ede91dd 100644
---- a/mspack/kwajd.c
-+++ b/mspack/kwajd.c
-@@ -160,6 +160,11 @@ static int kwajd_read_headers(struct mspack_system *sys,
-     unsigned char buf[16];
-     int i;
- 
-+
-+    /* initialise pointers */
-+    hdr->filename = NULL;
-+    hdr->extra    = NULL;
-+
-     /* read in the header */
-     if (sys->read(fh, &buf[0], kwajh_SIZEOF) != kwajh_SIZEOF) {
-         return MSPACK_ERR_READ;
-@@ -177,8 +182,6 @@ static int kwajd_read_headers(struct mspack_system *sys,
-     hdr->data_offset  = EndGetI16(&buf[kwajh_DataOffset]);
-     hdr->headers      = EndGetI16(&buf[kwajh_Flags]);
-     hdr->length       = 0;
--    hdr->filename     = NULL;
--    hdr->extra        = NULL;
-     hdr->extra_length = 0;
- 
-     /* optional headers */
diff --git a/meta-oe/recipes-support/cabextract/libmspack_0.11alpha.bb b/meta-oe/recipes-support/cabextract/libmspack_0.12alpha.bb
similarity index 78%
rename from meta-oe/recipes-support/cabextract/libmspack_0.11alpha.bb
rename to meta-oe/recipes-support/cabextract/libmspack_0.12alpha.bb
index c612e54e17..1d849bc052 100644
--- a/meta-oe/recipes-support/cabextract/libmspack_0.11alpha.bb
+++ b/meta-oe/recipes-support/cabextract/libmspack_0.12alpha.bb
@@ -8,10 +8,8 @@ LICENSE = "LGPL-2.1-only"
 
 LIC_FILES_CHKSUM = "file://COPYING.LIB;md5=7fbc338309ac38fefcd64b04bb903e34"
 
-SRC_URI = "https://www.cabextract.org.uk/libmspack/libmspack-${PV}.tar.gz \
-           file://CVE-2026-110602.patch \
-"
-SRC_URI[sha256sum] = "70dd1fb2f0aecc36791b71a1e1840e62173079eadaa081192d1c323a0eeea21b"
+SRC_URI = "https://www.cabextract.org.uk/libmspack/libmspack-${PV}.tar.gz"
+SRC_URI[sha256sum] = "1834d1079a6e8db9546fa95d3a1fc2cf676124a8a60bbdd7f30b2db4eb4ad683"
 
 inherit autotools
 
-- 
2.55.0

