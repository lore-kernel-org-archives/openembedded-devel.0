Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.36136.1796056333235572111
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 08:32:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=rZcu1QST;
 spf=pass (domain: gmail.com, ip: 74.125.82.49, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-170135e43c7so2906575c88.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:32:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056333; x=1796661133; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6n6qRO/dKuen29AW7OgmbKojHWS6LI5q9LEO3BUTxBw=;
        b=rZcu1QSTMbxir4BfGDXRqBC/YdgJMF8/j6f6tyzMpUhUDK0tTX3Q2TJLC8+S+gBtlA
         NdYk8BwgBsCxVtdIAUFyyKgyZAJBDHBMZkQlYX5TQiswUkD077qtUucXHw2OLK9o/Trw
         lN/tYxGQKVZWNJYj45yjH0fz8kRyZRoj3KTFwvpggAFik+ipT3nHhANdWdnn/FW0igaz
         OP76fdSmiClbrVkXuMK1nsAD4pwm7Xm4xvYvCWptutO+oPRJDeI81QAaxW8zUCLjDdu+
         aGW6sSbbQSN2NlPN0Bg9OqNu2Bp4fZJW0Ki5P8+i1S12Ljv4sT56pI28MO2axBfExibT
         DWBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056333; x=1796661133;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6n6qRO/dKuen29AW7OgmbKojHWS6LI5q9LEO3BUTxBw=;
        b=EY15ph80HeZzuHuCYkTofnz1IpqesY2RJFKMj95nCR8+/rGs2OCnwtzrEKt/uDx5YF
         ALLDOBD8G9VZX+eVQux8kewl9l3ovhcFwv8ZUx/i4HmPZ1TJGTm02j4vTFg3ezZareNT
         FYXj6BbkRG7MD9DtPmM6g09A5FK4AsnoChStbqOK3tcCawbzOzdGTiPwaZcQL0nYLmvw
         /4J1D0Qhrgm0qie+J8fjbkSvcEJ/86cD6WacZpMHeZYSw3JbKXAT92DUk6CLM9IHrKLA
         JgWJZqWn/vxvPbxM8GsgH9ooyn7L5kb+WfNCx1Vj6GDyvwKkjrBLaSU1Q7hEsxovrgSR
         40Zw==
X-Gm-Message-State: APuU4Z/eDgzqe4oSc0WKMUbmvLu084wZzQygljZqO3J5b2/CmYpT+1m0
	my/1Fdv8nykxlYSW0pk7oNtaSCSgFPjm6K6PT9XlxGCCqIpy41+NAp4LDQTWHvuO
X-Gm-Gg: AZFdTZfgb1vSI4BLUGYsVVMo4m1xhKKHhVo8P3YvKjDQx7a1gLi1ehGuK+ZtHnLgM0P
	F7d09uKDUKV/gGkQq51vcFyMBsGVSCV3NEz+yVzjGFn6k4USojefwhM4zGrqk6nYsgvA3pEUeEt
	cORywKbOgCaO25Q85AYROSsp6zE+dGYYMBi6rQbMKSlS0fpqF2KvLbEfhhSCnP9oaLRsXfVOpBh
	RpFWiV9el00DDvCzzzBWqoJEI4e0ixrywPxc/KSjunnu+iZIbMPwsxqGqfHblDEGo5NMvcURFS1
	ZQtoCOP9zrMNGurBh1YU85aXN8lSjwiXXAq7v2R9FTcM2GSMlnuB+boMKtsSADETyZBm38UW6s3
	9urcjl3xAJLGoHY45NVSfFKDtHejZwFd5L+BtBu+hMcp5UsNYV0yQAYxpQbt/gnnXPp07/b+2QG
	RJnmJb/Y/0kVzCErrQvIeO5sLpjP74g2WPLewLXF/NHiJ6GRPZa3aD6oh930si/JptV8KDajqLK
	MhRr1le1dWzmG9aVM8jk5GaZMv0FGb/6NQBTqaicUKkeDzcOO82OiQVnkSgXZtkv7m3DMyQaXyy
	muDePZyPr3yOg/59g+NLkeABjLAqeVZa0JFJ0K4f1bqFcnrzvE9h9Ulbapoy6YFdYTsZb9HzznF
	wLB4ISVT4QDcYSe5G7lAQ1QffEhbjaOAvlwXjCLe1zIdFOkegAJC1RXd/aV9BD9F6Csmwj2E6LS
	rTm8B9DmBO+u5L0p84b9l24GuPOxpqfhvT37Cb1NKISAyK+Xy+AC/uAjTB6rm8/LpI95Sd676EW
	ewijPdnj9VVV+XX5Ao0nqzafRW3muH3oPmeoBXTgKisQSaCFEM0X53jZezCCYoxaJAcTrhv8VDi
	kBDc
X-Received: by 2002:a05:7022:285:20b0:1a9:f97a:34d with SMTP id a92af1059eb24-1b5763bcdc0mr23823203c88.13.1796056332270;
        Mon, 30 Nov 2026 08:32:12 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm79143312c88.12.2026.11.30.08.32.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:32:11 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 14/15] ot-br-posix: upgrade 0.3.0+git -> 2026.11.0
Date: Mon, 30 Nov 2026 08:31:50 -0800
Message-ID: <20261130163151.1629071-15-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130163151.1629071-1-khem.raj@oss.qualcomm.com>
References: <20261130163151.1629071-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 16:32:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133554
Content-Type: text/plain; charset="utf-8"

Upstream now makes monthly date releases; build the v2026.11.0 tag.

Replace gitsm with git entries for every submodule (recursively), pinned
at the revisions the tag records: openthread, its mbedtls (v3.6.5) and
mbedtls-framework, cJSON and cpp-httplib (v0.19.0). mbedtls became a
submodule of openthread in this range, and its CMake refuses to configure
without the framework submodule. Pass OTBR_VERSION so the version does
not come from git describe.

Notable changes since cb0bfde934ad (63 commits):
- REST: listen on a unix socket, Enhanced Route TLV in network
  diagnostics, pending dataset via MGMT_PENDING_SET
- firewall: nftables table named after the Thread interface, IPv4 left
  out of the ingress filter, nat_forward chain dropped, table reinstalled
  when deleted externally
- agent: NAT44 masquerade only with NAT64; stderr logging when syslog is
  disabled
- mDNS/DNS-SD fixes, netlink ACK verification, D-Bus GetAll handling
  of failing properties
- openthread moved to v2026.11.0 era main

The existing patches still apply.

License-Update: Add the mbedtls license (Apache-2.0); it is built and
linked in statically, but was not listed.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...-posix_git.bb =3D> ot-br-posix_2026.11.0.bb} | 26 +++++++++++++++----
 1 file changed, 21 insertions(+), 5 deletions(-)
 rename meta-networking/recipes-connectivity/openthread/{ot-br-posix_git.bb=
 =3D> ot-br-posix_2026.11.0.bb} (63%)

diff --git a/meta-networking/recipes-connectivity/openthread/ot-br-posix_gi=
t.bb b/meta-networking/recipes-connectivity/openthread/ot-br-posix_2026.11.=
0.bb
similarity index 63%
rename from meta-networking/recipes-connectivity/openthread/ot-br-posix_git=
.bb
rename to meta-networking/recipes-connectivity/openthread/ot-br-posix_2026.=
11.0.bb
index 556dd4e4f4..cdf0a124e1 100644
--- a/meta-networking/recipes-connectivity/openthread/ot-br-posix_git.bb
+++ b/meta-networking/recipes-connectivity/openthread/ot-br-posix_2026.11.0=
.bb
@@ -3,23 +3,38 @@
 # SPDX-License-Identifier: Apache-2.0
 SUMMARY =3D "OpenThread Border Router"
 SECTION =3D "net"
-LICENSE =3D "BSD-3-Clause AND MIT"
+LICENSE =3D "BSD-3-Clause AND MIT AND Apache-2.0"
 LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D87109e44b2fda96a8991f27684a7349=
c \
                     file://third_party/cJSON/repo/LICENSE;md5=3D218947f77e=
8cb8e2fa02918dc41c50d0 \
                     file://third_party/cpp-httplib/repo/LICENSE;md5=3D1321=
bdf796c67e3a8ab8e352dd81474b \
                     file://third_party/openthread/repo/LICENSE;md5=3D543b6=
fe90ec5901a683320a36390c65f \
+                    file://third_party/openthread/repo/third_party/mbedtls=
/repo/LICENSE;md5=3D379d5819937a6c2f1ef1630d341e026d \
                     "
 DEPENDS =3D "autoconf-archive dbus readline jsoncpp boost libnetfilter-que=
ue protobuf protobuf-native"
-SRCREV =3D "cb0bfde934ad7519610a63b75c067f8d7601fe21"
-PV =3D "0.3.0+git"
-
-SRC_URI =3D "gitsm://github.com/openthread/ot-br-posix.git;protocol=3Dhttp=
s;branch=3Dmain \
+OT_DIR =3D "${BB_GIT_DEFAULT_DESTSUFFIX}/third_party/openthread/repo"
+SRC_URI =3D "git://github.com/openthread/ot-br-posix.git;protocol=3Dhttps;=
branch=3Dmain;tag=3Dv${PV};name=3Dotbr \
+           git://github.com/openthread/openthread.git;protocol=3Dhttps;bra=
nch=3Dmain;name=3Dopenthread;destsuffix=3D${OT_DIR} \
+           git://github.com/Mbed-TLS/mbedtls.git;protocol=3Dhttps;branch=
=3Dmbedtls-3.6;name=3Dmbedtls;destsuffix=3D${OT_DIR}/third_party/mbedtls/re=
po \
+           git://github.com/Mbed-TLS/mbedtls-framework.git;protocol=3Dhttp=
s;branch=3Dmain;name=3Dmbedtlsfw;destsuffix=3D${OT_DIR}/third_party/mbedtls=
/repo/framework \
+           git://github.com/DaveGamble/cJSON.git;protocol=3Dhttps;branch=
=3Dmaster;name=3Dcjson;destsuffix=3D${BB_GIT_DEFAULT_DESTSUFFIX}/third_part=
y/cJSON/repo \
+           git://github.com/yhirose/cpp-httplib.git;protocol=3Dhttps;branc=
h=3Dmaster;name=3Dhttplib;destsuffix=3D${BB_GIT_DEFAULT_DESTSUFFIX}/third_p=
arty/cpp-httplib/repo \
            file://0001-cmake-Disable-nonnull-compare-warning-on-gcc.patch \
            file://default-cxx-std.patch \
            file://0001-x509_crt-Zero-initialize-mbedtls_x509_time-at-decla=
r.patch;patchdir=3Dthird_party/openthread/repo \
            file://0001-posix-backtrace-Reference-sCrashCallback-on-non-gli=
.patch;patchdir=3Dthird_party/openthread/repo \
            "
=20
+# Submodules (recursively) listed in .gitmodules, at the revisions v${PV} =
pins
+SRCREV_otbr =3D "76fb21d666a41050b43f8eaabc30e71d9d75d9fd"
+SRCREV_openthread =3D "ecd308b4a00f76d643b352f8f5c4ffc287bb33a2"
+# v3.6.5
+SRCREV_mbedtls =3D "e185d7fd85499c8ce5ca2a54f5cf8fe7dbe3f8df"
+SRCREV_mbedtlsfw =3D "457996474728cb8e968ed21953b72f74d2f536b2"
+SRCREV_cjson =3D "cf97c6f066d81fdbba4ef722cfd327bbbba2365c"
+# v0.19.0
+SRCREV_httplib =3D "03cf43ebaa55f27a2778bed870ea3549f7e84e2c"
+SRCREV_FORMAT =3D "otbr"
+
 UPSTREAM_CHECK_GITTAGREGEX =3D "^v(?P<pver>\d+(\.\d+)+)$"
=20
 SYSTEMD_SERVICE:${PN} =3D "otbr-agent.service"
@@ -59,6 +74,7 @@ EXTRA_OECMAKE =3D "-DBUILD_TESTING=3DOFF \
                  -DOT_DHCP6_CLIENT=3DON \
                  -DOT_DHCP6_SERVER=3DON \
                  -DCMAKE_POLICY_VERSION_MINIMUM=3D3.5 \
+                 -DOTBR_VERSION=3D${PV} \
                  "
=20
 RDEPENDS:${PN} =3D "iproute2 ipset"
