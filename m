Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6573.1797976864109253271
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 14:01:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=FYONwfpp;
 spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: devnull+info.algorism.eu@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B7A9E61D71;
	Tue, 22 Dec 2026 21:55:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797976530;
	b=k/fGmf/oS9rQYvzL3JJRv/IIF1TTGVw+em487Ixux2byzJCFYk99aOoy6e/DEn6/RNwX
	 Crc/PYuHOnQ4ejARWDUCLtz589G7SW/xPsyfMzOhBzm/WyLwLJxuRdyJrLw5NgP2XB0nW
	 4k16hQbHS+Iu61Uidu/iCB266LlZAVjtXKvLJ4Qbq2iXCNCZZkZF7/ghb4zOCYQSO66X9
	 z1AlEqJLp/fKqp5Hov94x38ihTskpWFlP+t5VG9mPD+5TALToxRkL1SLDQzKMI7ay5N7A
	 X7KCG82mYPXOO3dYSB4plXH4osnjL0artF7uqgl5sIuU8/4hpI7v7c887O9zsdWPuOw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797976530;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=QmBeP/SXSE3pv0KS5q3TSD9oDyg5Yo4a4EZHpTbgdgs=;
	b=D8YZSOgQ40GcaLqDlRt0/DaYbxt2WUoYF8c53v2W0YIUocQb4/2u68dgTf2tnATSOrTw
	 nHklKUzJeRbCPAt+6cW3SgrxdJcBNClYNbtj7lq4I1eB17V7ckScCKneYlE8Xu5kQiIX9
	 exoXhk24Ksh1N6FO/vDy9pzy17flhVhhdJ+vB9Pc/siyDMHi26e9d6PezV/suXpKJyrTn
	 pTQov1IPondGcm0kjfI+bs1SEUkvApJgrwq7LZuwXlpx+k7lbwGx1zARdUUKF9w6epvlR
	 mY940y9xBlw3nqMYEtPJmNs/m4VqFBWnkZrTi4L58kxgAaJAT7MLDiwgpgahmVrlCCA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DA1761F000DB;
	Tue, 22 Dec 2026 21:55:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797976530;
	bh=QmBeP/SXSE3pv0KS5q3TSD9oDyg5Yo4a4EZHpTbgdgs=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=FYONwfppmrUr9Q3OguIL0a0CbpbKWHdcrNm0NMhrbty0Ogyt9w3G/MCZqNR2MKzQ5
	 5c6MrdTG2gja0An5Te8rxbxF5D5ktjpIfExKtvPDXAgWROhIA5848SxMJTKecPpMZe
	 59uNMjeTUdBWae3rNHJqxA4Ss6byITZZIoFZpnOwEqInkciX+06Q8Rmqnrt9wCo9eG
	 WcDCZtVIrAaUqyPrIDUXRiUDJaNIjUxlo0ll1w8VObvHixASTLTi1iJpDQVX/WXalF
	 eQrFrBIa1JbcrZtuzUnmD76hiClvvDAZBprbdR5p6j65LT9+shMr39fU8Q561fzd+M
	 msA+iSeRx8Rbg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 59BFA56B3F;
	Tue, 22 Dec 2026 21:55:29 +0000 (UTC)
From: Wais Abawi via B4 Relay <devnull+info.algorism.eu@kernel.org>
Subject: [meta-oe][PATCH 0/4] opencv, opencv4: fix CVE-2026-135290 and CVE-2026-137083
Date: Tue, 22 Dec 2026 22:55:28 +0100
Message-Id: <20261222-opencv-cve-master-b4-v1-0-e6237c264c82@algorism.eu>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIANDxKmsC/yXMQQrCMBBG4auUWTuQDhLBq5QukumvRmhSkhiE0
 rsbdfkt3tupIAcUug47ZbRQQood42kgfbh4B4elm8SIHUWE04aojbWBV1cqMvszm4suzllVbw3
 1dMu4hfdvO81/l5d/Quv3Na2ojhNmOo4PCoq21IEAAAA=
X-Change-ID: 20261222-opencv-cve-master-b4-07cdaa6ccb60
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>, Wais Abawi <info@algorism.eu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797976528; l=2508;
 i=info@algorism.eu; s=20261222; h=from:subject:message-id;
 bh=ggaO7Cb79gilqCXzsFix1xasWKS6oOqGsVpYs7+ten8=;
 b=L+Y3Yfx6e8e0EGDvaAHsCzRWiaKtdWgKFiwj77JKHp3CEmY1yO34TMEh3Fi81L91SWaG9qWEU
 xpD/iwauRNMBbAbAhvw4gCGS1qkHJTuHoPvnNdOXNMOkKbCkPw3wg74
X-Developer-Key: i=info@algorism.eu; a=ed25519;
 pk=/GXOawBxhobKhuFkVIiJsqVg3eMeboj4dpQmP4nWMfU=
X-Endpoint-Received: by B4 Relay for info@algorism.eu/20261222 with
 auth_id=1969
X-Original-From: Wais Abawi <info@algorism.eu>
Reply-To: info@algorism.eu
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 22:07:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134888

This series fixes two OpenCV CVEs from November 2026 on master, in both
recipes: opencv (5.1.0) and opencv4 (4.14.0). One CVE per commit.

- CVE-2026-135290 (core, YAML parser, infinite loop): fixed upstream on
  4.x by PR #31041 (ede3313ae715). It is not merged into OpenCV 5.x yet,
  so the opencv 5.1.0 patch is the 4.x commit; it applies with line
  offsets only.
- CVE-2026-137083 (videoio, built-in MJPEG encoder, out-of-bounds read):
  fixed on 4.x by PR #31094 (a85f8a0de94a) and on 5.x by PR #31525
  (85fbc2083737). Each recipe takes the commit from its own branch.

No OpenCV release contains either fix yet. The latest releases are
4.14.0 and 5.1.0, which master already has, so an upgrade is not an
option today. The patches can be dropped with the upgrade to 4.15.0 and
to the next 5.x release.

Stable branches with an affected OpenCV version:
- blacksail: opencv 4.14.0 (the opencv4 patches here apply unchanged)
- wrynose: opencv 4.13.0
- scarthgap: opencv 4.9.0
whinlatter (4.12.0) and walnascar (4.11.0) are affected as well but are
EOL.

A backport of the two opencv patches for scarthgap is sent alongside
this series as [meta-oe][scarthgap][PATCH]. Backports for blacksail and
wrynose can follow once this is in master.

Testing: each patch stack (all SRC_URI patches in order, then the new
ones) applies with patch --fuzz=0. OpenCV was built with cmake for core,
imgproc, imgcodecs, videoio and ts on x86-64, and the new upstream tests
(Core_InputOutput.FileStorage_YAML_dash_line_after_first_document and
Videoio_MJPEG_Gray.roundtrip/*) pass with the fixes and fail without
them. No bitbake build was done.

Signed-off-by: Wais Abawi <info@algorism.eu>
---
Wais Abawi (4):
      opencv: fix CVE-2026-135290
      opencv: fix CVE-2026-137083
      opencv4: fix CVE-2026-135290
      opencv4: fix CVE-2026-137083

 .../opencv/opencv/CVE-2026-135290.patch            | 59 ++++++++++++++
 .../opencv/opencv/CVE-2026-137083.patch            | 90 ++++++++++++++++++++++
 .../opencv/opencv4/CVE-2026-135290.patch           | 55 +++++++++++++
 .../opencv/opencv4/CVE-2026-137083.patch           | 80 +++++++++++++++++++
 meta-oe/recipes-support/opencv/opencv4_4.14.0.bb   |  2 +
 meta-oe/recipes-support/opencv/opencv_5.1.0.bb     |  2 +
 6 files changed, 288 insertions(+)
---
base-commit: 05bc2d66d5f3b3dd1121b299bbc596dea2a47e73
change-id: 20261222-opencv-cve-master-b4-07cdaa6ccb60

Best regards,
--  
Wais Abawi <info@algorism.eu>


