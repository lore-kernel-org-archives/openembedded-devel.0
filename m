Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.644.1798569903751063993
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 10:45:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=qtlTfUbx;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a2a394335so8562304eec.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 10:45:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569903; x=1799174703; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YbuoRM/C40g7TXozyycS0EvNMCFLbkYspIH42We3FvU=;
        b=qtlTfUbxygNjcKVUFJad2zDljzJ1tf0TJ20zuTybcp9w5pas+Geh8zlxipH9ef1b5J
         o64d5jp23bYOb2l73b9V205ggP3qVScdL9pU74sDuski1u2/nliRmJFBzpbX+b61o636
         byA7tsB6Ll7lJKvWozrxiY8+MOGGWe0Cys6Dr2q7ETJzjksKbNONOD/Fz4JA5OuhSQfz
         XhnXwkdceIqwlcGhY+Lb77oxN3/VjutgeMNgp1eFIQezZkrXkRcE1QBgX2z5Rg/NMAtp
         phe8BO1xx/1esqxFsBRVcBlqrsolVdFvo6YSMHE+rYd6igvn9YMTTDjKYNLJGcMw7aJ1
         K/hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569903; x=1799174703;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YbuoRM/C40g7TXozyycS0EvNMCFLbkYspIH42We3FvU=;
        b=obQXYeNw22nmZ88MY6l3JbKWv6ouYu1P7tzlUr/PzY4NCJRh6snjDpVgaGqR2WUNv3
         9vQhfnCShW6P+81X6vXHJHTrq5BmWsepSho6Ub+Xbo6huzWP+hYBeqVVKyFhOI2Ydyqy
         Gq4u6U/0XZB4xcfVvpaMpHVUqj+Kx4XoaKkfcYPVj97GWa5X2FIedX/e+U0WS08h6Ool
         KbCFNk1L+77RwDlAF1yvpG+NPtfzuWK4wGJQVbdJfHM+o4nN4puHMxrLUlHt29vlO4Wa
         +NM3xYGZagRogqgRUS+OfXf7Si171W6oDcgOFo9kMnOfRFoW9ULk9RWEJdzj2v1eIs1R
         zq8A==
X-Gm-Message-State: AB4q+uEaxBkBfODmGNl3dy3Y7JXAF23fLDb5bhC88ntCY6VLDgOTnMUI
	CgHzsH4GmEoOF8mR9E5Z56CoTB6caQoT9QVuavcwzei7/NoDMQ57MMr2mnBIaJFhFYg=
X-Gm-Gg: AZFdTZffXtevoDw7sFc7Ug8CeTYV8gd0Cu05Vs5kj/9CPyRgBqg/5iblQHdQSinW8nN
	+1aXDYP1KvUi6OhyaMpJHDFuzcaDdma1Dcz76tI6Of9wtR2UlS0M/s1uo0v/2FpqMfqO2IZ44QJ
	JihHOUowv2U5DAXo23aWr1yIt3UlbxntfqMHGChV8P8hPPeOdKP2Z9hyTm+GLocKtkmdYdxo4ak
	VaS6dwoy3ty5wO1mfeld7Y8iJXQg57IbcbMQc6d8AGyb48y0LsgAtem0dlb2yot3odGZN7rsFCH
	LnqzJUc6qIjHf4PNsbPrloGUmV84iGX1JZ3s0lEwcHbVbj63hlBLsSFB9Pg4U06qKDg1gYye/Ng
	8cAkOKPCHWWBG8jk+a91oYJ+gVKAiBdIOjnQtxxM1sUvixuoYlv6RZgK/++WTsLSEdxfOaqhfAQ
	17jchu6fFXd5JWihbNyL3NKRA4QaqQWRLMrgn4KsOpiP1rZM5xmXRJmkooJ7uHXSTHrnx10CYUH
	KAvV9stoTHrUXTDX+yhT/jvJVuMtYU01N82lDZWudlEELTp3iRdj2PkkvWfv6zKTMyuJULk3wyL
	4BkBwekNAdGgdD2DI8SkTIsHkBoseHmjlWhJlDboLT8A8qg+u/mvZR0VC+EInJOeaToHZ+ARQ03
	BTuV7YhlOk2yN73RjrkA4KsaBVLmdKnuwXvFGJptRJtXkcZZdJcTX5ow8CZYwD13XpRm+/nr1dF
	zfGkiteaSmqJ+iRirsJpUyatRCoHZX97M20cIIIdfJRE6JZ5250iFULHJC9EA+yld1tVWLz43sH
	RE6DmxxxiVB+vqz6N9GhEVUAPHga1ViEtbrdo43PXee+x17o8DbPf4x8X6j0dtPC/wvGoUfTr7O
	zi7HobqxGDajVd3d3dLvRXDyo/rDU3a07/L810k=
X-Received: by 2002:a05:7300:3241:b0:386:c960:278 with SMTP id 5a478bee46e88-38b182ab6e1mr36730550eec.17.1798569903029;
        Tue, 29 Dec 2026 10:45:03 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm60529011eec.11.2026.12.29.10.45.02
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:45:02 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 05/11] inotify-tools: Upgrade 4.26.318 -> 4.26.330
Date: Tue, 29 Dec 2026 10:44:50 -0800
Message-ID: <20261229184456.3644234-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229184456.3644234-1-khem.raj@oss.qualcomm.com>
References: <20261229184456.3644234-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:45:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135134
Content-Type: text/plain; charset="utf-8"

Keeps scanning when a file disappears while recursive watches are set up,
flushes the --filesystem and --mount output after each event and no
longer prints [fid=...] lines for events caused by the tool itself.
inotifywatch refuses to sort by move and close with -d, too.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{inotify-tools_4.26.318.bb => inotify-tools_4.26.330.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/inotify-tools/{inotify-tools_4.26.318.bb => inotify-tools_4.26.330.bb} (94%)

diff --git a/meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.318.bb b/meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.330.bb
similarity index 94%
rename from meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.318.bb
rename to meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.330.bb
index 905272c4ef..478542354b 100644
--- a/meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.318.bb
+++ b/meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.330.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=ac6c26e52aea428ee7f56dc2c56424c6"
 SRC_URI = "https://github.com/${BPN}/${BPN}/releases/download/${PV}/${BP}.tar.gz \
            file://run-ptest \
            "
-SRC_URI[sha256sum] = "73d10616ed8c9a635d3d7fe7bab9bde81083d545c8a945157e7c3aa184c750de"
+SRC_URI[sha256sum] = "fb5b2b6d50c8753be107b0b37fbb4a4a428af33491fbc6e740feea0e01a53afa"
 
 UPSTREAM_CHECK_URI = "https://github.com/${BPN}/${BPN}/releases"
 UPSTREAM_CHECK_REGEX = "releases/tag/(?P<pver>\d+(\.\d+)+)"
