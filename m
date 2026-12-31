Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.34428.1798721618409713784
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 04:53:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Legg2YPn;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38431138772so9566239eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 04:53:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721618; x=1799326418; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kxpmit7HHdXViXa2zQDUWxw0OoV6kwEO4Ts8cIyYtLU=;
        b=Legg2YPntkRoS7gSmGmUF/x65UdQCTugWHzShHOwnVZ+fhkYflCa3uVcrDyshUSvPe
         dL0rV4sVine3x5GmpvbQpiWWjo1TRVXfTC7OxCKb/zmGW9u0x+f8NgAAv51VcQKuCRyw
         swuPAj8k3ZNt2NnTFV2JkdAIWdfaEmBR7akEbqLNJDVfu4ZZJiz/aSo0LP/n+kDJTxNJ
         93jCOVEzFHZKnS0tOiso/BjAOdMu3oCqLclZYkkr7R/tXd8FbbWyj/RGwBtmzNDtM/+J
         nyub8kvX+eumamJ5SSA6O4neomHVuL4elthlbGzW23AEo0TrTKw5ZX83wz7Lukx5uH3V
         b6+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721618; x=1799326418;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kxpmit7HHdXViXa2zQDUWxw0OoV6kwEO4Ts8cIyYtLU=;
        b=z8nZnh8N/Fi3dY4YZ5jJyohG1VSlXMThRwRMfEgogpg/FLfijsjVUEk6/zvQQ823GK
         ZZHSjZ63Amd8CD3M9yddvn9swnoNLy0adxaR/o8xptp8+sDcZH6JjYI+D17vVMitHTZz
         S3LeiS3swWJMk1jhdvuVyZ6TpfKOHUjhPJnQdqFTVeUIarnO88lo/0C4Yue+xeh+bgqD
         d8rTL1YpLgFgTfBfXz88jGrvBkXkpNCpR8jcPQZzSMfuAQ4AW0/Afgx5vZhbsETK+lST
         mkj0AvIlX8dagcGzkJwQryx9583OLw2a46uVZ2ufiIQWOX2FGmI6rCxo5DOkJ8j4eOqt
         kULw==
X-Gm-Message-State: AB4q+uFomJzZCnHplGelOfsM5plFwqDRbnoFOlTqsIRfcnBR7JBYfK6r
	FkKTbiw6iZ5egPM25NAslZ/dXxMxprqx0i7H4F1u9v2oa1DnLge6pnsW9WTxIsKj+wM=
X-Gm-Gg: AZFdTZc+a3swEZmFC3uIycqJhdKMybnyeg2SNb4Jvfowa5VXe1xVOOZDLgEZYXhNdzk
	MK03UNdQldO9FxE/WJZ6/MSp0pDbJBxmliwM1LZaK/d3kiJma61IKWlOIOlGTH0qeFGhR1Z1I9d
	jYmgJuoSyAL/poPezrEv3kXUIaUKNUf1XJUvO6XFk41FKg/gF+WaoV+FXLLUqgcVCkU/w7l/dW7
	e9q4URilhgWLW6IudiQQHqcgTElxi6dkdZK65KoLXieQkaJpWgg4/NpIS3XK5H3OcEZrqDDedpI
	BmEGg9ouEQJN/h9hIYmA1Rf7aUhrYXpaYlcjohhL6jKcrnmuO3pyaWGxEJ2vvHBgf9fOf/z8M94
	3nElXuzq3UpmU7V7htIlcHrktW7Fm4OCKAWc91vLpRiGN5mYOswf0MUvOEVuXAmBkC0RkeAFRfu
	4BoZhwSPkRVh1ERSSDDaB9XLKVtTtjVu9RLeDFsO0hb9BM5GK1DS4qYGcKBn0yXA+ztePm6aAny
	6fQPPiIoGuUwchBFL86TW773wVYd+xNrV4iHBIKszNyjpRtSTjRyYz0okriW5ZvPZ35nz65qG3O
	KgVEyCYSTs7qhdfJdQ4KJtH9cIo39nbRPxiTBjV8g9worgACcvVr6nWkyA76YcVUGpfh3tBjNTI
	sRRMz2C/GcEIMP7o/lgEr6aq/HCp87Vj9z9lGjqEvdLCXQpke+yu/SRmIMe+Xyhk9ASimFrhTs4
	+izUpV4cfcuqVBAulasqDbyL3fRHMWBAMEENGdhB55h7/2Ggd6YgES7dw8fyyLyaQ15WtOzr1Ai
	HCnq8juI3Q8dhgCz/zynJzGUJOrmY/1SsLwWFQI+5PBN4viTlbs8TU7l2BLVlcMO9NeI4ZrtPXV
	QlljLAi74xzaRB8yoDbiu6kPdw==
X-Received: by 2002:a05:7300:434b:b0:38a:d694:e9b1 with SMTP id 5a478bee46e88-38b27905224mr39826166eec.18.1798721617771;
        Thu, 31 Dec 2026 04:53:37 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm65395548eec.14.2026.12.31.04.53.37
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:53:37 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 00/13] Python module upgrades
Date: Thu, 31 Dec 2026 04:53:23 -0800
Message-ID: <20261231125336.167904-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 12:53:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135221
Content-Type: text/plain; charset="utf-8"

anyio, cbor2, pikepdf and svglib have security fixes.

typeguard 4.8.0 checks more by default, so existing code can get new
errors.

The fastapi patch goes on top of "python3-fastapi: Upgrade 0.170.1 ->
0.170.2", which is on the list already.

Built for qemux86-64, qemuarm64 and qemuriscv64 with glibc and musl.
The ptests of cbor2, fastapi, invoke, jsbeautifier, pikepdf,
simple-websocket, typeguard and typer pass on qemux86-64 and qemuarm64
with both.

Khem Raj (13):
  python3-anyio: Upgrade 4.16.0 -> 4.17.0
  python3-cbor2: Upgrade 6.3.0 -> 6.4.0
  python3-fastapi: Upgrade 0.170.2 -> 0.170.8
  python3-invoke: Upgrade 3.0.3 -> 3.0.4
  python3-jsbeautifier: Upgrade 2.0.3 -> 2.1.0
  python3-passlib: Upgrade 1.9.6 -> 1.10.0
  python3-pikepdf: Upgrade 10.20.0 -> 10.20.1
  python3-regex: Upgrade 2026.12.31 -> 2026.12.32
  python3-simple-websocket: Upgrade 1.3.1 -> 1.3.2
  python3-svglib: Upgrade 2.6.0 -> 2.6.1
  python3-texttable: Upgrade 1.7.7 -> 1.7.8
  python3-typeguard: Upgrade 4.7.0 -> 4.8.0
  python3-typer: Upgrade 0.30.3 -> 0.35.0

 meta-python/recipes-core/images/meta-python-image-ptest.bb     | 1 +
 .../{python3-anyio_4.16.0.bb => python3-anyio_4.17.0.bb}       | 2 +-
 .../python/{python3-cbor2_6.3.0.bb => python3-cbor2_6.4.0.bb}  | 2 +-
 .../{python3-fastapi_0.170.2.bb => python3-fastapi_0.170.8.bb} | 2 +-
 .../{python3-invoke_3.0.3.bb => python3-invoke_3.0.4.bb}       | 2 +-
 ...on3-jsbeautifier_2.0.3.bb => python3-jsbeautifier_2.1.0.bb} | 2 +-
 .../{python3-passlib_1.9.6.bb => python3-passlib_1.10.0.bb}    | 3 ++-
 .../{python3-pikepdf_10.20.0.bb => python3-pikepdf_10.20.1.bb} | 2 +-
 ...python3-regex_2026.12.31.bb => python3-regex_2026.12.32.bb} | 2 +-
 ...le-websocket_1.3.1.bb => python3-simple-websocket_1.3.2.bb} | 2 +-
 .../{python3-svglib_2.6.0.bb => python3-svglib_2.6.1.bb}       | 2 +-
 .../{python3-texttable_1.7.7.bb => python3-texttable_1.7.8.bb} | 2 +-
 .../{python3-typeguard_4.7.0.bb => python3-typeguard_4.8.0.bb} | 3 ++-
 .../{python3-typer_0.30.3.bb => python3-typer_0.35.0.bb}       | 2 +-
 14 files changed, 16 insertions(+), 13 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-anyio_4.16.0.bb => python3-anyio_4.17.0.bb} (89%)
 rename meta-python/recipes-devtools/python/{python3-cbor2_6.3.0.bb => python3-cbor2_6.4.0.bb} (88%)
 rename meta-python/recipes-devtools/python/{python3-fastapi_0.170.2.bb => python3-fastapi_0.170.8.bb} (95%)
 rename meta-python/recipes-devtools/python/{python3-invoke_3.0.3.bb => python3-invoke_3.0.4.bb} (88%)
 rename meta-python/recipes-devtools/python/{python3-jsbeautifier_2.0.3.bb => python3-jsbeautifier_2.1.0.bb} (89%)
 rename meta-python/recipes-devtools/python/{python3-passlib_1.9.6.bb => python3-passlib_1.10.0.bb} (88%)
 rename meta-python/recipes-devtools/python/{python3-pikepdf_10.20.0.bb => python3-pikepdf_10.20.1.bb} (95%)
 rename meta-python/recipes-devtools/python/{python3-regex_2026.12.31.bb => python3-regex_2026.12.32.bb} (80%)
 rename meta-python/recipes-devtools/python/{python3-simple-websocket_1.3.1.bb => python3-simple-websocket_1.3.2.bb} (83%)
 rename meta-python/recipes-devtools/python/{python3-svglib_2.6.0.bb => python3-svglib_2.6.1.bb} (87%)
 rename meta-python/recipes-devtools/python/{python3-texttable_1.7.7.bb => python3-texttable_1.7.8.bb} (74%)
 rename meta-python/recipes-devtools/python/{python3-typeguard_4.7.0.bb => python3-typeguard_4.8.0.bb} (85%)
 rename meta-python/recipes-devtools/python/{python3-typer_0.30.3.bb => python3-typer_0.35.0.bb} (94%)

