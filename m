Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17348.1796895587573339035
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 01:39:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=lCqUYfjc;
 spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 33215624AD;
	Thu, 10 Dec 2026 09:39:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796895585;
	b=URjRgeVkxh7wjN1gAERHJU546Z1cTJvskjOzF/hT85NxZyAQGNMhdJGzdEBT7zo7egIE
	 oxsqz+cgc9qUL9fKSWv9EE7wt0Qr7vCev6bWfng0gJgXgQ9hDlNfa1RgEAEcXiyin6JIk
	 F8kjTnoK3OTrzJpy4l+T5Y9nt9MISnDvcpx3SFM1cOHNvygcBvR3wSNSXrpqMzofTjq/0
	 k5aQBspkufGKmnIvmlU7WpRViYFJaoj+xfI6F6v9OxjLkSSIAQQtTwXlrTjQtX9NhlDoP
	 UbJsEVNYuuznKZXkIR2rl1WUA9MM9yHyYbJxLVmxyhxc04MAWdUFCGGkqTMy7KKWZNA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796895585;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PAjKTnH3wimt5tX0ZAPXmbkKWSnlMrHE1Y+1qaSKXvU=;
	b=MEwgvvfoUkxtataeT3EKKoQb0rTzgb7FdJXPntrtxtPgL4suxo4rshjHEKy2SqCbgg6G
	 qRLaUxJI+TcquZ/9X1f16FHCRL3/OmCCtcRKBIKw/1ODZgAM7BEy8axMxEKYcxMZL1XHJ
	 qGuhEsVbZ24xGcMfFRIH/AbZW5nVSlSNwct0c4+qwg+eWYixgmZXB3BbtwKMcPb3GrVTr
	 n/Nv4i7jVk3FuLh4uR0kpHYJ5gDU/nuzWwivWyWvwj6iW1Ah4tCAAgBghCR0PLzOySltV
	 X15f0DX+Hzaim+Pf7YdGJJcUkFSXsJFfB8r1D4Zv8AvBhupHxNjm6rYNDfG+C4DfX6A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 25F9C1F0092B;
	Thu, 10 Dec 2026 09:39:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895585;
	bh=PAjKTnH3wimt5tX0ZAPXmbkKWSnlMrHE1Y+1qaSKXvU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=lCqUYfjcGm6aHJ0iqEwHbn3z+i8fUcYRNxpC6gYoBB8QM7sPCUfL8L5Cng11vPA2I
	 N3JhafUXWCRYk2X0Z69Rfj0xnlwGk+dgDg9r6ZKLQUqh1H6fNbB+IwUKuytQltnlAV
	 9+Fh6S7wVoBac1SHA6gldTps1MG6TgHkEhVbzUn/MUkzfLWV7VGvTpmA3PfDThusZF
	 YLkkuSyE0z5LZv5DzVS5Z/wZSlcZkIPHiPQdez1jysqWWONOg2aNwObBpSr7ue9x7r
	 OQn7g+BqjSPiNyV3nv47iiMevWqtbqoaFF9cd/SznLoO2ucn/lNLltNmqQxYfgjOHP
	 J/SZgX3vHQXJw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7C4E251ED6;
	Thu, 10 Dec 2026 09:39:44 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Thu, 10 Dec 2026 09:39:39 +0000
Subject: [meta-webserver][PATCH] nginx,spawn-fcgi: use https for SRC_URI
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-https_meta-webserver-v1-1-dc5fed1c0c72@ericsson.com>
X-B4-Tracking: v=1; b=H4sIAFtzGmsC/1XMQQ6CMBBG4auQWdsEGinBqxBiOvgjYyKSTkUTw
 t2tsGL5Ft9bSBEESpdsoYBZVF5jiuKUUTf48Q4jt9Rkc+sKm9dmiHHS6xPRmw846RnBlHwuXe0
 8VxVTolNAL99t27R765sf6OL/1Rx1S+v6A4vEVB2IAAAA
X-Change-ID: 20261209-https_meta-webserver-5b45696ab77b
To: openembedded-devel@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796895584; l=2081;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=LxhRnlBKJGKTRbEFc3tMe8mg0vrIc3JvTPzXoxvKhYQ=;
 b=q+aoYuyKbaARbONAWarPi/OV8ftxz1wvHjdDloEoIJwcp2WzXThWB/vM/Tg/+R3VGJgNCpn3V
 hcyYR4nbwl6AwHfaHVginX20G4mJS7hOkcKm6UpIxI6ik6KBORZQLfR
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 09:39:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134308

From: Daniel Turull <daniel.turull@ericsson.com>

Neither the git:// protocol nor plain http protects the integrity or
confidentiality of a download. Use https instead, with protocol=https
for git sources.

Recipes: nginx, spawn-fcgi

Each was verified with 'bitbake -c fetch' from an empty DL_DIR.

AI-Generated: Uses Kiro
Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
 meta-webserver/recipes-httpd/nginx/nginx.inc                  | 2 +-
 meta-webserver/recipes-support/spawn-fcgi/spawn-fcgi_1.6.6.bb | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta-webserver/recipes-httpd/nginx/nginx.inc b/meta-webserver/recipes-httpd/nginx/nginx.inc
index 81919b9eb1..a64e92cccd 100644
--- a/meta-webserver/recipes-httpd/nginx/nginx.inc
+++ b/meta-webserver/recipes-httpd/nginx/nginx.inc
@@ -12,7 +12,7 @@ SECTION = "net"
 DEPENDS = "libpcre2 zlib"
 
 SRC_URI = " \
-    http://nginx.org/download/nginx-${PV}.tar.gz \
+    https://nginx.org/download/nginx-${PV}.tar.gz \
     file://nginx-cross.patch \
     file://0001-Allow-the-overriding-of-the-endianness-via-the-confi.patch \
     file://nginx.conf \
diff --git a/meta-webserver/recipes-support/spawn-fcgi/spawn-fcgi_1.6.6.bb b/meta-webserver/recipes-support/spawn-fcgi/spawn-fcgi_1.6.6.bb
index 5ad93ebc69..7831d5dce8 100644
--- a/meta-webserver/recipes-support/spawn-fcgi/spawn-fcgi_1.6.6.bb
+++ b/meta-webserver/recipes-support/spawn-fcgi/spawn-fcgi_1.6.6.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "http://redmine.lighttpd.net/projects/spawn-fcgi"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://COPYING;md5=e4dac5c6ab169aa212feb5028853a579"
 
-SRC_URI = "http://download.lighttpd.net/spawn-fcgi/releases-1.6.x/spawn-fcgi-${PV}.tar.gz"
+SRC_URI = "https://download.lighttpd.net/spawn-fcgi/releases-1.6.x/spawn-fcgi-${PV}.tar.gz"
 
 SRC_URI[sha256sum] = "4ffe2e9763cf71ca52c3d642a7bfe20d6be292ba0f2ec07a5900c3110d0e5a85"
 

---
base-commit: ff09a5f0e1d490fdaee69370dff55f6c0e706175
change-id: 20261209-https_meta-webserver-5b45696ab77b

Best regards,
--  
Daniel Turull <daniel.turull@ericsson.com>


