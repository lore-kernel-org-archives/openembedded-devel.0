Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12450.1796738064344655228
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 08 Dec 2026 05:54:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=nmXTUGOf;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33fb4680717so5899757eec.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 05:54:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796738064; x=1797342864; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cf3wsZKFYrqkgakMZXoJV7KWNTiIxmvBjOTzrJJQvIc=;
        b=nmXTUGOfVxO/0gHtjQnZtRg72IMKYh8+F2vcZgbe2q9b/DPPhpbBLm4FcvYyiC7Fq9
         uv1f+tsxs12IVt0CXEx73HLfkjbD9ciB1ZCxcH+H/PmhTJx1mMDTybIhwD+oqPnczsGM
         nUftbyYuFhgAbTUecJlRcdcVKL7SgiAvmO+IsXh2jvgncfqFRcoXbevK5iRZd6LYdfFd
         mSNAAPccp0f7x0cjrahBXVC0LL1oCzk+rajqAucaNaAeT4Wnq1u3bzP5bmq/NWua5fBH
         I4LBP7ozhi7IBDI7Pp0bRvV465tMz3NgC7Gi9udTIBlQSBxeOPOfxvxYMm3htiK1kNem
         F7vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738064; x=1797342864;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cf3wsZKFYrqkgakMZXoJV7KWNTiIxmvBjOTzrJJQvIc=;
        b=OuXj3xjNZPRuIs62HFYPSYCF6ZlqwWhti3j2O6Xx6iskocL2G+yH3edCB0UB8+lBE6
         CwCpt1oXIGGivtCMrLb+iOFHFolej89HonUK5jdrTLsgIBnBleRqDDUVj6bPxipIk2HP
         2mtFEZJnzdkG8NRNSJ8nr/pgAFbm4Zfg3RM9z96pIOBNEzJHLf7lVG3fWM6B3Uv8v5aB
         RtjGPyyRdzuPDML0OMSu+z/fAqrxdOd0LpwnWneA6U/lozLQDhoeuA7enY8Qu9qXs84A
         gxHQeoO6v0JGikz3wB+jiacNLZYs+IymXqWA/VJfnJM3KfFrKAJf5+u4aiyTb6xhYsQA
         DCZQ==
X-Gm-Message-State: AB4q+uGJfpoGc5aoHcEwZB2IqH9xTK3S88qAI25GE4/O5cMwIUBAC/ph
	N0Gh6FPcRe9zIEJi5QrXhQ0balXuQsA57G/b5Y2Q+fOnCUzLh4uhBpLuCn4j7kcTHgE=
X-Gm-Gg: AZFdTZd9A7BvSx0OjwkPXsjzqeixEdyp648PkN4qYwQYDVGLy/1VpWjjnehHEoG5Wsn
	050T14jrsziJDHr6qTvFyA76qLxOja7uIYg8/q1MeLMdUBO3XuoKpEgN5iVTwShr9chTLuzl3xn
	cfnOaNU14bReauKTNyF3M3kCB+M38r488refsuKmg4o81tVJqRTcW16TSVJz2lauVzCRpQl+UDK
	8areogOysPpRYxZXoX9K1NV9p7lcnshfC5voINYKKoxpExNVQw3rB5BEDghI1fAoHo87WJ7TVfH
	sfhgaqX2YR6HZeIYT/Vn56RqnBRBfT4sz61L7rHUtDhd18z6EvlccKKy79TFhJH9kAP+frdSAk3
	rEwE+2TAZuRFeGeBDGyTKIp1z/vOH5N0n5h1Ak9gnQ48U9XhdiEZvWERmE6kLT9iwVGEvqSqpjY
	CmmCTJGY4pFNopufYZe15aGYaTrAuBGrFcN7BAC0ulqnVDM3J1LWf37ZsOePAseAHUlQz+o9NOB
	HgTdmV178HKNBsxythHW6ky93LkjRwODx1h2hbAsOck7vIzusgk8m2n90T90bYDy67slnbjJ0iP
	/HLrPFdqBGnPuYu6Ym/frXqGQXYtIJ3B9pqf5dE20qIL6C2hMRIjFUZrHBJkauT3/lRTuTiJYik
	iFv9OKLOvuPnbw4f2MFwErR2hs6Vs494cx0QPXHoFYWh7jom+tCBV7bvr/j8cC7MxM7gDLD1EKF
	2Rpnouv+hI1ZoBtAbW9qST2uWZ3B33ju9eQtUOy+MFZVdcsdt6yFf170lgq5uv3vfN0tyXspjlo
	Q62TbwZFGr4N6vDU3c2POX+3bpttx/ZvVNRrrUcjpiPRUsRHJTMuQLfJZ0ANVmtNoPQlZnxynuM
	k7YFvjDjXv6g14AzQ6TSYycRaw==
X-Received: by 2002:a05:693c:6209:b0:386:ad3b:a48a with SMTP id 5a478bee46e88-38751fc5a67mr15523930eec.5.1796738063283;
        Tue, 08 Dec 2026 05:54:23 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm81767621eec.7.2026.12.08.05.54.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:54:22 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH] python3-trustme: fix certificates without identities with cryptography 51
Date: Tue,  8 Dec 2026 05:54:21 -0800
Message-ID: <20261208135421.3655531-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 13:54:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134233
Content-Type: text/plain; charset="utf-8"

python3-cryptography 51 rejects an empty SubjectAlternativeName with
"ValueError: general_names must be a non-empty list". trustme 1.2.1
always adds the extension, so issue_cert() with only a common name
fails, and the test_CN ptest fails. Upstream main has the same code.

Carry the fix submitted upstream, which adds the extension only when
identities are given. The sdist has CRLF line endings, so inherit
dos2unix for the two patched files to keep the patch plain LF; a patch
to CRLF files does not survive git am.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...ectAltName-when-there-are-identities.patch | 73 +++++++++++++++++++
 .../python/python3-trustme_1.2.1.bb           |  9 ++-
 2 files changed, 81 insertions(+), 1 deletion(-)
 create mode 100644 meta-python/recipes-devtools/python/python3-trustme/0001-Only-add-subjectAltName-when-there-are-identities.patch

diff --git a/meta-python/recipes-devtools/python/python3-trustme/0001-Only-add-subjectAltName-when-there-are-identities.patch b/meta-python/recipes-devtools/python/python3-trustme/0001-Only-add-subjectAltName-when-there-are-identities.patch
new file mode 100644
index 0000000000..ecac040c31
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-trustme/0001-Only-add-subjectAltName-when-there-are-identities.patch
@@ -0,0 +1,73 @@
+From 1f854aed41ad3c66bf7bf36896b9f77345fd8883 Mon Sep 17 00:00:00 2001
+From: Khem Raj <raj.khem@gmail.com>
+Date: Tue, 8 Dec 2026 05:31:28 -0800
+Subject: [PATCH] Only add subjectAltName when there are identities
+
+issue_cert(common_name=...) without any identities added a
+subjectAltName extension with an empty GeneralNames list. RFC 5280
+4.2.1.6 requires at least one name there, and cryptography 51.0.0 now
+enforces it: SubjectAlternativeName([]) raises
+
+  ValueError: general_names must be a non-empty list
+
+so issuing a common-name-only certificate fails, as test_CN shows.
+
+Add the extension only when identities are given, and check in test_CN
+that a common-name-only certificate has no subjectAltName.
+
+Upstream-Status: Submitted [https://github.com/python-trio/trustme/pull/732]
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ src/trustme/__init__.py | 12 +++++++++---
+ tests/test_trustme.py   |  3 +++
+ 2 files changed, 12 insertions(+), 3 deletions(-)
+
+diff --git a/src/trustme/__init__.py b/src/trustme/__init__.py
+index 1040892..e54c127 100644
+--- a/src/trustme/__init__.py
++++ b/src/trustme/__init__.py
+@@ -391,7 +391,7 @@ class CA:
+             ski_ext.value
+         )
+ 
+-        cert = (
++        builder = (
+             _cert_builder_common(
+                 _name(
+                     organization_unit_name or "Testing cert #" + random_text(),
+@@ -408,13 +408,19 @@ class CA:
+                 critical=True,
+             )
+             .add_extension(aki, critical=False)
+-            .add_extension(
++        )
++        # An empty subjectAltName is invalid (RFC 5280 4.2.1.6), and
++        # cryptography >= 51 refuses to build one, so only add it when there
++        # are identities to put in it.
++        if identities:
++            builder = builder.add_extension(
+                 x509.SubjectAlternativeName(
+                     [_identity_string_to_x509(ident) for ident in identities]
+                 ),
+                 critical=True,
+             )
+-            .add_extension(
++        cert = (
++            builder.add_extension(
+                 x509.KeyUsage(
+                     digital_signature=True,
+                     content_commitment=False,
+diff --git a/tests/test_trustme.py b/tests/test_trustme.py
+index 93275bc..e089953 100644
+--- a/tests/test_trustme.py
++++ b/tests/test_trustme.py
+@@ -491,6 +491,9 @@ def test_CN() -> None:
+     cert = x509.load_pem_x509_certificate(pem)
+     common_names = cert.subject.get_attributes_for_oid(x509.oid.NameOID.COMMON_NAME)
+     assert common_names[0].value == "woo"
++    # ...and has no subjectAltName, since an empty one is invalid
++    with pytest.raises(x509.ExtensionNotFound):
++        cert.extensions.get_extension_for_class(x509.SubjectAlternativeName)
+ 
+     # Common name + SAN
+     pem = ca.issue_cert("example.com", common_name="woo").cert_chain_pems[0].bytes()
diff --git a/meta-python/recipes-devtools/python/python3-trustme_1.2.1.bb b/meta-python/recipes-devtools/python/python3-trustme_1.2.1.bb
index d7c3cd8990..4cdc3de792 100644
--- a/meta-python/recipes-devtools/python/python3-trustme_1.2.1.bb
+++ b/meta-python/recipes-devtools/python/python3-trustme_1.2.1.bb
@@ -4,9 +4,16 @@ HOMEPAGE = "https://pypi.org/project/trustme"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=fb59582a4d7ecbb79dfeefa0f69932e1"
 
+SRC_URI += "file://0001-Only-add-subjectAltName-when-there-are-identities.patch"
 SRC_URI[sha256sum] = "6528ba2bbc7f2db41f33825c8dd13e3e3eb9d334ba0f909713c8c3139f4ae47f"
 
-inherit pypi python_hatchling ptest-python-pytest
+inherit pypi python_hatchling ptest-python-pytest dos2unix
+
+# The sdist has CRLF line endings; convert the patched files so the patch
+# stays plain LF, and leave LICENSE alone so its checksum still matches
+do_convert_crlf_to_lf() {
+    dos2unix ${S}/src/trustme/__init__.py ${S}/tests/test_trustme.py
+}
 
 RDEPENDS:${PN} += " \
     python3-cryptography \
