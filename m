Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5864.1796107471467807716
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:44:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=kUNjehsp;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=FdEjbdwG;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12Kx332580276
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:44:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=qgnTTkpY5As
	xMojdY/LBiL4EUjha+7QFpLFwRCOzZkY=; b=kUNjehspTfUkYP9iEzpLhxJiJYC
	CJRfMcSN42ZWWgDmnoj0YYZS0KNS19gh3UFeQsXqiqVrT3EkInfgNhPrbe2tEYuq
	OW1FfEKP0ia5XVfSFd/Ut6BAMmgot0LMr5AuU3vWm6YhcLgw/+3ZmkP5mAHL6At3
	8y3w9ED6tQhN8/PlFZyElAM7m1x9zol2JYXLYAoJErb+PthBUTeYhuGYKY4285Y9
	Oab/OG9roIeLBqsKJekKrc2YDtfPUS0qtZ4FcKMPR3dvIYt7T8MRLF3g09VkY6Ka
	03lDFCkZR9vPCZ8RnqMOP5J6sqiXQNeuQISp2vMiPLGQKgFYGiSM00Gpz2Q==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3k0u5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:30 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-16bc6f3fdb1so8000118c88.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107469; x=1796712269; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qgnTTkpY5AsxMojdY/LBiL4EUjha+7QFpLFwRCOzZkY=;
        b=FdEjbdwGn6b0oh2qxm/by7ZnqQfOwwb6RrAVWkhb1gOQEiKVOOBzhf0/BG+ZZwaduS
         f3F0cWk5zvn8Zrzv3P+ABjBY8JWe4XQRVNrqlmmCy4PjJdEBKu5vr+D3aLpKm1WwTdFb
         67jPmcF8u0p2m+hTRmOs0lnLsXfOmyBbL9019m1ZH+9ZDbBNk8qVvx7mCAacFY27KVzz
         0wfxOUpX3/KWHqVCqOr0qZDfjzes7DrFGzuS6oHs45DMV5RxXxuuDNs551S0I0+Jw63S
         8aF3LFA9aamgAhbi6XBJ41KPNm1wlunirW0kZ6PCK/3u6R9YeMXTvPbOfsmLXC3FvaKh
         9z5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107469; x=1796712269;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=qgnTTkpY5AsxMojdY/LBiL4EUjha+7QFpLFwRCOzZkY=;
        b=VXcNXJeUyUwUkcqoPUrYAuYNx5hxAuN/P5T41KXI+X4bSNFuuO9O65fZBMq4C4Ncme
         LtLMQAgS4pV5UUtfGZFQIlUNPE9BCUc7mVWRgOIOwEyNrXJ3Ymso7ei70lTFxFm29vZO
         3xXxQaep6pj2UeP4KSr03MXstrqEF/IgOfZSCgnvxqBt1lVI6j+FUuTcObfVe2aySUdZ
         sa5plXqzHHJMzCcc1t5Ay8CO3ZqrMZB0rpMgTPj+czvIjq7DAtxS2m536wmBM/ce0NjK
         GIrwY3azlklcx1KV4byJFazpMZvxhgSJ6KN1QJYjuQua5cJPsJRgAt6+yr3kfB8dWCaX
         KD8A==
X-Gm-Message-State: APuU4Z8H0ATEDRlfSSbu6kxeTFi09tVxS8wytZWeuRdipJh+meouqa5x
	9+zuEBjfBe0z2aMQJKPrNGQR3wW7OpZpFy+pe4eFi4H5MopMEnKi8S/8rj7RiNPVKaSql1szyWF
	eUnChgSaC+dePJtucfOlct9sSPWZBt6awR0+I1ISHSONLTXuMzpkBPWCHVrxxEMdQMHMVz5Ka30
	W1My9eJ1UrZ/oxb2Bb1h4qYg==
X-Gm-Gg: AZFdTZf0rFFW+dDIrzRcH2JZFWPTvbuvmOch3Kxp1+MBh0zjZndpRjRGHknztC38eOo
	/fRtP0KLWoj196JgWh6RQpAPG12yaSRsHUckbWm8q+haqX6Bckgb9TW2+Txg/0dCKnG4AHfB5fd
	8E2Ugq8QSO+GM4Hnf8PHQFlwzGNkE7grSITRE3KYMEiden4lFo1zCldWrae16cyB5UyHqZ5B/R/
	hcYlXQooo8zHJJs4Oe0FzhyV7wO9LDJSwNwQWyQ7L6vLEBH8B5QXKdqj+CRu2VZam0jqbVkz8M+
	SddSXadYlBMaNWonW+CQ28AQ60KfmHTvDMeO88JgFrfdwVfx3mytYKOv7QwGaLY0RkOsGW1mv+w
	NDwVGDVo/7bKxVIUVaay/G6UkK8nBf+q1MTUkGpTFMV0rVdpCCxMItqudHEpGJC1H5woNstlmm+
	I4cH2e
X-Received: by 2002:a05:7022:3f0d:b0:16c:3408:760b with SMTP id a92af1059eb24-1b5568dabf1mr34960058c88.32.1796107468980;
        Mon, 30 Nov 2026 22:44:28 -0800 (PST)
X-Received: by 2002:a05:7022:3f0d:b0:16c:3408:760b with SMTP id a92af1059eb24-1b5568dabf1mr34960035c88.32.1796107468267;
        Mon, 30 Nov 2026 22:44:28 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.44.26
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:44:27 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 11/45] ttf-sazanami: Set RPROVIDES on the font packages
Date: Tue,  1 Dec 2026 12:13:27 +0530
Message-ID: <20261201064402.3934788-11-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
References: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: JF7COX7K5jFzAE6k9JYgtfwz3C9kyUJY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX8/ZO4o4ZJ2jh
 5IVUtw/hbiTY+Y2032RRqlH3JZso1vTXf9ZoYQ5QGO8GfxyVAdlX6qjAoVdBjZcFnwqWNtNPdo8
 ZrQoJ8f8Mmy4VNFUs6MuRT7Op+09Ue0KUzXvlYxI3Vz9xizU57r5hmEsdFrvW/Cw7AyssO/nBNe
 kOv+rm11ufvu//5+Ww/ZzeYY9uIgyxC/61jr32flTu+0Apj9Lu2PYeovt2oP5d7Tcc9ONXufb2V
 o3R/EPOYnYbjo9jhk2JUyRsPZBhQotFWLCILZUql50bFOr5FoQYRKkSzQ0b/2L0ExIK4xxXcf5a
 rGbSPNSarrisWnv+QMTFQuWdhpzd2nqauU8mK/g7Lwiiw0u9dwYQt97LAPcOa9D1mnv1mfl05JN
 fEBooPyXP9Lniuas9wOWPTSL0auS2fbdWycwS2eIJ5oLDtbqj0YGwrPDw7sSO8Yhn4p55l8vMBX
 6d4DcvhKkvzGp8ZDoZw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX+O5wNoSCn1BE
 ldDHj1NVUf2CTH7mywj9TlJ30QChQpxUWA9dWCDRWXY5NZclSCOCgMX6t+FcaQ4UpXTN2ovaGgO
 yuBrT8syoF9V9bzkx+GMd6iNprnIkd4=
X-Proofpoint-GUID: JF7COX7K5jFzAE6k9JYgtfwz3C9kyUJY
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0e6cce cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=dnEwNotGAAAA:8
 a=vTr9H3xdAAAA:8 a=EUspDBNiAAAA:8 a=VtUDf3dNF8U2LMiUlEUA:9 a=QRzjZtwMIBQA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010026
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133705
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

${PN} is not in PACKAGES, so RPROVIDES:${PN} had no effect.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 70fd9a914961861a3bbf47e259a70caa32b10354)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-oe/recipes-graphics/ttf-fonts/ttf-sazanami_20040629.bb | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/meta-oe/recipes-graphics/ttf-fonts/ttf-sazanami_20040629.bb b/meta-oe/recipes-graphics/ttf-fonts/ttf-sazanami_20040629.bb
index e14a85b92c..96c27d9eaf 100644
--- a/meta-oe/recipes-graphics/ttf-fonts/ttf-sazanami_20040629.bb
+++ b/meta-oe/recipes-graphics/ttf-fonts/ttf-sazanami_20040629.bb
@@ -7,7 +7,8 @@ HOMEPAGE = "http://sourceforge.jp/projects/efont/"
 LICENSE = "PD"
 LIC_FILES_CHKSUM = "file://README;md5=97d739900be6e852830f55aa3c07d4a0"
 
-RPROVIDES:${PN} = "virtual-japanese-font"
+RPROVIDES:ttf-sazanami-gothic = "virtual-japanese-font"
+RPROVIDES:ttf-sazanami-mincho = "virtual-japanese-font"
 
 SRC_URI = "https://src.fedoraproject.org/repo/pkgs/sazanami-fonts/sazanami-20040629.tar.bz2/ceef10579a75c92483171f3bd7f77df2/sazanami-20040629.tar.bz2"
 S = "${UNPACKDIR}/sazanami-20040629"
-- 
2.55.0

