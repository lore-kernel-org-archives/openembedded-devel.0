Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.47406.1797848303039690847
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 02:18:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ew9SoLAO;
 spf=pass (domain: gmail.com, ip: 209.85.215.181, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce3f051738eso2394971a12.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 02:18:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848302; x=1798453102; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IwnL0XGtfMBwwhGXGNpXtMDqxfOXOad8uCCWehgB2iQ=;
        b=ew9SoLAOLQvqiV9IDvD9HCW9r0Ggx97n811nktahYWGThJtdCtlRKjYsfKkzU+NbQ7
         N2miigztMYaSN2Eqjby7TQ6wrxHPHiys9t3BxTo+f1iXn8kvs+BDwmDICO695kItBgFp
         5riiLqhddphwZP2sXEDfUlEXGoguntzeqOUF2lXqD5cb5IalfjQe4yJD8rGgIal/K1bt
         jqPZYO75niRfeijnTWlgpGPOAHrzR1z352mzndkZBjF2FIZ95ZkwG/QD2aJWV2Wji8xP
         lIywr7HGm9ncg1KYeyvMN9xtp6d+EX9rbdmztc2EoCzEBV0Dtnub3AosZhoNM4jq//5B
         UlJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848302; x=1798453102;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IwnL0XGtfMBwwhGXGNpXtMDqxfOXOad8uCCWehgB2iQ=;
        b=uM4LxvsLEi8XaSI2GbxeNiFpvA7TUKg4MXBS6QqbVGkfkgg3HECDg3oNme1FjxZO74
         3Kza1QORnqx6lUAp0KSIyttJeF54dBCxw6+N6X/KEKhPBaUtEdTmJURBcxXW2x5PBLUB
         QQoWe5zUh5F3hbtIjBWV9clTU3cY6r6vPFuvIRQmXufb9lNqhhtVhIG8rNox3GwKq52S
         c0bFolJEcOZ3XkW8zjl18XOiRum14yiXZFdQ6PBLZD8SkeuNzme/llc/3KecuB8gWOqX
         sDOXcgFHurc9aMK2YbkTCxnD/1SLlMAGBHOroYeJSRNmixTY570NBK/a9RKzAQzdDl1P
         ucmQ==
X-Gm-Message-State: AB4q+uEVezcQAKDl4bbzNj7mT9jbvLRQuHcGmfDWshvFJRKA/nZuzbuj
	iQ8fiK4CoDzDzJe8pMKnl/KIF1tI7PVEUHhmRtPHFCbKglNzp1ZIy4vIzNtY2A==
X-Gm-Gg: AZFdTZcUs8cIrZIHJVwlBsFbD9GxIvM74cxdpFPw78uNkKP6uGrg36EOKge/vbsUe2j
	WAGEP8eItmHJcIi176nq5j8u9a9h3/Po43o9+60jdIjvwSomh78xxPo6MtzH74tGniTeLg46vf9
	p1CXBeHxY7EshxAIRANJm5Gvcp/dLDkf1+79/wN9AWXVytKoHn9H9qKJklKUucVeKSqU3Iy5i3f
	N1Z87z1R4SLrIiwZxvczB1ii/3KIUzaTTsVLzSgqg5BXpStSo28Tn+VkqxU3b4xEY9fC2cfCux6
	i+657DIcGFMRpZ3K73DGoMYs1Ob15N/cdwsWHEzkL4raqQFNHBQGbcYojJEcpDlZI1ZUyEw9WIW
	/rQuv+719vYvmu83WvVIiVSMyDt4gF1P5hb5xCAJplUHYi39UXXilB5ohOB/Y6+nb8X1DGn5s1K
	LO2VFqAY/P2h2+KqGv5D45HDyEqifEu8KzwLuwqVlkFpHZSBOeMiVFk2JxqNCkdqi+7yRbC90TL
	B2p5hfJI9UrhAowaez5LidPP1HFJUaAPMIRUFg5fWSXQPB6Sms6a+dHk5uK8vvBBma8qO+4Mdfe
	EfsJzyECwnE03eqC8p0kznWTYPnVpaNKdQ+9AaWI+QHfEOjDukeBjKBSek1MOmUcb2T/Fwb9Uf0
	KoGEo7FB5eZadajilpuBCt7RKWLkdy+Xv8b/bqi9pm1iQKTo=
X-Received: by 2002:a05:6a20:748c:b0:42f:c198:b94 with SMTP id adf61e73a8af0-42fc1a75180mr1015932637.32.1797848302363;
        Mon, 21 Dec 2026 02:18:22 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm5374566a12.11.2026.12.21.02.18.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:18:22 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Tanguy Raufflet <tanguy.raufflet@savoirfairelinux.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-networking][blacksail][PATCH 14/25] libiec61850: make python bindings optional
Date: Mon, 21 Dec 2026 23:17:24 +1300
Message-ID: <20261221101736.2032361-14-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
References: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 10:18:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134745
Content-Type: text/plain; charset="utf-8"

From: Tanguy Raufflet <tanguy.raufflet@savoirfairelinux.com>

Applications using only the C library should not need Python to be
installed on the target. Add a python PACKAGECONFIG allowing to enable
or disable the Python bindings.

Keep the option enabled by default to preserve the existing build
behavior. The previous recipe assigned the binding files to ${PN} and
${PN}-python was not populated. Keep them in ${PN} so enabling
PACKAGECONFIG is sufficient to include the bindings. That way, no
separate libiec61850-python package needs to be installed.

Signed-off-by: Tanguy Raufflet <tanguy.raufflet@savoirfairelinux.com>
(cherry picked from commit 904b10a4ed90bb92272e82f2eea9d7cedf71975d)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../libiec61850/libiec61850_1.6.2.1.bb           | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/meta-networking/recipes-connectivity/libiec61850/libiec61850_1.6.2.1.bb b/meta-networking/recipes-connectivity/libiec61850/libiec61850_1.6.2.1.bb
index 51ceb5cf02..53f30b9fb0 100644
--- a/meta-networking/recipes-connectivity/libiec61850/libiec61850_1.6.2.1.bb
+++ b/meta-networking/recipes-connectivity/libiec61850/libiec61850_1.6.2.1.bb
@@ -12,7 +12,6 @@ HOMEPAGE = "http://libiec61850.com"
 SECTION = "console/network"
 LICENSE = "GPL-3.0-only"
 LIC_FILES_CHKSUM = "file://COPYING;md5=d32239bcb673463ab874e80d47fae504"
-DEPENDS = "swig-native python3"
 SRCREV = "6e7a603c771d6124cd3cafea7ec38b7e0f2e7aaf"
 
 SRC_URI = "git://github.com/mz-automation/${BPN}.git;branch=v1.6_develop;protocol=https;tag=v${PV} \
@@ -20,17 +19,20 @@ SRC_URI = "git://github.com/mz-automation/${BPN}.git;branch=v1.6_develop;protoco
 "
 
 
-inherit cmake pkgconfig python3-dir python3native siteinfo python3targetconfig
+inherit cmake pkgconfig siteinfo
+inherit_defer ${@bb.utils.contains('PACKAGECONFIG', 'python', 'python3-dir python3native python3targetconfig', '', d)}
+
+PACKAGECONFIG ??= "python"
+PACKAGECONFIG[python] = "\
+    -DBUILD_PYTHON_BINDINGS=ON -DPYTHON_BASEVERSION=${PYTHON_BASEVERSION}, \
+    -DBUILD_PYTHON_BINDINGS=OFF, \
+    swig-native python3, \
+    python3-core"
 
 EXTRA_OECMAKE = " \
     -DBUILD_EXAMPLES=OFF \
-    -DBUILD_PYTHON_BINDINGS=ON \
-    -DPYTHON_BASEVERSION=${PYTHON_BASEVERSION} \
 "
 
-RDEPENDS:${PN}-python = " python3-core "
-RDEPENDS:${PN} = " python3-core "
-
 FILES:${PN} += " \
     ${PYTHON_SITEPACKAGES_DIR}/pyiec61850.py \
     ${PYTHON_SITEPACKAGES_DIR}/_pyiec61850.so \
