Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5881.1796107524779920637
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:45:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=C6esySY4;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=FBdAcaP7;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B157PrF3936092
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:45:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=BT2tEhchTw9
	MYNyNe985IoXcM6NstN5EJYvmdehUqzE=; b=C6esySY4dxYrz5L8o/bNlovF1jo
	Mcw1JLMwNlMqUUqEKPWJfGDq+B4nmzZfoz7La5FQbn6kKvhkm2D7odV2H5e0UKje
	6Jj4EPzw/nq6Ye7UwfxEpXIkGDeLQWiQ8HYwZIAhpvFjG3uxxVghO4tXuMuepZTp
	aFalSR+KPxg5i6Op7TFFOS6oEOmBJ3hFP2jOkTsaeYGdZ2Q121etCNWVeNd42rLS
	u2wkGGxc2o+02KX48pGIS88VCCFkmfKwaofU+2B5XUA3ziF7H6TLi66jfHN4Y19B
	QciwOMBH7rO6HBTPfgKyuuYv8dzCk3VeNH3QBIDvpbQhcb/Cyld5jXxpZLg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth0bh9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:45:24 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-375bac6bd21so10864669eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:45:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107524; x=1796712324; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BT2tEhchTw9MYNyNe985IoXcM6NstN5EJYvmdehUqzE=;
        b=FBdAcaP7VGlahhyAUwGdx3KeUhp+qshmnc5A71xoiq8oCSXvo6qB80ABp7okQjHQXp
         GSUrJmasE2isPPkR3Kmus33EeBI7C3OD1awkV9KVnMcCwMEgXQ+CsFHUPif/K8bTyvKZ
         A5wmy84Y2ofzDMeCdipOP5fDK5lcXXiSXUFmohk3Yok397T6QwRTWEqu3PpKYaqI79AD
         3cV0GfAETPgCrAUOrwUi6pPLJANfPCs70qNDvjePTdZ36nA21SeYMp7pntRgLBRuXAqW
         aEMeJeoXfe9g488io1f9SAWOzfM2GdLwOE3oii/nraYdRgMwxSQO1lO+U1leBnX5714i
         DyvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107524; x=1796712324;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BT2tEhchTw9MYNyNe985IoXcM6NstN5EJYvmdehUqzE=;
        b=WwcUl+nYhqRmKHMAsIuL7BETWByVt+McrwVwxv8nAfAdG4/MqnD6UaYrnJh3jo7R9F
         v6R69srvJ+hPuHke7DSOsj1xKzw1MdFWrmYtx4QWX0d9EMbEJE8pXW+M2FVH0sqwDgVC
         ooO9Aq8sV1D56p9smc5WUxD285I7vvYSCD9YfdzAMY65jCFHChDTtsKWwgx90lti0SRg
         c4Do6cmEsXeVmdR+jEOHSBqNXnoaGaVoa3GaNUTdXSi9iObiRXbFuGOf3IXjMHbddDmW
         Gex20VDnseq+JCvqYcqI/fa6ReiuyPgCC0NZTQ/I0Hgu1Jb2/y7ncnPMII2zT9njObJp
         XYpQ==
X-Gm-Message-State: APuU4Z/l7VmXVzviE5tGIMf2Pfl3HX4lWDMNegwJP7dqq90t09CozUMb
	rPdiZ1En75rebskR9Hypci1aTWQRrxm5QNvxI4yJkjidu8/N8ebT8KjxAraDQbT0gOkRAH9W1Vo
	rdPWBnn4gegxSu7OCx0sqK6ReIvkSzT8lr+1Y1BH4NY/l5xQ4XdauWMROncFYQufCNugzP9ysYq
	mifH8LU5AosJCEDhsO1b7z7g==
X-Gm-Gg: AZFdTZcaU/Mr9Ljo7NQfxF8Bb1sCrKNohSHMPUvYPk4kL5fvpKifKdFMg53XgBWVoFp
	AjXcMsvlvD2f4fBoqRGoid8SkLsK0UkIitr2y5yVbZ9clSqgQIdF8UwYcEtGbVl5BjpLoI3C0Nv
	yXiAVtpzGWgHMBrDOI/tdyDykawlSo69xDiIt2Q1nOLF+J8v18aZSuxkSXEA6kBbmjx17dZItAR
	KEMDnc/6reldLjMDsFmL5s0nu0KFU1ruvkW9XWoBqv0I/0nX0qVCEsB2ZnZZKbycH2KfdMpv7nE
	clMA5rTowcdMj63jFA1TsCb49R5PPpH4eTBv5m2ivRm5LmltxwRxltwYsK8yHTbpwBx1wBhSsdc
	L0Z1yrCEdPZt/f7gvqWeyyvhWVslsSqQc8SbIKyWB2EW9nnIfc9MtCmYKV+wOgSweXAGKOr9Ujg
	ChYxRk
X-Received: by 2002:a05:7300:1911:b0:386:ea18:7868 with SMTP id 5a478bee46e88-386ea187930mr20517530eec.2.1796107523574;
        Mon, 30 Nov 2026 22:45:23 -0800 (PST)
X-Received: by 2002:a05:7300:1911:b0:386:ea18:7868 with SMTP id 5a478bee46e88-386ea187930mr20517499eec.2.1796107523018;
        Mon, 30 Nov 2026 22:45:23 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.45.21
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:45:22 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-gnome][PATCH 44/45] libchamplain: Fetch from gitlab.gnome.org
Date: Tue,  1 Dec 2026 12:14:00 +0530
Message-ID: <20261201064402.3934788-44-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
References: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: COF49j7ZucYZIvPZOrPJZEMSF1zwyGgE
X-Proofpoint-GUID: COF49j7ZucYZIvPZOrPJZEMSF1zwyGgE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfXyDSsuTwl73OY
 Wgs6quAG+jQaSmZDiGqq9YcceKPST0ID5Jg+Stp7GEle5BPBiAuYwNNW9CsOXFKlxz2rrt1KS19
 gJ6lI2lqlrmWdmN7cibc7MYzbPP0+CI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX9tcS28TE0+ao
 GxxRbKGD7KmRsTr2hTjHKy5VM2i1OZdQOYLgCTlcuUiJzIB4D4gaLU/g+1w1d2x0IzaheBCsNVG
 Lmf0Tu4bien9QI+L4oK1qmS5nb/iYpzMbI7YpltM1riOsdD6wtiE5LUAo15PpRqFNp6+uwm/8+8
 lkvZvg94khqd04LPuDfiGXupIeZIKW2T3+qw2kUqvAobLyX9v9BPf3eMG8P5mQItf/rnSxF5wzP
 wbsGIIBmhXoC28pXlpYVhd4CE+4MeHZCgQxDGTWz1VrG432OgXdm8XI/FT/1iXDL8iUOssvPJ7+
 uCqG+IovW1cUtCDouBZdBxzOuFXfm4zVXPyOFr7KumMrM1V93+AYW1NlOkOjDWZV8a2BbNgh/Bl
 KrBRSYxjPfOWqkF2kPoAZwR3QuG8E9wzOBiO3in6v6IsPjBGzoRQVKp6EaJ3OMVRwOVkKfz1Z8z
 adnC3IfyfniMsUblMKg==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0e6d04 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17 a=aiIX5UjjAAAA:8
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=NEAV23lmAAAA:8 a=GHR8O2WEAAAA:20 a=eFumalrLQdbMXpP40xwA:9
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010026
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:45:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133738
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

The github.com/gnome/libchamplain mirror is gone. Fetch the same tag and
SRCREV from the GNOME GitLab project, which is upstream, and anchor the
upstream check on plain version tags so it ignores the old
LIBCHAMPLAIN_x_y_z tags.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit c59853bb61b9459da43b12cc554b7221e5135b6d)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-gnome/recipes-gnome/libchamplain/libchamplain_0.12.21.bb | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/meta-gnome/recipes-gnome/libchamplain/libchamplain_0.12.21.bb b/meta-gnome/recipes-gnome/libchamplain/libchamplain_0.12.21.bb
index af2e31a04d..00c7609174 100644
--- a/meta-gnome/recipes-gnome/libchamplain/libchamplain_0.12.21.bb
+++ b/meta-gnome/recipes-gnome/libchamplain/libchamplain_0.12.21.bb
@@ -8,7 +8,9 @@ inherit features_check gobject-introspection meson pkgconfig vala
 REQUIRED_DISTRO_FEATURES = "opengl"
 
 SRCREV = "941560af497148588783db991e8135f52a82574d"
-SRC_URI = "git://github.com/gnome/libchamplain.git;branch=master;protocol=https;tag=${PV}"
+SRC_URI = "git://gitlab.gnome.org/GNOME/libchamplain.git;branch=master;protocol=https;tag=${PV}"
+
+UPSTREAM_CHECK_GITTAGREGEX = "^(?P<pver>\d+(\.\d+)+)$"
 
 # Compilation fails on 32-bit targets, due to GTimeVal usage, which assumes that
 # time_t is always long, which is not always the case. 
-- 
2.55.0

