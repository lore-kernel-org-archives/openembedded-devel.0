Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11762.1798370631834660495
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 03:23:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=aL6fQ/HN;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=grUW1LzO;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: dmitry.baryshkov@oss.qualcomm.com)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRAQRL3783424
	for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 11:23:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=o30Z6TI1BYRHeF0iDrlQMvzv6gQDq/VeCxV
	y0GOX73M=; b=aL6fQ/HNpvZwpLo1DYxh8vo3Zcu46vdKnrS94HtSYeZz/rgVyx5
	x6wYHRqo5WLFvT27UiBLRNnGzp5hnwY4I3da0euW+xer33WIBK0a7J4RzjWRVPay
	rC7AmpSw4NJkNSCfrlZCvF58/xb5ajTlAKxl0ffol6XTA+jKkabp/kC0yJ8fYFjE
	iZN53c+5N2iIId5beOPM5TMfkd4ru7mOC0muXFTRF0cj92GFMEszXyjaEc8A/ri7
	PkKLmTzN3VbduQfEOWanq8BzGgJHQC5AYXSdIBUAYQ6ak9F5EBSDWtLPghL/Y/Oe
	RpvRgGmE+LzKWOp0KG4/Y9qnp++v2qFbvhQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt39fafw4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 11:23:50 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9531089004bso921692985a.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 03:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798370630; x=1798975430; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=o30Z6TI1BYRHeF0iDrlQMvzv6gQDq/VeCxVy0GOX73M=;
        b=grUW1LzOvcAyR7uOMRP1uSJ+s7ucNILfM4MUTQZCYZpbTZZDUgLmsll/+DPZLx9yZY
         Kw57NcKmEwSLXJxUYkry54VErvu/j/jZv5uHCbQj/ffMIYp/mNt47c8Yr7Dmg3e08GMq
         QiTwehb2oWVyRYnhRkfpzYGwi8Pn4fSLdP2f8f+v7ObWP5Jl0s8OC3UcVBnkR5f+9dND
         FyMIqsJ0N/I3scOshV+G/lUt+LIoxSNJXMmZy9tOX5AUsUC4xhouZIZLYZuHwAE+7cwo
         2O/R4lELE4ZD2r0qoDzHAcUuPusuz0FmJTsUZB8gqQ8DrtnNoA4jXHXui8U3E4AFvBL4
         v2/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370630; x=1798975430;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=o30Z6TI1BYRHeF0iDrlQMvzv6gQDq/VeCxVy0GOX73M=;
        b=wzyVkJAxZDC6PovHJW6MNnDZezbBS3C/B2u2CwDJ7ty8mfVnbmdKskKwymHDh3bVrE
         Qm6J8EVzyDWjlqEWWRZKVRDT0Hm/IjL1sawyfRSXJpbKx5kP1zLLXxdH/2/SMVtRrgQE
         hUtO8EEsH23qI1ogeERf/aRcRxacIgTaK+kQzHb25dfU+PusYOh7pUNpr5F3ma+0tiLw
         9nJlCtcgQN7tpDj84RHSFeI0tQe78H8G/T7Z7vJTp1W+kVberMEXu1aQbtUCBVnnEjUy
         Oypg72M57JyePrN/w243qFaYpw3unXC84Ds2aFP1mR5v1/ti5rdviyf+SD1Bz8rDH26l
         g0rQ==
X-Gm-Message-State: AB4q+uHIzqKz+ArGuli+xleso/0WYhVQb10DPdu/oj+WakuhlJetKHIO
	8HRwiJy0fLiTfgDepprQ2PpMH8zEMaImUeKdUCsum55fu2HyxzZ/OwfOCKSevEUKhLq8BDcPaBX
	2PYRzwRLJjFwO/u6fPh4Ma+VPj18T5d4b4HJx5q+oseexIaVOwP1tCYElUE26xxERN0BfnWElDE
	5zWhEDD8FoK2gEmTPTYbE=
X-Gm-Gg: AZFdTZdQpx5dunCiOrZ+SVNC5bUSS5WqgRvYo3Zn9MBeet1+FG70PP6BaA7DjW6orwq
	Wr+6/3nwrj9t9GExBt/3acW33hFKGJCB6ymWWCIVjf5eiCbNjXMVms9H66SpAe1E93COFzFcic2
	yt10GVQWoUcAlaH6nxYRfOX7nQ5oarM7tycFVs14IAZUf55jE/5xgctLUDjb4LUwnIzQyfm0mAN
	HZY5e0sQnB6zZu4b/Fm5gDTJx5wAotlLz1vfpMymBH7EaeF/SzM+eUrV6ZAhAqyzRIDIc/ran3R
	BhfZWnG2ZM2g0kDVyoPYQ4YxQy70un/z+B/tJrQeQSmQWPdBjB9t7eqExxeiNXvT7TkcJPa/FS3
	XC261b9iQWyzGsxiFLN6iOAbO+QndvyQdhiuDYBUzePSSoOxc1IIok6eTCXjyjg10q2AMdUuMxr
	EqQaOKGoglpATpxsVTpgyTbnrpqTyn39MC6jxy1YteA6cDqczRgBQuR+YOOyCU8FWS2KxCSNOd
X-Received: by 2002:a05:620a:2a05:b0:949:f8bf:b6e9 with SMTP id af79cd13be357-955a225818emr3042806685a.25.1798370629831;
        Sun, 27 Dec 2026 03:23:49 -0800 (PST)
X-Received: by 2002:a05:620a:2a05:b0:949:f8bf:b6e9 with SMTP id af79cd13be357-955a225818emr3042804885a.25.1798370629266;
        Sun, 27 Dec 2026 03:23:49 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5bf512517sm2859210e87.80.2026.12.27.03.23.45
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:23:46 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH] iio-sensor-proxy: add recipe
Date: Sun, 27 Dec 2026 13:23:44 +0200
Message-ID: <20261227112345.3846844-1-dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: Lgu6UQywWhPOCv0ENvJEdpyYeRpe88c1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA0NSBTYWx0ZWRfX+14mTQiDQQde
 72a/GAlfSDxupSZBFxkpGAqU4pfEDeqNVHWs6i8Ys/BAlkFcC9BggstdR4ZIrqq8sIDL/8JEU0W
 Z9l51cP+dnwOXXcvdsG88/VcCtNGf7xDiH6FyhocV7HROIHE8qlkc8SxiIWa8cKDgj/s4Fyv1To
 m2KsKelUqjQC/6gUMNIF8WQDlsAkGQrN/nIVdYP7SH/m9H0ShOR0kmyipmP7cBs8tKV3/0mLIjJ
 jsX9duux/tKQGlpbsahNELNLmddFYbh2w8vPXpUqcVPjVzfecgh/pcaY9q8/4KvRoYROsBnt+IL
 TM8dT1AL81fbubf2Ppdp/502gOdZ3XKT132wgRYH6JzPzHzXtYRDSbsF6T2suwhVzK8bpr4H6KX
 ZLGit9tt9sT6ZPQaZV9ANSTVe04o2PQdKZirEzpgahK9gaelrBO/PK+q1TmIy98dK+8dEg+xxBO
 6sJdb7CNrH22c63lvEw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA0NSBTYWx0ZWRfXwTdYz9kMejLc
 mkt+teGP7qR6tfvpo6OfAa9JJfdxQugnaOjwwU51QhB6hZarkEi6FE5a07M9FgaYaPgcp7EQmzC
 zOgq527dwjtO+syS1rfw0nFvWmPRN6s=
X-Proofpoint-ORIG-GUID: Lgu6UQywWhPOCv0ENvJEdpyYeRpe88c1
X-Authority-Analysis: v=2.4 cv=G/OJgNk5 c=1 sm=1 tr=0 ts=6b30f547 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=e5mUnYsNAAAA:8 a=EUspDBNiAAAA:8
 a=TPzwWkJThXUG14lAvhAA:9 a=NFOGd7dJGGMPyQGDc5-O:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 impostorscore=0 spamscore=0 adultscore=0 clxscore=1011
 lowpriorityscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270045
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 11:23:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135083
Content-Type: text/plain; charset="utf-8"

GNOME's mutter, gnome-settings-daemon and gnome-control-center and
geoclue already talk to net.hadess.SensorProxy for automatic screen
rotation, automatic backlight brightness and the compass heading, but
nothing provides the service. Add iio-sensor-proxy, which exports the
accelerometer, light, compass and proximity sensors over D-Bus.

The ssc PACKAGECONFIG adds the sensors behind the Qualcomm DSPs through
libssc, which is provided by meta-qcom, so it is off by default.

AI-Generated: Uses Claude Code
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../iio-sensor-proxy/iio-sensor-proxy_3.9.bb  | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 meta-oe/recipes-support/iio-sensor-proxy/iio-sensor-proxy_3.9.bb

diff --git a/meta-oe/recipes-support/iio-sensor-proxy/iio-sensor-proxy_3.9.bb b/meta-oe/recipes-support/iio-sensor-proxy/iio-sensor-proxy_3.9.bb
new file mode 100644
index 000000000000..2bc880302246
--- /dev/null
+++ b/meta-oe/recipes-support/iio-sensor-proxy/iio-sensor-proxy_3.9.bb
@@ -0,0 +1,33 @@
+SUMMARY = "IIO sensors to D-Bus proxy"
+DESCRIPTION = "iio-sensor-proxy exports accelerometers, ambient light sensors, \
+compasses and proximity sensors over D-Bus. Desktop components use it for \
+automatic screen rotation, automatic backlight brightness and compass heading."
+HOMEPAGE = "https://gitlab.freedesktop.org/hadess/iio-sensor-proxy"
+BUGTRACKER = "https://gitlab.freedesktop.org/hadess/iio-sensor-proxy/-/issues"
+SECTION = "base"
+LICENSE = "GPL-3.0-only"
+LIC_FILES_CHKSUM = "file://COPYING;md5=d32239bcb673463ab874e80d47fae504"
+
+DEPENDS = "glib-2.0 glib-2.0-native libgudev polkit"
+
+SRC_URI = "git://gitlab.freedesktop.org/hadess/iio-sensor-proxy.git;protocol=https;branch=master;tag=${PV}"
+SRCREV = "0085ddf8ecb173a1c5fcf2344aa40e561125354f"
+
+inherit meson pkgconfig features_check
+
+REQUIRED_DISTRO_FEATURES = "systemd polkit"
+
+PACKAGECONFIG ??= ""
+PACKAGECONFIG[ssc] = "-Dssc-support=enabled,-Dssc-support=disabled,libssc"
+
+EXTRA_OEMESON = " \
+    -Dudevrulesdir=${nonarch_base_libdir}/udev/rules.d \
+    -Dsystemdsystemunitdir=${systemd_system_unitdir} \
+"
+
+FILES:${PN} += " \
+    ${datadir}/dbus-1/system.d \
+    ${datadir}/polkit-1/actions \
+    ${nonarch_base_libdir}/udev/rules.d \
+    ${systemd_system_unitdir} \
+"
-- 
2.47.3

