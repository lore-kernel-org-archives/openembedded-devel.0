Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6572.1797976864105432063
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 14:01:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=TqP6hqn9;
 spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: devnull+info.algorism.eu@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7E3EE62351;
	Tue, 22 Dec 2026 21:55:31 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797976531;
	b=1cBHWL9L3sqMpzCrT9kFbRKRbmfI7f1IHgOaKA4hxr9ifo84rWlAvZzfLTRGk2TwsXpY
	 EPQPQGuvevV5X8YozHeWWV9O2tcq9CQwTfnYoQnJilQwIpwgQOdYGcx/d1JL5NkhVPbJC
	 FHX1js2Ot2ow78ckin0QqsQAtBc8mw77DidTUsYrdQSj1JF4Kgj13eIwqk5pWucbgVZWk
	 92KcYJLAr8rJAZog1/8FLuOnNmGJ/aoHV85LC6Jj5kipliApoMY4DZDGGPSFMSX9O9G98
	 1J4toNudIWgm6oleiZyqroPsRNQZVwjTFaU+kcNpcob0XQUCAS7p1XxAYtuhPHIUOdQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797976531;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ArSgyGVHAwz4khKSOkL6FZX4F4FxCeFdUO/dH7ZnIQs=;
	b=JSbaodPAzcDWKtXcOipFKERBJFP+YUFqDhXMKq9hAJcSUUgbYgxjnlvZ43b37/yYm1cI
	 1aH8ybOm2oDhe/oQ+3sTxX3WmDjaulhswjSWBJCqiwERVX1hPPPU9uj9kEv1aUveNrvfJ
	 EL4JSQxb77b/N8A5DgAKC93TY3VvQgUxgwsxbFCjF+RG3lLoiSXXEQdWn8taN9zX/7Mc8
	 Zv0G5eXGnzNWsMlMqo0ADbAuiXcbGiSxOxymx8QDO531eAf0RjQhtUCPMGWEXQN/Qp8fR
	 RV7uhsIioEsZb6UC40XZH01qXXE20speyESb/1msuOFka+dIHsjnrHrKnDFm0OPqufw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6DFD01F000DC;
	Tue, 22 Dec 2026 21:55:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797976531;
	bh=ArSgyGVHAwz4khKSOkL6FZX4F4FxCeFdUO/dH7ZnIQs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TqP6hqn9MOs0uA1ICQKNQyhMsybLAkSo9EbVoJLk32ZIAcmu5WMy9GKOkvUmoRj6x
	 NtaHrVjLEggGG0zNwGA1/U798Y2slskqOvpdcpa3jr7qxxnnpeLdmPxozrD4Xe18us
	 Sy+rVVtkXE+78JweXlK7KQTL5b0PvQC0tUAnalHTNZcUrEnIQPtpHLy8isTUUConzc
	 I7Vm2cKQ+iqm/q7n481wDh4BJ7jqcMizMYSdUTcwPem0ut63wG1bgfdRLl0PoQWuQ1
	 r4K7Gpb77X2FmBR5kJjIUp3d46KAm/Pl0WP9eKvpaxI0xHxBb62U5GlEIfUaTEEX8H
	 fo/o27nrDIUAQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F183256B37;
	Tue, 22 Dec 2026 21:55:29 +0000 (UTC)
From: Wais Abawi via B4 Relay <devnull+info.algorism.eu@kernel.org>
Date: Tue, 22 Dec 2026 22:55:29 +0100
Subject: [meta-oe][PATCH 1/4] opencv: fix CVE-2026-135290
MIME-Version: 1.0
Message-Id: <20261222-opencv-cve-master-b4-v1-1-e6237c264c82@algorism.eu>
References: <20261222-opencv-cve-master-b4-v1-0-e6237c264c82@algorism.eu>
In-Reply-To: <20261222-opencv-cve-master-b4-v1-0-e6237c264c82@algorism.eu>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>, Wais Abawi <info@algorism.eu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797976528; l=4484;
 i=info@algorism.eu; s=20261222; h=from:subject:message-id;
 bh=7zghDcbwKMpwI24RR1WiEFYEy/tQD4Myo/Vkk5vpwHw=;
 b=UZTyRYXKrQ/BO/23oDSAkRkCpQ3KMdxy9oHxZ0Njr4U0nj/jnpmvQGgz6W16ZQs1FtzDWX3Kv
 D1XAcgM638iBljja/TxvPwvAe+zgff1ql+y74gZts5BNIjB339fyY8Y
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
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134887

From: Wais Abawi <info@algorism.eu>

OpenCV through 4.14.0 and 5.0.0 through 5.1.0 contains an infinite loop
vulnerability in YAMLParser::parse that allows attackers to cause denial
of service via crafted YAML dash lines. A line that starts with '-' but
is not '---' after the first document, opened through cv::FileStorage,
hangs the thread at full CPU.

Backport the upstream fix [1] from PR #31041, which reports a parse
error for such a line. The fix is merged into OpenCV 4.x only and has
no 5.x commit yet; it applies to 5.1.0 without changes apart from line
offsets.

Reference:
https://nvd.nist.gov/vuln/detail/CVE-2026-135290

[1] https://github.com/opencv/opencv/commit/ede3313ae7157662b6c038adf758ad409cfedf40

Signed-off-by: Wais Abawi <info@algorism.eu>
---
 .../opencv/opencv/CVE-2026-135290.patch            | 59 ++++++++++++++++++++++
 meta-oe/recipes-support/opencv/opencv_5.1.0.bb     |  1 +
 2 files changed, 60 insertions(+)

diff --git a/meta-oe/recipes-support/opencv/opencv/CVE-2026-135290.patch b/meta-oe/recipes-support/opencv/opencv/CVE-2026-135290.patch
new file mode 100644
index 0000000000..ff6838f6d5
--- /dev/null
+++ b/meta-oe/recipes-support/opencv/opencv/CVE-2026-135290.patch
@@ -0,0 +1,59 @@
+From 29a31a187daa221ab80537417b3136c199db2b55 Mon Sep 17 00:00:00 2001
+From: Pu Cheng <geekpupu@gmail.com>
+Date: Sun, 22 Nov 2026 03:39:22 +0800
+Subject: [PATCH] core: report an error for a '-' line after the first YAML
+ document
+
+After the first document, YAMLParser::parse() expects the next one to
+start with '---'. A line that starts with an alphanumeric character is
+rejected with "The YAML streams must start with '---', except the first
+one", but a line that starts with '-' and is not '---' is neither
+consumed nor rejected, so the loop that looks for the next document
+never advances and FileStorage::open() does not return.
+
+Report the same parse error for such a line.
+
+Backport Changes:
+- The fix is merged into OpenCV 4.x only; there is no 5.x commit yet.
+  Taken from the 4.x commit, it applies to 5.1.0 with line offsets only.
+
+CVE: CVE-2026-135290
+Upstream-Status: Backport [https://github.com/opencv/opencv/commit/ede3313ae7157662b6c038adf758ad409cfedf40]
+
+Signed-off-by: Wais Abawi <info@algorism.eu>
+---
+ modules/core/src/persistence_yml.cpp | 2 ++
+ modules/core/test/test_io.cpp        | 7 +++++++
+ 2 files changed, 9 insertions(+)
+
+diff --git a/modules/core/src/persistence_yml.cpp b/modules/core/src/persistence_yml.cpp
+index a79195e6aa..dc19c4b92c 100644
+--- a/modules/core/src/persistence_yml.cpp
++++ b/modules/core/src/persistence_yml.cpp
+@@ -844,6 +844,8 @@ public:
+                     }
+                     else if( first )
+                         break;
++                    else
++                        CV_PARSE_ERROR_CPP( "The YAML streams must start with '---', except the first one" );
+                 }
+                 else if( cv_isalnum(*ptr) || *ptr=='_')
+                 {
+diff --git a/modules/core/test/test_io.cpp b/modules/core/test/test_io.cpp
+index c156a4febc..2931dd375f 100644
+--- a/modules/core/test/test_io.cpp
++++ b/modules/core/test/test_io.cpp
+@@ -1972,6 +1972,13 @@ TEST(Core_InputOutput, FileStorage_YAML_empty_key)
+     ASSERT_EQ(0, std::remove(fileName.c_str()));
+ }
+ 
++TEST(Core_InputOutput, FileStorage_YAML_dash_line_after_first_document)
++{
++    // a line that starts with '-' but is not '---' after the first document
++    const std::string content = "%YAML:1.0\n---\na: 1\n...\n- 2\n";
++    EXPECT_THROW(FileStorage(content, FileStorage::READ | FileStorage::MEMORY), cv::Exception);
++}
++
+ TEST(Core_InputOutput, FileStorage_write_to_sequence)
+ {
+     const std::vector<std::string> formatExts = { ".yml", ".json", ".xml" };
diff --git a/meta-oe/recipes-support/opencv/opencv_5.1.0.bb b/meta-oe/recipes-support/opencv/opencv_5.1.0.bb
index d2b7a2651c..dd7761d932 100644
--- a/meta-oe/recipes-support/opencv/opencv_5.1.0.bb
+++ b/meta-oe/recipes-support/opencv/opencv_5.1.0.bb
@@ -35,6 +35,7 @@ SRC_URI = "git://github.com/opencv/opencv.git;name=opencv;branch=5.x;protocol=ht
            file://download.patch \
            file://0001-Make-ts-module-external.patch \
            file://0008-Do-not-embed-build-directory-in-binaries.patch \
+           file://CVE-2026-135290.patch \
            "
 UPSTREAM_CHECK_GITTAGREGEX = "^(?P<pver>\d+(\.\d+)+)$"
 

-- 
2.53.0


