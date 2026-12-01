Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5873.1796107490880410068
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:44:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=MtR+IriV;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=QTBUADVM;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L5wO1239074
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:44:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=dnXk+rZCv6k
	BejJTWSsJdA3OSEtkOBZ7SraNh8v6VHY=; b=MtR+IriVB4ROcvF2QNL2gYwamvE
	fRtXm9CFsSmHkBMwVJZucrKWbTru/OsDxVfiCFfevkHfv2p08I6fcgdIBLdNCio9
	+Why963woWXvXlKHVdSBGnyHLCryrwEOE3LE0N6W2ncoLATqI1JQUR0PcLxb/nni
	fsVd9wRNFy/rzyBf1vFw9TNa9wjzjxfGGj27KDvnlUh2VUEBMnD3VS2o8UOLUMP8
	EdYM9eTbkrion6H/hgrjBQtHWAQhCxXlH1rBhG2Jv7N+J3AGksgCMr84J8MyB/UO
	OnIWmiaEkwQQdOTaRk5mU1dvFmR66EUjOweRleBuKNA1y0k1hNCiwD6IbJQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb60um2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:49 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38355b03cb8so10524994eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:44:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107489; x=1796712289; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dnXk+rZCv6kBejJTWSsJdA3OSEtkOBZ7SraNh8v6VHY=;
        b=QTBUADVM9qCIVqc71qIY42FJGX9WNRF6soB5TB+PA7nM85FBhHoqwHMuu/jIodT/9t
         EzTUwIg2jVqC4LYOSp2T7WAikV4CNz6YcNwN3ADfWz92B7fFMmQ6yVdMEpG9eABSHD5e
         CF31ebUcnm4Dxfwe+0EkAscSpg6Y2GQ+ps+4XS1piZsj13eXxpA7Q203+WLSht+zJx4Q
         Dm1d0IYFbI4NVUQLuwVbn/BNhcXnWMeoo+GAmJIKqc3ZoRR4plk3o1tkNGYlOEqY9gTD
         2yN+iKYqy93p2KGeF3NXRXMUD+/AfafCbkbhu+rOtWeC4v1cOwSb6eyPYtp+nWY/Fqbn
         dNnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107489; x=1796712289;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dnXk+rZCv6kBejJTWSsJdA3OSEtkOBZ7SraNh8v6VHY=;
        b=fYEY7pcptV5nzQOocHQ6RKaZPl3RG17GtNo+wETC8QuNh4kb/TnL8RGdRynH0OjAGY
         aeBv1zpVwJon5OkncFuJZuqtb7ZLCJGxvOKFpOMBWEOPgnEYf6GpoaNqjq0dpEKl+wxl
         iU/yPbwBI7fX+elGD0hZ7yq5RYrzSx4dXqJV8G8hWmah/rcWuxCxDi5mEzTi3sfjDgh9
         jDR+NyRzsSr8tQFcOM2rc/6OHvrFtJvoeBwFXWfmogkmD1iOelhNPuqEOXq8kJVHr+kB
         GZU+tLgh1bURC6ggJwWi7eU2wrdcP3f1v2WwA0ivNhlyDzYKq1i8Awzw+kbc/3ZQPq9S
         U8/w==
X-Gm-Message-State: APuU4Z/XhgSUhQPBV3Yf+cqcJ9JZaBVivQd0Y7ARm+3+nKIJolqeZkxU
	WS+IfukiEU6kdX3d7rXo05ScNR6pOaNbzmtpCjxs6I+9AHf5tvrCyNF4EbKoePd8xA+pPIFbD+g
	OJGyRjg5bE7S7/4jWKViLos0XSD2v8s7V0ldMiXA2m6fXJVP/zB6wz8e7BLFGr0H+Wnc21S72lv
	LoW0XUPWudSRmHWq2qpm9a/w==
X-Gm-Gg: AZFdTZeKngtt0N+0Vtv9gPJssD2GNOKjUQYnNJfSRt2gcA01jrdQG4DlWuJfCts7mFZ
	Ul9pATGE2zOKS2bl1h1fmZSMLwZ+V7Ii5UmcmXK3s8sIkqLythAyd/5DwsuGyujQDDTaQg7zOVS
	Ztd1T8tJ99JcyBVh1J/dNSq+dNvXEtYVGJ2jfneyp3pFsV0uQLniAAje1sZuSzoQ7ra/bw/friO
	tdWjZRxsL5RzXo2VCOlf+XdABsl4niJiGRgC4V0KjABlorT0BgD0Z5cZuUltsb7+Ty7At+2XekW
	UCVd8jKJZWUn2e/Bp3ecKxHde1fJwwN5/EM3dK7/wUHT7CnfukTd2XWr4VEuXExJQ0meFWZLjS9
	hlcC0Gm8o1ljB3NbmQBXWfw0AICrIGeN5zDh0fzAMN0Wal/t/IdAVBuR6H6LLda29hn/W/HwIAo
	Olo31D
X-Received: by 2002:a05:693c:87d5:20b0:36d:9900:bb92 with SMTP id 5a478bee46e88-386a0ab6830mr28035232eec.10.1796107489298;
        Mon, 30 Nov 2026 22:44:49 -0800 (PST)
X-Received: by 2002:a05:693c:87d5:20b0:36d:9900:bb92 with SMTP id 5a478bee46e88-386a0ab6830mr28035220eec.10.1796107488862;
        Mon, 30 Nov 2026 22:44:48 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.44.47
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:44:48 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-webserver][PATCH 23/45] apache2: upgrade 2.4.69 -> 2.4.70
Date: Tue,  1 Dec 2026 12:13:39 +0530
Message-ID: <20261201064402.3934788-23-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
References: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX+Lw3Q01JxWzk
 vjhvsLU5A+Ct1+NYsEMdlUclaOdmC8KehYT7y/MBar6FNATnETwVmgKy6CajLTIkPoQ50lfQ+eU
 Z8EiLeb5ktmwXLqjgx+e1U/kBTOHP6g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX1twEKhXfOGyi
 CR+xHYxRQl8bTbcpXuRX5UXfI16MhusBPmXkOsM0KO3t6A7yo8pVQ9BccwyP0bsD2wOiqAy832O
 jQCNS1VQSE+46jMGB2mSo1iILPc6dhm1DumOlfJYuG4Rs0102cx1db/TkKsb5Knb/9hQsHcLXKV
 jz2MX4o2LfuM+J4Zxapii+CnbPQafz2OeuL659TSqN9vM/kxF6TnbRThtBpgvldO8X+Id+wfT+V
 ywmZZpuCsaDclpPfy7fN0Tb9i1YOwO2g+vpOaRMPmnmie7SDNP8zkxURAujY9k/FCxFDVMb9OLv
 3weusR8AImuu3pQRm9hjnsT9FVfuo5aHUawAfhUNYZ5YTpBkOyoo+H2MEZM/WGDl7fDMfBZPxZR
 Fd7y7+TWxUVvwuxE9eH7MpgYa9JCWQqFpBx+V6t4xMzVD42lr2Tznlz6hhTUu7AetrPvNqB5nMm
 XNFoLhCJJKsCpaEHyXQ==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0e6ce1 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=WYlsvUjpC1OB9xJGfEkA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: jbLdu5v8bOOWmoG9HiUeqzRnoTOVOt3R
X-Proofpoint-GUID: jbLdu5v8bOOWmoG9HiUeqzRnoTOVOt3R
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010026
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133717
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
index fba4667bd1..f34d622495 100644
--- a/meta-webserver/recipes-httpd/apache2/apache2_2.4.69.bb
+++ b/meta-webserver/recipes-httpd/apache2/apache2_2.4.70.bb
@@ -27,7 +27,7 @@ SRC_URI:append:class-target = " \
            "
 
 LIC_FILES_CHKSUM = "file://LICENSE;md5=bddeddfac80b2c9a882241d008bb41c3"
-SRC_URI[sha256sum] = "c5e6ebc66e349b87d7fc6916ae7cc2a808ed348003de134cf9e9d89d3e2cc73d"
+SRC_URI[sha256sum] = "1eefd7dc95836c5872894ce8e6a37f773d5a6764f0766869d39b8bcf0b1bafc3"
 
 S = "${UNPACKDIR}/httpd-${PV}"
 
-- 
2.55.0

