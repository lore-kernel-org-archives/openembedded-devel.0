Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.32566.1797073462760049965
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 03:04:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=MogPaiNH;
 spf=pass (domain: gmail.com, ip: 74.125.82.44, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-15ea896ddc8so2444926c88.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 03:04:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073462; x=1797678262; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yk8Z09CmF7i/hAPr4Tgfz/pAakTYvr4TNWa0+TxzXMc=;
        b=MogPaiNHacYer/dyKJk1CDBS3ldAkIaMgnJYqEp9Vm0Jp4W2pYCHmmqAvtoBqXb5I5
         irZE3QSb+ZVJ9cjrJsn3X6RxBeVQEemuQZUjxmvNk8j8yeTuK6Dl6G5F6JEJ6mcLi5ag
         VOAKaJY0G+Zy0P7dKx0B2veGCiSxFH+0irrX49SrOOgnm6bTAXWc5zlvcsIltYxLEc3g
         qos/5hVg+kZMxZ1CIq/aspetI28yrN0py7ZKsImpYweNaOHb6PkMis4C1BRJ4N8UMF85
         VCHGLo/fjlPfZcNK0pIi0itiKBVmmUKQBl5r4CSRngC2pLH7n4O79RqQachcau67+6AV
         AXfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073462; x=1797678262;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yk8Z09CmF7i/hAPr4Tgfz/pAakTYvr4TNWa0+TxzXMc=;
        b=YzQCOAwFd9FEkJoRdtnHu68q7/cGxOJPQd9a1E3ewW4FTQBvCIWpM2RvtMIdgJj/kc
         2RcSG2X87C69vBI/u8r1uEwT3Oj1QYl2K0k7+exyJQahOtHFiqLRVskS8gOnZcvNxucI
         jeo9HwOaJm8e+lBR6XjlSCVNDzrfEXuRxVu0qEtf0arpWbHXzEx/rmLNixa4Vgv6Qzof
         2dArEQ+qDc+ggaW//errYC0OrpHZVd/iISG3MIwBhOJkBTWz1OFFap8Lbk9+Df/HpPNm
         XPb7obhzjfC1/vhC8EAeFJXlHEGCi4+k4tt/Kets6HsxGlDEKtcFwiWM9Om38usDsuc6
         mpcQ==
X-Gm-Message-State: AB4q+uF1uNcTmTat5RN3TRZh/KmhGDDhBX2S71+O1TU9oTZAqc0wWCe1
	uakto1w8OCzj7vQQvHBEnWlg4LrAZjMd9tDkaRzqvVbg+Sf2olD0BOIDQeqmr8QsKNI=
X-Gm-Gg: AZFdTZcfUI1xKqL71ohLf4eMtQvIZdXOByuaWCEinj0BOwmJmSADOMtZXFuyupr29ew
	n0qZoWQgI6Blm0QunDTs0HFgGPWVOOlj8/jKQeYKwEvUDvXVu0fLz5JMFXThS0veAVBJAOrhfK4
	FK6xcKe4LZHQmCZJH2IT8PT6W1gnucljj//4Kqmc1Uuf3iBgKANqJV22ZFY+Hrw5hQRFNJvOMKc
	xK2SErc92eenshjoRei3ySaR6ngzjbidH9+SDKG56g72a7hLSrXbzTMnXnfjs+Ory0yqSoa9FFO
	3JJYPBdKPw0nqxGWXVWXO+FuL+qgXaWVY1RzDteJnCAFxQKUGp0iwbOX4fUf94mbskGaTVmzn1L
	PR1nG3D8IL23rnjfiGZYU2AGQm4LJpKbW7BAZMiBFuIApTk62AFORYJ0fJlrwtdirfhDfkueDB1
	y1HIhek8GA/WCAxE7wfYcMwKsekR7Ag63cj2fP+VHEDH5v1gxYRtRw3f4Zwy6d9yPIVGLXjhU3d
	D7h1IkK13bDsR4QnNZmU9FLAQUGu4Vax/BBu5KKCVg7PqFI4f8g0b3ooFvUggrvqRiJxhshuh0q
	R3YeRnasHIe2blMbVoyLdQsrXMZuVq3nebOFQIT6WB07q4Rck/3TafW9cvk0+urp20P7YOUBFeh
	aWRXhD3Zoo4ulU6BrmXxzdhEb4/Ae9ZJ+8wCkQL1O2AaE8OMHZRMjZk5AZ81oE5f35FIuDo3WT+
	GLMbsso1jSes3m9ocepu14o3+j8qcPe9iq1B86NY+wu+zcsvs+uzscyCPnyXEwTlTT5rFwjnPv7
	Xj8W7PmlU6y1nacS+rkeRsERQJieOfuXNBkoKVxDhNkQp/iKnLvJR8ipKfTCoaTswu/I64Oq15O
	TW2/MrE3Q9XmHys2DNA+CJeXWw==
X-Received: by 2002:a05:7300:2326:b0:386:c4bd:7ff0 with SMTP id 5a478bee46e88-389fc921440mr596259eec.13.1797073461964;
        Sat, 12 Dec 2026 03:04:21 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76daffdsm7474970eec.19.2026.12.12.03.04.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:04:21 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-multimedia][PATCH 0/2] meta-multimedia: Upgrade libmpdclient and mpd
Date: Sat, 12 Dec 2026 03:04:17 -0800
Message-ID: <20261212110419.3650853-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 11:04:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134356
Content-Type: text/plain; charset="utf-8"

Bug fix releases: libmpdclient 2.28 (song/status parsing fixes) and
mpd 0.25.2 (queue, fingerprint and sticker fixes, stricter argument
validation).

Khem Raj (2):
  libmpdclient: Upgrade 2.27 -> 2.28
  mpd: Upgrade 0.25.1 -> 0.25.2

 .../musicpd/{libmpdclient_2.27.bb => libmpdclient_2.28.bb}      | 2 +-
 .../recipes-multimedia/musicpd/{mpd_0.25.1.bb => mpd_0.25.2.bb} | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
 rename meta-multimedia/recipes-multimedia/musicpd/{libmpdclient_2.27.bb => libmpdclient_2.28.bb} (91%)
 rename meta-multimedia/recipes-multimedia/musicpd/{mpd_0.25.1.bb => mpd_0.25.2.bb} (98%)

