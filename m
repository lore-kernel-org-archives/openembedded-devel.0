Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3834.1796794228187116660
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 08 Dec 2026 21:30:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=0RcIHCpH;
 spf=pass (domain: gmail.com, ip: 209.85.215.174, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce172439159so169735a12.3
        for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 21:30:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796794228; x=1797399028; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mgjsb5fR9CfZLlzcMEghjAvMuPMzUIHZCrZKYJXkwRo=;
        b=0RcIHCpHlQ/0ivmbjigqkTphrlRpRSQVq2+f8XeROKZY6rdDeZIalNNb7q7x7vfSqR
         Qxu1p8wvMaxP2PZ4a3f4Pv2Vv3utqTBULc22cnnvNSgdmanIJCbQH4P+mu8eYpalPLOl
         xEyIv+m7NHaArI9Cu3UJdAlOJT8Yim45RzKu/bP+dNTN7XMKsNdcP/uxPmUY/Okqnc/w
         ywDtsJOmz0FrVUau6n5MSaiqIa3xTpUXM53UdGUlczjArXnFvYdYrgmRTKbQa3p1g6zc
         JcTlosCPCv++XqJSODe1vw9w4iSARtZAgfSi9jDlji0PSLjYN7Q0JSujYD5ogyFOhsDS
         Zt+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796794228; x=1797399028;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mgjsb5fR9CfZLlzcMEghjAvMuPMzUIHZCrZKYJXkwRo=;
        b=Ym8ZEqGwuYORbMtZt0SEeJJjoZtQGR3F6DxxWZ3qrg1InaXxPdyo0MoPvZw9GW9GbH
         HoeeSxNyG4LcjsqzwngEmB9QVQz8ZkSqeVR/3OgpxJhQXqQKhEIT5iCCx8QsuMnJkOR6
         MthrdA0Vf4wDICQx97PrYn2YanvDT8j1hheOQf66Gt6CaGm5q0SdMVMyM+f95eePipn8
         FLzdKTPsNhED1Y0+2l6BENIJ5VTnALh6Nv3PlOTfEoLDFyJOEH5QCdRb2qCz76t9R+NY
         nz7LglR/YG3Z6uGp47sg53TrKocVQx7KdLzwkITVntTtuiQIsPx9heXtw7yLH1ka32he
         2yUg==
X-Gm-Message-State: APuU4Z/a3+UXD1eEvPihhkcLqJ74DZUcAAQPiexG/9lIZ/qp4rzvMgkJ
	ys3MieKjha21C6XGIvxJNMCe433c2ds4U4p8a6XmZ7LOkWuALkAJlMjdqmC4F3QZ
X-Gm-Gg: AZFdTZfmARvsbZB7WpRYJ/Zpi1Iuj33Nov1b6D2OeIWj31+3U0tfYminBFRhLTe4zGI
	9ZOUmxwn00CqnsBFkv4SLmLTHGDWGny2I2xQkGnwQMNWjDo2vj61taspyfkpRWnqqXYHGunS6Rb
	J8d0UJxmt7C99Fz0FAHRyN0lPIjmiNld65AAcJ/miCEy5C8zReX+GsZBXw7JgGap0mOqrdI1fQt
	DsG8OShMMuG1wP4kias4ZkJL9fnNsJGtnrlL9pQXx2Q7x+P8ICxsJhvnTh4T3GHBMF2fRklAUTQ
	3pvlKDUjhmj2DUA6/N5Vc73+rHBNpVP9D6116GhSh1uwK6RCzzZ13u1+CK/YM60nXKxvQ9Eh4U+
	mC56jIiCqx9+t5p+Jq2G8c2H7dCAcFfGKH2sC7i+R1WcGIJKXz9GexurrQQ/Q3iIVEeG0mc4z0i
	SAhXKARiNKvQPfw4o5GQUsMHWPRIf1ErxsSP3THTqIstfN6VnQKDdpI2mt2oXvGLGKJS7Re0tZ6
	re59FAwg8mJ+AjqrrU7MOWGkCADLWQzo4A9BnWNFyGR/GCN+SnTuZ9KRyVpe6Z0Xg9rxxx+tA9q
	5U0ka5hz+JPqhLSxyJA0Ni3jA4Rdu2/VPRatKSsvENqZ0lvawcxmJ9mUgGqH/2Q=
X-Received: by 2002:a05:6a20:e20f:b0:3fa:d7ac:eff6 with SMTP id adf61e73a8af0-41c5b3ddd00mr1789024637.16.1796794227645;
        Tue, 08 Dec 2026 21:30:27 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17474d865sm687521a12.24.2026.12.08.21.30.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:30:27 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH v2 5/8] pg-wait-sampling: add recipe
Date: Wed,  9 Dec 2026 05:30:18 +0000
Message-ID: <20261209053022.7-6-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209053022.7-1-bbnpreetsingh@gmail.com>
References: <20261209053022.7-1-bbnpreetsingh@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 05:30:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134241
Content-Type: text/plain; charset="utf-8"

pg_wait_sampling samples the wait events of PostgreSQL processes and
keeps them as a history and a profile.

Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
 .../conf/include/ptest-packagelists-meta-oe.inc    |  1 +
 .../pg-wait-sampling/pg-wait-sampling_1.1.11.bb    | 14 ++++++++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 meta-oe/recipes-dbs/pg-wait-sampling/pg-wait-sampling_1.1.11.bb

diff --git a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
index a7c982a748..e09f902b9d 100644
--- a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
+++ b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
@@ -60,6 +60,7 @@ PTESTS_FAST_META_OE = "\
     pegtl \
     pg-cron \
     pg-ivm \
+    pg-wait-sampling \
     pv \
     sdbus-c++ \
     tomlplusplus \
diff --git a/meta-oe/recipes-dbs/pg-wait-sampling/pg-wait-sampling_1.1.11.bb b/meta-oe/recipes-dbs/pg-wait-sampling/pg-wait-sampling_1.1.11.bb
new file mode 100644
index 0000000000..d1fb814abd
--- /dev/null
+++ b/meta-oe/recipes-dbs/pg-wait-sampling/pg-wait-sampling_1.1.11.bb
@@ -0,0 +1,14 @@
+SUMMARY = "Sampling based statistics of wait events for PostgreSQL"
+DESCRIPTION = "pg_wait_sampling collects the wait events of PostgreSQL \
+processes with a background worker that samples them at a fixed rate, \
+and shows the current events, a history and a per-process profile in \
+views. It must be loaded with shared_preload_libraries."
+HOMEPAGE = "https://github.com/postgrespro/pg_wait_sampling"
+BUGTRACKER = "https://github.com/postgrespro/pg_wait_sampling/issues"
+LICENSE = "PostgreSQL"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=4860e45b6d5cad8a7bce7d1118ade4dc"
+
+SRC_URI = "git://github.com/postgrespro/pg_wait_sampling.git;protocol=https;branch=master;tag=v${PV}"
+SRCREV = "7e3a5fc937393596c0a51c5881dd63d7208408d1"
+
+inherit ptest-pgxs
-- 
2.43.0

