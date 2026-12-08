Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6916.1796713164279589145
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 22:59:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=pj7cCX/U;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=WbWCZ0od;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B868ep21775826
	for <openembedded-devel@lists.openembedded.org>; Tue, 8 Dec 2026 06:59:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=5Q3wa6gzURj
	+3YTg4k6pWefFmxYbT6Ntz1TdgFAO7y8=; b=pj7cCX/Uu01HnOrs2bWuvT+OYdu
	gfwnCVyqKamiiZj0I8N/pt/UW5qm7Crhql6AVWTNlN+Z4DzluHaIoJoovp0zWDWX
	11bKQMygmgdhhaAWLx0bH2BpMHUqOQNzRnWWy8wIgQVT78rMMO6lHlZgLPF+NdY9
	YWpd813HY+rqlmVdDr2TIhNKYeceqasI5Z7BJLZXTI02cYrvnbuKKxV8L+qH0SGH
	SkgjQ+/xwrXVLjDNBGlGwx6M9vjkSCk63Y018JLzoYIgiXgkbxsPmbypoJstrRHI
	Hog+x7fl95iH5u4yilxmdjuD7Mov3xnkhtawW7cFbtC40lrV3dRdbMRIQVQ==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hm9wck-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 06:59:23 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5f5190fso3752099c88.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 22:59:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796713163; x=1797317963; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5Q3wa6gzURj+3YTg4k6pWefFmxYbT6Ntz1TdgFAO7y8=;
        b=WbWCZ0odeBMnB+nT0FZA8NveWoObmTwq0+4scDvjQwYjvc1XwZQ+akcu+56TrJXXlC
         +rqHhYPGjzPqhhUKAZdosc8O6M1cdBPXpCwber/xXI71c4awnOd2jlnkk0Drp+IvWHdq
         CIQy2ZyWZGwusCiXWo8xj2Sfj367cgZq2sMP6k87iOTdWoTOyHJM1//Jcrcsq9zrEOQz
         LrO4eBMPXXkUsZa0yUW6V3G8mRgNgyPntH3IwhxX1p1G5XYUyrfWvKkSGm5DjgKXDQF4
         ioUO51ZTULlMYI8KR4FBbqgWjw+uprhO92oaOExKrNYfPrgdkCSe+TIyZyldcuFi1h9y
         E3Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713163; x=1797317963;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5Q3wa6gzURj+3YTg4k6pWefFmxYbT6Ntz1TdgFAO7y8=;
        b=fziAp1OX0aya/lMrTMnf3vmUMzpJ5oty5XaJJhxj/bvQQmVAeVBA/BP+pg5jw8KKLN
         ktD9akqjgpi3ECHkldDfD0fP46rdhTwHFQllEIKeKzM73fxH5ZBSC3vyJ6uuQUeeE3M1
         AdtbRtqnuAr8ZxXsNgSqFTgp9EAlq6patGIN8XwnQZCjtR1kFcki4LfjsEysjVmpLMse
         bmoo91zVadvCw6tFOM5xKZAZ9J70w0hfzxNUWya350N//RDjZL3mPaMyX7uTDlRsglNS
         59xdyoUdQa0m+KmYLntTU9/5Q9gfEfCYRog4LhvI9OxIpMuHydLXoFa4J8iNXSjPXRGO
         rXEA==
X-Gm-Message-State: APuU4Z8vgsWi5HuEBVQgUi2BLLbV9prgbDCjCf3N4ssFUyfD1VljYkOD
	yLOdGEH1S1FoWlQxx9BYEcC1eLXmyVclQ82hP6SXhhhyibxdj54WwoiW2t08pj3rtPF+sAfnYrM
	J1ulkMvG/Ddu8u7dPmsWss8Q9DmX0PErvdhjXYBNODcptjAWyTwWr4C9p4864ZwLG6beR+xmYTJ
	ppljY0BbrvrRy/OZ9LrrN7Yg==
X-Gm-Gg: AZFdTZfL5wfumUSCncPXw+xIDKiVCEo5O3PlREAaWZibMtCa1eEXDUZJHVgKsEFGsNb
	niwpbqjJyxgJuMvavGtbMZZsHSzaiWAS5N10ux0sqPvjjygsm1tnsex/5p7YWlA2jpB25f8m47N
	WMAYM0ANbWl51jrWqgtL6C+3e2/YFLSXdsXrBTeGmh6oioyFjiv5Cb5gpG6+m804p3GCR4+F64F
	RcB5blJ6IGl2MvlT/zlZ6StS0D1qfSYwTybl1KsRIiCEfCl3mmJrYcsxC+WPxZWcBFbb7c3Uj6N
	Lrxotynny+BQImzQVJgew5NvsxzCs/Z9Xw/Z2fQcRUL6pLbcVgDmVpzjfrhBJovLr8MVBL9VUXr
	q56w8gC+260WQttZQ7RflqX3k+L3tpNnwLU3biWCSJBme3/yn7lvjK0mgJc9hStxLpoZuNRO8dp
	Ml/Yd8
X-Received: by 2002:a05:701b:4343:b0:1b3:b833:6565 with SMTP id a92af1059eb24-1b5d7120fa0mr11909335c88.20.1796713162786;
        Mon, 07 Dec 2026 22:59:22 -0800 (PST)
X-Received: by 2002:a05:701b:4343:b0:1b3:b833:6565 with SMTP id a92af1059eb24-1b5d7120fa0mr11909321c88.20.1796713162289;
        Mon, 07 Dec 2026 22:59:22 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d643dbd2sm42483998c88.6.2026.12.07.22.59.21
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:59:22 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [oe][scarthgap][meta-webserver][PATCH 3/9] apache2: upgrade 2.4.69 -> 2.4.70
Date: Tue,  8 Dec 2026 12:29:06 +0530
Message-ID: <20261208065913.3464820-3-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208065913.3464820-1-anuj.mittal@oss.qualcomm.com>
References: <20261208065913.3464820-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=GdSCDgXL c=1 sm=1 tr=0 ts=6b17aacb cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pLp9U_601KMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=WYlsvUjpC1OB9xJGfEkA:9
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfX/hF0pBtXwale
 JHo5wZuS7oOAdxdyKGUowNb7E8/3BfpFJpwxcbI7rHYJD3X75P+Bs72mbDR0zMDsKMhhPMdbPQR
 LKK847Xl9rVU7AWkrql7LjN+Ddurk4U=
X-Proofpoint-GUID: fNhgcqEIo0qLAOsyU-GlvFVQd0VVHQh1
X-Proofpoint-ORIG-GUID: fNhgcqEIo0qLAOsyU-GlvFVQd0VVHQh1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfXwk4BYYYmupkI
 tIZSHQmuWOHl3ZJfeTzcdcCbFGyjiEdz64R0FVoVdbuxMU1vOTjphVVo/zUn49Aq7hBCd5bH4aq
 R26YAW24xaEJ9mvdncgEXH9clrWYjUWNyCxlcvsE5NCmwGoyTNuJSaaLq7Kj0j0KmIFW5KFjRnX
 K4WqRb1d122BFeqTxqH5RCLeiMsGyIHNQ/jBzwjSFDDCDpT2Jk+LaqXwYR/91vI/Q7HYxiwTkFX
 zAoh1LqClZ+VobpQVnStTnKC0OcFQCz9uQViMSWENqAPKhwyMQigJ5+mahSpZkqu9YWFUDo2FMf
 jpGzuOfAs5We4LYf7hXurCWaB8KkqJhKo+GysFzP2NzicZvwgrjpsn2B07takCP/41+/5o5j6He
 ji3i1PIl7cxTAkArVvpsBYQchnLPDVT3Ayfv/K8ZaM4SHb3HFTXprbNgfsy+3VlShHJ3w4kL4lH
 4q/xCRIwdJ4lr+NvHJQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1015
 suspectscore=0 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080025
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 06:59:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134214
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

- mod_authnz_ldap: Fix crashes in 2.4.69 reported on Windows
- mod_cgid: Increase limits for number and length of environment variables,
  URI and arguments
- mod_substitute: Fix an integer overflow that can happen in very special
  setups
- mod_cache: Do not store a response whose "Vary: *" was set via
  "Header always"
- mod_dav_lock: Fix a heap buffer overflow in dav_size_indirect(), which
  under-reserved space for the stored key length field, written as
  apr_size_t but sized as int

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit c61d7f4e640783e7c4658f9a9605435037bb566a)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../apache2/{apache2_2.4.69.bb => apache2_2.4.70.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-webserver/recipes-httpd/apache2/{apache2_2.4.69.bb => apache2_2.4.70.bb} (99%)

diff --git a/meta-webserver/recipes-httpd/apache2/apache2_2.4.69.bb b/meta-webserver/recipes-httpd/apache2/apache2_2.4.70.bb
similarity index 99%
rename from meta-webserver/recipes-httpd/apache2/apache2_2.4.69.bb
rename to meta-webserver/recipes-httpd/apache2/apache2_2.4.70.bb
index 394f9468db..4f99ba4cfc 100644
--- a/meta-webserver/recipes-httpd/apache2/apache2_2.4.69.bb
+++ b/meta-webserver/recipes-httpd/apache2/apache2_2.4.70.bb
@@ -27,7 +27,7 @@ SRC_URI:append:class-target = " \
            "
 
 LIC_FILES_CHKSUM = "file://LICENSE;md5=bddeddfac80b2c9a882241d008bb41c3"
-SRC_URI[sha256sum] = "c5e6ebc66e349b87d7fc6916ae7cc2a808ed348003de134cf9e9d89d3e2cc73d"
+SRC_URI[sha256sum] = "1eefd7dc95836c5872894ce8e6a37f773d5a6764f0766869d39b8bcf0b1bafc3"
 
 S = "${WORKDIR}/httpd-${PV}"
 
-- 
2.55.0

