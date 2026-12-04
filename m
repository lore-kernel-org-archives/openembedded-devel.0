Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3477.1796349506833877273
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 17:58:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=zGAdsw6s;
 spf=pass (domain: gmail.com, ip: 209.85.210.174, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8a06cc097c7so320960b3a.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 17:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796349506; x=1796954306; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AuZTAfp+8F6o+M8y9McFFGlrWrX9JcTDNEAdbdqYmHM=;
        b=zGAdsw6sIzIW6kyGOm5CgfoDwfE23LWGIi3VDqhAVx9NAuUTxno/YLML/pNqVO8sjr
         jokNnEeJFgkevqlGnFoaoHu5s+Os6LKc87Yke1r6lw33hJviu6tJOwLZ6bS2JjCCMDna
         xoKJLcUuReECAG6WpJjb7mWwJwOJbcvC/ZobL2vrMLqXEHTajPnWtIcvWzeAzRvkUUuO
         oGLX0uMPBJHNgXj1XWKVIO4GdHECvFcD3DzhPrUa4OxAXKSirz4cuf6ncNWAfVd/a1Fd
         CBHtgzjKdg3uaZWPn/kCOcJkvz66gRM7i5uvPddgOp4pETJ4JBfK7BfbMQDeyHzAblUX
         htyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796349506; x=1796954306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AuZTAfp+8F6o+M8y9McFFGlrWrX9JcTDNEAdbdqYmHM=;
        b=is+dXb7eXMdgxz1m2AYFp1hludB7hzoeUh/HokLi2/8VUQI0TqIAjaJrX83o2K0663
         FfBXeOB/RNMSJazuLytSHM1cSNrxZ8SyqHXZdddG5B1piTg4XyTYYkJGda1SxSyq+JqF
         P7EwalZZS0qj+jCHhL+nJCZUbooA8p87STwKrLuPxEv4QxWWRpwCR/kbuUcT8BODetQw
         xiPc3/VwJI2EU9lPCJexvK/EMdhIprmXxb9vtufOQhYyVElb358arG9y6ndzdXVXO6Ar
         K8KE4lVFPKjJbVUpJdZUbRqRA7Dii1RYL0KO/YW20JCb6qpL0c5tmfJ9Z/QUpi3VTHyr
         V3eg==
X-Gm-Message-State: APuU4Z/AZi4tQavFiiggm6r9xvnAmOR0jITzBTXpuYUmcreQuIAc4yIH
	FIO2PZRxWayCTujJ88reDZ8c5Ip/VelXinlocQwMsrGtMQ4pw7G96WLnA46IP02u
X-Gm-Gg: AZFdTZfl8mG188WzuBTZs9LlsrKj5SL58caKrVR5GPWplve+n6lLtpi+cyVXIXOMmG5
	kDvs+pFg/qTjLwuABrClGHNr2vhc6go1qORXFc4I3VQMqG0eCj6hLqhLaoLhR8FP1NB5sirwSmy
	6SO5nuBvreQ9Jui0HTAKE1axGkpy1nZ+zPS/L5zs4enZTNji2LFSjM7TfYRde3QkOUWpbUkn/gs
	0sJWKdaLUvRDlzq3sEVuJ6a+S5WFFGDRnOOPOHw2raBYsAsqZFfT8D2l6t/CfJZdbhlQtjuHYAC
	BayV89mU3CwrIYAfhsZIhlEqPdrodUwXtK1B94DTWb0Ylx5Oq3k9IZ9orCSJv1YjCi3qqbCAd4N
	jBBc2yKgKrMU+6AZty0VB2l0tBdEHQVu/oIVeXLSYd3NRgohKSLflcxJS3RwmPcyOBnZMgCLihk
	JJnp8hE0C2EkzbhxxF6oyiP9BDEOkbJWXaGl8pItbtdgEGhKP/9bU4t60w5MqDQt+fzztwN39ys
	Qxic4yrnrH9GywuThAmQ0IEjGJXAj3F7mRzlKV7tv6yOweON0xdasKmLU77/7Bp/dfuz8+Yr+yM
	o2WfWzmzm5aFEq5crLG4l1FbqbWwSaM3w0qThDrqp/DlpCu6kk87ihN9XlurkcQ=
X-Received: by 2002:a05:6a00:2345:b0:8b3:ce6d:8481 with SMTP id d2e1a72fcca58-8de2c37057emr678483b3a.16.1796349506116;
        Thu, 03 Dec 2026 17:58:26 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128c407asm473370b3a.30.2026.12.03.17.58.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 17:58:25 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH 3/3] ptest-pgxs.bbclass: create the test database as UTF8
Date: Fri,  4 Dec 2026 01:58:23 +0000
Message-ID: <20261204015823.7-4-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204015823.7-1-bbnpreetsingh@gmail.com>
References: <20261204015823.7-1-bbnpreetsingh@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 01:58:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134001
Content-Type: text/plain; charset="utf-8"

The test server is initialised under the C locale of the target, which
makes the database SQL_ASCII, and tests with non-ASCII text fail with
"conversion between UTF8 and SQL_ASCII is not supported".

AI-Generated: Uses Claude (claude-opus-5-5)
Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
 meta-oe/classes/ptest-pgxs.bbclass | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/classes/ptest-pgxs.bbclass b/meta-oe/classes/ptest-pgxs.bbclass
index 89f482ba53..4c18ea84f5 100644
--- a/meta-oe/classes/ptest-pgxs.bbclass
+++ b/meta-oe/classes/ptest-pgxs.bbclass
@@ -91,7 +91,7 @@ chown -R postgres:postgres "$WORK"
 LOG="$WORK/pg_regress.log"
 { su postgres -c "cd $WORK && $PG_REGRESS \
       --temp-instance=$WORK/tmp_check --temp-config=$WORK/ptest.conf \
-      --bindir=$PGBIN --dbname=contrib_regression \
+      --bindir=$PGBIN --dbname=contrib_regression --encoding=UTF8 \
       $REGRESS_OPTS $REGRESS" 2>&1; echo $? > "$WORK/rc"; } |
     tee "$LOG" |
     sed -n -e 's/^ok [0-9]* *[-+] *\([^ ]*\).*/PASS: \1/p' \
-- 
2.43.0

