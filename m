Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.71920.1797931770460722294
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=Myix9pB6;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=QhHhV63y;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BK9a610053
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=10ASq+ENa5J
	OFfUB/BF5z0pVfcmxPqxE1kfiCC8YRBA=; b=Myix9pB67Cust2SK7f4h+2ASRr2
	9V9+hZBjbjXGWYosDTJ35HeZrv+5ifMCfluZyyj4I4BFeAB5dKusUlKwnCwGST1/
	sFCrwK8iguux1TfIys03r6q+r0bhsaFq+5RlFul3PaJR1uiR2M/JzRXrSUc8mrmv
	XvD7TDZKP/3mLgo4nVqwNTFuPEk/HubtorM+0A3rKzmarF8hn8O8bEYmO0vCrNbl
	v9gQIN+nbD7eEJ6nFhADfuLRI6rqcArDdUNnc+qh9A6ana8U2t/U7Q5OV/SdKHmy
	GYBLLSsdnepJv7r9L+VIC7TWsVFmHrZJtwzAm7el1wQUHsMWKrkpouFZgxQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj5t91gm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:29 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so1257797eec.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931768; x=1798536568; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=10ASq+ENa5JOFfUB/BF5z0pVfcmxPqxE1kfiCC8YRBA=;
        b=QhHhV63y40OC1UEUvpCMD2UdKk3GXOfttxPI3jYPqdSc1+QTwudjdT92GxDepuT2S4
         L2inv5+qwB8U8UyRfufa0cxMp4b2V3Isbc+8pwW+E5KKYfngFUSKuhNg1IGZcvhT8zzI
         nNWVUY5/g6ZmVQwFBP34q4b0vMwdO1ovUG4Nz+eoGK3vz1ARyUHfAt9ob3kydrVxLN7P
         lStHtz06kihBPL4lX/TUglFuZmgOBTfOJX+rkY+QoLBdm3g/grepaCMzoWI+EDjUCbv+
         pcVc+/TYDsOv9JfzpyUsfg2akOxJNkvC46B5xb8Sra9f07y3JWZslMvc9FZdO4+ubYer
         fgZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931768; x=1798536568;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=10ASq+ENa5JOFfUB/BF5z0pVfcmxPqxE1kfiCC8YRBA=;
        b=Lrs2HHOx81aNt6Ww6S1umX3qMc/Z+Gg9TbN1Pk3vb4cBa5dKNqmQ2nsqVq6tawY+ZN
         Jc+oPuknFPEkXdlfn/AdQsFux6CxC0X6XBdwcsTW6tWO5YenKhyBDA7TjFh1FBkhX3x8
         WI8nUv4+Cgorb4/Sa8A4BpRKTt+GYu2fZAiWkbCMT6YIkR8Nm1ge2AdE9w6lT7+UWIJX
         GyqrWiIgF69HU/u4dw6jzShhC5aRIO8PfpqQdi6bqpPmaQs3h/0B+YMcuCKzr+W7qHOw
         bePpHE6Iqi6OTLnrRrr72wiMg9UFJYRmnP8I/UTJtNu/uwaSj+svWqXQwHq0aYLQ7ejV
         3x2w==
X-Gm-Message-State: AB4q+uFsnT/2g/WN+3UrJASDk94t2a5svtDKRlGw2n/YYiEYfJ7yQ+XX
	gBc2SI9qU4aX+277NN7IJBiMoroJ0/iqK9thXJJ5EkTCEmjj51An8Fifit+JTWMefA/aTyDrRvn
	2ZBo++WU+b2FmiDzxQoexUXQAEAPhqcgTLfM/fhV0aBJblwb+oS7x5kVkdGsTG0TON8qiAWiUES
	L/7MPjPPE2Z4MU928MGlHMQg==
X-Gm-Gg: AZFdTZdc76xp/9WI79OJ3w6XaM8UjaRQoCSkT0sE24fDdx0odfAdYsmSxf5nTeVwNHx
	Z9aEiVPvmWOcBvP9AfTQPXD2NocFChScCXm77ruKxwwv+K7WIcP4D/+vwTsoiVdzknJUiYXd25c
	Ka8zrhgv1qtG0ng7ZhzcQN7UKb85eGUXt/RxZz4VrKGSE8zYMx/vly+HS3wxWm1ULL7FqYPRcCP
	DFwlbYRDjC24ZtIW4+sIAaRvqO+UT//QDE0fEI7WFvxuvgoAfqB6z9aWXQOZkuIK4BbYXfw39Mp
	yW5DVpmijjAoSAM+Cqxydbwe03f8zGOhIzJU+n90QW0yJjxyFM3S1964ZoHTLAVcmxmuEjrKlgz
	8nwX5kEKMD0ZjQBlEJOycJ8u0LrjGETfLBypskIDsyaBQdIkcve0LQyh1BN2ZvX1ILGqpMw2J8I
	2s3Vo3mVPImayXPr4=
X-Received: by 2002:a05:701a:cc4b:20b0:1b3:bae1:f5f3 with SMTP id a92af1059eb24-1c9b75feff6mr1281216c88.6.1797931768464;
        Tue, 22 Dec 2026 01:29:28 -0800 (PST)
X-Received: by 2002:a05:701a:cc4b:20b0:1b3:bae1:f5f3 with SMTP id a92af1059eb24-1c9b75feff6mr1281200c88.6.1797931767868;
        Tue, 22 Dec 2026 01:29:27 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.26
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:27 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-python][PATCH 21/56] python3-orjson: drop maturin and mypy from RDEPENDS
Date: Tue, 22 Dec 2026 14:58:17 +0530
Message-ID: <20261222092853.1254691-21-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=XewcX455 c=1 sm=1 tr=0 ts=6b2a42f9 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=oUBwwSXXjkSSsEx_VvIA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: A7_GL9KA1xlTc_1bHw0CAH_hAEynYPUD
X-Proofpoint-ORIG-GUID: A7_GL9KA1xlTc_1bHw0CAH_hAEynYPUD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfXwBiIcT7N0kpi
 qvoXVW6dCN1JL5YEauRjfKFJDXy5hc2v4X1lnOUnzQsEriBd8MZM+FPbKq5HAGd1Bg/eSfCIIau
 rb210tNQuFPNs14HZ39gu8XV78FVSZc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfXyOUem53HgGex
 OfZEXEnaUI7SINyBINVfN0cSpLEX6K58UPGYW9EyJ65SIZWILqUyfpEAy8qRapbBLgnKfNzTiR/
 Rv+j9Kb3zgXWJ9BSDyInyDZKT4DaH6E8dwWawJnQRu8wjSkIdR3ldVLC8gnoYiJxAp+Ap6FhfRW
 0ChpHr66BO7+2co1+jGPdSvyI/6ryJlGckdP+95/aNt1BeYSvCt6Pq4at+JGTTaClB7FZyhq6G3
 0GFK/mhG9FmiHUTGrQ44NqHcMxpDOz3wkRm4hPEdjEY+17XX5sykkf8xcXJ2pZmxVqd2ZSgLuQE
 anTsYNVb38iNpy2ZPb08e29uTiVKsCDHU/afXXraX9MLiqdFi6MSuufBB7ICeV+FUzavLrsUx0Q
 i1RaCYa0AUmgywioqxC1YgGJs/8QyrQGV94hZR9QxEeiSD7k6A6nfb0iEPUHO/V2b8tRT4i1Y1Q
 YJCPibNUKt8Jb9IRTaQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 clxscore=1015 malwarescore=0
 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134817
Content-Type: text/plain; charset="utf-8"

From: Thomas Roos <roosesweb@gmail.com>

orjson has no runtime dependencies (its PyPI metadata lists none).
maturin is the build backend and is already in DEPENDS as
python3-maturin-native; mypy is only used by the upstream type checks.
As runtime dependencies they pull rust, cargo, gcc, g++ and binutils
into every image that has orjson: about 630 MB on a Home Assistant
image for raspberrypi-armv8, most of a 4 GB rootfs slot.

AI-Generated: Claude Code, Claude Opus 5.5
Signed-off-by: Thomas Roos <thomas@roosesweb.de>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit b55a0afd8d24177fa9ce561534cfc23fcf014e3f)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-python/recipes-devtools/python/python3-orjson_3.11.8.bb | 2 --
 1 file changed, 2 deletions(-)

diff --git a/meta-python/recipes-devtools/python/python3-orjson_3.11.8.bb b/meta-python/recipes-devtools/python/python3-orjson_3.11.8.bb
index 22a0205af3..c1bcfbaf92 100644
--- a/meta-python/recipes-devtools/python/python3-orjson_3.11.8.bb
+++ b/meta-python/recipes-devtools/python/python3-orjson_3.11.8.bb
@@ -18,8 +18,6 @@ SRC_URI += " \
 "
 DEPENDS = "python3-maturin-native"
 
-RDEPENDS:${PN} += "python3-maturin python3-mypy"
-
 do_compile:prepend() {
     sed -i "/panic = \"abort\"/d" ${S}/Cargo.toml
 }
-- 
2.55.0

