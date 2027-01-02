Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12280.1798908057381460759
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 02 Jan 2027 08:40:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=zudKCj/y;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38adbe81e8dso11140787eec.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 08:40:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798908057; x=1799512857; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6LtTIxno8KdLHdu1G7eSKjaAmi5ea2CfiNOiSlvRIKY=;
        b=zudKCj/yCy+sFOL43c4hIuwRk78hzv0dKi0GPkp+iUXxzpR1JM5vUSvhWG74c4VB2O
         rHOZyaFdIjjbVQwg2HTcWVoUUWX4CEayC5G+bybm6dlvtPhiZFPFjtn3pYfDj7PrRJSY
         /HHBu36SRXA5yobFDBIO+BZmM+HnCaKnDC1yyZbSDiRXcqju5WKFsKiqKYAzpLXoyHSR
         yW5j/8xiW7qt0qpnF9o3ZtQJwBRm1cZkl+rW1tJTc7dQcO3rO8aXdxROFPYA04ovYnd2
         hJYI2S7/kyRLdtxgYSIt4E8clDQF+N++jb9G7yI9SbhGAtPhdkoSy9mgFemdlo8IWWgn
         tZFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798908057; x=1799512857;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6LtTIxno8KdLHdu1G7eSKjaAmi5ea2CfiNOiSlvRIKY=;
        b=Hk3vD7q/pvy4fPJZFc+Md2CJegrgbxAEC7YhPX1osXUvMt25MPGBnb+WuAUhn4FRru
         3ZmXJPX4CZe1LikT2HK2A7zPulm1qadeaah394YGzB7HxBSHL0zH9UjuYdIbtVAYJ+od
         +aservFS8EDs22Ug9noyoXR+UpKC2xhydVlVSeHlVTNgj5hc0pbbVt9rj5+oIwt7mr9R
         X7xVdbMKR1Mh+hak6B9X8W6nLIAM6SF8L3vuaL99XSnWl1eyLuk7h14P/vb+CloW+YWP
         aTHoeJ/BgtGJIsle9PNVwgr0jr/JX+67AEePy7ONpnQQoO4WUotN9vUxRn5hjdNGiW4x
         oZcA==
X-Gm-Message-State: AB4q+uGsIXRAJUO8G0NeUNq+zkAbDh5D6buZKmnugmxu9MqsU6m57Cmd
	YZSyHk5D262Jh+a9j5qhuegDex4Jo0JZYpu8xjyC2Wq2I4OuQhZZ+foCFUwbOOHRxv8=
X-Gm-Gg: AZFdTZejgN23O+u/Ntkj52dQ3H06SDg888psmYnrNIn8pfHPVVUOCaV7SV8PLDe0m6/
	9JTz3SfBTVdL+cdycxQUCHl+xdPowv5J9rsILQsW5LURoJxPuwJSBfklkrL7ODxcK1nhFBEaYYE
	jWtRRJ8eCyFzS7lHsTCsTauBW6LOBEf36kdnOudy0A48fxNRu+c4ztr5tqNFMGgyJdPizF2Fd9v
	hAzl930WEME5xLj1N6Zb9KA5/cMPst9VAQLgiX/OO9wd0qA0dcpzB/80zr1TMj9B0g+0UIks3RT
	B+LfhWiNP+JiS40wWOyoSb3JlaHq0igAvu1aRqCjLMmMwKMe75c4g731hr3N+BFIgVjGNZUYhAF
	p7erxRIbO+AsYplMz9hCPQau3XjbUAX+2fuYfVC0GoAZhM/Egv0ivnommvLJ7ugaBc79WI9HCVF
	9x9wXvIO3zbiNk/tUv7tmj0hx/A0r3jvOxk0OVtiuGNBmLbr+WBwAaFxPtPUnJB8gR4Xl/Hf1Eg
	sgF+ubtRuPpGDs7ORU9z8spTgsQfw2MruUAhvnzwNoPG7qw/QJBRZLgp9lSU6wiGSzoh3cH2hCP
	76gTRm0zie3O3xQ/A+xFaa8TQW5wN+VhgXgvyvPb4WWnE0BodzWAKIq3wbBrhc4trYukLqDK44h
	AgrA1M3l6wbg/8mFzS5U8Z+ZMTUZiNlzJ46uXRG0cmJqjgFWieIoykioqTK1SZTJSjkVTS+DJJX
	sVUjqbUvyMDG6BEluLMeAzWLMrl2SZ98u/9iMusuOhf8egsK1Z2Dt4Y4XA/j9sgiDkgRCRby1ub
	i6+MJpFYwR5G13Byw3qIl/sC+La6Yh/+DZIHq/5lKDkG0JsmQMelxah2JXkKMWcGb7ztAWiGWt/
	JL3RmslkV0I58f4nX7bDVJlhJw==
X-Received: by 2002:a05:7300:434b:b0:386:b745:ac60 with SMTP id 5a478bee46e88-38b27831528mr50565382eec.18.1798908056633;
        Sat, 02 Jan 2027 08:40:56 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm125714029c88.1.2027.01.02.08.40.55
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 08:40:56 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 4/6] libconfuse: Upgrade 3.4 -> 3.5
Date: Sat,  2 Jan 2027 08:40:49 -0800
Message-ID: <20270102164051.3684371-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102164051.3684371-1-khem.raj@oss.qualcomm.com>
References: <20270102164051.3684371-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 16:41:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135267
Content-Type: text/plain; charset="utf-8"

- A file that ends inside a /* comment is a parse error now.
- New CFG_OCTETS() for binary values, CFGF_IGNORE_ERRORS to continue
  after an invalid value and CFGF_NO_MULTILINE to reject newlines in
  quoted strings.
- cfg_parse() and include() of a directory fail with EISDIR instead of
  ending the program.
- Fix a crash with sections named "root", and valid numbers that were
  rejected because of a stale errno.
- cfg_print() escapes $ in strings and quotes in section titles.
- Fix the build with flex 2.6.9 and later.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../libconfuse/{libconfuse_3.4.bb => libconfuse_3.5.bb}         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/libconfuse/{libconfuse_3.4.bb => libconfuse_3.5.bb} (85%)

diff --git a/meta-oe/recipes-support/libconfuse/libconfuse_3.4.bb b/meta-oe/recipes-support/libconfuse/libconfuse_3.5.bb
similarity index 85%
rename from meta-oe/recipes-support/libconfuse/libconfuse_3.4.bb
rename to meta-oe/recipes-support/libconfuse/libconfuse_3.5.bb
index 3d23fde23f..4acf4a3843 100644
--- a/meta-oe/recipes-support/libconfuse/libconfuse_3.4.bb
+++ b/meta-oe/recipes-support/libconfuse/libconfuse_3.5.bb
@@ -3,7 +3,7 @@ LICENSE = "ISC"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=42fa47330d4051cd219f7d99d023de3a"
 
 SRC_URI = "https://github.com/libconfuse/libconfuse/releases/download/v${PV}/confuse-${PV}.tar.gz"
-SRC_URI[sha256sum] = "d98a793f4cafc1b3c18e2509ba54f6cb9ac6291b181bcda152dc987cb78f43ec"
+SRC_URI[sha256sum] = "180f7f09deaee63a24668f99410b0258e5b2eba2398aa1e6c552bdfb5e59ddb5"
 
 UPSTREAM_CHECK_URI = "https://github.com/libconfuse/libconfuse/releases"
 UPSTREAM_CHECK_REGEX = "releases/tag/v(?P<pver>\d+(\.\d+)+)"
