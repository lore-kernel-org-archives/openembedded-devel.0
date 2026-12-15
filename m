Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.102469.1797348447497047289
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 07:27:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=s3mX3IU1;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38431138772so1109575eec.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 07:27:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797348447; x=1797953247; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F/ujQmLY44fFzf0YLqoL+YkrvOb4FU4vWcn3+2/Tzgw=;
        b=s3mX3IU1Qc98LBlMAz8NHyJl8BhSoAVB/pjRhh0JtxvVDdqA4AradUbJrXseIwFdI2
         JRczjZuu76FRqU1AW53BcumErjdKKl1J0uI+6xGhVw6X5A8+mAO9fs4IBb2XG5kzqZuX
         tG/TsDsxP62+MSjsuf1kAwpNK6hsg3N8nhC6fGjRwj+6VzjM9NyenD+3uys1BQ3Y27Nj
         RhvVuZED24mbyV2vJRyb2CTsY5XDXYd0+oot3Hrj9TTPpwOnUPTdOKLR8CCXRqvLaqny
         plcCbwZTGdxrGak13nwN47EfeffBQjjBppDerKQ/jFjq0YXIjM0TN6C2wFtfycHzaR82
         KISQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348447; x=1797953247;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F/ujQmLY44fFzf0YLqoL+YkrvOb4FU4vWcn3+2/Tzgw=;
        b=g2YHKSRelIPWp/UBNIGWHDRuiHY6rNsgU+FPf9SPTJloQCtUKIaIvEQCUflSAFg8Nk
         92208D3836eCdKHrwrU9Y1L3Voz54zIsuF1H+nfkRLgoCAfFEdoRxoUu1Aew6UUBcU+9
         mIzFY23LbUbGXZ0lt/SiHAuj5T36lmhHCi+iCir6Js9tRi4Y+f1pKUD9hsxK28ln/XKf
         tCzlhuMAghjVEYcqXO82lf4+JSF3m7MtL2mENXm7LOTzGEqGQSsRxIN0Dm0lon5AKPoW
         zpCL+Jr1fphwzhDJPGP4OL3biu934seVSHuXnOUCsT3wTdLTU9v8Dk4btSDAVzs2dNMO
         JFsg==
X-Gm-Message-State: AB4q+uF4pvy2tv5LEcSZgJjpgpdpQv3BpkucERYu/49vYlPw+79osiEh
	WPXDp3xoI/aLOm4H3DcSpHRQOT67AYB35Nn50L5CvpyyJzr0xuJ1SsM751/ZKtcLlG0=
X-Gm-Gg: AZFdTZcF/O7nZmV1BGCs317P0pXDVGFv7sF5cTb72dpb47eoFfUN8GaJo0dQB9DdVJq
	RTQ/LxuO4i0kWPFZj7VE1rDy+hIemAWxGJRHsIL+xlpviafcdbyYPHPKMEtIm5mi23/pgUvvEk7
	pJE8feA87jWalBFQuNCUZj60jqRhcglpC4Y0D3DqDEOvO3DVUZfBsND9ByaE+j+LYPd1hxjz/cN
	QaXhDfXMCk3WBbnQmzqj7wwakOAKNK2HNlI9TtrTzMuYTqLxm/jp7RebTwzJBYJsupqEZAwVSbm
	LlLzI6LlASkXrCiw2nokwqW4JXpy7AheIw1c4KpZAuF/2uGmHMmDgnonq+gPvp+qcMsOVLe8cRP
	iQktVro6UWNg6FKM+rl/mjgxEud+1Pyp+NQ9stanDPCx4/L7b7jltW3IwF08GJujvRcFdSBGvdJ
	unt/vvAWjCRw262pu98/TCi4wdeaBX3Yo0yCVsxZQ8bIzI0LKX4MoZW7+IduE5V+IzaM9SnE4dW
	UkDgXXXyLEbMFX7T6KpXsC4yB9jcih9KFPdpc5mPFPJnBCtabYpii3NzlW1h4uJ9fLN6UjKCXsG
	xOJi9aigCcjq7EkkcQNooAP48K/TbExXNCwlXlIEb8I/PjDItuhupIbsDCo96QvYZzQsFpd9F8s
	Gd+648SVv8bH0OE/mc6pTOhZCBOTGIHoHL5m46Xrar6KEHI3wCShmX56I7gWVT9n9M2q3HlUz4I
	2mjn/Da41JzWSDWfML1KpeCuGUkwLC03QKOOvH++EQtIXLlepA2SXF9/oeOWjn7J8fTnZW2E97b
	2DOuBymsQe/OXWzML44pPjJUqZimHiy1UUFWP8TTPr6zwOdiysJSgQoaX76U5j+YyGw1yn3lWeC
	Jk1kRlro3680BzpDl8Lnml9bhw==
X-Received: by 2002:a05:7300:7c17:b0:387:4f69:3c1a with SMTP id 5a478bee46e88-38a40785b6amr3278206eec.1.1797348446669;
        Tue, 15 Dec 2026 07:27:26 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a99329sm5009653eec.29.2026.12.15.07.27.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:27:25 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 1/6] python3-jsonpatch: Upgrade 1.48 -> 1.49
Date: Tue, 15 Dec 2026 07:27:18 -0800
Message-ID: <20261215152723.3934674-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215152723.3934674-1-khem.raj@oss.qualcomm.com>
References: <20261215152723.3934674-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 15:27:32 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134481
Content-Type: text/plain; charset="utf-8"

Accept a UTF-8 BOM on standard input, reject standard input for
in-place patching, treat NaN as equal in test operations, and undo
appends through the journal in atomic patches.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-jsonpatch_1.48.bb => python3-jsonpatch_1.49.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-jsonpatch_1.48.bb => python3-jsonpatch_1.49.bb} (81%)

diff --git a/meta-python/recipes-devtools/python/python3-jsonpatch_1.48.bb b/meta-python/recipes-devtools/python/python3-jsonpatch_1.49.bb
similarity index 81%
rename from meta-python/recipes-devtools/python/python3-jsonpatch_1.48.bb
rename to meta-python/recipes-devtools/python/python3-jsonpatch_1.49.bb
index 4a43d3ccfd..9e351177ea 100644
--- a/meta-python/recipes-devtools/python/python3-jsonpatch_1.48.bb
+++ b/meta-python/recipes-devtools/python/python3-jsonpatch_1.49.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=4f81c84f9a053e31fe9402a2a4e78864"
 
 inherit pypi python_setuptools_build_meta
 
-SRC_URI[sha256sum] = "81e9a03754137a1201d9b534ddd599cc0eb5983fe941bce238dc8a76e442bb94"
+SRC_URI[sha256sum] = "6cda5c2a85f8be92056a05122e57aedfe5e7580ff9e0c62624071cd5f45465cb"
 
 RDEPENDS:${PN} += " \
     python3-json \
