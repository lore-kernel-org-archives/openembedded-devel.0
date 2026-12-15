Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6887.1797372296493293750
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 14:04:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=S50QGDxO;
 spf=pass (domain: konsulko.com, ip: 209.85.221.52, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-492f0a1b685so1101384f8f.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 14:04:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797372295; x=1797977095; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VdEIe9wtDdELpPUqz3+CVMNA9kcV1DZHkvx3/VnchDc=;
        b=S50QGDxOk7emwaXvAdQVH7B2VRoNXgfIShtUkS2EfANYQn+fxRB66DM1SaMUQaQD5z
         0vRO078KpqESMDoTPhF0o8eRSzfYWrOY4XUAWZKibymge7qukhsGvbsFLHH/9ghYh48i
         FOZD1FDktLCh4evcGOALdgXUowoIhIIj+I95k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797372295; x=1797977095;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VdEIe9wtDdELpPUqz3+CVMNA9kcV1DZHkvx3/VnchDc=;
        b=0o55KCcD99AGIidbsjk8T8LrXWRBRquBBff0hUA1/6EkK0RxoaoiT37ERIwd7V0nBv
         IXwZOSwuRWVtlW0iT82mr9hxrRToO6fIBCbq7hZFUmQxD95iiBsMrMQ0vj3PxB7Ps7Kf
         LOk6guRZohB7yPcCeGddNEuCkIpclza+7yp/G3teaVKrHOx8SLTrQqilB1th+LDuvIks
         AJ9FswRtBiDJsp0+CxLJ9Dt1rwUWBlRR6CDowrCO+VTctGPzN3IZUK2C2D7InqJrFd3Q
         AVUE5cYO/uYnLEpoKm7GkYjQFua0KrsY/M3KCoAicOPgjoJVUk/94kW3qHDg3aVyyTJ4
         f0ow==
X-Gm-Message-State: AB4q+uFlUzsH62ZxcKZuU4oFaZnulsyYO6e9sn5OxgIP55P/RsBUbjaO
	IYhOhm94IxLvR7DSrKEZXW8f8mYSfcwKYibKjmqpKoIgKp4dLDo0sVWFN3jL0jNtIlurCLgvjOH
	92nxv
X-Gm-Gg: AZFdTZdQ1U88DJG88VDRThDK55UdFEC0cII8UfPoxFHdhSGpyaubWaqaJbcGccpVlNw
	adF83TIoe1PaMRiAYsCFVOETkijxWuxf5UZVXf1YED0RWEKlGCu6uMAKry+5uKO6fflo8O9kMeh
	ae59dXleTx1BP98tdVnSI9RI0rbVlroD/rK/3ef9gz6XBKOIugfWHYEjnovMwApJ/Kb/vAQKGqP
	OeAJYem0vapaT9mKA6BhfidVtiLngHLPScZ9JDfLQCN+UCchKeWWW6cjRp/sXk9MqYlNbad7Fpa
	bnvwxYffPUSw0xyf1pHYf5bEtgnpnEgrnVUZcFn9ZnvxaYz6///twjwLdJY/31VZ9jSI4q8GSSV
	cBH2PUrgfdRwf0z2OtmZr3JTZ0jlB+t39E3gyr4J9ynYCJKAODdDHPOqvfSLh5gGn/EjMuXA43E
	mWHnaahsxSOq8DYXZyrsYBppBmB129fxPIrHWSCDI/488jE+H3L0L8EOm2RTsDxioxJfo+ucuQq
	M6ARpRMJnuvOzadz7ohBstWM7PF7E96WdgoNF0Vq9+LBy6nlMmyXO+RpxTp+7lbQVuIbXVIl1xk
	rANpqsqsWpqOkqLPTSUXK9xZ8dkR7F3r87FMgzfkSejcqBWXYMne01u5jNCbMJEpdFNE7toQBED
	2jpcEQp4y7El5/0akCQxwTVxmKivYSRLEpSNK9W0bWonxN2bTHq/3eRc5fUZogRvTf3BDO3aQyS
	w=
X-Received: by 2002:a5d:5d0a:0:b0:491:6a7:b4ac with SMTP id ffacd0b85a97d-4ea5cea918fmr1186248f8f.56.1797372295181;
        Tue, 15 Dec 2026 14:04:55 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5cad0e11sm1224864f8f.56.2026.12.15.14.04.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:04:54 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH 13/21] python3-protobuf: Upgrade 7.36.2 -> 7.37.0
Date: Wed, 16 Dec 2026 00:04:29 +0200
Message-ID: <20261215220437.827542-13-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215220437.827542-1-leon.anavi@konsulko.com>
References: <20261215220437.827542-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 22:04:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134499
Content-Type: text/plain; charset="utf-8"

Upgrade to release 7.37.0:

- Warn when parsing JSON booleans into float/double and enum fields
- Timestamp/Duration From{Seconds,Milliseconds,Microseconds,Nanoseconds}
  accept floats (rounded to nearest ns); NaN/inf raise ValueError
- Allow creating messages from memoryviews
- Reject mismatched CopyToProto targets
- Invalidate map iterators when MergeFrom()/CopyFrom() mutates a message
- Initialize new message before attaching to parent in
  RepeatedCompositeContainer.add()
- Avoid EncodeError when ByteSize() is called on a message missing
  required fields
- Propagate Python C API failures in message field and dynamic
  attribute handling
- Fix free-threading data races (PyFileDescriptor creation, obsolete hack)
- Fix potential Py_DECREF(NULL) crash in PythonMessageMutator destructor
- Sync sub-objects in PyUpb_Message_MergeFromString on decode failure
- Fix MessageSet conformance for pure Python
- Don't emit ClassVar for a file's top-level extensions
- Optimize pure Python parse path for custom JSON enum names
- Move naming helpers into a separate 'names' library

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../{python3-protobuf_7.36.2.bb => python3-protobuf_7.37.0.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-protobuf_7.36.2.bb => python3-protobuf_7.37.0.bb} (95%)

diff --git a/meta-python/recipes-devtools/python/python3-protobuf_7.36.2.bb b/meta-python/recipes-devtools/python/python3-protobuf_7.37.0.bb
similarity index 95%
rename from meta-python/recipes-devtools/python/python3-protobuf_7.36.2.bb
rename to meta-python/recipes-devtools/python/python3-protobuf_7.37.0.bb
index 5655f5df99..85112325ae 100644
--- a/meta-python/recipes-devtools/python/python3-protobuf_7.36.2.bb
+++ b/meta-python/recipes-devtools/python/python3-protobuf_7.37.0.bb
@@ -10,7 +10,7 @@ LIC_FILES_CHKSUM = " \
 "
 
 inherit pypi setuptools3
-SRC_URI[sha256sum] = "497d0463ff3316681da6c0b9e8d06cb465d61abce00b613ab42226175644d1bb"
+SRC_URI[sha256sum] = "0d80590cc4d9a7b0ef96537fe9e4dcb5abc9219eea11c8f1db59156940a8ea68"
 
 CVE_PRODUCT += "google:protobuf protobuf:protobuf google-protobuf protobuf-python"
 CVE_STATUS[CVE-2026-0994] = "fixed-version: it is fixed in 6.33.5"
-- 
2.47.3

