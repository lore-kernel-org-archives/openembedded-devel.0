Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6665.1797977140471338173
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 14:05:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=eKEfsJ1U;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+info.algorism.eu@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CE17E43E51;
	Tue, 22 Dec 2026 21:55:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797976553;
	b=qg5ydOe/oCSrGAKcgIo3RAPoK9NnFLCo4dF7Q+qnsBFvXGTeucYGuVGWreN3Z+cE0ziS
	 nqssRSIqEY93HnPBGQG0PbcVnNZa6Vocc77sm6cWLguBZouXwiajutue88flSqTXVTGp3
	 zIjoUXCjkHWWD+LhxypgOzEd0eAn8xJ5z+plokzA3cPKtOwVYgGurjiSAtU8f/76yQdY8
	 5AgvDEnGLAMftfJcOOY6xYjK7OXeLPEnBSMORyY9jkKMcBCGj8ntflRRmT5dxhyaeWiuO
	 he0sHKrZ6pBc6pWCWLgUM7zgFGXvUf8AMY4eal/Y9xEdsY49JaVTju4rc/D3cmZFqiQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797976553;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=3xy/UtKh9u6X7WSNNLQSOskNm6/QH64RgGQ2+69ZlBQ=;
	b=01PhdbzZFvY0xAO/QiYhp35irR3OoLSNAXxkh5Rztfe67Erw9Uz+DOhgTOIzWBevPanl
	 oQ0QRA2k5PeEHGoEc6cp7sb4XzTx5xOlZ0Rxmoem76gPEKmKxMKBPpJ687ZFMn8o4UhYy
	 ujL8DUGvItPjH07fmIAjz1FKpnY48vgRblMtVZHb5BNgycXe0/7E2A7fLunwGVmF8JuXD
	 SavvwdQ0W8sEG+dWU+I+vjWxCDrH3IPK+2fUg18ccKvoBCA/cWZhqkfcBQgcYAlq0uKNx
	 FZqOLOALdajHrZkpsCZDaEU9tTi5/9zOopNvrIpzk9Cr97sH+UBJ/aFva8vlS1boS0g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 458011F000D9;
	Tue, 22 Dec 2026 21:55:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797976553;
	bh=3xy/UtKh9u6X7WSNNLQSOskNm6/QH64RgGQ2+69ZlBQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=eKEfsJ1U7Q8wxTGNZbz7Pcl2K5QV2MEF9KlsO1wp1VGnh/J3FY2e/JsfhunM+liFn
	 H6mLHog2kBK0hqjP1sScDQaZ032AdvBUkQlFIXqpPp2U2m1ai1UnO3vKS4ZDggAKLX
	 80B+YBeBJ+d+uPuqFDEP3OZFLT+0GZPfF90wgHsiC0AVwB1FTBLUYoUsDfKnmSAdMJ
	 SGazFDhX42+HIBw7UCfRiRK3j3F8lbsd+dKjBDpTze25N8DQXBJ2f/G4Ka9IgLIzie
	 Im+yZ+0cetY/830aoHOptyN9slEcErEDSsGyhj09vcWU4wGHuxkr07jOjETcpXbKfI
	 J32q1cjYHjs+w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CD52C56B3C;
	Tue, 22 Dec 2026 21:55:52 +0000 (UTC)
From: Wais Abawi via B4 Relay <devnull+info.algorism.eu@kernel.org>
Subject: [meta-oe][scarthgap][PATCH 0/2] opencv: fix CVE-2026-135290 and CVE-2026-137083
Date: Tue, 22 Dec 2026 22:55:51 +0100
Message-Id: <20261222-opencv-cve-scarthgap-b4-v1-0-15658e8b6a40@algorism.eu>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAOjxKmsC/z3MQQrDIBBA0auEWXegGUwpvYq40OkksVAVtVIIu
 XtNC12+xf8bFMleCtyGDbI0X3wMHeNpAF5tWAT9vRvoTJeRiDAmCdyQm2Bhm+u62IROoeP5SpO
 zSomCXqcss39/z9r8XF7uIVyPnX5KtRjF6P/EwL5/AISiAyCPAAAA
X-Change-ID: 20261222-opencv-cve-scarthgap-b4-bcf825ba44e4
To: openembedded-devel@lists.openembedded.org
Cc: Anuj Mittal <anuj.mittal@oss.qualcomm.com>, 
 Wais Abawi <info@algorism.eu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797976552; l=1705;
 i=info@algorism.eu; s=20261222; h=from:subject:message-id;
 bh=lT467E2u0eimPxizzmNVNdFr7Tpa57QMtGeFMlJ/yew=;
 b=EmN3qV0t8nVYUMwRpEmFEDadVhPdKG2kg7EjP/L9nVoa0vH4HMtKcIankUFQQvdSgc4VXFvS7
 yHlngTNYk5ECG6ShFicV8cjCyg9rmreMNHeKPSdKZAP28bi5JCrE+4/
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
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134891

Backport for scarthgap (opencv 4.9.0) of the two fixes sent for master
in "[meta-oe][PATCH 0/4] opencv, opencv4: fix CVE-2026-135290 and
CVE-2026-137083",
Message-ID: <20261222-opencv-cve-master-b4-v1-0-e6237c264c82@algorism.eu>

- CVE-2026-135290 (core, YAML parser, infinite loop): upstream 4.x
  PR #31041 (ede3313ae715). Applies with line offsets only.
- CVE-2026-137083 (videoio, built-in MJPEG encoder, out-of-bounds read):
  upstream 4.x PR #31094 (a85f8a0de94a). The code change is unchanged;
  the new test is placed at the end of the test file because the test it
  follows upstream does not exist in 4.9.0 (noted under "Backport
  Changes" in the patch).

No OpenCV release contains either fix, and scarthgap stays on 4.9.0, so
these patches are the only way to get the fixes there.

Testing: the recipe's patch stack plus the new patches applies with
patch --fuzz=0. OpenCV 4.9.0 was built with cmake for core, imgproc,
imgcodecs, videoio and ts on x86-64; the new upstream tests pass with the
fixes, and with the source fix reverted the YAML test hangs and the MJPEG
test fails. No bitbake build was done.

Signed-off-by: Wais Abawi <info@algorism.eu>
---
Wais Abawi (2):
      opencv: fix CVE-2026-135290
      opencv: fix CVE-2026-137083

 .../opencv/opencv/CVE-2026-135290.patch            | 55 ++++++++++++++
 .../opencv/opencv/CVE-2026-137083.patch            | 85 ++++++++++++++++++++++
 meta-oe/recipes-support/opencv/opencv_4.9.0.bb     |  2 +
 3 files changed, 142 insertions(+)
---
base-commit: 4cfdccb464215941c86909ed2539908d6e264adb
change-id: 20261222-opencv-cve-scarthgap-b4-bcf825ba44e4

Best regards,
--  
Wais Abawi <info@algorism.eu>


