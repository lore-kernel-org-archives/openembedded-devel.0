Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.88511.1797289554438224520
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 14 Dec 2026 15:05:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=gJ2ijWuP;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.41, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a357b1c649so72205f8f.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 15:05:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797289553; x=1797894353; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=As8Fe9N6ORpR44wdVDT/kmYZuZJGjle+Ljm8TiO/qX4=;
        b=gJ2ijWuPB+vJP2bc+bmpAWXnwFpIw8PFna2YlhGN64dUwWJ8ndG3w+pmhYYaBqzzwD
         dDstFcIF1t9koUaSQid6GUamEc6ybEgaVO0YjkVIXW1qcpRzmd4Er6o5Srk9uYQSnm0h
         JmJF877yeZo7bKNTKyd2xMGH57Pr9LvDrvXpY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289553; x=1797894353;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=As8Fe9N6ORpR44wdVDT/kmYZuZJGjle+Ljm8TiO/qX4=;
        b=mJUGB8he80Gqp9fT3g0V6pDKCxEAlLdB7/tdkjeBqvJH/ak9a/+EVCOMkSY8rMl36z
         c0G8At5KcB7tc26rBd5BELRPvJUyOXuabHcHn6/t5x+EWbfntqyMsDseBuSS/3FiIAND
         4T3Dzj+BBvysevY6PlOP+edcYdNunSM378Ffmv7jJizjqITR5dN7iJvpbIulxJ08pukg
         dvuSM1d8BRS1zJ83aqKlOiiuGmoJp08DLT/Eqfbi/lezuoIGqvkDw9icuoyiSIpDrAKd
         Wvkyixs7Mar51WdrnqHG+57VK7W/gE9oYSUMp3kAZCT2hI/sx2qLYoG76pWzROIE7ORQ
         bouQ==
X-Gm-Message-State: AB4q+uHP04FU4uzDW4fBnVoU9wWQDg0TwxSQg7Q1LJQFGTk7eV8xORi5
	Ns57AZBbeyhq9rNRZFpIVBZmkU6SHyKMNRuXV4Ba1msTK9lVMUIfqN8Zv7iYqaMAVxh2Fuw2zE9
	R+GNQ9/w=
X-Gm-Gg: AZFdTZcrcXh1NL4EONC1Z9kpU3qDDZqlcaY/p9OZBALt+v9WQ0pfCS2tgBYeMlOBQd9
	7kQUKWmuOXujbIQAC3Vg0zjWX2DwvomN1eFHSgyzPmEcekYGp4srmcbJZTAZVjaecZM68epSsH/
	QMkRxHDjWhn7luwjwa1xwl+UkBrs1ah1AxLMiIzwDHNeF4CCuDp455odwzVl0e8bsY0a7LqqTvT
	Oyxhz/NEhklD8T3jHUZdcYiZglLsuDkt5JCVkvaYhT+DuBi3OqSq+OStznYGzMY1h9RXAlJP5iC
	Sym69prXMzhyZwjZAkrFeXAseVnWveVL4+lQylzTvzvbWSlsVbKDHZNU3JA2W6pQ+gUXpMZOORu
	l0wsWdoY64LArH9WE2EMPGs/Iygm9ZB2rcYAcze4lN/+mDr+nXaMSq+bMvE3W9TCbb3ZTSP9elG
	RMs7Zo6/1POV7XXQ8GZrBU9wsS3aesb/sAq0pm3gLe97Y8VVSj4tAJG2pFTNO9qT1VYGbLvMIbr
	3FjliBtwqt/tt2km0OXl8IjCbimdeqGiby76Jp9ZXF4iUpuz/BoGo4la6iU499CjZxjZ93exk8f
	u8nrIqY8cDi+CL2a4+tSRu3hdOVP9SRpM5WDFKo6IqyYKL6IqqDxTCv52A==
X-Received: by 2002:a05:6000:41d3:b0:4e5:1d33:66b9 with SMTP id ffacd0b85a97d-4e92617ec82mr220899f8f.57.1797289553014;
        Mon, 14 Dec 2026 15:05:53 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:4c66:753b:a5ff:9b11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e903dea31asm1187277f8f.27.2026.12.14.15.05.50
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:05:51 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-openembedded] [PATCH 07/21] meta-multimedia: Use booleans for task and variable flags
Date: Mon, 14 Dec 2026 23:05:26 +0000
Message-ID: <20261214230540.44986-7-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
References: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 23:06:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134441
Content-Type: text/plain; charset="utf-8"

BitBake now reads the noexec, nostamp, network, fakeroot, export and
unexport flags with getBoolFlag() and fails to parse when they hold
anything other than True or False, so "1" is now an error:

  BoolValueError: Variable do_configure[noexec] should hold a boolean
  value and must be set to True or False, it is set to '1'

Set them to True instead.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 .../images/meta-multimedia-image-ptest-all.bb                   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-multimedia/recipes-multimedia/images/meta-multimedia-image-ptest-all.bb b/meta-multimedia/recipes-multimedia/images/meta-multimedia-image-ptest-all.bb
index 8ceb617fce..a79df33c57 100644
--- a/meta-multimedia/recipes-multimedia/images/meta-multimedia-image-ptest-all.bb
+++ b/meta-multimedia/recipes-multimedia/images/meta-multimedia-image-ptest-all.bb
@@ -11,7 +11,7 @@ require conf/include/ptest-packagelists-meta-multimedia.inc
 # Include the full set of ptests
 PTESTS_META_MULTIMEDIA = "${PTESTS_FAST_META_MULTIMEDIA} ${PTESTS_SLOW_META_MULTIMEDIA}"
 
-do_testimage[noexec] = "1"
+do_testimage[noexec] = True
 do_testimage[depends] = "${@' '.join(['meta-multimedia-image-ptest-'+x+':do_testimage' for x in d.getVar('PTESTS_META_MULTIMEDIA').split()])}"
 
 do_build[depends] = "${@' '.join(['meta-multimedia-image-ptest-'+x+':do_build' for x in d.getVar('PTESTS_META_MULTIMEDIA').split()])}"
