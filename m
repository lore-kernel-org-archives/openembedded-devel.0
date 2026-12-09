Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5290.1796802926931815788
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 08 Dec 2026 23:55:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=aecSNAmj;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=AxiXyeT9;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: pengfei.zhang@oss.qualcomm.com)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B95pEFO2460205
	for <openembedded-devel@lists.openembedded.org>; Wed, 9 Dec 2026 07:31:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=av2YRdR2n91+gvX9DuG2C6ywMa95azstd3a
	lGyoOskM=; b=aecSNAmjX38XItCaFLxivhM0Bx8DYe2tY4m6vLo+lZoYLB0PoEd
	usgAvxTzv3dlkD6kBnDM4i2mSTymRlGz/bo6rj3SXh9CCkqxQWbbkidG8bAN7XtY
	DUnuin1MBHZnqozZay7GYXLn6Dto8av+sAiz39JrU4Huodgdq+iG4Y/gdTIbykiS
	qDgab3FXyipuH0ezZ9xQlBdsgDBgPme24K1st9qI8dphWcTIf7Ki1HGj1A2fIShP
	m1SBpMqhsxMlTD41MOhDhMC6M5Itqu87kSF0+mK/AArbEsY9YAKMkngNows4lKxm
	YO4a8kXE7Yxk0h2RponGCWTY7GpmkOmspvw==
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173raqc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 07:31:39 +0000 (GMT)
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-4aaa152fbecso680347fac.2
        for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 23:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796801499; x=1797406299; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=av2YRdR2n91+gvX9DuG2C6ywMa95azstd3alGyoOskM=;
        b=AxiXyeT9lg4DshdpWCk/EenvEWbGp06lfsSCiX+diU+yj6Z9XnxlRyOM5XztF1qeFl
         Fh4ogHIfdeCzvsKiyXu4oZ6XRjBxDo+K0RcKK/lTB1/KCI3w0PH2AGP9oIqs/8S0lBU5
         vRRJQwMOlRjCSU1R+6Ry6vi4q157i/fK1E30SxPgtA1sM8sWYrXwxUfC5IO/0kbRZ3Yo
         ClXPdwPp05RYOVNvzzjglHrvRemdyLTbel3Due0eF82bPMHpSNkruuSFfx5HE8/pdW1n
         rFZXtEz0BmKAsU1Ji7GyQ34JIRNQB6PG72e9d7xo3mcjRqLVbAGRUDK4cN9encuRcEN4
         zqgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796801499; x=1797406299;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=av2YRdR2n91+gvX9DuG2C6ywMa95azstd3alGyoOskM=;
        b=O2zXYvzDTjpqUt7HRoq2sjaqcAedt8Lnbp3RPDdSPr+Rf92lax4A+efEO5c91PPu+E
         eN6xM4RUD1xlU34FoLDuhgbaBW3lArtc3gHWDxCi3YKX+Orxs7OZXq0K52WDqM5DVote
         fUeS7l/jXSwn8PCkAm/xQzVDA5l59HiEEcDjKp26ZS+XpU/Pw02KpkjBvGXHqkP6aAXn
         OXo3pdqggPjmWlREWLEujW3tNdFAm/2iD5hyol5HjAVarM8/MZ1A89snGFbYCAizKh3c
         DZ3rH/kLhvHtw8ynJytfi49yIY0t/DHteYJPpm+MKRVfEDDDax4oYaUJBkARxZDZ6Vx9
         4btA==
X-Gm-Message-State: AB4q+uGGYA9FqgTelFdWV/EfRbr8YjLeMt1Ny5NtXyBcPbx2yuUKR7z0
	blzmcTDajRwNKWt9i8WWxG/5wlh+ZrTffEnmoahZMuClGS/L1drMo/XHfPTD4jbUcCjeTWY0ibz
	pWqKneHWZfSsNrtWWGmI1TUpdZRLqI0jMQy/CYx0hq52IPb5eu2gxNoSz5+VzrWvtin33Y3bJ8Q
	Sf2VGbEAiCc/ajbSnT
X-Gm-Gg: AZFdTZeQJPXILcBYbpOEMbkUkGIZLnD1tvrBghPE3CLtIoCmLRkNV5wITLs+Ee1e7Vr
	YQVzdp3G6sAjMcNhtyP8CQxHcXRrhnn2t4dysjph24Ra9q/Sraq0Ya4ZCZwvVI0AKxPysdrjusq
	eURAccILegtVjJcrX97ydTA6ii4f7M/VtjwDxqgX6ALJAiaJCTk7K+GluhrT/vIJe/e+VS8Eile
	Ui7mh6iTgQbn5cv5Fi2Wp25vznBJ7ypj+vo+2K+0HU0ExnRLtdXbeaAF9pEeQR1+Zn2ZHHo1LLJ
	cSrUf4YDlRywcYuHqSx5uiaF0WWF9SzRUtKEU5ccR5XD2rMUZbWxnBWAHPRAN89s/V0wnv8a9M1
	z55G45RfqIPtICShigntt/yHp82jsFjjCKrYrmuCv/mcuftTSmeFsoimTAO8nEzLkI1iJtzSdKB
	3QA8MqAx9d/zl7jcvOO219dkfgBawE
X-Received: by 2002:a05:6870:16e1:b0:4ad:9042:bbbd with SMTP id 586e51a60fabf-4f512bdfa35mr1143009fac.21.1796801499288;
        Tue, 08 Dec 2026 23:31:39 -0800 (PST)
X-Received: by 2002:a05:6870:16e1:b0:4ad:9042:bbbd with SMTP id 586e51a60fabf-4f512bdfa35mr1142994fac.21.1796801498881;
        Tue, 08 Dec 2026 23:31:38 -0800 (PST)
Received: from hu-penzhan-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c0f3398fsm1521732fac.10.2026.12.08.23.31.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:31:38 -0800 (PST)
From: Pengfei Zhang <pengfei.zhang@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: qli_sdc_iot_wlan_host_oss.external@qti.qualcomm.com,
        pengfei.zhang@oss.qualcomm.com
Subject: [meta-oe] hostapd: enable OCV, 802.11r, 802.11ax, and 802.11u support
Date: Tue,  8 Dec 2026 23:31:36 -0800
Message-Id: <20261209073136.3957223-1-pengfei.zhang@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
X-Proofpoint-GUID: -swCzDLloDfBwUWmhLXpymwg4zGCFsqm
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b1903db cx=c_pps
 a=zPxD6eHSjdtQ/OcAcrOFGw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=vSRrnI5QkP4ZcP5AEmcA:9 a=y8BKWJGFn5sdPF1Y92-H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNiBTYWx0ZWRfX2TNs895p+aBb
 p2Lu0qaC1M61idezVkWJRNf+t2eMa3qOj0DVwH0SsQNYy4jJJYvQMY4+nyeKzVJCKoEnGgY3YSx
 IvjUQK0yDkIl2V++MsiM6F01rCRGWVg=
X-Proofpoint-ORIG-GUID: -swCzDLloDfBwUWmhLXpymwg4zGCFsqm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNiBTYWx0ZWRfX1A5WJ7frJ8XY
 vN8dwCL0okCmOiNp/ZR8V+pyH08Z3wVgwhn+GrZp04Zx0vGr/eWM45eefpkkjYKIpkhuR95kWje
 oP/TJ7J0kE5JQwSZ5KYgzBqrxcA6+QEwWt8VnZdEQkCL9e8dIF6Tj8R1MtSAYqiJEM2nRRqoIeW
 sBj/v//CKccKf6QlUcZGNDU9vrGqyXd6Oi/Dv0vfEapwXFg9FvQSxeIQO4TmeP64q7HjJOuueFO
 U2mB17aIRX8dT6RpCF3cgXBKdYhlM5Vvs/OugW5sGT2L1dvNd0bKDUBH1xgJ4n1mZC6P0CvPGON
 DeP+CtpaY06xaTtp4Z2T5/7rQ2b3MBisadDxyof0lqT5kCDQdbBkGAnY6nx+rEiv2q7HM1O850j
 JpV2pB+Ym2B0ApetxQNGlLbLPrviFqqABi/u9sJjIkYUy7FHwAoscUmfFmx86+LrWAWwUB+z/u8
 tzRPkrOu1DgJH68KoDA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090026
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 08:50:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134256
Content-Type: text/plain; charset="utf-8"

This patch enables the following build-time options in defconfig, all
of which have no runtime impact unless configured:
Operating Channel Validation (OCV)
Fast BSS Transition (IEEE 802.11r)
High Efficiency support (IEEE 802.11ax)
Interworking support (IEEE 802.11u)

AI-Generated: Uses Codex
Signed-off-by: Pengfei Zhang <pengfei.zhang@oss.qualcomm.com>
---
 .../recipes-connectivity/hostapd/hostapd/defconfig  | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/meta-oe/recipes-connectivity/hostapd/hostapd/defconfig b/meta-oe/recipes-connectivity/hostapd/hostapd/defconfig
index b8745024d9..c9dfc38488 100644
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
@@ -142,6 +145,9 @@ CONFIG_IEEE80211N=y
 # IEEE 802.11ac (Very High Throughput) support
 CONFIG_IEEE80211AC=y
 
+# IEEE 802.11ax HE support
+CONFIG_IEEE80211AX=y
+
 # IEEE 802.11be EHT support
 # CONFIG_IEEE80211AX is mandatory for setting CONFIG_IEEE80211BE.
 CONFIG_IEEE80211BE=y
@@ -157,6 +163,11 @@ CONFIG_SAE_PK=y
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

