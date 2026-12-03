Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11889.1796296733916059855
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:18:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=GBtdVNzz;
 spf=pass (domain: gmail.com, ip: 209.85.215.171, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso7331175a12.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:18:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296733; x=1796901533; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HAKPVHDJ9PRLHCRaZZtSfKaRnlrxVnwAOsMT50gQZig=;
        b=GBtdVNzzGR5Jx/q4TcKt0DJzQuNuFB86mhKfSn7k1sA19N12OX869ISj6V+Az51czf
         xiNnigc5TXEV5rhSuZP1bhseH/UcQA+TsIWwy0PY1ZmyvQ7Q0SP2ory0VloMZycUVff3
         Go92mBKzvku45YCTR1EqOg2hgs/aQ4Ougaw6nvtwZyyJzaTlAC0QT0oXxHs/DChJfAND
         VCVDlB0pWk7ZLc6+UpstJ23nYdyKvzMtA3Bj3exbUZamq/rKOpb8nJHvwVS3m4SKe6Ts
         tTJJVYMT6JJo4TyRx113HLC4OsnavmFR1TE2YilMHjTcri2lhrxbOrQcxHkapXSX91dL
         Zy4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296733; x=1796901533;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HAKPVHDJ9PRLHCRaZZtSfKaRnlrxVnwAOsMT50gQZig=;
        b=cMyrxDV4uBlvPJx4YIsqO2rmsNWYu4GegtCdpqjMPdb4twc0od7pYLDT6O72VbFgUn
         aUYSsi2JT7lQsitqXnxWlRl0KxpdSMBarmdCH9jHBHi/SETRO/t8+vD8143M9N8hChTP
         9X9NuJRSATR3+G+e5YVhwWXhjx+nTvX0w6265znc5tZgrvK9F4K3JnbuKbh5j77VdvLn
         XI9FAQeG+/OZHJ204ov1pxrX63jtiWB33NpFCXHNybaYbZoPBlUKWnFijM/My4N2e+l1
         IU4cIwsONt8wLivaX9Jg/SSydHPpz9HVehB5fZDub9KvRVKypowJC7wrtnSTD6c178jF
         CDuw==
X-Gm-Message-State: APuU4Z9FrIyZn+djkr5n7qUhUmImCGOW73JzYyO3TeBUBPofFJPx+hzg
	EYwRFmBBANKn2do/+UGTU9fnwKzFxwJdt0MydtjsWt8LTPNu9RM0nJdQH1Qf+/mW
X-Gm-Gg: AZFdTZfIYSkStebqTArnzEPA27WyuJKVQ8a+2Zk6sWeSSOGmpouuNQ3fL4FufgGrzMj
	ijbDBqa9vTP1wlgrmvMDYGnqq1TE8IbVoyha9ZACDjS8PL5xNQI2crDjfd3rH8drGz3Y3eeqQIF
	MRpJQ9ziUPQKWDAOuxf+JpRSIY7oGaeqJEgvNS30R+i4jj/53/Do2hun8lcsuP3hsagxEn440aG
	FZp9i8AmHv4xinaDotRuBRl9Ctb7aOZyOeHJGHdNd2baqeIUh0V8DdA/4Xj2vn4mLLa4VskyaB+
	aAu08prI5i640hb+5QzaUHYG8nYhZ3OsNADJ0xYPUP8b1XgfJ0Hvs7iPykij+sAaNvKMTvEgiDl
	gbVNxmVGFuMK/uzIrxZSQ3ChdyfqLUa1dxe5Xe/AAkpr/CS7yeJs758oh1GgD3IddCJaixgYTWc
	E0jT/EXWWJqWUFTb1ieTHBlE80Pvkj9sbIy23YvB/iEuKPyw+gnKtEG5C7C3QgLqowRryZYUUZr
	glXr0VO7MBD7R1aM91/1kX9MaRzYkUFUAzrsSufdu6y9RhEjaXCaOKTW9lqCWpyC26SshO8cXPj
	95C8rNRC9zPdvcvcI6pWquY8+8bSx3Xanq7vVVCO0V26vCohI/xClXjaqM6DqhTzs5d1KN3L5/L
	MoSe25tV8W1TySufcWC+KpQ==
X-Received: by 2002:a17:90b:388c:b0:3b4:1877:8d35 with SMTP id 98e67ed59e1d1-3b41c975320mr44941852a91.52.1796296733296;
        Thu, 03 Dec 2026 03:18:53 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.18.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:18:53 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 86/95] multipath-tools: upgrade 0.12.2 -> 0.12.4
Date: Fri,  4 Dec 2026 00:13:57 +1300
Message-ID: <20261203111406.4182597-86-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:19:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133976
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://github.com/opensvc/multipath-tools/releases/tag/0.12.3
https://github.com/opensvc/multipath-tools/releases/tag/0.12.4

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../{multipath-tools_0.12.2.bb => multipath-tools_0.12.4.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/multipath-tools/{multipath-tools_0.12.2.bb => multipath-tools_0.12.4.bb} (98%)

diff --git a/meta-oe/recipes-support/multipath-tools/multipath-tools_0.12.2.bb b/meta-oe/recipes-support/multipath-tools/multipath-tools_0.12.4.bb
similarity index 98%
rename from meta-oe/recipes-support/multipath-tools/multipath-tools_0.12.2.bb
rename to meta-oe/recipes-support/multipath-tools/multipath-tools_0.12.4.bb
index 0c572d1bd3..f24e6ae168 100644
--- a/meta-oe/recipes-support/multipath-tools/multipath-tools_0.12.2.bb
+++ b/meta-oe/recipes-support/multipath-tools/multipath-tools_0.12.4.bb
@@ -49,7 +49,7 @@ SRC_URI = "git://github.com/opensvc/multipath-tools.git;protocol=https;branch=st
 
 LIC_FILES_CHKSUM = "file://COPYING;md5=9ec28527f3d544b51ceb0e1907d0bf3f"
 
-SRCREV = "5bd1163d187520b958d78b85c7b239561dc86192"
+SRCREV = "5f12da71e8406033beec04980d76c141203697f0"
 
 
 inherit systemd pkgconfig
