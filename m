Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28795.1797051967773137306
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 11 Dec 2026 21:06:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=a54r7oCG;
 spf=pass (domain: gmail.com, ip: 209.85.214.175, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f03920c477so14368185ad.2
        for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 21:06:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051967; x=1797656767; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H9TyrGYfXYGaNabx/gb378iT56kmX+V/TYFG971BSlo=;
        b=a54r7oCGE7/gzIt/ERUkw0fgwQ6VEW6t5OBRCopSJ4+OuK+d64VzMSePbc6MEK0iSg
         KDECGs1TQ1iv3ghFVCqXtkk1GEyQ5rJcvYMO2ToFlD2re7dTyfDSQCCxLZTz6b+wsGCm
         +MIY1nH+UmADhhkH6CKTw7OdX85gbjjADB6O6ex1SqCAFch4VTMTSYBRggs1j7IOxuDw
         +Ef7GU9YSu6WdjGmY2/dHF86yk+j6P5mzRCqMYftt2q4FZs3jsCrAS4iw7heZxzfCNSS
         3LS/ZNirIkaLocSBm90dOBy6AZmC93ENSnrKmJmQWpH784TLnRPSza7OitPWkR3OFU0I
         53NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051967; x=1797656767;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H9TyrGYfXYGaNabx/gb378iT56kmX+V/TYFG971BSlo=;
        b=Ss+4NeqBIaLGR2JLCCBJ9aF27kxPHJLeK5xYVB6IxEenXh0RgL/Gy//wLxr2sr0F5e
         FD6IDH9+/1abnFhxvsWJ8/QQeJ/C5NGuncNpydRXNmMCL2Rw6IgQ1U5DlH4NKDIaKLtw
         thMO1ztb5c5gTRIQDF696Gj1DpENSOrRUcXEkSe52e6UU/z6xrJZeqdOFCSbyG31fE/H
         J8AsPqkiZ/0GQ8Q8r5DEge+DijQJp0tBoA9JXmFgNCedj3PVXlmMcuTSvE5zlkoewKLN
         JYKLoUPgJ6LsozcqPVkKKZREcWL9/dam3Y2u7t3rz0XHV4+R3VHBVBTsBoyOEr5tOqNt
         m0Gg==
X-Gm-Message-State: AB4q+uGnQsXo8HyPby4Q1KZMPFLYC/+gBKouRhhqwjR68tIM+bQfjAJj
	UNVy1ge3lPpoKA6bTfL2v46FzU98e6hLU6NY5fXzVxkmQP4f0O+tDFTsfgfqJ62XDw4=
X-Gm-Gg: AZFdTZede7wZUSv7reLguXXgCq6W0McfjmIN7QIOYM5fzkBzJyZImeKSncEnxG0jMxU
	aVjnIB1bqJnJ34A/3jTuDUwRxc4gZ2jKd9PX0UBPmaAdhaboFHNDtLvg85ftsyjM2JnCa0vt3h2
	UNL/UsrwvWhSywCEbbmEajGZZPaN+KMvH9U5VTbWANw3OCQh+t9PXQQ/y9zy8PwQA6xo2M//6sM
	pOeTHMtymThjh6r5KhxIDO5UZQAX8VKz55oJ127wSezozQnN4q9ZBLVgvfw37MVCH6LWbtBvXvd
	gC5a16FpxDl2MZjo6UjxQ0/GiDdCAkAyAR8yYA6+qAVGYedpK9104Ec7ggpJs9aBWo/cqxmsgdO
	9M0jz1iCsIr1gcSlSSziX9Ty5IlK9X5dRetzvgRBr2N5NU+UTvGIpMWSmxghsYAYXRRCsL2ZDgB
	aB/u8MUPHr7IrkRU3y4EZEFsHJBJWro1eIicsqyWQzevsSuc8yEwLGv5LaY/ryNxFkST7pNuJ2t
	/icEFOCjC0pEsUQ1jgN3NCRegsqlpgYltaNWkKNY/uXFRW6YONAZi4peI1Y7quL4HJ1jSVwqCk+
	MO3qADPYn7zn0ZnrVJp1wWrwo+n4GtcgSG12NQlb3lFdLAtz8GqBxkGZVhY2jwo=
X-Received: by 2002:a17:903:32c9:b0:2ef:e1a8:ef1f with SMTP id d9443c01a7336-2f4a91f598amr392345ad.5.1797051967066;
        Fri, 11 Dec 2026 21:06:07 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a9524sm31165925ad.56.2026.12.11.21.06.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 21:06:06 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH] whisper-vad-models: add recipe
Date: Sat, 12 Dec 2026 05:06:05 +0000
Message-ID: <20261212050605.7-1-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 05:06:10 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134349
Content-Type: text/plain; charset="utf-8"

whisper-vad-models packages the Silero VAD models in ggml format that
whisper.cpp's --vad option loads.

AI-Generated: Uses Claude (claude-opus-5-5)
Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
 .../whisper-vad-models_20251117.bb            | 50 +++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 meta-oe/recipes-multimedia/whisper-cpp/whisper-vad-models_20251117.bb

diff --git a/meta-oe/recipes-multimedia/whisper-cpp/whisper-vad-models_20251117.bb b/meta-oe/recipes-multimedia/whisper-cpp/whisper-vad-models_20251117.bb
new file mode 100644
index 0000000000..e4a565eea2
--- /dev/null
+++ b/meta-oe/recipes-multimedia/whisper-cpp/whisper-vad-models_20251117.bb
@@ -0,0 +1,50 @@
+SUMMARY = "Silero VAD models in ggml format for whisper.cpp"
+DESCRIPTION = "WHISPER_VAD_MODELS selects the models to fetch; each becomes a \
+whisper-vad-model-<name> package."
+HOMEPAGE = "https://huggingface.co/ggml-org/whisper-vad"
+SECTION = "multimedia"
+LICENSE = "MIT"
+LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"
+
+WHISPER_VAD_MODELS ?= "silero-v6.2.0"
+WHISPER_VAD_MODELS_REV = "9ffd54a1e1ee413ddf265af9913beaf518d1639b"
+
+def whisper_vad_models_src_uri(d):
+    rev = d.getVar('WHISPER_VAD_MODELS_REV')
+    uri = 'https://huggingface.co/ggml-org/whisper-vad/resolve/%s/ggml-%s.bin;name=%s;downloadfilename=whisper-vad-models-%s-ggml-%s.bin'
+    return ' '.join(uri % (rev, m, m, rev, m) for m in d.getVar('WHISPER_VAD_MODELS').split())
+
+SRC_URI = "${@whisper_vad_models_src_uri(d)}"
+
+SRC_URI[silero-v5.1.2.sha256sum] = "29940d98d42b91fbd05ce489f3ecf7c72f0a42f027e4875919a28fb4c04ea2cf"
+SRC_URI[silero-v6.2.0.sha256sum] = "2aa269b785eeb53a82983a20501ddf7c1d9c48e33ab63a41391ac6c9f7fb6987"
+
+S = "${UNPACKDIR}"
+
+inherit allarch
+
+python () {
+    pn = d.getVar('PN')
+    pkgs = []
+    for m in d.getVar('WHISPER_VAD_MODELS').split():
+        if not d.getVarFlag('SRC_URI', m + '.sha256sum'):
+            raise bb.parse.SkipRecipe("unknown model '%s' in WHISPER_VAD_MODELS" % m)
+        pkg = 'whisper-vad-model-' + legitimize_package_name(m)
+        pkgs.append(pkg)
+        d.setVar('FILES:' + pkg, '${datadir}/whisper-models/ggml-%s.bin' % m)
+    d.setVar('PACKAGES', ' '.join(pkgs + [pn]))
+    d.setVar('RDEPENDS:' + pn, ' '.join(pkgs))
+}
+
+do_configure[noexec] = "1"
+do_compile[noexec] = "1"
+
+do_install() {
+    for m in ${WHISPER_VAD_MODELS}; do
+        install -Dm 0644 ${UNPACKDIR}/whisper-vad-models-${WHISPER_VAD_MODELS_REV}-ggml-$m.bin \
+            ${D}${datadir}/whisper-models/ggml-$m.bin
+    done
+}
+
+FILES:${PN} = ""
+ALLOW_EMPTY:${PN} = "1"
-- 
2.43.0

