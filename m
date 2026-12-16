Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4979.1797401952620425400
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 22:19:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=iIceqYMG;
 spf=pass (domain: gmail.com, ip: 74.125.82.53, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5ffcf1681so2063603c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 22:19:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797401952; x=1798006752; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/TA06XcSfxVe09XCSxoBAk2+/1J7BY6PpVZu3BiVRWs=;
        b=iIceqYMGWdZhXpmk0XZs7mFzMAR8GJjcGi7BHD0jW3dlnYO3bIZSKir7FRyEZNpdmt
         km938uqojDTUwa4+b42h8khJKPC8ABOUb3zhpT1aWM+5eK8Mqg8FLpDWEoWVcPocFPYp
         Ly2fHpqK8POcXgxsfk0/RQFycjFqDsBZTLClZzHrxTyCnAYXI+syXDMq8Aqd7Okf0fEh
         6y9bjNxvnPZqf8LhFQzwo9m/6tmXzIpJmzuwodcuZxZnINhRAfASE4VroJK/VI6aVHUT
         nc8ARoifewCMMY9OkOP5LHl9TSSaWbbYlfsWM53Caj/uk/CTYpupNhQaD0SaegjQapd6
         rlnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401952; x=1798006752;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/TA06XcSfxVe09XCSxoBAk2+/1J7BY6PpVZu3BiVRWs=;
        b=pPrtPXGa6/bZ51DpRqdil4Mdp3M7huHhlMkR3NHIRDItUt9wyJnwBfzJKElEhvRRbd
         DUL4cvK+jXOy2Hb8DhyWYO1+y+1nVu9GHlA+r5w9XpMFmOlxtumn4eRlCA82T+SDXUUE
         V4CHW15G9TKYRPIJZr/dLBS82p0ySzPHQIeDgk546l+Ldx/nZTS4wpWrNo9Rvvn+JOar
         +m3ndaNbcJIo/i1aJMib7884F0FiF10kNLBxPm4H40KGONzATh4K4PvsFHlVYZeZBk9J
         iyqMl6h13ZzM1uCJQSCplsR/Sk5ZVJfuzSa94VWIAG2hnlVRgJVovVkuzAl3JL+cWAHD
         Qu6Q==
X-Gm-Message-State: AB4q+uFzhpjjwUGKGtJIBVDX6HSYMrfmRwAtx//vJQwiZiLkNhZUtL/+
	In/ALJ6Kkt+soqoOcpWklSkM60ZKUrzsz7ZGFQJVJAW7p98dCmNDq1qD42NTNbM9FDU=
X-Gm-Gg: AZFdTZfHzM2zn+u+Fnv6pveFqMzJhIs9LQ76qVIhiuid7PW9ehY5s/WgsVHMzfF5drK
	4Rf8RpCcEo3L/wzqIOqiBhrpcCZJqMktjrvReJPPHpkIYn5DlgiiqY9Q8QOsabEEfp5PynNV4pp
	Be49zVow4Eslsf1HrTXzFg2QOESII6U2g2uE+yUzP1CbuNy8/oR0nUVJqQPUM/1WmdNZzHgclxD
	7KHEQvwtfOvI91hB/00v9xdhOj98i0gLhRYxRFCSvtj+ZykIWPx8L6GY7juUTa0ch7GGS2lmnlZ
	4uTcVwB13lBPIc5GRHCrNm53wzm64ymeAoryrTUlZh3l3vTNNmzJo4MbOhLZAvHSswqK4KY3yo0
	QAnUYvr7pRSC5+Nt56EYYJ6Uw74EmbmbA99ZneFzjTenePEmJV2in9nECtCzT6Dnw8zfqhPgYHX
	AjO0p3lwLD3ND7RwllyGY98tkVUB4mYuRw76kNyeOb/J/KpoNU11WP9bmNbvlDW3fdjD1hIxush
	lwnzC5WoMxt2nSuN92s2nV642DLxFZi0B64y3TmvSBz+SF/vT2M58I/71bclL2QEm2hmj6Srj8D
	/CnqiknhKCiKI9LeEx5DMezXDu/7bLOBvk6Hp95CBtnUuElhc6TG85BhJfGA05nafJF9jt5wVJk
	NF3fPpXKma6vRaZmNSnrSJZyVmBcoZwn2o6ZM899ZJRUyg86hHw88zYy48EtiO0WAfZrE8NPpCK
	bC8nF9P1qR/AJeR0HlqjtUrIbaXQ6JFThiFXcgxCs3vkqLou7S+cDQwOf0LJoEI6LAUTMGdrbaO
	TxziRQJ+HAw6PDE86wf16dRCRSzKAOKOBftJndsnU0u5OcwGZXS2JJJdsjA4c75X4/AF3M/7o6k
	fOpSqws24Cd6+EHy7yt3jzLM2G4=
X-Received: by 2002:a05:7023:c9cb:10b0:1b7:721e:ebd0 with SMTP id a92af1059eb24-1b858793957mr1708525c88.16.1797401951821;
        Tue, 15 Dec 2026 22:19:11 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841bdb5csm8706429c88.9.2026.12.15.22.19.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:19:11 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 2/2] python3-pyjks: Use pycryptodome instead of pycryptodomex
Date: Tue, 15 Dec 2026 22:19:07 -0800
Message-ID: <20261216061907.144465-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216061907.144465-1-khem.raj@oss.qualcomm.com>
References: <20261216061907.144465-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 16 Dec 2026 06:19:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134513
Content-Type: text/plain; charset="utf-8"

oe-core dropped python3-pycryptodomex with the pycryptodome 4.x
upgrade; pycryptodome no longer releases the pycryptodomex variant
(Cryptodome namespace). pyjks then fails to build world with:

  ERROR: Nothing RPROVIDES 'python3-pycryptodomex'

pyjks has had no upstream release since 2020, so patch its imports to
the Crypto namespace; the DES3, HMAC and SHA modules it uses are all
still in pycryptodome 4.7.0. Depend on python3-pycryptodome.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...ycryptodome-instead-of-pycryptodomex.patch | 83 +++++++++++++++++++
 .../python/python3-pyjks_20.0.0.bb            |  4 +-
 2 files changed, 86 insertions(+), 1 deletion(-)
 create mode 100644 meta-python/recipes-devtools/python/python3-pyjks/0001-Use-pycryptodome-instead-of-pycryptodomex.patch

diff --git a/meta-python/recipes-devtools/python/python3-pyjks/0001-Use-pycryptodome-instead-of-pycryptodomex.patch b/meta-python/recipes-devtools/python/python3-pyjks/0001-Use-pycryptodome-instead-of-pycryptodomex.patch
new file mode 100644
index 0000000000..527df0346d
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-pyjks/0001-Use-pycryptodome-instead-of-pycryptodomex.patch
@@ -0,0 +1,83 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Tue, 15 Dec 2026 11:11:10 -0800
+Subject: [PATCH] Use pycryptodome instead of pycryptodomex
+
+pycryptodome 4.x no longer releases the pycryptodomex variant (the
+Cryptodome namespace); the library is only available as pycryptodome,
+under the Crypto namespace. Import from Crypto and depend on
+pycryptodome.
+
+Upstream-Status: Pending
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ jks/bks.py        | 2 +-
+ jks/rfc7292.py    | 2 +-
+ jks/sun_crypto.py | 2 +-
+ requirements.txt  | 2 +-
+ setup.py          | 2 +-
+ 5 files changed, 5 insertions(+), 5 deletions(-)
+
+diff --git a/jks/bks.py b/jks/bks.py
+index 6445fe2..597de76 100644
+--- a/jks/bks.py
++++ b/jks/bks.py
+@@ -3,7 +3,7 @@ import struct
+ import hashlib
+ from pyasn1.codec.ber import decoder
+ from pyasn1_modules import rfc5208, rfc2459
+-from Cryptodome.Hash import HMAC, SHA
++from Crypto.Hash import HMAC, SHA
+ 
+ from .util import *
+ from .jks import KeyStore, TrustedCertEntry
+diff --git a/jks/rfc7292.py b/jks/rfc7292.py
+index be8f9cf..9f5e810 100644
+--- a/jks/rfc7292.py
++++ b/jks/rfc7292.py
+@@ -3,7 +3,7 @@ from __future__ import print_function
+ import hashlib
+ import ctypes
+ from pyasn1.type import univ, namedtype
+-from Cryptodome.Cipher import DES3
++from Crypto.Cipher import DES3
+ from .util import xor_bytearrays, add_pkcs7_padding, strip_pkcs7_padding, BadDataLengthException
+ 
+ PBE_WITH_SHA1_AND_TRIPLE_DES_CBC_OID = (1,2,840,113549,1,12,1,3)
+diff --git a/jks/sun_crypto.py b/jks/sun_crypto.py
+index cbcb0c2..8773dc7 100644
+--- a/jks/sun_crypto.py
++++ b/jks/sun_crypto.py
+@@ -65,7 +65,7 @@ def jce_pbe_decrypt(data, password, salt, iteration_count):
+     """
+     key, iv = _jce_pbe_derive_key_and_iv(password, salt, iteration_count)
+ 
+-    from Cryptodome.Cipher import DES3
++    from Crypto.Cipher import DES3
+     des3 = DES3.new(key, DES3.MODE_CBC, IV=iv)
+     padded = des3.decrypt(data)
+ 
+diff --git a/requirements.txt b/requirements.txt
+index 27a9aca..5852abb 100644
+--- a/requirements.txt
++++ b/requirements.txt
+@@ -1,5 +1,5 @@
+ pyasn1==0.3.5
+ pyasn1_modules==0.0.8
+ javaobj-py3==0.2.1
+-pycryptodomex==3.4.5
++pycryptodome
+ twofish==0.3.0
+diff --git a/setup.py b/setup.py
+index 59cc041..46c48d4 100644
+--- a/setup.py
++++ b/setup.py
+@@ -57,7 +57,7 @@ setup(
+     install_requires=['pyasn1>=0.3.5',
+                       'pyasn1_modules',
+                       'javaobj-py3',
+-                      'pycryptodomex',
++                      'pycryptodome',
+                       'twofish'],
+     test_suite="tests.test_jks",
+ )
diff --git a/meta-python/recipes-devtools/python/python3-pyjks_20.0.0.bb b/meta-python/recipes-devtools/python/python3-pyjks_20.0.0.bb
index 0b8dde4b0e..3071885d91 100644
--- a/meta-python/recipes-devtools/python/python3-pyjks_20.0.0.bb
+++ b/meta-python/recipes-devtools/python/python3-pyjks_20.0.0.bb
@@ -6,6 +6,8 @@ HOMEPAGE = "https://github.com/kurtbrose/pyjks"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=9694d6cc724caf7f7386be88a4a81958"
 
+SRC_URI += "file://0001-Use-pycryptodome-instead-of-pycryptodomex.patch"
+
 SRC_URI[sha256sum] = "0378cec15fb11b2ed27ba54dad9fd987d48e6f62f49fcff138f5f7a8b312b044"
 
 inherit pypi setuptools3
@@ -14,7 +16,7 @@ RDEPENDS:${PN} = " \
     python3-javaobj-py3 \
     python3-pyasn1 \
     python3-pyasn1-modules \
-    python3-pycryptodomex \
+    python3-pycryptodome \
     python3-twofish \
 "
 
