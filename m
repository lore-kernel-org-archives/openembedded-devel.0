Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.30592.1796038004355558260
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 03:26:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=lNq1fQiI;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+patrick.vogelaar.belden.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4410D438B0;
	Mon, 30 Nov 2026 11:26:43 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796038003;
	b=Mq88sHn+wScQtgNAVW45kBx8UnrI1QKODsprEUuaY00I5yt+bgrvoSade3uOIg7HQO77
	 bhUqhOb+OC40Iz53RrsB5KeIqcO4iubQFMQPqCD9YI4B2TBlH6aoctW8h26y8m8D/myRm
	 OAQVs3+Y3DrwCP1knnclDzdNn5+f63+H44ArL74U8cMssKJwAN3e7OjdgOm4tfwAj0T1a
	 VgBwPeyTlvYldA31Q5v8QLPHMZDQSMArqEzorydInOpSR70EQN7Y/qf1S4cn0N18NEGMV
	 MD0BD5rEqZmKnfLDko35ADtp2y0zGZHE+pKnCnL2c7I1hCnj/biPsyNa+Ab+W4kK6Yw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796038003;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=3rizxPhYUYwpiRE7iYzezN66w0UQfiXjmM91p9HYw70=;
	b=uBbs5heiGgbKbMcaMfhmAewuR25Wl+nydImvGebJQROCwnjbNeE7RcRA8Sa3tGYzuVjD
	 TBr8g0DIqZ+Guh3vzdnlw2soWBzH79hzEJglktYosCs/qdATcC8WS1Tn3xB/8QsQ6Y0BI
	 oXa7Z6rqsI0gZcNIF3j6mSSUbKBlt5PwntyZQVZ8sYiq+e7sR96A/L2GolNApaFZgLPo/
	 fQSez6i81Nmo1mffDNSqvTFkwKIDKXav/C7FYdvQXYz9tMf2jryXPgdmFHtfF4YpqYIRn
	 OyhEyP62VWVUHbhoUTNP7hT5A9+D+gEZih/exWRLerVzCHp3YAUIpYUAh0La6ErxFfA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 174071F00897;
	Mon, 30 Nov 2026 11:26:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796038003;
	bh=3rizxPhYUYwpiRE7iYzezN66w0UQfiXjmM91p9HYw70=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=lNq1fQiIyvEiTnbaIiXdZgZyeuch0v2SP7siDf/VGNbqOshqDkxk3Dvd/tN2Zj0im
	 Ds6NRRlBXFT6A7/b/XxmvbmlCxI0vluzX87qZUBhgqilUP+GZiksYVUl6tNajcpnSp
	 B4nlxB5kVabtoRczKhjoGNjTwwqwu3qkWBdc4uBcoE0Gm8IMsmX52l4kX0ibBDmJHP
	 ineiP/5HRyXnmKUOf7PBHfVfnqNHsopsS6Dw1+dNz3zSHz7BILrGlqQV2zVSRRFD3g
	 eGJsnXnO4XsBqQEMnqVLZUs/rHv9I0e3rtaxMftkxdoMgVr5UWcAsD1fYIm0Oxkz8/
	 Xhj3ZgNVhWK5A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6C4C24E7E0;
	Mon, 30 Nov 2026 11:26:39 +0000 (UTC)
From: Patrick Vogelaar via B4 Relay <devnull+patrick.vogelaar.belden.com@kernel.org>
Subject: [meta-webserver][scarthgap][PATCH v2 0/5] nginx: fix nginx2root
 related CVEs
Date: Mon, 30 Nov 2026 12:26:34 +0100
Message-Id: <20261130-fix_nginx2root-v2-0-d5bc7476bdab@belden.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAGpdDWsC/3WOQQ7CIBREr9KwFlMginXlPQgxQH9bjIUGEGua3
 l1a1y5fMvNmFhQhWIjoWi0oQLbReleAHipkBuV6wLYtjGhNz4RQhjs7311v3UyD9wlTcyGNNpy
 bpkOlNAUoiV0o5I/jSz/ApM0iRkgKv0GX1QxBimhUSEOvJrmVBxuTD5/9TCab4u9uJrjGRLOaM
 QotP/GbhmcL7mj8iOS6rl9biWRL2gAAAA==
X-Change-ID: 20261123-fix_nginx2root-2c819bc77c9f
To: openembedded-devel@lists.openembedded.org
Cc: Patrick Vogelaar <patrick.vogelaar@belden.com>, 
 patrick.vogelaar.dev@mailbox.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796037998; l=1655;
 i=patrick.vogelaar@belden.com; s=20240201; h=from:subject:message-id;
 bh=E0bJpOhnREpCqfGaGHBhW60n900N+skCxszRMaTefwk=;
 b=ImXB7ytItSjeqgfQBJyI5aq9wJnWNeKUJN+fSo7evWhonKMEg5OLgmsSXZmUcJiktbhESklOX
 iAl0pQVbD20ACKLCJBfgbMGQ/A7VyYBHIrFtNlr0j6kCHkC/8SZ7QH+
X-Developer-Key: i=patrick.vogelaar@belden.com; a=ed25519;
 pk=w0QU8RmOR3hQv1DxMcz6KmySeE8yqbvO0xC1ZSSUNqY=
X-Endpoint-Received: by B4 Relay for patrick.vogelaar@belden.com/20240201
 with auth_id=125
X-Original-From: Patrick Vogelaar <patrick.vogelaar@belden.com>
Reply-To: patrick.vogelaar@belden.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 11:26:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133534

this patch set fixes the 5 CVEs listed in nginx2root [0] fox nginx 1.26:

* CVE-2026-123007
* CVE-2026-123634
* CVE-2026-123633
* CVE-2026-121810
* CVE-2026-113425

[0] https://nginx2root.com/

Changes in v2:
- Add missing space for CVE tag.
- Link to v1: https://patch.msgid.link/20261123-fix_nginx2root-v1-0-1b30332ed757@belden.com

Signed-off-by: Patrick Vogelaar <patrick.vogelaar@belden.com>
---
Patrick Vogelaar (5):
      nginx: fix for CVE-2026-123007
      nginx: fix for CVE-2026-123634
      nginx: fix for CVE-2026-123633
      nginx: fix for CVE-2026-121810
      nginx: fix for CVE-2026-113425

 .../nginx/nginx-1.26.3/CVE-2026-113425-01.patch    |  94 ++++++++++++++
 .../nginx/nginx-1.26.3/CVE-2026-113425-02.patch    |  44 +++++++
 .../nginx/nginx-1.26.3/CVE-2026-113425-03.patch    |  87 +++++++++++++
 .../nginx/nginx-1.26.3/CVE-2026-113425-04.patch    |  72 +++++++++++
 .../nginx/nginx-1.26.3/CVE-2026-113425-05.patch    | 116 +++++++++++++++++
 .../nginx/nginx-1.26.3/CVE-2026-121810.patch       |  70 +++++++++++
 .../nginx/nginx-1.26.3/CVE-2026-123007.patch       |  95 ++++++++++++++
 .../nginx/nginx-1.26.3/CVE-2026-123633.patch       |  52 ++++++++
 .../nginx/nginx-1.26.3/CVE-2026-123634-01.patch    |  75 +++++++++++
 .../nginx/nginx-1.26.3/CVE-2026-123634-02.patch    | 139 +++++++++++++++++++++
 meta-webserver/recipes-httpd/nginx/nginx_1.26.3.bb |  14 ++-
 11 files changed, 857 insertions(+), 1 deletion(-)
---
base-commit: 2db6aece32c7f8ebf6015b468e1b4e21de072e3b
change-id: 20261123-fix_nginx2root-2c819bc77c9f

Best regards,
--  
Patrick Vogelaar <patrick.vogelaar@belden.com>


