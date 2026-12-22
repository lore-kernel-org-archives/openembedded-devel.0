Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.247.1797958839456724436
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 09:00:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=iUqtbLm9;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+thomas.roosesweb.de@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BE2B54419A;
	Tue, 22 Dec 2026 16:54:34 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797958474;
	b=rjMkTBA4JWTp40keSa91n+eUeTP6Lfw2tbn0mSpuLXlQ9kpMCGtTRTFAW5F6a6WoWiqB
	 rajKArgWnfH11PsfuT8drlaXew5MAX/GbQwhU1ybkMl/YWx82EdM3ixp2Zw0ofnD0UYnz
	 kTAzbwKMrL3iT3wI0cQnvkUUPKqbZKwJyHbkC+zjkXfHfqkwZDSaEh67hAycebAbhjh9z
	 XTP6GgZfFYGW230UeGt83e0ANSEAwNRqi7szCgqdhT+CxNCb+HCQBZPQHmpVfKVgPVGHp
	 XKZs0cGtrqKwCYz3wMPCmahVBhGsNZFRL2vyLhsxVWcoqWUHK0YVVH7llfjh25ezrew==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797958474;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=y7N/WK80L2GUqKFwzDNPpo+J5/oX+NlFgFHLtRx2Wug=;
	b=JbsqozmFcGVEefJ/8soy4jL5Pk8c3BouUBK95EhzFCzOyBKI9r69oYMnmB0wb8Pt92M/
	 LEBWYNHrNTqwJEIxnNt80Q6n8fiRHk5xDbtAggaIKyZ1Be6uT7Rp6EbkM/1MCjGl/7bV1
	 i1Cm1cgBb6npFmNwCFE5RLEAoHwNM+nXovMeILXyi+fuREWAWXuUcNCUHrpZA7Bi9kPmJ
	 k0K7QUVMfEm34cI3fDo4DikKyl2wceT9NzCrbdpN4kYKDzbeGuBiBCWDbreVgPeK60LTO
	 ewOL30G7se57W9KNO8kP+mBBLPrlS2kw+TiF1fatHOw68ijh24vBt4pxKUkplHUYtig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EB5061F000E4;
	Tue, 22 Dec 2026 16:54:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797958474;
	bh=y7N/WK80L2GUqKFwzDNPpo+J5/oX+NlFgFHLtRx2Wug=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iUqtbLm9639ISSZ7qvxv1IeozA4qvEDMUyixq19XWi5q0jzAczGkq9JbvIE60rGxj
	 1wnWt19bHDOpHJYrDvEVOoA0kYbvjY1Esf9jlwwxVroChYG/jO8pMnHjpzFO+3OWwd
	 rXZWNYsISfSHeNvSxtWL/bRhJrd8swCnL7cSG7oepnY/IemlG7jtXBqCD0yR1olsQP
	 mEHVHP9Ojlo2+YxE35ajdVXHOaF3fC6khCXPefUJ5aCi2rcr6HhWjdIWnJqLTGL27z
	 3OO+EOGwA+QHEEKo5HP6OUgAFbBnWizvZrs6v0YQhbfX6ZhyEjZN5Xrv8Mez0m4ufD
	 uhHM6InYzH92Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 79702569A8;
	Tue, 22 Dec 2026 16:54:33 +0000 (UTC)
From: Thomas Roos via B4 Relay <devnull+thomas.roosesweb.de@kernel.org>
Date: Tue, 22 Dec 2026 17:54:39 +0100
Subject: [meta-python][PATCH 10/12] python3-striprtf: add recipe
MIME-Version: 1.0
Message-Id: <20261222-to-meta-python-v1-10-c8dba9241292@roosesweb.de>
References: <20261222-to-meta-python-v1-0-c8dba9241292@roosesweb.de>
In-Reply-To: <20261222-to-meta-python-v1-0-c8dba9241292@roosesweb.de>
To: openembedded-devel@lists.openembedded.org
Cc: Thomas Roos <thomas@roosesweb.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797958469; l=1018;
 i=thomas@roosesweb.de; s=20261222; h=from:subject:message-id;
 bh=9eIjwNGggF4QDG385Mr4x1fviZOz6CkGLBp3H8BIHmk=;
 b=L5/9IwPbpS4jm/dBJr33hpo88gdmhHYxZUWp8x1xzyM3ukXm8g9W5kUUhoGiGtY4R4bPqRlax
 uhynwXi8CioC18DY91O34GLRGbkqNAbVW14W+6ERluoVYJQDi9jt8hI
X-Developer-Key: i=thomas@roosesweb.de; a=ed25519;
 pk=GZwKL/Qvq2KBmk/P/CZ47Z5bSM9Exb7p633PoRhVb8E=
X-Endpoint-Received: by B4 Relay for thomas@roosesweb.de/20261222 with
 auth_id=1967
X-Original-From: Thomas Roos <thomas@roosesweb.de>
Reply-To: thomas@roosesweb.de
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 17:12:32 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134870

From: Thomas Roos <thomas@roosesweb.de>

Converts RTF to plain text, used by xknxproject.

AI-Generated: Claude Code
Signed-off-by: Thomas Roos <thomas@roosesweb.de>
---
 .../recipes-devtools/python/python3-striprtf_0.0.29.bb        | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/meta-python/recipes-devtools/python/python3-striprtf_0.0.29.bb b/meta-python/recipes-devtools/python/python3-striprtf_0.0.29.bb
new file mode 100644
index 0000000000..4a1003e3ee
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-striprtf_0.0.29.bb
@@ -0,0 +1,11 @@
+SUMMARY = "Simple library to convert RTF to text"
+DESCRIPTION = "striprtf converts Rich Text Format (RTF) files to plain text."
+HOMEPAGE = "https://github.com/joshy/striprtf"
+LICENSE = "BSD-3-Clause"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=7f34550ca55dff99b9d50c5b28f4c266"
+
+SRC_URI[sha256sum] = "5a822d075e17417934ed3add6fc79b5fc8fb544fe4370b2f894cdd28f0ddd78e"
+
+inherit pypi python_hatchling
+
+DEPENDS += "python3-hatch-vcs-native"

-- 
2.56.1


