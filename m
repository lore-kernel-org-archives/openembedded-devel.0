Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2610.1796841265687731551
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 10:34:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=YkiUsFHq;
 spf=pass (domain: gmail.com, ip: 209.85.210.170, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso83295b3a.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 10:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796841265; x=1797446065; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8vF0bJHl20hvkRWFTddfjU0bnxyQQ1H1SsSrvBm4gV4=;
        b=YkiUsFHq+gpygMBsMO6HhS1wqP6IN4HfG19m4eFs+T5Dqhjwp3CEMjPmocn5uXpgmm
         94/clahIpMPP7F4xNmIX1uGl1d9OqIP/JYaS6oYcOUgISMG4XI1Ax8qK6/lDCpW1bMf9
         4uqOLcjg54SQDMnL4k4wyxBzEjC+TV2xVTahK0QP+jbowPEXxK66YC98csO8dLkBH5fW
         B0P4oCzG5jpswbej2C1V03AzSNd5LxE6EM/ojNuzFwrUTSME28rkXFOK1hmX1M3mL4gO
         ZeystNszkopkqILY/1DElFn76DU2UL84xKDUJh1zfg4+rlxIUiWr5Y7/Q36fNc4WKq0W
         x27A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841265; x=1797446065;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8vF0bJHl20hvkRWFTddfjU0bnxyQQ1H1SsSrvBm4gV4=;
        b=l7Zt8gj6EmFj+CeLC038m9sj3c18Xwbo02CPrA9PVzrWbPrhOxQ8ME3I3ofyU1FsHZ
         KOZWiECtjesGf8YpkqRcp7sx+ZEpOGZGtStNdWF/Hw3wr03EXFP0vOuiYjpqzl7arrl6
         1Z3NLHBYxwEvVbab0VdT7qCifsE1k2zPjJgR3W7glgpzdOF80BqLpJP8tVbzhZh6lBtB
         cIiIo6mLzceBICa42eScfqHw6cp8Z1aKvE02/sCKk7A1y0/h8tL2vOgABfb4CG9JisAK
         Bj4TMWNoDf38uSVxA8Q23BtMvyYTcCOQTHMhz89PfesdXu5iUkivPRFWZ2O25HwaldnX
         Jy5Q==
X-Gm-Message-State: AB4q+uFinHqTcokI+zdyTLiSqHMcqUmeIo3jKfcX6S2SGf1v7KX7WCx9
	4WksPFTwiGW4XiMAe0EIOLaJIEY/T3ASX2W66qDzXve2cc3H6psCzm4B/vAiog==
X-Gm-Gg: AZFdTZd2cbrF38ziV5vSsXLNwZfS/3gv8jevQmdupBtYZfl/dtGWhqYLm2hYQoV7ATA
	0hoZwIgd3dL1FRTMfCmXEUBriRK57OoJPI/CAV5C0j8BEKJbbVNb1f450UJwu0OX7paqKuqj41M
	YohTmVeowxwmtia8dqM1nJKPVyD1vFKW+Cer23aQtophMfmhJAInCGC4ZAryJV8zbD5fvn5BlHg
	PFj/1wdG4I2QvNg7tdm/jb4UFY5ZJzgzXvPvjAbtCu4UgKPeIO7YIH8zcnaB5RrjxPYW0c4HEN0
	PxE8p2qdHpzCK8hVCxpBS20uGO7JvydP+xfw5yw5P28v8ZvI4qByvmpqoSDrKLVNqt3aGyRl34c
	sIVaCFs5jwnRTIRVJOPtEGqck6bmW5tqyk5pAxmFnCWko+pVlVJgVt5f8TFd4LRFFzLmRf5SAw2
	owmzePgitq0gDlCwi0w6dBR3XSaYE9UkhOTNMN7GHpnx5c0dopMMGQEKIcrMeyBeEbg8aCHFyRa
	/iHW95f2XhXrriLk3bDQKakL6w5Qz7rOrnu70MZ8xfvye4tosnEeh0onOTK+rBG4KueocgYWCkZ
	Rd/n/RiTPbeECxOlHjYd5rklDChyS/7/njRO6bsS+m4atEVhgLQVaJxmfmo+tNlP4SEok1LYafP
	ZEU94
X-Received: by 2002:a05:6a00:10d2:b0:8e1:e0f2:4f5c with SMTP id d2e1a72fcca58-8e667e9cc56mr225481b3a.20.1796841264922;
        Wed, 09 Dec 2026 10:34:24 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([65.7.19.138])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f5ee83cbsm2230911b3a.0.2026.12.09.10.34.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:34:24 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH 3/3] whisper-models: add recipe
Date: Wed,  9 Dec 2026 18:34:21 +0000
Message-ID: <20261209183421.7-4-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209183421.7-1-bbnpreetsingh@gmail.com>
References: <20261209183421.7-1-bbnpreetsingh@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 18:34:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134263
Content-Type: text/plain; charset="utf-8"

whisper-models packages the Whisper models whisper.cpp loads, in ggml
format, from one fixed revision of ggerganov/whisper.cpp on Hugging Face.

AI-Generated: Uses Claude (claude-opus-5-5)
Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
 .../whisper-cpp/whisper-models_20241029.bb    | 83 +++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 meta-oe/recipes-multimedia/whisper-cpp/whisper-models_20241029.bb

diff --git a/meta-oe/recipes-multimedia/whisper-cpp/whisper-models_20241029.bb b/meta-oe/recipes-multimedia/whisper-cpp/whisper-models_20241029.bb
new file mode 100644
index 0000000000..a4e15bc1a9
--- /dev/null
+++ b/meta-oe/recipes-multimedia/whisper-cpp/whisper-models_20241029.bb
@@ -0,0 +1,83 @@
+SUMMARY = "Whisper speech recognition models in ggml format"
+DESCRIPTION = "OpenAI Whisper models in the ggml format used by whisper.cpp, \
+pinned to one revision of the ggerganov/whisper.cpp Hugging Face repository. \
+WHISPER_MODELS selects the models to fetch, by the names whisper.cpp's \
+download-ggml-model.sh uses; each becomes a whisper-model-<name> package."
+HOMEPAGE = "https://huggingface.co/ggerganov/whisper.cpp"
+SECTION = "multimedia"
+LICENSE = "MIT"
+LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"
+
+WHISPER_MODELS ?= "tiny-q5_1"
+WHISPER_MODELS_REV = "5359861c739e955e79d9a303bcbc70fb988958b1"
+
+def whisper_models_src_uri(d):
+    rev = d.getVar('WHISPER_MODELS_REV')
+    uri = 'https://huggingface.co/ggerganov/whisper.cpp/resolve/%s/ggml-%s.bin;name=%s;downloadfilename=whisper-models-%s-ggml-%s.bin'
+    return ' '.join(uri % (rev, m, m, rev, m) for m in d.getVar('WHISPER_MODELS').split())
+
+SRC_URI = "${@whisper_models_src_uri(d)}"
+
+SRC_URI[base.sha256sum] = "60ed5bc3dd14eea856493d334349b405782ddcaf0028d4b5df4088345fba2efe"
+SRC_URI[base-q5_1.sha256sum] = "422f1ae452ade6f30a004d7e5c6a43195e4433bc370bf23fac9cc591f01a8898"
+SRC_URI[base-q8_0.sha256sum] = "c577b9a86e7e048a0b7eada054f4dd79a56bbfa911fbdacf900ac5b567cbb7d9"
+SRC_URI[base.en.sha256sum] = "a03779c86df3323075f5e796cb2ce5029f00ec8869eee3fdfb897afe36c6d002"
+SRC_URI[base.en-q5_1.sha256sum] = "4baf70dd0d7c4247ba2b81fafd9c01005ac77c2f9ef064e00dcf195d0e2fdd2f"
+SRC_URI[base.en-q8_0.sha256sum] = "a4d4a0768075e13cfd7e19df3ae2dbc4a68d37d36a7dad45e8410c9a34f8c87e"
+SRC_URI[large-v1.sha256sum] = "7d99f41a10525d0206bddadd86760181fa920438b6b33237e3118ff6c83bb53d"
+SRC_URI[large-v2.sha256sum] = "9a423fe4d40c82774b6af34115b8b935f34152246eb19e80e376071d3f999487"
+SRC_URI[large-v2-q5_0.sha256sum] = "3a214837221e4530dbc1fe8d734f302af393eb30bd0ed046042ebf4baf70f6f2"
+SRC_URI[large-v2-q8_0.sha256sum] = "fef54e6d898246a65c8285bfa83bd1807e27fadf54d5d4e81754c47634737e8c"
+SRC_URI[large-v3.sha256sum] = "64d182b440b98d5203c4f9bd541544d84c605196c4f7b845dfa11fb23594d1e2"
+SRC_URI[large-v3-q5_0.sha256sum] = "d75795ecff3f83b5faa89d1900604ad8c780abd5739fae406de19f23ecd98ad1"
+SRC_URI[large-v3-turbo.sha256sum] = "1fc70f774d38eb169993ac391eea357ef47c88757ef72ee5943879b7e8e2bc69"
+SRC_URI[large-v3-turbo-q5_0.sha256sum] = "394221709cd5ad1f40c46e6031ca61bce88931e6e088c188294c6d5a55ffa7e2"
+SRC_URI[large-v3-turbo-q8_0.sha256sum] = "317eb69c11673c9de1e1f0d459b253999804ec71ac4c23c17ecf5fbe24e259a1"
+SRC_URI[medium.sha256sum] = "6c14d5adee5f86394037b4e4e8b59f1673b6cee10e3cf0b11bbdbee79c156208"
+SRC_URI[medium-q5_0.sha256sum] = "19fea4b380c3a618ec4723c3eef2eb785ffba0d0538cf43f8f235e7b3b34220f"
+SRC_URI[medium-q8_0.sha256sum] = "42a1ffcbe4167d224232443396968db4d02d4e8e87e213d3ee2e03095dea6502"
+SRC_URI[medium.en.sha256sum] = "cc37e93478338ec7700281a7ac30a10128929eb8f427dda2e865faa8f6da4356"
+SRC_URI[medium.en-q5_0.sha256sum] = "76733e26ad8fe1c7a5bf7531a9d41917b2adc0f20f2e4f5531688a8c6cd88eb0"
+SRC_URI[medium.en-q8_0.sha256sum] = "43fa2cd084de5a04399a896a9a7a786064e221365c01700cea4666005218f11c"
+SRC_URI[small.sha256sum] = "1be3a9b2063867b937e64e2ec7483364a79917e157fa98c5d94b5c1fffea987b"
+SRC_URI[small-q5_1.sha256sum] = "ae85e4a935d7a567bd102fe55afc16bb595bdb618e11b2fc7591bc08120411bb"
+SRC_URI[small-q8_0.sha256sum] = "49c8fb02b65e6049d5fa6c04f81f53b867b5ec9540406812c643f177317f779f"
+SRC_URI[small.en.sha256sum] = "c6138d6d58ecc8322097e0f987c32f1be8bb0a18532a3f88f734d1bbf9c41e5d"
+SRC_URI[small.en-q5_1.sha256sum] = "bfdff4894dcb76bbf647d56263ea2a96645423f1669176f4844a1bf8e478ad30"
+SRC_URI[small.en-q8_0.sha256sum] = "67a179f608ea6114bd3fdb9060e762b588a3fb3bd00c4387971be4d177958067"
+SRC_URI[tiny.sha256sum] = "be07e048e1e599ad46341c8d2a135645097a538221678b7acdd1b1919c6e1b21"
+SRC_URI[tiny-q5_1.sha256sum] = "818710568da3ca15689e31a743197b520007872ff9576237bda97bd1b469c3d7"
+SRC_URI[tiny-q8_0.sha256sum] = "c2085835d3f50733e2ff6e4b41ae8a2b8d8110461e18821b09a15c40c42d1cca"
+SRC_URI[tiny.en.sha256sum] = "921e4cf8686fdd993dcd081a5da5b6c365bfde1162e72b08d75ac75289920b1f"
+SRC_URI[tiny.en-q5_1.sha256sum] = "c77c5766f1cef09b6b7d47f21b546cbddd4157886b3b5d6d4f709e91e66c7c2b"
+SRC_URI[tiny.en-q8_0.sha256sum] = "5bc2b3860aa151a4c6e7bb095e1fcce7cf12c7b020ca08dcec0c6d018bb7dd94"
+
+S = "${UNPACKDIR}"
+
+inherit allarch
+
+python () {
+    pn = d.getVar('PN')
+    pkgs = []
+    for m in d.getVar('WHISPER_MODELS').split():
+        if not d.getVarFlag('SRC_URI', m + '.sha256sum'):
+            raise bb.parse.SkipRecipe("unknown model '%s' in WHISPER_MODELS" % m)
+        pkg = 'whisper-model-' + legitimize_package_name(m)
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
+    for m in ${WHISPER_MODELS}; do
+        install -Dm 0644 ${UNPACKDIR}/whisper-models-${WHISPER_MODELS_REV}-ggml-$m.bin \
+            ${D}${datadir}/whisper-models/ggml-$m.bin
+    done
+}
+
+FILES:${PN} = ""
+ALLOW_EMPTY:${PN} = "1"
-- 
2.43.0

