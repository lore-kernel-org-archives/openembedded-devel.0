Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.70375.1797233320263707991
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 13 Dec 2026 23:28:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=fjzJDOq7;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a18d15c4cso979421eec.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 13 Dec 2026 23:28:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797233320; x=1797838120; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jKWcUqnnlbTf+M/94b+EgyG7nL+gVabVU4/jig/aSJw=;
        b=fjzJDOq7yKcmJJHgQa+ADMnnWJzV86H4SLqx1UpXvyb5yUX6X8PTOgfzd2egxCcZJ6
         PEEe1p1BzMMI9/wId81fJrs5oXANqQer1+l6iDK0X1Sfv+kC3SPh7avZ8lp5YG5hOlU7
         y6ku/ok3vDrfFZYUTOZ4eSpE/E+f2xE31H5YSDrwOsEC0seJBIhZFU06cv+KYVlPwMrf
         JfcfyFgPTQxaQ0tDnDKNzlRVD/dlCCc0CiGRqah1XsUohPizno28d/gJIDBCV756Wq0m
         dv/uDLM75KK19Q1wT4mlZZ07CeR0GR7/JmagcVaNkfJT9jP5MlnddP2U42IvkurIYCWd
         8jYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797233320; x=1797838120;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jKWcUqnnlbTf+M/94b+EgyG7nL+gVabVU4/jig/aSJw=;
        b=dT7N8v0KViVYeC6VtTM/WgEHwhvrjbbGYF6Fnlgt2Pxat+TxMTrtA4f7b7LtHFA1+9
         MEYgE1RNIy3ZJR5nwboRW6YO77dnn++WeiK6+TG1uJYUYP3quPaYmYEcgWrwY3lbiVCk
         LLc9tGlwcuuHEb/6PXJWO/Y98kPLr1/b1mSJHjmj98WYE/tFcEYqTKLmQdOuCLJGIQDQ
         7c7aE32SipCIDaBiGRqVdmTiRkBskM7iV+8/fb1u30wHKXvF5M6F6EYQDvXnu4peq8ah
         j8T28LkWLvCxGvyzhst4IZjuHuNtf4ezu+R8zATiBhtm1wU3tR74UO91V1CrX2kpPeO0
         7RjQ==
X-Gm-Message-State: APuU4Z+Ku44MJHJz1WVJ8X8r5qyXZaCgGebIBssBhmmQuG0+XX4WSpZn
	IQLG0TPvrEICxW9BZ3h/XkovhfW/Ra8SLeY2p7h7n/k1wFu67RBRr6dHsfgYOkwn+ZmissNU
X-Gm-Gg: AZFdTZejV31viPQ4iLWg+W4Pt8I4IO1v3XI6R6KsraqhAm1drm5mXZV8MyXEQQULRgF
	QAwux6QwUDaj4+tg1A5qcUkaYwkEfc+a2M84V2K36TuJ4BLLJkYohLukAt82ZqOjJqKJcgN+sCl
	5jD9lSJftDOZIIRMuxaEYaEem0dxauhAkH/1gko1OSuCEi20ReyDBYO2hqu/sSL4oAzqqj3GRWZ
	Va/g99VIX+gD6byOb33GlTjpGwvMlJZfE+3xGF1JOH4tTdLyz88u1KHrRddrlAE9LaFOYcRi14W
	sinTHTMJB6UQ2eiOIaFJ5pxoRLhjt31BuiBqCXyArIG6l05hPAHIsfPbLGmSe6f6S0pqmZCfHrX
	7KeaVtadwaBtGLxEDFONai1b83acvJ43FVAZiYK1I7M1MPk22mdkQQ5UiTnzS4gQvASqefcNvzg
	BxnJerIQOGZ3YvmG6Z81cwyDe2HzbqsvfKF9M2+/XCCj5gBVPQLSOflojbM4+p1+S9BTwR4AzNW
	PHhHzVniJYW4G3yImZOwnPJnKvZK7UnQmaG7bDEgQRaUmrU7He+HwygvSvadB0YMZDrd5RIGKX3
	8x0fHwO0ikD4pF2oClPZ/yTwdob4htdYHDzZgJ55QVxBC5T6cvRBFsLPOffCR0TtuWfcZuG4F47
	frs6P28RleTUPEk5YcsMpyr8n6yjzApVkb2EEflvAUkJYrmqgNkWY5+r3VZugInF38I7QYyNzbm
	lz7KuzWTJQVUaloxMJiVcHBQo9UIxYcu2+SuYwKPzL5L1dMWsRMsGlHqa0rZfrJW0BKzGHNcELw
	LcNe0Mv3PCw7SsoN3rZ4XAKbuFDsmwdIlhoAvGOKPDV32+NQCT3ATUD6fco8U976x2hUgGPE/Mj
	3lwo/BZ2VhX6irryAK/spQmokg==
X-Received: by 2002:a05:7300:1485:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-389f63c2acemr7240730eec.14.1797233319433;
        Sun, 13 Dec 2026 23:28:39 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7d6sm23687889eec.5.2026.12.13.23.28.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:28:38 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 00/10] meta-python: Recipe upgrades
Date: Sun, 13 Dec 2026 23:28:27 -0800
Message-ID: <20261214072837.1844204-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 07:28:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134416
Content-Type: text/plain; charset="utf-8"

Point releases. python3-pyroute2 0.9.8 fixes a remote code execution
issue in its plan9 server.

python3-filelock, python3-pytest-env and python3-virtualenv apply on top
of the meta-python series sent on 2026-12-13 (filelock 4.5.1,
pytest-env 1.10.1, virtualenv 21.17.4).

Khem Raj (10):
  python3-filelock: Upgrade 4.5.1 -> 4.5.3
  python3-icecream: Upgrade 2.3.0 -> 2.3.1
  python3-inline-snapshot: Upgrade 0.37.1 -> 0.38.0
  python3-pyproject-api: Upgrade 1.13.0 -> 1.14.0
  python3-pyroute2: Upgrade 0.9.7 -> 0.9.8
  python3-pytest-env: Upgrade 1.10.1 -> 1.10.2
  python3-socketio: Upgrade 5.19.0 -> 5.19.1
  python3-tox: Upgrade 4.68.3 -> 4.68.4
  python3-virtualenv: Upgrade 21.17.4 -> 21.17.5
  python3-xlsxwriter: Upgrade 3.3.5 -> 3.3.6

 .../{python3-filelock_4.5.1.bb => python3-filelock_4.5.3.bb}    | 2 +-
 .../{python3-icecream_2.3.0.bb => python3-icecream_2.3.1.bb}    | 2 +-
 ...ine-snapshot_0.37.1.bb => python3-inline-snapshot_0.38.0.bb} | 2 +-
 ...-pyproject-api_1.13.0.bb => python3-pyproject-api_1.14.0.bb} | 2 +-
 .../{python3-pyroute2_0.9.7.bb => python3-pyroute2_0.9.8.bb}    | 2 +-
 ...ython3-pytest-env_1.10.1.bb => python3-pytest-env_1.10.2.bb} | 2 +-
 .../{python3-socketio_5.19.0.bb => python3-socketio_5.19.1.bb}  | 2 +-
 .../python/{python3-tox_4.68.3.bb => python3-tox_4.68.4.bb}     | 2 +-
 ...hon3-virtualenv_21.17.4.bb => python3-virtualenv_21.17.5.bb} | 2 +-
 ...{python3-xlsxwriter_3.3.5.bb => python3-xlsxwriter_3.3.6.bb} | 2 +-
 10 files changed, 10 insertions(+), 10 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-filelock_4.5.1.bb => python3-filelock_4.5.3.bb} (94%)
 rename meta-python/recipes-devtools/python/{python3-icecream_2.3.0.bb => python3-icecream_2.3.1.bb} (84%)
 rename meta-python/recipes-devtools/python/{python3-inline-snapshot_0.37.1.bb => python3-inline-snapshot_0.38.0.bb} (87%)
 rename meta-python/recipes-devtools/python/{python3-pyproject-api_1.13.0.bb => python3-pyproject-api_1.14.0.bb} (87%)
 rename meta-python/recipes-devtools/python/{python3-pyroute2_0.9.7.bb => python3-pyroute2_0.9.8.bb} (94%)
 rename meta-python/recipes-devtools/python/{python3-pytest-env_1.10.1.bb => python3-pytest-env_1.10.2.bb} (87%)
 rename meta-python/recipes-devtools/python/{python3-socketio_5.19.0.bb => python3-socketio_5.19.1.bb} (88%)
 rename meta-python/recipes-devtools/python/{python3-tox_4.68.3.bb => python3-tox_4.68.4.bb} (93%)
 rename meta-python/recipes-devtools/python/{python3-virtualenv_21.17.4.bb => python3-virtualenv_21.17.5.bb} (88%)
 rename meta-python/recipes-devtools/python/{python3-xlsxwriter_3.3.5.bb => python3-xlsxwriter_3.3.6.bb} (82%)

