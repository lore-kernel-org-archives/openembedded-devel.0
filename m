Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2329.1797991267271879103
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 18:01:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=g4c6zZPk;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+thomas.roosesweb.de@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0CAA240752;
	Wed, 23 Dec 2026 02:01:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797991266;
	b=xi92dGRnalcW3df5aiXB3D9Tto284+X0rzoZevPgih87l6siNSmbc7m42DRNHDEwLr50
	 HVGil30J+72evx8r/01nxrGnE6XF1KHZQJzLcsAEi822MOjKldr57ypDKpEzfPlJ0zt/+
	 itXp5brUVXhr0jHvD++QPpKKdeHgRVWVIiXF/oWKiQr17x7OP0WBTgXJqVt6MceeUK9wF
	 nOYitVbCJRjrAQJsSNQSGfkJ4Mxod8q1GkeIHbNxWA5D0MKy4C/ONWTqtCUQ+jP4WUIIo
	 bS6OP9OleVNe6qasNX6cmP90WfQg8ssHl/oAdtbr4PBdKjVpRRSikQPS2KhtQ8q8MEw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797991266;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eEp7LqpMKenReF0rJbpHrQfjACn5KLdaNkNr0dCD0cE=;
	b=ZWiSv6nw1wABC6UY4pW2Z0t1IiL3hu80aUpyiFAUcaOKXk1oqX3Kv0dpvRRjWakau2la
	 dG7sj8SYdWz2zXMuzhO9qsP5/A5/AuMzz6cmZEswsJDISQRF6HTgKonk8eGZtcJUQ2gor
	 ota58Ni8DAE1QjD3fajGgFOjY+kaRjpZuXNKpovR0w+tWYCWZ7nctRbxfuCvBH/AGE+eQ
	 WPHBcNpYNe0alDWGChcIB7WU7lzjp4Tr1Fe0wQoMpSl+kdK1udgElOg/J58nZTBIfHMJ4
	 uoCzFuodz145MOyYFk8uh8Aj2XnN47gmk+cZJgCzMjDlxLbhG8157FPN7WV9RkW7A7Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 532B51F000E4;
	Wed, 23 Dec 2026 02:01:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797991266;
	bh=eEp7LqpMKenReF0rJbpHrQfjACn5KLdaNkNr0dCD0cE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=g4c6zZPk67CcLGRly57E68EFVD3reA110/2l7+UfX8jo+5lnWl+Xn8Wq/gpP+sU5g
	 4dE/b/izyi/eqUJBEP3Ckm4PglM+4H5qXbJtuLugGsMHO0Ay8W95q4R5EpfK7jvvE2
	 WRCixHpKUcarLiwcyZh0rvOqj+CAgPua3/gixE3iUaAVcKwXEEwxdoaNnoH6cv+fjK
	 tM1VUPAIUG/pMH8zensodpkU3F+NAD7S87faYeaTuG/Xq15rxDjsEcasfPJuv53WGN
	 U3txH8CcDjH9ZHdVQew9sF8VPem2ohtuJoNs6eicJmHUxnNdYandnlDC5hx+E3MJF1
	 o336h6yR13kLQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DA00E56CF7;
	Wed, 23 Dec 2026 02:01:05 +0000 (UTC)
From: "Thomas Roos via B4 Relay" <thomas@roosesweb.de>
Date: Wed, 23 Dec 2026 03:01:13 +0100
Subject: [meta-python][PATCH v2 11/11] python3-asyncpg: add recipe
MIME-Version: 1.0
Message-Id: <20261223-to-meta-python-v2-11-e9ce0caf087a@roosesweb.de>
References: <20261223-to-meta-python-v2-0-e9ce0caf087a@roosesweb.de>
In-Reply-To: <20261223-to-meta-python-v2-0-e9ce0caf087a@roosesweb.de>
To: openembedded-devel@lists.openembedded.org
Cc: Thomas Roos <thomas@roosesweb.de>, Khem Raj <raj.khem@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797991262; l=2583;
 i=thomas@roosesweb.de; s=20261222; h=from:subject:message-id;
 bh=cEbtG2fjNaQzFjnKhJN8z9EnaMXfvBIYHj+6FsqGdeg=;
 b=1Q1nZh03LvqU4cGDbphOAXWz1Q76BLYe7XCpsob4CAKHPS8RqY6zHUfx09dMqIjPlQpkTxU0B
 Fd42IEjr1GGAd7kHTFDGmdWeUXtB2v+2WNkVD6kyydkIrIDkxx8Tb8O
X-Developer-Key: i=thomas@roosesweb.de; a=ed25519;
 pk=GZwKL/Qvq2KBmk/P/CZ47Z5bSM9Exb7p633PoRhVb8E=
X-Endpoint-Received: by B4 Relay for thomas@roosesweb.de/20261222 with
 auth_id=1967
X-Original-From: Thomas Roos <thomas@roosesweb.de>
Reply-To: thomas@roosesweb.de
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 08:42:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134959

From: Thomas Roos <thomas@roosesweb.de>

PostgreSQL driver for asyncio, used by knx-telegram-store.

AI-Generated: Claude Code
Signed-off-by: Thomas Roos <thomas@roosesweb.de>
---
 .../include/ptest-packagelists-meta-python.inc     |  1 +
 .../python/python3-asyncpg/run-ptest               |  4 ++++
 .../python/python3-asyncpg_0.32.0.bb               | 25 ++++++++++++++++++++++
 3 files changed, 30 insertions(+)

diff --git a/meta-python/conf/include/ptest-packagelists-meta-python.inc b/meta-python/conf/include/ptest-packagelists-meta-python.inc
index 213b16d686..dab27c0c20 100644
--- a/meta-python/conf/include/ptest-packagelists-meta-python.inc
+++ b/meta-python/conf/include/ptest-packagelists-meta-python.inc
@@ -142,6 +142,7 @@ PTESTS_FAST_META_PYTHON = "\
 
 PTESTS_SLOW_META_PYTHON = "\
     python3-arrow \
+    python3-asyncpg \
     python3-django \
     python3-ecdsa \
     python3-faker \
diff --git a/meta-python/recipes-devtools/python/python3-asyncpg/run-ptest b/meta-python/recipes-devtools/python/python3-asyncpg/run-ptest
new file mode 100755
index 0000000000..a1e5759a0c
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-asyncpg/run-ptest
@@ -0,0 +1,4 @@
+#!/bin/sh
+# The tests start their own PostgreSQL server, which refuses to run as root.
+PGINSTALLATION=$(dirname "$(command -v pg_ctl)")
+su postgres -s /bin/sh -c "PGINSTALLATION=$PGINSTALLATION PYTHONDONTWRITEBYTECODE=1 pytest --automake -p no:cacheprovider tests"
diff --git a/meta-python/recipes-devtools/python/python3-asyncpg_0.32.0.bb b/meta-python/recipes-devtools/python/python3-asyncpg_0.32.0.bb
new file mode 100644
index 0000000000..f5e1e83f85
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-asyncpg_0.32.0.bb
@@ -0,0 +1,25 @@
+SUMMARY = "Asyncio PostgreSQL driver"
+DESCRIPTION = "asyncpg is a PostgreSQL client library for asyncio. It implements the binary protocol of the server directly."
+HOMEPAGE = "https://github.com/MagicStack/asyncpg"
+LICENSE = "Apache-2.0"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=813b34b25fe7db380a4467c87e5728c9"
+
+SRC_URI += "file://run-ptest"
+SRC_URI[sha256sum] = "45e64e56714d888330b884aad1dfb363d0bf43fb343e3d1a8968525f3bade478"
+
+DEPENDS += "python3-packaging-native"
+
+inherit pypi python_setuptools_build_meta cython ptest-python-pytest
+
+RDEPENDS:${PN} += "\
+    python3-asyncio \
+    python3-json \
+    python3-logging \
+    python3-netclient \
+"
+RDEPENDS:${PN}-ptest += "\
+    postgresql \
+    postgresql-contrib \
+    postgresql-timezone \
+    python3-distro \
+"

-- 
2.56.1


