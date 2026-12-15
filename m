Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.99085.1797338460749765284
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 04:41:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=g7wELcIB;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.44, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so5709305e9.2
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 04:41:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797338459; x=1797943259; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qkhOyFO9f/wXKE1SiOcf+jV/KaUsi20aHaxFWK0Ej2c=;
        b=g7wELcIBUGvWaNAOnXrocM7F1wSnxu7P2OhRxNkx66eu+eTCaLMGTCaaoEM0y8WTDM
         FGkjSuooUekbRg/BNDvHI1+AEMl2SzOB2+gS7KY2GWKwt//qKL81B05X74IPn87knnMp
         22Jgq0VEgS+jR3l2zKV8sOYM3QegI3AwwtPkQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338459; x=1797943259;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=qkhOyFO9f/wXKE1SiOcf+jV/KaUsi20aHaxFWK0Ej2c=;
        b=GzwLWob3KG38wO8JAIBftO20l5VcHADgqAli53cRpn6cEWLl9IghwzC0a1gy7wRuoV
         +OlmhNWTaQdXrzT0hlap+maHr0v3FHcUv7uBQepG6ESlN67gRDRS4wu453zjPPFIo1L+
         4N5tBaF8Z65H9rFdQP8iVhqvQ82HwajB7JhMuSGNLnLH1nLM22Ue8UfNKPihePjvjJHZ
         n3ocYnqTLrhYHFUvxee1IQIYIeq9icZ+Mj7JzaNP05XBh9SwLLArz+c1xliVAZKRMs5B
         sx1U8k6StesDTFXX9dXcaNhELRqPSiHmpQVewtndKfjgceJ5nblpm6lKC6aLiJIpT1WU
         sdxQ==
X-Gm-Message-State: AB4q+uF8zfmDLmPMFwYE3Ka69i39vmK6wtu9JctW7RaimJMz3LG/1zAt
	PwpqTl5RHoBpYufZwbY+2ZO5rhOLxf2SuYd0xPvefMSw+9spr95RX+/BKOpo2fZpbHDDxNbFkX3
	CIbrFyOA=
X-Gm-Gg: AZFdTZcO5LZQ7j244ZeC1ahSLQNzhFV/O9m0zZO7vMw40KmEwYD7HyiSMGBvTVJxVGE
	tOz3XD5KEbJ+8S65RlDzjsDTWa2avl5gBas8u1+WX3iySmqk5oyTZ1iFh72Z7Ge3K+8/KkXx54l
	fMw3qUKVWPpC7v+QNdqc571h4HGr6Gxk+cBC4EHf0l48evvEuYHDCpF02TlMV/SHos3cdUNaTPZ
	31B7of2Gf5FxtfhTb8nfKu5vVlWORue5m5S46JaNKlaTIlfNCSZThP1pylVoCJ0vBVRdzwgpsc3
	IOSfNu/RKru99NXYFigRwTJmk/wAkA447M8B0DlxJ/MQqOrXO2BpwmCu0uawfcOpLrK7KnK0Hww
	lBxUgEBDvmneNPpDElu3mn2PXy+eGF72XttP0RCsmBe+7MD4bF7b1uxLYxuEiDVkku3NboHGMXM
	k5Dyzar9Md/fzz/2PvETNJt2UqfwvXPB+luS/YGbE7TA30bdjt+Ns4PrawCvy9bISwNpJ3NnCyU
	BngE3gBbWGuIcwV5BR/ejUGsd3SAGKVZrx3F8Go7akjl4iUzToQM5oBEqcrbLLDU4tIdVJOJsZg
	UQTVfF4rZ7Y6WDVITG/p+aNJl+doH0AEsUbFLfAayVljyuG70/sA3olH
X-Received: by 2002:a05:600c:4f43:b0:4bc:3399:c9ad with SMTP id 5b1f17b1804b1-4bd8c2eeb82mr41456295e9.13.1797338458916;
        Tue, 15 Dec 2026 04:40:58 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:bee:5c92:494d:deb6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88446966sm75898515e9.0.2026.12.15.04.40.57
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:40:58 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-openembedded] [PATCH 5/9] meta-networking: Use booleans for more variables
Date: Tue, 15 Dec 2026 12:40:46 +0000
Message-ID: <20261215124050.260560-5-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215124050.260560-1-richard.purdie@linuxfoundation.org>
References: <20261215124050.260560-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 12:41:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134461
Content-Type: text/plain; charset="utf-8"

Convert EXCLUDE_FROM_WORLD, INHIBIT_DEFAULT_DEPS, CLEANBROKEN,
UPSTREAM_CHECK_COMMITS and UPSTREAM_VERSION_UNKNOWN to
boolean values to match OE-Core/Bitbake changes.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 .../recipes-connectivity/bluez-tools/bluez-tools_git.bb         | 2 +-
 meta-networking/recipes-connectivity/dhcp/dhcp-relay_4.4.3p1.bb | 2 +-
 .../recipes-connectivity/freeradius/freeradius_3.2.11.bb        | 2 +-
 meta-networking/recipes-connectivity/openthread/wpantund_git.bb | 2 +-
 meta-networking/recipes-connectivity/relayd/relayd_git.bb       | 2 +-
 meta-networking/recipes-connectivity/wowlan-udev/wowlan-udev.bb | 2 +-
 .../recipes-core/images/meta-networking-image-ptest-all.bb      | 2 +-
 .../recipes-core/packagegroups/packagegroup-meta-networking.bb  | 2 +-
 meta-networking/recipes-daemons/postfix/postfix_3.11.8.bb       | 2 +-
 .../recipes-kernel/wireguard/wireguard-module_1.0.20220627.bb   | 2 +-
 meta-networking/recipes-protocols/net-snmp/net-snmp_5.9.5.2.bb  | 2 +-
 meta-networking/recipes-protocols/openflow/openflow_git.bb      | 2 +-
 meta-networking/recipes-protocols/usrsctp/usrsctp_git.bb        | 2 +-
 meta-networking/recipes-support/cim-schema/cim-schema.inc       | 2 +-
 meta-networking/recipes-support/drbd/drbd-utils_9.36.1.bb       | 2 +-
 meta-networking/recipes-support/ncp/libowfat_git.bb             | 2 +-
 meta-networking/recipes-support/ncp/ncp_1.2.4.bb                | 2 +-
 meta-networking/recipes-support/ntimed/ntimed_git.bb            | 2 +-
 meta-networking/recipes-support/pgbouncer/pgbouncer_1.26.1.bb   | 2 +-
 meta-networking/recipes-support/pimd/pimd_2.3.2.bb              | 2 +-
 20 files changed, 20 insertions(+), 20 deletions(-)

diff --git a/meta-networking/recipes-connectivity/bluez-tools/bluez-tools_git.bb b/meta-networking/recipes-connectivity/bluez-tools/bluez-tools_git.bb
index c02d4df7d6..31833ee79a 100644
--- a/meta-networking/recipes-connectivity/bluez-tools/bluez-tools_git.bb
+++ b/meta-networking/recipes-connectivity/bluez-tools/bluez-tools_git.bb
@@ -17,7 +17,7 @@ SRC_URI = "\
 "
 SRCREV = "f65321736475429316f07ee94ec0deac8e46ec4a"
 
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 inherit autotools pkgconfig
 
diff --git a/meta-networking/recipes-connectivity/dhcp/dhcp-relay_4.4.3p1.bb b/meta-networking/recipes-connectivity/dhcp/dhcp-relay_4.4.3p1.bb
index 4c2b4f964b..f249d5bdf5 100644
--- a/meta-networking/recipes-connectivity/dhcp/dhcp-relay_4.4.3p1.bb
+++ b/meta-networking/recipes-connectivity/dhcp/dhcp-relay_4.4.3p1.bb
@@ -24,7 +24,7 @@ SRC_URI[sha256sum] = "0ac416bb55997ca8632174fd10737fd61cdb8dba2752160a335775bc21
 
 # As per https://www.isc.org/download/#DHCP, software has reached EOL (4.4.3-P1 is
 # final), and upstream "4.4.3-P1" can never compare equal to PV 4.4.3p1
-UPSTREAM_VERSION_UNKNOWN = "1"
+UPSTREAM_VERSION_UNKNOWN = True
 
 S = "${UNPACKDIR}/dhcp-4.4.3-P1"
 
diff --git a/meta-networking/recipes-connectivity/freeradius/freeradius_3.2.11.bb b/meta-networking/recipes-connectivity/freeradius/freeradius_3.2.11.bb
index 03749043ef..4469a806a3 100644
--- a/meta-networking/recipes-connectivity/freeradius/freeradius_3.2.11.bb
+++ b/meta-networking/recipes-connectivity/freeradius/freeradius_3.2.11.bb
@@ -303,4 +303,4 @@ RDEPENDS:${PN}-postgresql = "${PN}"
 RDEPENDS:${PN}-python = "${PN}"
 RDEPENDS:${PN}-unixodbc = "${PN}"
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
diff --git a/meta-networking/recipes-connectivity/openthread/wpantund_git.bb b/meta-networking/recipes-connectivity/openthread/wpantund_git.bb
index 4cae66848d..e3434d1f8a 100644
--- a/meta-networking/recipes-connectivity/openthread/wpantund_git.bb
+++ b/meta-networking/recipes-connectivity/openthread/wpantund_git.bb
@@ -19,7 +19,7 @@ SRC_URI = "gitsm://github.com/openthread/wpantund.git;protocol=https;branch=mast
            file://basename.patch \
            "
 
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 inherit pkgconfig perlnative autotools
 
diff --git a/meta-networking/recipes-connectivity/relayd/relayd_git.bb b/meta-networking/recipes-connectivity/relayd/relayd_git.bb
index 4dfb17a726..7f2080bb90 100644
--- a/meta-networking/recipes-connectivity/relayd/relayd_git.bb
+++ b/meta-networking/recipes-connectivity/relayd/relayd_git.bb
@@ -10,7 +10,7 @@ SRC_URI = "git://git.openwrt.org/project/relayd.git;protocol=https;branch=master
 SRCREV = "708a76faa7a1f2f62af83303efea0eb760d99c62"
 PV = "0.0.1+git"
 
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 
 inherit cmake
diff --git a/meta-networking/recipes-connectivity/wowlan-udev/wowlan-udev.bb b/meta-networking/recipes-connectivity/wowlan-udev/wowlan-udev.bb
index 61cba47e33..0c5c8ecaa7 100644
--- a/meta-networking/recipes-connectivity/wowlan-udev/wowlan-udev.bb
+++ b/meta-networking/recipes-connectivity/wowlan-udev/wowlan-udev.bb
@@ -12,5 +12,5 @@ do_install() {
         ${D}${sysconfdir}/udev/rules.d/
 }
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 RDEPENDS:${PN} = "iw udev"
diff --git a/meta-networking/recipes-core/images/meta-networking-image-ptest-all.bb b/meta-networking/recipes-core/images/meta-networking-image-ptest-all.bb
index 31fc4e9fe2..b9f96bd414 100644
--- a/meta-networking/recipes-core/images/meta-networking-image-ptest-all.bb
+++ b/meta-networking/recipes-core/images/meta-networking-image-ptest-all.bb
@@ -17,7 +17,7 @@ do_testimage[depends] = "${@' '.join(['meta-networking-image-ptest-'+x+':do_test
 do_build[depends] = "${@' '.join(['meta-networking-image-ptest-'+x+':do_build' for x in d.getVar('PTESTS_META_NETWORKING').split()])}"
 
 # normally image.bbclass would do this
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 python () {
     if bb.utils.contains('IMAGE_CLASSES', 'testimage', True, False, d):
diff --git a/meta-networking/recipes-core/packagegroups/packagegroup-meta-networking.bb b/meta-networking/recipes-core/packagegroups/packagegroup-meta-networking.bb
index e4541e47db..497f3a4000 100644
--- a/meta-networking/recipes-core/packagegroups/packagegroup-meta-networking.bb
+++ b/meta-networking/recipes-core/packagegroups/packagegroup-meta-networking.bb
@@ -247,6 +247,6 @@ RDEPENDS:packagegroup-meta-networking-support:remove:riscv64 = "memcached"
 RDEPENDS:packagegroup-meta-networking-support:remove:riscv32 = "memcached"
 RDEPENDS:packagegroup-meta-networking-support:remove:libc-musl = "ypbind-mt"
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 # Empty packages, only devel headers and libs
 # Use ntp and not chrony or ntimed
diff --git a/meta-networking/recipes-daemons/postfix/postfix_3.11.8.bb b/meta-networking/recipes-daemons/postfix/postfix_3.11.8.bb
index c20051087a..1ba76b7d50 100644
--- a/meta-networking/recipes-daemons/postfix/postfix_3.11.8.bb
+++ b/meta-networking/recipes-daemons/postfix/postfix_3.11.8.bb
@@ -36,7 +36,7 @@ UPSTREAM_CHECK_REGEX = "postfix-(?P<pver>\d+(\.\d+)+)"
 
 S = "${UNPACKDIR}/postfix-${PV}"
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 BBCLASSEXTEND = "native"
 
diff --git a/meta-networking/recipes-kernel/wireguard/wireguard-module_1.0.20220627.bb b/meta-networking/recipes-kernel/wireguard/wireguard-module_1.0.20220627.bb
index d80bdd87ab..bdf997456a 100644
--- a/meta-networking/recipes-kernel/wireguard/wireguard-module_1.0.20220627.bb
+++ b/meta-networking/recipes-kernel/wireguard/wireguard-module_1.0.20220627.bb
@@ -26,5 +26,5 @@ MODULE_NAME = "wireguard"
 # WireGuard has been merged into Linux kernel >= 5.6 and therefore this compatibility module is no longer required.
 # OE-core post dunfell has moved to use kernel 5.8 which now means we cant build this module in world builds
 # for reference machines e.g. qemu
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
diff --git a/meta-networking/recipes-protocols/net-snmp/net-snmp_5.9.5.2.bb b/meta-networking/recipes-protocols/net-snmp/net-snmp_5.9.5.2.bb
index 48704d020f..454c5368b0 100644
--- a/meta-networking/recipes-protocols/net-snmp/net-snmp_5.9.5.2.bb
+++ b/meta-networking/recipes-protocols/net-snmp/net-snmp_5.9.5.2.bb
@@ -40,7 +40,7 @@ EXTRA_OEMAKE = "INSTALL_PREFIX=${D} OTHERLDFLAGS='${LDFLAGS}' HOST_CPPFLAGS='${B
 
 PARALLEL_MAKE = ""
 CCACHE = ""
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 PACKAGECONFIG ??= "${@bb.utils.filter('DISTRO_FEATURES', 'ipv6 systemd', d)} smux"
 PACKAGECONFIG[des] = "--enable-des, --disable-des"
diff --git a/meta-networking/recipes-protocols/openflow/openflow_git.bb b/meta-networking/recipes-protocols/openflow/openflow_git.bb
index 5e09720f2e..e9f7e00b84 100644
--- a/meta-networking/recipes-protocols/openflow/openflow_git.bb
+++ b/meta-networking/recipes-protocols/openflow/openflow_git.bb
@@ -24,7 +24,7 @@ SRC_URI = "git://github.com/mininet/openflow;protocol=https;branch=master \
            file://0001-Link-in-libexecinfo-if-it-has-backtrace-API.patch \
 "
 
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 CVE_STATUS[CVE-2015-1611] = "not-applicable-config: Not referred to our implementation of openflow"
 CVE_STATUS[CVE-2015-1612] = "not-applicable-config: Not referred to our implementation of openflow"
diff --git a/meta-networking/recipes-protocols/usrsctp/usrsctp_git.bb b/meta-networking/recipes-protocols/usrsctp/usrsctp_git.bb
index ea7cd682ce..c709f330d7 100644
--- a/meta-networking/recipes-protocols/usrsctp/usrsctp_git.bb
+++ b/meta-networking/recipes-protocols/usrsctp/usrsctp_git.bb
@@ -7,7 +7,7 @@ SRC_URI = "git://github.com/sctplab/usrsctp;protocol=https;branch=master \
           "
 
 
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 inherit autotools pkgconfig
 
diff --git a/meta-networking/recipes-support/cim-schema/cim-schema.inc b/meta-networking/recipes-support/cim-schema/cim-schema.inc
index 6cd13bcdac..83f7adbc9d 100644
--- a/meta-networking/recipes-support/cim-schema/cim-schema.inc
+++ b/meta-networking/recipes-support/cim-schema/cim-schema.inc
@@ -8,5 +8,5 @@ provides the actual model descriptions."
 HOMEPAGE = "http://www.dmtf.org/"
 
 # dmtf.org links each schema release only as cim_schema_vNNNN, which the check cannot map to PV
-UPSTREAM_VERSION_UNKNOWN = "1"
+UPSTREAM_VERSION_UNKNOWN = True
 SECTION = "libs"
diff --git a/meta-networking/recipes-support/drbd/drbd-utils_9.36.1.bb b/meta-networking/recipes-support/drbd/drbd-utils_9.36.1.bb
index c89f4c96ed..13915a0cb9 100644
--- a/meta-networking/recipes-support/drbd/drbd-utils_9.36.1.bb
+++ b/meta-networking/recipes-support/drbd/drbd-utils_9.36.1.bb
@@ -75,4 +75,4 @@ FILES:${PN} += "${nonarch_base_libdir}/drbd \
 "
 FILES:${PN}-dbg += "${nonarch_base_libdir}/drbd/.debug"
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
diff --git a/meta-networking/recipes-support/ncp/libowfat_git.bb b/meta-networking/recipes-support/ncp/libowfat_git.bb
index f3fbacfae8..6721850089 100644
--- a/meta-networking/recipes-support/ncp/libowfat_git.bb
+++ b/meta-networking/recipes-support/ncp/libowfat_git.bb
@@ -13,7 +13,7 @@ SRC_URI = "git://github.com/gebi/libowfat;branch=master;protocol=https \
 SRCREV = "60da23b00a37fb2a5fff114eee5bb081d70cad62"
 PV = "0.34+git"
 
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 EXTRA_OEMAKE = "\
     DIET= \
diff --git a/meta-networking/recipes-support/ncp/ncp_1.2.4.bb b/meta-networking/recipes-support/ncp/ncp_1.2.4.bb
index 38dd0892ed..9c7f2b0686 100644
--- a/meta-networking/recipes-support/ncp/ncp_1.2.4.bb
+++ b/meta-networking/recipes-support/ncp/ncp_1.2.4.bb
@@ -11,7 +11,7 @@ SRC_URI = "https://downloads.yoctoproject.org/mirror/sources/${BP}.tar.bz2"
 SRC_URI[sha256sum] = "6cfa72edd5f7717bf7a4a93ccc74c4abd89892360e2e0bb095a73c24b9359b88"
 
 UPSTREAM_CHECK_URI = "http://www.fefe.de/ncp/"
-UPSTREAM_VERSION_UNKNOWN = "1"
+UPSTREAM_VERSION_UNKNOWN = True
 
 EXTRA_OEMAKE = "\
     DIET= \
diff --git a/meta-networking/recipes-support/ntimed/ntimed_git.bb b/meta-networking/recipes-support/ntimed/ntimed_git.bb
index bcec693598..ade89e22ab 100644
--- a/meta-networking/recipes-support/ntimed/ntimed_git.bb
+++ b/meta-networking/recipes-support/ntimed/ntimed_git.bb
@@ -14,7 +14,7 @@ SRC_URI = "git://github.com/bsdphk/Ntimed;branch=master;protocol=https \
 PV = "0.0+git"
 SRCREV = "db0abbb4c80f2ecef6bc5d9639bca5bea28532a2"
 
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 # use adjtimex on musl
 CFLAGS:append:libc-musl = " -Dntp_adjtime=adjtimex"
diff --git a/meta-networking/recipes-support/pgbouncer/pgbouncer_1.26.1.bb b/meta-networking/recipes-support/pgbouncer/pgbouncer_1.26.1.bb
index f4eaca0f44..da506b1e70 100644
--- a/meta-networking/recipes-support/pgbouncer/pgbouncer_1.26.1.bb
+++ b/meta-networking/recipes-support/pgbouncer/pgbouncer_1.26.1.bb
@@ -21,7 +21,7 @@ DEPENDS = "libevent"
 
 inherit autotools-brokensep pkgconfig systemd update-rc.d useradd
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 EXTRA_AUTORECONF += "-I ${S}/lib/m4"
 
diff --git a/meta-networking/recipes-support/pimd/pimd_2.3.2.bb b/meta-networking/recipes-support/pimd/pimd_2.3.2.bb
index 9482c22a0c..fa521f31f8 100644
--- a/meta-networking/recipes-support/pimd/pimd_2.3.2.bb
+++ b/meta-networking/recipes-support/pimd/pimd_2.3.2.bb
@@ -16,7 +16,7 @@ inherit autotools-brokensep update-alternatives
 # The shipped Makefile "include config.mk" which is only created by configure,
 # so the "make clean" run by autotools_preconfigure fails before configure has
 # run. Skip that pre-configure clean.
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 do_configure() {
     oe_runconf
