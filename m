Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7278.1796563615276342846
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 06 Dec 2026 05:26:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=o1m9T96r;
 spf=pass (domain: gmail.com, ip: 209.85.128.49, mailfrom: alex.kiernan@gmail.com)
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso24497295e9.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 05:26:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796563614; x=1797168414; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j2sjfrLo8W4xjORpLJTZKnZgQnjP2TuHNOrJY9UPdxA=;
        b=o1m9T96rduciB/F3ThKA/jTs5A3n9v3IfkMoQPkiLMrt5qoc/WcFZbAdc0Jp0aRHQP
         A7hs8+LuCwzoZe7/zGk7wrqTl/l8uqEicacvcKweK7Vn+oOvUF4GT13OIJZdL24HWI1n
         dwjMW9gyGqF1lu8stf5qnzJznV3hkPEgjSDd36rZe+AlzlbSTC8yL8kh/yu5SiX7jaDN
         hgVW5fiudP6msNn0O+Wp3DBEW46DsbGH0dfykf1vwNwx/g09r4wigm3tycEsITw9letj
         i10zjjcfMSs2AbgJhtQlQO5//gHDqEnelcDZdEBFpmtEtIOCgsEI7njLS6+G7TLI08J9
         OtLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796563614; x=1797168414;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j2sjfrLo8W4xjORpLJTZKnZgQnjP2TuHNOrJY9UPdxA=;
        b=URkuBqEys9bEgeXkbIaDQfk3z/pWqCj44X+opAExTsXyCP6W9MTUfQLG4lvflu0mXJ
         DAR2DFfIISaAcc6MZZZdvbAEitOR8B0GIumDGli7SPJRUXFOET+0EVKFRhiJ1jVAHR6l
         a8dQ4y3Uvpt68N1joXINhiPRYJN2SnfNLaKvz92/5y5nX7GvxEAJQBZMdEvFKBhjEMWn
         pWa3srsyv4eR20lqQhzWz6exPK8Zh+lBj3Sm9wJRi4WsHCk8lyIE+kYPlbI179KiTsU9
         NUSONCt4Su1PGAStvESuR0z8udBZdSoCcyoT/7dCndFFZHM7+FgBG1/ULzZ3IMx/Mcpt
         ciLA==
X-Gm-Message-State: APuU4Z/EI5OiuLKWZ5Til8iY4f8Ixu27isLyJvksK/biS/wmuCajGNkd
	wcmMR2cIMIaoucJm5mR4ZBCIuWe7BNoI/sM6NZH8xBl+AucpIzFLSium0YGXCg==
X-Gm-Gg: AZFdTZdRLDCsNifLk0gXHTgHreFycYeGKD6g1dJiXI4Ub9jimiwfWhni7zEMuP8k6/7
	zGE8aJxPPQ+8404gqxb/7RNgJ/yMc+cYrOjPutR+Njy+erFidDSLoSWeSPIqsF/gspOwjvUJrey
	LravF7WVhty29mj9C0lf+v+oCAoYYzkaXIhiJx70RXMMNvEYhNJhrdPdwvHOxPcAeeHDylUlwOm
	0HLnTg1QupwIMDF4EQGPi2gRNNRFBs8Qoychs4U2h9Ze4tej2ftorxab8DUFQrmXKtErbUCxJnH
	e0uzlJ5n7AVdSYX+lA7bxhGHBvbzvDIWUr5canz40y7wAeTlTivVlewfCBrWsS7tsKs5aPT/L4Y
	P0qaSlpsxN3UTdWTCxKsib2tURBQ+/yLZjjvJ0uTWMnUwviLVoC9Jbn//JTA10eD7kz1GRzamJv
	RPpkyFNuTt+CjKyPi0R+wjfxCc87q9y2dSo9qoLHLevIBxYnhUpQ3Vg7Mue6YyKA0FgLxm0HUaL
	Nn0tQkpDSy8YYT/Dg0zILXXperFUl3olTwwXn6Pu1mfWjiJTNxTgkYHIcxYQ1bkuhxkTQIz2Ldp
	XXAHfXt92XAMdkWp+GwsTZUMxEE7jkMk+VF1nM4Z2Ffm49uf1sIKMjOjLpuSEpERzGxf86TAyG9
	y2GM9FBwCr3Uu
X-Received: by 2002:a05:600c:b96:b0:4bb:8636:dd7d with SMTP id 5b1f17b1804b1-4bbeb8c050bmr160604305e9.24.1796563613602;
        Sun, 06 Dec 2026 05:26:53 -0800 (PST)
Return-Path: <alex.kiernan@gmail.com>
Received: from localhost.localdomain (cust18-dsl93-89-130.idnet.net. [93.89.130.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285a26sm194234005e9.7.2026.12.06.05.26.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 05:26:52 -0800 (PST)
From: Alex Kiernan <alex.kiernan@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Alex Kiernan <alex.kiernan@gmail.com>
Subject: [meta-oe][PATCH 1/3] fatrace: add recipe
Date: Sun,  6 Dec 2026 13:26:26 +0000
Message-ID: <20261206132627.3617509-2-alex.kiernan@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 13:27:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134145
Content-Type: text/plain; charset="utf-8"

fanotify-based file access tracer which reports the responsible process.

power-usage-report is split into its own package as it needs powertop
and python3.

AI-Generated: Claude Opus 5 (Claude Code)
Signed-off-by: Alex Kiernan <alex.kiernan@gmail.com>
---
 .../packagegroups/packagegroup-meta-oe.bb      |  1 +
 .../recipes-devtools/fatrace/fatrace_0.20.0.bb | 18 ++++++++++++++++++
 2 files changed, 19 insertions(+)
 create mode 100644 meta-oe/recipes-devtools/fatrace/fatrace_0.20.0.bb

diff --git a/meta-oe/recipes-core/packagegroups/packagegroup-meta-oe.bb b/meta-oe/recipes-core/packagegroups/packagegroup-meta-oe.bb
index 6fdbd35f4181..44ca37fcdc6e 100644
--- a/meta-oe/recipes-core/packagegroups/packagegroup-meta-oe.bb
+++ b/meta-oe/recipes-core/packagegroups/packagegroup-meta-oe.bb
@@ -242,6 +242,7 @@ RDEPENDS:packagegroup-meta-oe-devtools = "\
     debootstrap \
     dmalloc \
     ${@bb.utils.contains("PACKAGE_CLASSES", "package_rpm", "dnf-plugin-tui", "", d)} \
+    fatrace \
     flatbuffers \
     ${@bb.utils.contains("DISTRO_FEATURES", "x11", "geany-plugins geany", "", d)} \
     giflib \
diff --git a/meta-oe/recipes-devtools/fatrace/fatrace_0.20.0.bb b/meta-oe/recipes-devtools/fatrace/fatrace_0.20.0.bb
new file mode 100644
index 000000000000..b128e781968e
--- /dev/null
+++ b/meta-oe/recipes-devtools/fatrace/fatrace_0.20.0.bb
@@ -0,0 +1,18 @@
+SUMMARY = "Report file access events, with the process that caused them"
+DESCRIPTION = "fatrace reports file access events from all running processes, \
+using fanotify."
+HOMEPAGE = "https://github.com/martinpitt/fatrace"
+
+LICENSE = "GPL-3.0-or-later"
+LIC_FILES_CHKSUM = "file://COPYING;md5=d32239bcb673463ab874e80d47fae504"
+
+SRC_URI = "git://github.com/martinpitt/fatrace;protocol=https;branch=main;tag=${PV}"
+SRCREV = "793b81894ee442d5b1c8fdeb1270ecd4e41b32c4"
+
+do_install() {
+	oe_runmake 'PREFIX=${prefix}' 'DESTDIR=${D}' install
+}
+
+PACKAGE_BEFORE_PN = "power-usage-report"
+RDEPENDS:power-usage-report += "${PN} powertop python3-core"
+FILES:power-usage-report = "${sbindir}/power-usage-report"
