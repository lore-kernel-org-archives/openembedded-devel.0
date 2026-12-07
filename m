Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12576.1796634890659348178
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 01:14:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=PX2eqY4c;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387504e1934so3312021eec.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 01:14:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796634890; x=1797239690; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uy/7BPRSMnuETTgQgcQ3uC05lsQq0Kt/rUXTbkV5UbI=;
        b=PX2eqY4c3ZU8Ju8DM8HtvFw+ybgue8Lb0BNWeNpP+NucjSg6lg2KtU/7J4/6NA2x2Q
         PuL0JE46/E2eFRdF6dd3DlXR22L0++QyenB5Fhegy38sDyUbt1c/+h6lHhyWjFOEiF9J
         VTU0eORZfjd2gaI9zLnxO+wAJpPIegE2naTwZ1wM+BaRMm4p7imfeors7MXgrxBSTy1T
         n8hgETZOMjqsfeQlfzPHdH1zTardMYvEZWA2bgatC/xOmAlHxqjXbW4OEcRrTs1A3DTW
         9yWEwduQZvNBesDH6DUn5MEpSBayH9aSzlw8C3bNxRmRYiv7aH0j8T/QNIppQBbNrafY
         dlGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634890; x=1797239690;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uy/7BPRSMnuETTgQgcQ3uC05lsQq0Kt/rUXTbkV5UbI=;
        b=MVLo+3F8/7iP6+3SHjaYUfWP3GT7T3TylEvxq58N2bG43TguwYQbNzBBk6d721QsjX
         ZcvXqL2alESDPynUhhraHEkzN6LK8iqu7Rd7nE0cc2+8Bctv/TYSrSbKpcBt19lNC92I
         TDDpBPxBBFMrfbwh1FvWEkLZt4q7A/zG5Rd8qQuUJQtacUSQILcnTezWf5TXf/WvGvKV
         VHMUvgfhcAxCe0lLMPrVZvveTEKbHJLzVHe11KvcTwEjMlWPXq0nPZGMrZGip5C8G/ck
         caQNGQP/6G9tVLQGw3/Mh0EFGWh9GNoO4PdzEcmU0KlWmjUROReEv4oR3L/ePOXChrt3
         4BOg==
X-Gm-Message-State: AB4q+uHb81g/JkbxkTTazVB85l/GS9rdNYjS0w38S03IIdhzoaW9IS8+
	OxwDX8ar/y4hZbwU6z5tY5Ioux/CMQMVdYFty9j1hDdfyADD9/vO9SpTELy7Aa9oHtE=
X-Gm-Gg: AZFdTZf1MUmpAW9jcNpA0gWf7782WrWpR6hpa/XCcWUsarMM1KbzzHIEwqr46EBAifk
	HtAP+KI8B6jH7hL6cEbIVbAJTNixAysnxHe0avGOy44rX9YJEAdAYL7D/13ODxCGxgmKOIwe0wu
	A3rb3AFmbMMFzqRQZ3RsbG04Je76quuvVgwJQDEq+a5Loah7J4WzLu7mf3VInLWyTD3Mr7BRPWf
	sPpmOUL26lEvCL/eQ1jGXZk+YVtpDaNmBKlkja6zaDN6yHpaYSoms9Sem7f0n8/fY9hG0Z0a/Ag
	ih4UaJODZjHhWfFR9Do+n6hLGP52OA6Bjp3yTkEBidw7PMhSkkdwFE0QLD02GuUolw6BjBYL2we
	MjCpVmS19aPR4yL6K6hX0D6Nws9ezayCWiRb6d8olZVkPGuF+t/7rQONVDdAXXm0I2EQYv4Y94S
	H7nLM2u1E+RXQD6niw0/ri8Q3zjy+2/Jk2rLu0H9h6iTvMudniaERMoaqwV9Nne5RNzzCmetG4E
	6qj4d4u6zYzHKjI+DPyz6knXKfbfFxeTqB+6f3+VI98HJ5Ox/Y3xHJOzzXr219JkK3HKtL5oL7G
	vmEOt6iuc/yPhkOR7oPCoO0cQEt8lTKdDXLkMUKpnoDZ4dq4hxinNGDpDtow3w2b26bFFZaAQmb
	I4r1anDoSNRRGFVFbkvWOuIJRpjihV3GXSNFfKUT7Oj3dK8/2qK1SD0wI1e9CcC6mMZPg33NLXL
	/Z26hG+kW0dGRi+8ACQxKz7/4DH4hbZlr9Omh0koxAb+8ZR7qva7syETAEorTBzA9m5ktRI6v8o
	JgLv4AQcmYzldKsE77TzMMzpxY+6k1MskHe+uZARI1UrlyQ2Kv8TSOZZye+8pxWdQGv6uAriE1e
	ZcLVxdzgovMxamfepT3FXMl8sFI=
X-Received: by 2002:a05:7301:fd05:b0:386:ac97:f661 with SMTP id 5a478bee46e88-3875212b862mr9813572eec.9.1796634889702;
        Mon, 07 Dec 2026 01:14:49 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm43967421eec.25.2026.12.07.01.14.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:14:49 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 4/5] bpftool-native: Upgrade 7.3.7 -> 7.3.8
Date: Mon,  7 Dec 2026 01:14:42 -0800
Message-ID: <20261207091444.3768187-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207091444.3768187-1-khem.raj@oss.qualcomm.com>
References: <20261207091444.3768187-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 09:14:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134180
Content-Type: text/plain; charset="utf-8"

Linux 7.3.8 stable. The only change in the bpftool sources is in
libbpf: optional (SEC("?.struct_ops")) maps are handled for every map
in the section, and tracing-multi attach is limited to tracing programs.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{bpftool-native_7.3.7.bb => bpftool-native_7.3.8.bb}        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-kernel/bpftool/{bpftool-native_7.3.7.bb => bpftool-native_7.3.8.bb} (92%)

diff --git a/meta-oe/recipes-kernel/bpftool/bpftool-native_7.3.7.bb b/meta-oe/recipes-kernel/bpftool/bpftool-native_7.3.8.bb
similarity index 92%
rename from meta-oe/recipes-kernel/bpftool/bpftool-native_7.3.7.bb
rename to meta-oe/recipes-kernel/bpftool/bpftool-native_7.3.8.bb
index 61a3b1207f..b0bb9ab8ae 100644
--- a/meta-oe/recipes-kernel/bpftool/bpftool-native_7.3.7.bb
+++ b/meta-oe/recipes-kernel/bpftool/bpftool-native_7.3.8.bb
@@ -11,7 +11,7 @@ DEPENDS = "binutils-native elfutils-native"
 inherit native bash-completion
 
 SRC_URI = "${KERNELORG_MIRROR}/linux/kernel/v${@d.getVar('PV').split('.')[0]}.x/linux-${PV}.tar.xz"
-SRC_URI[sha256sum] = "c4cbb90c12f90d59e49320b9ab0b5e7b7de0c15dd56ede5bc0c81ba16b30e59d"
+SRC_URI[sha256sum] = "92e118f37ec9971bb20f91144cc5907fac4af7899f60109681ce2462e0e22eec"
 
 S = "${UNPACKDIR}/linux-${PV}"
 
