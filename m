Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.23504.1797720454807565498
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 19 Dec 2026 14:47:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=lfTzNsQQ;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=hZdiAwMG;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: ricardo.salveti@oss.qualcomm.com)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJJaBP53726457
	for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 22:47:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=LNAp3k0G2HdpwVp5ZUIYj9FNDD7rmeDh55X
	Sl2BHSHQ=; b=lfTzNsQQYVyQYdnL5IGtrt/28LdMgqcraKRqcoS9ObSs7zCRJ1u
	PG6SnfNLj8eyKc1b7nik8hNRl9is/OG9dl+8xgkr1AcfQynb6FO+fr/0aMMIxjrn
	tVvdIJUis3JnAQzo2JBZZtRX6Ih6fK+cb46uVWJKIsCYByeOgxdc2qBDxM4UaA4s
	ny+wp6Fr/nzGsLBByxjaSohba4jVUoZPgHO/O9XJCW8RlPLUhsGd7BZQWa4Q+611
	xY33/Wepfe00NitmN4pkSsDQ9qg+o3lv6NqUjytZFauRCOR7nDSmQXr5CX51Vmck
	+5NVE5fI38CNoK4LowYrFTU5e+m5DuPq/lQ==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9ntb8a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 22:47:33 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce1a8a7930cso2000068a12.2
        for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 14:47:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797720453; x=1798325253; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LNAp3k0G2HdpwVp5ZUIYj9FNDD7rmeDh55XSl2BHSHQ=;
        b=hZdiAwMGfmd7Q1pqUhKSUqUOInB+tcygL+ndS8f5VzSpFQYUWE4AFZ+dioEPNYq+7r
         m3tRP0JbGr/W/ihZ3q2G/3RSczZSrgeFepYyayoFUZQC0i6LQ53HNuSkbnTsd8Jb/APc
         6so72PyFV1NR6e4Q+c1CJ8A4wA+s1NWYJ3CJZ9m2Vxm20PrG3q5330GLRuwcxO2QWNP9
         A8SAXBJl6Ala7SMCBFftG78BXzqqKRRkDBrH2DCGvYZeOp57zznGRImPhKo5UTWhvVGO
         nJkfcn1lmprfV5+lJ46XF3dy1z3Ojs5z6jW024bKxubHtx6N86qUly4SJR602jUzilMO
         ZuBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720453; x=1798325253;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LNAp3k0G2HdpwVp5ZUIYj9FNDD7rmeDh55XSl2BHSHQ=;
        b=oviU5fVwoUwHIZu495gpMpb2XXsdZumW4LR/+0IbLY33aeR89NrYVEnC6+fOXTsXe/
         qfQY5oElTEauTvIdFSYEW7QzN6ck+3CxK+AEXD1OXUBAHIUwwdbpgZNaCZ7P7XRQzywp
         8qio7NlfWvpj97zcq7nFq0rQCzIXSJzW8QowpgExqHiG2BW25QJe6ZPGbffBSoQp92Qr
         9vOcMHqO5k7Yc511Lj38NyF8E3/HmWqu8O7gZTJPCtVTY2+nbdXlYAvQrDMTtA0AU5LP
         wGGWnIy4RLHZI93Pt4leQkcLJ2gQSNEQHVd7d/jc3e7PxxagWRdQST1CXwRSbneer9MU
         nZpA==
X-Gm-Message-State: AB4q+uHaJtgb6HzcoMSWLHxIhF25i1VOjSQlJk04R8llTRrDI/vWnCdi
	KngkiOfsD8XP0Ehh8BK/9k5CXzrpAecQmUHewRVmuTaKmcse/9CoEVbz6PmX1jkLs7/aq/lyqbe
	lG3ompuWZd13GTfQLMrOML2T0VwcbIII8kuFOZKqghhbVxz8RGtt7vk2XsoVgNqqAdOBNMjbwmR
	lMpaq0tUDI9jPUjGHKB90=
X-Gm-Gg: AZFdTZcCOaQrBumZ7MGR7Q31Z4bcXcmqz5qp+Exf4iH1a5WcYUPBE3Gh2aLT3DO8IM0
	cVvWQLtBwSj37La3MRVKARUABTjvYy6/V5onryO4YNhtUB6+W565DJYkEEDwjtXhQnYQpmUJKKW
	226aL4WjkQyccSIjuAAtX+sTYr/qwT9g2AEOvezs8niQ5CWHJTIB0/Lpxwl4c3ixY5ZcUHnkQ1s
	1fSoj6Mg4YPqIGdhLhuPjh2QNVeJwVKXq/wuUO1/ImyPsGAHhi8rotak/PvJ0+hFWwuSaYkEafZ
	ADsr0bWOlHT3MlR1rfUxK3oaKAIbL5ohSsqOHckDcaDHKoke9vBzdjRSG17lQ38VZVghWu+wMtO
	C0wTXgLx0wnllvUB7LXtcbXHMeB2QTA1bWo8x3bues++K0UJQdbySiQ0UrTPc1as0c+jA4LolNL
	I33a1LALoFEhliBs48qex1KfSS3xzKBt3dxXV9vO4929k3JYDlr+/Mzs6L84LAY0CV0QzdjLYmU
	GJiDZJtFpjBX9RxI5eqeXuhNQ==
X-Received: by 2002:a05:6300:218f:b0:424:5f63:c634 with SMTP id adf61e73a8af0-42ccffaa4c7mr2625187637.34.1797720451134;
        Sat, 19 Dec 2026 14:47:31 -0800 (PST)
X-Received: by 2002:a05:6300:218f:b0:424:5f63:c634 with SMTP id adf61e73a8af0-42ccffaa4c7mr2625180637.34.1797720450534;
        Sat, 19 Dec 2026 14:47:30 -0800 (PST)
Received: from ip-172-31-25-255.us-west-2.compute.internal (ec2-35-83-207-173.us-west-2.compute.amazonaws.com. [35.83.207.173])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fbcfsm2168236a12.25.2026.12.19.14.47.29
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:47:30 -0800 (PST)
From: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH] libpulse: disable the OSS wrapper by default
Date: Sat, 19 Dec 2026 22:47:25 +0000
Message-ID: <20261219224725.27788-1-ricardo.salveti@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b270985 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=P2/bgbqRawb6I1+7fxbs5g==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=e5mUnYsNAAAA:8
 a=EUspDBNiAAAA:8 a=3mbr5SnTF7WFOLBM840A:9 a=bFCP_H2QrGi7Okbo017w:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-GUID: VYDFAO9JzXFpYdPA4GaMHh52EqPpmFHq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA5MCBTYWx0ZWRfX35hghj20EYjx
 dzWuR8xs7MMJYM+yxMOehpmgI0b6Y0OAMsCwJYAdUT8VHaT3LGY8nZ/COA72fgGjebWtymG77gl
 6CrXjXzgZOSio8SmYipMA8tb81sRNDuaU+7LyJYsdGsE9ZEKh9QPJthaA0Lw6AF/fEHejCPwApa
 bEyK3w6OIDHPaV6/gMjfWBramu+Zmae3/dnC0fUeqvSyi9cEbWgvlceFEC2Im8ajA3FrFkp8PSg
 OuDOtWQ+V+EL2kz/riAWDkiRpub6ymbVfQTCVHasjq9bKVREpjOJ1lusFxml2i4spmgYVpDOu1g
 vocnEA6iZxSZt/x1CfX2elyhbeB1wcFpxC8WF+/NAk742Nfr0FICiUbHiGMdddjzlY2BjVt0Dl2
 TFyYfbpikrRGiziG4OwIeZbbjuSMQlpg7uFqQWx+diehv5wA1dDcNZwD7blJC0ubd+Dl0dHgg56
 J8bxdWyIGZ4igmtUFfg==
X-Proofpoint-ORIG-GUID: VYDFAO9JzXFpYdPA4GaMHh52EqPpmFHq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA5MCBTYWx0ZWRfX8ZYu3FNOyXrP
 TN7qqQRSoFcVXR+EucFqIb/XxpPaieC8MO4+fj1hgnwXMJwIzerRp+cNhwr9xmHY657+HWAgDT0
 UzGdREG17FgIqOYWAlV+RROmobx52FQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190090
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 22:47:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134728
Content-Type: text/plain; charset="utf-8"

Meson builds the OSS wrapper (padsp and libpulsedsp.so, shipped in
libpulse-utils) whenever sys/soundcard.h is found. padsp.c undefines
_FILE_OFFSET_BITS, so it fails to compile on 32-bit glibc targets built
with _TIME_BITS=64:

  features-time64.h:26:5: error: #error "_TIME_BITS=64 is allowed only
  with _FILE_OFFSET_BITS=64"

There is no upstream fix yet:
https://gitlab.freedesktop.org/pulseaudio/pulseaudio/-/issues/3770

OE-Core's pulseaudio recipe put OSS behind a PACKAGECONFIG that is off
by default for the same reason (c74a7382f4e3 "pulseaudio: Add
PACKAGECONFIG for optional OSS support"). Do the same here.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
---
 meta-oe/recipes-multimedia/libpulse/libpulse_17.0.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-oe/recipes-multimedia/libpulse/libpulse_17.0.bb b/meta-oe/recipes-multimedia/libpulse/libpulse_17.0.bb
index 1c3600c542..d175a0d666 100644
--- a/meta-oe/recipes-multimedia/libpulse/libpulse_17.0.bb
+++ b/meta-oe/recipes-multimedia/libpulse/libpulse_17.0.bb
@@ -52,6 +52,8 @@ PACKAGECONFIG ??= "dbus ${@bb.utils.filter('DISTRO_FEATURES', 'ipv6 x11', d)}"
 PACKAGECONFIG[dbus] = "-Ddbus=enabled,-Ddbus=disabled,dbus"
 PACKAGECONFIG[ipv6] = "-Dipv6=true,-Dipv6=false"
 PACKAGECONFIG[x11] = "-Dx11=enabled,-Dx11=disabled,virtual/libx11 libxtst libice libsm libxcb"
+# The OSS wrapper (padsp) does not build with 64-bit time_t on 32-bit targets.
+PACKAGECONFIG[oss-output] = "-Doss-output=enabled,-Doss-output=disabled"
 
 PACKAGE_BEFORE_PN += "${PN}-simple ${PN}-mainloop-glib ${PN}-utils"
 
-- 
2.43.0

