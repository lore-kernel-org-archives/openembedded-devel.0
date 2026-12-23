Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2403.1797991266796010748
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 18:01:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=ES0B5lfP;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+thomas.roosesweb.de@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D0E9C4016A;
	Wed, 23 Dec 2026 02:01:05 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797991265;
	b=ztHQq1Yq0rqFh2M2Yhz4bIcivus5fKaLJ32Eb/yv/+RGytb+sg8qpIvD6YifGl1s/zBk
	 wO9reaUL9ER5hCjF/01YTzZfZxp+qU+18wfTKPfAedlRPQoJW7Zbwp9C7z8PX0zygOruO
	 PccV7CmLfdfHHj9zTfwXWBmIORVPr/ybY8LlYFsNNjcZjAf35tnh6PiU+3xTqFpEAnuDl
	 ztwosNeOTUMnT3Y8KfZQFHiPZMj+7ZjcuDx6c5hxE4xJDjWsENyihhmvwJLMoqDQfbhus
	 tXI9RNeN+W9HyIqpEKV+Mb5JWyErjDDxrQKEpD1hWiU5NnZUWpWAm/GJI+1/sUCpNqw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797991265;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FWCvFNoEGt7NYnGchMzomzwRxU7rUZ92nXb2kCOnxcg=;
	b=L+a7fJVKOEC/ICgp/gvIOWt/tOTs4KvhLSfDk+WCgMM4Ayfq0d01vJUGw8Jv8GGic4aC
	 M+JFsvgBuNojiziU4s8RmjL/9Te08PBMrGbbjeBA3+sjRXdD3hL6/FNK4jrHmJIebnGb+
	 euS1eS/bZefi0zXkvjOK0/ZS8pM0GVNnVi1JeXBxuD8ugNeGqzgXLhynHKShY3oeJApY1
	 2id+3kcznu001eoNOpe0PHv+87OqCIoDM+sn6uCAUIrdZhy1NVDF4mB7Jp52rI2QVVdiK
	 HQ82Jj0+9tiaQyovFQO57RvphceD4L6KkkJie7FuE3j41gAZUcXERjba/4BETIWvo2Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2176A1F000D9;
	Wed, 23 Dec 2026 02:01:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797991265;
	bh=FWCvFNoEGt7NYnGchMzomzwRxU7rUZ92nXb2kCOnxcg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ES0B5lfPIdmfM7fttjkH8ZqVceBX/48bePmBSShAUGjjtZr0Ce2Q6hZ/pu2S7OT8a
	 hNnl1KpGsk/UzvrWuGN1kI0lv8AU3yAIky1BI80cBpz9h5RubntpKh58Gg0BzrUPD2
	 aaJBB9ohOXTrKZ6wP0EW98Yh89vXHnrO1W4PfmptfHEgam+/p4Jy5+H213A6scHgW4
	 YF9+79X1GBn3hkaBoZcZKlFIAYicksfRz0ZnCLtU/I/KodA8IT0bPsqH/izhBXxnnf
	 4m+63otD3CdodfmRN2KMN2FfdZkddnbk0R9qPqNYqeBYJgXjBzLVpc0IdFGLMZv8Uz
	 O5+7dWQiOplKg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 773AD56CE2;
	Wed, 23 Dec 2026 02:01:04 +0000 (UTC)
From: "Thomas Roos via B4 Relay" <thomas@roosesweb.de>
Date: Wed, 23 Dec 2026 03:01:07 +0100
Subject: [meta-python][PATCH v2 05/11] python3-dpkt: add recipe
MIME-Version: 1.0
Message-Id: <20261223-to-meta-python-v2-5-e9ce0caf087a@roosesweb.de>
References: <20261223-to-meta-python-v2-0-e9ce0caf087a@roosesweb.de>
In-Reply-To: <20261223-to-meta-python-v2-0-e9ce0caf087a@roosesweb.de>
To: openembedded-devel@lists.openembedded.org
Cc: Thomas Roos <thomas@roosesweb.de>, Khem Raj <raj.khem@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797991262; l=2178;
 i=thomas@roosesweb.de; s=20261222; h=from:subject:message-id;
 bh=oTOR6437qDjqfozkuzoYzO4Slm9wz4mluhC/AiFjxOw=;
 b=YzcE7bvP92+Xwvb1wjSKZCVrGE5GN66RPjKXUjZL09oda73ZGmR8/cQlIouB1MUTqIdpQ/aQx
 m/dC5OBhbzPDzwg+Kd3b6WmrVhESMImvG7V4OqFecvLNt5Ku2aZBUkM
X-Developer-Key: i=thomas@roosesweb.de; a=ed25519;
 pk=GZwKL/Qvq2KBmk/P/CZ47Z5bSM9Exb7p633PoRhVb8E=
X-Endpoint-Received: by B4 Relay for thomas@roosesweb.de/20261222 with
 auth_id=1967
X-Original-From: Thomas Roos <thomas@roosesweb.de>
Reply-To: thomas@roosesweb.de
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 08:42:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134957

From: Thomas Roos <thomas@roosesweb.de>

Packet creation and parsing library, used by aiortsp.

AI-Generated: Claude Code
Signed-off-by: Thomas Roos <thomas@roosesweb.de>
---
 .../conf/include/ptest-packagelists-meta-python.inc       |  1 +
 .../recipes-devtools/python/python3-dpkt/run-ptest        |  3 +++
 meta-python/recipes-devtools/python/python3-dpkt_1.9.8.bb | 15 +++++++++++++++
 3 files changed, 19 insertions(+)

diff --git a/meta-python/conf/include/ptest-packagelists-meta-python.inc b/meta-python/conf/include/ptest-packagelists-meta-python.inc
index 05f4e57cee..aef0b40622 100644
--- a/meta-python/conf/include/ptest-packagelists-meta-python.inc
+++ b/meta-python/conf/include/ptest-packagelists-meta-python.inc
@@ -25,6 +25,7 @@ PTESTS_FAST_META_PYTHON = "\
     python3-dasbus \
     python3-dominate \
     python3-dnspython \
+    python3-dpkt \
     python3-evdev \
     python3-execnet \
     python3-fastjsonschema \
diff --git a/meta-python/recipes-devtools/python/python3-dpkt/run-ptest b/meta-python/recipes-devtools/python/python3-dpkt/run-ptest
new file mode 100755
index 0000000000..1ea4c47b0e
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-dpkt/run-ptest
@@ -0,0 +1,3 @@
+#!/bin/sh
+# The tests are part of the modules.
+pytest --automake -o python_files='*.py' --pyargs dpkt
diff --git a/meta-python/recipes-devtools/python/python3-dpkt_1.9.8.bb b/meta-python/recipes-devtools/python/python3-dpkt_1.9.8.bb
new file mode 100644
index 0000000000..b5d11d60c4
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-dpkt_1.9.8.bb
@@ -0,0 +1,15 @@
+SUMMARY = "Fast and simple packet creation and parsing"
+DESCRIPTION = "dpkt creates and parses packets and has definitions for the basic TCP/IP protocols."
+HOMEPAGE = "https://github.com/kbandla/dpkt"
+LICENSE = "BSD-3-Clause"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=331b9d636187a21a45111966949ad115"
+
+SRC_URI += "file://run-ptest"
+SRC_URI[sha256sum] = "43f8686e455da5052835fd1eda2689d51de3670aac9799b1b00cfd203927ee45"
+
+inherit pypi setuptools3 ptest-python-pytest
+
+RDEPENDS:${PN} += "\
+    python3-compression \
+    python3-netclient \
+"

-- 
2.56.1


