Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3734.1796409147484271210
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=V30CtmJm;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386c71feeeaso1606255eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409147; x=1797013947; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UAzucluqFxH5h30l3bBDQjM1W4DXsjlmTCXQVomODu8=;
        b=V30CtmJm8VUV/aSKn5VhhcgLxFlLg+f7RtcC9TObvJYi1Jaod3uMF8JCTyyer/wb3K
         RhtNdPcs0Y4lEgSRCgIzf6gDp/4ennloOdeFyAOTn5OwtQ+89zN8z3rgNFow0D+UPYKg
         bTl3e6vtn7wv6G46qRtpcbdzXfakgdzOqjeUi9LAiFSGkvLA3nQMv/yBl/4faVOxyPCw
         tmGkGUE9BV0QxsJw3f1EWEq2FNtztl+LfqFHuGTSjXy6VW6Fp4asmmToeqwRdLuqS7+9
         ZLuqPlxuWx+SlAPZc2B17uZPraEFXLh7/QxwpXcZ3GSnP59be72dKTEYo0bsxOeUnbWo
         O/Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409147; x=1797013947;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UAzucluqFxH5h30l3bBDQjM1W4DXsjlmTCXQVomODu8=;
        b=VVbqa2p+uMpjdHyfI/hLlFZCF20hBclmPyDFNiGPU5ml0LGwHdaPKx9OlXZe3xQL6a
         klJoHv/WdeKm4TNaOI4XmKFr6GJ3OkyPQAzTQ5OACToCDeAQYXiAv8u8vm2HomqZ+5z0
         Rd7aMo0kidzi45zgPMOMy7jsjY3erL02nEmzylPNr1Rt2XZAczRAxEQrfIQWWw9UGczJ
         a69k+viMlQoVkn3cggFTO719/n2529pXgkfdfgg3NeYOeNSqVwsJ0mqINl+rv8gqTBzn
         Z8VZAk+6aF6lNn7X3nUh40QeEVjmv7r+NTyBXANAm+mRQWtfQXVx1Do/htRc0VcSpNOR
         KdaA==
X-Gm-Message-State: AB4q+uFjoJ6t6IQ5H5NXkb9Y6g6Cpbhvm/XQ7wRA2T+9USIvD5QUqYpB
	lisOM1esibnu0/hhDROC9Z54o7cZjwMFz2hGVjyXIOexX+TnqR02vt0ERM31CUzF
X-Gm-Gg: AZFdTZexGDWfbeAE1EYMsNv+bU2foFqfdfBVvS01kUnRjq2BgdOKEEzggv8Jz6g3E5w
	EMGHfn3KF3Q4RwNlf4undHOfPCdRdQXs6wkn+k8r6UGAgXwwinOreEFbyWzAGUU6Y51ugOM5uik
	uUTrt6doZU0jqzQWUht8Uz9wvx0mViWf+TXzCJWSFUH4L49j1oPdF+FREfzUWknLbP3I+aszFNv
	kAoCu34ANCzXnRPNYm2BcKMPY3Wb1O5C25QBYonppbCND75+QLtNHNWfQuzsrRdRCx+P8tbGYR5
	iXB6vMPppbMjxQm+Lbtym+cVmeHweQ8eLjPGAeOjIUGDyPEuffTMY+1j0J1sDBqN9x8Iglcbi+Q
	YkN/ImnNxqCIxBmfOYUYUoT+vF1+45cYoo5HfqZt4BEoRzvMxvi3ZqghqtufuSSA1splIzy3Xxy
	2iGILu8KF9zM/AbRGAi88ovonM92Fiyt3vkNJRby31wxN4C31Hqx4eq6vvGaUmtNqBf9zU6AphG
	0ZwcxBxpxTfjxcCOio+ArOGjoDPnMGFgX3K9BZq8MP+iz3VJLJECkc3TfacW9/Tzjq/chvoOZXS
	q+1EZmb6myT3BHnq8daioZJiacbsla393veKI5XdQAwxaGA6VQ9UM1gBWIXvDQX5S5yjO4dzD+z
	6RJDt4m4gxwh8x8cEURmXN8fH/iGMn7jGhp30RnqWLaYBB59gDdsHV5z/uQl5tmuGWr4m3n6F4b
	xyMj2YPV7O0jFKfX+0RwHwNnzgXyLFkN8Gi54on2BbMN2Ie2p1KnB9s3H+m7hEsg/aacoVMKz62
	FC1n9Kwu+PYapshtJgxAnMTkStA5VkAle46TusE6+77YOV6gfUqTRjTZzIXcwc9N/zAC6dpmmlZ
	w1ds
X-Received: by 2002:a05:7301:dd95:b0:387:44b0:2e12 with SMTP id 5a478bee46e88-38752252362mr2952529eec.42.1796409146619;
        Fri, 04 Dec 2026 10:32:26 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm11189231eec.14.2026.12.04.10.32.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:26 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 11/13] poppler: Upgrade 26.11.0 -> 26.12.0
Date: Fri,  4 Dec 2026 10:32:09 -0800
Message-ID: <20261204183211.546018-12-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183211.546018-1-khem.raj@oss.qualcomm.com>
References: <20261204183211.546018-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134049
Content-Type: text/plain; charset="utf-8"

libpoppler soname changes from 166 to 167, so its users are rebuilt.
Faster gouraud shading and FlateStream, a workaround for invalid font
names, and fixes for crashes on malformed documents. The Qt API
exposes TextBox rotation and pdftoppm gains a PNG compression
option.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../poppler/{poppler_26.11.0.bb => poppler_26.12.0.bb}          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/poppler/{poppler_26.11.0.bb => poppler_26.12.0.bb} (96%)

diff --git a/meta-oe/recipes-support/poppler/poppler_26.11.0.bb b/meta-oe/recipes-support/poppler/poppler_26.12.0.bb
similarity index 96%
rename from meta-oe/recipes-support/poppler/poppler_26.11.0.bb
rename to meta-oe/recipes-support/poppler/poppler_26.12.0.bb
index e7858a10e8..ccb8ff1987 100644
--- a/meta-oe/recipes-support/poppler/poppler_26.11.0.bb
+++ b/meta-oe/recipes-support/poppler/poppler_26.12.0.bb
@@ -9,7 +9,7 @@ SRC_URI = "http://poppler.freedesktop.org/${BP}.tar.xz \
            file://0001-cmake-Do-not-use-isystem.patch \
            file://0001-workaround-build-racing.patch \
            "
-SRC_URI[sha256sum] = "41c32680160addf5a8dd7a830e4869c01e9f6bee1abb91e44fabd1ba9d7828fb"
+SRC_URI[sha256sum] = "1c15f3b4ce790e30bc3c4d32d98efb068a4d48701820ea377d257ced083be024"
 
 DEPENDS = "fontconfig zlib cairo lcms glib-2.0 glib-2.0-native"
 
