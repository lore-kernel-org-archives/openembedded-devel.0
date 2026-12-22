Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71285.1797931786245456501
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=gO6Kd7mu;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=SsVSLrDV;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BMmD010083
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ySRtsYVhe/p
	3sC0+JxY3n5lUpfSGxzehTBxanHuJB/E=; b=gO6Kd7mu9B1oGwz6EvjZ3vJyesb
	5l6kZZl/OS9e/uE+PfuwVnML6oxfOYWKHepp8Zp3A6zP0cX0fbQQyM3i+lraM2LK
	xxOmZ1apGOTI+aauu8YrwDN5CMH7z1AdTMGESGZXDgST8LZFEQcT6z98Mv8i/eB3
	iJ2czU/YGrsd+nAG8VKvinNCcu4k3Ykzj7eJ7h54cj9Bopso38ism1VLSbeTJ5Y5
	3J0Y3ly8tMyYYBVhqcp9zkHZD1xmek7o8Za97HN+zWm3smHHySR4oUuXoGXzYRmr
	K/PV/tT59zJhVOSXFCqcMypuIj/u9LavkV6Hghn2GHvTWBV3yM6aoqvwAeg==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq63pkqgu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:45 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5fdc87860so777826c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931785; x=1798536585; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ySRtsYVhe/p3sC0+JxY3n5lUpfSGxzehTBxanHuJB/E=;
        b=SsVSLrDVYY8g7FD6TL8pGYhzCV3VNKsMhJFpqwe1iU8R8T2Aib9dnAppff6gou1Myl
         v2buCKBbPevK26bKRz+zYq7AjIb+BYzNRBGLn0WViOKxo2k2ASPyWM2lYlp3U/wP9RMi
         LHa5m213Cyezp5oC5UZVigcmlonpAuiyVv2wqkOshOrmm86RA+nLFS7JRoxQfG85gZXb
         Uo/btAbfPoc2Zz1LTGkjtBZ1BqbUyN70qjyMHTFCLs7jII78LnvmiFJO7XOJySZ+WPoo
         I2tODgv16W6x+ouBQBylYbSW65aOXjR5IzvY6FPi4tfxKWkgrmhfI/Nl4KiRAaBdtBv7
         UHhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931785; x=1798536585;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ySRtsYVhe/p3sC0+JxY3n5lUpfSGxzehTBxanHuJB/E=;
        b=mVlz0SlYBqo068yuX32hcsNirN1xIpoE/mzzJzk6AY8VT/ge9GsweZ8K0vafBlroHH
         D82oDstBNCPaJ3GSojcPbE9oWq0K55NXG/h/QaD7IDw0p4je9mMXAcXT9CqXvKlFqXVc
         ChZmnFPIQOspbe9QasT4V4BchbBExPCmBOHArkq6mE6elquZWuIMMOgF2MrA6IUR3+1V
         1irp/oBKLncfBli/EdYur19aZkZlbfwD5VlnvZekrj9yw6AcgVGDvz3DSSXQKRYYh2JN
         0VEoQZfcThU3SHZyDnnB5ztg+vj60IC/AHlP0QsZK8qEnnJiFawonDlpGD+YLvfFU/29
         nHwg==
X-Gm-Message-State: AB4q+uFqvyG3HaU52EJrfMMHxgfgDibichm+LQfFRDQ8Fo6MPRYUMMtV
	cHorUZ33o+epE2LpYDukJk8FQIsavUVmiNu9gZmSqbOO14AWXJRTU1o86vb0Kvvj+wqkCMsDtdY
	SeMaK1UdRrBeeilBk2stHLSQk/q4E09t+xL+otmAOuA0pL1S0NVJ9o0+igRjjDWnxDHRloE7hVU
	g1iiHsPcMGcgN51+7vcIQ1vw==
X-Gm-Gg: AZFdTZeckiSZphENKo0FKvFcoWKehMMqjZU/ZQchwKiaU1F0Daf8l9LASCSUNwTO+2j
	ZQ3OzvmGC2x27pHQ0n01P78UVwhuS40wQBxdhoES3KnIA7zDXPL/jdX4p7vMbMyFJ+wL6Vx+299
	iBx6HGNDWbIKvjxZs0P6NRQ2bi1YTK4i6fE1xLeLcnJCFRn6fmf6FS9oa6Jh/EssoMPHkZ6EDwj
	mZuisPxxdYaNAGcVgdIdGM/cY22R8XcSeFxMWtulmn46Wx++5/KeszVmH4GrICQNIggxXIyG+xj
	mw5oouO8Wu6eFVdUnDGtJjVH/1PVWPc7ooTZgNjKE6Le6lP7Yppes+VsuviKhTOX/J5iTRbs/Tg
	LXGtyt7MUnb4uXTsaluPxMA1mFAN+P/xXZHrBhux22FoTfKtCEp/FM/5HAm5cZkcI9oQtXtlGY5
	3MZVnk9nuRSBd8+9M=
X-Received: by 2002:a05:7023:e4b:10b0:1b6:2faf:17bc with SMTP id a92af1059eb24-1c9b6883ca8mr1354507c88.15.1797931785169;
        Tue, 22 Dec 2026 01:29:45 -0800 (PST)
X-Received: by 2002:a05:7023:e4b:10b0:1b6:2faf:17bc with SMTP id a92af1059eb24-1c9b6883ca8mr1354488c88.15.1797931784679;
        Tue, 22 Dec 2026 01:29:44 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.43
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:44 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-networking][PATCH 32/56] memcached: upgrade 1.6.45 -> 1.6.46
Date: Tue, 22 Dec 2026 14:58:28 +0530
Message-ID: <20261222092853.1254691-32-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Su0Fe/O0 c=1 sm=1 tr=0 ts=6b2a4309 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=P548ySWuAAAA:8
 a=EUspDBNiAAAA:8 a=F0tIacXW6LngzlkVQK0A:9 a=vBUdepa8ALXHeOFLBtFW:22
 a=dtHbOJcC6pB8gVwlmWzd:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfXzCZmCg3ZHgUR
 zEf2xWr4Dzrrfi5Ntfi2R85nFUEHef5VAJG/+4U6Tjo7wwZElCjAZq/kQPqfMGDxEu+Iy17nU2K
 3vzWTcQCi+msu5uQLfmtPaKxz72UVn8=
X-Proofpoint-GUID: 3PcSf5VcLWL8mQL4N_AbNsOBXIrQXzOu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfXx+5+tsD5s8cN
 CUGgxOxSoFbFhrrKt0Sn8DESodz+rAcjE33gPPhUYhq6FUmKgadFFpsQvDoDmEKIocpVQCCADEK
 6OxWE1zZfkKPPOIVu9pPTzymRwWWHF1ft9Ks+AMzG6gtrQpZoFiBfs89GAFpDJatLDl9E8NjNGh
 XIdl25fK0cewoEeVHBJhv34bpYgxEDwMbWv6GHkQ66E6wN8+Fbvri+K/PECfP16r+Ojx+1ZYd6U
 qk1wYic6K+JiiGsoj0m2vzrOO5HT5HecNlQvJ9exSOFtbZr80SBNGgqqRw+vnZhS6BpsZMj+hio
 kSpfEBj+Cw1pZLd8xTXnMg2WeREmbPhSALIHfwdRcfLw3qbTin3dVIkR0WLjche9+xRG8d5Gvma
 /Owjaulw2CdiEAGaCUyonNJhIs71YY79b6rj8SAfBxuYPB6XUkEC+dUwqAULeDfqEJrGnNmbArI
 40SScjjI0uCAsib+iSA==
X-Proofpoint-ORIG-GUID: 3PcSf5VcLWL8mQL4N_AbNsOBXIrQXzOu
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
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134828
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Mostly security hardening; upstream rates these as minor, needing
significant control over the client or network, with no RCE:
- proto: incr on an all-space value leaked the old item memory
- proto: close the connection on invalid set lengths
- proto: fix cases where binary keys were not escaped
- core: restrict protocols further when authentication is in use
- tls: restrict session resumption contexts; use the noref peer cert
  method
- crawler: fix accidentally starting multiple crawler threads

New proxy features: a mutator combine step and rctx:tls_peer_ext(nid).

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit b1cac7d213f54c1d3898cee5d7145987e50af164)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../memcached/{memcached_1.6.45.bb => memcached_1.6.46.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-support/memcached/{memcached_1.6.45.bb => memcached_1.6.46.bb} (95%)

diff --git a/meta-networking/recipes-support/memcached/memcached_1.6.45.bb b/meta-networking/recipes-support/memcached/memcached_1.6.46.bb
similarity index 95%
rename from meta-networking/recipes-support/memcached/memcached_1.6.45.bb
rename to meta-networking/recipes-support/memcached/memcached_1.6.46.bb
index 516b97def2..d213185db4 100644
--- a/meta-networking/recipes-support/memcached/memcached_1.6.45.bb
+++ b/meta-networking/recipes-support/memcached/memcached_1.6.46.bb
@@ -20,7 +20,7 @@ RDEPENDS:${PN} += "perl perl-module-posix perl-module-autoloader \
     "
 
 SRC_URI = "http://www.memcached.org/files/${BP}.tar.gz"
-SRC_URI[sha256sum] = "d362c64e6d8d5287153501eabf7c85b4a761432fbf53f5d7b085d0bb1653c1dd"
+SRC_URI[sha256sum] = "a2a91689bfef6b773d7c7d4ddeaf9ceaf6b765e496fe62126db04c5251d0c33e"
 
 CVE_STATUS[CVE-2022-26635] = "disputed: this is a problem of applications using php-memcached inproperly"
 
-- 
2.55.0

