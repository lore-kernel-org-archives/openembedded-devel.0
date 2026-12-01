Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.21206.1796157135870471709
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 12:32:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=nmSOMLrA;
 spf=pass (domain: konsulko.com, ip: 209.85.221.48, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so7798665f8f.2
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 12:32:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796157134; x=1796761934; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U7gysr98gg0ZVXgDCJkszEDfmTC6aiqEYAilUhd+pA8=;
        b=nmSOMLrAoCovKZ0sjW2og7/XMfzjiUP7oJIOm8dx+n7XVZaNiJHfeTG/RrTr/Ap4w7
         xPbYILvt6qla/i+rZLIyM8cGcee5yNNNIDysitvC8cNq30dOb9E9iIKLMuBDkklLxRp/
         7j46Roe2+/U89h1WnTd+a1SYY7uiFZ8llbhUQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157134; x=1796761934;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U7gysr98gg0ZVXgDCJkszEDfmTC6aiqEYAilUhd+pA8=;
        b=GwCmLRjEpNl0Bt0HtQg9IQ0gUwVoyxiBB+MrjicDDpS1apOlv47MzqAyYrRtWl60TF
         8x62OC7znyQQbFtOsqREGRPnHnk3K3UTk9dWCk/sxOgQWx6aldsWswPCUHdqdqIWLcJX
         m4AL92Hv0kQph1a7MWeIpi9sKsee7/OuCp5ePnLcSjA8oHiw8UcdbEeUmGUzxGexJbhx
         /Wy3qcge2E+++9tns1pQ/tpDCshlheJ3Dj5DTgeyUrZDMWCRg1CpKSUBJtqBe09ZJS68
         rW2w6cGjx1+1+UyOyJM47ah6fLfbJRlWCEfpYqDptMq+TFOUgpKSYcyP93L99z673K0E
         53sw==
X-Gm-Message-State: APuU4Z+6v96/8QLsH62RF9xoqlokBF1e1VZkf5SmphXMuVoPFAm8EMZ/
	2xxsrjaOz83uqloZlBo5HCASoQtxS1DroN20Tl96uoFqz2bAcBgljSYdc4NqA/VkRMDN0E7kAPt
	ksQs8
X-Gm-Gg: AZFdTZfmmCIqfPQyESSEJoEXMQxSDMJG4rkVSLaz33sWJBJV6Vu9o3cR+FSHjRSmLre
	kzz8VG6L6LqPi+vw61tJuWpILuwTmpOF+MQFYKreJ+JbJrFefc5BmwHkd1zJlp5UpLYRl5HAs+/
	elYMm534TNdxGI2mhWcwapk3+ik8PkKCoDoZbVL701QlS7trMHp8tzem6LYM4CH92oc4gF5o0cu
	wT1PJL8sPdLa8Xd9ZNuEdueFpYwNbGgyk/cXPZQsguTd2B9k8nto1jAho/sHtf1JnQnMj9QobOC
	8Y5uFAgETIJLVhH3fUmkjhIEAXWB8CTB4gZ+9lZHrGrPMuv1Y11RvBm2Ecd21flr0t7nV9DpZDN
	ShWAtOciZpwPRZ6YGVPE08C+4sj9VxtacpbyjGA0lUyIAB8GQPSNa93lroCZsDBQcIv8TXyS/2e
	hKTd6ajRWOoNif9p7mvgepUt7+xTdMzE1eMS5LMy6PrNVsbHB1WOIv4D307hL6hoeAFSAjB3DS+
	5M2UMwsfDqerqGQewJpdNC7QPAkL1sMOaW2kVGJjHkOcclpy6ZofBqfuy3FntGbzRgnQ5DmnVR8
	E6FbLiGkKhXo9OKXWzHz9OmZuykAAaOoUCswMbn4/n6CFroxBAAAXWfGNQrJ8dJ4hMNgWLVjdKS
	QQQWbpAyNcO1MqrwEn9lfXMAnlU86ZiWPGhQi2zVIzAqv2M2o8HBx+A==
X-Received: by 2002:a05:6000:298e:20b0:488:7496:15b5 with SMTP id ffacd0b85a97d-4abb4c7ab74mr53305314f8f.47.1796157134125;
        Tue, 01 Dec 2026 12:32:14 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110d56sm73312377f8f.40.2026.12.01.12.32.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:32:12 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH 16/18] python3-soupsieve: Upgrade 4.1.3 -> 4.1.4
Date: Tue,  1 Dec 2026 22:31:43 +0200
Message-ID: <20261201203145.3954930-16-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201203145.3954930-1-leon.anavi@konsulko.com>
References: <20261201203145.3954930-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 20:32:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133779
Content-Type: text/plain; charset="utf-8"

Upgrade to release 4.1.4:

- FIX: Names and values from a document, such as tag names,
  attribute names, and the values of dir, type, and
  contenteditable, are no longer held in memory after the document
  is released. They were lowered for comparison through a cache
  shared by every call, which limited the number of strings but not
  their size, so a long running process matching untrusted
  documents could hold many large strings. Names are now cached
  only for the life of a single select(), match(), filter(), or
  closest() call, and values are not cached. A value that is only
  compared to keywords, such as dir="rtl", is not lowered when it
  is longer than any keyword, as it can't match one, so a long
  value adds nothing to the cost of matching.
- FIX: :defined now follows the HTML specification's custom element
  names in HTML documents, as Chrome and Firefox do. Names reserved
  by HTML, such as font-face, are not custom element names and are
  matched, while a hyphenated name with a colon, such as
  prefix:my-element, is one and is no longer matched. When the
  parser records namespaces, as html5lib does, hyphenated SVG and
  MathML elements are matched too, as they can't be custom elements.
- FIX: :defined in XHTML documents now follows the element's
  namespace instead of its prefix, as browsers do. Previously, an
  element in the default namespace was treated as prefixed, so
  custom elements such as <x-foo> were matched. Now only elements
  in the XHTML namespace can be undefined, whatever their prefix.
  Names with an uppercase ASCII letter, and names reserved by HTML,
  such as font-face, are not custom element names and are matched.
- FIX: :root no longer matches an element that has a top level text
  sibling made only of non-ASCII white space, such as a
  non-breaking space, as such text was treated as white space. Only
  HTML white space is ignored, as with :empty.
- FIX: [*|attr] now matches the attribute in any namespace, such as
  xlink:href for [*|href], and not only the attribute without a
  namespace. When an element has several, such as href and
  xlink:href, [*|attr=value] matches if any of them has the value,
  and [*|attr!=value] only if none of them does.
- FIX: Attribute names are only matched without case sensitivity on
  HTML elements in HTML documents, as the HTML specification says
  and Firefox and Safari do. On SVG and MathML elements in an HTML
  document, the name must now match exactly, so [viewbox] no longer
  matches an SVG element's viewBox. A document parsed without
  namespaces, such as with html.parser, only has HTML elements, so
  it is unaffected.
- FIX: Element names are only matched without case sensitivity on
  HTML elements in HTML documents, as the HTML specification says
  and Firefox and Safari do. On SVG and MathML elements in an HTML
  document, the name must now match exactly, so lineargradient no
  longer matches an SVG element's linearGradient. A document parsed
  without namespaces, such as with html.parser, only has HTML
  elements, so it is unaffected.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../{python3-soupsieve_4.1.3.bb => python3-soupsieve_4.1.4.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-soupsieve_4.1.3.bb => python3-soupsieve_4.1.4.bb} (85%)

diff --git a/meta-python/recipes-devtools/python/python3-soupsieve_4.1.3.bb b/meta-python/recipes-devtools/python/python3-soupsieve_4.1.4.bb
similarity index 85%
rename from meta-python/recipes-devtools/python/python3-soupsieve_4.1.3.bb
rename to meta-python/recipes-devtools/python/python3-soupsieve_4.1.4.bb
index ad230bc948..29e92501b0 100644
--- a/meta-python/recipes-devtools/python/python3-soupsieve_4.1.3.bb
+++ b/meta-python/recipes-devtools/python/python3-soupsieve_4.1.4.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://github.com/facelessuser/soupsieve"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE.md;md5=74851a2f1e5c07496dcb452af6a6bf54"
 
-SRC_URI[sha256sum] = "13f70186c8f40bf8d0ff7bbab09a18fb149600b465269207b5e5b588f55fda08"
+SRC_URI[sha256sum] = "9f12cb9fabef3bbde8eea07539412512960fe2320d67834b3c5be71d9aea522f"
 
 inherit pypi python_hatchling ptest-python-pytest
 
-- 
2.47.3

