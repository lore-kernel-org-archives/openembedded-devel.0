Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.16102.1796889304801066500
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 23:55:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=lwSk6GYD;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4D9A840605;
	Thu, 10 Dec 2026 07:55:04 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796889304;
	b=zlu+thoJwpOlRiLfaD52KjNyzF/BpKQAiPnCVKbB9XOLf1pEIAuMh7XrIpKSG+ezxASS
	 QT8vtOPFrL+Z7sqQncouQEeHqaY+pTf6oRRiq4UZqIWQxBnmrq8Wj0Jvc4yawsKPIHX1J
	 1f6L6+sT+J23psRqSrOxOwpj77ghOYvyrVBVipjzIpcekJYQ5Z5AVlmSQyc5HICf/Yjyg
	 ai2Fn1r0yXxFZ5ZLUsboYX2JArj5SmAZUOKZXgHQGnvonO4+pNb2NNQYANvu4oWcr5Dqc
	 S770UrBEgpD1WKOlyjm1EUcgI+F+sFIMQmxby2RhqPLKt9ltJwRe138m47Ro5KVk88g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796889304;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=+W02YMvT7qhkkJ6VgN06B4UVa9F/UmeriwUIRtPcBMc=;
	b=R8TABHwZSAyBO/w8dku6XRPlPEODWTujhj1e+lw+O/+P6uKzwBMF7hQd4xcSk9P7lMW8
	 TfAzpGjrYOL4h//JIyfXhPMsNiekBktg8vt320BKgbnnc/p17f2vzPOCQTLN9aZneoqUY
	 x+HGDPs/lPJ/HcvqqsUouNE8yAB4mLZV4t7j1H2odlyW3SLTIvSIXpEN3kJHrbR8pv6h7
	 1ID3AWaie9ngjPOCuHSMKtaHsPkPCYotRXBC7WiY2Nx7Yp4mciazmzqkKldDd59WyDAWE
	 /Jtf9Z/pFV+hegjJCXfJAv+XMQOJec3VmA0rvA2f5fp3cKEM3QW93h9FzM2zv0ktm4g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B09E31F00A04;
	Thu, 10 Dec 2026 07:55:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796889304;
	bh=+W02YMvT7qhkkJ6VgN06B4UVa9F/UmeriwUIRtPcBMc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=lwSk6GYDGwy9gBB2u4kfUoEP1J0/w5o0wOCdeuv2oxuZRi8+BUkLKpOdRZ8f0L0mZ
	 ElySudViVuh/g5cJsZkpWUhMPgqUfIIS6BwpnYBRuXzHdRuG8wjftJOQ9jG6pCNyxK
	 C73NyTKm61eMxwPnJUXuUD/6xeOWNO8EnoHgbJVl0oPmbL46C7fGNR7e5LSE/d1jV0
	 ytdMyORaVIG9EC9E6SJTOb9K2KWMsr6cEUD/fwQbDyXfVgnOmLDmZ1UO9Thr/S0Oe8
	 g0oAOBO4FdnjkATDWI7UYcblu3Ni2/nQQHvk00nLV+46RD3z4YFXqYnG/aQzRK7g7k
	 5GtRct5byOlJg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3E32651E8D;
	Thu, 10 Dec 2026 07:55:03 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Subject: [meta-filesystems][PATCH 0/2] recipes: use https instead of git://
 and http:// in SRC_URI
Date: Thu, 10 Dec 2026 07:54:58 +0000
Message-Id: <20261210-https_meta-filesystems-v1-0-8ae63e0e278d@ericsson.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIANJaGmsC/13MQQ6CMBBG4auQWduElmhSr0KIwfZHxgiSzmAgh
 LtbdefyW7y3kSAxhM7FRgkvFn6OGfZQUOjb8QbDMZtc6U7Wld70qpNcBmhrOn5AVlEMYrytfIj
 HCjF6yvGU0PHyHdfNzzJf7wj6udX/fUP7/ga6IO+hjAAAAA==
X-Change-ID: 20261209-https_meta-filesystems-9139cd53edd9
To: openembedded-devel@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796889302; l=1241;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=k9OgVunfDNQrBBbevb/JEXRwRs3pXmOie2vdAuxkaKI=;
 b=XmQMcQHvH/xBRq+BPpnFQvem6ahH01noq+vdYE2EBXfsSQlXc4Q9KvRbrTuSm/5v5vysJhxkT
 u6RNw41H27OBVC7Lg15zQ5qyh6Vo56PQ5i4UTyTaYBNuqxfNy09dbUn
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 07:55:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134299

Neither the git:// protocol nor plain http protects the integrity or
confidentiality of a download. Fetch from https instead where the
upstream host serves it. Each recipe was verified with 'bitbake -c
fetch' from an empty DL_DIR. Recipes whose hosts do not serve https
are left unchanged.

Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
Daniel Turull (2):
      recipes: use https for SRC_URI
      smbnetfs: use https for SRC_URI

 meta-filesystems/recipes-filesystems/burnia/libburn_1.5.8.bb         | 2 +-
 meta-filesystems/recipes-filesystems/burnia/libisoburn_1.5.8.pl02.bb | 2 +-
 meta-filesystems/recipes-filesystems/burnia/libisofs_1.5.8.pl02.bb   | 2 +-
 meta-filesystems/recipes-filesystems/smbnetfs/smbnetfs_git.bb        | 2 +-
 meta-filesystems/recipes-utils/aufs-util/aufs-util_git.bb            | 2 +-
 meta-filesystems/recipes-utils/f2fs-tools/f2fs-tools_1.16.0.bb       | 2 +-
 meta-filesystems/recipes-utils/xfstests/xfstests_2026.12.07.bb       | 2 +-
 7 files changed, 7 insertions(+), 7 deletions(-)
---
base-commit: ff09a5f0e1d490fdaee69370dff55f6c0e706175
change-id: 20261209-https_meta-filesystems-9139cd53edd9

Best regards,
--  
Daniel Turull <daniel.turull@ericsson.com>


