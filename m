Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.634.1798569902851766083
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 10:45:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=YXGLa1Ct;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38d387cb0a3so2723886eec.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 10:45:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569902; x=1799174702; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=S3hJ/eCRBOE0Q/OfsghsdM1ON9hnJ1efj+C/tu9hBdg=;
        b=YXGLa1CtugqKakb9sToQ7OQ81IrkyWQFvi1FIW3TP/Cb6nZYkoyPtTKLAW4hJLWl05
         Dtl1KMNFuSaxsQdXkE44A6LVACDfLsUGPZmL48VRdwEQdkkP8u2JuE9CwB0lDVxryTHy
         RZQAIpK5etnD3WI+H2zJLIx9xlG0tZKcgSWQy/U/rZSAOVx1wNoTp7R2Ety+oYco263l
         WQcVk8dFjqJ/X9wWHSviSTeNRIsFuifpc+8D+WZxgQA+TmhVZXBGSob0TSzUirOEQB6E
         0NIffcL9iPJgcYdRGzj+/66Qy83v9UldYHf+3HwUCCAp7VQurkqcVpmgHf28UPRrzlZq
         DX7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569902; x=1799174702;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=S3hJ/eCRBOE0Q/OfsghsdM1ON9hnJ1efj+C/tu9hBdg=;
        b=EAx3NoyAziotxXeJRaeiPShEoixs8a8kdOZewfOpsQkkvFnKr6JSkKIRQO+RPbulDR
         Wo52fCyCz8WpsGKyzQ7jIZBMciwCKGCHmc9pm3f7HiheWqC3iRgHGddRR3F1T2jPGV97
         1ndcIj8haQC6tJwMjJ2ED4GOn014R89UMu81BVhbW9JdmnqkTPFpt5o9vmzJBCT0K2EN
         rbLg9pNZJp6JuZjo0gnhdzDvWA9cQvgaIJ/kDj7fWRT662sEj7TRBKqU2RISJCyAbKHB
         eymamt14wZ1nwFxQoZYahUj5LQNmxn1TxUCFuZEvIgF81CkpHMJwlqy9F3tuedL5AyUL
         srMw==
X-Gm-Message-State: AB4q+uGcc51E5t0CsAIJvfR2abyB3Yyqb16NlGzIPEUukEpHU/ZOWnqF
	u4B6mc+XE2uO/bBaDz4rBBM12b4AfIUc4QwIbxMlxXRnoBVsfs6lTvotBNHZOH49KGo=
X-Gm-Gg: AZFdTZdySDWdOBq97cX3QpHHkd2F06uFglKHR9ZD8gdHsDBtGOCWyHLVehZSkrBq6pC
	UdXCc9qmheLbANM2+wllsVW/CbSKS6+NESqlY2stkvrqOHeLnphSfYuo9D3TqCHYIB5BMXOVBK1
	k7S5StwiyLcZml22RjiOUMbjYk5DKyrTXm/LPocyaJ3EzLYdl2Wj6xKwcJPOnYbx9qDhZXjnCwo
	bb5TwoC9lNqXKpZWktthcU1TPcsMW2gJRA0L+cGZOU1OjOnkDcJg2/NtnNpO2Ft6B8wLZmbonPO
	82IcHk+SQbAswZW/fIFVTZ9qNWO17DFOlYGDKL8P3AdQpjM659Gh1GhMvlIrzO0T1O8xequd51N
	uQPfPejzD/IqUeinnchHbMYI+Sr3fcsYoO8q7tfoHpi9MSDXGRX3sjH1VHe2BqaGLs7TCZb+xCz
	ibaPTev8GiKAhbxY04wtTUIrqE9Qjdi9RzQPBEeYhCa2E+lNNOEs3lBfVJELTnyznzvzqrEfd1b
	vpg4tLkWvrIoi7HcEWVr/04zFG2/fJsX3KE5i4+W9UAC4aFfv5mPwjW+AQWz8XM/wDA3desXYKp
	tCCDma4kQiSdFH+wdoYi/SnPskPkFCwBcUpdh2PA0kZLtnaiWIsQyCQpPPkolr/rvTt9sU3qBKm
	kx4ShpFQqh28yhm8rrnRdZgyWQaMotKg8v4xThhV2RsF1YGRHbUZjenmw5zRerypyHuxp3KlVim
	i8M91i3jvZPjXWnfUodTWtEfC3LoqDoMo6tSP91+9FEHTSjrw9eyuN2sCfFoqeLIZC9ETFuypsB
	cYHYa/vwM0rX6Fa1+YxwTqd/e1c3/8A30IwIc/Qug0DXDei4D2N86J5XKN9JYhwg6rgHe2BD3Xk
	5q83Thb7f2nydq7Yow==
X-Received: by 2002:a05:7300:dc05:b0:389:9ebd:5538 with SMTP id 5a478bee46e88-38b145b4eacmr35936779eec.0.1798569902128;
        Tue, 29 Dec 2026 10:45:02 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm60529011eec.11.2026.12.29.10.45.01
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:45:01 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 04/11] freerdp3: Upgrade 3.35.0 -> 3.35.1
Date: Tue, 29 Dec 2026 10:44:49 -0800
Message-ID: <20261229184456.3644234-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229184456.3644234-1-khem.raj@oss.qualcomm.com>
References: <20261229184456.3644234-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:45:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135133
Content-Type: text/plain; charset="utf-8"

Bug fix release with one security fix (GHSA-j42h-58pj-5pfj). Hardens the
SSPI Negotiate state machine, verifies the host name in the server
certificate of HTTP connections, fixes the Kerberos realm lookup, an off
by one check in the XCRUSH decoder, AVC444 after a reset to the same size
and reconnecting after the UDP tunnel ended the connection.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../freerdp/{freerdp3_3.35.0.bb => freerdp3_3.35.1.bb}          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/freerdp/{freerdp3_3.35.0.bb => freerdp3_3.35.1.bb} (99%)

diff --git a/meta-oe/recipes-support/freerdp/freerdp3_3.35.0.bb b/meta-oe/recipes-support/freerdp/freerdp3_3.35.1.bb
similarity index 99%
rename from meta-oe/recipes-support/freerdp/freerdp3_3.35.0.bb
rename to meta-oe/recipes-support/freerdp/freerdp3_3.35.1.bb
index e851199141..58f663b5a8 100644
--- a/meta-oe/recipes-support/freerdp/freerdp3_3.35.0.bb
+++ b/meta-oe/recipes-support/freerdp/freerdp3_3.35.1.bb
@@ -8,7 +8,7 @@ RDEPENDS:${PN}-ptest += "cmake coreutils"
 
 inherit pkgconfig cmake ptest
 
-SRCREV = "61927fa6a2a2176434cf9135bb70a0081da05e48"
+SRCREV = "99feb58123c83346e5135378928383dd556ade0b"
 SRC_URI = "git://github.com/FreeRDP/FreeRDP.git;nobranch=1;protocol=https;tag=${PV} \
            file://0001-codec-video-probe-the-H.264-encoder-with-a-frame.patch \
            file://run-ptest"
