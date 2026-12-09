Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2636.1796841263890079116
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 10:34:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=PPL0he9t;
 spf=pass (domain: gmail.com, ip: 209.85.210.181, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso83278b3a.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 10:34:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796841263; x=1797446063; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=o0OVs3WOWXVXRSCEdmeFHseFiZCMsVutpq6MWCXC8tw=;
        b=PPL0he9t7nJlq9QeJEgBvR5Fbj7UPWTx3O9Ki2DTTpc69fxZA4CylbW5gFo9GMHNv8
         ryVZxUx3vWCOQpfanxdJ7oAKlbwZNnBhwtanTRJ02TBQGtYqitB9YihpipkeNNnDDwNb
         DwjX7PIaLVeCDbKPL7vrJLO4aNRUjeRnAbhwjV7UuWNjmdN8j2J43RtbvDcz/+MKVIrS
         cEVmD8B36rA3QPm7hraWOuSpdTSGIynPLrmPLfzqnlECsVx3TJL50gBFZm8+y/0TvX4O
         X03D3ni+NeEwBDZKNYvmbjGIrI4e6RhSo/PA6P1Bp3H2PMkkYXi7pCeTf4vrXNp5N3d7
         wMOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841263; x=1797446063;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o0OVs3WOWXVXRSCEdmeFHseFiZCMsVutpq6MWCXC8tw=;
        b=AmHDfqN4i4O76vyfG75P1Ptp/4Xgn0yVCIxJbldz0LuY5QZeYejvsRMFApL2viaVxn
         QdJRT09lO8xb029Tkk/6oIRgL0MI2pmLtZUPAKGmvzs7d4lKPSkTTKfLJbQe5/w/D0OR
         vmYHa26Hb8cQux0GJCTXP+sFrq6b8eE4ORmwL+bb6SzKI+h+iwG8tIH3ynlJ/VPOo/tB
         W76wRhzpi02bUnHHFithHVsT3JzaK25hhW02dojollcgvdKoa8/htZfyJFXgVKueT5eu
         XYnrtMpgAlcH/MOCNKG2D1c8X1/wGs/Ai+6hJL4nktdd6FCty7iwTl/8BftDxBPJPcz8
         0ECA==
X-Gm-Message-State: AB4q+uGToO+77+m/9BJdd6IXvbFqxgLJFK2ZKk3HEdmZyvXKIvTSrVfZ
	G5hRC8/pzbPZjG/ki1CfU7gk5QiYsSIcNlBHd1XQk1Tf0oIC/V/pTDv8FQBLtA==
X-Gm-Gg: AZFdTZfPJ169KR+/sk7CItE5USNBJRgqh8WYTLTnlYWVxcOR/13qNeRSq9g93BgEyNL
	FI77ZMXylpM7X26mK88E5bUuiBy/LG+gJ4C1BuD3WsdrcabNQ0ZRdSt1fH+1DHzd5K0M0rete6Y
	LbtRzl4uWkaWZbziN1tjY/GBYaKPvsgOugu0aeSAb4PEo0q0e1Ywxzjnf6DTWG7imXCh7ei8rWU
	VbXFeZeXR5TLPtL0/pyUpAtnnzrf57ec1q4a8YPKoF5GbtkIT9Wh6ByyZzYA1inFPkQ997YjQ7f
	UupocvvPCxmSWq4BX294jFlK10DdniXSByV/qZzca1WiNxtbFitx6ivPJCcItfoyLzrWH3v22WQ
	jidDpQ1HpCtuXBp5P5pi7LbZ+V67zBQlXMMGAog0A1CXT4Lx2QGkGPPF9MnlVqpwZz282soNnNX
	tpDS2Gt4M5Vh3q6JRGzTkZ356OrlE/0EegFqF/M4nlI4wEebwk3pZ1thc97aMHLvrILKXcYhqZa
	wcdq7YSaO7yAZlrSTE1XSkOzhmp3E+REsUJIwWOL1VCWGu7M70Nqgw+/hHM4QtJz7xC142IgcID
	GU8ltK5tN9FqKHGerB35LyaLBsX3Zmzt+w6q9ztIPMvaSZTRuCs8Y0JVow==
X-Received: by 2002:a05:6a00:92a7:b0:8c8:f3d0:f85e with SMTP id d2e1a72fcca58-8e66672344emr239247b3a.4.1796841263206;
        Wed, 09 Dec 2026 10:34:23 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([65.7.19.138])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f5ee83cbsm2230911b3a.0.2026.12.09.10.34.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:34:22 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH 0/3] whisper.cpp speech recognition
Date: Wed,  9 Dec 2026 18:34:18 +0000
Message-ID: <20261209183421.7-1-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 18:34:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134260
Content-Type: text/plain; charset="utf-8"

whisper.cpp runs OpenAI's Whisper speech recognition on the CPU, with no
Python at runtime. This series adds it in three recipes. ggml is the
tensor library it runs on, and whisper-cpp links against that recipe
instead of the copy bundled in its source. whisper-models installs the
tiny-q5_1 model, or whichever models WHISPER_MODELS names; if model
files don't belong in meta-oe, patch 3 can be dropped on its own.

Tested in core-image-minimal on qemux86-64, qemuarm64 and qemuarm:
whisper-cli, whisper-server and a small program built against the
library with CMake all transcribe the JFK sample from the whisper.cpp
repo. The recipes also build with musl, and for qemux86, qemuriscv64,
qemuriscv32, qemumips64, qemuppc64 and qemuloongarch64. Not tried on
real hardware.

Babanpreet Singh (3):
  ggml: add recipe
  whisper-cpp: add recipe
  whisper-models: add recipe

 .../whisper-cpp/whisper-cpp_1.9.6.bb          | 35 ++++++++
 .../whisper-cpp/whisper-models_20241029.bb    | 83 +++++++++++++++++++
 meta-oe/recipes-support/ggml/ggml_1.2.0.bb    | 19 +++++
 3 files changed, 137 insertions(+)
 create mode 100644 meta-oe/recipes-multimedia/whisper-cpp/whisper-cpp_1.9.6.bb
 create mode 100644 meta-oe/recipes-multimedia/whisper-cpp/whisper-models_20241029.bb
 create mode 100644 meta-oe/recipes-support/ggml/ggml_1.2.0.bb

-- 
2.43.0

