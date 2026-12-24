Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4075.1798092764531045954
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 22:12:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=OmeK8Oe5;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: qualcomm.com, ip: 205.220.180.131, mailfrom: wenwfu@qualcomm.com)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5Shaf3860336;
	Thu, 24 Dec 2026 05:42:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=EaJ+j6/RYtg4b5XxJ2wNk6oBvEwMdLo0ryq
	wt7Hmwy0=; b=OmeK8Oe5frybmQFTy3mQOodq1vEKsN8urekkOzx/EFHk/VFrur6
	FxK3Aw0cuDqwrqJsiV8lCVPW1yRkvRfFAoNrHcWsLRuUh4p8RQz9xfiJuw8d9YTJ
	5RRs2hdcHME8+MaOx5ML20v8HS8Q2QHHJ0j+JSk109384kIOB/otkPggiwgtwcCV
	/bakh7VqFu1MykRuvYTMyaqenMSAmEePDvhs2kZrO15PHs+xm0DaUf8be2kOCmOS
	0Sz2HX1FSTpgn0sTKp2IAi8axqWDLH/2vASraLjW8j2Uhd756S+TAI4TnlYybqBk
	09+CNBUYNlAN9B8Y8JFTaOZzE63gJy8nl6g==
Received: from aptaippmta01.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com [103.229.16.4])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmb2hdqq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 05:42:33 +0000 (GMT)
Received: from pps.filterd (aptaippmta01.qualcomm.com [127.0.0.1])
	by APTAIPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5gUPe3937734;
	Thu, 24 Dec 2026 05:42:30 GMT
Received: from wenwfu2-gv.qualcomm.com (smtphost-taiwan.qualcomm.com [10.249.136.33])
	by APTAIPPMTA01.qualcomm.com (PPS) with ESMTPS id 6BO5gTrn3937725
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 05:42:30 +0000 (GMT)
Received: by wenwfu2-gv.qualcomm.com (Postfix, from userid 3975139)
	id CB9263F2; Thu, 24 Dec 2026 13:42:29 +0800 (CST)
From: Wenwen Fu <wenwfu@qti.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
        Stefan Agner <stefan.agner@toradex.com>,
        Wenwen Fu <wenwfu@qti.qualcomm.com>
Subject: [meta-oe][PATCH] zram: activate swap from zram-swap.service
Date: Thu, 24 Dec 2026 13:42:14 +0800
Message-ID: <20261224054214.3949243-1-wenwfu@qti.qualcomm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMiBTYWx0ZWRfXyBXMiF3HepAB
 DI7qpUcqCiMtZGntwD4WkbZkwDQijD7n+5C+BAGndhmQTbTEmHi58mum3p/601SJXOyF46w51U/
 VLDGpP1bTX3En8nTI/hYRXRYmbHxPe7uJd5oNsVBq6Ji4Z5Otr++gbJqmy5BAIGVhPUURsD1mr/
 WhZjf4YmOOUdEoJ2L8SwL7+MZWGbwjiY81ERWVARzuKeaobhmZXXWT6Ym8l450h+XKRQo/eEb1y
 IBswos9XiPVHrE0UCUszMpp+9ZOfAI9KpMYyeMeTo1qIHrDTDfVxvAePzwl6jBNl6YiiyaOf2KM
 fQdDN2oSaF9CRqdEsaUfeQRqd0nDs/ZpwJIvOiyFghtDf4P2smBfQ/woMeOjHJO6KLpL0AYazgX
 lnYbn9/gQ6T7goP61wapwlz2OQ2373KlQL0HZaxgiQn4ZdJTtH5G64fpZlcToex4h21/JbNpVwy
 EL/U0o5lkXpIuO61xWA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMiBTYWx0ZWRfX/w+nj38JM4HG
 gWgkLz09yqbavCtq4vQDZaG1wVhJb87M7x18tB1hTgxXdRMiAXrnH+dIhBRxqFcIqjYKfKA1XK9
 5FKC75WbXM92Q3gnZ4RurI2fRE4udME=
X-Proofpoint-GUID: gGH4sYHWmeNBz1dqGjvS9b5-u91NZ9JY
X-Authority-Analysis: v=2.4 cv=P5ivFSAu c=1 sm=1 tr=0 ts=6b2cb0c9 cx=c_pps
 a=nuhDOHQX5FNHPW3J6Bj6AA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8 a=yABcP_3suqdfuhgfeRUA:9
X-Proofpoint-ORIG-GUID: gGH4sYHWmeNBz1dqGjvS9b5-u91NZ9JY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501
 clxscore=1011 malwarescore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240022
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 08:33:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135020
Content-Type: text/plain; charset="utf-8"

Commit 501df47c33 ("zram: properly implement systemd service") moved
swapon into dev-zram0.swap. Because it names /dev/zram0, systemd orders
it after dev-zram0.device, which only appears once udev has processed a
zram0 uevent. zram-swap-init has already written the swap signature by
then, but udevd may not be running yet and the event is queued behind
coldplug, so swap.target and local-fs.target wait for nothing; the
trigger added in commit edf6748ada ("zram: trigger udev after
initializing swap") only helps once udevd is up. Run swapon from
zram-swap.service instead and drop dev-zram0.swap, the trigger and the
udev dependency. systemd still creates dev-zram0.swap from /proc/swaps,
so status queries and ordering against it keep working.

swapoff closes the device after writing, and the resulting udev probe
can keep it open long enough for the reset in zram-swap-deinit to fail
with EBUSY, so retry the reset for up to 5 s.

On rb3gen2-core-kit, over six alternating boots, the median time from
PID1 start to swap.target went from 1.28 s to 0.73 s and to
local-fs.target from 1.33 s to 0.91 s. Repeated stop/start and reboots
leave swap off and the device reset.

AI-Generated: Uses Claude Code (Claude Opus 5.6)
Signed-off-by: Wenwen Fu <wenwfu@qti.qualcomm.com>
---
 meta-oe/recipes-extended/zram/zram/dev-zram0.swap    | 10 ----------
 meta-oe/recipes-extended/zram/zram/zram-swap-deinit  | 12 ++++++++++--
 meta-oe/recipes-extended/zram/zram/zram-swap.service |  9 +++++++--
 meta-oe/recipes-extended/zram/zram_0.2.bb            |  8 +++-----
 4 files changed, 20 insertions(+), 19 deletions(-)
 delete mode 100644 meta-oe/recipes-extended/zram/zram/dev-zram0.swap

diff --git a/meta-oe/recipes-extended/zram/zram/dev-zram0.swap b/meta-oe/recipes-extended/zram/zram/dev-zram0.swap
deleted file mode 100644
index 05eae7eedb..0000000000
--- a/meta-oe/recipes-extended/zram/zram/dev-zram0.swap
+++ /dev/null
@@ -1,10 +0,0 @@
-[Unit]
-Description=Enable compressed swap in memory using zram
-Requires=zram-swap.service
-After=zram-swap.service
-
-[Swap]
-What=/dev/zram0
-
-[Install]
-WantedBy=swap.target
diff --git a/meta-oe/recipes-extended/zram/zram/zram-swap-deinit b/meta-oe/recipes-extended/zram/zram/zram-swap-deinit
index 46248c401b..2a7980e6f4 100755
--- a/meta-oe/recipes-extended/zram/zram/zram-swap-deinit
+++ b/meta-oe/recipes-extended/zram/zram/zram-swap-deinit
@@ -13,7 +13,15 @@ if [ ! -d $sysblockdev ]; then
     exit 1
 fi
 
+# swapoff closes the device after writing, so udev may briefly hold it open
+# to re-probe it. Reset returns EBUSY until that finishes; retry for up to 5s.
 # zramctl -r is not suitable as it also removes the actual device. Recreating
 # it is non-trivial, especially if not /dev/zram0 is used...
-echo 1 > ${sysblockdev}/reset
-
+i=0
+until echo 1 > ${sysblockdev}/reset 2>/dev/null; do
+    i=$((i + 1))
+    if [ $i -ge 50 ]; then
+        echo 1 > ${sysblockdev}/reset
+    fi
+    sleep 0.1
+done
diff --git a/meta-oe/recipes-extended/zram/zram/zram-swap.service b/meta-oe/recipes-extended/zram/zram/zram-swap.service
index 502a560ab6..217fb6575d 100644
--- a/meta-oe/recipes-extended/zram/zram/zram-swap.service
+++ b/meta-oe/recipes-extended/zram/zram/zram-swap.service
@@ -1,12 +1,17 @@
 [Unit]
 Description=Create compressed swap in memory using zram
 DefaultDependencies=no
+Conflicts=shutdown.target
+Before=swap.target shutdown.target
 
 [Service]
 Type=oneshot
 RemainAfterExit=yes
 TimeoutStartSec=30sec
 ExecStart=@LIBEXECDIR@/zram-swap-init /dev/zram0
-# Trigger device discovery after the swap signature is written.
-ExecStartPost=-@BASE_BINDIR@/udevadm trigger --action=change /sys/block/zram0
+ExecStartPost=@BASE_SBINDIR@/swapon /dev/zram0
+ExecStop=-@BASE_SBINDIR@/swapoff /dev/zram0
 ExecStop=@LIBEXECDIR@/zram-swap-deinit /dev/zram0
+
+[Install]
+WantedBy=swap.target
diff --git a/meta-oe/recipes-extended/zram/zram_0.2.bb b/meta-oe/recipes-extended/zram/zram_0.2.bb
index 458d145bfa..8e33a7b1ac 100644
--- a/meta-oe/recipes-extended/zram/zram_0.2.bb
+++ b/meta-oe/recipes-extended/zram/zram_0.2.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda
 inherit update-rc.d systemd
 
 RDEPENDS:${PN} = "kmod util-linux-swaponoff \
-    ${@bb.utils.contains('DISTRO_FEATURES','systemd','util-linux-zramctl udev','',d)}"
+    ${@bb.utils.contains('DISTRO_FEATURES','systemd','util-linux-zramctl','',d)}"
 RRECOMMENDS:${PN} = "kernel-module-zram"
 
 
@@ -14,7 +14,6 @@ SRC_URI = " \
            file://zram-swap-init \
            file://zram-swap-deinit \
            file://zram-swap.service \
-           file://dev-zram0.swap \
 "
 
 S = "${UNPACKDIR}"
@@ -33,8 +32,7 @@ do_install () {
         install -d ${D}${systemd_unitdir}/system
         install -m 0644 ${UNPACKDIR}/zram-swap.service ${D}${systemd_unitdir}/system/zram-swap.service
         sed -i -e "s,@LIBEXECDIR@,${libexecdir},g" \
-            -e "s,@BASE_BINDIR@,${base_bindir},g" ${D}${systemd_unitdir}/system/zram-swap.service
-        install -m 0644 ${UNPACKDIR}/dev-zram0.swap ${D}${systemd_unitdir}/system/dev-zram0.swap
+            -e "s,@BASE_SBINDIR@,${base_sbindir},g" ${D}${systemd_unitdir}/system/zram-swap.service
     fi
 }
 
@@ -49,4 +47,4 @@ INITSCRIPT_PARAMS = "start 05 2 3 4 5 . stop 22 0 1 6 ."
 RPROVIDES:${PN} += "${PN}-systemd"
 RREPLACES:${PN} += "${PN}-systemd"
 RCONFLICTS:${PN} += "${PN}-systemd"
-SYSTEMD_SERVICE:${PN} = "dev-zram0.swap"
+SYSTEMD_SERVICE:${PN} = "zram-swap.service"
-- 
2.43.0

