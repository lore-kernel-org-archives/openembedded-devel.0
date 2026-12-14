Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.70266.1797233312368544214
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 13 Dec 2026 23:28:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=aGQFFxN4;
 spf=pass (domain: gmail.com, ip: 74.125.82.51, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5ffcf1681so3713931c88.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 13 Dec 2026 23:28:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797233312; x=1797838112; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q1WONxNhqFjex5F08ZwSnImnwyQ8ibJGvJCKwfV9ojI=;
        b=aGQFFxN4vwGpZnKutlzpAXPLVZ7ig8E3CgEY3faG84eMHTJJQm1Jiw155nm8403VHK
         rxBsZS98pnI+w2BxLA+qQVF0MVZgyRvfFSb6vTiasXbL54xau1vtMYoWUpmqHg9Q92Mz
         xpHps2/J/0OpzkQO6RyaVnYpqWFkGMM3J/bTXeS7Tx7IMH9QLjy/ItoV4LDHMD7ZsRbA
         RXDOVCl/uhiPWDqq58QRIi4A09hQKC2jXcLEdTmCG4p61IPadHsRz6f8/Kd4XjwJHzBF
         D3ig/E2JcwgYExQV+m4oisGC53HmA/hSKbC9nIPA58CHSL7EZPXXp9J5aXRE0SVJZl2N
         QnXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797233312; x=1797838112;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q1WONxNhqFjex5F08ZwSnImnwyQ8ibJGvJCKwfV9ojI=;
        b=0dPa/DHBNnpaUadQnyAxtg0I+BQ1LuwBm8wTnTvbn15dn2WFUxP2UhsZbnAB/OJnpY
         0mbxNgmQfTyT1CmsH4+bKuuR3xgEsT8GWYzyK5wEvlFH4ymVYCkvFggvewt341bQbEwD
         9IHASXMFxDrSzZqoUXlNYlQacSfpK22dG0M7kkhSOOBlcZDglWqjk5zgokFjMbmG8Ig8
         zlUm0CwekJSNbKpK+/cMu01X10peLlXnbeev4lv+7nPY6xUH94vhrjWJ4/q4qsVW1hFi
         g5Q6fvJcYTu2Kw5sbb/ove+ShcwbqNboeTfp0nyc1BOgPzJ8nMAmhDUa+HbuP/qhVD2A
         veSQ==
X-Gm-Message-State: APuU4Z9eWeCqCj8jo+X8UF2gdEPbSoBQwxxcMi7QfIz5p7MzBIpEvjHn
	lcH09qrrusyPLZEul7K57EKF5ErBt1mtwwOLB0ai+t7AVOw7Pc1F/7nJkwBUrD+At+af78q7
X-Gm-Gg: AZFdTZfjX0LV3l4lTKbVCXRytZ5comCVrtX7+E69644o0pIpDjbmgxZExbiD+UCL3PM
	YNL2tz1PLE2K6Z+F0skkcqYoAw50WA1/WfvWfdhEZXkMZaIMsXxupYaOfeSpeyNGG8tfPvV9WoG
	4fe6qQqLQEmhK4/DblaxxGG7/P/bVjoJFpbX8GZ2/Z9Yzc6qz5h2H4CMuUb61d1IM3wXLopBjWR
	V9MmurVccm3/VH15r1FYx4zTh6r0dQrVWVr9AeJ9TQ2iEDy8YFF0yt6hOr9lk0g8JEn+FQ0VKIU
	n2QNVSUbvs7LHvchFbhKuruxiHRwzYhKyzeF/e4ZS7+u31Kd6B5KJ/viGgtmIZsBKeRex/wxJoZ
	dFlfDhy0NXNxjLHa+f5IQi1VgQJrPDYOJGhngrD9bc0adzMM8YzWQDQvrqe0wnt0q4FACC4vDhf
	yg+2Mia+wERlsDPQBQFfPLcHv8nSB7RiigQXPSH/An2hIjvOi6IZQVCo9wmN90hP08YeZ1bcWOe
	vbwW5EDAEQk4kEG7ZiL5QDwlIlc5kJwJUa/4RNJvYg/4iE8Z6tIrRb7JM+KHIMKxUGTakiST2R+
	jqScL+3hacU/aYtD1884rdn+6MVufHeXJeCFozBaIfUaCkJo3J4XXzDmjdTcLBAKEowf04DVbwc
	q8+2qilPDtOd+Iio1HBU8nvxKbrARd7mdsUA5X7gmp9py4MmefZeHPngemwcYBpUqDsxcVg/D22
	d3rlmqL2pnF5mbSw73PVz58AsJggvvvmdRg8LGD/SUk76vuuUuREeWxynaF8Uq8RaB+YqzRkIMJ
	c6wpNbXv2S0NYmG1+l+fTtpjXXEHeINu7O/N2T2t+/DIrkziwLi5cyeprL40fbfE7I+8C9Kjo+p
	cZ+gA6QXcARlwze+poawvOQ2MQ==
X-Received: by 2002:a05:701b:42c5:10b0:15b:7f7a:730d with SMTP id a92af1059eb24-1b621bb59b4mr4718868c88.28.1797233311626;
        Sun, 13 Dec 2026 23:28:31 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b770a2858bsm8215983c88.6.2026.12.13.23.28.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:28:31 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 0/2] meta-networking: Upgrade memcached and weechat
Date: Sun, 13 Dec 2026 23:28:27 -0800
Message-ID: <20261214072829.1844144-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 07:28:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134410
Content-Type: text/plain; charset="utf-8"

Bug fix releases: memcached 1.6.47 (proxy and SASL auth fixes) and
weechat 4.10.6 (memory leaks and /window scroll fixes).

Khem Raj (2):
  memcached: Upgrade 1.6.46 -> 1.6.47
  weechat: Upgrade 4.10.5 -> 4.10.6

 .../weechat/{weechat_4.10.5.bb => weechat_4.10.6.bb}            | 2 +-
 .../memcached/{memcached_1.6.46.bb => memcached_1.6.47.bb}      | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
 rename meta-networking/recipes-irc/weechat/{weechat_4.10.5.bb => weechat_4.10.6.bb} (95%)
 rename meta-networking/recipes-support/memcached/{memcached_1.6.46.bb => memcached_1.6.47.bb} (95%)

