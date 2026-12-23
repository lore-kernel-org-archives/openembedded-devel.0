Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2328.1797991266797436668
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 18:01:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=b2+Luetv;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+thomas.roosesweb.de@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E9B0940752;
	Wed, 23 Dec 2026 02:01:05 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797991265;
	b=HhIH1Fx0yOCoe5QqW9nOxCi1uDs4csMKP9Emw2Txe23Gh7lsuuZOevixM0Q1F8V71+ml
	 MTMjr3BQtg7lDPxbdMK8FS/n5k4pT7rGC0a9Y1/zI5Kex0Hp/du1T5WfG+89Hwwu5I69a
	 kbDRfHEzdziGeIKyyRdrtPYJMgKItsZF3rXnh353kwYq42ySw/8ri5QwOXWHrE6OwAmMr
	 dFcGozq/iYUAIPYeS4ICdwWAdx5r51ioea/NSN1iATMmi7pIbVa9SsKCWPz9ySRjLk20g
	 ewAEl6NPOdtWpm9ckHc7tJdFqYQHoV5LkQIyNifNO1MUefVdbu7Ydj7BDrJPW8zropQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797991265;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I7FtKRC+snNbnBhHVXUNHsaB3pVyl2Q+A0GjqNj/rzY=;
	b=2aPrVue9gNTKGESX6VkqUzuAAFSvyakuXQg+QIUKjvbbsrl1O4HgQ4S8MJlvwNT9lpJt
	 vbZjxxupfTpgaGqxTJ7YFy2Z+hJzi0kigr2Rc+PgEjVWUHu0vYnLZIoXLO9TnoIrc2SSu
	 D6NL04c4MxWIFCSb75madvGwGgXWCXkdK4h2/1Y0RmVwC8ISctWuFnETmeUTczOm7rGAX
	 2ufyDobwvmFGPKdi4ZYN9HG6uXkTbmKb/ht+Scmv6sjcTUHfNc/7w1GvNtWBik1xYgSH8
	 5JGF8yN5UU1nL74acyaVMEZ5mHZVZMvdOMwFfT0gkUtQKa9GIEuchbBdLmNyxwfIQpw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2AE191F000DA;
	Wed, 23 Dec 2026 02:01:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797991265;
	bh=I7FtKRC+snNbnBhHVXUNHsaB3pVyl2Q+A0GjqNj/rzY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=b2+LuetvTf8tCpgbwvSwmmk0DFMRbXNvmxAN2uNesIUW5xDmOhvzW4sFVlPSFa24v
	 IR86nJhNiQSWVP/sp0nbeQEfj3ZagtuE1nSlRUg9K23tawuqvCl0ZFC2iee3v4cTXn
	 hIGoZyJqGZmSMZVn6FLcmef15/rUw3J0/KL+PqFo3kCVXMNWprzyMmtC+uoYw3p88X
	 IRjZXojMlH7mEAL1wp0HyEnvcbO13lsLVMHTjcz/ifl0kRqDeI2a40FpIFl9aVl0of
	 JVjmQgIeBClDomFcNxgJpHXMUKLkVEvvkh6Eer9fQuByd5xFgSDzuNgMqMQjT1svzW
	 KzrtN1rikpJOA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AD3A556CE6;
	Wed, 23 Dec 2026 02:01:04 +0000 (UTC)
From: "Thomas Roos via B4 Relay" <thomas@roosesweb.de>
Date: Wed, 23 Dec 2026 03:01:08 +0100
Subject: [meta-python][PATCH v2 06/11] python3-aiortsp: add recipe
MIME-Version: 1.0
Message-Id: <20261223-to-meta-python-v2-6-e9ce0caf087a@roosesweb.de>
References: <20261223-to-meta-python-v2-0-e9ce0caf087a@roosesweb.de>
In-Reply-To: <20261223-to-meta-python-v2-0-e9ce0caf087a@roosesweb.de>
To: openembedded-devel@lists.openembedded.org
Cc: Thomas Roos <thomas@roosesweb.de>, Khem Raj <raj.khem@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797991262; l=1869;
 i=thomas@roosesweb.de; s=20261222; h=from:subject:message-id;
 bh=Ps6ukjtf1/BvIxEBNHrz9vrwsQZ2ekncCenUBo3Oh4I=;
 b=TEugdUl98WHWeEhf2ZE4vBVUjuVy22CJN6ebMmVmGpFJbfeywrkqdlH95GgmrHKqpBa8Yq7BJ
 2s8CCn94o40Ar20svKPrHt5CMswQaxUWgoVJ+10CrdygNCr0cSgIBzl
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
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134958

From: Thomas Roos <thomas@roosesweb.de>

Asyncio based RTSP library, used by reolink-aio.

AI-Generated: Claude Code
Signed-off-by: Thomas Roos <thomas@roosesweb.de>
---
 .../conf/include/ptest-packagelists-meta-python.inc   |  1 +
 .../recipes-devtools/python/python3-aiortsp_1.4.0.bb  | 19 +++++++++++++++++++
 2 files changed, 20 insertions(+)

diff --git a/meta-python/conf/include/ptest-packagelists-meta-python.inc b/meta-python/conf/include/ptest-packagelists-meta-python.inc
index aef0b40622..30ddfa4908 100644
--- a/meta-python/conf/include/ptest-packagelists-meta-python.inc
+++ b/meta-python/conf/include/ptest-packagelists-meta-python.inc
@@ -8,6 +8,7 @@
 # ptests which take less than ~30s each
 PTESTS_FAST_META_PYTHON = "\
     python3-a2wsgi \
+    python3-aiortsp \
     python3-appdirs \
     python3-ansicolors \
     python3-asgiref \
diff --git a/meta-python/recipes-devtools/python/python3-aiortsp_1.4.0.bb b/meta-python/recipes-devtools/python/python3-aiortsp_1.4.0.bb
new file mode 100644
index 0000000000..b940f63c8f
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-aiortsp_1.4.0.bb
@@ -0,0 +1,19 @@
+SUMMARY = "Asyncio-based RTSP library, useful to receive video streams"
+DESCRIPTION = "aiortsp is an RTSP client library on top of asyncio. It controls sessions and receives RTP streams, for example from network cameras."
+HOMEPAGE = "https://github.com/marss/aiortsp"
+LICENSE = "LGPL-3.0-only"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=3000208d539ec061b899bce1d9ce9404"
+
+SRC_URI[sha256sum] = "6c2ae08ba78fd9b939a281365fdc323896ae5453c3e2c3c1c3dd43efb120928e"
+
+inherit pypi setuptools3 ptest-python-pytest
+
+RDEPENDS:${PN} += "\
+    python3-asyncio \
+    python3-dpkt (>=1.9) \
+    python3-json \
+    python3-logging \
+    python3-netclient \
+"
+
+RDEPENDS:${PN}-ptest += "python3-pytest-asyncio"

-- 
2.56.1


