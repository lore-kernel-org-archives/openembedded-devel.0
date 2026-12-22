Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6576.1797977140470520330
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 14:05:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=o3IIE4k3;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+info.algorism.eu@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 39F704022A;
	Tue, 22 Dec 2026 21:55:54 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797976554;
	b=CQBVlxHdMtEpUxz4h0aF2AICiMhzwbsZLODap9j/6sEQvnGOl7+7JXwgCjz/DGnc89yF
	 w5pfWAJpAxcZgbJixHwrYMyRstGFQtXh1Dx+xkU+uhSWQMg/QgmtTnIPnQhOesiUDX97P
	 sR6Utwu5kPw+dOvUdevmenLNR4nucNDLhK1FBm6x8Pr0JwrY6mNmeJfmfQ/33xIixsH8B
	 SlD7d2jxhmcQ5GF1m1oYA1t5aEnW0glsv77OxYeVn4XDNtclnaRgNGsdH66jjVoRrSLBq
	 LI66W6xlGOaYzMo+yaem16VyV2nxiEJZ1e5gZl0LHrXIOgOHuFkwDLU1rAlE+M1T/fQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797976554;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JRe0P9Lbe6kQ7VjpA+X3i/0osC85HxdMR6spsQJBe/k=;
	b=02u++Q7LXz0g2XSm2MozNIngkBntXG7WA86eyU6r/nqmDWo16k3bchzVv9cFo5qRX1kk
	 eCKbyKaa/1N3yGlPECyB3qGVhAMsP2ziFjyW/m0u/Mefg0AO2NbHj7JI/OFIzk38V1RlK
	 CAb6P6R6LM3migQav/f/iJ6uCgRzhs1Yhzx4r6xDeCa0/MZHG/yw32lMwnJDjtfmrA+a9
	 95kjzUW9M55xPqtSkuaWv1Qqrv6hxsDGjzebnY337SiSLlYn4NSsFLHio+zl4LOmA2PiS
	 wrA0bZvKW4oqnwEv6A1JY9TIvn2a5VsO5YHH6d4cHLVeYcj7QtVaCEnqWbqEFynSHUg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 85B691F000DA;
	Tue, 22 Dec 2026 21:55:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797976554;
	bh=JRe0P9Lbe6kQ7VjpA+X3i/0osC85HxdMR6spsQJBe/k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=o3IIE4k3HajMg27FDKlUBsm35EPtCm1+X4Zsz7hklj419DLBuoImSL9EDgL0nfX+q
	 c3m/CPf/1sz79cmMtpmwy6YxIvv00QKSg8aTQcxlUwpTYdAdcqWLSeVQmCyiOVf6uk
	 34U6klTq06s0YxWEWwIyUHsORUzVSwkLqF8J4YUQHQL8FKTwwP/6qDKEEiJMV7A3Rm
	 SMyCtvRH9c28vXl3Zt0V87jZhqIyNmv5r9X5PSGhrqB37CRwNGmCVElcb7C8N9DGJq
	 ztynap1Qd/gINDdWehN11VO+Tyd47bdbeHyHtrhv0zeaAifqJnoaFCjwSAQSw2uTEc
	 zvx9IIpgA4TlQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 19AD256B52;
	Tue, 22 Dec 2026 21:55:53 +0000 (UTC)
From: Wais Abawi via B4 Relay <devnull+info.algorism.eu@kernel.org>
Date: Tue, 22 Dec 2026 22:55:52 +0100
Subject: [meta-oe][scarthgap][PATCH 1/2] opencv: fix CVE-2026-135290
MIME-Version: 1.0
Message-Id: <20261222-opencv-cve-scarthgap-b4-v1-1-15658e8b6a40@algorism.eu>
References: <20261222-opencv-cve-scarthgap-b4-v1-0-15658e8b6a40@algorism.eu>
In-Reply-To: <20261222-opencv-cve-scarthgap-b4-v1-0-15658e8b6a40@algorism.eu>
To: openembedded-devel@lists.openembedded.org
Cc: Anuj Mittal <anuj.mittal@oss.qualcomm.com>, 
 Wais Abawi <info@algorism.eu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797976552; l=4297;
 i=info@algorism.eu; s=20261222; h=from:subject:message-id;
 bh=7BEj+x7q/taJgbzigkb34XFX3oPb95X6UNT7dyCnj0g=;
 b=tsbciQ9+EywYMtNeJhPYXOBSQAFyQlaK357Z7mW4l9zzqidc4Wj94l9V9mm5yAvgei0f3XMpN
 VEf/rWloygmBSjMjag2fT/cuWM6aeZj40SoyTwU7exQ5Oo8NOu9KQbE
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
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134890

From: Wais Abawi <info@algorism.eu>

OpenCV through 4.14.0 and 5.0.0 through 5.1.0 contains an infinite loop
vulnerability in YAMLParser::parse that allows attackers to cause denial
of service via crafted YAML dash lines. A line that starts with '-' but
is not '---' after the first document, opened through cv::FileStorage,
hangs the thread at full CPU.

Backport the upstream fix [1] from PR #31041, which reports a parse
error for such a line. It applies to 4.9.0 without changes apart from
line offsets.

Reference:
https://nvd.nist.gov/vuln/detail/CVE-2026-135290

[1] https://github.com/opencv/opencv/commit/ede3313ae7157662b6c038adf758ad409cfedf40

Signed-off-by: Wais Abawi <info@algorism.eu>
---
 .../opencv/opencv/CVE-2026-135290.patch            | 55 ++++++++++++++++++++++
 meta-oe/recipes-support/opencv/opencv_4.9.0.bb     |  1 +
 2 files changed, 56 insertions(+)

diff --git a/meta-oe/recipes-support/opencv/opencv/CVE-2026-135290.patch b/meta-oe/recipes-support/opencv/opencv/CVE-2026-135290.patch
new file mode 100644
index 0000000000..648e689a91
--- /dev/null
+++ b/meta-oe/recipes-support/opencv/opencv/CVE-2026-135290.patch
@@ -0,0 +1,55 @@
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
+index e4f53c353e..3dbdcf75b6 100644
+--- a/modules/core/src/persistence_yml.cpp
++++ b/modules/core/src/persistence_yml.cpp
+@@ -811,6 +811,8 @@ public:
+                     }
+                     else if( first )
+                         break;
++                    else
++                        CV_PARSE_ERROR_CPP( "The YAML streams must start with '---', except the first one" );
+                 }
+                 else if( cv_isalnum(*ptr) || *ptr=='_')
+                 {
+diff --git a/modules/core/test/test_io.cpp b/modules/core/test/test_io.cpp
+index ce287af922..763d6ab135 100644
+--- a/modules/core/test/test_io.cpp
++++ b/modules/core/test/test_io.cpp
+@@ -1680,6 +1680,13 @@ TEST(Core_InputOutput, FileStorage_free_file_after_exception)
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
diff --git a/meta-oe/recipes-support/opencv/opencv_4.9.0.bb b/meta-oe/recipes-support/opencv/opencv_4.9.0.bb
index cf836d3ecf..557879925e 100644
--- a/meta-oe/recipes-support/opencv/opencv_4.9.0.bb
+++ b/meta-oe/recipes-support/opencv/opencv_4.9.0.bb
@@ -31,6 +31,7 @@ SRC_URI = "git://github.com/opencv/opencv.git;name=opencv;branch=4.x;protocol=ht
            file://download.patch \
            file://0001-Make-ts-module-external.patch \
            file://0008-Do-not-embed-build-directory-in-binaries.patch \
+           file://CVE-2026-135290.patch \
            "
 SRC_URI:append:riscv64 = " file://0001-Use-Os-to-compile-tinyxml2.cpp.patch;patchdir=contrib"
 

-- 
2.53.0


