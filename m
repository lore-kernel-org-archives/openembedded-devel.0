Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34390.1798721619276143685
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 04:53:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=E+MEW8lG;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a2a394335so10708177eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 04:53:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721619; x=1799326419; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=61fsbixRzCHncZc8VyNhPmW1+ZNVFMWAsiHyi5ibWMs=;
        b=E+MEW8lGyHEj+NF8J+Mh7RU6VB0iLoIaA37waQWuZtpeqlZ5x4LlrV0oHX4dCDHT6/
         Rka/Qax/lLTqeq6FkBA1GYiCu+dRgZizyGjlcYyJHolsWCIyWKgbjYLBt8lhxJlcppXO
         BLc2TZw/6d9asd319S3QlCn6D7G7V1uoBfbzBhHd/R9gn9vxuGDvcuah4Nzy3jjHHPYD
         fjX55eoP09r1t1pmwOjhXtI7ns6YRF37Ika9Bx9p3MsWHebmSEYfrMRu8MvYMmHL9zAN
         wflaQvM7Q6YlTEFj2WSaWHyuoMYC0nLlm7O/cZ5MxGtzzdUKBHHiyEPM33plLIapnu9i
         fXUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721619; x=1799326419;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=61fsbixRzCHncZc8VyNhPmW1+ZNVFMWAsiHyi5ibWMs=;
        b=uUAB/EBNZhTxlxLxF7b/nicmHNUCoyCjvdlB9bKmz+szODYHxi/9SEEpCeThWvUDQf
         YJvah4IElo7jeE9HnuOY7VFtQewvGTtiq80tx2uggcgv9aIKpKAQqbDaq6ECELCjk7Xf
         LAmWSXwRbO0CEPHhHrLoSOY1QybrXjFWeUZ35IJz5gwMV/qMAQB0wydElNgTprYsY9nH
         TKeHU7ZJj/BpopYuSW8YpncJp3EBMeMD7+9T4xSCuMLX5+CHoqAG9QvTp3jl3WdcQL6s
         gtI1aBr0Sjiri31TnJb5kx9kBkVEng8Em6ajTW7pYshueZiOUF6MBgd7nYCFkEMtAYsJ
         5U3g==
X-Gm-Message-State: AB4q+uF5up5eiOGiluX81umCPphlR7hYyrakcCXlB8hvOB5wRoNoTBgp
	HfnAXRrlJEGj0qzflID1EHifAuJJfMnAQfZQfJOsN8CBJFJ4CAmY4twC0bH5C3YLiww=
X-Gm-Gg: AZFdTZe6nmnop9NYH8K4EJRBDz8h8EG63diwIt+1oAeEGWIZLrA7D5vLIaTIjf+h9MW
	MAJSjmQILPYwSXkvTVbw+yQktcp3YURHLLtk9pGZ6tBmY5eSLpksGkhp/GNtz1WK/pe2mkWzWgh
	hML5imbT/zWi2W1PmabMBb5g2N00k8ENRtXJXLQdjrz5y98KNCq6BgS1G4PkcBQMZMVBzYvqeHa
	tgrg1NhcW8Pi4Cx9JMoh1E6t3cfpSJ6OccMARjjkOm85AGCCJlQeEsVizKbb1OYZ747lWhApv3K
	Z8FsHNgrW6V5ptGgZc2ssW4eYw3921M6BYZXC6H1HIeXINoB60WZesb/xE+lzFIQ5fZmQ8jMDnG
	/mEgqjZn36UAqZoZcu3tBt0iVzqyCFvlrT8GPGRDhUlem/Uk3OxOPlo5gB5vKPerl6YOR6BqHz/
	3/EXm68I5j9w7jcvRiR7iOsG74Jwu6/XQycdbIWTguu3qITs/t5jxATNUtF16fjVq3/x/hxNk/T
	qjZUQzr0f0Tzb0RiKyguX3jk8jCm4u/LF8d5f+rOxWokJqhCr9D04+eKP+GuiMreyOxriPbaQW/
	7TutWZSBwJRhgyV9n+c/xLgwYSNZfpYKoD1lYLYAJ6eKMpaLXomxMIf4ks5Rg7mpdm9kfrbQZp7
	ANgNGBlfZKwJKVft0h4/z/QkuynbR14KNaw/KUFYTkMepec0dn6TUZcWzSTQ+AqCDrd40leJZCZ
	+9XfUFKW4YSzPIQunHeGWbAIinoi8P5QYomJgSIDOqpQx6i2BQ1b613HJIv5G3UhhVAJLw39qaC
	amhC/F02bxOkRhc4xiNizkGBUlmNReJYwCCLgzuJuGwcbQvI6ANS/HZGvJvQWDcUmYHHvci+pFu
	8WE945YpvRXOyoe13TAdxkZRaw==
X-Received: by 2002:a05:7300:504:b0:379:f7aa:1013 with SMTP id 5a478bee46e88-38b182a901cmr44459838eec.15.1798721618595;
        Thu, 31 Dec 2026 04:53:38 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm65395548eec.14.2026.12.31.04.53.37
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:53:38 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 01/13] python3-anyio: Upgrade 4.16.0 -> 4.17.0
Date: Thu, 31 Dec 2026 04:53:24 -0800
Message-ID: <20261231125336.167904-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231125336.167904-1-khem.raj@oss.qualcomm.com>
References: <20261231125336.167904-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 12:53:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135222
Content-Type: text/plain; charset="utf-8"

Notable changes:

- Fixes a race in creating a UNIX socket with local_mode, which let an
  attacker change the mode of any file with a symlink
  (GHSA-rj4j-hmqp-rh3q).
- asyncio worker threads are shared between event loops, and are daemonic,
  so abandoned ones no longer block the interpreter shutdown.
- New EventLoopToken.try_run_sync_soon().
- Fixes to_thread.run_sync() on cancellation, lru_cache() and send_fds().
- Python 3.10 is no longer supported.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-anyio_4.16.0.bb => python3-anyio_4.17.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-anyio_4.16.0.bb => python3-anyio_4.17.0.bb} (89%)

diff --git a/meta-python/recipes-devtools/python/python3-anyio_4.16.0.bb b/meta-python/recipes-devtools/python/python3-anyio_4.17.0.bb
similarity index 89%
rename from meta-python/recipes-devtools/python/python3-anyio_4.16.0.bb
rename to meta-python/recipes-devtools/python/python3-anyio_4.17.0.bb
index 4d09c1ca78..30a9873904 100644
--- a/meta-python/recipes-devtools/python/python3-anyio_4.16.0.bb
+++ b/meta-python/recipes-devtools/python/python3-anyio_4.17.0.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=c0a769411d2af7894099e8ff75058c9f"
 
 inherit pypi python_setuptools_build_meta
 
-SRC_URI[sha256sum] = "59bb03251907983d1603d27c3087ddb1e93299ea2163adcdba37899a4fb12ffb"
+SRC_URI[sha256sum] = "2515199c94f945303809de7ec0437b677bee5d6e3900542e3b2d3c437aa39a87"
 
 DEPENDS += " \
 	python3-setuptools-scm-native \
