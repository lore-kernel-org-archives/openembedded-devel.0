Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1700.1797442311761710259
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 16 Dec 2026 09:31:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=p7oAY905;
 spf=pass (domain: gmail.com, ip: 74.125.82.49, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b546061d58so5217273c88.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 16 Dec 2026 09:31:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442311; x=1798047111; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=J6zU+/BbzeGUs3B5qvA19H492Scgd6pXxw68LGNRnrA=;
        b=p7oAY905Kn3wiL0iaosi6hp6DqXwxGEeWYrX4xf5hTeWNcPxg7K2kRyeT2ceSXwJfx
         26KE2k9AqU+uTxUWwuXju6qcKQbE+AeKMSlYILvE0v9o8eOVBzseonVySC4ekh16kG+K
         reIUXJqDkCZmvZNfM7tVKt9RtXg8sk3EVrm2B7+GoQfqPuK/DAI7JpXdbEQX/HBBm2M9
         8G0EQxmSRINLOflvDKcj8xNOw7U0lb5rlAiwnFjDf9RZ3ef9mV1rsZGLroshnDNDdWBL
         pZ0ZrN5dNUhFcOVF8neUYMOi+bbP5r1ga/v+u8S3AGQN/MQ+LENILlW01GfPsdDQk2HE
         2tVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442311; x=1798047111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=J6zU+/BbzeGUs3B5qvA19H492Scgd6pXxw68LGNRnrA=;
        b=y5KYslauNXBoHuFZzDVrT435w3rMOaLrJ77oCe1wontLh3V35pu2+9GlwBTU98icxW
         EUeeLXeIFaKC2q0VSm9XBgDQz2MhugoOHIW7NyXENCNsHtRRBHViGd6s/K4Yuy5cpbPs
         tB9uufcYK22f+cnzG3y4m0S6zd0sulCh3jH071Pfxq/7NMoKQtU1Huaj2cWiP/Q9xncf
         UlNCNt/Hwe3mlixjkMIp+99bvI8wbyyy7QJTgaN/gnFuqYxNmVdLpkrV+SY/AncQzycH
         l5rWx0OoZ1no99OSn32jon/PU7kHjvtA05vvE+r/8WQKC4p8xbupDuPCNwT+5qPV4n5i
         KVBw==
X-Gm-Message-State: AB4q+uHjIiN/ytJnCRCtdzi2OKABXkjBZqXD5Hg/bG6ELOZm8mvfTJRt
	ttBaNOCgxlEhzAHECPJ8aeuS35uum9v19XOj5WRxTkV+gME26VwUVFv6NrX1NSqW+6g=
X-Gm-Gg: AZFdTZeguYA9MiNXy73d0KA90Wi2WCF0lJiwSI2KP0PLveHLeGzkPOWn+GY2tAodfVn
	NTvPnSzmOVDhFYnVERynURjcRlbJ4hCTjWXtepZj+dszkE2BQcONCE06AK/o1OzKqVUWj06GPRL
	91S8bNR7f9MKJp9mYo3q5nTUIVeVc57ZMO96Gzn1PtGvk0E66ByX/ZUvqkHvYc877sNAogvnk6O
	iQcmF3GtW9lO0SDG0ZcNNM6kUsZfKBJIn7GPmUVbbkuHOZjt7NaUEnmuoTrgc2fVmwbHVDrs1g+
	S/nIQUqvsuFb9gieVlAoCTk9xKtqbh/hmwUJ01EqFpo9czh+DQNj5y2sRkv5UoDwyu29MkubJ9X
	eA9aGSQmjDpoUNYk8xNznzMR+W7+nCBmGxpNfXHc6rjAVOkK5pV1IkpTImlfyvCWfezEeoz4/xz
	OTzfcY82BjVBcaBQTVf0xtcjoQHkimO3ZrpJXwCGpuTJRhE7t7CD3Igh+mUwd1AFb06A27IhdON
	esSL5F89Ey1FZd5sMKg8Bqql3W0jnBKxmwFvdvtA5IYfqH41hLmRS64uX/pnfsye/qz9b18InTU
	VCxgvGtwGlvSCT1s0Y69d/GJaTPHZ06THc123rPqk7XbpC6H/21GetgX329TGSDDB2Xrra5+ref
	uwTg0D+kZx97n07H76eCVJENBhUjTNmhUeyXP/Dfx7NMMOxebzos9lAg8O14wBuzvz2pvOTzAGk
	DWwrZk4Pxc/ndVJskZJPOQl3v8VBVDU7ztbFQOKVIBvn01uNQq83PeEtJgToy3yWICE6sr9PKkD
	ZdRVo6W8d/8e3P5vfaTC4SXh9xWmbn+J8vL17zApHS2ptkdefXjfBygJ0DAD8Y8J6UPfP8VNYR2
	Pr8q/IE4GSLsbBY/fXssq1VS0w==
X-Received: by 2002:a05:7023:c9c5:10b0:1b5:c1c7:6a41 with SMTP id a92af1059eb24-1b8edcfb108mr2955225c88.23.1797442310771;
        Wed, 16 Dec 2026 09:31:50 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm12232721c88.11.2026.12.16.09.31.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:31:50 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org,
	Marco Felsch <m.felsch@pengutronix.de>
Subject: Re: [PATCH 3/4] cargo-build-std: add dedicate class to support Cargo -Z build-std builds
Date: Wed, 16 Dec 2026 09:31:48 -0800
Message-ID: <20261216173148.1907411-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216-mfe-rsinit-v1-3-08d9b28d87ae@pengutronix.de>
References: <20261216-mfe-rsinit-v1-0-08d9b28d87ae@pengutronix.de> <20261216-mfe-rsinit-v1-3-08d9b28d87ae@pengutronix.de>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 16 Dec 2026 17:31:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134522
Content-Type: text/plain; charset="utf-8"

Hi Marco,

I have taken 1/4 and 2/4 into my staging branch, but I am holding this
one and 4/4 for now.

This is a generic Rust class, and once it is in meta-initramfs other
layers will start inheriting it from there. I think it belongs in
OE-Core next to cargo_common, so please send it to
openembedded-core@lists.openembedded.org and see what the Rust folks
there think.

It also exports RUSTC_BOOTSTRAP=1 for every recipe that inherits it,
which quietly enables nightly features on the stable toolchain. That
should at least be called out in the class documentation.

Small nit: "dedicate" in the subject should be "dedicated".

Thanks,
-Khem
