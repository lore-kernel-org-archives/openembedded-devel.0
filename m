Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.25729.1798440321283213256
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:45:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ErGeGvoF;
 spf=pass (domain: gmail.com, ip: 74.125.82.171, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38acbc73b74so5041581eec.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:45:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440321; x=1799045121; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TBeFLmO9BUuKbvni7bh5gnwQqrKWhaabt44w1DQrKMo=;
        b=ErGeGvoFR/4YjNCw9FEFvpYTGJCGR4IiqFMpZBDYxolc//4F2Rt4pBiz2IXDuRtJFr
         IwMn6RqODmC0UbjI3or2N4tIHfJ2KUCBs8l2vjBLYHFQIHAaIDzOvKg5i4IDLAbX+3Sk
         rQUMIyC1nLltfgt2NvLZieRpqr4zYkcJB6Dlk6X2BYtyVy1BuFFTEKZ7fISb7KRSfQFj
         F8l1ZSLneZgydvl22bnszVjxcYUbxBafRP1kZ/UANOcAeyfWWuQYwzrB3aWrlQp6ETQz
         FzVHlWcaZgEySUJUy/Z9KHDgLpTz6b68FSM0GISG+W96xrMFLyIeEaKFsZIN1xNmKO6S
         pM/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440321; x=1799045121;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TBeFLmO9BUuKbvni7bh5gnwQqrKWhaabt44w1DQrKMo=;
        b=v+gUPxCD/edzaQa7j+y2eBon/HU+FGYcGDnZfnmnUOsCkfdhQvrxbVOS0a7c7tdAAt
         5QmS8Qq6Nikk552gHs1/Z32GJdKDobwvF0Cf9/b7EAnrlPnhD85rTsg40XTHjWe83aSN
         c0rsRFs83b85JrqK3X85fWJHM+gvcWdFm9UTWhhJ1CMDZhIUBvcA32Ii4vr9axDCXpdU
         jlDKgiZfli0SwWyrJX+szb1nrhym4MqUSk8DHPjAZEpY6DEiX9dBq0mn+hAqtqoKBmym
         o3WAt0xUSbMr4H5W3K09nJffS+Bf0t6vIINwqCWr9QVhqDdS/8FclP24kAVBiFb8m959
         ycQw==
X-Gm-Message-State: AB4q+uEN769H0Maa16R95OJqyxEXB4Veik7bblL3sxqNDZggWe2M7iOO
	YT6YsQnbHlAfBbu1NbSKywhkU5PFBBmKV8B4ptUvi5+ld+W77G8FxHudaVLA8luKALw=
X-Gm-Gg: AZFdTZc4VJ6LdBhkRRjuyajJzwFr5bv2CEraauysTPPL+/tpMHc2khMNa9g+Lu6ir7q
	VORxfc/RgyNx/Oq5H9bTOO7ORXjJq4pEVBQcbw56M9Zcqk0YW2RnkX+cvVa8xQGXV7w4adXtADq
	TUDcKRpQXEKdoU0ltZktvU0o0up72h3TsfGPuEgwGJ0M5H4e+7CvuLNJck3F981qfU1OF6JS1Qh
	2JGovHahxka0S8PYS059qhBSB2WpaYK9eele78DGRXuabs8wFRQnNrtONsPao63Qq0wyKNHqmnq
	nwWdq/iIpD7CJKa9NoPYGkBG4sjDcPBlOIovbS17RjMZyuT3cryXswUePBHCNt6mVDkrceKYhpg
	Ck0UFu61zMet7VeqJpJdaQ6sgO0B7ppyOv+dvmJuVenqyTBQnQgVqi5TsjmEll33AYgQcYIkDRt
	rRQhiaj6Cn+E4g/cwNJkZMJ3hgXNSVBeWgeZG8iJs1GgWX8OzNJIWogoZe/dH80n8rZ8J/qmGMl
	qPhsJF6BFLhhlj5CAc9BBYgjbTeK/u88NFLQYphcEJCba2m3drZt8Vp5bgE2+QuuDpY4NlvAzDQ
	OxQrwatADdYMwOKHkdlWy65MAWbhxBrjwflQr+VhjJ/TycPnwxv+NaCfjrs4UgsXf76LZY0FBqX
	F6cjwE2jZLAx+ByZHmzgY4U+g/gq0kh8Q9bjC0nL+Vdym+gS2FXLk4kPveH63chtBOjt6qDTL86
	jtdGfWHy6xB3lYdPPmrFnzpQYkdrNmfXDp6NtbF4XrmtPzTi1eytreFkN4dcGZJfbw/UB7ynYca
	EZK0oEQNBdWdw4ellEzVFgva71a4Oz3LqrJEPcvrJV+f/kmR7fE80hpKN5+Wt9rRbKZbB7U2oKb
	CsVc+ftLYol7oa0H78WVowCqCw==
X-Received: by 2002:a05:7300:b597:b0:38a:adc5:4053 with SMTP id 5a478bee46e88-38b27a7cd2dmr31197955eec.12.1798440320605;
        Sun, 27 Dec 2026 22:45:20 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm63494087eec.3.2026.12.27.22.45.19
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:45:20 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 0/2] meta-python: Upgrade fastapi and regex
Date: Sun, 27 Dec 2026 22:45:16 -0800
Message-ID: <20261228064518.1121396-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:45:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135119
Content-Type: text/plain; charset="utf-8"

The series applies on master-next 3e94c60c03. It needs the upgrades of
both recipes that are queued there (fastapi 0.168.5, regex 2026.12.25).

Built in Yoe CI (glibc and musl world builds, ptest runs).

Khem Raj (2):
  python3-fastapi: Upgrade 0.168.5 -> 0.169.0
  python3-regex: Upgrade 2026.12.25 -> 2026.12.28

 .../{python3-fastapi_0.168.5.bb => python3-fastapi_0.169.0.bb}  | 2 +-
 ...{python3-regex_2026.12.25.bb => python3-regex_2026.12.28.bb} | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-fastapi_0.168.5.bb => python3-fastapi_0.169.0.bb} (95%)
 rename meta-python/recipes-devtools/python/{python3-regex_2026.12.25.bb => python3-regex_2026.12.28.bb} (80%)

