Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7212.1796713169773992977
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 22:59:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=SxaOrY4Y;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=NamHr8Fz;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B86B8nV2547959
	for <openembedded-devel@lists.openembedded.org>; Tue, 8 Dec 2026 06:59:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=goLyUTeSICf
	11N/iS613e7s4TKQmcz9qjybe31Co7ZU=; b=SxaOrY4Y42tICrijC/bxlB+igG3
	TTSCXXxvWWRUHeXxTAw2mrQyfzJkjfNKGNKa4ZZzpe4pDrwXDv4q8QFQrustzqie
	8++dmzcms/GCeftWcTWYjw+Rn16i/xZ/ZP7sNhoyD2T1nYFlKoW3Ch7TN+LEVOvg
	Tz33DQ19hoqfPPgFOtfCr6C1VnRijILDd3QdQCgmA9qPT1lV7U6FOU4tavRMT58K
	lYMrPVAGOBF448CZDreUCnWFUy6pWW3cYzjar8T0AYEfjZpfxWwt8Yx6sr1KhPzh
	GqTOZqjvR8AZc33CbB1QoRS28UxOO/AwvsPhhAwSVkAPaXynPV3mW/hqlOg==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j3ae1a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 06:59:28 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1383723dfddso5765969c88.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 22:59:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796713167; x=1797317967; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=goLyUTeSICf11N/iS613e7s4TKQmcz9qjybe31Co7ZU=;
        b=NamHr8FzMWExcOwgUp06SwQwkmjoVADkxibLFg0DUUJZ1QaxD7ZkoA8DMmbCcIz/G+
         TLGILIVa6yyAlbf+0Djj/C+6cz/s8EZ3Dw/mIYeJHbPis2hCx6U0vAT0qlAjw0xpD1LB
         D07Uf7P/bbnQYfGPQHO/cIh6OfEs/+MnurymIK+I8btwRUTJ0iR2FxpDx1aNqpEcSQIg
         30dA21kSRjl/jN0R7KU/EIsYT86luVpI2G3cOEYIM3k4DWI/+NIo0k591X/UYfTJ8vNZ
         ZRjIMktL+a1n3pkcPFIdtNXagFVvhStjp9TEmjnW6dh+kJTm0BF4pfJTJCcO0qnRXcBz
         +Glg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713167; x=1797317967;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=goLyUTeSICf11N/iS613e7s4TKQmcz9qjybe31Co7ZU=;
        b=f1RW32P3/Ez/VL9PIJfvTax5aSwK8c3QDAu1PO8tjSv95bqosXXEUzqsV5f/pYs96y
         xVOinW60Fh/LyEXx2TUiDT56fPOOReGBTAi0L2n5WanSafd/Emww7RW8ICjsRUdIsTVR
         lnkMewhVmC6/7GpZVPIxip1/KsoTqaIQaMc9F1otWRIC00sjSQV2MnkWUXimNvLg3+fy
         PRv3BXtOAlhon6H6+e17AvKsN1rnMC2XNGKQeIsbTXJbZI/budb6STzX3zIzff99Xt0U
         Rg/RUAUuW+xoKEFenJs1aiNWeJwL6NBhN98yECb1aGoY2Ol2GuMn+7QBJDq7qp2+P9qp
         iGWw==
X-Gm-Message-State: APuU4Z+Muy59+k2jg3bkjpNjTpOcGkSPPekpgzGvctW99vFRVIn67NmQ
	JKhXLL82Pv1OLBm71XZqvnleIPat5ZWDP1VY9sH2SGvd3Eu92utvtWb2kYQ5xhevn1qfWDzakUM
	5nqsg4Ni2Wgqmi/tsEUg/55rVP1bXZ1EARrOaoehok8uRAga3ho/FF8Q9JP0RnNdw60Km8TFghI
	SrV2tgza2ruS1HhurB6b/U5w==
X-Gm-Gg: AZFdTZeU9xQY7EhGMoJGrb/GGJYxRZo8PEiqyUM/4IlsaGUjQeDKKWwWxJy/40ufhe7
	xWEw7sEhOgYx0meXj4fGWc8k0CEx5vIrogJ4rx+5jBHNwaXmsemZlzcdZOl5zjtE/nEfN0KW4YI
	YM7ugLxjzfxfzQpHECzrGZ7tnPlDGgExxU30GOYCXwnAyjcqElSrh++2ExiXAp61qgU1LPXp86r
	4XRDfWKzEm7QZcBZ5Wr5sm4avhJe0+FtUJYiUv5lK6pXlIJ467B/MjaIolvwxHNcJ9OxbOaZlcT
	io8p+B/hcE6CeQphhOc1JiIuMAnDBSFRWH1bmRCxBYSBoPKfIv8TLq1K9uA0hLIchJTBFYB+Tsn
	m7HIRiapU6NlMhN/mcXb/SoHCC5VwDoqx8a8LG+WT7A/q6HToZqtnz5fHS8vSH+49UlRX9trsat
	h6bd/q
X-Received: by 2002:a05:701b:220f:b0:1b5:d170:5d51 with SMTP id a92af1059eb24-1b5d710791cmr12070183c88.30.1796713167270;
        Mon, 07 Dec 2026 22:59:27 -0800 (PST)
X-Received: by 2002:a05:701b:220f:b0:1b5:d170:5d51 with SMTP id a92af1059eb24-1b5d710791cmr12070161c88.30.1796713166815;
        Mon, 07 Dec 2026 22:59:26 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d643dbd2sm42483998c88.6.2026.12.07.22.59.25
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:59:26 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [oe][scarthgap][meta-filesystems][PATCH 6/9] owfs: Register systemd services on the server packages
Date: Tue,  8 Dec 2026 12:29:09 +0530
Message-ID: <20261208065913.3464820-6-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208065913.3464820-1-anuj.mittal@oss.qualcomm.com>
References: <20261208065913.3464820-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfXxS6j/LTQuXwS
 1nioeGtWUuDa89Ri8xU3ecEYJ2+XnQt2YaRjAezep2oux9X61hqu93tiPBHSLdV6jwecVOkPW/V
 fdDSnA4wT5qBzrcPJhycpWWcfJ3nHoRMVPVXi8uKgvAfXuf9Iq3AdWGx8xcOKJta0HN5/P+AXAT
 DoUpqc7drFSdQRudAIKSktzZ5u91HcT4AUAUbqCCf9e96kxni+iEINkL3ow/oBaA7i5wM3NZh4Z
 NrT/uOcxEl9viLnKT13wYiLmJKJv5oxmv8AA93bEKZD8EDihh2Xzvl1TZXw9sIV/FC0josLlFZb
 JfEPv4ksfLY6t3NIzwrTXJMePDvS9/yWnkbUql2Dj5H0JT06LaB1WCyNm12ix8+AMpBlGxmUVkN
 Kx3FLg+2LXTf0D7O/pC4mx7IPE8rsGDktBQOEJ0cl3w9/oYT6C8ee1TTTQTNEV+U+ejVdBTA9Cc
 nwtYoeeK7qSb9AoeWlw==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b17aad0 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=R_9PEEl6G6EA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=qZjHeVwXYYo23sjsqIMA:9 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-ORIG-GUID: Ghpnn2TJ9-ZRiFJ0kganiHcG2M9sq_DQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfX/YXrquu0+7YM
 v/65iVuaPPKqD52W23B+InHSE2kq0ULt8VAq/OXKDKh+Rlh5Out/OUeWZrTmy6OqTqoQHoKLWs2
 Hgic1jXUBsJVr1aql6EaCzyLW5/6HNs=
X-Proofpoint-GUID: Ghpnn2TJ9-ZRiFJ0kganiHcG2M9sq_DQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080025
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 06:59:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134217
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

The services were set on ${PN}-owftpd, ${PN}-owhttpd and ${PN}-owserver,
but the packages are named owftpd, owhttpd and owserver, and they were
not in SYSTEMD_PACKAGES either, so only owfs.service was enabled.

Use the real package names and add them to SYSTEMD_PACKAGES. Keep the
anonymous FTP server owftpd disabled by default, matching the initscripts
which are only installed for owhttpd and owserver.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 973f1eb6b00703da567efe5b46f22deb47eda093)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
(cherry picked from commit 355e883e85a1d9585fe583fa0f1c1fd86637e0b6)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-filesystems/recipes-filesystems/owfs/owfs_3.2p3.bb | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/meta-filesystems/recipes-filesystems/owfs/owfs_3.2p3.bb b/meta-filesystems/recipes-filesystems/owfs/owfs_3.2p3.bb
index b641e4c24e..5d58703ee9 100644
--- a/meta-filesystems/recipes-filesystems/owfs/owfs_3.2p3.bb
+++ b/meta-filesystems/recipes-filesystems/owfs/owfs_3.2p3.bb
@@ -75,7 +75,9 @@ INITSCRIPT_NAME:owhttpd = "owhttpd"
 INITSCRIPT_PARAMS:owserver = "defaults 20"
 INITSCRIPT_PARAMS:owhttpd = "defaults 21"
 
+SYSTEMD_PACKAGES = "${PN} owftpd owhttpd owserver"
 SYSTEMD_SERVICE:${PN} = "owfs.service"
-SYSTEMD_SERVICE:${PN}-owftpd = "owftpd.service"
-SYSTEMD_SERVICE:${PN}-owhttpd = "owhttpd.service"
-SYSTEMD_SERVICE:${PN}-owserver = "owserver.service owserver.socket"
+SYSTEMD_SERVICE:owftpd = "owftpd.service"
+SYSTEMD_AUTO_ENABLE:owftpd = "disable"
+SYSTEMD_SERVICE:owhttpd = "owhttpd.service"
+SYSTEMD_SERVICE:owserver = "owserver.service owserver.socket"
-- 
2.55.0

