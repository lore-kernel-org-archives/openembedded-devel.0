Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6886.1797372295738740194
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 14:04:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=kLKmnStr;
 spf=pass (domain: konsulko.com, ip: 209.85.221.44, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a357b1c649so952976f8f.3
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 14:04:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797372294; x=1797977094; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iyaHkxvQHrqLCq+CCpU4/cYDtnvw4rEWWNPZAmIVtIA=;
        b=kLKmnStrF/hDUxBo7Q4Kw3zgeE7sbApdQH+uAdQYOXVpHI+yDXBTGMgpork7VS/jJL
         oKpZIdleWqV514/3Q0ap89/uMNzw/3c9kX68TVuFOhnB22VQQLx8AT/sbftrOFasvFFh
         PH2pi0NdVqYDj084boZozw5gypr9A+DfdPDXQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797372294; x=1797977094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iyaHkxvQHrqLCq+CCpU4/cYDtnvw4rEWWNPZAmIVtIA=;
        b=nNSWtrZHORWityywylCFxjpb8YkVbb2ezIGKwdbZIPWNV6AAO9YwT5Q/3IHvi5r8v0
         uNkIqq29ejIQH9KcQVkPlPAnFNfFsQXUfbimdmpwJoLSSdtPqCgy6B5WL2sKk4yNYm1h
         qTmv7vO4c4WmMLGw+PlGuEtjJaAsEfWN9J4xPqBntN/KC9L9MVHBmK43quaA6FAjs9nt
         77/u0hl/zJiTIN/Jy0TaL5YYvRVqZZ6MoyNtrKKIo8SZ9Xz4Sj/j86O/FO1L7/XQgltn
         mS/XIKrRu1JIjq0EQ6kbOnY11OjzkCcyqh3hjGOJ4SII2JK9e9nC7TbaIWq47Yczr3UJ
         7PPA==
X-Gm-Message-State: AB4q+uEHr9iwz918OdhUnLHqwuF3J+dnYbZvUu0XMNpyEFbHiXGLSEEO
	vYGAO1+cB1oRfeSYL87V0ATGtDehGMk7B3fBQr2dz90CYPbkTKPOX+U/JB2Sq3XrCDllZ5NfRex
	DV05c
X-Gm-Gg: AZFdTZeCgdypiviZgGQCAEru+hlh513TTyk19D8M0TwdqHlmwj6Ox/5dj6WtGrW2nLR
	ONwIIcUtNceT/3qSei+t4/opqcHio3egpvpvCN+4VBrotudOLRsor0wD6IxXRkxWWrwFt6aFtYG
	fcHk74cWl07bmsipgyUB+3RM4/ofRp3T2mAA9GkSU1NKZuI/xBzWmE5ISm3ZoE0Y5h07HAvOiq8
	+Mxaefzcc1J8yMn99+k9NY6ltSCXCvUXc/+5KykRCevLB4I//x7Mfm2N2sU7NgxRx9X4Yn7xcW+
	3eeIIPQ2waMCSu6+lNU5X6y+fnuPAHBY6iL3jHmJTN64/gvPFeqSDM7BJpdRiRyxqgSqhfVAW3+
	vbAXg0CXfTiUSqOmmE5iGGx8CweBxJg5em0B/OS57gt1+VSqH8xy30q3iLoy7LMzyyYBT5RpKzZ
	F2v7DD0lcxIh+7cEHPGGdf2Jyn/WSMH2O/zEY46wL9x/CWkZvNHhSgU+Mbz5aD8xCptF/YHP7zS
	9ke0lhtdjsIzu61dyFThiFhRFN1S9FwixsaXzhsyEeVurRWAjWmT3OM3U2jdzbdTAJHBuAA2rJ2
	OB7kvkewKhVqflEDSqZoIKJnaDOMxGyl9JRTej3+kOqCAJuaBbPJiKHd5I3/5O1+duEQi1sLJ5j
	UkVdJ1UqqwQ/MhQcY/7JAREPFcyiZdC9FvTmya6D+3W8YkWWmGa/A4IgAnH3sszkP/B3wrn1/6W
	k=
X-Received: by 2002:a05:6000:2004:b0:4e5:1d33:66b5 with SMTP id ffacd0b85a97d-4ea5d377e17mr1155505f8f.32.1797372294313;
        Tue, 15 Dec 2026 14:04:54 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5cad0e11sm1224864f8f.56.2026.12.15.14.04.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:04:53 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH 12/21]  python3-opentelemetry-semantic-conventions: Upgrade 0.66b2 -> 0.67b1
Date: Wed, 16 Dec 2026 00:04:28 +0200
Message-ID: <20261215220437.827542-12-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215220437.827542-1-leon.anavi@konsulko.com>
References: <20261215220437.827542-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 22:04:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134498
Content-Type: text/plain; charset="utf-8"

Upgrade to release 0.67b1:

- opentelemetry-api, opentelemetry-sdk: allow the optional
  arguments of get_loggerto be passed positionally again

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 ....bb => python3-opentelemetry-semantic-conventions_0.67b1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-opentelemetry-semantic-conventions_0.66b2.bb => python3-opentelemetry-semantic-conventions_0.67b1.bb} (84%)

diff --git a/meta-python/recipes-devtools/python/python3-opentelemetry-semantic-conventions_0.66b2.bb b/meta-python/recipes-devtools/python/python3-opentelemetry-semantic-conventions_0.67b1.bb
similarity index 84%
rename from meta-python/recipes-devtools/python/python3-opentelemetry-semantic-conventions_0.66b2.bb
rename to meta-python/recipes-devtools/python/python3-opentelemetry-semantic-conventions_0.67b1.bb
index a5bfd9b413..78bb4b8aa4 100644
--- a/meta-python/recipes-devtools/python/python3-opentelemetry-semantic-conventions_0.66b2.bb
+++ b/meta-python/recipes-devtools/python/python3-opentelemetry-semantic-conventions_0.67b1.bb
@@ -5,7 +5,7 @@ observability framework for cloud native software."
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=86d3f3a95c324c9479bd8986968f4327"
 
-SRC_URI[sha256sum] = "7da5f1a5dc4383eb66711d4d3d3e71824d9403ac1559fea021cc103c1a4c4976"
+SRC_URI[sha256sum] = "5df8882bf844fb44d1a8e9be1ac71264fbb8a810e3a88bc677677f486c8e6208"
 
 inherit pypi python_hatchling
 
-- 
2.47.3

