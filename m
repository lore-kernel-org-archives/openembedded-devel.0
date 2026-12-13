Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.49707.1797142142033146081
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 22:09:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=GFWiDwGP;
 spf=pass (domain: gmail.com, ip: 74.125.82.181, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3874cf36e63so3441680eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 22:09:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142141; x=1797746941; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NQJoS+rc58mGf6TYKR0V4qlg9fY6B9YSvNVTo6lruDI=;
        b=GFWiDwGPhs8uPo+8fv744x9L3orO9KjUNTNS+qdk4QiuRih1hO1ErQ0s0MvOlj1FQL
         uxNFjWdMlx3H9/8n4Vjlegb7M7enblP1XeVrjoDbtT+Ka7pIm5W/b7IW5x4Y1BB4bNvy
         vRgeZAQ/3Mdl9yGbmcd6naWnPm9yMAMKW0FIrsy36++D5n82gU69bFLS8cjOehsuEKZn
         bhpUzPXk6g4AxpxI5ZpzU2oC/tc9/lIZE1+vJ8jnlXmEOW4SZdaJbad2huNKn4VTekn0
         twqStqaplDDx3yetAKAlELFZ4W04qt4rpFgObSasrHFEaa6SGSZhKRnERcuWoXpvAtZw
         OlCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142141; x=1797746941;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NQJoS+rc58mGf6TYKR0V4qlg9fY6B9YSvNVTo6lruDI=;
        b=kuhllGJx6RoknPosGuZczLlhcP5up08QxPy0Ej4Du+GQt59w2sl4kHOGYd8rH4biH3
         36GG8m8bIG3e0eIEnqO4+oBcowQzoldQ8sQaSINvgjRtvtGCEqCC1cFFYZopKZFOe9ru
         iIx4WjfOzjabHeiQpQ9DhNHGGcZSXkdyeFzqEHQ5Y5DwH+zyTo9H7WswiEw3XjuJrgPu
         B9I/TTnwPgyLlpK9YjEJXlqGVbTZmGi+QU2+K3ljySuob+bkjl2sJeLsfjGtjiDrh/rc
         VXhPsZK/irFNcSmsG1ank3DLOX9bVz1u43KwQcs9WKs4mOItfzgrr6ASU+5DMdzZ5cbP
         D7OA==
X-Gm-Message-State: AB4q+uEyRRpLE3ptJ2UvtkTfGRZW7atcO4c84hd02xQ2AFMzQZz2qI2/
	K8ivi4A99uA/1EfqDo1t+9KKFnGPM8tK33TCcGU9iEZocfNE5VpnwZ5cjyaB5qgS/Fs=
X-Gm-Gg: AZFdTZe8MvtNFA4u6iubJhTA1cM398E4r7joIQtZavijdA3jIvwto1G4J7Ta4bQGuDo
	sUtDCBgS7szEZBWQNegtwt0GtvlD0ZuWQCVjzQ/RvxvFSgZlN5BTJOT/mDr4kHx2/PZqCAhwJT1
	uYhnX5i3YhWrhDOfSESx2JYdKyd6JYToQFywxJCL4C1Lbukzvt4lUVun/l8OGsk8ZafhdPwt51z
	uE1dKmiW4yaIO4tFA0Bpt192gI+rAv4zCqKEkX0V9U6vE1DjyJrmydd0OmSWeMvKPFjBRiJSPPF
	RCRLfDMQjriyTcPRwgb1PfkefwQgw3n2dEmvk6dCK+80efI8VYlZwDb+FRaM78zIWKQNoPqpkjZ
	Ps8RZblxMfGlDbJ/KYk9vm/GUB3eGjoBU9C0swdzpJNVEqmeJqg+k27tvy4qAXAB7gDEA1xgTNM
	rYTKxp8FC40nmYrZOIC097yeoZYkgjUBMq5fcqzrVsaqZTuhHLUznmI4af39orJKo5SJCsnB0uL
	NxKbyrSmN1kp4ZrgaAxNfav+ye6nerRCpeM4Qe1U6R7Co2AutXH7C03UjLo1pRdI27rJaoGYo0s
	Mxw9VnmctK1CVsen6KNtbQYF8bzUMA5jRDkkP5iXrfWwn4fKGrWaihPFI60D8PK2+B0FX9tc3t+
	5z3zRdB4RknvhZAQEZf/1B3ArJ2wvMyUkbGoFDGUJzsaCz3Hj6ueOl2TF7Nk/CSAFuHkW+yijAk
	jQv4YYYHPYQ0DOWfDlftXTnmZgZKnGGuXuvqmam5249mkNh7UVgMkHOfK6z3LBJSMVHs6GT9c2G
	UWu0UF4byBE6xN3E0LJn0E46Cdf+dhseV58ppLP6NNl7JYVqi2V4hPmx10y+H0F6W5JdNJm+IaR
	sNDEIJTC9pXLbWK+0dxDI+2t7g==
X-Received: by 2002:a05:7300:730e:b0:386:1920:ea0c with SMTP id 5a478bee46e88-389fc97e275mr2918150eec.37.1797142141329;
        Sat, 12 Dec 2026 22:09:01 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6fesm17079692eec.7.2026.12.12.22.09.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:09:00 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 0/7] meta-python: Recipe upgrades
Date: Sat, 12 Dec 2026 22:08:52 -0800
Message-ID: <20261213060859.1403123-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 13 Dec 2026 06:09:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134399
Content-Type: text/plain; charset="utf-8"

Point releases of python3-engineio, fastapi, filelock, pycurl,
pytest-env, virtualenv and wheezy-template. All ptests pass on
qemux86-64 with glibc and musl.

Khem Raj (7):
  python3-engineio: Upgrade 4.15.2 -> 4.15.3
  python3-fastapi: Upgrade 0.167.0 -> 0.168.0
  python3-filelock: Upgrade 4.5.0 -> 4.5.1
  python3-pycurl: Upgrade 7.49.0 -> 7.49.1
  python3-pytest-env: Upgrade 1.10.0 -> 1.10.1
  python3-virtualenv: Upgrade 21.17.3 -> 21.17.4
  python3-wheezy-template: Upgrade 3.2.6 -> 3.2.7

 .../{python3-engineio_4.15.2.bb => python3-engineio_4.15.3.bb}  | 2 +-
 .../{python3-fastapi_0.167.0.bb => python3-fastapi_0.168.0.bb}  | 2 +-
 .../{python3-filelock_4.5.0.bb => python3-filelock_4.5.1.bb}    | 2 +-
 .../{python3-pycurl_7.49.0.bb => python3-pycurl_7.49.1.bb}      | 2 +-
 ...ython3-pytest-env_1.10.0.bb => python3-pytest-env_1.10.1.bb} | 2 +-
 ...hon3-virtualenv_21.17.3.bb => python3-virtualenv_21.17.4.bb} | 2 +-
 ...heezy-template_3.2.6.bb => python3-wheezy-template_3.2.7.bb} | 2 +-
 7 files changed, 7 insertions(+), 7 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-engineio_4.15.2.bb => python3-engineio_4.15.3.bb} (84%)
 rename meta-python/recipes-devtools/python/{python3-fastapi_0.167.0.bb => python3-fastapi_0.168.0.bb} (95%)
 rename meta-python/recipes-devtools/python/{python3-filelock_4.5.0.bb => python3-filelock_4.5.1.bb} (94%)
 rename meta-python/recipes-devtools/python/{python3-pycurl_7.49.0.bb => python3-pycurl_7.49.1.bb} (92%)
 rename meta-python/recipes-devtools/python/{python3-pytest-env_1.10.0.bb => python3-pytest-env_1.10.1.bb} (87%)
 rename meta-python/recipes-devtools/python/{python3-virtualenv_21.17.3.bb => python3-virtualenv_21.17.4.bb} (88%)
 rename meta-python/recipes-devtools/python/{python3-wheezy-template_3.2.6.bb => python3-wheezy-template_3.2.7.bb} (77%)

