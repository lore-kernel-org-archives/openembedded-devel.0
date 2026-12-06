Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3511.1796537450806405573
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 05 Dec 2026 22:10:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=MU2RR//e;
 spf=pass (domain: gmail.com, ip: 209.85.216.47, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso1136511a91.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 22:10:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796537450; x=1797142250; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WXD6SflFw02oqZJ5Q23vIjbH2kygIkCpHmU0LRzFN6k=;
        b=MU2RR//eLo01PLyDaRDRCgGBftVgEHZcVe1/pWb+F27RA8NYz1pIdz0F6FnXhqtSou
         pvEmBiAOzcPGn/tajTuW6ZGfkX+satHkNkRFX8QJYfqvsxfXCdNIszxAEOnCvuCN1GJB
         TDots7qWBSottDuzMlDt5ccU0rN4kHY3GhDvum/jJkgITFmInpTAOtq3aZgcBbgnahXQ
         rqc/JSJEaFgBn1vPuGXomuaXOYoMv1yuR8U5YB+Jf+PxlkJNEW7YR6+mcSK4PhdP1M6i
         bLrwOn059zcx0fMfTxjlf4afFdN+mSqe45NYpLNRNjByT5vgQ48lKL+GiTvm8XVpPNoO
         PFHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796537450; x=1797142250;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WXD6SflFw02oqZJ5Q23vIjbH2kygIkCpHmU0LRzFN6k=;
        b=c2soFRT6mv+vSy2p65lyUYkxTSXKeXvEh9v3ZVeu/XNbDug3XcqjchNinPJaiPvCul
         4EeLzK7lp9TZjA+GTvWeRmr0Mc4z+yn2DJ7O8ToIebi93iN4/Hju2yFVkdByXoAz7nRM
         GJriLU95A7dVIzGCUdCAVufnhn2nTbivtNuNnZndMwQQisTBvZ889BRYESWSFMDWIZZ/
         oN/3KIjAm7EJSnINrPdXoO8fNm5LYqvUnYqurGxDf4BwQnBdGwQRWyrF5GQK30q3F5+E
         KekTrDH5oVXcLqOq8YsNOacgGba98FrR0LD+fS1raI3rN/XobcSITzDNnAYwlzew675n
         o0kQ==
X-Gm-Message-State: AB4q+uG3M7CX4KpgOeNOH6qcCGrF9TUa9fCNj4LY7NXjGwfDipJ8crzP
	5TEvxDhAdeoE2cfVVuNumbWH3HTbTqI3vlSuwpEHwpyKyUwWFnFW/6ynEViB2A==
X-Gm-Gg: AZFdTZe+/MjohUgb6W77C2H6HJrJ+GpxrVak0s3oZP9mYi1O5sW4BgAY7SF5kNU3pNz
	ZaKkj6x2Cq8atziV74uIOt/FinH0bulOBkX3oGeacdQ+56CTjx1NJm8eHuo5nC7U0i0b+lAv75V
	mMOe0UXxlzntzfsCc8wui3nuFfuIt0dHzs+jA4JguEnT5cNeBGANM3+6JMaMKjBlmdCY7i6KPwQ
	dNARK+zrELn9C3cZT4ZV9zRPUGzIVDoLjXJpZGGh+t9q2VsPZYMtBKC0uzj9u0Bo1R8lA7O1mxc
	yHGCLTY2hoqWAr7WibHRQ9cxU6ValWxJ2Z+3Bk6wyiVJ2xBGXPvKjY1Ew6rCALKjEQpjYC9m1cR
	/EmxhLV+1KCjuvoVee2qSaSXgWjD7E1rUr0gTNMG890RxOr4g3LwXDX7uT1UuY4gGt05HRuSYIT
	8BE9n8jGHhpCrPo/Lmhu9GWeswHJuBZ4YNR5mgHfojTpfz/TcEQX4W77ndSXq0n8N33MCf84Jz9
	/Z5VPs6V0D9LsJl/SdOgDrEDRhz433sP1XPnEZUSGGGaoXh3deSnC+/F7hW3qZu/DmUKdXIrVLL
	cy3FAL940tPxVXI/Zo1oPVWRpxv8eudya4WlB3tNOEosr2vqgIRfM4zjRSmoRqeoERW6bCq7peL
	LEAVxxsyu
X-Received: by 2002:a17:90a:ec90:b0:3b5:1840:8e4 with SMTP id 98e67ed59e1d1-3b5e05d6715mr5435923a91.14.1796537450148;
        Sat, 05 Dec 2026 22:10:50 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f0101fcsm4117685b3a.1.2026.12.05.22.10.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 22:10:49 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH 3/3] ptest-pgxs.bbclass: treat an empty exit status as a failure
Date: Sun,  6 Dec 2026 06:10:45 +0000
Message-ID: <20261206061045.7-4-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206061045.7-1-bbnpreetsingh@gmail.com>
References: <20261206061045.7-1-bbnpreetsingh@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 06:10:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134143
Content-Type: text/plain; charset="utf-8"

When the tests fill /tmp, the file holding the exit status is left
empty and run-ptest stops with "sh: bad number", without a FAIL line
or the log.

Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
 meta-oe/classes/ptest-pgxs.bbclass | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/meta-oe/classes/ptest-pgxs.bbclass b/meta-oe/classes/ptest-pgxs.bbclass
index 70d9b80a87..a5013111bc 100644
--- a/meta-oe/classes/ptest-pgxs.bbclass
+++ b/meta-oe/classes/ptest-pgxs.bbclass
@@ -106,7 +106,8 @@ LOG="$WORK/pg_regress.log"
     tee "$LOG" |
     sed -n -e 's/^ok [0-9]* *[-+] *\([^ ]*\).*/PASS: \1/p' \
            -e 's/^not ok [0-9]* *[-+] *\([^ ]*\).*/FAIL: \1/p'
-RC=$(cat "$WORK/rc" 2>/dev/null || echo 2)
+RC=$(cat "$WORK/rc" 2>/dev/null)
+[ -n "$RC" ] || RC=2
 
 if [ "$RC" -ne 0 ]; then
     if [ "$RC" -ne 1 ] || ! grep -q '^\(not \)\{0,1\}ok [0-9]' "$LOG"; then
-- 
2.43.0

