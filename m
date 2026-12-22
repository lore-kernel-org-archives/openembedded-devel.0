Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71288.1797931791559749027
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=QvaQqj9m;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=Wb/Lknfp;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9C40l2794304
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=eyJeRi1K2K/
	99jLfdPeZMoZKaGeAQNuhPLe5+c96ev0=; b=QvaQqj9myi8gQ8bMg0ftIy0PYcL
	CoaTVdykpgNwcH7UmItKNFbu08aqgBV4nQswI/W62gNzswLWDl3tFSWafzI04pvF
	aS9t7P9pMi5KimS3XVZXtMJmzGBGOOYOiZ8kr9w7Emi3A6/y4emFEqfZkP1p1FxX
	5oB3vApC3S5V5RDo+Y8PmbObDW+nEMp0SKVmxHTyqyEkQ2R5ELzOhEWjxOJI8e6H
	q6fo4fzpsZ7pdFWM7gHpe0PmgoQUgvEJv3jZHTDP5frKuYHoRYooFcBnAIgmi9Fr
	egvGLSEbSrWOE3xwb2Uoo31/2O3eTWaa2hQg/ZOeZwEZYMHTh8mf9hD3NJg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqaw6jbbt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:50 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38ab915dc72so741693eec.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931789; x=1798536589; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eyJeRi1K2K/99jLfdPeZMoZKaGeAQNuhPLe5+c96ev0=;
        b=Wb/Lknfp49WzU1aqF3mEF9e9f+HPMqSr86Q60kkDkAYKqweyI3Jpj7yPW+euQK1zWp
         7Mv3JGnq6iWQR7MhM/f+jHQMv9FngCjbThvV3ytLr67tB3JFe1eEo4Oii3PaTVbMCDCu
         o2K8CPONe9AEGik7mFCIhPVXreztb7JeIMLy9SPZksZ1G4iZ54cwmSxik0RVZVhoMMhl
         6fAiQ0hGWj+QEAsfB0A5g/KRq/NlhkNODD8ZiJ1wuCiSeVNk/Jj62r+n/OVX49X6YeOa
         8IEuKjPnGp90xEC+Q7eMjWsDRWNBqQJPfJWJh8/PvcWpMucNPhz33fJlKyxiDDGIjMM9
         YL4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931789; x=1798536589;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=eyJeRi1K2K/99jLfdPeZMoZKaGeAQNuhPLe5+c96ev0=;
        b=oAtAH8qUw4GnGHbLuM5V5UqU6vZzs1oI7yiALI7HjtcuBBh+/WBodXby2o4a0YzEV+
         kqzrIZQMLteOsopPvB3RjTJ2ADm8+BqPHa4G/sxy5+kfa4t+FA0ptUFOPjYyLP4BZHQ0
         jHfXHSsLCgS8PU1v9+E7PhjJxC/ysTUPE4wA4jHkVXx6O90xadeDf4BpOJyPSA4hkuIG
         wqGA3dnu69TOx1q/C7XrVpfnjEqs+F6y3HaB/Jbm61bfnNsKJ+Tf1DtfA4dhiii3CHwj
         2hi/1LkMP1u6YaGfhpFFaGQzaoryfCSKti1C+uzYBzETuK2vTACAFu902AQUsHFzUoMj
         FFiw==
X-Gm-Message-State: AB4q+uE8U28Uf3TY3G5+FgYj9IUMa+DH0PfDGi/Y0QuY1hbWYpOz3Xnq
	rtKG/Gq0m44qqmYfqLcD8T8pzP5ys8JFSAvh6k0aLdivpkY5mwIoFLqvpUp7ir/obmkxMPQ3NY3
	9A/UI7l/c8vy1lgCs/HlSfjv3DKPS6WDTbU4AO7+/Wrgeji3TWUJ9O+ZmVpJhuCaJ2u8u9omio4
	GYb+XQ3W0C3SZH2iDKQa84eQ==
X-Gm-Gg: AZFdTZe1UCawrbc0igll5cqYoWDcA+hmLfZyTzHNetL9M23CNXoIkBEJ70o8JWmjpPT
	MqWXqBE80hiXiiCMYJANfGPqEn8zKyphLLJ0ZIuJ48m5VEQQSK0vA7VEZRHhzLN+yurFnZogzZy
	Bjfihw+9fxuSwf9x8CzfkrXEjlxRDh8h7fVxM0Y16z4JkvzdJw3ycOFfIdt8fVLx8r58UwR6U5L
	0VMSKm/jQmXe6d8hWhKrC7w2WVzLsx+Hb3Gq/Cw7V3gvxlBC3FIFeab35umarjW1BXgQtEBBAkG
	eQpVQAOlvUiHe7dh92SfZxZyIntaF0GJnCB/OcihKoRKw3QEnhQ0UTRM2AvG+mXzhJ9dCEjUzhL
	7eht0uDqfdEk/ALkU6G9541NC67Nhh1nYPeEZ4/heR28e9SlCpt36HU/1fdz0LS87eFwzcFeBJR
	0awjhrcYgat7R4XsA=
X-Received: by 2002:a05:701a:6991:10b0:1bf:6d99:e6f7 with SMTP id a92af1059eb24-1c9b6883ef8mr1374803c88.9.1797931789454;
        Tue, 22 Dec 2026 01:29:49 -0800 (PST)
X-Received: by 2002:a05:701a:6991:10b0:1bf:6d99:e6f7 with SMTP id a92af1059eb24-1c9b6883ef8mr1374782c88.9.1797931788872;
        Tue, 22 Dec 2026 01:29:48 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.47
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:48 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-python][PATCH 35/56] python3-qface: Add missing python3-coloredlogs dependency
Date: Tue, 22 Dec 2026 14:58:31 +0530
Message-ID: <20261222092853.1254691-35-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=SPbXx+vH c=1 sm=1 tr=0 ts=6b2a430e cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=xcENpsKPhYen3h6SjQIA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX1HhZS7zY6pWf
 69I5XHtF2CxK3K4N5q3ffVa90d82d/FFLKBNcSXdqvjpMed2vimTDzP+wcGsfz/3eEfxnohCiuR
 pbDTlJN5i8mXiiDzfs1ogVGukuwoOZQ=
X-Proofpoint-ORIG-GUID: TrOZwBk8cKlyUW8BP0BBGkMPg2UeqY7T
X-Proofpoint-GUID: TrOZwBk8cKlyUW8BP0BBGkMPg2UeqY7T
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX+jpdgzotypaJ
 pf43XU8vW8wOjCQ36jI6FO+DumcY+qcsK2DVRcspEdQNFEKvTChWMHamoi6ybXtSCiY1ifex4/T
 0bt3fuE9XADPpTSdpQ3HNbKmK4dVMBL/2c6/P57/08zKQ7uCB/PR24sLyxk9QELXqr9Aw3QHFPy
 O78AfHq6KtfR5H0A88YQAbSeOFYoQe0RbrbdbX0Vx8YzOkSG58eAdPKXBOcJ7avW0P3KYm3Il9o
 fAn07z21FKKt8dhE+aNcgxnpalvV1YLbNXzxPr4eGenvci6Q0WuhjolPE6WvoKBLcz9zVZURGpv
 RTpTAWJLl8r9xvQwRLbjDfl4tcoDvJXoDBQkoxrORZf0tSSqaN8FGrgcPnd4p1+H4rLz0DQmlpi
 WEgREXgcmzQSZNcBrB/JknEL1aNUY7HZ+l5l1I21dL/ACYWSbIhLLAB/VFps3iQ7+MCuPOi5qxC
 Xr53Pkfv+pg+YdfVsDg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134831
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

The recipe already builds qface 2.0.14: the file name, SRC_URI
checksum, PKG-INFO and qface/__about__.py all agree. The 2.0.11 that
devtool reports comes from meta-qt6, which carries its own
python3-qface_2.0.11.bb (backported in 2024 for qtinterfaceframework)
at a higher layer priority than meta-python, so it wins whenever
meta-qt6 is in the layer stack.

One difference to that copy is a real bug here: coloredlogs is in
install_requires and imported by qface.contrib.logging, but was missing
from DEPS. Add it so this recipe can replace the meta-qt6 copy.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 02d150f0359456eec86bc85dfa487a4928bbb73a)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-python/recipes-devtools/python/python3-qface_2.0.13.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-python/recipes-devtools/python/python3-qface_2.0.13.bb b/meta-python/recipes-devtools/python/python3-qface_2.0.13.bb
index 679c9af629..74867d51b0 100644
--- a/meta-python/recipes-devtools/python/python3-qface_2.0.13.bb
+++ b/meta-python/recipes-devtools/python/python3-qface_2.0.13.bb
@@ -9,6 +9,7 @@ inherit pypi setuptools3
 DEPS = "\
     python3-jinja2 \
     python3-click \
+    python3-coloredlogs \
     python3-pyyaml \
     python3-pytest \
     python3-six \
-- 
2.55.0

