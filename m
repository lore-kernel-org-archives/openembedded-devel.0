Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.47394.1797848279921966026
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 02:18:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=xAPXI6/z;
 spf=pass (domain: gmail.com, ip: 209.85.215.180, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce3fbd1c7a1so1759381a12.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 02:17:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848279; x=1798453079; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QCVsY2mpxkUm1EpoDf27G8ORD0CxFMukygtP8+ptsVQ=;
        b=xAPXI6/zILupzdVDFH77XI6Q0lMc5OPEpypZ7ASKC5+c8y1WIeq5R0xxosLQM2BHED
         w+T6ufk9VkZNNPP1Lk0PSQxR0QsliTTEXjIPvgmZ4uEWSr/dCae2Wv27TnSO7/Js/LGx
         7nx6b7Jw4NWsd2q4lwLSp69tc1FMhrL1ErOVd/a+4P0gutfkCyCaaNP7J0kxNDXYZdYF
         FJAXVAYEy7QzXOJ5kApPeKuIR0QcQ4eLM0FQatER8hZwohe3hf8BSWV0YpyNbZjT0yXV
         BBq6FBNMZt5hIMaYqDQesP0Iyigboxc9XCel0S28yO1WH8/RrTrI3CWGephfnRPjtmZb
         m9yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848279; x=1798453079;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QCVsY2mpxkUm1EpoDf27G8ORD0CxFMukygtP8+ptsVQ=;
        b=u7wb0wyZWkNeyzSgzREJZzLEZEWnHWJHoKUjoV2peubZ15NPMDOVap4oHPBg+kMrqG
         zbHWgZratfFtgK20jhGFA5qCxRKst+u4JSwr2u5aJa+a/OwnewATKlUCIFJ1BBTHVrYk
         FZ7Juvzsv1K6VTi5iOvZ5tJ0c4TpooE1rONoKWaXOtXk2O4ovdFNJhAZplR0zvKZJUq+
         NpiXUTV/jXvoI99GbFf/396iUy2/kHsU5BpTzMaQgTDmLUJMo9sDFSEs+AT/Wz3K0KQH
         9oc9bFg8dzt985/wwIdLUQZwgrBMy4vAsw1IG0NLn4oj0ULbIHtIA4JuEaVnNJkG6CiF
         WO9A==
X-Gm-Message-State: AB4q+uGM3TQp9FZPJfSd5T+J+9Wh4kPnw/RN1vuBG278ch5FEb010apc
	Vu2OMQ4uxgfYIlqPyROpiAln4DKIMc9mut3BePzh1iQ8WQX9c5hZgS5DQh4BtQ==
X-Gm-Gg: AZFdTZcDWnAYnoshRmQkzWee9uPmQe0+5HY3oZETmCl0r62NFDWwii304LQ3tcNvJK2
	2gHMhUokuHEBOmPS7ceuPdSzHKKPP0Vdy1sv/4pMoPBos2kI+3vLh18J8helUHoVoTf0OOiI+zE
	cXfbBQpuI+mpy7JamAeIvuf6X9/VzZzrouES300V2StBjy0Ghib+yvidcvdm639ojy/XtBsbMO3
	9m1Q3cdRQedJvhvllzmnK3im+iVgUBrRT2o7+2Z56Aal48Nt+0CIXLKSwSgAZ/KBl2ziFY4waxL
	+f/9dl9uhXqekDNHbJYX6tCoplxX0Nor07z3a1j15Ou7rt4fNfH6sVJiOZpK9cJeLcnDwgWvgfi
	tSr7ZR/6F0h4vBmRkaGKJZTXf2705Oc/nFNacXugNfnmTHFMRk2ltjykk0KADDEc35PoKb908AE
	o+Zpc5F5RSO5ifKMjiZT48BQsTtSQmMclhjirtFbj180JzMNQ5JpQrPD7eZSDJBZbW4D5WRlhLO
	VQS1kdJKCeA/FG1WeuOS/v/9lF3Yveo7a1jdS9jG/x6YGvLDgU5bXXxWB1GSz59x5TVsA9k044I
	3Kox1wGiwH/rt7pEYwYCajwVtO1xp3QAp0K2Evof17BKpyo0sU2BWHEEpYqnnU1jWFcozbHnkVT
	ivJDilda0LJG7cUXlgUJ1ZAsMYwGbvDpS+Z8oV6dhvWnk
X-Received: by 2002:a05:6a21:6116:b0:42e:1cc0:4533 with SMTP id adf61e73a8af0-42e1cc0487cmr3116549637.24.1797848279286;
        Mon, 21 Dec 2026 02:17:59 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm5374566a12.11.2026.12.21.02.17.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:17:58 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-networking][blacksail][PATCH 6/25] unbound: Upgrade 1.26.2 -> 1.26.3
Date: Mon, 21 Dec 2026 23:17:16 +1300
Message-ID: <20261221101736.2032361-6-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
References: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 10:18:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134737
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Security release, fixes CVE-2026-129515, CVE-2026-129554, CVE-2026-131913,
CVE-2026-133557, CVE-2026-133569, CVE-2026-133572, CVE-2026-134904,
CVE-2026-134909, CVE-2026-134912, CVE-2026-134918 and CVE-2026-137154.

- crash on an empty CNAME RRset on ANY and RRSIG queries
- heap use-after-free when a stream transport client query is jostled out
- possible code execution in the DNS-over-QUIC ack callback and when jostling
  a DNS-over-QUIC stream
- uninitialized heap leak on the DNSCrypt cleartext error path
- crash with fast_reload, respip and tags; TCP outbound race

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 8ed21b82157d6e58d041300ae2b935fa4441fa70)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../unbound/{unbound_1.26.2.bb => unbound_1.26.3.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-support/unbound/{unbound_1.26.2.bb => unbound_1.26.3.bb} (98%)

diff --git a/meta-networking/recipes-support/unbound/unbound_1.26.2.bb b/meta-networking/recipes-support/unbound/unbound_1.26.3.bb
similarity index 98%
rename from meta-networking/recipes-support/unbound/unbound_1.26.2.bb
rename to meta-networking/recipes-support/unbound/unbound_1.26.3.bb
index 8894a59d07..969499550d 100644
--- a/meta-networking/recipes-support/unbound/unbound_1.26.2.bb
+++ b/meta-networking/recipes-support/unbound/unbound_1.26.3.bb
@@ -14,7 +14,7 @@ SRC_URI = "git://github.com/NLnetLabs/unbound.git;protocol=https;branch=master;t
            file://run-ptest \
            "
 
-SRCREV = "f0cd7067d950921427c91ade4ecf060e944f88eb"
+SRCREV = "23ce5c3b5d2e28160abe81a5cb9cc2741ca4f5f6"
 
 inherit autotools pkgconfig systemd update-rc.d ptest
 
