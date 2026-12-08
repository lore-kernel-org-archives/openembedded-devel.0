Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7043.1796713519750119138
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 23:05:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=pvH4dc7N;
 spf=pass (domain: gmail.com, ip: 209.85.222.177, mailfrom: premjith.muthuthala@gmail.com)
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-93f3c616c84so336111285a.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 23:05:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796713519; x=1797318319; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zoeXFQbBx6jU+c8UZNBQ4UqBMK7Ix1Uy6wlRgqqLvSY=;
        b=pvH4dc7NViulH8D2A9y7dSebl3y/vmF7fkfLcVzwPDdqzMrUWSlQlmJoIG2Fj1Yl79
         7I46W8ut4Y+ypsUzlX6dv6yrw1oPgyuF34LaEM3NJYxhvdsEdLginUzBGwfUIfnbs4Pw
         8iEdVX2+a9npFUurNUElf2cnlTe9qi8dVUgEzMpr0tZ70e/YNg8lARFTerFQBzdjF0rV
         zUkEsa6aYG6fufSKrKdvrWZCdKsCJicomGAnal56BE5ndq5TSoyraYUFiHsS8cy5vtGc
         /0mypLu9z+A4TMUBTBYrORLTziAt+uqa66xbwpl8x6OCM+K8oU8UmhjJXGVhtzMQcUn8
         UvyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713519; x=1797318319;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zoeXFQbBx6jU+c8UZNBQ4UqBMK7Ix1Uy6wlRgqqLvSY=;
        b=w+Xtyo3YwChOnfNSQ/64CrKk63F99UiLq4VPduHDeFV4zSWWn/fpLFFOvTtE/6qyeZ
         IN8yIcHiwp5WmX3wziir5TAACb1dfFjszc4UFBxRCwl+OcnRZI34PXrT+Z+ow6BUQE0j
         5UlFZ/pU6WiPBHV4cciABn4GF3uASv4R2lxUM2XhGmzd+sn1K8pE/9C51SaQjGR0W6Y9
         a/pnI6601ZTfwwjn51XtGrw4QS+Hk7jOh6Jz64ab7NKaOd2DVt2AHP1UOUxxvsGdVbyf
         gfDZOCDTckEUHB2ZB8tTf9P1Bgezx2cNydscsPik7kVHwCNbnCmrEJG0Y9w6xvjQFpMh
         FnKQ==
X-Gm-Message-State: APuU4Z+6Junp/HlWCIBE61Z+J5LLGyIeO8FEq3tzXd7z6Dci7VyqjDmF
	zwYHOMjpasGeSGtYkReeinH16nuS4y/kDvu2Y+V5M8BYIQCMar0gjG3x1mEv8dlY
X-Gm-Gg: AZFdTZf8xf+80ZlngmHP5n1qOzgVWaG1BBkcZqMOV7W4wgZsDc6bBiAep1naxBvi3Lj
	oKgM0Hvd4TbBUw9H/iFk0WjsaNwPDzYSCwgZ8QGCyxA3rHHW05JjUz1evRQYY5Ihqip7jUBqfy4
	yfrXsa7ch5CRHB/Ngb/2cJEeUgSqET1Lba+DmdEqF6RS+YQ2T7581ruwgDtrq0ITnPmC7Kem+gr
	QxcI+eBX9MHwrWFbdlzN/wUCggR4NIuEmd2DMHe/Z3iZw1TCWqKZlA0uyzzRLMN0GYm5wO0IAiz
	TtC7ZdmUSj/MXi0otBhv+9GM5r4fEbgIJ2E1fhoB+fe9vBMQW6ao7+vQo6EP3QjTI+Rfw/A/ueq
	myZCs9M42qK9Hhq7eLqPSpIhzjo8pkIPqnuEqUHdJ0lXljKJV+Mq7W4psr84mTVGJlUiESiVG/5
	+mV15Qj5/05tTbTGn/wyquNxg8Y1Gqnl6EVWpyiqeHsHW4yBNiCctvXdhPGG8B9dzci3FvbX620
	yqcDkt1lRtwGorfENZJncNeqiP7PYy8HPgy7yYEcjRXhq+3tfBMlkJVE1Ng5YyE58CCVkHpDWaU
	6mmQcrQrV8RqH73e7T+wjqV44+6A4lhq+xeYgB3mC8WcLE3s8r8e
X-Received: by 2002:a05:6870:2e05:b0:4a7:4324:1814 with SMTP id 586e51a60fabf-4e3d85a14d6mr9933115fac.59.1796713038352;
        Mon, 07 Dec 2026 22:57:18 -0800 (PST)
Return-Path: <premjith.muthuthala@gmail.com>
Received: from premjith.mshome.net ([160.22.248.142])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e39ef2b990sm9310090fac.0.2026.12.07.22.57.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:57:18 -0800 (PST)
From: Premjith T <premjith.muthuthala@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Premjith T <premjith.muthuthala@gmail.com>
Subject: [meta-oe][PATCH] sysledctl: add recipe for 0.1.0
Date: Tue,  8 Dec 2026 12:27:11 +0530
Message-ID: <20261208065711.185644-1-premjith.muthuthala@gmail.com>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 07:07:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134221
Content-Type: text/plain; charset="utf-8"

Add sysledctl v0.1.0, providing libsysled (a C11 library for discovering
and controlling Linux /sys/class/leds devices including single-channel,
multicolor/RGB, and kernel trigger patterns) and the sysledctl CLI tool.

Built with Meson and pkg-config, verified for glibc, musl, and native
builds.

Signed-off-by: Premjith T <premjith.muthuthala@gmail.com>
---
 .../packagegroups/packagegroup-meta-oe.bb     |  1 +
 .../sysledctl/sysledctl_0.1.0.bb              | 22 +++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 meta-oe/recipes-support/sysledctl/sysledctl_0.1.0.bb

diff --git a/meta-oe/recipes-core/packagegroups/packagegroup-meta-oe.bb b/meta-oe/recipes-core/packagegroups/packagegroup-meta-oe.bb
index 6fdbd35f41..74d6736543 100644
--- a/meta-oe/recipes-core/packagegroups/packagegroup-meta-oe.bb
+++ b/meta-oe/recipes-core/packagegroups/packagegroup-meta-oe.bb
@@ -873,6 +873,7 @@ RDEPENDS:packagegroup-meta-oe-support = "\
     ssiapi \
     stm32flash \
     ${@bb.utils.contains("DISTRO_FEATURES", "x11", "remmina synergy", "", d)} \
+    sysledctl \
     syslog-ng \
     tbb \
     thin-provisioning-tools \
diff --git a/meta-oe/recipes-support/sysledctl/sysledctl_0.1.0.bb b/meta-oe/recipes-support/sysledctl/sysledctl_0.1.0.bb
new file mode 100644
index 0000000000..55f56df44a
--- /dev/null
+++ b/meta-oe/recipes-support/sysledctl/sysledctl_0.1.0.bb
@@ -0,0 +1,22 @@
+SUMMARY = "Linux LED class control library and CLI utility"
+DESCRIPTION = "Provides libsysled for discovering and controlling Linux /sys/class/leds devices (solo, multicolor/RGB, and pattern triggers) along with the sysledctl command-line utility."
+HOMEPAGE = "https://github.com/PREMjITHT/sysledctl"
+BUGTRACKER = "https://github.com/PREMjITHT/sysledctl/issues"
+SECTION = "console/utils"
+LICENSE = "MIT"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=2c6a0eadc3cb26eec5e1a9c930b7db12"
+
+SRC_URI = "git://github.com/PREMjITHT/sysledctl.git;protocol=https;branch=release/0.1;tag=v${PV}"
+SRCREV = "e398847a77dc9de66c05c644b230fc30fd2966cf"
+UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"
+
+inherit meson pkgconfig
+
+PACKAGECONFIG ??= "cli"
+PACKAGECONFIG[cli] = "-Dbuild_cli=true,-Dbuild_cli=false"
+PACKAGECONFIG[tests] = "-Dbuild_tests=true,-Dbuild_tests=false"
+
+PACKAGES =+ "libsysled"
+FILES:libsysled = "${libdir}/libsysled.so.*"
+
+BBCLASSEXTEND = "native nativesdk"
-- 
2.53.0

