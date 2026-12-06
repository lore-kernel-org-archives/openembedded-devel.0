Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7295.1796563657959600278
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 06 Dec 2026 05:27:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=mOHNgWMw;
 spf=pass (domain: gmail.com, ip: 209.85.128.46, mailfrom: alex.kiernan@gmail.com)
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so20135395e9.2
        for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 05:27:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796563656; x=1797168456; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qY0a9KBoIp5KGB1V0FxxSd8gpt9WvImlZbD12sHEQIE=;
        b=mOHNgWMwky3fR6U/QUwj5qKjL20m41EE4zKGk1BUuedFkQbSVKz4G7SDrruDHVyTWZ
         2yso8DthW9GSaHCskjYgVv/rchsR+byWd88gYZniorsh8NeNSuGgIcrRYqKlqIB7eyOc
         7HmJNHYrbXEme9bmRonCU5bxO7mcUXS5mY7lFKLYMYH2cfvmifqG34DNeu5920//uYOC
         jTKEPy1uxs9bJ7MF71Hxuz7PAw1LfgypnT11v+UYgMnAVsr03PWB8WiYTzrt+4axFPH7
         TvIt1Kdtb1BqDldvzJowoy/IvqNHZGRz7eSWQjm9gJzfhKUAYVzHAZcF2hW+2Vv1B4we
         1ftw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796563656; x=1797168456;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qY0a9KBoIp5KGB1V0FxxSd8gpt9WvImlZbD12sHEQIE=;
        b=rjbxNGdvWYqI0CClaTo61yTN/7N/+MAMoVy1dDHP+0gtn7Ob7Kth7EbvJqDjgeBVEj
         0T2M5dQL4o3o3z2IEQNVlUgrBRoPNXWO8FRg1jrYlsB4FhAVDDlcJ7AaXocCkUMRSROO
         LBoGZhFRFa8eoDufVUAbvQwBl1hjAI2VeTHF9NTRUrN6cJZEN1bqZaSRo2YpnRjAHM86
         qlXeHl6vGdMmfQQNN4SjlLbHk0TYrpRaOkwie04nbipU+IHQYGby4JUMsp3FbWOquHSQ
         c40bHunhVsl6Hb9GFR7IBAx1R3FeOqMb0MmAdrvuzXYxgRpkA2dp7UKzPeAgnDXy02PH
         l83A==
X-Gm-Message-State: APuU4Z+swY5IWAc81TIatuAxe4/HeqU77wzRBADp1nr1hHHsFfLNLZyh
	b3XPkC7V+1j94EKZwmVTsF1cB0y0gm5hJBJ1IHerlxH4v/662TlIqr6THym8fA==
X-Gm-Gg: AZFdTZdtXNB71DTN/SpGqnz9NTlovQnKXjvKuCOxpVKH1moOkJdsJQQ/LUAOg4+faTE
	1iCiDbIvnuN4FTZoHlCRCaciFBVYng5iAuGxecr6NrpmL7FNtmE+j+c7svauN5jXIfiRfO6RuY5
	ZSw9IlKtlUOXWMCqx6Y3X+4A4E/FVaHnK9i8MX3qy2/svmIQ2fmTzR/RfdLE+FAzy/JtHApsNpW
	CzoZgWFdzMmVLYHrgMdlCJzQoHY3AQlsrSnCb3u7I9ObEOiQNPURLoKDORhilI4Ss9bWoyrR/zH
	tzHi34ehS47ZyyJg1g/IpYngaRRvb4FzxEEMzhCXRjyeQX0hnUgRSfFRGcT2UdSYziBpgx9mt1N
	dwRjAiQ34BUAm7fDRu0yqmi6JLkryH5N6lbZmalV/QOAYaGb/Nvntt6jPFQqZWZFUEHlULurQ85
	gcPqujSv6wl2R4EZkiOTpGspHSdvhaebA/a88XGbqRK8Y+jXr466mojyB+bxqN9twK51i5ViO2+
	qX+sj2HOGQVr76lwYhjVFEhXIdoom1VToho0PGb2rDrlr0I2H05XBQX6f+eswsuBRTxnEEtUuDo
	WmiCCTNp7yVDvuQpUjvwjLtp56WbuSgxGORbayUqI8wCcm9UhELoiM6z/+HVgK9EFpXwp6P0GRZ
	N9Fvow7HOcWhgBwrf2KgK+Cr6J6Muxght3w==
X-Received: by 2002:a05:600c:a085:b0:4bb:c0b7:6cbf with SMTP id 5b1f17b1804b1-4bbeb6eeddbmr164769895e9.2.1796563656334;
        Sun, 06 Dec 2026 05:27:36 -0800 (PST)
Return-Path: <alex.kiernan@gmail.com>
Received: from localhost.localdomain (cust18-dsl93-89-130.idnet.net. [93.89.130.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285a26sm194234005e9.7.2026.12.06.05.27.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 05:27:35 -0800 (PST)
From: Alex Kiernan <alex.kiernan@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Alex Kiernan <alex.kiernan@gmail.com>
Subject: [meta-oe][PATCH 2/3] agec: add recipe
Date: Sun,  6 Dec 2026 13:26:28 +0000
Message-ID: <20261206132627.3617509-4-alex.kiernan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206132627.3617509-2-alex.kiernan@gmail.com>
References: <20261206132627.3617509-2-alex.kiernan@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 13:27:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134146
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
index 44ca37fcdc6e..52365b440580 100644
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
