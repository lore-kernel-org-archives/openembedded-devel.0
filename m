Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71262.1797931745037748854
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=CP1QZ87Q;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=BJnIVUcS;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9B4Xg1076108
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=GRdqprw18oQ
	1OW1kKoo880L5kicsDBOqsfxpkSDysLY=; b=CP1QZ87QVvHAG48GDbFPdKn8gMk
	RpazoygUrF4VFq89DlW7wA9BlHs3RgoQDJlP8Q5FcRaa9hwn9KvUKK0RNHTamZ07
	IWBiut+oPxJ22faltQ6A3/yTcg1mehGbm+fHCdgZ1XtpYQjPorq+7Sd08jdCeOqV
	y6y8SG7e0mc7ak/DLjkPQNGf5si4564Xr4poeOKsCeni0csjSb3yNMPgbRDEd33t
	pyT/qJs/V34qhfOxISO4g/hGXiWnL8ll/resx7eFrT9K0rVRlofLgWUSsnzYUqi8
	1kf9yMEjEeAPpA3Kbxr1ME8b9rb1ZvLwr4xFmnC6VsiM2UQf0YNVRDU4mIg==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqa0uamw5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:04 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5f5190fso269824c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931744; x=1798536544; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GRdqprw18oQ1OW1kKoo880L5kicsDBOqsfxpkSDysLY=;
        b=BJnIVUcStkGanwpuF9/r4HOeUOVJ1knxg4eFaFDoHYWT4WK3pQJvHXW9k/K3bVF9X/
         LuFpoRmXwMdDox+RwQgCqDMWI3Yegv4ZvJivW4R7aIHiBdJrjU00ygdEcUhcCTHW5Dpp
         R1ICQFnmuA70V33jZN6KoIJ6d4EaVTtfizG1n+VUJoGUNwbSW5pe/+p563TbCObbzx6u
         Xw4MRWpqcTArlr+J48+vzwD1v0WKV1JfzwdixSTFjsnaEDdur/3tacqUp8+R+31x5NOI
         XUHuVCZ0RZt/zNWMrnm00vJDEzPDB2LfI9Y9XQWVbMjONw+Csvd1SSp1l8gyfTWuyHe2
         D5wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931744; x=1798536544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GRdqprw18oQ1OW1kKoo880L5kicsDBOqsfxpkSDysLY=;
        b=BlJIl+sE1+3qYPqHtJtv6kgtZsykrvAK2O0Cn2T0ndZFVwIOFrW4Mgv7J6zLQpfW7d
         E7pwgBkJAlh6XufVh5HwvtdUrU5X+KUZObtSPyPATaChq05eZqskbY4j0i+SwRoDgsDV
         bpYCSOUu/cukow7PnWTRcKRVjZdKqTNqALIsWCzR3UQe5BAvN5T8OjTUz/NxbGd6vLu0
         nDoSzffGEMepdEWqSKTD6yc9usKySqcDGh6IlwI/wf/sZLMgguj06xRydB1cfm13F7PY
         CZukzYuStRccZw7fkQXF90x/uhIUcjphOwkfi9+N6OZvl5Q1lB0N9x/GU9IlPR1QFPq3
         MSMQ==
X-Gm-Message-State: AB4q+uHuxUHahu2b8tMXJi+WDPcPoXtLkw8yZutLQ8dmYyw4rRWNh8oI
	xpmhzmhcRA2EjZKDNT+GtVloM+m4/S6ok6VLBQ5qVMwq2xgXR6JyKeq8CMrMACXgawZdWmY4Jt0
	zSFvcFL4x6hF8ndblxLWlOuBWI9mdebZYyHtyduNVJ/NZuX3mqYEwiyPVbbCpyAEQ3yOw3DRdLo
	0kVKwI+YtpRIoYdd0+hS/4Hg==
X-Gm-Gg: AZFdTZeBo9y9hBnBjCJ0a83WT9D8O8/99ZhqKGawJqqV97YcsSexCIZRpgs3PT7474P
	CoChwdKI7JATBJebVJK6GD0wfFpgXP+JpggdBHZSbiRsC9uzJtVVCKkM8e117wYghOTTdwvvcvs
	SrehFFCFnikfIaLwqvjC40gS2tzXJIfTJdm5GIX9JNYFCmGrAwz08GSKtI/tifZiT8+8hPRvUrX
	I+RVxR6eSExJYgXbKvurpKrIWGpnwk4VYJlVsn+AqabfKL0LWvthjVL0qBCPAlWVwDmuVC5AUCR
	Z608mC2pyR7TcClKmaIvAZKzgQTVpKK7r8/k5bWmuBvTwxlAvYoFfyjhI4SuV258hOujC602Yh+
	dyQGqbcdQxPMNlGj0CnOAPWaiMpLQ2Tw5eArlKv5laj7UR+WgcHJCNitzdqn8akux8FBerF75SQ
	hU+R0CxrPgnuLGlwE=
X-Received: by 2002:a05:701a:cc1c:20b0:1c4:8f0c:c553 with SMTP id a92af1059eb24-1c9b6886090mr1257797c88.16.1797931743891;
        Tue, 22 Dec 2026 01:29:03 -0800 (PST)
X-Received: by 2002:a05:701a:cc1c:20b0:1c4:8f0c:c553 with SMTP id a92af1059eb24-1c9b6886090mr1257782c88.16.1797931743334;
        Tue, 22 Dec 2026 01:29:03 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.02
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:03 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 05/56] gcr3: Fix LICENSE
Date: Tue, 22 Dec 2026 14:58:01 +0530
Message-ID: <20261222092853.1254691-5-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: oJj5atDowyN4iz3MhQ0Np5-1UVWPSX5v
X-Authority-Analysis: v=2.4 cv=XNil2ghE c=1 sm=1 tr=0 ts=6b2a42e0 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=GHR8O2WEAAAA:20
 a=EUspDBNiAAAA:8 a=ywlA3d-1BQqx03YPj8EA:9 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX12fWUJ/4Tkq3
 dtZ4qVrdklmTO1XbAN0fDdV2rq6sx/eY6ISkqhEAHoBFhx9iY1hZUjqtcRJk0W/TSJmnSoRaBwm
 2lRVYMSY1J/Y9i4CEjaavgeGZzO5dw4=
X-Proofpoint-GUID: oJj5atDowyN4iz3MhQ0Np5-1UVWPSX5v
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX01RwvQWhNOl/
 oU4QWHMHZTa2XlFukp9JeYj/exgmUXs8qmAC27xpoziL5wmdMNCN+dBJmOQ0fAWeYdk1IHyi2kM
 V/WZOGddkOKMoM7pjgd5q+Muc1KxY4881zYfCjbQ54plxVqMM86yepU+0RGMKFyFtBSOo/B/q/j
 lVWzQY4pwib7rvpo3bCxt463x54sOhElU0ADKJvGWXLqro/j0Gg3VuzPukVQ+LWRoVdRrC3+rWD
 sltuHiQKj/skSPaBvbKgOOKrBo1jkx3EsyKXLHEGLAk8CJHIu6x4P5KwvtWMn37g1uDdatSzGBJ
 zrEIf7dm7zzpKsN+ZK+8FJvgFLaBaceep1ZkwVI1ZpS/ou/iZfvbL2mJ6kN7d8LMWV0XOASFP+O
 RiBV6FKDpSUd0NYTVgnhYmRDN0yGgf43+6TGCyH2GkwTVVwJb4ptZs7KL//bhD8cBpS7Yd5ftua
 S27GT7qDXQpfWsPM7Sg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134801
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

gcr is not GPL-2.0-only. COPYING is the LGPL-2.0 text and the sources
are LGPL-2.0-or-later and LGPL-2.1-or-later, with the ssh-agent code
under GPL-2.0-or-later.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 84f9b2baa1976e379e9d1811307203e23b2a120a)
[Anuj: use & and | license operators for wrynose]
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-oe/recipes-gnome/gcr/gcr3_3.41.2.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-gnome/gcr/gcr3_3.41.2.bb b/meta-oe/recipes-gnome/gcr/gcr3_3.41.2.bb
index bb905265ee..1c734e2a85 100644
--- a/meta-oe/recipes-gnome/gcr/gcr3_3.41.2.bb
+++ b/meta-oe/recipes-gnome/gcr/gcr3_3.41.2.bb
@@ -5,7 +5,7 @@ GNOME desktop."
 HOMEPAGE = "https://gitlab.gnome.org/GNOME/gcr"
 BUGTRACKER = "https://gitlab.gnome.org/GNOME/gcr/issues"
 
-LICENSE = "GPL-2.0-only"
+LICENSE = "LGPL-2.0-or-later & LGPL-2.1-or-later & GPL-2.0-or-later"
 LIC_FILES_CHKSUM = "file://COPYING;md5=55ca817ccb7d5b5b66355690e9abc605"
 
 DEPENDS = "p11-kit glib-2.0 libgcrypt gnupg-native \
-- 
2.55.0

