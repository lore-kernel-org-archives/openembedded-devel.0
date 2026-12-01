Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5858.1796107453257084099
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:44:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=ZakKjZxv;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=A1c/yP0K;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L2CV4080588
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:44:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=bUpunEtXHGAlptgRqgcXYMyWVZMiD32L9SM
	IA78W2wU=; b=ZakKjZxvno6l3Lar4o/SPQBRh7ebIuDwgdbLTksbCqDp1i/INuB
	3/NncOwPCdabzoetmwvgKZyCXt2qY6uP/JhrDITVbAi85cLXjib6oDCiaBLSlgeW
	ujeSvk9CrKotaHDQYSsdJT9D3mGRkTs3GyNlqxblOQS83L4qlbrGTH3vmQMdPI5m
	R9yBEbCYwUOxuuZpZpu0VQeONMpusDBef34COybBcioNcnWetzhM7N9FCgVGfABj
	vnnzjD43dqyZ5+s3IEdDM43s1JzfiR83kvsLSj6xrMj88iD10YCAELLjX8Qy1Qex
	ygEJLt3Y8CLb2honQjRVtyyNWLhe3j/aWbQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793mfpq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:11 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-383ec96a7deso13286693eec.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:44:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107451; x=1796712251; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bUpunEtXHGAlptgRqgcXYMyWVZMiD32L9SMIA78W2wU=;
        b=A1c/yP0KL/uOpGSwrc5fvZ6zTDhzBB8s0HLvge+vRaaP1PI10XOqiFUDZ0X4LOAraX
         5cBTW6uDgMBPagooUkj22W2hsCaLL8Hxl73Y6y5Kyht3RG1OTAVLOYjf8WqwryKJ6aJ4
         Qkh4njzvXg7GhLBHyuZoMdlZKjJxpuNmATCYddRJBp+ScJuCutScbIvZiJ6fYPzlPNA2
         ZLANmoVF+fU2KOsmavJWB54fojm0Kn8dbPNJ/6EQ5puiiNcGwCochNq3Xo7XrBqIL5Lt
         HV3VhVnvftKhSR6sMUOvTW+SMNfyL1JF+Gy2e1fgDWXhAxD1OWlZWULJ9lqwZ8dpV4u0
         jMnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107451; x=1796712251;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bUpunEtXHGAlptgRqgcXYMyWVZMiD32L9SMIA78W2wU=;
        b=PMIORavu2x5LME2DkG+emscYTFUvJyUL2ImIgqSqZkYu9qfV7SpwfIQhyW0eefdP6I
         541N/sySJQHZPAP6iAjwCySIBi0+XnY7b64/hTzvhRvtRdyx94n9bKnPW1ZFBz64XZap
         KAU4SBILLe3tv0cw1sALE8wX6cbkX1ExjgWGT+YXT131Glpw5/XiCLl2Zgg/+4vZsmvA
         lFU1167dhA+hZwWR5PCqszecW6B9+TPhPigPkrCSc1vdkfVubVC3mnktVPISy7aJbM63
         9nhwgQmpdGwX6Tk8EN0Ua9fMfq48KO/aIIQjr6URc0aUr4/Fg0A9unDHV5sAre1OH2Ck
         bPAA==
X-Gm-Message-State: APuU4Z/DRulAQJGBKNUvngnfPrIL0v/gnpQJ0hRoRSgSX9QQWqNsXhoH
	mh8bukcr3IuIYUWxnROqwPkXISe8nN0N3dcXPhWIzfKSq8ORJ91RwZ9f949K+f/F5s+GtRAPWGT
	b0B/FdO5L0nhGmMKgDbuFUA/oVzhJUHjZvpAXQuAjVy0RU+qcQzKzlrnqG8oGx2/VK3T8r+KOJ0
	k6kKA6KvH4gfmDi8/0lVwPHA==
X-Gm-Gg: AZFdTZdyWYWpPIYAnU9WZZuixdTPJoYmwlOJxYgvIUYwYDdB31377faQVDbHDnkeglq
	xlEE68/6jYeb4hbSX1OpWrXYzuVA+qOKmY5PorhYL6Nlb9GqU0elMVlSOUxzBm50DG3+52P/mKa
	YAhURvVQ6lCS3uACc9JKu8k217dXZEqpcgs2ck5T4tnd8DAq+8epUUejsLnbFAdkhl05ukw7ho8
	51CYuzkf3wGAy0n2UJuFwIQN4ZKhxtwc7DUwrL67C+lSk41ujURaIAbGP9qvryTasTHozPa+Etl
	oWh7XiCZgYRx7/NadyuXLvetVwMbbmLFcg8kYMheFlyWyhtaL9bpJrQVdLDQ8YbadSNJM3hYwJz
	2RGiqZOLlXhU21st86Uzj080ZP1VtI5CIXyhFvECENUZwbmPDAYc3PhHdr9AP2gU2knUmuVAitu
	TSQLkG
X-Received: by 2002:a05:7301:6405:b0:381:a3bb:f945 with SMTP id 5a478bee46e88-38570254ec3mr39083201eec.22.1796107450672;
        Mon, 30 Nov 2026 22:44:10 -0800 (PST)
X-Received: by 2002:a05:7301:6405:b0:381:a3bb:f945 with SMTP id 5a478bee46e88-38570254ec3mr39083173eec.22.1796107449881;
        Mon, 30 Nov 2026 22:44:09 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.44.08
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:44:09 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-networking][PATCH 01/45] proftpd: upgrade 1.3.9d -> 1.3.9e
Date: Tue,  1 Dec 2026 12:13:17 +0530
Message-ID: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX9KwsZay5vPtL
 m97tptganhPtlwI1Uj/9m3nrVWQTHK1b/Q+aVO87B6sRexqCr3f2EET5I6hCuirNZ4X/YK5K7sy
 C5qHbg446+S+c29RjTzR7Xs3OSIvfOs=
X-Proofpoint-ORIG-GUID: VhPQbT1WlGTlJVmE9sM2AgHxmz0jpusp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX6BT27SpY9nKj
 nVWTPkXGwNKGdyIfycNSREScwJodRwS7XCvynwXdoJNptfk5dTVEdNGpL+X0x3hvKZdZoAysO4r
 Ht3bza4S7mH3LT2IaCpxWVwMc6ohJRUtp+YjxY2LJIql1Mbp+RLF9iADXYjh/6opphN9Q6rQjkQ
 Rz4rUgF7On9Rk8qVCYayPyKxp26sd3gF7+gbeYYHdgbRJEI8hJjXZbjC+HLA8rVQ2OzNR/n1RJw
 2yBiYkla1pgHrlEKLH02jo0AQqEZnkr/vOCVdkP1utB1ZzRqbCucLdpoCYflm0VYusPXjqQUKD0
 xSZBg9/u6PeSn+7Nr/izY8U33tIejxTqmiGVJlLpZWoQKjsbWkZ5uzGyXtPWoGf0ztv2NUAmEQt
 ljC/BKwynnA2cYC6LqskmQJNOCQ4GJW1U3nEnCbj9MxYgxpyXtujHnioggGuO+plUK1pVZd5nj4
 JEtZOHe4qH8ZkDtvUdQ==
X-Proofpoint-GUID: VhPQbT1WlGTlJVmE9sM2AgHxmz0jpusp
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0e6cbb cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=u_SgSZvrAAAA:20
 a=xHmGWb7dAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=NEAV23lmAAAA:8
 a=WzTshOWFS3KWmR35uCwA:9 a=6Ab_bkdmUrQuMsNx7PHu:22 a=dUxtNc5KqGcdvnm1qQk7:22
 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010026
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133695
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://github.com/proftpd/proftpd/blob/v1.3.9e/NEWS

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 412e5ad57594e15e1e2b679e71983c77ea453a16)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../proftpd/{proftpd_1.3.9d.bb => proftpd_1.3.9e.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-daemons/proftpd/{proftpd_1.3.9d.bb => proftpd_1.3.9e.bb} (99%)

diff --git a/meta-networking/recipes-daemons/proftpd/proftpd_1.3.9d.bb b/meta-networking/recipes-daemons/proftpd/proftpd_1.3.9e.bb
similarity index 99%
rename from meta-networking/recipes-daemons/proftpd/proftpd_1.3.9d.bb
rename to meta-networking/recipes-daemons/proftpd/proftpd_1.3.9e.bb
index 8172ba3018..4df4b93bd8 100644
--- a/meta-networking/recipes-daemons/proftpd/proftpd_1.3.9d.bb
+++ b/meta-networking/recipes-daemons/proftpd/proftpd_1.3.9e.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "http://www.proftpd.org"
 LICENSE = "GPL-2.0-or-later"
 LIC_FILES_CHKSUM = "file://COPYING;md5=fb0d1484d11915fa88a6a7702f1dc184"
 
-SRCREV = "f59f248e26bdfa514443e42bf72a145641df635d"
+SRCREV = "fc3f908a0d07fa3b17fbe1e3054b7520806bc75a"
 BRANCH = "1.3.9"
 
 SRC_URI = "git://github.com/proftpd/proftpd.git;branch=${BRANCH};protocol=https;tag=v${PV} \
-- 
2.55.0

