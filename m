Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.102487.1797348445898237008
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 07:27:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=q3JpfxZC;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso1980696eec.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 07:27:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797348445; x=1797953245; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LNmdR0fwzif2u7p+cfMq0af3V25ldUVJ++u80mE/rEs=;
        b=q3JpfxZCO5h5fWLxQLyEau9vtJfexO2KWNDZVxXMgASzVPfEX4YBSGDdnTbUYDeG0q
         1TnQ11GbX5M3KOcrnRIQqxFP+zMG/vNJHqafYbs11JSKNM6qyG/BGvSW0lOh0R88MXR6
         DPpkbmkEaUbAwdHIlQklkQxP5JLf1i8R9AWielPBMS3xYOs7qeRHM1JfKYgaH0li8IRR
         hiQULFR6DAfoDmz4VZi5AKWNQQEtFUgXvkcXP6WSYUU/+j0o08RPn2E5uHem7FODnvmO
         CLTaSceaa/MCfHV/4oCHmTXANMNqy3pg3ZM6l+7qtG9DJDgxtrGiICtg/AfR2JNKk5n/
         xuWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348445; x=1797953245;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LNmdR0fwzif2u7p+cfMq0af3V25ldUVJ++u80mE/rEs=;
        b=MZbvsT0RhDRKJ1OBAv+QvBsYj1XsfFW1YhJDQIpdmcp61VMS2kPJO0uD3fUqSlhixo
         6WRDAJHs5sFbaN+ppXrHnTmVP22pkPCu5C79LMgRu5k0AYPjOSz8in4g1MSlt+Z4GqQX
         q383IEPf63HtwUVVW3VWbHBUS2VBUB+M4xrmLiJAoLgTprKNNwT05SyHxeGZxhtDHF1S
         vFJ+6NfTdBPKHDibxj/ED7zylx6WgEvUTgyLKBx9Im7X7UR2rmOj0Xhwhvszg0pU3HZY
         M8nPDFK2BKZo2HiufJG448KMVeHtng/HseR4W+NZ3FU3t4zTa+ypPacrlcHCPjtObQ0w
         H8ZA==
X-Gm-Message-State: AB4q+uHcrLvIkuGHeDXie7tDgXqEoF51GekHBdnSN1Y7gBmBk2nuFaAT
	HRq+2iZ3LL+mym86N4soc6P4AnJM+m4B1kfvg+sr+bl7W75Doi1ct64exYhXFHiVfWk=
X-Gm-Gg: AZFdTZcv5r2fsm0hykfcmaRcPD/2glypoxIrkd4QGm8uKKv3vjXoOs7IHa66aX2KNV6
	lzJleD6aAc6sPhhjgRuPxmqp7KLQv1b7vD9RCf+5GrbVB4RKVzuqGrbMKnj/+SQ2Afl10N6+2Bx
	bb57Vas/+AnIRQ8hKE0kjUQx30UViJOsfqcM3ghWMbXBwK79EuY/N+BWFzozzlgMvRKXHRKDnf6
	FyTk/J/9XAC6+ODTJO+jsEwDa8zskvD1G8xAJOHd1X6o0o3Lu4n4H3UmoKleZ3zjBNL5PSwqBgK
	iC79T0QF35MankROjcwDIKTWhcOLwZelYvionuE8iMei8jonXggH4L3yh6hic/4vDRA6R0htEEp
	AgbAoetvg5ZrT3UcDG1r4l5SfuRJHq1g/rslRbvGOftamQwV8qtYTjb+T4LkbfUWgf3dwF39ePv
	9wYJa95kmGk0q8XJmG/jEfv5D4W5aPdMbdmTnD+eSMPT6uR74LSj0N9kl10j5cPaBZpmqZ9YTwX
	saMt5sqn2w2oH6VG7mIoS8TeSyknfKhx6Txvm0DOFeoDqeyor2Eh3JiZ+MQz2AGnitn1bkH4uhA
	5d+D15ZCRS55X7M70EpA+RuUz0HtqTWpFX8jRw0x0KjBpdovjXqjwagIwn1zlvjktqgNg+Cv7Ez
	dRqSW4AglnoxMLvFdMqQ4Qm8weWyGbci2CPKARy90Sp9pqzhMZLL8z79l/ft4d2E8L60D7oipkA
	pw+JnQ6hDOdaldr6mrS9il12ZiJfzrXA7ukh0LEscmwSIgQlpz1d2RL86CDkgttsqrqWZYE+tXF
	qnABEZFJTSCo7MUX3hwuzNFRTtU8jHizNwkNs8wiImtkwoohIHUJ8+xB2Ib0BXovLfp8l89V1uR
	sWI+pnZTG9iomTmsugVQRfRY5Q==
X-Received: by 2002:a05:7300:4350:b0:387:4d80:eebf with SMTP id 5a478bee46e88-389fc804ef9mr13351049eec.5.1797348445173;
        Tue, 15 Dec 2026 07:27:25 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a99329sm5009653eec.29.2026.12.15.07.27.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:27:24 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 0/6] meta-python: Recipe upgrades
Date: Tue, 15 Dec 2026 07:27:17 -0800
Message-ID: <20261215152723.3934674-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 15:27:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134480
Content-Type: text/plain; charset="utf-8"

Point releases for python3-jsonpatch, pytest-env, redis, socketio,
uvicorn and wand.

The pytest-env and socketio patches apply on top of the 1.10.2 and
5.19.1 upgrades sent on 2026-12-14 ("meta-python: Recipe upgrades",
10 patches), which are not merged yet.

Built for qemux86-64 and tested in Yoe CI (qemux86-64, qemuarm64,
qemuriscv64 world builds and ptest images).

Khem Raj (6):
  python3-jsonpatch: Upgrade 1.48 -> 1.49
  python3-pytest-env: Upgrade 1.10.2 -> 1.11.0
  python3-redis: Upgrade 8.2.0 -> 8.2.1
  python3-socketio: Upgrade 5.19.1 -> 5.20.0
  python3-uvicorn: Upgrade 0.56.0 -> 0.57.0
  python3-wand: Upgrade 0.7.3 -> 0.7.4

 .../{python3-jsonpatch_1.48.bb => python3-jsonpatch_1.49.bb}    | 2 +-
 ...ython3-pytest-env_1.10.2.bb => python3-pytest-env_1.11.0.bb} | 2 +-
 .../python/{python3-redis_8.2.0.bb => python3-redis_8.2.1.bb}   | 2 +-
 .../{python3-socketio_5.19.1.bb => python3-socketio_5.20.0.bb}  | 2 +-
 .../{python3-uvicorn_0.56.0.bb => python3-uvicorn_0.57.0.bb}    | 2 +-
 .../python/{python3-wand_0.7.3.bb => python3-wand_0.7.4.bb}     | 2 +-
 6 files changed, 6 insertions(+), 6 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-jsonpatch_1.48.bb => python3-jsonpatch_1.49.bb} (81%)
 rename meta-python/recipes-devtools/python/{python3-pytest-env_1.10.2.bb => python3-pytest-env_1.11.0.bb} (87%)
 rename meta-python/recipes-devtools/python/{python3-redis_8.2.0.bb => python3-redis_8.2.1.bb} (86%)
 rename meta-python/recipes-devtools/python/{python3-socketio_5.19.1.bb => python3-socketio_5.20.0.bb} (88%)
 rename meta-python/recipes-devtools/python/{python3-uvicorn_0.56.0.bb => python3-uvicorn_0.57.0.bb} (92%)
 rename meta-python/recipes-devtools/python/{python3-wand_0.7.3.bb => python3-wand_0.7.4.bb} (89%)

