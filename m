Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5189.1796802495370571247
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 08 Dec 2026 23:48:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=KmXfKN+3;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=iZEOnWdT;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: pengfei.zhang@oss.qualcomm.com)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aFFj1011770
	for <openembedded-devel@lists.openembedded.org>; Wed, 9 Dec 2026 07:48:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=3hNGuhDIpaxHxvDfhUKL9d+mWwQ7bIjPDre
	+B8UTEY8=; b=KmXfKN+3d2xMssydHC9YipUcU7KtUT1LOO5rAeRfo/R7DkqSeCO
	LAJdxSyfRMdJtvzC0NHkcS1gv/1migMdLVyd6V31e+lDfo2cTICH+rakXDQ5wyvq
	x4Yr9O/lvzyYMbLTaEM9tSvyjACNnzC+MTWQh5RQ9eYpAVXxGcInb/v40h6iSA2k
	hyLz9yuuTpjRNvuQAXXA1OzbwRuYokZlDhRhnTNZ3DyI7GVsNlrgnztEz/p9gCnN
	BF7px0aaNGDsgSquiKmOspNLT/F1a5IY85uJVL8+8beLUE7KX2jUuonDZa8EKpn4
	trbZzGwgIJBTGK2ayYBw8hqFajJbSe3s6xw==
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeresa9fp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 07:48:14 +0000 (GMT)
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-862a5ad18d0so750425a34.3
        for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 23:48:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796802494; x=1797407294; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3hNGuhDIpaxHxvDfhUKL9d+mWwQ7bIjPDre+B8UTEY8=;
        b=iZEOnWdTYGNh2vOSgVnSallu3ru3EljmGJE45qesjQHkRbVRDbeZnijf1RLldulAYF
         6JHTSPWdAjAdFQLYXNsOUyM+w/Mf1MKknrmrufTVRgdnWVMW8sw3p/d1E7+au91ay43S
         xoxgAgSriV8gYB0OXvHIKGhfVwjgFpryIK9x9xxqoezx9mGvlBMCn5civlui0rBubzjg
         raZRwuiebmUOZqHQXGtrSr8own1opfPpOsTZUkCsqAoA5fr/hCPsa7o5k/mwo1jDbI2g
         4SwZklRa/Be0V891Mr8LuQtIm7ERBSMOqzQotZRu0wVjBTmWryFORd/76AgQ7ymSBg6O
         XAmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802494; x=1797407294;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3hNGuhDIpaxHxvDfhUKL9d+mWwQ7bIjPDre+B8UTEY8=;
        b=h/yt0QTSTNR39b73bwOmgWn7Fm7DsonnD+06g8pvN3SoeqT+wmfogRchi4+5By5CAK
         ad+gZkwlCo6JGm1TjHD5a2lGXp/H7NlKW6ArZfvVh31wuxwZrunCFA3dCuGTIjY665RY
         nQ9pu5zKzivS31nzgwV76n2xeSd8FWvNyW/3rL+DQTMgXGIE+wDfJSgG5Fub1yehOsWD
         Me0CZ/XUsI32eDVz/gp7W9W4xAMHVAwOSPZp+ScYPSlC2VEBZZqxqXLfY4pPrs5dQxZP
         zbVerHTjr9pzhBlfH/LI0Tvp4RllBgB3jstW2J3eWaNn0ug+rd6SafjWR3JushP9t3Pf
         4oPg==
X-Gm-Message-State: APuU4Z+rbEVQDI6SH/t4ejNdCqieq036eQPZGeOKbRtKWw7Xwsxob9C4
	7TIZLNyn2tEetinuUR0I0gixKOZZbW+M4lwQj9HEYKv/K1qX+nQPQXwGFKAemN6PxGBoFPHTV7z
	yPPHvQJ/PCphSkrCBtGxJb4E73OTlSoyzjcPvdnXwF04UW5i9RF7Td4sQLrjInoZmuRuLHvjt/H
	Pza2u1GbffLnUmwNKn
X-Gm-Gg: AZFdTZelGEwtTC0Nh7qkMNk3n/Cl3OyNfNtc1MpPtxwwOJIcBzca8+SzbeOod90sety
	anOK7muSbg4GFV6fRsEMmed0QTzxeswuVoGzDwPaEI6f6+6fkBcwHmO4nr4cN95cAiztk1gBnJa
	RumKRkVbkfkJexMoEyelfF0S1zQS/u0FGvsnT6x2x1H0XJ58lbB+EX6oOXCna9dEGV5PDnIGgtl
	P/B8DQNLdbtsrlXGfbhuGp/b2L7DGn3AScfk2cKr1kuErxPd1xFPHgnFyUaUIGJ+xa4dpUVwvVH
	Rn9AamtUR0I4o8hetZNKpvTue2kbxPPxfjj17RainnMsXBhxkIhpf5migs5+xH8bH+THY634CXC
	IOfCOxHbuCvel2Z5LfonOXjYH+PuSdL45fe27Hex7Lg8TGOO4aLwOsfk/YdDDJ0AyT9EnQzUscl
	jg16KQwrKpWQK7gBLggcfyec9Fyhk=
X-Received: by 2002:a05:6830:2b0e:b0:822:27d6:c28a with SMTP id 46e09a7af769-8643c076f5amr1559211a34.4.1796802493886;
        Tue, 08 Dec 2026 23:48:13 -0800 (PST)
X-Received: by 2002:a05:6830:2b0e:b0:822:27d6:c28a with SMTP id 46e09a7af769-8643c076f5amr1559198a34.4.1796802493442;
        Tue, 08 Dec 2026 23:48:13 -0800 (PST)
Received: from hu-penzhan-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d936f4csm1654229a34.6.2026.12.08.23.48.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:48:13 -0800 (PST)
From: Pengfei Zhang <pengfei.zhang@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: qli_sdc_iot_wlan_host_oss.external@qti.qualcomm.com,
        pengfei.zhang@oss.qualcomm.com
Subject: [meta-oe v2] hostapd: enable OCV, 802.11r, and 802.11u support
Date: Tue,  8 Dec 2026 23:48:12 -0800
Message-Id: <20261209074812.3965909-1-pengfei.zhang@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNyBTYWx0ZWRfX8tG2AiFSNLG7
 hY3FyFzd4Z+HQ3NuaniYG9OTyJfSqadwl7cZCkr8IO+Sj2keoy3pI9ps7ZnQ+OcQ0q+El6DVTzV
 P/Q2KmLTqznwGasTEUQbDem9Rq4Y3Ds=
X-Proofpoint-ORIG-GUID: DJz11UFnXOUfegOJMFGN6FUK1lddZs3o
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b1907be cx=c_pps
 a=7uPEO8VhqeOX8vTJ3z8K6Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=4Jva51SusYcUFvcTvu8A:9 a=EXS-LbY8YePsIyqnH6vw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNyBTYWx0ZWRfX50MGvbPlGOdi
 6asUxBxXWpz2UQ89r9uJnn677i8witfdV/5x7r4HkfO5gfZ8Mh16i23RoUvOg28WBKUat1/xjRz
 F1ZJB4WSTtHw79bAQwDz8dOpE4ho/+2oW+7u1pZNkKqiLgFFjtUV16aswxc5iowKiX5wDLC7OsW
 8K8opy/vsyGdahg1p9yOm8b3Wpt+z3Zy7rXYEFzC8sEAq6dLYqJkZNv6H5pg5SWVS7G/Bz8sqCM
 Sw0fRzb6fkdasepq0tEDGgHF4UHPdlhmM5kLb+z1r88JdrIpA55giirTKTSEhrGX1MOH9w5u+mU
 I5ZHI/sueQKzoNdJ+94NBBZs/BvsWSyYgTtNFanfA5kfen99hABpSOCrFxVaKFE08sM4LpMgfRT
 72zCz+WFAqJAy665MeZPVVaFfqmPuELJur/u+wMmWJE8RMwTIa6deazDla+DRNKnA/RTP0et9Y7
 Ra5Nb3Y4fb92G4OkJMw==
X-Proofpoint-GUID: DJz11UFnXOUfegOJMFGN6FUK1lddZs3o
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090027
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 08:49:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134255
Content-Type: text/plain; charset="utf-8"

This patch enables the following build-time options in defconfig, all
of which have no runtime impact unless configured:
Operating Channel Validation (OCV)
Fast BSS Transition (IEEE 802.11r)
Interworking support (IEEE 802.11u)

AI-Generated: Uses Codex
Signed-off-by: Pengfei Zhang <pengfei.zhang@oss.qualcomm.com>
---
Changes in v2:
- Drop CONFIG_IEEE80211AX since CONFIG_IEEE80211BE enables it automatically.
---
 meta-oe/recipes-connectivity/hostapd/hostapd/defconfig | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/meta-oe/recipes-connectivity/hostapd/hostapd/defconfig b/meta-oe/recipes-connectivity/hostapd/hostapd/defconfig
index b8745024d9..73ca7397f6 100644
--- a/meta-oe/recipes-connectivity/hostapd/hostapd/defconfig
+++ b/meta-oe/recipes-connectivity/hostapd/hostapd/defconfig
@@ -46,6 +46,9 @@ CONFIG_IAPP=y
 # WPA2/IEEE 802.11i RSN pre-authentication
 CONFIG_RSN_PREAUTH=y
 
+# Support Operating Channel Validation
+CONFIG_OCV=y
+
 # PeerKey handshake for Station to Station Link (IEEE 802.11e DLS)
 CONFIG_PEERKEY=y
 
@@ -130,7 +133,7 @@ CONFIG_RADIUS_SERVER=y
 CONFIG_IPV6=y
 
 # IEEE Std 802.11r-2008 (Fast BSS Transition)
-#CONFIG_IEEE80211R=y
+CONFIG_IEEE80211R=y
 
 # Use the hostapd's IEEE 802.11 authentication (ACL), but without
 # the IEEE 802.11 Management capability (e.g., madwifi or FreeBSD/net80211)
@@ -157,6 +160,11 @@ CONFIG_SAE_PK=y
 # code is not needed.
 #CONFIG_NO_STDOUT_DEBUG=y
 
+# Interworking (IEEE 802.11u)
+# This can be used to enable functionality to improve interworking with
+# external networks.
+CONFIG_INTERWORKING=y
+
 # Automatic Channel Selection
 # This will allow hostapd to pick the channel automatically when channel is set
 # to "acs_survey" or "0". Eventually, other ACS algorithms can be added in
-- 
2.34.1

