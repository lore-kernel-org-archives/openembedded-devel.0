Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.76828.1797952034911182169
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 07:07:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=kNpufEF/;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso2039274eec.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 07:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797952034; x=1798556834; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JYjTj/8L6/AhdZ/TwzMs2rzKCbqBEYaKQN1NMooRqg0=;
        b=kNpufEF/BfUW5vYrZAsQbYILMyQSRNWApnLHmazyB7mkFkRtQ8KzjeDQgjivzdxYNx
         lut9p6a9eHVmevmw3vF8jT17p5Chj5sUMfiOdEYWRzH71rFKnmlQxjlWrvOgpEVH4D/J
         uNdKCXJK05sbIkGaXz/c1EQTOCHSXwn2dLRpGAzE0DQU6TjDXllGBmdEW4sUKLnE4Q0X
         HIzRea6F1LZZndbx2ZUtTzuwq13YF8jryrtT4cenlrx0fBk06ARZLDpNAQz7DoBoT1PT
         3QAJD56Rq3xf9oPvMsiQ1zBjPWuhadLORlLAUQwpMl/HEFAQlqWZz25mTTlbAlPIJSq+
         0p4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952034; x=1798556834;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JYjTj/8L6/AhdZ/TwzMs2rzKCbqBEYaKQN1NMooRqg0=;
        b=n1ta3Hkbxe0pWVsLpIvWQSjL70UKUS0iBihk62YamiG9TL2vCGVwk6vKx51FnYS09E
         273CVFurEI1JQ8jNSAYeZjkipSz7Nbr1sU24BfqgZ80m/VewCl33ZUbVSO4u5SNaARs0
         3WPO9AfwxcGpxfMXfXlI8Hllos+LhFVLnfPWrkxMkoec1h4gdIY8PulXGES6zeZtnu8o
         hz+RT/yGhDqNd+tpZqmPBXTyF/owJ2PKbS03e36u2prDsXS6mQO0A1gxcts1F7dPBdE+
         dpgwmUFVQHOEpW2NQCKCWVw44lTp+4LppOdIUqtGKujB55mPisNpir9wjCqTVn7tXRKF
         8j6g==
X-Gm-Message-State: AB4q+uGTaahkvBR41tC+h80W4c4yjlWAhZFCmhSJyGbGLd8jwludnvo9
	dLjFPfFeKas9TYINY+WSIWw4b46D7PtHbFtHMj6CDBX8EDpWZM7YhaNZyoI/NabSeztoAg99
X-Gm-Gg: AZFdTZd9jlaa01j32rj1fWPBy4dGIZE9YeCMa2ElWmRWcXEVGxODFbm9BMnT0cBMiQq
	NASTLzIUtQv5ablJU53Us2/0Sdb3BLRy+/8HU1F2Ap8aUQjSkEStuBCRGOY/E2UQKfJYQBXRpVE
	Lhh6SQnHAJWYkRFUTmVR+0sQUir4SHW2pDx0EIx03Tl6OZ9J0lowX8GFL40BQa2f3VzuRc3Ue9p
	Bm/+gDeBh1fSi2CVdKYC00D98AAvcuoqSb9kJiRClrRQIvtV2woyT6sb55WQIgPgojfpRj+CfET
	pf2msDuL2jGxeWnSCGQy22+BnluNuzgj3z6vKi+l/Gl9urN+6XNEW5qRmBpNQEt72tocR/i8X3U
	WLW+GUo2dBZ+hOAAQGS9RedivRXqSeK2jCca2YiJezC7EDw6ui8zi+acl8K+XoGVXX1ZAPZaJfl
	Kr/+YIVpww5x9xjPkMTbcnF1mPclV51ccY4exG5ISKwRXH8D3/u8Ue0Eesb6tSuouKj3NZKDJhn
	iUtZoE6BcZaO0dSDBEOQ3pJulRQxHd3PRxFADwk7hZetG8/v7WHyGmT1RYYp+mQxNw75/H3hF21
	NPlQqYelqJt6XjBIVmNqKJa1OlvNsIIMHqBZKx4kBHfxhNVDBv+9x4UMkcynSff4VaxoDX6suFG
	wQWXqUAYtzP9ZBWPIoaHtRPe65lN5UOnE5YrpdDWX+0jVK7ZwiL9Lo/2q1DNV3urGwR4JZ3lRYT
	rCAE1A8zcvEr5/sNsVvdU35TLWlUdnrIvliUgsvHE4Fv8XjfgjIrrXzPcDo2xNkmUd2qSpA7woX
	Gwr2oCiGqOYgdoeBJPZN39qyfmaHi0Y4eMIU9igZM45grx6BqRnk6PYYEwahLA34S62efeVeiuo
	4fds8mkcvM220xF/KpR7SOruyQ==
X-Received: by 2002:a05:7300:8c2c:b0:38a:44df:5d21 with SMTP id 5a478bee46e88-38b27905219mr2987500eec.25.1797952034102;
        Tue, 22 Dec 2026 07:07:14 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm42883400eec.24.2026.12.22.07.07.13
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:07:13 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 4/4] smarty: Upgrade 5.9.1 -> 5.9.5
Date: Tue, 22 Dec 2026 07:07:08 -0800
Message-ID: <20261222150708.1731033-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222150708.1731033-1-khem.raj@oss.qualcomm.com>
References: <20261222150708.1731033-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 15:07:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134861
Content-Type: text/plain; charset="utf-8"

5.9.2 fixes misleading {capture} error messages and the raw modifier
disabling auto-escaping outside its value. 5.9.3 to 5.9.5 are security
releases:
- GHSA-4qj8-vmh5-pr46: cache poisoning to RCE via {nocache} marker
  injection
- GHSA-2475-g8g6-26jq: PHP tag neutralization bypass via {strip} chunk
  splitting
- GHSA-9cmp-frq8-fff8: PHP code injection via a $smarty.const[...] index

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-support/smarty/{smarty_5.9.1.bb => smarty_5.9.5.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/smarty/{smarty_5.9.1.bb => smarty_5.9.5.bb} (95%)

diff --git a/meta-oe/recipes-support/smarty/smarty_5.9.1.bb b/meta-oe/recipes-support/smarty/smarty_5.9.5.bb
similarity index 95%
rename from meta-oe/recipes-support/smarty/smarty_5.9.1.bb
rename to meta-oe/recipes-support/smarty/smarty_5.9.5.bb
index 44aef44942..f6140fad16 100644
--- a/meta-oe/recipes-support/smarty/smarty_5.9.1.bb
+++ b/meta-oe/recipes-support/smarty/smarty_5.9.5.bb
@@ -12,7 +12,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=2c0f216b2120ffc367e20f2b56df51b3"
 
 SRC_URI = "git://github.com/smarty-php/smarty.git;protocol=https;branch=master;tag=v${PV}"
 
-SRCREV = "0bf498be1fa80e71de6c0ad4cfb4b724e59ad21e"
+SRCREV = "9ec3f10379582ca3623859c64f99ff978a49fa96"
 
 
 INHIBIT_DEFAULT_DEPS = True
