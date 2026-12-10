Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.16035.1796888954763808091
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 23:49:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=Q1vfSAMh;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D87AF42BA4;
	Thu, 10 Dec 2026 07:49:13 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796888953;
	b=aRyaNrxheHiZWsm+oQVWqk41JOdGt/UYLad7WmvnNtoZTyWv8QlAV7FTFIq0VI25sTIl
	 eYNBiCeuLbqbVuGvYeWf8geJuEmirkhwi73ZC4H9UZMuexLhrRUlbBSpPN2YF80u95yRA
	 Liq0TFoEay051sd0ntFmaF0ctlX8S2UM51ot14SleaCaky7yHGwqU1UVoqS1V4/PRrLIq
	 hhRRfmrtnAkounBpZCVk9N+jOKZO74BFd8vrR8jXGzqT0Bp2iN5JsQO7NNd5mIKaTQ0fg
	 hDa1r96a0qQJ7NejROrzY53a1+H90SR8AEE5JLiAbmtPH6uSyAn9JdIPna7UwMIRLqA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796888953;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ps42NknyK/XNCpkJUROLhT0BUUAH8M0348xsjMvpzPE=;
	b=ewEN/74YulbqlGq7u90xTOkjCl1PvPVOUWCRuTG4Y25j8X1/IDVP55wKUP+PuptWSkpF
	 up45LAZZ98jMxkVszdEuL+v9FlLxId6973G1xcvS+9inCTz72ybbvzAeSPI4V0Q29p/A0
	 mTk8I+iA6kjBoBOcRSUE8uZsNRxUV0XQ8AseN4hPkgUl/yFVWHyQVyJz184H2Y/HPO/MM
	 Dk0NEistroxg/x3/fRS7uxIPABIQrDM9q49bfOtIWvdQeRCXLEYPThUMXKzDeTBnKKuk/
	 1Bb5qISBk4LFIMk25u3+e5hhYWxTZZ6wEZ9M2AURjbVE08kPBzeNjzZxBlBfEncjMBw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AA5A81F00A04;
	Thu, 10 Dec 2026 07:49:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796888953;
	bh=ps42NknyK/XNCpkJUROLhT0BUUAH8M0348xsjMvpzPE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Q1vfSAMhrQq/2nvyXLQNQxraHsQJx87mTFcXpCTCWN3qWIv0agwvED2E7QWXoEZ5K
	 9CSn/7cgk4h1KebI7/CFkwI7uOiwaiiDvIM8jsY9jAnt+eOQ1S3vOCSMuAsOn8N7wq
	 FgCUaqtRpYm5eXXN/HFEqcFe7eBlyqCDVdLT7a8hhM4yL+PMaSqsZ5IimlzAxYYdic
	 6oXGgloxCh3Vw5ipXg9vcUE7FZ98bf+lMR2wxEpgljftyNC+V+CzVOO2clm8IqVAL9
	 IzcamQZpQo1wi+//K5ay6M61W5GZf5oJfxi4m857w7fNJrtA7NzajuDh2xLLPFUtSF
	 tYG8WI4BZwe9w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3470851E78;
	Thu, 10 Dec 2026 07:49:12 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Thu, 10 Dec 2026 07:49:03 +0000
Subject: [meta-oe][PATCH 2/3] fio,libc-bench: use https for SRC_URI
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-srcuri_changes-v1-2-3cb1fb2c740d@ericsson.com>
References: <20261210-srcuri_changes-v1-0-3cb1fb2c740d@ericsson.com>
In-Reply-To: <20261210-srcuri_changes-v1-0-3cb1fb2c740d@ericsson.com>
To: openembedded-devel@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796888950; l=2067;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=z2zhPVCuSd0Of25ktdlttL7AbhR9wGNC/6wVlDlZQgA=;
 b=4+PRPVD4d4s55GWM+TsjNxloohpeuYJL3ap4P3yon4JPiQSyYCvIgBAj+GlJvo6FGeQz4jzwo
 f3pxbcYQdVfA1nYymhGRDwsOlHxDrp3HauWdzcjF7XGbYzaEGSz14+8
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 07:49:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134296

From: Daniel Turull <daniel.turull@ericsson.com>

Fetch over https instead of the unauthenticated git:// protocol. The
repository URL also changes, because the old one does not serve https:

- fio: use the canonical git.kernel.org repository from the README
  (git.kernel.dk does not serve https).
- libc-bench: the https endpoint is under /git/; the bare path
  redirects to cgit.

Verified with 'bitbake -c fetch fio libc-bench' from an empty DL_DIR.

AI-Generated: Uses Kiro
Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
 meta-oe/recipes-benchmark/fio/fio_3.43.bb              | 2 +-
 meta-oe/recipes-benchmark/libc-bench/libc-bench_git.bb | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta-oe/recipes-benchmark/fio/fio_3.43.bb b/meta-oe/recipes-benchmark/fio/fio_3.43.bb
index e6445c2bfb..34bbf372ee 100644
--- a/meta-oe/recipes-benchmark/fio/fio_3.43.bb
+++ b/meta-oe/recipes-benchmark/fio/fio_3.43.bb
@@ -23,7 +23,7 @@ PACKAGECONFIG ??= "${PACKAGECONFIG_NUMA}"
 PACKAGECONFIG[numa] = ",--disable-numa,numactl"
 
 SRC_URI = " \
-    git://git.kernel.dk/fio.git;branch=master;tag=${BP} \
+    git://git.kernel.org/pub/scm/linux/kernel/git/axboe/fio;protocol=https;branch=master;tag=${BP} \
     file://0001-configure-Link-with-libatomic-when-64-bit-atomics-ne.patch \
 "
 SRCREV = "d2dcd7e053d1902d2420f151c83990e6acdd9f8c"
diff --git a/meta-oe/recipes-benchmark/libc-bench/libc-bench_git.bb b/meta-oe/recipes-benchmark/libc-bench/libc-bench_git.bb
index 30313f4315..015ba7e275 100644
--- a/meta-oe/recipes-benchmark/libc-bench/libc-bench_git.bb
+++ b/meta-oe/recipes-benchmark/libc-bench/libc-bench_git.bb
@@ -9,7 +9,7 @@ LIC_FILES_CHKSUM = "file://COPYRIGHT;md5=9a825c63897c53f487ef900598c31527"
 SRCREV = "b6b2ce5f9f87a09b14499cb00c600c601f022634"
 PV = "20110206+git"
 
-SRC_URI = "git://git.musl-libc.org/libc-bench;branch=master \
+SRC_URI = "git://git.musl-libc.org/git/libc-bench;protocol=https;branch=master \
            file://0001-build-Do-not-override-ldflags-from-environment.patch \
            "
 

-- 
2.43.0


