Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13829.1796875492162372547
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 20:04:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=bXCqlocK;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3874cf36e63so338980eec.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 20:04:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796875492; x=1797480292; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tf1CZht/Pse5iPa/SEn60g+4x1T3usI2VguVVvaIfaw=;
        b=bXCqlocKhRkV7ndynr2XP2fbOMnoNbQgcQP5ECl8s0lml+1Bi27gctAu5rUS+w58vM
         Wlwy3WvLI9nzF+pilKfIq5Zo1mr4jnSsXgk69sOvZk6ak0GUliT+/VzwAV4w1OoZwvy1
         zvZzPRAv4ejFxKDl+5Hf0rl7ax3l4V+Uv8BLQGM2nixxSwVIpObtgiBVWcTGX1MUV2MP
         5xinlJprrPI56Xp+vXm2oCIrkTP3CbFHBm3u9Ele5VopliWEJ40qhPAhLkNyszO6qOeu
         HzlTrtz/F7MbSdiOuJnU8/MZiz9ZGihwPlYbx0mVKu+1iqUfN1o1ADEgeuBRso3BtdkO
         eYVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796875492; x=1797480292;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tf1CZht/Pse5iPa/SEn60g+4x1T3usI2VguVVvaIfaw=;
        b=Uk1sSj1Nq6II8071H7UJq6vAX9HnpKzU20E9KcykYFzSDCcVgN4U9kBNgQoqLjAAVK
         w/tX/+mzw3Uj4J5ABzf462rUBz+2D9bDPBcEUZXX/QYIEPXY0mlZ9QxuVnvsjqXLnPnU
         z1YLn0MQ3wxlEbZIy5giHbhrXSguVNK5YRJcnXuCwTiPUJgH8ldJtpqg/7z7nmRugrgQ
         OKnDdGNZ0ea8GZx+MwWFgfLVcpgPvLlDtGBu0nHNOmNRaZfikcXGPsQS9WzQBrP5Fjrp
         o5fwt/JavZ+e3vftR7DNLpipORylkDofyB7z+qK/tcg9Ri7kYuxrsGpFxlX7DA1/xcYK
         tSkQ==
X-Gm-Message-State: AB4q+uG0+TgV6Ip+GjqNh7MSEz4SfJ9H6DES1bbwIcKpRIvBvfLNoR89
	AlI3txvMiuA3rlvt1YZELDPxwyl/IkwUjG75W1bvH5V5AmC36scCLfqGc9I4SPKlmM+KbQ==
X-Gm-Gg: AZFdTZdU0InWLS+mJPHg1GjXGsWgA5ZY8H5jFHkE858Y13TdwxFWp82AtdD3fSIJI/E
	smj9NBvy5A0QbRFeHLTqIxTzz/qHxmIn1syHCHN74kwrbi0tHohCT6KWYmBl0FAtjfhMXSYtEwb
	pXM2Y5jaZiIw1uAuSwFx/5R6P7PQO3anpVlRU3Sv8q7hET84y4nvK4d3Fwtyjpu1ZRjbTmQ+Qw7
	M6bSxnHTwTfgvGSe1drqF8KCRfC3TlCh9iXULyr+goMQ3IFZ+z0U6zkANkGI82dsrKIFkAkylDE
	EBHQSAkoONswv9P3MD8fLOHJvqCcrSKEls26yWtnfO+SeCa8p9wUuAzEZuG1ewz2hEeSW5MC4Yg
	ESfL86nmvKJScLUjqao6h7SkzP4qTM4R/rSQ5u0+B/mpf9dtbm2PnQHiprqXdo1Y+NV140fLj2k
	wdA1GGH/Ofv3R7QGyRx95F1oiE2Sh1ZtZONZveFp3MvdAHq/QU+JEkczZ9pJrWKYdKvoLM/nERk
	VI6oSiIhKNsBwQeTt+polRKhL+r6Z2LlJp3UWod8rT62GdKmI2I5jZD6yPBiz43MuQGsxUWWpPG
	hPCokg34Pw6XfoehO/TJNzASXSLrsfYOv/4DWY4+rvRDeOVcfr1rP7u+djKzwnxLUsfujU+bVlu
	CBytWa1qkezpixv4PjyV2UoHjV3DgFfD4xFzD8+F13/dae+kunWQptI/fH5/yXBQcSAZcmwtf9F
	GbOc9ypl0o40ZZhBv6OP0/kw7oca99XhhAl0Nw07nT4L03sOuzwPloGRf1q+M+CoSjTKkzR9rrS
	kGStPdKt+xXhmay7Gy/eVRZxQVRgBBHZcxP3YBQQfvE/8UsQ7oBzgulf1H/zhF+7/VGJW/0FTYf
	C2va
X-Received: by 2002:a05:7301:f09:b0:387:5482:9e1d with SMTP id 5a478bee46e88-389bc3f5789mr4260745eec.36.1796875491334;
        Wed, 09 Dec 2026 20:04:51 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befa229dsm15441673eec.17.2026.12.09.20.04.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:04:50 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 04/12] python3-google-auth: Upgrade 2.63.3 -> 2.63.4
Date: Wed,  9 Dec 2026 20:04:38 -0800
Message-ID: <20261210040446.1701695-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210040446.1701695-1-khem.raj@oss.qualcomm.com>
References: <20261210040446.1701695-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 04:04:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134285
Content-Type: text/plain; charset="utf-8"

Patch release with bug fixes.

Refresh the mTLS ptest skip patch for the moved test context.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...-auth-Skip-mTLS-tests-in-ptest-environ.patch | 17 +++++++----------
 ..._2.63.3.bb => python3-google-auth_2.63.4.bb} |  2 +-
 2 files changed, 8 insertions(+), 11 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-google-auth_2.63.3.bb => python3-google-auth_2.63.4.bb} (92%)

diff --git a/meta-python/recipes-devtools/python/python3-google-auth/0001-python3-google-auth-Skip-mTLS-tests-in-ptest-environ.patch b/meta-python/recipes-devtools/python/python3-google-auth/0001-python3-google-auth-Skip-mTLS-tests-in-ptest-environ.patch
index 73678c4160..4a9951798b 100644
--- a/meta-python/recipes-devtools/python/python3-google-auth/0001-python3-google-auth-Skip-mTLS-tests-in-ptest-environ.patch
+++ b/meta-python/recipes-devtools/python/python3-google-auth/0001-python3-google-auth-Skip-mTLS-tests-in-ptest-environ.patch
@@ -21,8 +21,6 @@ Signed-off-by: Khem Raj <raj.khem@gmail.com>
  tests/transport/test_requests.py |    6 ++++++
  tests/transport/test_urllib3.py  |    2 ++
  2 files changed, 8 insertions(+)
-
-diff --git a/tests/transport/test_requests.py b/tests/transport/test_requests.py
 --- a/tests/transport/test_requests.py
 +++ b/tests/transport/test_requests.py
 @@ -504,6 +504,7 @@
@@ -41,15 +39,15 @@ diff --git a/tests/transport/test_requests.py b/tests/transport/test_requests.py
      def test_invalid_cert_or_key(self):
          with pytest.raises(exceptions.MutualTLSChannelError):
              google.auth.transport.requests._MutualTlsAdapter(
-@@ -750,6 +752,7 @@
-             "https://{}/".format(default_host)
-         )
+@@ -918,6 +920,7 @@
+         assert [p["iat"] for p in payloads] == sorted(p["iat"] for p in payloads)
+         assert len({p["iat"] for p in payloads}) == expected_attempts
  
 +    @pytest.mark.skip(reason="mTLS requires certificates not available in ptest")
      def test_configure_mtls_channel_with_callback(self):
          mock_callback = mock.Mock()
          mock_callback.return_value = (
-@@ -771,6 +774,7 @@
+@@ -939,6 +942,7 @@
              google.auth.transport.requests._MutualTlsAdapter,
          )
  
@@ -57,7 +55,7 @@ diff --git a/tests/transport/test_requests.py b/tests/transport/test_requests.py
      @mock.patch(
          "google.auth.transport._mtls_helper.get_client_cert_and_key", autospec=True
      )
-@@ -1671,6 +1675,7 @@
+@@ -1839,6 +1843,7 @@
  
  
  class TestMutualTlsOffloadAdapter(object):
@@ -65,7 +63,7 @@ diff --git a/tests/transport/test_requests.py b/tests/transport/test_requests.py
      @mock.patch.object(requests.adapters.HTTPAdapter, "init_poolmanager")
      @mock.patch.object(requests.adapters.HTTPAdapter, "proxy_manager_for")
      @mock.patch.object(
-@@ -1701,6 +1706,7 @@
+@@ -1869,6 +1874,7 @@
          adapter.proxy_manager_for()
          mock_proxy_manager_for.assert_called_with(ssl_context=adapter._ctx_proxymanager)
  
@@ -73,10 +71,9 @@ diff --git a/tests/transport/test_requests.py b/tests/transport/test_requests.py
      @mock.patch.object(requests.adapters.HTTPAdapter, "init_poolmanager")
      @mock.patch.object(requests.adapters.HTTPAdapter, "proxy_manager_for")
      @mock.patch.object(
-diff --git a/tests/transport/test_urllib3.py b/tests/transport/test_urllib3.py
 --- a/tests/transport/test_urllib3.py
 +++ b/tests/transport/test_urllib3.py
-@@ -94,12 +94,14 @@
+@@ -96,12 +96,14 @@
  
  
  class TestMakeMutualTlsHttp(object):
diff --git a/meta-python/recipes-devtools/python/python3-google-auth_2.63.3.bb b/meta-python/recipes-devtools/python/python3-google-auth_2.63.4.bb
similarity index 92%
rename from meta-python/recipes-devtools/python/python3-google-auth_2.63.3.bb
rename to meta-python/recipes-devtools/python/python3-google-auth_2.63.4.bb
index 50ae867d58..ba594134f9 100644
--- a/meta-python/recipes-devtools/python/python3-google-auth_2.63.3.bb
+++ b/meta-python/recipes-devtools/python/python3-google-auth_2.63.4.bb
@@ -9,7 +9,7 @@ SRC_URI += " \
         file://0001-python3-google-auth-Skip-mTLS-tests-in-ptest-environ.patch \
         file://run-ptest \
 "
-SRC_URI[sha256sum] = "88963208be0f9c55f54dd7901cbad9c99665be28ef8876a943a8fbaa4e540a4c"
+SRC_URI[sha256sum] = "4433d2eeadee8c4bb5b5f5bdb3f22ee73ce6f8f27f9befd9519732c49a54cc1d"
 
 RDEPENDS:${PN}-ptest += " \
         python3-aioresponses \
