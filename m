Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6478.1797976840612927875
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 14:00:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=Sel3yRqe;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+info.algorism.eu@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C41CE411FF;
	Tue, 22 Dec 2026 21:55:31 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797976531;
	b=WCJuBF2HGbFHJN7H1n8x8KC8qnHlQfukbtprrpVn5gg76W/hl4cCXdvDzqm7eXNtJ94Z
	 wXdAFG5QrrEnqQu66JVv3kyMQXFpTA8JP3b0XbutK/AcNi1JCZbE9a175cyz9Jbk/VUdj
	 nMh1N63tab15sgeR2FyfPT5QndtQVdEXSn4cuyeHUKj36LU2JFblnRBZ2qGUOgUlvRmww
	 mBS8JndnLNyQ58+OXQ2dV9RKU5tfTkRvGx6qo369E7ciMjiQTLvqrveL7SOvonNPsxUFU
	 UFnLVIwsmvwZsmZdOCT3b4HbxoB4W/OIv+D3YA8OcMgTxrOm1gtICVol3XOtn7P/v3Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797976531;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LVJk7Wp7A1melUvA0rJmecPtLN0CKZK5HJPtMJ8+A0s=;
	b=tVlp24Ds1JGScBml8BCgzn18XS8gsAzs0tcogrjJHbsamqW3YKrfwZS6FBWbtLUZaPxJ
	 NMQBiIBrCPz2txX0nwd+LomBcZC/ecqXCks6IxyGuq+uBSl830PACN7CrEbd+q+408kKU
	 eJv6hi0affJbjcXtzYD91LUgK79C7FggVfHnRGmxKipjnDsrAlkGf5SjrYElyRLrJNo44
	 ZpBdmMiQS5WAggZYK1MYZwGdQqadZ9pgShPl0ExjRqGD+0E4s5cB/3ujWbsE9dnSegvO9
	 uK1aWfO1lnfnk8odSTeecNfmJW/JvOrQpcxmeCuABcAlkJyxYzWWuX052N2dVHwzJBg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A3DB51F000DD;
	Tue, 22 Dec 2026 21:55:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797976531;
	bh=LVJk7Wp7A1melUvA0rJmecPtLN0CKZK5HJPtMJ8+A0s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Sel3yRqegWvPzY/8uVeRLO8dkGhG+ozJznXd21sx702i2vTNWbzOPCmsUseYLVwcA
	 5JB2qCYxQeSt/azMUiQm96tJ5JAW/2GPvAbFBASzOSBEXU6q1R6o1TUmCi544DJlSp
	 4D5Rrs9BRnlen2nK/OBZtnpgCld7ymfQRHuEQAw08S4mYxUbpsY2if5xZbCfNsnh9m
	 QDno/0RXo6ATlF/k05MIgZlb6EAA9N6awLQnLFTInruPOc3u9siLhI/d9e+KVhZFcU
	 h7Z4XNyAsCJXhriRxgFV67DH23yMMPG9HH/xT3w0dU09r8XUgRbkFIprSVt0TQzeRI
	 h42b9aYt95FGg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 345B556B43;
	Tue, 22 Dec 2026 21:55:30 +0000 (UTC)
From: Wais Abawi via B4 Relay <devnull+info.algorism.eu@kernel.org>
Date: Tue, 22 Dec 2026 22:55:30 +0100
Subject: [meta-oe][PATCH 2/4] opencv: fix CVE-2026-137083
MIME-Version: 1.0
Message-Id: <20261222-opencv-cve-master-b4-v1-2-e6237c264c82@algorism.eu>
References: <20261222-opencv-cve-master-b4-v1-0-e6237c264c82@algorism.eu>
In-Reply-To: <20261222-opencv-cve-master-b4-v1-0-e6237c264c82@algorism.eu>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>, Wais Abawi <info@algorism.eu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797976528; l=5998;
 i=info@algorism.eu; s=20261222; h=from:subject:message-id;
 bh=YIl+96O4Z+HOq9LSldXeK9ucIM0uewJYN9RZzGZPejM=;
 b=EW+RowsJEf8wqRwnOeAsuHkFMNGRbGbnSELZz31E2HuMlshpPx5EMMaeeZfgTmCr6SqQ9muir
 dXvTDp2yXmbBv6S60xqtiXAWqfU6qfSKgnKu2pngdwTRUPZmUAUATJ9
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
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134886

From: Wais Abawi <info@algorism.eu>

OpenCV 3.0.0 through 4.14.0 and 5.0.0 through 5.1.0 contains an
out-of-bounds read in the built-in MJPEG encoder when writing grayscale
frames, due to incorrect level shifting in convertToYUV(). Pixel content
written as grayscale MJPEG video can trigger unchecked cat_table and
huff_dc_tab lookups, leaking adjacent memory into the output file or
crashing the process.

Backport the 5.x port [1] (PR #31525) of the upstream fix from
PR #31094. It applies to 5.1.0 without changes.

Reference:
https://nvd.nist.gov/vuln/detail/CVE-2026-137083

[1] https://github.com/opencv/opencv/commit/85fbc208373d793c58ac40a926e1f2e3f7cffa62

Signed-off-by: Wais Abawi <info@algorism.eu>
---
 .../opencv/opencv/CVE-2026-137083.patch            | 90 ++++++++++++++++++++++
 meta-oe/recipes-support/opencv/opencv_5.1.0.bb     |  1 +
 2 files changed, 91 insertions(+)

diff --git a/meta-oe/recipes-support/opencv/opencv/CVE-2026-137083.patch b/meta-oe/recipes-support/opencv/opencv/CVE-2026-137083.patch
new file mode 100644
index 0000000000..406c16ad1c
--- /dev/null
+++ b/meta-oe/recipes-support/opencv/opencv/CVE-2026-137083.patch
@@ -0,0 +1,90 @@
+From 85fbc208373d793c58ac40a926e1f2e3f7cffa62 Mon Sep 17 00:00:00 2001
+From: Abhishek Gola <abhishek@opencv.org>
+Date: Thu, 10 Dec 2026 17:22:09 +0530
+Subject: [PATCH] videoio: fix grayscale scaling in the built-in MJPEG encoder
+ for 5.x (#31525)
+
+Codex prepared this port and description at Abhishek Gola's request. This PR is a draft for author review.
+
+Ports #31094 from 4.x to 5.x, preserving the original authorship and cherry-pick references for both commits:
+
+af03528c87642e9a1af98685c2334fe4a0b65a9e: correct grayscale luma scaling in the built-in MJPEG encoder from pixel * 4 - 128 * 4 to pixel - 128.
+6bc0ed605ef0feac702f2ae6cc9ba4922bbb9223: retain the final regression-test tolerance of 16 for ARM64 compatibility.
+Both commits applied cleanly on upstream 5.x at eb35acd606b677dd9cf03556f580e1d210132316. No API changes or additional test data are required.
+
+Validation on Linux x86-64, GCC 13.3, Release build:
+
+Built opencv_test_videoio successfully.
+All 6 targeted MJPEG tests passed: grayscale round trips at qualities 75, 90, and 100; the existing put_bits_no_heap_overflow test; and the two existing color MJPEG synthetic round-trip tests.
+git diff upstream/5.x --check passed.
+
+CVE: CVE-2026-137083
+Upstream-Status: Backport [https://github.com/opencv/opencv/commit/85fbc208373d793c58ac40a926e1f2e3f7cffa62]
+
+Signed-off-by: Wais Abawi <info@algorism.eu>
+---
+ modules/videoio/src/cap_mjpeg_encoder.cpp |  2 +-
+ modules/videoio/test/test_video_io.cpp    | 39 +++++++++++++++++++++++
+ 2 files changed, 40 insertions(+), 1 deletion(-)
+
+diff --git a/modules/videoio/src/cap_mjpeg_encoder.cpp b/modules/videoio/src/cap_mjpeg_encoder.cpp
+index 41eabb4d37..31910bf424 100644
+--- a/modules/videoio/src/cap_mjpeg_encoder.cpp
++++ b/modules/videoio/src/cap_mjpeg_encoder.cpp
+@@ -1138,7 +1138,7 @@ inline void convertToYUV(int colorspace, int channels, int input_channels, short
+         for( i = 0; i < y_limit; i++, pix_data += step, Y_data += Y_step )
+         {
+             for( j = 0; j < x_limit; j++ )
+-                Y_data[j] = (short)(pix_data[j]*4 - 128*4);
++                Y_data[j] = (short)(pix_data[j] - 128);
+         }
+     }
+ }
+diff --git a/modules/videoio/test/test_video_io.cpp b/modules/videoio/test/test_video_io.cpp
+index 4acd2ddf32..2296ae35c5 100644
+--- a/modules/videoio/test/test_video_io.cpp
++++ b/modules/videoio/test/test_video_io.cpp
+@@ -1304,4 +1304,43 @@ TEST(Videoio_MJPEG, put_bits_no_heap_overflow)
+     remove(filename.c_str());
+ }
+ 
++typedef testing::TestWithParam<int> Videoio_MJPEG_Gray;
++
++// Grayscale frames should be read back with the values that were written.
++TEST_P(Videoio_MJPEG_Gray, roundtrip)
++{
++    if (!videoio_registry::hasBackend(CAP_OPENCV_MJPEG))
++        throw SkipTestException("CAP_OPENCV_MJPEG is not available");
++
++    // 8 pixel wide stripes with large and small steps between neighbour 8x8 blocks
++    Mat frame(24, 32, CV_8UC1, Scalar::all(0));
++    frame.colRange(8, 16).setTo(Scalar::all(255));
++    frame.colRange(16, 24).setTo(Scalar::all(100));
++    frame.colRange(24, 32).setTo(Scalar::all(155));
++    frame(Rect(0, 0, 4, 4)).setTo(Scalar::all(255));
++
++    const std::string filename = cv::tempfile(".avi");
++    {
++        VideoWriter writer(filename, CAP_OPENCV_MJPEG, VideoWriter::fourcc('M', 'J', 'P', 'G'), 25.0, frame.size(), false);
++        ASSERT_TRUE(writer.isOpened());
++        ASSERT_TRUE(writer.set(VIDEOWRITER_PROP_QUALITY, GetParam()));
++        ASSERT_NO_THROW(writer.write(frame));
++    }
++
++    Mat decoded;
++    {
++        VideoCapture cap(filename, CAP_OPENCV_MJPEG);
++        ASSERT_TRUE(cap.isOpened());
++        ASSERT_TRUE(cap.read(decoded));
++    }
++    remove(filename.c_str());
++
++    ASSERT_EQ(frame.size(), decoded.size());
++    if (decoded.channels() == 3)
++        cvtColor(decoded, decoded, COLOR_BGR2GRAY);
++    EXPECT_LE(cvtest::norm(frame, decoded, NORM_INF), 16.0);
++}
++
++INSTANTIATE_TEST_CASE_P(/**/, Videoio_MJPEG_Gray, testing::Values(75, 90, 100));
++
+ } // namespace
diff --git a/meta-oe/recipes-support/opencv/opencv_5.1.0.bb b/meta-oe/recipes-support/opencv/opencv_5.1.0.bb
index dd7761d932..5f49e34bee 100644
--- a/meta-oe/recipes-support/opencv/opencv_5.1.0.bb
+++ b/meta-oe/recipes-support/opencv/opencv_5.1.0.bb
@@ -36,6 +36,7 @@ SRC_URI = "git://github.com/opencv/opencv.git;name=opencv;branch=5.x;protocol=ht
            file://0001-Make-ts-module-external.patch \
            file://0008-Do-not-embed-build-directory-in-binaries.patch \
            file://CVE-2026-135290.patch \
+           file://CVE-2026-137083.patch \
            "
 UPSTREAM_CHECK_GITTAGREGEX = "^(?P<pver>\d+(\.\d+)+)$"
 

-- 
2.53.0


