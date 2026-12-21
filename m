Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.53859.1797871186106293640
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 08:39:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=YLtcLcLt;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.51, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso42055035e9.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 08:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797871185; x=1798475985; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+yvDjV1W7WznQnBT1WbMjwl7b9RpPFftz2vVmlOkppE=;
        b=YLtcLcLtOWtthf1N34voca5YS/j+6rr7Pu1Q703DHyRfHrLNV/81RjEMFfdyZLnF2Q
         eHlKYLd4nvvRdHj6GoMl8Z2kXG5kzHj4ty5TyrWt/J4+8uTQB9K3z1C0RVhYlmSI6hgT
         L7yYgZbZKsK/MYGXwXhj5BJ2NVtpPh9Z6aZaA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871185; x=1798475985;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+yvDjV1W7WznQnBT1WbMjwl7b9RpPFftz2vVmlOkppE=;
        b=J40SsQjwlHVrN8gDE+hJOLbDfz+7ONuY6LvwWiCAiJrWtZqmUK5tGNpeSnZBTeesNe
         eLag05Lva/C0Prq+FbCpEaZoz7ZKyYnsHK1TXIWq9hPivPd9b2O+pVUpihfojMdvqIfC
         O0c3R2Bt61mR9xxcoL4orzS3ICO3KaUFv1XNzd9G+HvJOFQrhqUYlJN7G1JUJKe/VUQS
         9iIdRLgmKENb3zL0JzNqltjgnvVC1ebC26Op2ZZ8Ba08H5l/DgmA8JOCiOgTxc6kT5cO
         wolVGF5hYGYJSXgrUI9fqWSkT4kYPvRqvV57L8FP/AO9adpceqrwQMTprjnVLoXsISH7
         SgCQ==
X-Gm-Message-State: AB4q+uHwzWtYjlQQ9W0yd6kSQYO2nzRnP+zj6RVbQfXtTO3uClbZWtj7
	YSxIaKRKvUOc1juXa/tseYI3nkxsgC/6isUIU9YX19K8m+Lw5jMmmF6uD6+MNiBy+uJn6uDgG8P
	7Qm90EdA=
X-Gm-Gg: AZFdTZca5CmiKorF/h/45MveNAsYk66+KtjsSyrE9mLPnguOLA/fEcuCf4XN6e791De
	/q012ZOvtsEiLOtoY2mgAcZFDq65DNnU+LoLPa9g1Clx8MyT/ysn5QlS+YMPadJ0r0/eh+AKHey
	1JhlevdH3ueF+jJ48kq2gYWT2b+Uk4+/XuD6XFgDsxaAPhZagXi5OhrjkNX3ixwAENpA0rjcQno
	Rz+CqRGOJzzX+QCdscTfNCmNZJdJ0EsAxaOUAyx5sBloCJB7m1XXbImnwmiCZIcjYtpEnyxKqTj
	SA44mJzFmO1fOC15yI2p9KJoYgd2pDywC+YoP4AaVQnmUKqLKQJwxR3ODhPyXESqcO9HvKGnvZC
	dreVSUWR9uzQOnczA95hFnzYYZk5oLo4cmGgLzLc6nMJTGts4BfDh9rZbvDjgQS68YGiA6gsE41
	jY3pAbUYCSYu7LRUp0VPSBl+XBje7oU6KWueRg/2aCWO8PnPMGP6t7UnAX6Ht7hLXEhtHF+lBtn
	LpUbp4tUtH/OVchV1T+EqUGRbLsvj6nenmPdO4jaqQ0z16w5SpxakoMmXGWKOilvkd5bBK+IFZb
	rdxN93Yn/XufkuYgLtV3NoEMrvnEuzw7bFGaWSd+5ZWQSFiINxnOnUX6160lG3gEVtlcZL0cHhs
	e6g==
X-Received: by 2002:a05:600c:4e02:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bdb256b6b3mr123360065e9.9.1797871184551;
        Mon, 21 Dec 2026 08:39:44 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:5f8e:b058:c86:3e2f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm115636105e9.10.2026.12.21.08.39.43
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:39:43 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-openembedded] [PATCH 4/7] meta-networking: Use booleans for boolean variables
Date: Mon, 21 Dec 2026 16:39:36 +0000
Message-ID: <20261221163939.1258362-4-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261221163939.1258362-1-richard.purdie@linuxfoundation.org>
References: <20261221163939.1258362-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 16:39:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134793
Content-Type: text/plain; charset="utf-8"

Convert ALLOW_EMPTY, DEBIAN_NOAUTONAME and NOAUTOPACKAGEDEBUG to use boolean
values.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 .../recipes-connectivity/nanomsg/nanomsg_1.3.0.bb           | 2 +-
 .../networkmanager/networkmanager_1.58.1.bb                 | 4 ++--
 meta-networking/recipes-connectivity/samba/samba_4.25.4.bb  | 6 +++---
 meta-networking/recipes-daemons/postfix/postfix_3.11.8.bb   | 2 +-
 meta-networking/recipes-filter/ulogd2/ulogd2_2.0.9.bb       | 4 ++--
 .../recipes-protocols/net-snmp/net-snmp_5.9.5.2.bb          | 6 +++---
 meta-networking/recipes-support/libldb/libldb_2.9.2.bb      | 2 +-
 meta-networking/recipes-support/ncp/libowfat_git.bb         | 2 +-
 meta-networking/recipes-support/ndisc6/ndisc6_1.0.9.bb      | 2 +-
 meta-networking/recipes-support/ntimed/ntimed_git.bb        | 2 +-
 .../recipes-support/spice/spice-protocol_0.14.5.bb          | 2 +-
 .../recipes-support/strongswan/strongswan_6.2.0.bb          | 6 +++---
 12 files changed, 20 insertions(+), 20 deletions(-)

diff --git a/meta-networking/recipes-connectivity/nanomsg/nanomsg_1.3.0.bb b/meta-networking/recipes-connectivity/nanomsg/nanomsg_1.3.0.bb
index 94bc117643..d62fcca462 100644
--- a/meta-networking/recipes-connectivity/nanomsg/nanomsg_1.3.0.bb
+++ b/meta-networking/recipes-connectivity/nanomsg/nanomsg_1.3.0.bb
@@ -25,7 +25,7 @@ EXTRA_OECMAKE = " -DNN_ENABLE_DOC=OFF \
                 "
 
 # we don't want nanomsg-tools to be renamed to libnanomsg-tools
-DEBIAN_NOAUTONAME:${PN}-tools = "1"
+DEBIAN_NOAUTONAME:${PN}-tools = True
 
 do_install_ptest(){
     install -d ${D}/${PTEST_PATH}/tests
diff --git a/meta-networking/recipes-connectivity/networkmanager/networkmanager_1.58.1.bb b/meta-networking/recipes-connectivity/networkmanager/networkmanager_1.58.1.bb
index 1ee23b5839..15f6332d0a 100644
--- a/meta-networking/recipes-connectivity/networkmanager/networkmanager_1.58.1.bb
+++ b/meta-networking/recipes-connectivity/networkmanager/networkmanager_1.58.1.bb
@@ -173,7 +173,7 @@ FILES:${PN}-cloud-setup = " \
     ${libdir}/NetworkManager/dispatcher.d/no-wait.d/90-nm-cloud-setup.sh \
 "
 RDEPENDS:${PN}-cloud-setup += "${PN}-daemon"
-ALLOW_EMPTY:${PN}-cloud-setup = "1"
+ALLOW_EMPTY:${PN}-cloud-setup = True
 SYSTEMD_SERVICE:${PN}-cloud-setup = "${@bb.utils.contains('PACKAGECONFIG', 'cloud-setup', 'nm-cloud-setup.service nm-cloud-setup.timer', '', d)}"
 
 SUMMARY:${PN}-nmcli = "NetworkManager command line client"
@@ -288,7 +288,7 @@ ALTERNATIVE_LINK_NAME[resolv-conf] = "${@bb.utils.contains('PACKAGECONFIG','man-
 # Install this package to get all plugins and related dependencies installed. Alternatively just install
 # plugins and related dependencies e.g. by installing networkmanager-wifi or networkmanager-wwan
 # packages to the firmware.
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 RRECOMMENDS:${PN} += "\
     ${@bb.utils.contains('PACKAGECONFIG','adsl','${PN}-adsl','',d)} \
     ${@bb.utils.contains('PACKAGECONFIG','bluez5','${PN}-bluetooth','',d)} \
diff --git a/meta-networking/recipes-connectivity/samba/samba_4.25.4.bb b/meta-networking/recipes-connectivity/samba/samba_4.25.4.bb
index 0e17e81a58..f9fb51bcae 100644
--- a/meta-networking/recipes-connectivity/samba/samba_4.25.4.bb
+++ b/meta-networking/recipes-connectivity/samba/samba_4.25.4.bb
@@ -363,7 +363,7 @@ RDEPENDS:${PN}-client = "\
     ${PN}-pidl \
     "
 
-ALLOW_EMPTY:${PN}-client = "1"
+ALLOW_EMPTY:${PN}-client = True
 
 RDEPENDS:${PN}-server = "\
     ${PN} \
@@ -371,7 +371,7 @@ RDEPENDS:${PN}-server = "\
     registry-tools \
     "
 
-ALLOW_EMPTY:${PN}-server = "1"
+ALLOW_EMPTY:${PN}-server = True
 
 RDEPENDS:${PN}-test = "\
     ctdb-tests \
@@ -384,4 +384,4 @@ pkg_postinst:${PN}-common() {
     fi
 }
 
-ALLOW_EMPTY:${PN}-test = "1"
+ALLOW_EMPTY:${PN}-test = True
diff --git a/meta-networking/recipes-daemons/postfix/postfix_3.11.8.bb b/meta-networking/recipes-daemons/postfix/postfix_3.11.8.bb
index 1ba76b7d50..76d8cb8203 100644
--- a/meta-networking/recipes-daemons/postfix/postfix_3.11.8.bb
+++ b/meta-networking/recipes-daemons/postfix/postfix_3.11.8.bb
@@ -248,4 +248,4 @@ FILES:${PN}-bin += "${localstatedir} ${bindir}/* ${sbindir}/* \
                ${libexecdir}/* ${systemd_unitdir}/*"
 FILES:${PN}-cfg = "${sysconfdir}"
 FILES:${PN}-dbg += "${libexecdir}/postfix/.debug"
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
diff --git a/meta-networking/recipes-filter/ulogd2/ulogd2_2.0.9.bb b/meta-networking/recipes-filter/ulogd2/ulogd2_2.0.9.bb
index 93b35f3238..ed3c5701bc 100644
--- a/meta-networking/recipes-filter/ulogd2/ulogd2_2.0.9.bb
+++ b/meta-networking/recipes-filter/ulogd2/ulogd2_2.0.9.bb
@@ -51,10 +51,10 @@ do_install:append () {
 }
 
 PACKAGES += "${PN}-plugins"
-ALLOW_EMPTY:${PN}-plugins = "1"
+ALLOW_EMPTY:${PN}-plugins = True
 
 PACKAGES_DYNAMIC += "^${PN}-plugin-.*$"
-NOAUTOPACKAGEDEBUG = "1"
+NOAUTOPACKAGEDEBUG = True
 
 CONFFILES:${PN} = "${sysconfdir}/ulogd.conf"
 RRECOMMENDS:${PN} += "${PN}-plugins"
diff --git a/meta-networking/recipes-protocols/net-snmp/net-snmp_5.9.5.2.bb b/meta-networking/recipes-protocols/net-snmp/net-snmp_5.9.5.2.bb
index 454c5368b0..bbec344d27 100644
--- a/meta-networking/recipes-protocols/net-snmp/net-snmp_5.9.5.2.bb
+++ b/meta-networking/recipes-protocols/net-snmp/net-snmp_5.9.5.2.bb
@@ -218,9 +218,9 @@ PACKAGES += "${PN}-libs ${PN}-mibs ${PN}-server ${PN}-client \
 # perl module
 PACKAGES += "${@bb.utils.contains('PACKAGECONFIG', 'perl', '${PN}-perl-modules', '', d)}"
 
-ALLOW_EMPTY:${PN} = "1"
-ALLOW_EMPTY:${PN}-server = "1"
-ALLOW_EMPTY:${PN}-libs = "1"
+ALLOW_EMPTY:${PN} = True
+ALLOW_EMPTY:${PN}-server = True
+ALLOW_EMPTY:${PN}-libs = True
 
 FILES:${PN}-perl-modules = "${libdir}/perl?/*"
 RDEPENDS:${PN}-perl-modules = "perl"
diff --git a/meta-networking/recipes-support/libldb/libldb_2.9.2.bb b/meta-networking/recipes-support/libldb/libldb_2.9.2.bb
index c5699ad189..93dcb410b1 100644
--- a/meta-networking/recipes-support/libldb/libldb_2.9.2.bb
+++ b/meta-networking/recipes-support/libldb/libldb_2.9.2.bb
@@ -58,7 +58,7 @@ EXTRA_OECONF += "--disable-rpath \
 
 PACKAGES =+ "pyldb pyldb-dbg pyldb-dev"
 
-NOAUTOPACKAGEDEBUG = "1"
+NOAUTOPACKAGEDEBUG = True
 
 FILES:${PN} += "${libdir}/ldb/*"
 FILES:${PN}-dbg += "${bindir}/.debug/* \
diff --git a/meta-networking/recipes-support/ncp/libowfat_git.bb b/meta-networking/recipes-support/ncp/libowfat_git.bb
index 6721850089..8e791412f1 100644
--- a/meta-networking/recipes-support/ncp/libowfat_git.bb
+++ b/meta-networking/recipes-support/ncp/libowfat_git.bb
@@ -34,6 +34,6 @@ do_install() {
         MAN3DIR=${mandir}/man3
 }
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 BBCLASSEXTEND = "native nativesdk"
diff --git a/meta-networking/recipes-support/ndisc6/ndisc6_1.0.9.bb b/meta-networking/recipes-support/ndisc6/ndisc6_1.0.9.bb
index 9daedc7754..5d763e42ba 100644
--- a/meta-networking/recipes-support/ndisc6/ndisc6_1.0.9.bb
+++ b/meta-networking/recipes-support/ndisc6/ndisc6_1.0.9.bb
@@ -38,7 +38,7 @@ do_install:append () {
     chmod 4555 ${D}${bindir}/ndisc6
     chmod 4555 ${D}${bindir}/rdisc6
 }
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 # Split into seperate packages since we normal don't want them all
 # The main package is left empty and therefore not created.
diff --git a/meta-networking/recipes-support/ntimed/ntimed_git.bb b/meta-networking/recipes-support/ntimed/ntimed_git.bb
index ade89e22ab..9a53b367bc 100644
--- a/meta-networking/recipes-support/ntimed/ntimed_git.bb
+++ b/meta-networking/recipes-support/ntimed/ntimed_git.bb
@@ -33,7 +33,7 @@ do_install () {
     install -D -m 0755 ntimed-client ${D}${sbindir}/ntimed-client
 }
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 RDEPENDS:${PN} += "ntimed-client"
 
 PACKAGE_BEFORE_PN += "ntimed-client"
diff --git a/meta-networking/recipes-support/spice/spice-protocol_0.14.5.bb b/meta-networking/recipes-support/spice/spice-protocol_0.14.5.bb
index 9ac6833d67..b5b61ec19d 100644
--- a/meta-networking/recipes-support/spice/spice-protocol_0.14.5.bb
+++ b/meta-networking/recipes-support/spice/spice-protocol_0.14.5.bb
@@ -15,6 +15,6 @@ SRC_URI = "git://gitlab.freedesktop.org/spice/spice-protocol.git;protocol=https;
 
 inherit meson pkgconfig
 
-ALLOW_EMPTY:${PN} = "1"
+ALLOW_EMPTY:${PN} = True
 
 BBCLASSEXTEND = "native nativesdk"
diff --git a/meta-networking/recipes-support/strongswan/strongswan_6.2.0.bb b/meta-networking/recipes-support/strongswan/strongswan_6.2.0.bb
index b3b6119ec6..1d3ef1fa50 100644
--- a/meta-networking/recipes-support/strongswan/strongswan_6.2.0.bb
+++ b/meta-networking/recipes-support/strongswan/strongswan_6.2.0.bb
@@ -99,10 +99,10 @@ FILES:${PN}-staticdev += "${libdir}/ipsec/*.a"
 CONFFILES:${PN} = "${sysconfdir}/*.conf ${sysconfdir}/ipsec.d/*.conf ${sysconfdir}/strongswan.d/*.conf"
 
 PACKAGES += "${PN}-plugins"
-ALLOW_EMPTY:${PN}-plugins = "1"
+ALLOW_EMPTY:${PN}-plugins = True
 
 PACKAGE_BEFORE_PN = "${PN}-imcvs ${PN}-imcvs-dbg"
-ALLOW_EMPTY:${PN}-imcvs = "1"
+ALLOW_EMPTY:${PN}-imcvs = True
 
 FILES:${PN}-imcvs = "${libdir}/ipsec/imcvs/*.so"
 FILES:${PN}-imcvs-dbg += "${libdir}/ipsec/imcvs/.debug"
@@ -112,7 +112,7 @@ FILES:${PN}-nm = "${libexecdir}/ipsec/charon-nm ${datadir}/dbus-1/system.d/nm-st
 FILES:${PN}-nm-dbg = "${libexecdir}/ipsec/.debug/charon-nm"
 
 PACKAGES_DYNAMIC += "^${PN}-plugin-.*$"
-NOAUTOPACKAGEDEBUG = "1"
+NOAUTOPACKAGEDEBUG = True
 
 python split_strongswan_plugins () {
     sysconfdir = d.expand('${sysconfdir}/strongswan.d/charon')
