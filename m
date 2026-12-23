Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.15344.1798047661289394367
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 09:41:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=gl8plRkF;
 spf=none, err=permanent DNS error (domain: oak-lpgbuild13.wrs.com, ip: 205.220.166.238, mailfrom: prvs=6817c3e360=kpaturi@oak-lpgbuild13.wrs.com)
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNFsZde4083376
	for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 09:41:00 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=Eu+MabpHt
	0L1eyRwJ1Qk7ut9XMEwX6B3I+H8Jn9NuNY=; b=gl8plRkF1JGaPvJR8Dj/papgQ
	FBj5E46yVnxGho9tzEkT0X2jsUbzFPZjdoiMaClt4eDF/gAc5lTRLYtdDwhyS2jP
	Xu4RejENb1Cw5KHZOkJYa0PVCftasCfsgieP9NO3cm5utWX5MTGY44Lo1kTNEW/6
	mwxcoA8y7V+QoZjvEh241iFKkuHWRIYskPugHbVrVGUwsjkEDfVptNO7mNqXG+RV
	gtC1U5DK5q6WYInDTGRJBRdYuXoD0XPzhLayep70Wlr8tip4agvJDLWnQUA+MuYf
	09MOMu7GvkgZ6GWvdLVyvgwb2k9MIT35Pbz2H0cPVHnMCUt+9jkVIxe6NlKKQ==
Received: from ala-exchng02.corp.ad.wrs.com (ala-exchng02.wrs.com [128.224.246.37])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jntajmpk6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 09:41:00 -0800 (PST)
Received: from ala-p2exch02.corp.ad.wrs.com (10.11.226.102) by
 ALA-EXCHNG02.corp.ad.wrs.com (10.11.224.122) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.1.2507.61; Wed, 23 Dec 2026 09:41:00 -0800
Received: from ala-exchng01.corp.ad.wrs.com (10.11.224.121) by
 ala-p2exch02.corp.ad.wrs.com (10.11.226.102) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.46; Wed, 23 Dec 2026 09:40:59 -0800
Received: from oak-lpgbuild13.wrs.com (10.11.232.110) by
 ala-exchng01.corp.ad.wrs.com (10.11.224.121) with Microsoft SMTP Server id
 15.1.2507.61 via Frontend Transport; Wed, 23 Dec 2026 09:40:59 -0800
Received: by oak-lpgbuild13.wrs.com (Postfix, from userid 1762445479)
	id 7B2374BC0236; Wed, 23 Dec 2026 17:40:59 +0000 (UTC)
From: Kanksha Paturi <Kanksha.Paturi@windriver.com>
To: <openembedded-devel@lists.openembedded.org>
CC: Sumanth Gavini <sumanth.gavini@windriver.com>,
        Kanksha Paturi
	<kanksha.paturi@windriver.com>
Subject: [wrynose][PATCH] php: fix build of the bundled xxHash with -Og
Date: Wed, 23 Dec 2026 17:40:55 +0000
Message-ID: <20261223174055.3311715-1-Kanksha.Paturi@windriver.com>
X-Mailer: git-send-email 2.52.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: VN6RVv14UXdRolMgrMFoJyLgdx6ag-GM
X-Proofpoint-ORIG-GUID: VN6RVv14UXdRolMgrMFoJyLgdx6ag-GM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2OCBTYWx0ZWRfX3mHB8ZLs8geH
 XU32Nx2E8PxYHsPCUfZRExgDuLc8ZQwFw1s4icaki3UrZsqz1mJjX+x9KPmJHETaV8MB+0t19+Y
 txFvlcXGCbaFrti3zcnPs4aHXm/Zf4NOLh9MNonHMCarlGuE9SWDoMavAkUMypENNOk7VZKg/Ka
 o+g0yDDUtHe6lf1cKhYdGgbS2KVPacW7Pog/Vycsz66pY9J5Y1Y/LHxDrddLwAjU3oCtol3XKGp
 XdLoE2vXz/sju7jLWwgff5Dh56iM7g1PQOcyqQYZ9a9PDwBu99omY9UioAPaf1ZPZ3V5rXpynq1
 VOeVb/k0eztfOvqISa3xyPW6CZP0sdJhvaoX74cNQVOgHHjagc76ZYZW1eVkhMxwoVq4Vwmp7zw
 wYS0r14TQgdRTmm6DiJCjIgFbPTIigIS9H4TevHY+SX/z7jJcTrRaPEGh8IXPj6qRgHRv4Ctfgf
 AOdkD5/W1gbtlfGxhug==
X-Authority-Analysis: v=2.4 cv=e9aT2qp/ c=1 sm=1 tr=0 ts=6b2c07ac cx=c_pps
 a=Lg6ja3A245NiLSnFpY5YKQ==:117 a=Lg6ja3A245NiLSnFpY5YKQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22
 a=iKiJcTA2PjBS6x5JeXcw:22 a=NEAV23lmAAAA:8 a=67BIL_jfAAAA:8 a=EUspDBNiAAAA:8
 a=t7CeM3EgAAAA:8 a=Uz7mkYW-25YCyCIlOd8A:9 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2OCBTYWx0ZWRfX2Vgv8eVqZV/U
 M389fKYDTdggqyFVQ5QlPjQvtL/HKRz5ncOP+FAX2gTDE/hcOCTA1tMMcVYJbRZ15LbPwH/9nEu
 FjMfIw73qZMIHTvozYlavFRooSN1OPxrUAPqm2dXesoWu1qCRb9U
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 malwarescore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230068
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 17:41:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134974
Content-Type: text/plain; charset="utf-8"

From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>

With DEBUG_BUILD enabled, php and php-native fail to compile
ext/hash/hash_xxhash.c with GCC 14 and newer:

  ext/hash/xxhash/xxhash.h:4786:1: error: inlining failed in call to
  'always_inline' 'XXH3_accumulate_512_sse2': function not considered
  for inlining

The bundled xxHash marks its XXH3 vector paths always_inline but only
reaches them through function pointers. It drops the inline hints when
__NO_INLINE__ is defined (-O0, -fno-inline) but not for -Og, which
can't be detected at compile time. Upstream xxHash closed this as not
fixable in code [1] and documents XXH_NO_INLINE_HINTS as the way to
compile with -Og [2].

Define XXH_NO_INLINE_HINTS when DEBUG_BUILD is selected.

[1] https://github.com/Cyan4973/xxHash/issues/943
[2] https://github.com/Cyan4973/xxHash#binary-size-control

Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 8214a11d320dff9121ec622b45b2d1fbeeb71473)
Adjusted for php_8.5.13.bb: the same CFLAGS line, applied to the wrynose recipe.

Signed-off-by: Kanksha Paturi <Kanksha.Paturi@windriver.com>
---
This keeps wrynose in line with master by backporting the same fix.
The flag is only added when DEBUG_BUILD is set, so normal builds stay
the same.

 meta-oe/recipes-devtools/php/php_8.5.13.bb | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/meta-oe/recipes-devtools/php/php_8.5.13.bb b/meta-oe/recipes-devtools/php/php_8.5.13.bb
index 0fbcfd6ea2..55dcc07786 100644
--- a/meta-oe/recipes-devtools/php/php_8.5.13.bb
+++ b/meta-oe/recipes-devtools/php/php_8.5.13.bb
@@ -127,6 +127,9 @@ CFLAGS += " -D_GNU_SOURCE -D_LARGEFILE64_SOURCE -g -DPTYS_ARE_GETPT -DPTYS_ARE_S
 # default when cross compiling
 # See https://bugs.php.net/bug.php?id=60109
 CFLAGS += " -DHAVE_LIBDL "
+
+CFLAGS += "${@oe.utils.vartrue('DEBUG_BUILD', '-DXXH_NO_INLINE_HINTS=1', '', d)}"
+
 LDFLAGS += " -ldl "
 LDFLAGS:append:libc-musl = " -lucontext "
 LDFLAGS:append:riscv64 = " -latomic"
