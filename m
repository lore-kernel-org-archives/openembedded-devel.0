Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.47228.1797848266388116602
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 02:17:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=pKqCUqGI;
 spf=pass (domain: gmail.com, ip: 209.85.216.42, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bba3c1e0ccso103222a91.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 02:17:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848266; x=1798453066; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xS/YH8YWkaqQPQF6EydWztkA+27vmymJMALHXOryyMg=;
        b=pKqCUqGIxUApguMdDN1Apysbzy5jhFCSF2ALBOcqCsoOyXDBRN9NUxDKXFJ0M0cvGa
         rgQe7xYB6lBmmgWbWHTiv40THtNnVM4eUOP3DwE1GafCRVehJreJgge0M7OFfRRYuwBr
         YLUJHZNye6GWp5h41g9YwxmvQGHDiMqAJ98sMk6oj43hLjiTEupqUXkn175pFoyKrfQf
         UJBxP8tGBTVZ9kXgWPf1U95Bbn9OcU+KXCxxXuVSI4OJbDzvyKQKTuH6PrmGyCa5ZSab
         GFM6vhfFcaEA6L15Ufu7wMfDVgmxvvckmnjQuB67gHLqYdmt43F1rn9J3d6+43f2rX4l
         EiZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848266; x=1798453066;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xS/YH8YWkaqQPQF6EydWztkA+27vmymJMALHXOryyMg=;
        b=gbUpzRX0UrTEOIu9YAXFmJlnFnYQ/W8XsYI7O+GrO9mlMW6Z0h7f5RSRpUZtL5dhyE
         i5nMXDxP+QWoiz3dcJmdtmsq2jqd7dfq7g9+453GlfgAX0RV4sMaKiQz/Yz4Lzt98ScV
         DCx2EVcgGoNbNlJMLm/rBk2TTFVQD8TRIww+0fgp7nDBMmtmsUt13mJMwKvK5TrdHGUK
         HCepTD99Ym//fYoYdQPFKN4+5V4wRN7VwUxQJ98AJJE02pmYgnONxtQmM6SRRFM4ycCK
         x8J//GOx2p9PZcugGF/Nnq7j7T3miLYjIfAJM+zVvXadB9MNYwZfB84RRDDFgnuVeh6R
         l1Ag==
X-Gm-Message-State: AB4q+uGGgUaEzbutSahKukY57L4q4VY772rTpDHLfxJs+XwxRfNHIDsk
	5jWM9LVg3cQw6H1qLVyS2Ac9l+tzU/By/QDAiw9JlRk8N8Wyy0sNBqC0beTKPA==
X-Gm-Gg: AZFdTZe/DqHe0suR4aumFDOqP2tJeRY1WxC+GPgCm6PSY7eJkM/IQ5rNWguTqIwFOCV
	3KjZH609SzldDFkaMYLCGI40JumhwHT73DJhg20CK3nBJlrujU3/wXQtZEB+WxD38P2bjEABrwV
	EHKydm6a77bwVVn2d4FFCqXCYk0olhCaF1Hx9UfnlaoBSS91Q67KMTmA2U+5B01i88WeTdo3JGY
	lE1xR64ijN2DbzeWoSNfwaJLMoNi9R4kUM2cPSdsFFiOZlk7mV3ZAvuZcnx0HOEBCt6IPo5FowP
	Nw2MYSEftgp/Vqwn8PddQ/zsJrFvqXI9s8tLB5y7Nmc9CwJhNP00Btp5MikQbegt+g2M5BzqjqH
	92UVWpKsY8mBZxVyk/QBCBRx+guzdfSj8CbhIrbPNXBu+25VZ2LOVuDPrKf4Q+ltHU4FmeR3ytA
	JH/tQun5dTqZqAXoIS3VAZGRs3UoM/nlAnnbnWwRfJP88FEsHs96zrdlqaY8T7Zkp2jnRVoTGAY
	3jArglXt55t04nnnSafGO6CInaFPl+A9APy6FmxbX2WEvOEHJPYGJnENpWyPGaXknZ7LbhhQid2
	QXG0o42UbS/JtYBvHfPz+9+CupDpvtbZY4+LHpNqma0Z54zu60fkiK25EACVs4de7l7Yr8SnALD
	I4FxUuKF0agf1DPqDw8Osn/XLCvIPoyrwjr3sE7YvNpFV
X-Received: by 2002:a17:90b:4e8b:b0:3bb:7312:a78b with SMTP id 98e67ed59e1d1-3bb7312a86dmr2707426a91.65.1797848265585;
        Mon, 21 Dec 2026 02:17:45 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm5374566a12.11.2026.12.21.02.17.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:17:45 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-networking][blacksail][PATCH 1/25] samba: upgrade 4.23.11 -> 4.23.13
Date: Mon, 21 Dec 2026 23:17:11 +1300
Message-ID: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 10:17:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134732
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://www.samba.org/samba/history/samba-4.23.12.html
https://www.samba.org/samba/history/samba-4.23.13.html

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../samba/{samba_4.23.11.bb => samba_4.23.13.bb}                | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-connectivity/samba/{samba_4.23.11.bb => samba_4.23.13.bb} (99%)

diff --git a/meta-networking/recipes-connectivity/samba/samba_4.23.11.bb b/meta-networking/recipes-connectivity/samba/samba_4.23.13.bb
similarity index 99%
rename from meta-networking/recipes-connectivity/samba/samba_4.23.11.bb
rename to meta-networking/recipes-connectivity/samba/samba_4.23.13.bb
index 6b2bafb0d6..1caa437d43 100644
--- a/meta-networking/recipes-connectivity/samba/samba_4.23.11.bb
+++ b/meta-networking/recipes-connectivity/samba/samba_4.23.13.bb
@@ -39,7 +39,7 @@ SRC_URI:append:libc-musl = " \
            file://samba-4.3.9-remove-getpwent_r.patch \
            "
 
-SRC_URI[sha256sum] = "089fdeeaf83593d8f9a16847a86b6cad2fc90f7a893eb8d9d5f509bbecadc0d4"
+SRC_URI[sha256sum] = "eb8b3a1e621aa5d817b4e7e14a6a5153f38c6f648dcb3136725a0819bda2985f"
 
 UPSTREAM_CHECK_REGEX = "samba\-(?P<pver>\d+\.\d+(\.\d+)+).tar.gz"
 
