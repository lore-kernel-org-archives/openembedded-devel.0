Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.20842.1796157138610953521
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 12:32:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=mBz7PHKO;
 spf=pass (domain: konsulko.com, ip: 209.85.221.53, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so10292565f8f.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 12:32:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796157137; x=1796761937; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=avkoii2ZX1LdsCixTxn/brAhcUti7XYnSVT7Nxy0QRk=;
        b=mBz7PHKO5u2VFMy/2ByMJTAyMxspx2aa2RQkzHmwqSH8SV6zjUr+mSIGwRAK4oMW6V
         sYHY72q6EQl0p0RSsH2pNa0Be2qzSPRPG8bcDbGxP/HTn55JgLXxgJiIMGD6cwJc5i7e
         dHXsMvEK5oNAzM/xOG6BXLv2lE5u8f6qe4gsk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157137; x=1796761937;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=avkoii2ZX1LdsCixTxn/brAhcUti7XYnSVT7Nxy0QRk=;
        b=eVEBW3I8BrhRzgHPFPBdf54sod2qB6aZ5wpWP6WU4P+vCFiS6s+INJ+XT+ADy7QTOq
         X6zx+zi8wtuFEC1T4udGQGjUsDaPW3j3YnchW5M0UpJpPNvvntTQQKOJU748S1LpQHtc
         V1Qmsd4gTNizx2KQApiaTGTgUNX/LSv2O5cGnNcheuJfmt1zvgkssVGsusl4lnz6q133
         4kfsQiUFHUshRdV6AsTIB0EsFdBR91CF4jaf3x0dKTAb9OLKOEhQsJ67jSNqsKBT7/sn
         Wvrbs2yWel8RwROzRr7wzHcE9rFazjlp0an0+LMEq+2ygZ1rt3f8CTJZNa/Ej2ZNRcf5
         9phQ==
X-Gm-Message-State: APuU4Z/cJiGgVmXOWlyxl5R0bBUxJP+xZXKU1huHQXWup60Nb670UoTB
	zuDduCO05zc0TMX5JOSng9QTNtx+9AsaDHnSDcLA2W/8CwuS6AYV+NWSXO70Y0/GYLQPYhidDZI
	sIwM/
X-Gm-Gg: AZFdTZdJwwwDpuJJu0Km+Ac8wzcb93IKo4vmJk0fgoAS0gwBhT7uvw96SYWNr06+0V5
	PUixoMPoQ+X0RVhpVx4sbXnUDvvr0JUipYb6qogOp5LMICdhwjV1ZP+6z+ZW2D5+KGN9ol4K+Y8
	jJ48kcuSVcXtXog7XB/aSW+vnCBXqtl+ldasC2oUDir8L1VgWNgZRlSDxY0MSMNGt2+IJPj4jJi
	iz29Gnkp0eVYyJ5HDSrKANEMmMiLCwfVnI26vEWH0yH9VPpQYZtoRxor09fGvyG6FvbBqY7nnU6
	XioAd1AkxbKH06Dhbjo6t6GYYMbUEuCAFt2lyugjAgEwCMs4YTGZutlOL12GW5O8wdD2ZnV14RZ
	9OYlQQULe/27jv1UjlIeCu9MbRMp7ttgvsYFYk2fknIlBfIXgmju4IGFDQaRiAQAwM/Dpvg95V7
	q5NJC0dOfLEy4Pqlzf6hQ8BwxZngCe9Oih8z27NDmCiYSwWhGNtmlHdL1Pp+UmTDSusL4TTOiKs
	nhkvRXAhjhXH40NQ5M4d86G8smx15GdvzVUdEWNQDZgRAEG4gAZml0BL/dNvk7uBiQgVsL0/oOJ
	Mmm4gSAj2JzPem0xb2usaew4N+TbYmKg5uAVWSDQQJAOJr+lIo+V+eBJW7e5QLQwuN7sYn09hgO
	SRNgoapX2n0xXwL8Vu7y3BrxXM/oQWEIG1NWZI+dHeZwAkUt7PGkoow==
X-Received: by 2002:a05:6000:2903:b0:49d:7e8c:e8a2 with SMTP id ffacd0b85a97d-4abb244870cmr84082971f8f.33.1796157136780;
        Tue, 01 Dec 2026 12:32:16 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110d56sm73312377f8f.40.2026.12.01.12.32.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:32:16 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH 18/18] python3-versioneer: Upgrade 0.29 -> 0.30
Date: Tue,  1 Dec 2026 22:31:45 +0200
Message-ID: <20261201203145.3954930-18-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201203145.3954930-1-leon.anavi@konsulko.com>
References: <20261201203145.3954930-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 20:32:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133781
Content-Type: text/plain; charset="utf-8"

Upgrade to release 0.30:

- BREAKING CHANGE: Drop support for Python 3.7 through 3.10; Python
  3.11 is now the minimum.
- FIX: Support cx_Freeze 6.11 and newer, including its updated
  build_exe path.
- FIX: Print warnings to stderr.
- FIX: Report missing tomli when pyproject.toml configuration
  requires it.
- FIX: Use gztar for source distributions.
- FIX: Avoid a used-before-assignment error in version handling.
- FIX: Use a consistent git hash length.
- MNT: Refresh the generated C test extension.
- MNT: Replace pkg_resources.parse_version in a test.
- MNT: Improve mypy and bdist_wheel compatibility. (#395, #405)
- CI: Improve sdist and wheel compatibility with modern setuptools.
- CI: Update GitHub Actions dependencies.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../{python3-versioneer_0.29.bb => python3-versioneer_0.30.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-versioneer_0.29.bb => python3-versioneer_0.30.bb} (82%)

diff --git a/meta-python/recipes-devtools/python/python3-versioneer_0.29.bb b/meta-python/recipes-devtools/python/python3-versioneer_0.30.bb
similarity index 82%
rename from meta-python/recipes-devtools/python/python3-versioneer_0.29.bb
rename to meta-python/recipes-devtools/python/python3-versioneer_0.30.bb
index bdfbfd1be1..a4b3ebe674 100644
--- a/meta-python/recipes-devtools/python/python3-versioneer_0.29.bb
+++ b/meta-python/recipes-devtools/python/python3-versioneer_0.30.bb
@@ -5,7 +5,7 @@ SECTION = "devel/python"
 LICENSE = "Unlicense"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=f4c62131f879a8445e16a7f265aea635"
 
-SRC_URI[sha256sum] = "5ab283b9857211d61b53318b7c792cf68e798e765ee17c27ade9f6c924235731"
+SRC_URI[sha256sum] = "697506f246140c80859e5ea4b1433fd80eff649a806e7cfc853f64fb3fc056a8"
 
 inherit pypi python_setuptools_build_meta
 
-- 
2.47.3

