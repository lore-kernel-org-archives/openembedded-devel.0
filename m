Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5876.1796107506710971555
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:45:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=RcTBPtyV;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=CjGUbYOV;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L8Xh1239156
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:45:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=GSaOiCePXG9
	CDkVp3FwQpApebH91cUFhBO+w1TmuhDQ=; b=RcTBPtyVon6FxQToPrWvBOec/8o
	wgrOXCV6zmxOPdfQFtEbaVCah7QZgw9iFjXzGMV0zUpAPEliepBrN8O/hrHMELR5
	SGB6jJTLCiBXXPyWtmHRqJFRhft11eCi3dDrwJg8+WkWqSa+ohYhAkYAhD7Z6teY
	vZ7Q/Zx2U1Dn7MCeufg8biry14tn4gVdqwCFIW6HsmAY/ljz1WGulTxBSUc+JR6K
	Vj3KVCeoOFKMa6IuyDy1DmgpEfYNvCvSMUMzusyAPy/KaL85IGbVNCl3LQlUSgxs
	1VD6CQTZbu53SJEDd9YSiukDlWoYnhkF+w2lIByVnyZM/gfg5AAFny28ApQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb60un3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:45:06 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-382af5cfc58so2923788eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:45:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107506; x=1796712306; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GSaOiCePXG9CDkVp3FwQpApebH91cUFhBO+w1TmuhDQ=;
        b=CjGUbYOV91iA+PRlR8V7+zwnjXg1DUb55fsAQLYN+BmZtOBgu0frOKk/sWOm8JzXGE
         m4B110Heke/p3aviduEjysutbdV1OFWJhbvI/4StIBPtaYOPIz4KLNwOHFQknUxptsVw
         M5yVosVtt+M0lo5endCXClXteQETfYZvgUDV9VRTJMfbE8gKINBtvRnk676jdyRaB8U1
         29Xe2oWhOAM7PCM7UPpRDTqzF3+GRvU/fYD9V6F7CuQ1wkdDzkjxKxSVAzKq712q41Oq
         VH98fA36OIswYKim9LxT5GSG7pDQ5O85ZsILzVigtuxw/VhTp4cPGyVpDT3JE4AibnbD
         bXYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107506; x=1796712306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GSaOiCePXG9CDkVp3FwQpApebH91cUFhBO+w1TmuhDQ=;
        b=mBCLVNp313f2bPqkQZTzExsPMsqJ+bs1VHGBUkxJM4RuvNgTnu6Pt+RCSruLYqTqZM
         DpzbneeDoGis2/hAyr2f5za9hk4dKZ4MLxifpzDBdZt12db3IRPBi/SGdE+MMf9uHHlf
         iZvSHzGzmCL8dm0GlNWNqU1nGN2+g1Yo0K+rpreG6i893rNEC20CosYglt7YmeyvPf/7
         3pHYYaBn/aoPriUckrYsYCzfQW9dnFDko35F3n97SSIyreld7vHOmVH0IYsgWItP8AkS
         rN4F8v/wqDaGtqp7Y1iQjnFDyMF4AYZIXG/QR6f8lkyh0rUVBQP6il19SWZZktONgQFn
         EMag==
X-Gm-Message-State: APuU4Z+YAL7sLt0gxIZ2IchonPgHyeAqqTc3g/V+UL04cvltRbO0qwse
	WluOiYhLaqWWMHQ21/Ol4cnWbRfrFu8glQGmleXL1YW2dhgQZ9lEr8EKhrWU2N7pDU2S8mMZk42
	ZNaA01pzz8Ug3teJNk3T8Ua+RdIkT7dB/IOPpx0sEtCBPsx5JpSxsjFYmeWOMCfRgIYQj+D9WU1
	Fu8ozIj5uQ7m/HcjuL8iub1Q==
X-Gm-Gg: AZFdTZeacAjEb3zxDUbMDtYNF/P0X0L32lhKB3Mqb8aYrZuwgTodVEdSzOkiXYA0DfR
	f0XwB1AOWv8QsvkGFMPE+NJruxEuYpPCSFYyGtm+Lj0Crm2MZLC8ClQpuUmbtgA3tCrBY09yCvL
	7iQnaEnxP1pDOBzWpZbvJ9mOHu3nOdFIvE1cYjcuxceyEek1Nz96u1f3GfhTkAPq5ozuBq8PcNj
	W0uyYE1p7sXUjsIdyBH6hAXcx5RgnQDr5K/NVxRDZOZ44zypqbp9EC30mMJd2sdGgqRdcLKuQes
	2YtdE4CL3BErZgTVdxxvP0EqMFf7EGayOJyZydUXhdkpKRAKqxBrCFa6Ay4giAAx1dReMIXQcZk
	E06dMhrVEYcA26IgMT24RJ2G5fUtDSxbqHkllgBGwGuzm/5vwv0gYIL8BX3oa835opZprnuh4mr
	oD72tS
X-Received: by 2002:a05:7300:d401:b0:362:fa87:2aa6 with SMTP id 5a478bee46e88-38569256f32mr31886724eec.0.1796107505666;
        Mon, 30 Nov 2026 22:45:05 -0800 (PST)
X-Received: by 2002:a05:7300:d401:b0:362:fa87:2aa6 with SMTP id 5a478bee46e88-38569256f32mr31886702eec.0.1796107505179;
        Mon, 30 Nov 2026 22:45:05 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.45.03
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:45:04 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-networking][PATCH 33/45] mosquitto: upgrade 2.1.2 -> 2.1.4
Date: Tue,  1 Dec 2026 12:13:49 +0530
Message-ID: <20261201064402.3934788-33-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
References: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX+Sx6a3dVK7JG
 5SrZ8C4S0ecLu5hB8p9B07IrWUB/6x1M+j1hRZ4s4NO5JMEdAyMMzwBl4nZinybZbs61anAfIac
 SxQi4xDPe7tS3MPlIv2d+9KHjfwSiww=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX6R2XnAxsIWq3
 ZF2A2tIYTWqO+LdGeLGIijJ6k+l9tqO9cAd6DQW2WdVoW0X4sLtBJFueY8/276xcjdMYqxO8STF
 yqsBLjhlCLx9qdAVg+IL50PPdtcc3G56XEzoaAyVAXPGWGp8nQ1XFQ5O6R6NgH4aW/kPHHboUGl
 d5AFTaol1UR2tWCll1xtV0VfqtpPYO1acWl3W4RCRIpCw7Qz0FgqI9uzIEodBaAtAbFEDaeqIVd
 WIv7fcNoWna4cyXI4dhBrgOdfraby9ledrajAvToOBI8InmYPsioPoIQf+AsyilC63LMMDxhwuw
 6m5dg3X0cg9dN7sEaGxiRccm0RIPiPmwK909YJGQuCHNd57Te/GkTXqYS2doyXWICHCemStWoSS
 3ERlnXZuB5fvK1hLNj6VHZzy4tV18zDtJgZqyYGf9Fh+XVR9M5ak+/Vcea0evXmAPZfOCkiz4X+
 fRJy2JTXx4KqQih0iLw==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0e6cf2 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=kkM8Q7hKAAAA:8
 a=EUspDBNiAAAA:8 a=rV3_xruS4UktCcXtfA0A:9 a=6Ab_bkdmUrQuMsNx7PHu:22
 a=a2PgI3G40kIjloJgINzZ:22 a=eW2klJKzPD1qKGZOQtB3:22
X-Proofpoint-ORIG-GUID: olv6tZPrOzQwa5TrjJPNIkp-FvT-LoYa
X-Proofpoint-GUID: olv6tZPrOzQwa5TrjJPNIkp-FvT-LoYa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010026
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:45:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133727
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

- 2.1.3 security: fix websocket frame handling in the builtin
  implementation (out of bounds access, potential remote code
  execution); fix authentication bypass when password hash functions
  fail with OpenSSL 4.0 FIPS; fix dynsec plugin crash after role
  deletion; fix mosquitto_ctrl crashes against a malicious broker
- 2.1.3: fix delayed wills being suppressed, max-packet-size handling
  for incoming/outgoing packets, missing SONAME, reject PROXY v2
  connections with duplicate or non-UTF-8 SSL_CN entries; default
  sha512-pbkdf2 iterations raised to 20000
- 2.1.4: fix legacy sha512 password hashes rejected since 2.1.3

Add UPSTREAM_CHECK_URI and UPSTREAM_CHECK_REGEX for the tarball listing.
License files are unchanged.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 4f7b52bbb155723b996a6713b1dfeea19eaaa5da)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../mosquitto/{mosquitto_2.1.2.bb => mosquitto_2.1.4.bb}     | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)
 rename meta-networking/recipes-connectivity/mosquitto/{mosquitto_2.1.2.bb => mosquitto_2.1.4.bb} (94%)

diff --git a/meta-networking/recipes-connectivity/mosquitto/mosquitto_2.1.2.bb b/meta-networking/recipes-connectivity/mosquitto/mosquitto_2.1.4.bb
similarity index 94%
rename from meta-networking/recipes-connectivity/mosquitto/mosquitto_2.1.2.bb
rename to meta-networking/recipes-connectivity/mosquitto/mosquitto_2.1.4.bb
index 8bb6c9009d..9b75776d1c 100644
--- a/meta-networking/recipes-connectivity/mosquitto/mosquitto_2.1.2.bb
+++ b/meta-networking/recipes-connectivity/mosquitto/mosquitto_2.1.4.bb
@@ -18,7 +18,10 @@ SRC_URI = "http://mosquitto.org/files/source/mosquitto-${PV}.tar.gz \
            file://mosquitto.init \
 "
 
-SRC_URI[sha256sum] = "fd905380691ac65ea5a93779e8214941829e3d6e038d5edff9eac5fd74cbed02"
+SRC_URI[sha256sum] = "ca30b26ccd3041c0e11fc407fe4f2e62bc445e8d8dea94a083cc60c09bd5ea30"
+
+UPSTREAM_CHECK_URI = "https://mosquitto.org/files/source/"
+UPSTREAM_CHECK_REGEX = "mosquitto-(?P<pver>\d+(\.\d+)+)\.tar\.gz"
 
 inherit systemd update-rc.d useradd cmake pkgconfig
 
-- 
2.55.0

