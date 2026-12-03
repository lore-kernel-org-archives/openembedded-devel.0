Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11872.1796296696874798459
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:18:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=FM3zPnVf;
 spf=pass (domain: gmail.com, ip: 209.85.215.173, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso6012926a12.2
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:18:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296696; x=1796901496; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=01dA/KhyDCY7BgyBHJ6cJonBYMP5YBkpvLOMs5MZcbQ=;
        b=FM3zPnVflhhMbg47bg0fwjNvoJOQ5J7wz+ylAtOc9epGqPa9RrfLuAQKxRLpuKoHMX
         UVkMsNSfCl9bIX5GkXO5NH3C1tzJ3EWXP6UK3CggPJj4Ly+KCU7rMpDzSxxhaxM28rtg
         7I9y+LUStVowEpOBd5m4D0gqfpiCOko4xF9zzq70tBAPtZRypbMmCmiVovwfTrmaMHD/
         0GevpSvHG3NSzC8L6V8in1sqp7zEQ0okuQFikTlML1bk9eULfOQ+EgE0jct1SFDlXCDj
         YDcbuXtuOJLLPW6cvkLdtnWyl3vxcWI/hZ6ZwsuM2ODRb6ROVBr0o9uJx/nTnb0kBsPD
         fhUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296696; x=1796901496;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=01dA/KhyDCY7BgyBHJ6cJonBYMP5YBkpvLOMs5MZcbQ=;
        b=RC9AgrKUn8t5reWqtV+cV5/0LWx/JNEPG/OKxULcE5zSgIGVaOROy7gkuwpubSP45d
         cplThY5Bbfc9Zr2EzVemmNo0UqncWPy0zupqrlQ1B+puFjC8+elg2Z3Yp/uN4424DYzz
         GRf+sVbLfCtpVhd7uLV2vKKz3pFW1HQ3CPCOJ31vgqWyTpIKt32L316JqGvvp4pxPMMO
         nVhl4MgSyXp2FIRMDLgZFSmcmY4ORcEy1fBZ32bTXVN8OBS2H1ZnqzbmFMVyasliMXFm
         qe1MPf1j+Ry/NnsIEGKEHE2nQkNTUjYdyR7PiNNRcKXryDrdg6iwmI56aS4tCHAhsynS
         lQAw==
X-Gm-Message-State: APuU4Z/kVOrnCHxNwn0Jc/utxAZIgEapIi3o+qIPeGGY52JZFS8tlXUK
	MDIzrotTJmu+5G8mrAH//CVXN6HzlzZ7O24WoKtUJW69wcrAgoBAgcnmsb7MUDib
X-Gm-Gg: AZFdTZcHdXNuuGvFEYHiEZpy1IEIIgZENqQg13xpHj+llIWSlVIJqV0pZZFPdFJvBZu
	uvr1ea7gP92LV7MJZ3UXUpu1JuBoB4XuuavKCtBfZeM9gtLU6NAM48i4XN3aRJm5RJFzlrnCYbA
	Xd9nCKo8S31GJdAi1sPsjlWOK0qjV/KBnh2pGM/FvNBbO7BDy8wVYN4qcltWmn8Ei+odK/+96A4
	GxaZ1YtFTPz8EYbkrkRrEVMCpdiT/a+EtJoJu9qoXsPBQIydfsTfhCfTpemKVk+mIdhUnLH5L6f
	aAGO3zIo04VLu/hmPS9c7kUr9fLXlGQcpOOrvUlKv1QGMazMmgL31FCWnJXAj32tS6OCXd5RCXB
	XBHBOYBSNigxfOwlVg57bmvD1ILcdVSmZfBxRmb70o9RjVG782Jwhi9ei3BAQgC10CkiIbWdERa
	f7KewsNhN7oIuOzyyZDzYK86HKfjqzGry+L8zbaPi0S/yntI30jyPxcvJ2OK9aQSqXGVb8X5qqI
	gpYebzNslA9dQZP/yRC902Curf/cj4d5lC18nC2/eWjhM84FgIn2+Wj1oYkjjvudlDVfI5lEHrj
	Ghfp01ic2ycOSJa6rTw0D+xai2MqHq4NzMJ3tTz8gSsxYh61wHosMSOV/y8tR9HeAqNstqcy+Nd
	JXk8ef/ojo4GAZWxWXi4z0A==
X-Received: by 2002:a17:90b:5287:b0:3b4:402:b3fa with SMTP id 98e67ed59e1d1-3b41c8fe1edmr42156981a91.18.1796296696234;
        Thu, 03 Dec 2026 03:18:16 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.18.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:18:15 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-networking][blacksail][PATCH 74/95] mbedtls: upgrade 3.6.7 -> 3.6.8
Date: Fri,  4 Dec 2026 00:13:45 +1300
Message-ID: <20261203111406.4182597-74-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:18:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133964
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Bug fix and security release of the 3.6 LTS branch.

- Security fixes: CVE-2026-50582 CVE-2026-90469 CVE-2026-90470
  CVE-2026-90475 CVE-2026-93776 CVE-2026-93777 CVE-2026-93831
  CVE-2026-93833 CVE-2026-93835 CVE-2026-93842 CVE-2026-93843
  CVE-2026-93844 CVE-2026-93845 CVE-2026-115488 CVE-2026-115489
  CVE-2026-115490 CVE-2026-115491 CVE-2026-115493 CVE-2026-116375
  CVE-2026-116462 (TLS 1.2/1.3 session resumption and SNI client
  authentication bypasses, renegotiation memory disclosure and
  use-after-free, X.509 name handling, Spectre-PHT side channels).
- Use getrandom() for PSA crypto initialization on Linux.
- New CMake options MBEDTLS_CONFIG_BASE_FILE/NAME/SET/UNSET.
- Fix wrong MD5/SHA-1/SHA-256/RIPEMD-160 digests for inputs of 4 GiB
  or more in one call, and revert the RSA keygen hardening from 3.6.7
  that caused a performance regression.
- PEM decryption is documented as deprecated.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 86af102fee4ebc49adc6250586822e4b4cea05a4)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../mbedtls/{mbedtls_3.6.7.bb => mbedtls_3.6.8.bb}              | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-connectivity/mbedtls/{mbedtls_3.6.7.bb => mbedtls_3.6.8.bb} (98%)

diff --git a/meta-networking/recipes-connectivity/mbedtls/mbedtls_3.6.7.bb b/meta-networking/recipes-connectivity/mbedtls/mbedtls_3.6.8.bb
similarity index 98%
rename from meta-networking/recipes-connectivity/mbedtls/mbedtls_3.6.7.bb
rename to meta-networking/recipes-connectivity/mbedtls/mbedtls_3.6.8.bb
index 058710cbda..bc046e80ba 100644
--- a/meta-networking/recipes-connectivity/mbedtls/mbedtls_3.6.7.bb
+++ b/meta-networking/recipes-connectivity/mbedtls/mbedtls_3.6.8.bb
@@ -27,7 +27,7 @@ SRC_URI = "gitsm://github.com/Mbed-TLS/mbedtls.git;protocol=https;branch=mbedtls
            file://run-ptest \
            "
 
-SRCREV = "068ff080b369adfac81509f9b57b2afabaf82dc5"
+SRCREV = "82e69999f91126589a28b70dd75b69fbcabe2711"
 
 UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"
 
