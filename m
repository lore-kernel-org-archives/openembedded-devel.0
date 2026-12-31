Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.34425.1798721612793242625
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 04:53:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=T1i3QxK3;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a3a7cb097so15047041eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 04:53:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721612; x=1799326412; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5NrrOm+sO3FXA06aqJyST+DFwr4Q1caIFgWFuZL8RlQ=;
        b=T1i3QxK3WCxfba/NLTe95fkH3DxQLeVzqEyawbqZSfbz7RvYCuq6i3j7A3103zO9aQ
         t2c8Ew8qyLAL2dyde5XLkLkxiPin9/ifgxd0y1YN3tODJfZAHsV4p9uC//PWuj9wPiD+
         hYgaS9HloSeY4qa8cVhEshnAldeWjdJkGwJXVe70e3radyQEuTdESCgi4Bw+IimC4sWv
         yYcbdAwZAx4kNFfgoGBIesR/QokUC7cKwcQTrTjHvH5QZgjw1GEeVByQ9XBnb2Kg1/op
         LJfTLyccr6LpRKTMxh95zXzP7Eu/xaaeshx4JyLTO9V5pboXkQ/OVKhfxsxjtpMiBTT0
         TVlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721612; x=1799326412;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5NrrOm+sO3FXA06aqJyST+DFwr4Q1caIFgWFuZL8RlQ=;
        b=ddl/JqkNXuCrJLEMEAvlcfSwh9xYvfQDZxRTDIbignxtTEN6LrhO75jREUDginuPJn
         y9NX8GhND84cMJxeOghZhORpec0o3n1PbCLleFHX/Fa/qdy/o9h0NYkDn7J6lEVvcEFc
         N+riRIAJz6ZWgQ1nWYHY+E/hqsHRIUaX8fnqyC1cVngVxTuqopHjVtbbjwQshLhcedu2
         eFdPH+/FK+q6X2BK1wNcQW/bbVxxzPEmUwAgqECqwv+FSXYHq00EfUNxCJ4kAcNiNbMR
         M9vfn4/MrWgdN7YmdQcFpYpfdDd8XZObsKV7jLjAEwdndAq1DtpYWECDkHkoOlBxJ3Yq
         FbUA==
X-Gm-Message-State: AB4q+uGLqbvej+AESO/81TxgfaGJhCdcjFXxaCYyn9bZFFIzheuGK1E2
	CcQeF1Kpr3onOpHJJAwe54EPS8s7vJDe1biRvuW3lgHbdOsKPcPsCaeDHgzBg1rr/a0=
X-Gm-Gg: AZFdTZernyGbaYqIjYlT90UzCB7JabR0V0GY0U8T24sERuzdBUknfBxJQgjIiDwVb9T
	LruQboNU5hLMK2Em1AdA6yckr3zz3QMQoE+lV1zjW7ERMtecn/UAhKFZB7e5/frReiSypklGNm7
	GL3A2lcHBj5hApIMAIemRl1O4oieGgIz5Q0uprpgRZHvJTi47j/nAbGWpiw/wyECYXzLcEx/V0P
	Is05gxfHsJsfsaa0bHBCSCJiL1DuWbeZYHJUGOvNIDnIk4uFj61NjiC3qI0qw+QxkGqwagW+xvq
	KqxdG9wlHfPkD6qaW77Uu+Q/bluBdLyvjrBFV6gMys4TrG9g5zVknlFVSUpUgBWQMuE2ne/FJPP
	QyYLmqJqx6s63ucJpk4BhC+hddvA7lhT6YQD1Ng0pC29gIcwR6+mKukwQS7xQOhNykzHGT8pAej
	h+HYmCQU95PS6hij4T3ZXavbW7jK/iz/HvJnAhSDaALwvHh+pDxrBoP1NIgRg4y4EI27icXzt1F
	u1+C/f9D+Xa7ATZf67mr/jpuBT3R5at2Xw3XIlIEDpQf6jhUYGmkMYcyl3xvos+aHRKOoxJRdIZ
	X9e3yCvChuwr0NzprKtAxkakX2EK3bKdH1qJVD04XPsV545reJv9BnL/JgBYnN2oWjY1z2uzQ8l
	P7CMfQDHTPPBYZzpI4e7hNNpqPEE4dXCW+RrGpD5SEJliI1Xs3L0b36mqj3Pi2Mis+WZveEhTm7
	7jMx0AAkNN5SXkqh+Xo+SKcWXERtnaTD09IaNAoalczN4Xa4c62GbbplAecqi4Xcqf1KG/iDC53
	l+BXm+iVpPqazVVULpurNeu04VHSQ1k1GR1VIyxUTdJfpZ1gVdqXxKmHSVgJd132b5yzaV2CDcw
	/ZZ04U/d3JdMEvtsttnxgCTvxQ==
X-Received: by 2002:a05:7300:d507:b0:38a:1ad7:f51e with SMTP id 5a478bee46e88-38b145b4e78mr43738319eec.0.1798721612179;
        Thu, 31 Dec 2026 04:53:32 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm52376129eec.10.2026.12.31.04.53.31
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:53:31 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 07/11] pcsc-lite: Upgrade 2.5.5 -> 2.5.6
Date: Thu, 31 Dec 2026 04:53:20 -0800
Message-ID: <20261231125324.167838-8-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231125324.167838-1-khem.raj@oss.qualcomm.com>
References: <20261231125324.167838-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 12:53:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135216
Content-Type: text/plain; charset="utf-8"

pcscd no longer exits automatically when a client has just connected.
Without the systemd pkg-config file the sysusers.d file is installed to
/usr/lib/sysusers.d instead of /usr/sysusers.d, so remove it from there on
sysvinit.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{pcsc-lite_2.5.5.bb => pcsc-lite_2.5.6.bb}         | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)
 rename meta-oe/recipes-support/pcsc-lite/{pcsc-lite_2.5.5.bb => pcsc-lite_2.5.6.bb} (84%)

diff --git a/meta-oe/recipes-support/pcsc-lite/pcsc-lite_2.5.5.bb b/meta-oe/recipes-support/pcsc-lite/pcsc-lite_2.5.6.bb
similarity index 84%
rename from meta-oe/recipes-support/pcsc-lite/pcsc-lite_2.5.5.bb
rename to meta-oe/recipes-support/pcsc-lite/pcsc-lite_2.5.6.bb
index 39fb307585..08dd6d22dc 100644
--- a/meta-oe/recipes-support/pcsc-lite/pcsc-lite_2.5.5.bb
+++ b/meta-oe/recipes-support/pcsc-lite/pcsc-lite_2.5.6.bb
@@ -12,7 +12,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=9637dc508442c2f458df6444fca97e09"
 DEPENDS = "autoconf-archive-native flex-native"
 
 SRC_URI = "https://pcsclite.apdu.fr/files/${BP}.tar.xz"
-SRC_URI[sha256sum] = "388142b5908763afacbe8fff25f50f025c30a45697e1314e0a113f2e7e6eee4d"
+SRC_URI[sha256sum] = "4ad7f7a59008f3fc1b9aa13e258794835c0b0f24427e33a93d02b45e4f76a71a"
 
 UPSTREAM_CHECK_URI = "https://pcsclite.apdu.fr/files/"
 UPSTREAM_CHECK_REGEX = "pcsc-lite-(?P<pver>\d+(\.\d+)+)\.tar\.xz"
@@ -48,7 +48,6 @@ FILES:${PN} = "${sbindir}/pcscd \
                ${systemd_system_unitdir}/pcscd.service \
                ${systemd_system_unitdir}/pcscd.socket \
                ${nonarch_libdir}/sysusers.d \
-               ${exec_prefix}/sysusers.d \
                ${sysconfdir}/default/pcscd"
 FILES:${PN}-lib = "${libdir}/libpcsclite*${SOLIBS}"
 FILES:${PN}-dev = "${includedir} \
@@ -66,12 +65,7 @@ do_install:append() {
     rm -rf ${D}${datadir}/metainfo
     # In sysvinit environments, remove all systemd-related files
     if ${@bb.utils.contains('DISTRO_FEATURES', 'systemd', 'false', 'true', d)}; then
-        # pcsc-lite installs pcscd-sysusers.conf into systemd's sysusersdir when
-        # the systemd pkg-config variable is available (${libdir}/sysusers.d),
-        # and falls back to ${exec_prefix}/sysusers.d otherwise. Drop both so the
-        # file is not left unpackaged (installed-vs-shipped QA).
-        rm -rf ${D}${libdir}/sysusers.d
-        rm -rf ${D}${exec_prefix}/sysusers.d
+        rm -rf ${D}${nonarch_libdir}/sysusers.d
 
         rm -rf ${D}${systemd_system_unitdir}
         rm -rf ${D}${libdir}/systemd
