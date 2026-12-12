Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.33751.1797076853083614537
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 04:00:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=K0qqpqVD;
 spf=pass (domain: gmail.com, ip: 209.85.128.48, mailfrom: alex.kiernan@gmail.com)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc36c77d2cso1041015e9.2
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 04:00:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797076851; x=1797681651; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=amPh6ZwXTAAoHNsVPRYFyGTugsc8+2K7L2zSHE+dZHc=;
        b=K0qqpqVDoxvsKECw10BYgR1yEu+LdcMkX1v8y/BrWIcbzbe3WJzC3VqQvwthrENYB2
         q+RwFXY7K2tDsG0a7kAy9Z3Ha3GtZraLxbEtjurCLtzyZIQHquqcmE/kcFiSW7o/RsoK
         MpzsAC6kTqYsPy9nYTG9+n/01NN5wrWuQk6GNyJKBEim7wZ/0z82et2IXNCqoomA4gEp
         FBz6lez35OY0kV4KpM4H6dpK3s3inse/OjNPL/w6DeajEAGxTnEYogyHI/6oGrSyV40i
         LC9VkS0Sr0o+unI1mPM39YzMyw6vK05GhgO2qR5HPOG4KCUUAi/kEPB89JI5SUtN/p8W
         0uBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797076851; x=1797681651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=amPh6ZwXTAAoHNsVPRYFyGTugsc8+2K7L2zSHE+dZHc=;
        b=qH+Hb+u1OpAADl01rpqhiTOwMtnvBipWfr/UVGP9tXrAhFeGqhm1U9lIAdJQX+ppUp
         4CRKa6Qomr7DM1dyeuDAiAHEWOgnCqsIMQhya1rkBjeI+zg0F976UUwFzUYK54zEXASL
         ab2B4CFCXU+fPO2LiWoylUzxSeunIB3hUffQr7Y/bTie0H+OGEtTk2T0tHcw3KqKTUGm
         BGF1XaOfGKTvZiaiW0PhCD8xc66F6Ezfrh1zyXbuVyvZL+He/6RaSVkbWODQcWDWUcH8
         s0Z8gThdQuEwVGs7GhCNxDBf/MqztkpIM4WuGZqXt/FD25V3xhKUnZMqE/oGQv/UI0mA
         3Mtw==
X-Gm-Message-State: APuU4Z/r5lr0y6NP7AdJb2Y7p9PFHV1fDoH2kjhALET5CSkut5y8Y15i
	sRcyqWObPXuslHJeNVZXFYFmkjgM/ARHiifDcRWHQEOBkIhbJ+U8HCp92ph2bQ==
X-Gm-Gg: AZFdTZdeU1POhNpj9qa5f6SdCn6AUe1QjC5x8E4c2QFq/fTgxVBr12B5dcIPPZsXGl9
	7Lul6YfF4tXXpF+6augRhFlx+Mbbr21xYle/l2GFSttJNIAJHTs7clqqvcY3WR0wJr7bEdP8ueY
	6Q51bfyBzrRfLmTPEs0NrES6zOhamuqaT7zV1ZiKxrZhlIB0LXx86JOz/dQ3EgFQK4m+dOc3o49
	/jWKApmeAVy6iTVdrArYUleUoa5DBlMBh65a+cU4+sm2ef9wklEgy5ucWmMhqIEicSx8/HNwqEB
	VkuxDYmfAA4cWWxX5j5zeFcAgOGUPVkL7jr2uQUOI4MPs+aPcfwlRYCHehwc3Xcc9FKYx+O8QZX
	GrtUQH45bjp5VQ1AJlRU72h5zluUlN4nL95qIdGDg8cfukD9aOuWwAjBVmK4uyEGq6C9MwriHbd
	I+ZgAu0VsMhv1OhzR7zZEjmaIWc27wTrwJmNhshvnt3PP3HcQ/ky6ZumeiZNnvsCfP0Fr2IPr0s
	WvP6R+a7nGDSYQUnU42x7Bclu33RRNz91m6bRG3G8EP+n/N7nG/XGDMgDmojS6w30kVvLV4lIBQ
	pS/l/omenIo7lMg4ZHmGZw2q5YG0zxM3aguNAJQHJ69RSZ/CJn/ujTAqNEy03lS+/Yz4NgSRHod
	M7Ip+5eEdMmVNcc5bUSYgq7YObxmgQ/cWMA==
X-Received: by 2002:a05:600c:5007:b0:4bc:1f4e:b9fa with SMTP id 5b1f17b1804b1-4bc34d6312fmr26747545e9.24.1797076851391;
        Sat, 12 Dec 2026 04:00:51 -0800 (PST)
Return-Path: <alex.kiernan@gmail.com>
Received: from localhost.localdomain (cust18-dsl93-89-130.idnet.net. [93.89.130.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc33bf8e65sm35957435e9.9.2026.12.12.04.00.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:00:50 -0800 (PST)
From: Alex Kiernan <alex.kiernan@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Alex Kiernan <alex.kiernan@gmail.com>
Subject: [meta-oe][PATCH v2 2/3] agec: add recipe
Date: Sat, 12 Dec 2026 12:00:30 +0000
Message-ID: <20261212120032.2250946-2-alex.kiernan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212120032.2250946-1-alex.kiernan@gmail.com>
References: <20261212120032.2250946-1-alex.kiernan@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 12:00:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134384
Content-Type: text/plain; charset="utf-8"

C implementation of the age file encryption format.

AI-Generated: Claude Fable 5 (Claude Code)
Signed-off-by: Alex Kiernan <alex.kiernan@gmail.com>
---
 .../packagegroups/packagegroup-meta-oe.bb     |  1 +
 meta-oe/recipes-crypto/agec/agec_1.0.0.bb     | 23 +++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 meta-oe/recipes-crypto/agec/agec_1.0.0.bb

diff --git a/meta-oe/recipes-core/packagegroups/packagegroup-meta-oe.bb b/meta-oe/recipes-core/packagegroups/packagegroup-meta-oe.bb
index 2f74e81421ca..85db676a6831 100644
--- a/meta-oe/recipes-core/packagegroups/packagegroup-meta-oe.bb
+++ b/meta-oe/recipes-core/packagegroups/packagegroup-meta-oe.bb
@@ -197,6 +197,7 @@ RDEPENDS:packagegroup-meta-oe-core:remove:riscv64 = "safec"
 RDEPENDS:packagegroup-meta-oe-core:remove:riscv32 = "safec"
 
 RDEPENDS:packagegroup-meta-oe-crypto = "\
+    agec \
     botan \
     cryptsetup \
     fsverity-utils \
diff --git a/meta-oe/recipes-crypto/agec/agec_1.0.0.bb b/meta-oe/recipes-crypto/agec/agec_1.0.0.bb
new file mode 100644
index 000000000000..1be26a8522a8
--- /dev/null
+++ b/meta-oe/recipes-crypto/agec/agec_1.0.0.bb
@@ -0,0 +1,23 @@
+SUMMARY = "age file encryption in C"
+DESCRIPTION = "agec is a simple file encryption tool that implements age \
+format in C with minimal dependencies. The tool supports asymmetric \
+encryption based on X25519, and a passphrase encryption based on scrypt."
+HOMEPAGE = "https://sr.ht/~min/agec/"
+SECTION = "console/crypto"
+
+LICENSE = "0BSD"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=1b78e29525f0a95762d6db9a34a36e4e"
+
+SRC_URI = "git://git.sr.ht/~min/agec;protocol=https;branch=master;tag=${PV}"
+SRCREV = "85ace80cc4137095ca204eba5e099be4e978d889"
+
+# libcrypto is used only for its random source
+DEPENDS = "openssl"
+
+EXTRA_OEMAKE = "'PREFIX=${prefix}'"
+
+do_install() {
+	oe_runmake 'DESTDIR=${D}' install
+}
+
+BBCLASSEXTEND = "native nativesdk"
