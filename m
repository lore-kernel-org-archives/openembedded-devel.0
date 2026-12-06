Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3466.1796537449734706050
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 05 Dec 2026 22:10:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=E6d6tilV;
 spf=pass (domain: gmail.com, ip: 209.85.210.173, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8d1aec63541so978540b3a.3
        for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 22:10:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796537449; x=1797142249; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zucqf1sn8wRVFDctykirQg4weq/VoIkpIfApvO/IhXo=;
        b=E6d6tilVnAobKs/WuzqgLMJAGZx5TytZLsyN9ukyWdTysv+S7pbZkNgmiaFJvqXC2F
         RtniEt0o44ngN9PkFbhjBdq/unlrBczdLKn0dFGGmLJxq9eL50/mAUaPtfVf8pKGlSOg
         gPz7exXmu1GPO3on5l/QTMrptHeuXLIFl2J9M5VBDGq6gMMggUH+zNoRQ5qxm43//jKC
         0Fg3SoIgUeorbJu/Vk3tyHhqA/I/Kw6+ccwcNU8VYHZZwEADr9XZGQxgUguSsejsLkOD
         gZ31Q+91uGS3g4E/1txOsXDmTdYgm7nv9Z8AGzD65PYDidIsu41HN+QzSIAsLPlAIqH0
         tI+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796537449; x=1797142249;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zucqf1sn8wRVFDctykirQg4weq/VoIkpIfApvO/IhXo=;
        b=BwGOlBRfDEunqYLG0X82/i9b23z360xv7A1v0UXfHbVrUsdtqNCgIidlsP2VLEfZa/
         QdGnXAq6zT/8mBdDfiFqIksqoFyIklVaNlyr6DXr0/vTWibN1anuZvqwU44hPZIVCkoH
         KSL03+0VHul2b/PAoLls4cnj2Kax9RvQery6HqSspHGOCZZ+Ng/TA2XI1lziw2WJqhdz
         sA5XN0J2zfhmtmikMhSHHbAWYQ13w+mYhCoHXjg45ct1JsgRnJtfiUQk99RI/Bzkh2ce
         aKTw12vpvHAoPW2+g3XwE4x2P1YcZ7iqGnqgcBWMaGeKp3PVn4jkpRDoSwr/VXH88oQ3
         pEBw==
X-Gm-Message-State: APuU4Z+NGCJApAkfRGhC9y9ewqwJ3VZOZPVa4nwTc6/SDo45hIVki6ZB
	Ny4Xad5q86whm1IsKSuliKEoqiIIv7dnBtFzctEfi0gFcWHLj05U5ETCehLfNwSl
X-Gm-Gg: AZFdTZcT4PNKEh4TNu+v8NTnsIg93Pp4Ksb7Ze6aBKwdnYEkT9+xwTjVoAmy0zKv4OG
	cph86b3IW6svh83TR1B33LlLW8VK39WvKDEX3Pi8hV41CR7Q/Djuk1DLRYt1tFbCfy+ucVPkAKy
	dGx6UsB0idCpBVkldj1BJ0bpOX83qleOKkwmh77jrqbRBplvas817dP1zzo/JwbOxDvYyhAtF+w
	9vgJ7mmPxqRkhELUH7PtgZb2xUis0SpWkVdjmuCCPB5hyONeJ92NWtjBVKRR6wZseSGI2yjBGv8
	vQEowqNp1MbgjWfd9WjyyNycoVJ7X448i9/HRYRZNjtHggtDcR+1vGVBXlM9uot768TkMRXF5rh
	P2w7xfM3B0x5xpCCHbPUPMN+PtWKOdLZOfeY8RYJlK5CAdXB0IwssNYCBI+9dQN4zfKsVo9igwi
	AYIxDp5gzUpmTUy92Ui9jHWGjjZqI14d+o9svhPRDKiV2ZZu8XU/dX21ZV6XQcQUG/xxp928DSV
	A+Y9022uhNj1N2BdnEDbxMvyi3zJpeZ12ybV6CUva1V3+zpbYAEHXeLkybTdJeqC2LLMtgdzD+s
	tbQNeN+3L7HyX/rE8Go7+Hg4R/1hTkqGK8oUG84f+m08WODMYKODqplOz3hNs5M=
X-Received: by 2002:aa7:8889:0:b0:899:465d:c8ff with SMTP id d2e1a72fcca58-8de2ca51ac2mr6611185b3a.13.1796537449082;
        Sat, 05 Dec 2026 22:10:49 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f0101fcsm4117685b3a.1.2026.12.05.22.10.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 22:10:48 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH 2/3] ptest-pgxs.bbclass: print the diffs from --outputdir
Date: Sun,  6 Dec 2026 06:10:44 +0000
Message-ID: <20261206061045.7-3-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206061045.7-1-bbnpreetsingh@gmail.com>
References: <20261206061045.7-1-bbnpreetsingh@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 06:10:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134142
Content-Type: text/plain; charset="utf-8"

An extension that sets --outputdir gets its regression diffs written
there, but run-ptest only printed them from the directory the tests ran
in, so failures showed no diffs.

Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
 meta-oe/classes/ptest-pgxs.bbclass | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/meta-oe/classes/ptest-pgxs.bbclass b/meta-oe/classes/ptest-pgxs.bbclass
index 173f22fff3..70d9b80a87 100644
--- a/meta-oe/classes/ptest-pgxs.bbclass
+++ b/meta-oe/classes/ptest-pgxs.bbclass
@@ -32,6 +32,7 @@ EOF
 	opts=""
 	inputdir=.
 	expecteddir=.
+	outputdir=.
 	schedules=""
 	# REGRESS_OPTS is split on whitespace, so an option whose value
 	# contains spaces or quotes is not supported
@@ -42,13 +43,14 @@ EOF
 			prev=""
 		fi
 		case "$o" in
-		--temp-config|--temp-instance|--dbname|--inputdir|--expecteddir|--schedule)
+		--temp-config|--temp-instance|--dbname|--inputdir|--expecteddir|--outputdir|--schedule)
 			prev="$o"
 			;;
 		--temp-config=*) conf=$(basename "${o#--temp-config=}") ;;
 		--temp-instance=*|--dbname=*) ;;
 		--inputdir=*) inputdir="${o#--inputdir=}"; opts="$opts $o" ;;
 		--expecteddir=*) expecteddir="${o#--expecteddir=}"; opts="$opts $o" ;;
+		--outputdir=*) outputdir="${o#--outputdir=}"; opts="$opts $o" ;;
 		--schedule=*)
 			schedules="$schedules ${o#--schedule=}"
 			opts="$opts --schedule=$(basename "${o#--schedule=}")"
@@ -79,8 +81,8 @@ EOF
 		printf '%b\n' "${PTEST_PGXS_CONF}" >> ${D}${PTEST_PATH}/tests/ptest.conf
 	fi
 
-	printf 'REGRESS="%s"\nREGRESS_OPTS="%s"\nPGBIN="%s"\nPG_REGRESS="%s"\n' \
-		"$regress" "$opts" "${bindir}" \
+	printf 'REGRESS="%s"\nREGRESS_OPTS="%s"\nOUTPUTDIR="%s"\nPGBIN="%s"\nPG_REGRESS="%s"\n' \
+		"$regress" "$opts" "$outputdir" "${bindir}" \
 		"${libdir}/postgresql/pgxs/src/test/regress/pg_regress" \
 		> ${D}${PTEST_PATH}/ptest-pgxs.vars
 
@@ -112,7 +114,7 @@ if [ "$RC" -ne 0 ]; then
         cat "$LOG"
         echo
     fi
-    [ -f "$WORK/regression.diffs" ] && cat "$WORK/regression.diffs"
+    [ -f "$WORK/$OUTPUTDIR/regression.diffs" ] && cat "$WORK/$OUTPUTDIR/regression.diffs"
 fi
 rm -rf "$WORK"
 [ "$RC" -eq 0 ]
-- 
2.43.0

