Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13825.1796875488659036359
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 20:04:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=F9deUQiF;
 spf=pass (domain: gmail.com, ip: 74.125.82.45, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so395240c88.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 20:04:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796875488; x=1797480288; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ApJAOzgsiy/tYy6WG9pP9BxinZT420pJdt14JfW/vRc=;
        b=F9deUQiFumcMfNY9Tnfdy39Fv9Bu2pb86RD/JMJf/eDgdWpY3IW4zTPytc9CJ3i8Ye
         UrK53/prhcheYVu/eSnvLaGsHFv4uAO/v/JG+EoQ1Qjw5iqeU7giSgAS84vPebf6qceD
         BA9rh4gdOXpvPRcJwfQ1+RQa/sp8OB5my463oXRmArMZyJlY8me6emLHZTeo4UTeGVWR
         IjHZ7VJHxt7AYK/MQ5MHF4iVDYfV3JkwJk1nIg72VtH6/2Yiz0NjoDB0iU/EE8E/pKab
         //9dNjNcKRubyYMrwH+Wsg0zSxEuLl8Uc3U2E8r7qxxTftn2yyDQ4GSlNhdzO33pDfyQ
         cIqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796875488; x=1797480288;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ApJAOzgsiy/tYy6WG9pP9BxinZT420pJdt14JfW/vRc=;
        b=xlAoK81iTNby8tjx56vgpU/NE0v3s6+jXPeeT5oBHtiUdb048rF5ijLVzuxhQElpu2
         QLD2KOB7zu1DTncDrfzPl0rO7j4OIiOlQqlM7FnICITiOpCPuCCZ1CAAb/4oC/74lFvL
         sK1q9CUXw+SbvpOTsqfJyeZNlWlZOZK8XCqY1LzVEYsPSRqjgaCfiUcj2er1yQ+YwyNB
         Xeyvc+9m/KPYwKItf/noJ5au8Fr8zA/xTftUAf9tqnwW+e/q4YbRjpjCqFqq4d6L1yN6
         /2qcVLzwaWlfFaeHYmLrlSaErTmvcmvmEUb1tbIEc+AR5JZ2adEazWkYpXGB88YadO05
         x3dQ==
X-Gm-Message-State: AB4q+uFzqGAvPjx1dL/wlNf2+P2L/xqBaOshocFae1VipjESTyRIER9h
	mZcA4z54ePqENjKSp6SN+zKpeKHGLZyu1urFm93uZf0PN+wMMj23LdcflF/ljRZvoXow8g==
X-Gm-Gg: AZFdTZeNqrja3qNGEyp9LIBzjwPJm7p6g9vAiczWlYSyIAZom5vSJSBRXhX729/P3sN
	FdFvLFxG+vPv9X5uP5C5jjD1MHDo7kIU/x17J5WU6VEm9jae15H9/Dv2GnoNMPwtxSrdJ2PaY1D
	yB0T/v+4uAxLrIU/MGRClO7q4gJjkxDEqhPSzXzZG8j1XdAxL8U41YYhaOKbyotJMTcdLfD34Wr
	n9UjpKRvVYW1XaDI3f3vYQYq6CFT7UuENp0Ks/naX7fz908+/Mh9bftYZEqHUyWJpBzq8rwCKNN
	8ZwntwAI1c3U9H/PPq60B/RLyB2hfRVSsXpXRLhKD/YDpoW23aDVqM8eZUxlUL1mO9ZcUCGy9uO
	aQFjPL4lMBh/XIgmhSuwYRpKmtVyRuiXfXY9rbFUSkUCeMwcxWkCnNtiWPzdamQfZSyfvBkwklb
	xHY5X6GgjvgSFyj46D5rWOps9gDSUVZU5kphyEn9bzgrpIvAqdsSFkaKvdlLoSBwsB59NHIOwvi
	Yzd/84NKXPQQH6XF8Y/OJ3UH80nH/Jh7GJwJDNbkujOxBSsP4C3TjaTWXX4XrPjvJa5Qw7D41IL
	IDxmj3DxK1XkMqxoqKCRpivo4CDpb/es69kr+EBcNevr6GpKa4j25Gb1dAZGXgo7heZsVbakVI4
	3BfEKighxtlUc6hiHTTbq1OEg+xZmQ045+GSUAw++Wq6US4JQD+U44nUEFEyX4rXKRhUBmXN+Bi
	MNIMOuJot70+aUp+xcafPljRXZprZLEzZsApkMMXbnCRpZnYOUfEdQFTHVNMRnKik6mWYS6iN3N
	O9nMVlwZ8FFS79b/Dll89cB7enI/Zjw1xxMUHqP2qdtTHu3Y6QyIdhH+KRQ6ILNqg3mho2SsvlI
	fwLRe03HveuVJeS78ejW6gmvXQ==
X-Received: by 2002:a05:7301:6406:b0:385:fa10:ee3d with SMTP id 5a478bee46e88-389bc575578mr4006673eec.19.1796875487734;
        Wed, 09 Dec 2026 20:04:47 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befa229dsm15441673eec.17.2026.12.09.20.04.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:04:47 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 00/12] meta-python: Recipe upgrades
Date: Wed,  9 Dec 2026 20:04:34 -0800
Message-ID: <20261210040446.1701695-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 04:04:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134281
Content-Type: text/plain; charset="utf-8"

Point release upgrades. python3-parso 0.8.8 and python3-jedi 0.20.2 go
together; python3-google-auth refreshes its ptest skip patch.

Khem Raj (12):
  python3-fastapi: Upgrade 0.165.2 -> 0.166.0
  python3-filelock: Upgrade 4.3.3 -> 4.4.1
  python3-google-api-python-client: Upgrade 2.203.0 -> 2.204.0
  python3-google-auth: Upgrade 2.63.3 -> 2.63.4
  python3-parso: Upgrade 0.8.7 -> 0.8.8
  python3-jedi: Upgrade 0.20.1 -> 0.20.2
  python3-platformdirs: Upgrade 4.14.9 -> 4.14.10
  python3-pyproject-api: Upgrade 1.12.7 -> 1.13.0
  python3-pytest-env: Upgrade 1.9.0 -> 1.9.1
  python3-tox: Upgrade 4.67.21 -> 4.68.0
  python3-virtualenv: Upgrade 21.16.0 -> 21.17.0
  python3-zeroconf: Upgrade 0.154.0 -> 0.154.1

 ...pi_0.165.2.bb => python3-fastapi_0.166.0.bb} |  2 +-
 ...elock_4.3.3.bb => python3-filelock_4.4.1.bb} |  2 +-
 ...python3-google-api-python-client_2.204.0.bb} |  2 +-
 ...-auth-Skip-mTLS-tests-in-ptest-environ.patch | 17 +++++++----------
 ..._2.63.3.bb => python3-google-auth_2.63.4.bb} |  2 +-
 ...n3-jedi_0.20.1.bb => python3-jedi_0.20.2.bb} |  2 +-
 ...n3-parso_0.8.7.bb => python3-parso_0.8.8.bb} |  2 +-
 ....14.9.bb => python3-platformdirs_4.14.10.bb} |  2 +-
 ....12.7.bb => python3-pyproject-api_1.13.0.bb} |  2 +-
 ...env_1.9.0.bb => python3-pytest-env_1.9.1.bb} |  2 +-
 ...on3-tox_4.67.21.bb => python3-tox_4.68.0.bb} |  2 +-
 ...21.16.0.bb => python3-virtualenv_21.17.0.bb} |  2 +-
 ...f_0.154.0.bb => python3-zeroconf_0.154.1.bb} |  2 +-
 13 files changed, 19 insertions(+), 22 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-fastapi_0.165.2.bb => python3-fastapi_0.166.0.bb} (95%)
 rename meta-python/recipes-devtools/python/{python3-filelock_4.3.3.bb => python3-filelock_4.4.1.bb} (94%)
 rename meta-python/recipes-devtools/python/{python3-google-api-python-client_2.203.0.bb => python3-google-api-python-client_2.204.0.bb} (85%)
 rename meta-python/recipes-devtools/python/{python3-google-auth_2.63.3.bb => python3-google-auth_2.63.4.bb} (92%)
 rename meta-python/recipes-devtools/python/{python3-jedi_0.20.1.bb => python3-jedi_0.20.2.bb} (81%)
 rename meta-python/recipes-devtools/python/{python3-parso_0.8.7.bb => python3-parso_0.8.8.bb} (77%)
 rename meta-python/recipes-devtools/python/{python3-platformdirs_4.14.9.bb => python3-platformdirs_4.14.10.bb} (87%)
 rename meta-python/recipes-devtools/python/{python3-pyproject-api_1.12.7.bb => python3-pyproject-api_1.13.0.bb} (87%)
 rename meta-python/recipes-devtools/python/{python3-pytest-env_1.9.0.bb => python3-pytest-env_1.9.1.bb} (87%)
 rename meta-python/recipes-devtools/python/{python3-tox_4.67.21.bb => python3-tox_4.68.0.bb} (93%)
 rename meta-python/recipes-devtools/python/{python3-virtualenv_21.16.0.bb => python3-virtualenv_21.17.0.bb} (88%)
 rename meta-python/recipes-devtools/python/{python3-zeroconf_0.154.0.bb => python3-zeroconf_0.154.1.bb} (88%)

