Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.26691.1796174803571739230
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 17:26:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=R8THoeRN;
 spf=pass (domain: gmail.com, ip: 209.85.215.175, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cdb2e0062bbso4584095a12.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 17:26:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796174803; x=1796779603; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rdfTEDJxKBbuCLQdUo36r95UQYZdtUfZVkbCBrBvYd0=;
        b=R8THoeRNPbCRmp70Zk+ZhvO+pa62ZCtQwTVAWVI9EEOHaUsop1s7Ja0q4Qf6mzehAh
         IeHvdcFJfnbX2K5o2noce2+B+Vg5I9jvucKTdsRZZEZ1h+xjCrqi9Bdlbg8ikLsfTb7d
         /4Ed01DROwHhJVHDMRGLnzSlN8RnFYb2JD0Ih6kwKsI5iAIkkaJjl2AbMDfcmCUmd7ra
         ucBYzLtnvig6bCpPJ2QcRbVIRtznPS6Evq+50RQNOs5Fm8EsaHoF6HZBO0wJbu5rU6vb
         nuT3UvtwNh6XQWosO01DYbDOC9bWTcNxxKXUv49Kxm4Bfs8qQJ4/svDlWbsxP3sJlstD
         reJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796174803; x=1796779603;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rdfTEDJxKBbuCLQdUo36r95UQYZdtUfZVkbCBrBvYd0=;
        b=zDHtOCyMqDCLSJSesRxjVZkwjd2L9TxcegiGQ/bq4dPNOkzIa3sawO1WWtlna4KATD
         ROWscgWrZYoQc3JrkZV3PQjSdeNc7ZUMBiodk49CPfbKP3ew+fxpieFFRXV7v6+A6wgo
         TKNvLbGmJCtAJGA7KXgKmy7woFwr4078iuSIOLlJJBqbtjwmnt7w5+wieYrMlvY6ACaz
         P9tYWCVDIIExQA/OdEndxWScEGDyUOFLmsfaOsRLlMJ52qzHHMS2aPUpHT1Q4bFv1Bh6
         HuZOa/rhiKk+29UDQOX1Z7HT40EfDjssgPva0iF5nmEnLpoAaaH8xXTQlXe0IFIK+W3+
         niBg==
X-Gm-Message-State: APuU4Z8xido0VBDl4k3/3fNxUTrY4dE030gP/nO+m9265iAz4AbwTfzp
	bQn28Q8XB7pWdYRn9Tz5msXOfP6QFlNHi0tFlSzAT0odJQlKe/xqtmqo
X-Gm-Gg: AZFdTZf2uzzpknIguOiPOQKISXjdtXV5xhc+WGopsoRr/C5ng0O19yC++Qlj7KytgWR
	Xj+7OxqUKevvMvVs3S3mEvygmQ7SB0DyhegheBe2nyKZPMuYgDuYqmpa+5zaw/8c4GYlMEupPFf
	dTZJ/PFIVwg1/Z3/imUjge4wCqJnzbUYwALrc8aW+7RA5I5D7b2EjNW+Y3W4uU3qAjY0BnV3YBO
	BvNlv5sBDdBZgMvWauatOy018kgQOU7k1qLAjHbUy3Owr6FJ+ULivL93XvoFoY5lf/ka5rHowVQ
	YG/s0rBKGOpHDTF2vwztI+NPerbM+K8hcXjwWtFQIQhhN/M0WYXUnYNRya9UkJ5kq9HhRnA9oNK
	byNyk72JCb09AFKFbe1lFpOANpnGL68pA4lBuXrdQsXKTmAvoGKtmdIvjYH23twCnBaqfbanE1f
	pAdY3EhkKzDxuX7OBQCdLLHaSCEiPtrsShkF63/WiCntWQtdh1pyECtgLNZGMN/wfeRHXHWM2hZ
	7imIJMhqPufFGePnfp3aFoqNMpIUkBFIPDOSpIAj07XlvoHN1nV1izj4+xtC+19tD/i1sgw0kC8
	CC4/wcB6bSefvyLAwtqLyI3XVsjDgBkuaCodr24Vy2kCmVVMvfGX/7U9CgF5B5o=
X-Received: by 2002:a17:90b:2f8f:b0:3b0:ad59:7199 with SMTP id 98e67ed59e1d1-3b41c942629mr35268774a91.32.1796174802837;
        Tue, 01 Dec 2026 17:26:42 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b56bb13205sm16488305a91.14.2026.12.01.17.26.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:26:42 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: Khem Raj <raj.khem@gmail.com>
Cc: openembedded-devel@lists.openembedded.org,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: Re: [meta-oe][PATCH 2/3] ptest-pgxs.bbclass: add class for PGXS extension tests
Date: Wed,  2 Dec 2026 01:26:41 +0000
Message-ID: <20261202012641.7-1-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202005321.1361217-1-khem.raj@oss.qualcomm.com>
References: <20261202005321.1361217-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 01:26:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133790
Content-Type: text/plain; charset="utf-8"

Hi Khem,

Thanks for the careful review, and for catching the schedule path. I
have sent v2 with your points addressed.

The pg_regress path I left as it is: in the class ${BPN} is the
extension's name, so ${libdir}/${BPN} would point to the wrong place.
Happy to change it if you had something else in mind.

Thanks,
Babanpreet
