Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.71929.1797931785881257857
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=okGVOaSJ;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=AnwGBLF9;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BE9X2023085
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=rDQYoBICqf7
	a3OKcifwkdzeY22dOwkEBrF7s0WZtxO4=; b=okGVOaSJp9kagLmG5vwfiuVMhey
	eMRmTZ2/V5FCOrWnnyqWexrB/pZ3+Uqa/UUE8Kyh8kk5gBGBiJ1uxjHPjQlGWijy
	vS2CrvBv7Y6LqUwFnYydp7ytrM+/QyvNtyVeoA1cjnTx4ZKCo7qPsov9iDbcq7lc
	kEGngCDnuHeP+QVlaCr0YohtdmFt5P/MfWNKCVrfQ241zfTuDZwEVcJ/iKvc7nC+
	YvorHEc34AvDv9+NfJHarG3iwKPRW6ufJ5KLykZqdhTnQo2Pup/RFrJAVFIhTgMf
	uGFYBmPOvS1LF0xUN1iccrxFGsAhONHUE7IabAwgdcTkt+ILAqalmmMo/Eg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbvat58a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:44 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-375bac6bd21so672292eec.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931784; x=1798536584; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rDQYoBICqf7a3OKcifwkdzeY22dOwkEBrF7s0WZtxO4=;
        b=AnwGBLF95OjIMdUOsGQuyVYmGAQ7b5cTDyo7Kg+UAvuOapXpTnfYdd5aOSnbA/8Nyu
         W8Nfn4+i0eZF/gwCbyvX8xwDPgHNEDwc3kQeeA7XiKb3NzZkXer5cyYXRZ3o3v9veIze
         iQZFIlEyM5S64b3xQqVJbmMPGYKkT++WvvgZZ0+yz+Vbf1ptwVH6EVLluK008b0bSZv8
         V4zLAVq1ClAGoSpeoWbFTHF7L5Ovwuu9GoQvt2oMRCn4Y8YPIBZn4v9hhxUBdfAKLf7c
         vWRPzE52jcUDo7ZgBYitCx5bnev1lM4lXUZKvZK2WSrTmpeSLsEu7wrfJ7CMycXXtWn6
         nSLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931784; x=1798536584;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rDQYoBICqf7a3OKcifwkdzeY22dOwkEBrF7s0WZtxO4=;
        b=Wkoc6o1YPMk6SS9upTz47FYU3W9h37aWVwoN1CoDsiwYjtN/v/W4imDzt5GfG2WVtp
         zlxxOb/TzplliobLqSqDcq0qdP0V/DT3J1uEaNm91R258G2Q5ggWx5LG6lwyYp29pEfT
         XZ2cVvzwlOPwdruWQyBUeacChgv0hDUklY8ri8op51CPq1/m9pj1cT/COk2E5rpjU1Db
         TdBYGfRK/8g5btx0Rv8EApRZ9hC0oV4uZHlu829jWDgE71VtDlT7qTNdgS/LbBLvL9m5
         kuA8YtJsfHjLxPt7UEZc/mcnB3tYHzUr1cCgAZAv71kUaWWJEFZ8xu/SkbkIheMCBN/j
         ejzA==
X-Gm-Message-State: AB4q+uG5LPHfkWFCLj1rDaL9t1WxYiAxelqyojtzM1+2jKqkb9okBRPD
	sENGRhjzGXeWRgMFzLB36DaISukrTU/7zPh79Z8n+yI/iAHavVR4rkYhk348r9pzXe4s4cFA9gD
	p5SYpcmGLWDPow+SIfZ5ByxEJ/3ZHvyHvCz1TIqK7xOX+TFk5agSjyq/zPJjhdWvivYfrA1PM8W
	/iSi60cgWjWqDeSPo4mL4XHw==
X-Gm-Gg: AZFdTZeUkJLsio7ZZ6rZ+ZEy+SerKehJSyQtiM1sTdAFwUXXm4RQE/Zsiqak1yQN50d
	PQNClA65uLRCJk3uerq4PX2hdzjQamE3dbqs70KwtM+JkwEh5WqBvfTrIF7jTB+agnnj6SfV/KR
	QPSGBxatdvbI5DwGDH/iOKQsBqcnK7nHvv7NsUGIIf0CiWqisHEhYs84n5hcIuwmFiOYDidoqNg
	211k4qNBMgoMI2+Y9r0DABX7dJMsMdvQMZDXNwXmDMaPUjG0MhGl4h3CgmlGt2/mCiW0wSx0PJV
	abQ6pvc+6dQO4dvKno9da8OazT9uh6Ksu8acctuk7rWTO5zRC94OxWlnjPfD4PFn6dy/Q6xEWFO
	joL4s817+fHK3U5DCd6QtiX4W76rb07iJPs38k8HZeaKrPNDk7S7NuuTap+9DzzdEBnOLB1B/FA
	+2bxSrVeLV+oeT44g=
X-Received: by 2002:a05:7301:4206:b0:386:a75c:4a78 with SMTP id 5a478bee46e88-38ad4b287d2mr3039286eec.15.1797931783813;
        Tue, 22 Dec 2026 01:29:43 -0800 (PST)
X-Received: by 2002:a05:7301:4206:b0:386:a75c:4a78 with SMTP id 5a478bee46e88-38ad4b287d2mr3039264eec.15.1797931783225;
        Tue, 22 Dec 2026 01:29:43 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.42
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:42 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-networking][PATCH 31/56] xl2tpd: upgrade 1.3.20 -> 1.3.21
Date: Tue, 22 Dec 2026 14:58:27 +0530
Message-ID: <20261222092853.1254691-31-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=NZtzRGD4 c=1 sm=1 tr=0 ts=6b2a4308 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=UVmLvBzZAAAA:20
 a=EUspDBNiAAAA:8 a=NEAV23lmAAAA:8 a=NNv8_6t_7fgAYWwfqZoA:9
 a=bBxd6f-gb0O0v-kibOvt:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX2l34HKha1mtb
 2jTOCpFXN9lP0UfIZjH9kRCDE7vsDCYd09WkhWBYy/NAciMGw+gMG1iiO8NIWy+N1uda2OQjbH7
 rLD0GhnlSsYmUYTunr+S/SDVw/1xjwa0SzivlxjMaSmbj06nTkmyCAQURI7Nl9KdpuqOpkl6LXq
 xL71StE0uL5xosXq70IkstguqFIYrQTRta62GCEP4mxTiSGHX8N8ivnCmqbEmoHH78noqgNp/VK
 eeI8hMEBVk7ReVr6nHC/mVTF/1jheLENSbIJBrG9Y1fw8m86lKYEM5mi/j9TUDPWmBCiwCJ6Dsd
 0dsC3MvrEkpvInFSllbSWrgHFg8mOLaadcwUu5JnuTuRQf9O6tnLwFNPHFIHZr8Z5creQfWo6ev
 IHqXnPOAlRnWL0NwZDo75sbIOwf8oR6B+lvitnbamQD+ESJ6dXQISKfIBvKQO6LjWztTuxVJ4Je
 I6IE9eNLDAm+9DmjsEw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX9l9RCP8y/4MX
 sMdUmpjYRt0eaI9GWMwygcZfTRua2RkhqydsJruRmQ5+L+xisfeThBso/GXVxE9PDHdM7SsEV4d
 +we9UszsjScGOyeoNKfqTtNctzWxdh8=
X-Proofpoint-GUID: aqQjQiro_1Fr6BIry5CN-BSO24ecs9zO
X-Proofpoint-ORIG-GUID: aqQjQiro_1Fr6BIry5CN-BSO24ecs9zO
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
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134827
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Security and robustness fixes:
- Fix a potential heap overflow in control_handle_lac_outgoing_call, an
  unbounded strcpy and an IP range scan in file.c, and validate the header
  length in network_thread().
- Fix a use-after-free in child_handler and several NULL dereferences.
- Accept the SCCRQ of a restarted peer over its stale tunnel.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit ff032e82f6f3dd5e7e00503762e55df07ce60f10)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../xl2tpd/{xl2tpd_1.3.20.bb => xl2tpd_1.3.21.bb}               | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-protocols/xl2tpd/{xl2tpd_1.3.20.bb => xl2tpd_1.3.21.bb} (96%)

diff --git a/meta-networking/recipes-protocols/xl2tpd/xl2tpd_1.3.20.bb b/meta-networking/recipes-protocols/xl2tpd/xl2tpd_1.3.21.bb
similarity index 96%
rename from meta-networking/recipes-protocols/xl2tpd/xl2tpd_1.3.20.bb
rename to meta-networking/recipes-protocols/xl2tpd/xl2tpd_1.3.21.bb
index 4ba643939d..070469b334 100644
--- a/meta-networking/recipes-protocols/xl2tpd/xl2tpd_1.3.20.bb
+++ b/meta-networking/recipes-protocols/xl2tpd/xl2tpd_1.3.21.bb
@@ -9,7 +9,7 @@ LICENSE = "GPL-2.0-only"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=b234ee4d69f5fce4486a80fdaf4a4263"
 
 SRC_URI = "git://github.com/xelerance/xl2tpd.git;branch=master;protocol=https;tag=v${PV}"
-SRCREV = "07b3063e2b6870fad16366bc8d7c52a6f2a4292f"
+SRCREV = "47ffe1fc02e63e0db356f829539f8391555636f7"
 
 UPSTREAM_CHECK_URI = "https://github.com/xelerance/xl2tpd/releases"
 
-- 
2.55.0

