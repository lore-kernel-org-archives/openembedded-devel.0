Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7989.1797589680335944901
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 02:28:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pengutronix.de header.s=20260414 header.b=NxodsDKN;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: m.felsch@pengutronix.de)
Received: from dude06.red.stw.pengutronix.de (dude06.red.stw.4.pengutronix.de [10.17.1.27])
	(Authenticated sender: relay-from-dude06.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 3E2CB205BC5;
	Fri, 18 Dec 2026 11:27:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589678;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MQHz+nuBrHXUdDzXGdcUe2aJh6Tdn7Bmjy0jR+6iVLA=;
	b=NxodsDKNl5bC+1RHDlahbYcMLv1O/RjyLUZkCehMiYKw9q3O1kuwY7IbYQG9rWNb6XnaUU
	yuXm7dOzYQ9SmVw/inWuAf0HT0iPS6ly/IUgr583qPuMgqQoHTHdC2EyvCgf8Elo+YfSbE
	8E5VBEvRiI9gO6S4t440nZNHqBnP7USZkKIaKPt+xMKdjI3iKo61WEuPEKj12Vsdcf6PT1
	KhGHp/gzqpZm79jR9O+x6FjeB37fohg7m+78lpA+jS1zb+3QftCXBaAuuPfU/HVtJaXxGO
	4C5rN6Xv51N8hqT+6wnG/i+7cGDYBSRTTWmJ3CRNQJihJO7gXcOfX39y51JEuw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797589678; a=rsa-sha256;
	cv=none;
	b=Epuin31kPf0I06nPchY6tt5GPuJV3I4Yx+g3A3ktOxeOzVfHERnknDb4AeMBK4JVQ4eFAS
	8H6A//IP4GW7RXvcoZOF6IruHzw1VPmeOS/MMNjZ6ErRRMPn4RBzh4XrzuFGcjD69jf9Yr
	oljMN71lfi7QhyGQb0Eo08iyn6TVCVvEIU7NPvervPZpPBDdgrhVOHlZOmCZv/33dNKnx3
	f+5NdEAqPQ+DM0n9qbnVEvQNLlxiDc5XgecwBle7OVudPxeRjKj22IxL3XrF7LEPUEMtsZ
	XIz+3JLc1WIEWgduOd2QWeKSECFHvZmo7fYcig21pOWGSCrkbqMRjMYmf7VlEQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude06.red.stw.pengutronix.de smtp.mailfrom=m.felsch@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589678;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MQHz+nuBrHXUdDzXGdcUe2aJh6Tdn7Bmjy0jR+6iVLA=;
	b=EzfP3313Q1NooI0MwyGe2ciaxGxk8Ejd3ltefcpdEbtB9XsXMqb+eYtlCub4WObejV7TPO
	yqUTTKiYmWuhvHbPnYBitUzITxknfL2Pq7awnEqGtf0Ud8BZ9dCB34Y4pyEC5TQYN5+5EH
	80UzS4rXYIQY3txeyZ2i/yMQpMGvzCpxLgMZ7QWh9ZFgkMmCDoNgtudx3/JAAfbXCBCWsd
	JM7h7Y8HF7eFZdcW4FxqstSaVVcqFFnt7DVmDmpLIwp0B76tuSDmmeMToaEeK6mxy2hCox
	kkv4djc4o71FlHt5pzXbgGom+XEgYdG6mgg7j++vC2AQ9b4ioU62UNrOTpDm9g==
Received: from dude06.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude06.red.stw.pengutronix.de (Postfix) with ESMTP id 1AA7D643CB7;
	Fri, 18 Dec 2026 11:27:58 +0100 (CET)
From: Marco Felsch <m.felsch@pengutronix.de>
Date: Fri, 18 Dec 2026 11:27:57 +0100
Subject: [PATCH v2 3/5] rsinit: split recipe into recipe and include
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-mfe-rsinit-v2-3-0df6905e8b95@pengutronix.de>
References: <20261218-mfe-rsinit-v2-0-0df6905e8b95@pengutronix.de>
In-Reply-To: <20261218-mfe-rsinit-v2-0-0df6905e8b95@pengutronix.de>
To: khem.raj@oss.qualcomm.com
Cc: openembedded-devel@lists.openembedded.org, yocto@pengutronix.de, 
 Marco Felsch <m.felsch@pengutronix.de>
X-Mailer: b4 0.14.2
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 10:28:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134632

This becomes necessary to implement different build types (small and
tiny) in the upcomin commits while keeping the recipes as simple as
possible.

Signed-off-by: Marco Felsch <m.felsch@pengutronix.de>
---
 meta-initramfs/recipes-core/rsinit/rsinit.bb                       | 6 ++++++
 meta-initramfs/recipes-core/rsinit/{rsinit_0.1.0.bb => rsinit.inc} | 7 +++++--
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/meta-initramfs/recipes-core/rsinit/rsinit.bb b/meta-initramfs/recipes-core/rsinit/rsinit.bb
new file mode 100644
index 0000000000000000000000000000000000000000..c6350546b099af50a40e3ae0fa0e40d8d60c9f19
--- /dev/null
+++ b/meta-initramfs/recipes-core/rsinit/rsinit.bb
@@ -0,0 +1,6 @@
+# Default build: no size optimizations, linked dynamically against the active
+# TCLIBC.
+
+require rsinit.inc
+
+inherit cargo-update-recipe-crates ptest-cargo
diff --git a/meta-initramfs/recipes-core/rsinit/rsinit_0.1.0.bb b/meta-initramfs/recipes-core/rsinit/rsinit.inc
similarity index 89%
rename from meta-initramfs/recipes-core/rsinit/rsinit_0.1.0.bb
rename to meta-initramfs/recipes-core/rsinit/rsinit.inc
index 5c25d4477b1e2215621fa22210b32cada56ee2f1..23b103493ad0736c4d1e3484c1f59fc5f6e8082a 100644
--- a/meta-initramfs/recipes-core/rsinit/rsinit_0.1.0.bb
+++ b/meta-initramfs/recipes-core/rsinit/rsinit.inc
@@ -6,14 +6,17 @@ LICENSE = "GPL-2.0-only AND CC0-1.0"
 LIC_FILES_CHKSUM = "file://LICENSES/GPL-2.0-only.txt;md5=570a9b3749dd0463a1778803b12a6dce \
                     file://LICENSES/CC0-1.0.txt;md5=65d3616852dbf7b1a6d4b53b00626032"
 
+PV = "0.1.0"
+
 SRC_URI = "git://github.com/pengutronix/rsinit.git;protocol=https;branch=main;tag=v${PV}"
 SRCREV = "91732bdc0364e0bd0bc3a77dbedfa3a1dd330a1a"
 
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
-inherit cargo cargo-update-recipe-crates ptest-cargo
+inherit cargo
 
-require ${BPN}-crates.inc
+# Shared by all rsinit variants, regenerated with 'bitbake -c update_crates rsinit'
+require rsinit-crates.inc
 
 INSANE_SKIP:${PN} += "already-stripped"
 

-- 
2.47.3

