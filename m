Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.30513.1796191268374583182
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 22:01:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=XK95eBxX;
 spf=pass (domain: gmail.com, ip: 209.85.210.175, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8a052aff9e9so9049572b3a.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 22:01:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796191268; x=1796796068; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S0TpRqJRvEbKyRnFFd8z73587Dd7CLDdrkKHYqxfXHY=;
        b=XK95eBxXI46TBN/+4RhMk2e99Oc40TChP1IWvTGWLYLcxYJYAGC7/XpbN1XgP9eEvq
         hDb5koXquQGSAb3/yurXDQ3quO+yf6gv/wFJHd0KYWUgSQEQeJxoZzEhbZtYl3q7hh2o
         drVzHN54QV6b4i8NrNIk2fubamS7g4HXMiWzHAydQ3II727srYfSVOEb/K2TxBSEcLkb
         9NjMaIpe5g6clGd/4ldtXZUvSfdYGLhR5Lhr4hFcDSbLRsFmcQ3P4G7pJugYifNrRdNM
         xVS8Y6gvCsKJGE5/MxOHPx0ZXGNx47uT/qW3rx4b2LyouOHqT1HTBci8HrPsj1SFH90f
         IS7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191268; x=1796796068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S0TpRqJRvEbKyRnFFd8z73587Dd7CLDdrkKHYqxfXHY=;
        b=exi+cIrOiVU+mYxpx3iYiPZ0Y/kGMrOEqVfKJBqUvahnYeMUZxQQhGDSQURT8vW/VD
         d4QGikC3yAkFU5ARV2WHL4lgcFWa5lyxAn6bt7epIbKlIVg1GcEpClB28VkEGqIUbYIH
         xYMOSNLeR+oDl8hejtwhcKQzT6QKSJxNRqSNO7u30DBSp6ExMkatjVhmyl1i7ZVwikh2
         EvmriG+V9alCjn7szrBnQ+pZ/CZGouH/0A5Epru2KRKtOmWn6ySl9luPhS4C0BIfiP8P
         FLHO+dyvYqi629yG/lzJKeLBonxnA6cc7Kwc7TZG5/3VY+GVVJGQNchIHCMpd01WhU9d
         YMAQ==
X-Gm-Message-State: APuU4Z+b6iZHwzJLn9erqXtkJHQ2cMxvDKL1LFFPthXZ6liwTDZoq19H
	enZMQhZGgA+PmtRMugJnUaSHFMakAk5waRNWyYjUkohPHrknzxzSmlpIXoKxacNJUzqdeA==
X-Gm-Gg: AZFdTZerISN0O4rnfTuhsYaNI13BvvqPryAwUxhaFjBHvckbsES4OHEmyigPjRzJKPS
	dfCWLEmL6kok92JwW4B81fSKfUEIDUuixrlfDmidZrs6xFLGRz4IgefiXYRZxajavToHFoAHbCK
	HjK+qNXQ4gDl59nclxJ8aaAlfBBOOpVFzNahLfCmOxXW5HBkiY1QsCaR6OBBSyzs+jvW/QsPOgk
	Jx3HCNdfFUu3laOFeXA29z1rKiE9L3jepf1g+Dc4e8ZpSta9rbn26BRQCHt6vzF6qK+V2Y431hv
	EyyXmQimsEzAfd4NZpgJhwV8OwzhtLfMBQzv6S4cjYubt1vaNw6Rm86wE75bfOXQcQkWtuCiVzv
	oJN45xso9H72mLtnlrAG9X4zFne3rOBKSxtPzkptEF2Kh25Elo4/k6w4E1MmKisGeWQLUzdbVSH
	5uQxjp3npzDSL4DWSDeF16JnOOJRvZvSiAZ0MU/Rhg/cwrm22eLDYwe+aNR/Jk7WYF5kfCeU2re
	LdMGBrR3pnMBFKEoBMK17QnPWmnyp+X5TOG0mRU7e+emESVw/kEcEGG6kl5jO47tD+N35YJNAKW
	37TxtBSQfH+BlJfpvb54UGU6pbzzwh2PLde5qmu8l7Z/d9+nMjl1aMjKgVrhOeE=
X-Received: by 2002:a05:6a00:9084:b0:89e:37b1:b81e with SMTP id d2e1a72fcca58-8c87c769d26mr39170581b3a.31.1796191267617;
        Tue, 01 Dec 2026 22:01:07 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077944bsm21414385b3a.2.2026.12.01.22.01.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:01:07 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: Khem Raj <raj.khem@gmail.com>
Cc: openembedded-devel@lists.openembedded.org,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: Re: [meta-networking][PATCH] pgbouncer: add recipe
Date: Wed,  2 Dec 2026 06:01:06 +0000
Message-ID: <20261202060106.7-1-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202013750.1713469-1-khem.raj@oss.qualcomm.com>
References: <20261202013750.1713469-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 06:01:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133803
Content-Type: text/plain; charset="utf-8"

Hi Khem,

Thanks for the review, especially the CA file, which I had missed. I
have sent v2 with all four points addressed. The init script follows
postgresql's: installed and registered, but not started at boot, the
same as the disabled systemd unit.

Thanks,
Babanpreet
