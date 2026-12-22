Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.71936.1797931799291751300
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=F/owbAdL;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=amf8Jlun;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BIU1609748
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=aM69Chaeh69
	c+hJ0lkj3m41EFtUYDDog9UVeXHtP4zk=; b=F/owbAdLM4s7VW37k0uFtJ2+sw1
	Uadjfvg/ZZqPcLTve7oWKpU27oEpTX7b5GQf1UcgN41jefE3OCG8YkJUBKreI2hr
	LzFR4RRakFFSdk94vhzqZpbYwUYirQJkhF2xSkL+IhbERfoQFiYZinmFRWQwiUqo
	9RRQE4DcpboOPsVRezcsBdqUKltnFQjMmfYwv275nzMMPHH1+RLbALnSecCtp0iE
	CPbAIKs/mPA6GkT9L0u0TiZjaSDWi+Q4iXKlECsakjrkCfnln/XEUAZSZhXt0D0B
	y02PpyL3WIu2cYDl1+LuVZZyff/XoJD1hWTqLu/yUDnrPPRg0ga6SgCTGig==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj5t91jv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:58 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38ab915dc72so741961eec.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931797; x=1798536597; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aM69Chaeh69c+hJ0lkj3m41EFtUYDDog9UVeXHtP4zk=;
        b=amf8JlunZsCNaRyqLTNNW1XfI1Ui2cFfsXw8DRvEY1bBO3bB5o9lkcMG9nz+OeKvaM
         kEva/SA7IkS1kOWKINkhkye8OrRI9PqVHSiTjruMzLstr1/A+ccjVBzGco0EhjaqzPYi
         4ZlrtkZRKHzTyitXfEhQFtqxTCTHX3vG7ZLIFLYxktFLAfYoVYY9blqB6G7bPVvNwAPI
         gkJW7Nk2VgCpIrPPkb0BL/D/0saTN4u8xMVxxXxBmMBAWUlOwqyRyLqfbwpuORAkHtHV
         ZYL2/TQhZwaWkiC4zwCvgvciLdNVTYlKhOOuqjL++tJYoHduRBSEv9VkdFhUgL7uyCxC
         YUZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931797; x=1798536597;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aM69Chaeh69c+hJ0lkj3m41EFtUYDDog9UVeXHtP4zk=;
        b=atNK0dVjMZc0fWysltfmq6iNQsUrXdZpk5RUKJT9Xx4k/DVDmyXxzgYaHoJjwo4Wc1
         7gqX8ztJzKZeGgwzsDjplKChv6QHkjxni/9ZqzofdZTkr9Z8MB4oI6Saq5I8t9pNfdcG
         pXFRzf7igCzbkFzGmIZMgFBV/t8x1aRkWfE/A6SCUjdf34PRqvJ7VQ4dVVRTHXikzQcl
         ZGpLs+pYgIjwegdvY2iOJ2WN67KLet0Jrr4OL52Tg57UKE+PwgZswr0YEhfBHwOUgK06
         lKPKgSHc3a7h+WtZFI8WfdweG7Meyyb8QSW8BUZ4nvENDBMJwhoVyxZXEtdCA0PcKlVx
         KXoA==
X-Gm-Message-State: AB4q+uHl+0wJeGfwjy4YjEtiqGL68lDKYgOaEfO0MYmDLVp2aF/kOiiA
	CCT3VT5/2PhWAvEVXm7NIv+KXptO20NeIVdNFdPt6nfVeRbKZXPn6lFuxt+u1MI881BPdYEr+Pq
	uwZMO0SQR2vXgxhfcdNvW7nY1xPeBxJr/WbVgEwrPfPr9fMG2cREl+/Ic4NW0Wg/qiCneX69gii
	fB/lVTSwF7qhhobfT1ejbKKA==
X-Gm-Gg: AZFdTZfCKELhmql+zsJI3YFQ6XMR43N3siviCFchOI34SX1533oKJyVZcitnLYQkNju
	3fe1mum7MzbAEcF31ECDuEnzIRvzM91mNm6bGcKUN0vceahiGBA5MnSaHZLI37xI3E8uHinkzM/
	4Jd+ho96Yj0PdWDcolBJ0iWJl/zaF6fwJWW12gfpSavpLocAR4gyPu/HDhD3xiw1L8wjuI/S39m
	h0HctVMrpDhMZbZihzNrUbeRm6mYP02WwD6ne68sFQOqzBTgsu+cDtcXUIHjqLmG+x/q/Wq8krt
	aM3KVhgs3zHr5SkmTT5qrEptavJ6CRo0qjU1TH9//t6eNcsgmNAMD74rbil2WWvDfbhnpgr5Qd4
	hn/YGj6S8lW6/SyQ7KJL890075U2pp6aiFr12M98htf2TDF/mPG0F9UwDNliJYhnZzSlR5TuNwL
	dQ1fe/RtYKXVdNNYE=
X-Received: by 2002:a05:7300:80d6:b0:389:d38e:935 with SMTP id 5a478bee46e88-38b24320f86mr1802366eec.29.1797931797153;
        Tue, 22 Dec 2026 01:29:57 -0800 (PST)
X-Received: by 2002:a05:7300:80d6:b0:389:d38e:935 with SMTP id 5a478bee46e88-38b24320f86mr1802340eec.29.1797931796593;
        Tue, 22 Dec 2026 01:29:56 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.55
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:56 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-python][PATCH 40/56] python3-humanfriendly: Upgrade 10.0 -> 10.1
Date: Tue, 22 Dec 2026 14:58:36 +0530
Message-ID: <20261222092853.1254691-40-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=XewcX455 c=1 sm=1 tr=0 ts=6b2a4316 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=X5pmCr6GCjy7veHUDVMA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: _TiRkoEHdjDEnloR88TKTyjwn7sgqMMF
X-Proofpoint-ORIG-GUID: _TiRkoEHdjDEnloR88TKTyjwn7sgqMMF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX3SfbmbsxcEoG
 iq0bFegVrq4N8nXyiySxAwDS/Ife/m8wZQT7oTqptBsezSgedpcuAtnYox/GcB+Fw9BMgho7G3o
 gvKfcw8xTg2taOXkNjVuhhrrWIH+Iec=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX+krwfi1Lthje
 9clY/BPs7hlDXO3AL0KYKtvCgG68zsQ1Llsvb7oRzH8sd8OrRzbajXWRXO7pO06TAGtf41hLTUC
 9+0A6hxN49RA2aaDPQHeOAji9JwhNbIWT7pM/2ZEpse431TrXiLJgSOTqo/RF+SCL555ESISMTU
 pW1uwkp49JCSibjIfoKMSDjhxWNaEs9/plmIwQYLCYc1QUHV1gZqw6K5pbwcqti+EDIOCidusqi
 C928GS/1nxaTTzhiL3YTl59hU6FWkKR/v8mbXk8g3CwosmjF3E/f40XAZB8z9DmfjM6u0KDv3C0
 0+qYUls3cHhjPtnNLmDR0Q/c141dcjCr6+IPDSohRdGTABoPV4EtsNLaV5fXTl7V+4Vas+xnL5V
 tJYUcYT7zrtUvF3Gt88V531IBZj1XuXKLxDXPGkAQO/OEJw6Gj6SdNI3DXl3QJHFHSJnPyBQweC
 Bp/8gD+nDjymxvrVsAQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 clxscore=1015 malwarescore=0
 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134836
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

- Python 3.13 compatibility: use shlex.quote() instead of the removed
  pipes.quote()
- AutomaticSpinner.__enter__() returns self

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit d2e4fb45fe9c7c1f8018b27322aff6fb6521f8ed)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 ...hon3-humanfriendly_10.0.bb => python3-humanfriendly_10.1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-humanfriendly_10.0.bb => python3-humanfriendly_10.1.bb} (86%)

diff --git a/meta-python/recipes-devtools/python/python3-humanfriendly_10.0.bb b/meta-python/recipes-devtools/python/python3-humanfriendly_10.1.bb
similarity index 86%
rename from meta-python/recipes-devtools/python/python3-humanfriendly_10.0.bb
rename to meta-python/recipes-devtools/python/python3-humanfriendly_10.1.bb
index 184ce28c1a..f5f4166985 100644
--- a/meta-python/recipes-devtools/python/python3-humanfriendly_10.0.bb
+++ b/meta-python/recipes-devtools/python/python3-humanfriendly_10.1.bb
@@ -6,7 +6,7 @@ LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=5d178009f806c2bdd498a19be0013a7a"
 
 PYPI_PACKAGE = "humanfriendly"
 
-SRC_URI[sha256sum] = "6b0b831ce8f15f7300721aa49829fc4e83921a9a301cc7f606be6686a2288ddc"
+SRC_URI[sha256sum] = "d3bb27038cff25c78e64cf09b3cd55bc7016f30f8e255d11022cc5883af17784"
 
 inherit pypi setuptools3
 
-- 
2.55.0

