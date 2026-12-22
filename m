Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.71922.1797931779579640959
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=kR9B8cTB;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=JTO2I8wT;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BGGt2023133
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=5tKK039aRxO
	Lquwgkf2LGMVPwlPYvNjvEN6T+8ip8QU=; b=kR9B8cTBa6eKvay4ht4gucejbg1
	WJA19ZboiChjOLfvMYIJfx6FjlI8ORiqp+TYviT7ZJwCZxfLc2n1PSJegWAAn84g
	/agECQPjdistHW2gbQl0ZpnX6junaXayOt6NcDxoEwtVZBAKb5jZkA/jCmgamU6F
	Q9cjHYWug4fONNjPvUuTffUpMtvyKRqjD4H9o3jl0qCUxLEuGGdsvo2cw2RMC7w5
	dwlYThPA/ei4RMGQOhXTi+tRZzCpet0Re7FkPwFNlDOfxxgyCWhxq0GOz32YMRXR
	yKnLt9NOp6vYtTjaHkrCUpJVlkbfsfAMGdFolrw/s39+UJQG6ycgPl6xr2Q==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbvat57y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:38 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-139b62317d0so1638724c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931778; x=1798536578; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5tKK039aRxOLquwgkf2LGMVPwlPYvNjvEN6T+8ip8QU=;
        b=JTO2I8wT8Q4Vp+IWyRHK5Z/P0idH8V59EfKyvDnQooXATK1ZC4giNIHwlzTMU6uXPV
         2eDugew+CIKXuh9EO+O+I/rcsj5EqcHmZOmrfLMHKXlVehONaEsvHeTXABVYevYbQ8XR
         4NNLR5kwZm3ZMXbnCszhhxDaEOpghQbw4boAHvslb5sGLoEUQvaHSb8OwRt+xW2vOLBS
         wmnifPJpPPnvOaBdE9d33+aGhsw6aWnB+I6NIXvQf3pWEQGgJuQ9JeyPDVmS031D60Cp
         QJDgPo0QbBE1OgB/4qFIp00dPpLOJkhza93bI2BLZxsxzCghLAWUpfR705BQ0Lq/nqO+
         PFyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931778; x=1798536578;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5tKK039aRxOLquwgkf2LGMVPwlPYvNjvEN6T+8ip8QU=;
        b=0GG48Xn2r/P7vYHIbrv34VRc1+YncmFu8FWVYWUM9cxBoG514KXicjLxdrs9nd/0sL
         8Ab8m8ViDQa/T6TEvIepidLDzyA8T+FSU4DLul9sQNY21xVEblL6bsvaiwI1AS6gjuE3
         R3KWf3agqt7nb1comHEHFIipZ7G5pwTFIE/61F5F1npjQ4gM+2UfATt5/TSkMtSxPSJ4
         ZSK3FKpIdb4a3JD1n2hAmQCdPVVVgJb/WPcxvQ9rkJyr2d4Rs5y7DP8OCryNeazS2isY
         1D9+Fsp1eUbymWqaRmnE2d2zt+NBfo2re5sv1euMLragGiTZMQ+DwXP+UKd9/k5FW8WJ
         ma8w==
X-Gm-Message-State: AB4q+uHcBXtgS6BMKu6vVC0T8zK6ACY/hB/iif5WqyQOhrw4ObmJAV1K
	xE9abc4Vvc2T6uIzkRPs0eMv0gN9JTrDycQ+JmnSAIIZZgpy7Epn7pAu7JKHERRqy0/UHQI96bv
	iPmdBrzyYc2zQQ8ZZ58UvjZhyFzvlVNvaHsqN4ZyTxmE0thi8YwBvtm9ltZE9WgQ/DsVuiFAr7W
	lf8uKXf7BtRuayS6hnPW27jg==
X-Gm-Gg: AZFdTZf5Dwrd8O3NMnyxG1ujMW6oAj2QP0oZkMOB7kkpcsA4SM4Z3Hpq7B2RPVbTQoO
	TaJQmOaknSS4CzXwt/NKOtIVGNFRUEMpuItJDpTr4LViqzbPKpcd6zpgkMKfEbYdT6E044FbB1E
	lr0p/PjCOM+xaHkxzpVfJRi5NAL5pO1UZsDqoe/1zJPceTPfc70jutZ42UkUqYfhEed4zLxMJGw
	t0bxd/q6jlQjpryNaNXAHCcbtCF71qMSelpzErjS1xz6KpE4vo6+Mbp/ohbVyJVsHgVdYR9W858
	PKYSHkLwH/osOnkRJKOcKgvwl32ZtvjhpwVAvl8hODa9L0Mpf0cD6iSY0ThmMglIqiYM3azrYBc
	nw63Ufjx0OY9hZSyaY6KuT35Tlxhn6A0YODaWmTiapaYcRtJH7oNNYP7Tv4yrHIDpaSpMppsKGv
	8ww29Rsm9itb0g8QI=
X-Received: by 2002:a05:7022:b197:20b0:1c4:c660:e07a with SMTP id a92af1059eb24-1c9b7413ecamr1420057c88.10.1797931777544;
        Tue, 22 Dec 2026 01:29:37 -0800 (PST)
X-Received: by 2002:a05:7022:b197:20b0:1c4:c660:e07a with SMTP id a92af1059eb24-1c9b7413ecamr1420037c88.10.1797931777000;
        Tue, 22 Dec 2026 01:29:37 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.35
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:36 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-networking][PATCH 27/56] xl2tpd: upgrade 1.3.16 -> 1.3.20
Date: Tue, 22 Dec 2026 14:58:23 +0530
Message-ID: <20261222092853.1254691-27-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=NZtzRGD4 c=1 sm=1 tr=0 ts=6b2a4302 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=NEAV23lmAAAA:8
 a=UVmLvBzZAAAA:20 a=EUspDBNiAAAA:8 a=20KFwNOVAAAA:8 a=pGLkceISAAAA:8
 a=yNCL2LyEwOTW4vf-8-oA:9 a=vBUdepa8ALXHeOFLBtFW:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfXwPXzNDnG2lmu
 b4KPGAdq7P8NBUiUvtDQb/WLkMxZ6m2jtr3iKLKDDV/rtrv9Hy9ietH4/NRZrlznNsPEPlWADdB
 jLFmhqZQkLdQe+78s2RQwnw7t5y8OcP3DZ6NpZmqJXVt26oHrv5CzhMZvVx3IPh0T5scDzCm0x/
 fF0rytB+C0leVGjP4lbfbutEV8hwX/e9wDxZg2TMytiIMGMAm6WT3SbtPH+dPSYNgOHSPfDH0OK
 jcU1LdLqZgBLSXv/b+yCmRTZz6JMIGT1kvScMz7xOr96FzcMZFI3CWe07jXkrguGuQYvzDyyGuX
 eVyAeth9Ja7XsVozvJY0ARIgvEYFU6Iq5ply4NQvvpT6/n3kqL4HDjtlgdJpamHaH0FJe3G3xLc
 Wh8isYuMpZCGlj95OCMTzlYbZ/wXm1cYAEBbq5yZmqo2hw928RQm17wNEA5CseYc4BSNDYSRG3q
 ZEKSfHSNZKg1zyvG4Zg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX39u6tgjpPZax
 9l8rA/vWhf+Lv/PDrtmN1ORFb76qsY+lZPF4RmQQ/1enyAypVPW5x1Fp8nOh/CgRi0FMouHua7k
 4OwYOsAhvzs/+0J9c9J5MWV0yq6mpMk=
X-Proofpoint-GUID: QHUrcPIDow2MwQEqqbkXk5vAzP1gHbNR
X-Proofpoint-ORIG-GUID: QHUrcPIDow2MwQEqqbkXk5vAzP1gHbNR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 spamscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134823
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

- Fix compiling with C23 (control_handle_lac_status prototype)
- Close calls when the underlying pppd terminates, and avoid killing a
  stale pppd pid later
- Fix redial not being rescheduled in some failure cases
- Only force userspace when ipsec saref is enabled
- Fix an unaligned packed struct access warning in control.c
- Add macOS support

Drop 0001-Fix-build-with-GCC-15.patch, upstream fixed the same
prototype in "Fix compiling with C23". Fetch by tag (v${PV}) now; the
tag is annotated, SRCREV is the peeled commit on master.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 84bf1196aac95690997cee267ec430fe44de8f22)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../xl2tpd/0001-Fix-build-with-GCC-15.patch   | 39 -------------------
 .../{xl2tpd_1.3.16.bb => xl2tpd_1.3.20.bb}    |  6 +--
 2 files changed, 2 insertions(+), 43 deletions(-)
 delete mode 100644 meta-networking/recipes-protocols/xl2tpd/xl2tpd/0001-Fix-build-with-GCC-15.patch
 rename meta-networking/recipes-protocols/xl2tpd/{xl2tpd_1.3.16.bb => xl2tpd_1.3.20.bb} (92%)

diff --git a/meta-networking/recipes-protocols/xl2tpd/xl2tpd/0001-Fix-build-with-GCC-15.patch b/meta-networking/recipes-protocols/xl2tpd/xl2tpd/0001-Fix-build-with-GCC-15.patch
deleted file mode 100644
index 2ba927bf0e..0000000000
--- a/meta-networking/recipes-protocols/xl2tpd/xl2tpd/0001-Fix-build-with-GCC-15.patch
+++ /dev/null
@@ -1,39 +0,0 @@
-From 754b0ca247b2d789f9f613f8757b9732494e9489 Mon Sep 17 00:00:00 2001
-From: Yaakov Selkowitz <yselkowi@redhat.com>
-Date: Thu, 6 Mar 2025 21:03:28 -0500
-Subject: [PATCH] Fix build with GCC 15
-
-GCC 15 defaults to C23, in which the interpretation of function
-declarations without parameters changed from unspecified to `void`.  This
-results in `control_handle_lac_status` not being compatible with the
-expected callback function type.  Adding the expected type parameters,
-albeit unused, fixes the compatibility.
-
-Upstream-Status: Submitted [https://github.com/xelerance/xl2tpd/pull/272]
-Signed-off-by: Martin Jansa <martin.jansa@gmail.com>
----
- xl2tpd.c | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/xl2tpd.c b/xl2tpd.c
-index 3195988..0d148e9 100644
---- a/xl2tpd.c
-+++ b/xl2tpd.c
-@@ -74,7 +74,7 @@ static int control_handle_lac_hangup(FILE* resf, char* bufp);
- static int control_handle_lac_disconnect(FILE* resf, char* bufp);
- static int control_handle_lac_add_modify(FILE* resf, char* bufp);
- static int control_handle_lac_remove(FILE* resf, char* bufp);
--static int control_handle_lac_status();
-+static int control_handle_lac_status(FILE*, char*);
- static int control_handle_lns_remove(FILE* resf, char* bufp);
- 
- static struct control_requests_handler control_handlers[] = {
-@@ -1541,7 +1541,7 @@ static int control_handle_lac_remove(FILE* resf, char* bufp){
-     return 1;
- }
- 
--static int control_handle_lac_status(){
-+static int control_handle_lac_status(FILE*, char*){
-     show_status ();
-     return 1;
- }
diff --git a/meta-networking/recipes-protocols/xl2tpd/xl2tpd_1.3.16.bb b/meta-networking/recipes-protocols/xl2tpd/xl2tpd_1.3.20.bb
similarity index 92%
rename from meta-networking/recipes-protocols/xl2tpd/xl2tpd_1.3.16.bb
rename to meta-networking/recipes-protocols/xl2tpd/xl2tpd_1.3.20.bb
index e1638bfa19..4ba643939d 100644
--- a/meta-networking/recipes-protocols/xl2tpd/xl2tpd_1.3.16.bb
+++ b/meta-networking/recipes-protocols/xl2tpd/xl2tpd_1.3.20.bb
@@ -8,10 +8,8 @@ PACKAGE_ARCH = "${MACHINE_ARCH}"
 LICENSE = "GPL-2.0-only"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=b234ee4d69f5fce4486a80fdaf4a4263"
 
-SRC_URI = "git://github.com/xelerance/xl2tpd.git;branch=master;protocol=https \
-    file://0001-Fix-build-with-GCC-15.patch \
-"
-SRCREV = "1ef2a025981223c1e16fc833bef226c86ff8c295"
+SRC_URI = "git://github.com/xelerance/xl2tpd.git;branch=master;protocol=https;tag=v${PV}"
+SRCREV = "07b3063e2b6870fad16366bc8d7c52a6f2a4292f"
 
 UPSTREAM_CHECK_URI = "https://github.com/xelerance/xl2tpd/releases"
 
-- 
2.55.0

