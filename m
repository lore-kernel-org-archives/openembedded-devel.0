Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2397.1796090172926396037
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 17:56:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=CBGlZvHk;
 spf=pass (domain: konsulko.com, ip: 209.85.214.179, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f0621eec70so80764415ad.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 17:56:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796090172; x=1796694972; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c0i14R2nieIsMB4iiZVj0taK6tcwutpD/8sN3ArbM1c=;
        b=CBGlZvHkDQ8s5UEiLlb9tFjACmDDlMauDLfSBe17WCYEbG5p+3MpXv8c7YHz6HfsS/
         8uHkZiLwKVRysIv2QhTLYbmuYzlvyh9iaGU+vqq3pkJpg9weBYxhrbOLYvEolazW9AoX
         0tG+9wTT7ebxdqXah+AORBhiWa6DaGxRJ96Vg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090172; x=1796694972;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c0i14R2nieIsMB4iiZVj0taK6tcwutpD/8sN3ArbM1c=;
        b=Pdk9seIFzZd7u4sAmeZNOUg9ZtgSQPFkNvxNnC6sJGNSS88kMzn89QPsLZf3Usvl6p
         kwlcl5wE1m/6Us8lC8x5Ke/ZbHM5RRijSiXfxSX1H9WSFMYXpr+WiYhk6HEik9trhssE
         eNX+aZG03K8WQ4NaeOhelWQ1EYMoIMlrJMHv2QtNS1plB8LlGkZY+DI2cW/N3bjk3IhH
         cZcXcS3ydR/9bxK47eRqNMzzwF+6eGNFG5SC+Qo5z1esgbb8GqEufxMcw6z0i0CHE636
         TLvaIyVNlUy9eA8oyUhUTNLu4cDn2KiSzA4s2AHQ5RdUzeLNgWwzWQbLuhd3rV1x/t+N
         478g==
X-Gm-Message-State: APuU4Z97zLjv5k2/SOgsYBUcZA9sMFAIKTpOAudAAcaTitlDs48WF+ik
	hIeUFzvbF73FHj+y7eY0gip+cUcaKetEourMeEjvWns0qQ7P/nu7KLFSlwfouPgwRqsvlNXYIxQ
	Wfqjb
X-Gm-Gg: AZFdTZctE850UP4llKQlPhLw7bFF337SCr8/mXui4vjU5zV8GJVe3kHT+DXMvliiL/i
	nBNEznJEeB56KwybUKwZVrQ+U1K60k7fUKMpn3xwPOgniJcUhIVcLhGgsTGjM5zH2rEVlQNuEyf
	LNcXd88uMeaSfCi+9eEu6aFaXC0W3pYg9ygJ+4CZ05QwUgREX4F27WP5Tiqwyf0I2iGSkBRGoVl
	dDm8hEG9yPfZAGB8zwILQSYJlp4k1qHA+dYnC1lmsxm27Zo/0ZtPfHXdLOsXyeMGauI4cTduE+Y
	gGilKIQGU21AnUaapsawkExiYu6Y2FF1UlwWZ51SIUx/ZJPiypmoZmYnrwu0NXF7buaThcmNJAy
	3jG7eziFo74mrVBsxDaZUVE8L46DgXvBEiRezl/d6HKl4FIQWfUeH8wtgWsHohHi6odulwq4JLL
	eLrqQzWmdjj+O92k5xs0OlkY8oiW5qbgH+23lB74tj9QXo30FKscalWUzgfPNmQOXAerZtTtDoI
	wd50CODuHBFPzC9MR4iVs634jxMB1T/clrZKrxwTVyyh5De224mVSEbCYu6lVf4jZXla1t53qid
	nviPgrCcge2xs1CtlJxtiTRcZS2F+pTYTNj3nPxVF7xNbS+ai7JIbtTs+IkqsSLJ4vesVT2Fxeo
	0BnhH9Kg63W3ywKeMr/as75ZytznnlT0Z7aVmIf4zkfn5odUl
X-Received: by 2002:a17:903:a8b:b0:2f0:42b6:eba8 with SMTP id d9443c01a7336-2f042b6ef73mr365431655ad.27.1796090172223;
        Mon, 30 Nov 2026 17:56:12 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm36452035ad.30.2026.11.30.17.56.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:56:11 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-networking][PATCH v2 24/26] openipmi: fix the perl bindings
Date: Mon, 30 Nov 2026 17:54:37 -0800
Message-ID: <20261201015526.1956497-25-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201015526.1956497-1-tim.orling@konsulko.com>
References: <20261130171625.722642-1-tim.orling@konsulko.com>
 <20261201015526.1956497-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 01:56:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133643
Content-Type: text/plain; charset="utf-8"

The perl bindings in openipmi-perl cannot be used:

- They are installed in ${libdir}/perl/vendor_perl, which is not in
  perl's @INC. Install them in ${libdir}/perl5/vendor_perl instead, and
  drop the do_install code that moved ${libdir}/perl5 to
  ${libdir}/perl. cpan-base adds ${libdir}/perl5 to FILES:${PN}, so
  put ${PN}-perl and ${PN}-python before ${PN} in PACKAGES.
- OpenIPMI.so is not linked against the OpenIPMI libraries, and its
  SONAME libOpenIPMI.so.0 hides the real libOpenIPMI.so.0 from the
  dynamic loader, so it fails with undefined symbols. Add a patch that
  links it like the python binding and builds it as a module, and update
  PRIVATE_LIBS to the new SONAME.
- OpenIPMI.pm uses base, DynaLoader and Exporter, but openipmi-perl has
  no RDEPENDS on them or on perl. Found by the perl-rdeps QA check.

Tested on qemux86-64: "use OpenIPMI" works and OpenIPMI::init_posix()
returns 0.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 ...penIPMI.so-against-the-OpenIPMI-libr.patch | 33 +++++++++++++++++++
 .../openipmi/openipmi_2.0.38.bb               | 23 ++++++-------
 2 files changed, 43 insertions(+), 13 deletions(-)
 create mode 100644 meta-networking/recipes-support/openipmi/files/0003-swig-perl-link-OpenIPMI.so-against-the-OpenIPMI-libr.patch

diff --git a/meta-networking/recipes-support/openipmi/files/0003-swig-perl-link-OpenIPMI.so-against-the-OpenIPMI-libr.patch b/meta-networking/recipes-support/openipmi/files/0003-swig-perl-link-OpenIPMI.so-against-the-OpenIPMI-libr.patch
new file mode 100644
index 0000000000..11b7c62b4a
--- /dev/null
+++ b/meta-networking/recipes-support/openipmi/files/0003-swig-perl-link-OpenIPMI.so-against-the-OpenIPMI-libr.patch
@@ -0,0 +1,33 @@
+From: Tim Orling <tim.orling@konsulko.com>
+Subject: [PATCH] swig/perl: build OpenIPMI.so as a module linked against
+ the OpenIPMI libraries
+
+The perl binding is built from libOpenIPMI.la without any LIBADD, so
+OpenIPMI.so has no NEEDED entries for libOpenIPMI and friends and fails
+to load:
+
+  OpenIPMI.so: undefined symbol: i__ipmi_debug_malloc
+
+Link it against the same libraries as the python binding, using the
+perl POSIX OS handler library. Also build it with -module
+-avoid-version like the python binding: otherwise it gets the SONAME
+libOpenIPMI.so.0, so the dynamic loader takes it for the real
+libOpenIPMI.so.0 and never loads that, and libOpenIPMIcmdlang.so.0
+fails with undefined symbols.
+
+Upstream-Status: Pending
+AI-Generated: Uses Claude Code (Claude Opus 5.5)
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+---
+--- a/swig/perl/Makefile.am
++++ b/swig/perl/Makefile.am
+@@ -17,7 +17,8 @@
+ 
+ nodist_libOpenIPMI_la_SOURCES = OpenIPMI_wrap.c
+ libOpenIPMI_la_SOURCES = OpenIPMI_perl.c
+-libOpenIPMI_la_LDFLAGS = -rpath /nowhere -no-undefined
++libOpenIPMI_la_LDFLAGS = -module -avoid-version -rpath /nowhere -no-undefined
++libOpenIPMI_la_LIBADD = $(OPENIPMI_SWIG_LIBS) $(PERL_POSIX_LIB)
+ 
+ OpenIPMI_wrap.c OpenIPMI.pm: $(top_srcdir)/swig/OpenIPMI.i OpenIPMI_lang.i
+ 	$(SWIG) $(DEFS) -perl5 -o OpenIPMI_wrap.c -I$(top_srcdir)/swig/perl $<
diff --git a/meta-networking/recipes-support/openipmi/openipmi_2.0.38.bb b/meta-networking/recipes-support/openipmi/openipmi_2.0.38.bb
index a637b19d20..93bd0745ca 100644
--- a/meta-networking/recipes-support/openipmi/openipmi_2.0.38.bb
+++ b/meta-networking/recipes-support/openipmi/openipmi_2.0.38.bb
@@ -30,6 +30,7 @@ SRC_URI = "${SOURCEFORGE_MIRROR}/openipmi/OpenIPMI-${PV}.tar.gz \
            file://include_sys_types.patch \
            file://0001-Makefile.am-Pass-BUILD_CFLAGS-to-BUILD_CC.patch \
            file://0002-swig-python-OpenIPMI_lang.i-add-py2-py3-C-API-compa.patch \
+           file://0003-swig-perl-link-OpenIPMI.so-against-the-OpenIPMI-libr.patch \
            file://openipmi-helper \
            file://ipmi.service \
            "
@@ -51,21 +52,23 @@ EXTRA_OECONF = "--disable-static \
 PACKAGECONFIG ??= "gdbm"
 PACKAGECONFIG[gdbm] = "ac_cv_header_gdbm_h=yes,ac_cv_header_gdbm_h=no,gdbm,"
 
-PACKAGES += "${PN}-perl ${PN}-python"
-PRIVATE_LIBS:${PN}-perl = "libOpenIPMI.so.0"
+PACKAGES =+ "${PN}-perl ${PN}-python"
+PRIVATE_LIBS:${PN}-perl = "libOpenIPMI.so"
 
 FILES:${PN}-perl = " \
-    ${libdir}/perl/vendor_perl/*/OpenIPMI.pm \
-    ${libdir}/perl/vendor_perl/*/auto/OpenIPMI/OpenIPMI.so \
+    ${libdir}/perl5/vendor_perl/*/OpenIPMI.pm \
+    ${libdir}/perl5/vendor_perl/*/auto/OpenIPMI/OpenIPMI.so \
     "
 
 FILES:${PN}-python = "${PYTHON_SITEPACKAGES_DIR}"
 
 FILES:${PN}-dbg += " \
-    ${libdir}/perl/vendor_perl/*/auto/OpenIPMI/.debug \
+    ${libdir}/perl5/vendor_perl/*/auto/OpenIPMI/.debug \
     ${PYTHON_SITEPACKAGES_DIR}/.debug \
     "
 
+RDEPENDS:${PN}-perl = "perl perl-module-base perl-module-dynaloader perl-module-exporter"
+
 do_configure () {
     # The release tarball lacks ChangeLog, which automake's gnu strictness requires
     touch ${S}/ChangeLog
@@ -83,7 +86,7 @@ do_configure () {
         echo "SAL: libdir = $libdir"
         sed -i -e "/^PERL_CFLAGS/s:-I/usr/local/include:-I${STAGING_INCDIR_NATIVE}:g" $i
         sed -i -e "/^PERL_CFLAGS/s:-I .* :-I ${STAGING_LIBDIR}${PERL_OWN_DIR}/perl5/${@get_perl_version(d)}/${@get_perl_arch(d)}/CORE :g" $i
-        sed -i -e "/^PERL_INSTALL_DIR/s:^PERL_INSTALL_DIR = .*:PERL_INSTALL_DIR = ${libdir}/perl/vendor_perl/$perl_ver:g" $i
+        sed -i -e "/^PERL_INSTALL_DIR/s:^PERL_INSTALL_DIR = .*:PERL_INSTALL_DIR = ${libdir}/perl5/vendor_perl/$perl_ver:g" $i
     done
 }
 
@@ -97,13 +100,7 @@ do_install:append () {
     install -m 0755 -d ${D}${sysconfdir}/sysconfig ${D}${sysconfdir}/init.d
     install -m 0755 ${S}/ipmi.init ${D}${sysconfdir}/init.d/ipmi
     install -m 0644 ${S}/ipmi.sysconf ${D}${sysconfdir}/sysconfig/ipmi
-    # SAL: mv: cannot stat `/localdisk/loadbuild/slittle1/workspace/cgts_test_build/bitbake_build/tmp/work/x86_64-wrs-linux/openipmi-2.0.19-r4/image/usr/lib64/perl5': No such file or directory
-    # SAL: real path to perl is /localdisk/loadbuild/slittle1/workspace/cgts_test_build/bitbake_build/tmp/work/x86_64-wrs-linux/perl-5.14.2-r8.3/package/usr/lib64/perl5 and it is a symlink to perl so no need to mv.
-    if [ -d ${D}${libdir}/perl5 ]
-    then
-        mv ${D}${libdir}/perl5 ${D}${libdir}/perl
-    fi
- 
+
     # for systemd
     install -d ${D}${systemd_unitdir}/system
     install -m 0664 ${UNPACKDIR}/ipmi.service ${D}${systemd_unitdir}/system
-- 
2.47.3

