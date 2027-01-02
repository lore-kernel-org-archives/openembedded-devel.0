Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12276.1798908051523468760
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 02 Jan 2027 08:40:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=AoS4o8hp;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38431138772so11107723eec.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 08:40:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798908051; x=1799512851; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7B5OcP2WiSufF90yMakQWNsyzrjmypDRXSzQnQfflrI=;
        b=AoS4o8hpgGX9vrVXelrLZqSJBhyTVNd5diveo8A9pp2cETA60cw2KMzOk1n4vfPiEj
         DoYstQCi1UYQA19wODK6ydEiXflVCbSfmcBmWyBdMdPbQorkM//WkQ/5hO7rMz8qJ25+
         UurtiS3SJ9HpgzH30PLgFw4Z2ffPPmEzGsSsHJk9q9DzvYgRv9yU7zDkxF1qsBt5HiEQ
         OX+f9oc0PLtDiKdrBMymOSz+9Frv1muZw7q6WM7gPy7Csdyixrec40011BL5Ne5jSSfC
         Ds2oD1jq0IUkCeSgeflXb1pNDNeLA85OuvrDgLY232P4kX1IPN4QUqlykZW1BoEtkM4M
         8uOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798908051; x=1799512851;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7B5OcP2WiSufF90yMakQWNsyzrjmypDRXSzQnQfflrI=;
        b=bBRguz2qzFOkQYKTtSONqJ+BzTu2yAfbQo55PoDDJovd9RdL1gF5HoBNOxp/OlL1gO
         E0d6yXuHqZBck/dSa8xthniBfpccT+P+/a1djivN4lPcsZ8gUL+64ONeOYZyhCoRGOZU
         hZaBG8mL7SGFVw33wIkDgJ88Wr7qu7wspHimqWI5rO6dctORPLB1jXpWNlsfmJ3y5ec/
         WzIHMhwrs7VgxNHRZkRIqQ8oCi/g7wqo6huVicxKjClT0umxZ0Uf+bZwkMZc+cHqaT0c
         Cc1Pn+0lK2l0dQkLxPPwAUeM0ol+TsrqqH90e1Qkr/YJW4SDUIRvkZ/RDNKefJ51W8v1
         8oKw==
X-Gm-Message-State: AB4q+uHgKYe3SGTgI9OjC9fQlcWQQAk79Wyh9CqB/59+gSFBQUo+/l7E
	9p0UM8rHrX3IE9Sd3W+pyj89M4y7eC7c+JqqmFStk1HRx4hxXPjPgATNm6zYoleNDGg=
X-Gm-Gg: AZFdTZdJHCnPkXLbCnG0no9QjeDaGSwPW7wXSAIoQKAnbsOupVV7wS6qSzg3clWU4iH
	wINPWaSI0WJDmGTHow6AohlUsjbPVIEjM99VeHn4KhTeZ933UvXvrxg/AK5gdX/eyYLg53Fip7c
	UQ4HVowdvxn4PpXftHrIY8bd1Z/zeqhvGxd1YrBfjq+MwAW2H+/xSmBjzm6tnYQm2yZmMgY+IDw
	tY3tKO9kGZmtQDydDcLu4fk+ReCWwMCBbmqGDZoszpS4fZwNo52betNxeHa74A73DlkopVADooj
	LCVM/HZNjnKUtC4BGaA4Xjh27pss/P2rbBJ5SqDP7tRKnxLBLkePvvnCmGXJZMsltHqZqo+EaCd
	9w8Uqx9RlUH3KyEma6jLWY44nYj5X7+wqYnV3IAHBH5/qJzyTaUcLJQ94WYBvHK/S3yFOl1vNMa
	2+TWsa1rOVqIsmIf1qJppDOgNQvndrkRKIJ/SsbnhxuJjVx0Alg8cwU511gPzz9sDlA34leB03+
	iJDdm7zcpTdj1CVI+i7xzQWv2OQxZ0aWfVeh0ZJ2lOqyYX7ltKxSIRImmr20wwoPFRddQ2iUuM8
	8XigMnimDWWkh9SW4ZNmBOJ1YHTRn15Oz+fCg/lnIfTn7AMxzdlR/hBQ9p417eFdNaQaPaldIWq
	wAv/PKlBnDTytuDSwgVEj+61uQMyzzzFIhtbJ+F30M/yEB0XBSlB3VUjMsvhq/dvqXQATJFpCZJ
	gWqXX8C004DhaekIeUlsEDLja5u1yiJ1TMwzOEcNqXBflMXfrVO0rU+JWCyJYgoqq99supc/yWG
	NYg3ctkyk/w+NlkZSB1gHLlE3UImdqZUYIrpTVV9FrenlyBjhzFsu03hDoE2obxNtvax0EVaj+r
	1DOnWXBeNRTO0NEAKfT74e2aXA==
X-Received: by 2002:a05:7300:fd13:b0:382:c1cf:163b with SMTP id 5a478bee46e88-38b27a91a5cmr54930138eec.32.1798908050794;
        Sat, 02 Jan 2027 08:40:50 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm110895340eec.11.2027.01.02.08.40.49
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 08:40:50 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][PATCH 2/2] ot-daemon: Upgrade 2026.12.0 -> 2027.01.0
Date: Sat,  2 Jan 2027 08:40:46 -0800
Message-ID: <20270102164046.3684345-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102164046.3684345-1-khem.raj@oss.qualcomm.com>
References: <20270102164046.3684345-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 16:40:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135262
Content-Type: text/plain; charset="utf-8"

- C++17 is the default language standard.
- DNS client: check the source, destination and question of responses.
- SNTP client: check the source of responses, randomize the timestamp.
- UDP: pick ephemeral ports at random.
- Border routing: ignore invalid and overlapping route prefixes.
- Messages: fix an integer overflow when resizing or prepending.
- CoAP: fix a leak in block-wise responses.
- MeshCoP: admit DTLS sessions only after the cookie was verified.

Mbed TLS did not change.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{ot-daemon_2026.12.0.bb => ot-daemon_2027.01.0.bb}          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-connectivity/openthread/{ot-daemon_2026.12.0.bb => ot-daemon_2027.01.0.bb} (96%)

diff --git a/meta-networking/recipes-connectivity/openthread/ot-daemon_2026.12.0.bb b/meta-networking/recipes-connectivity/openthread/ot-daemon_2027.01.0.bb
similarity index 96%
rename from meta-networking/recipes-connectivity/openthread/ot-daemon_2026.12.0.bb
rename to meta-networking/recipes-connectivity/openthread/ot-daemon_2027.01.0.bb
index ddb6c681d6..2862d4bd44 100644
--- a/meta-networking/recipes-connectivity/openthread/ot-daemon_2026.12.0.bb
+++ b/meta-networking/recipes-connectivity/openthread/ot-daemon_2027.01.0.bb
@@ -15,7 +15,7 @@ SRC_URI = "git://github.com/openthread/openthread.git;protocol=https;branch=main
            "
 
 # Submodules (recursively) listed in .gitmodules, at the revisions v${PV} pins
-SRCREV_openthread = "bc967cb5ef3f9a5cc880d2327b1c7a222768bb99"
+SRCREV_openthread = "0946f1b0894ddb52a22082da6d5f89eef50e32ec"
 # v3.6.8
 SRCREV_mbedtls = "82e69999f91126589a28b70dd75b69fbcabe2711"
 SRCREV_mbedtlsfw = "ced31491c5ec907a6be533512f19dc1779230ac1"
