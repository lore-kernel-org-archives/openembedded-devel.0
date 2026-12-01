Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5859.1796107454900160237
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:44:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=O8JKbv+4;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=K4rG56HO;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L3kO4080702
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:44:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=kebDC/LUcb3
	cz819NOVSRgAZp4CuYrYlupJchs6I33Y=; b=O8JKbv+4uHh+URrs4uJHYMez1Ao
	/UnWrGy92tXoa9CE3C4nDFyyKWWOoW3T1hrqCv/S70vRSXoU/x7xk6gursj150yK
	/cUM9iiaQVomOu3HR/kF8CxMKW0Y2kbjkeNtbR0yCrdh+B+SNahkMWaBs3as9h6e
	+BBx308+TfyuYr9n6pALIIvKXDCw4RDOMjvuabJKb0haJb5p0CAqpyXINFQw2J6e
	3cGAJnU2vBj3kL4+uzKUSA5snOA/VQ/JPdhuiecI5IVr9pH01L9ruM7KPkWCSy5U
	hd/8fteInBut/WlbNEy1s5PYKCXC/jhf8oePtTarGWTUAm22ZavDzOpeokQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793mfpv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:13 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33713e5e6daso16956160eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:44:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107453; x=1796712253; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kebDC/LUcb3cz819NOVSRgAZp4CuYrYlupJchs6I33Y=;
        b=K4rG56HOGxm0fgOL1PMW5aD1XC76jQLpjdMYm2rEZIpyT83Smo3YeFqwzys78vxNs9
         okIHGcaABf88j3eNo2eFmmOr8p2QAcZcdwDz4n/SxlW8AkLQOKxdrJH9PpNAg9oPHf2A
         VvQrZZq4E9LJoYrcDvmQaT5AmsR+cW9WudRYL2q222Ko94Yt4riv5VZmeWWMeJW43b0p
         oAkCnSNq3uGT0s66fY3/TJcmW3ZsRezFxGz9Q8HjozRkOId1q3PwZt7vhRjDhRuqnBYk
         W8K2IEuohHxuwk/gT+YQmdJHbmWJuVIcU5ZXuYfLu6JSfLB837Gc9szb3TnH150nEo3o
         tcvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107453; x=1796712253;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kebDC/LUcb3cz819NOVSRgAZp4CuYrYlupJchs6I33Y=;
        b=jAC3miQS3htGc0HGigkgcBfUyL1zh/+hNDqT3JxYfrgXZB/DrDCHpFl8OGu5bxvKG5
         GkF9lzrpXBJwG4Oo79uNJJeg93j+TiGKC8MisqII3g6pfS/l4SBOHS6qlUfwOhsUwcKk
         u1L/7fCa0CbsVgmTTNgBlfYctSeSywYf7JSc4GNgfPaWKyXlo70zrMjZ7QmqtsXJaPzw
         fvak6afLHi34vff1O5+IB28PzC2tuxSJm//nAk3Ya/IO8+paCaJOCI8H6lt7nXJAyE1k
         m8YQKlEZgBRHupuWI56blJ6ZwUcP8HMcQ3mJmuu59V+8v2hhpBsZwO2FzULfcIFnnOwX
         WiZg==
X-Gm-Message-State: APuU4Z9ZD/9bbVAZfgpgSru905Nk8PDZ6FJNq06ZInhvSNcdxFjWpZo6
	VFHlW67NY1qxmNzFrtTaq3OBbmuNIaPnbaNxGA6vIFZPwpl4AxF+6caIW4JKNql9ojyuu2qvOhh
	LK66xxFpJ2vgzk795DmdCEilVdbCHXvTJwBtS5TdHvQolhLVeFkehCRuKZ/D+57JJd2EP11FPN5
	nLAn1SCEY5saQDdw1xBML3iQ==
X-Gm-Gg: AZFdTZcdo+flUs9GuaYWG6QQRlCC2x7krM9ygxGoSq1GYIl+1pIw1/AEWFmqmL8CJCT
	x+dqT4pPPWz1giYvTZyN+GoTJyUuyYQOP7kJ9XesdlErLjGELnwzhBOhIDRfTns8/5b+q0LyDG+
	h9VxMCG3gcNXELGHtG7wNJs4chNJCgreIzrdq/+c4PF+AtcaRx+pq9FYuLjwJGo8qqeYcykJkpn
	PDEXdNX0USNKoYM4eSXDEc453QSg835qeiHyVxC8jRq13ySYz3zr/vXSCYmjFofgAnm88b8ZtwC
	cB1nUjtkGGcWfiW/AYsxrsmn9vyoMtrr+7VW1B3r/a7kZ/f0UYYu/8xUS2SfbSdUEiVmyIipp6g
	hnq2oSKgYSrEhAVA9cDz5qzzeyZkauKKVw8DfiW0dv3DazQxuKOfb6HZIcvun/TFo8p5uH++dpK
	nEqGRP
X-Received: by 2002:a05:693c:41c3:20b0:387:cb1:2214 with SMTP id 5a478bee46e88-3870cb12290mr5600026eec.22.1796107452421;
        Mon, 30 Nov 2026 22:44:12 -0800 (PST)
X-Received: by 2002:a05:693c:41c3:20b0:387:cb1:2214 with SMTP id 5a478bee46e88-3870cb12290mr5600002eec.22.1796107451752;
        Mon, 30 Nov 2026 22:44:11 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.44.10
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:44:11 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 02/45] power-profiles-daemon: Fix configure without systemd
Date: Tue,  1 Dec 2026 12:13:18 +0530
Message-ID: <20261201064402.3934788-2-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
References: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX/eGPughWbWUg
 MrWNX4x3KxmVTnUlmgjrsbBiMb19g1vOwhy93ehB4bswG2lrj+jgSIuvt8yIJXI6e3S/ZNs2VzQ
 pBKM2XMiGDjZegvsmo3NDpnWR1kMKaQ=
X-Proofpoint-ORIG-GUID: 6chStdmnPmpBlhhsJcqNfhQImycf3uC0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX9H0QcwWePTf0
 4RgGBqFhGqaiukEUMBBRbYE17z81a/k/R61/Ssq6wWcCIpXDaTIHcHE0fPGbuHU51lEOId2pOsm
 kJPG79FPMi4HQIekMVMi7umWvXouP3xdr97oPrdjZ26igWibKKMWXyS91c9AtVMcutC6JiclGQR
 zBu/HB94qYR5TTlqVhocxe6MBycbAKYBHz02zSyT+DR3zDqe2KKaLS/9oYOpaf1EUs/qsADXMDO
 Xo1JvkhGxV/LUbuULdO0PUAdOM4D1PaNjVDLasB2i/mCOArElPzL4ZoRHYqjpUCiHy4xy7iFyzc
 RWjEHdp1trE/qtTWRRTW/Jo+SVCyx6j5XwFyW67J5KnGW1DAtjEfYzIbZowLN6qATUq1OAGZbX1
 KDgYsVh8aA9HC3jDP46/jq2s4FOAdfRVcoun4WMfr1k0e12eZNlNDrlDF9+cX2avRZsIfGg1yXw
 U16iCLMZHtzj8U2AURw==
X-Proofpoint-GUID: 6chStdmnPmpBlhhsJcqNfhQImycf3uC0
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0e6cbd cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=e5mUnYsNAAAA:8 a=JAGShznNFpkm1VfSbsgA:9 a=PxkB5W3o20Ba91AHUih5:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010026
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133696
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

The systemdsystemunitdir option defaults to auto, which makes meson look
up systemd.pc. That only worked because systemd ends up in the sysroot
through other dependencies, and it fails on sysvinit distros:

  meson.build:36:18: ERROR: Dependency "systemd" not found

Pass the unit directory explicitly. The unit is installed unconditionally
and systemd.bbclass removes it again on distros without systemd.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 6f74c160b1a3dfcc5d68754b9ee00173d89463ac)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-oe/recipes-support/upower/power-profiles-daemon_0.30.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-support/upower/power-profiles-daemon_0.30.bb b/meta-oe/recipes-support/upower/power-profiles-daemon_0.30.bb
index f9f7e86990..5750ee33ee 100644
--- a/meta-oe/recipes-support/upower/power-profiles-daemon_0.30.bb
+++ b/meta-oe/recipes-support/upower/power-profiles-daemon_0.30.bb
@@ -14,7 +14,7 @@ inherit meson pkgconfig systemd features_check
 
 REQUIRED_DISTRO_FEATURES = "polkit"
 
-EXTRA_OEMESON = "-Dtests=false"
+EXTRA_OEMESON = "-Dtests=false -Dsystemdsystemunitdir=${systemd_system_unitdir}"
 
 SRCREV = "5b4994c8a91290481bef87a5bae95391d0ec677f"
 SRC_URI = "git://gitlab.freedesktop.org/upower/power-profiles-daemon;branch=main;protocol=https"
-- 
2.55.0

