Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.36134.1796056330984096614
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 08:32:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=FRqhAVnh;
 spf=pass (domain: gmail.com, ip: 74.125.82.41, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so3147462c88.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:32:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056330; x=1796661130; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kiDqOmIUkTzBrCFb9tIjbO5Tn4V7hndftdgmkpp7v78=;
        b=FRqhAVnhIhGRuBk5n7FgadKi/qEB+UAWwe6Zm+zZWEEjC0vkOb2/UXS3tS7mth3WG8
         bGUj/BR/GNRwJO4CUl9j8aJ0sJdAe0NLwQgnuOW+4fIO9bZ3cOaMttROya+gOMnKCgWB
         6pMuN34Mptj5mfjXXCe4vxBnOxS2/bYtiODjx7bv8Q//xOVPThFcLln/XVYrv2xKxge2
         Cos6RMS79N64OpiL4DiNrdIHOGMcU2n68NLo85YdYUmkwUm0pguFM37+cOceACgqDDKs
         NXcV6m+7lMLxtcjZzGu5LLntmPAQvMAiA6Tf9DAIbUvIyZs20sj1SPiiJDM2c0uqLLJU
         GGMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056330; x=1796661130;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kiDqOmIUkTzBrCFb9tIjbO5Tn4V7hndftdgmkpp7v78=;
        b=0GWb2DqYqoJyDAETJ4cEFoufqd3XNO1dj64lSMgqY7Ged/ipAoP3BG5U+H7/xFh1Kk
         aROlbWxj7vjeZZMNytei7EqUfg9iPPxup59IT/LRQGhqrGrOL8qYn4B/rY1ma2aQL+Z2
         owd04R5F/t0wKnm8i5EiDlir8b0VP1YaGymB6vy2luAincPyCTy9PbWHgFneRbCZHYk0
         Fw3m3TOBBsuVIBt1ck/4Iush2pAYa+4DtdCM4/6n31yLXWhKYZF0+A82ruVS+3xZc7dr
         Yh6FYu5CAGKJooMiZh1z2m7Xf/eJ13uHYwJmIgmGqjcMrS1a51iwBturOsEtUxtHLQmw
         74OQ==
X-Gm-Message-State: APuU4Z8CfUIS+9SmmMncWxn4qJCPXGirwXogxSHfeiUV4LWS0R29TsHQ
	UhjOCT8ZxJ4OIy81WWBiXFfqHu3srhAsOFNMUDYd3Ztgv9oPBl8STkM8h8LiBKm5
X-Gm-Gg: AZFdTZflzMw/+QpyR3sTMGoYwzXxbA4gW47ibBt6lytEhfAoVGv63q9ZZzeeWnHofd+
	UcGfWA1plI0+5C7vaS1GUzR8JSml7l6df0sOw2fO/NKT6+JXNsLNjbQDinGCPe4avoOBk4LRnCC
	QLq9tJ1IQxC4PuiXiyBNeG9SmuUp8iyJsoAYwo6Is2sCYnrTRGm/KpXBNkgdDhlbKRhYZgbzyEB
	p+Q9JoCpz/0XvAIZnmcCBEVpTF7ZIbN7qflNyO58ixH7zfFxDkQXWFtpU+QgMxZf7T/Z1ElOl2w
	fPN7KfQaZQNzq62296XJ9o1ceBzM3u+lT+pIvQ34DMz8xSbX7k+D1Td2XIG7MzV/GOlgs5rJU6k
	AXPkPFDSpX/lPVqisUYHenmHZT/t+Rz6CPko7/al9tfFRmjmLIJ4Qwz2IE7sKt2ySgWxrz7FBN0
	wNPdDjF28MTJfwvvI1bW3bKwFlUCdmShH6AOKGjCWSe3q2Oun0UbTme4kwPSil1KP4u6x61mw8a
	iD3gk1bdrKZRqYtG4pcGEMohrNQOqTi/5wEUwNHAtofgbwTIfRKL5XHCu9jOBU5/mhbF4mJTQOi
	nUtxt1k1SCdmNd8NuOks6xMLmXDFdKzR09q3VlDefuCz6RohfJ258MkCsASnq7Fu7RN7tW7pmvl
	5T+vau6Y4hIAp9xNYvTXkmAaHxzD3b3x6TNp/sO6iCAcRFOknWq+uW9SjCT3iNXH2KuPHu7A1AM
	gDvoZvITaf++hQACp7Cida53cmn30EHyvKr/obK6ZNRpVy+mmIUleE8ILSqpV16kMYMh8dL+gFR
	Wpb/2WGmezlTbeyUBr6yZ2xzPcvz0z80UaKZqFePkK7eNR2rFFPuPPhOUYshavH/9Y=
X-Received: by 2002:a05:701b:2051:20b0:1b2:4998:a0df with SMTP id a92af1059eb24-1b5568fa273mr33387783c88.35.1796056329908;
        Mon, 30 Nov 2026 08:32:09 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm79143312c88.12.2026.11.30.08.32.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:32:09 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 12/15] tailscale: Upgrade 1.104.7 -> 1.106.1
Date: Mon, 30 Nov 2026 08:31:48 -0800
Message-ID: <20261130163151.1629071-13-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130163151.1629071-1-khem.raj@oss.qualcomm.com>
References: <20261130163151.1629071-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 16:32:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133552
Content-Type: text/plain; charset="utf-8"

The 1.106 stable series (396 commits):
- Hybrid WireGuard handshakes for peers that support them, mirrored
  over DERP when retried, and magicsock rebinds on bad socket errors.
- App connector (conn25) work: route checks to pick among connectors,
  tokens for DNS responses, and safer runtime hooks.
- DNS: the fallback resolver only resolves Tailscale's own names and not
  when offline; Linux DNS fight detection uses inotify directly instead
  of gonotify.
- Static network monitors work without netlink, ALL_PROXY is honored
  when netns is disabled, and an envknob disables src_valid_mark.
- Netmap delta fixes for unknown peers and exit node suggestions.

Regenerate tailscale-go-mods.inc and tailscale-licenses.inc with
bitbake -c update_modules; only module versions change (gonotify is
gone), with no license changes.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../tailscale/tailscale-go-mods.inc           | 47 ++++++++--------
 .../tailscale/tailscale-licenses.inc          | 55 +++++++++----------
 ...lscale_1.104.7.bb =3D> tailscale_1.106.1.bb} |  2 +-
 3 files changed, 51 insertions(+), 53 deletions(-)
 rename meta-networking/recipes-connectivity/tailscale/{tailscale_1.104.7.b=
b =3D> tailscale_1.106.1.bb} (98%)

diff --git a/meta-networking/recipes-connectivity/tailscale/tailscale-go-mo=
ds.inc b/meta-networking/recipes-connectivity/tailscale/tailscale-go-mods.i=
nc
index bf59e0a41b..e403b924da 100644
--- a/meta-networking/recipes-connectivity/tailscale/tailscale-go-mods.inc
+++ b/meta-networking/recipes-connectivity/tailscale/tailscale-go-mods.inc
@@ -10,21 +10,21 @@ SRC_URI +=3D "\
     gomod://github.com/Kodeworks/golang-image-ico;version=3Dv0.0.0-2014111=
8225523-73f0f4cfade9;sha256sum=3D1d677069e35c4a3e4f290e68c6e2391f6237aee9ce=
3f39448ed09a2ddab274b0 \
     gomod://github.com/anmitsu/go-shlex;version=3Dv0.0.0-20200514113438-38=
f4b401e2be;sha256sum=3D2a5cf7c9a2709f649fd508cbacb2be96e4fba4d534a28a122ee4=
d7574af40b5e \
     gomod://github.com/atotto/clipboard;version=3Dv0.1.4;sha256sum=3Dd67b2=
c36c662751309fd2ec351df3651584bea840bd27be9a90702c3a238b43f \
-    gomod://github.com/aws/aws-sdk-go-v2;version=3Dv1.46.0;sha256sum=3D196=
e0d53090e2d5375901e58c151b2d0aca52cdd43becc2f6224aa932476f58b \
-    gomod://github.com/aws/aws-sdk-go-v2/config;version=3Dv1.33.3;sha256su=
m=3D04619364e5daa23a62f99e730c3b8394560f73b13e284186f5b918e42a81530e \
-    gomod://github.com/aws/aws-sdk-go-v2/credentials;version=3Dv1.20.3;sha=
256sum=3Ddea9584904cd82c4233afaf8611b77bfd2c01289b219661dc7c80edae819e88f \
-    gomod://github.com/aws/aws-sdk-go-v2/feature/ec2/imds;version=3Dv1.19.=
2;sha256sum=3Dff69b34a4828475a7d18e2ec2feae38487e38bafbf8b498ea894697c00ab6=
9ef \
-    gomod://github.com/aws/aws-sdk-go-v2/internal/configsources;version=3D=
v1.5.2;sha256sum=3D89f5d39c363f1f53dac74f562c9fd727512a0aafbf22bef900baa2de=
535a016c \
-    gomod://github.com/aws/aws-sdk-go-v2/internal/endpoints/v2;version=3Dv=
2.8.2;sha256sum=3D01b9206a7b2fab51f1dd3707ebd08ead033203acabf749804cf399370=
f970448 \
-    gomod://github.com/aws/aws-sdk-go-v2/internal/v4a;version=3Dv1.5.2;sha=
256sum=3De6070c132039d6d40520d42c20f5d1261c054b99d386f375556ca431cb56c25e \
-    gomod://github.com/aws/aws-sdk-go-v2/service/internal/accept-encoding;=
version=3Dv1.13.19;sha256sum=3Dcd55f71c785b8d9b08ae8eeb8d9803e38a4c6f4905c1=
cf9ff54a30f1cd5c858d \
-    gomod://github.com/aws/aws-sdk-go-v2/service/internal/presigned-url;ve=
rsion=3Dv1.14.2;sha256sum=3Dd00c6aa55dbbb594a073cca3c8d8f442fdb0bf18d010786=
e37e8b41f46b91bb9 \
-    gomod://github.com/aws/aws-sdk-go-v2/service/signin;version=3Dv1.9.0;s=
ha256sum=3D28df729f62d69fd95dd5b8b75c044ecbbe5bdd4cc05c44c887628359d0748748=
 \
+    gomod://github.com/aws/aws-sdk-go-v2;version=3Dv1.47.3;sha256sum=3D4aa=
8e34e3474deed9df61edcd8d7bae09ec46b941ab2ff5805960dcdcfcd5db4 \
+    gomod://github.com/aws/aws-sdk-go-v2/config;version=3Dv1.33.9;sha256su=
m=3D8d05a0e25881b396f8e406207c0423098272c7a8b2be53af3d88a41d42d76747 \
+    gomod://github.com/aws/aws-sdk-go-v2/credentials;version=3Dv1.20.9;sha=
256sum=3D4fffbed9c3b57fc3ad268cda6133c572f2d079c2da0a906fdd46ae06b0608c43 \
+    gomod://github.com/aws/aws-sdk-go-v2/feature/ec2/imds;version=3Dv1.20.=
3;sha256sum=3D0e4cc47e1e3fa7f5f901f180a01c98c94c8e4d0d0a7012053f873e6f1eed2=
390 \
+    gomod://github.com/aws/aws-sdk-go-v2/internal/configsources;version=3D=
v1.5.6;sha256sum=3D6649de0f595b31e30d039bf01a2f9c9880ed4c64dacfb148e21275d4=
8d778343 \
+    gomod://github.com/aws/aws-sdk-go-v2/internal/endpoints/v2;version=3Dv=
2.8.6;sha256sum=3D718ee2f8eeeae766f6850c8c00b3f248feddd79d8a51d7f1e93cb2d13=
dbb57b7 \
+    gomod://github.com/aws/aws-sdk-go-v2/internal/v4a;version=3Dv1.5.6;sha=
256sum=3D32b153f6d725a3e9ccfec87ad1b79fe3d39db5749e9a53bc20654214ecb46053 \
+    gomod://github.com/aws/aws-sdk-go-v2/service/internal/accept-encoding;=
version=3Dv1.13.21;sha256sum=3D297f64a3671e46441e17b0e4e489ccf9d58057d12326=
6944161738e8e52f6740 \
+    gomod://github.com/aws/aws-sdk-go-v2/service/internal/presigned-url;ve=
rsion=3Dv1.14.6;sha256sum=3D16a518a3698a2eaff3788cea50fa31347e16811cbb8b8ea=
a60350d097c550901 \
+    gomod://github.com/aws/aws-sdk-go-v2/service/signin;version=3Dv1.10.4;=
sha256sum=3Db5547650b2389db84e435d2f84cb43ceb53cfbbfcac3c29d7fe0673451e19c8=
9 \
     gomod://github.com/aws/aws-sdk-go-v2/service/ssm;version=3Dv1.77.0;sha=
256sum=3Dbe419a89e90168db9ecf43041262f3b1c7f71cf1ad7b3b4dadf21f9adbeb9cb2 \
-    gomod://github.com/aws/aws-sdk-go-v2/service/sso;version=3Dv1.37.0;sha=
256sum=3Dfa0cec332e1e1e56d49d79c6349dacc50f087efa5a816c1a2c8066cc50cb809e \
-    gomod://github.com/aws/aws-sdk-go-v2/service/ssooidc;version=3Dv1.42.0=
;sha256sum=3Ded99480cab05672533bce9fa7a6a012b8f8aeff1fccb81aa3ed15b5bb24ef2=
cf \
-    gomod://github.com/aws/aws-sdk-go-v2/service/sts;version=3Dv1.49.0;sha=
256sum=3D3ab1da2bcf592d255af4ed1e0414c7fea2158791f2cb48e1725d02c24054afbc \
-    gomod://github.com/aws/smithy-go;version=3Dv1.28.1;sha256sum=3D88b0cdd=
d5c35c76652b846b3a8ad2cbe52db0738af592e791976f1ac590750de \
+    gomod://github.com/aws/aws-sdk-go-v2/service/sso;version=3Dv1.38.4;sha=
256sum=3D5d43b1f76b9bbbe9dd209b5052796faf1a5e5a3d0af176a75d8248d397d89215 \
+    gomod://github.com/aws/aws-sdk-go-v2/service/ssooidc;version=3Dv1.43.4=
;sha256sum=3D460b52896bc218d8a3ad32ca6055458d50303ba284953295fdbcba4f894774=
6e \
+    gomod://github.com/aws/aws-sdk-go-v2/service/sts;version=3Dv1.51.4;sha=
256sum=3D24030bc57bdae661b027adb927507ae10f5261a9059a30f20f8554bac1d69e21 \
+    gomod://github.com/aws/smithy-go;version=3Dv1.28.5;sha256sum=3D2827daa=
a4ec0f109abe9c7f74772163561e4d24efea938b7051cf541b4ff8552 \
     gomod://github.com/bradfitz/monogok;version=3Dv0.0.0-20260630033929-b1=
eef977b41f;sha256sum=3D9b4a0f3eaf060d99c7409ddc8289b804119d5e75cb365ee21714=
f766581ac83f \
     gomod://github.com/coder/websocket;version=3Dv1.8.15;sha256sum=3D4f1d8=
90bc5131f335737bbb6241e3958758c8774b3e6d1c905f713f604af6209 \
     gomod://github.com/coreos/go-iptables;version=3Dv0.8.0;sha256sum=3D48d=
679f4287e901385f1707d83e8e766089feee5ec36d0810b23d3b7ddeec4d1 \
@@ -46,12 +46,11 @@ SRC_URI +=3D "\
     gomod://github.com/google/uuid;version=3Dv1.6.0;sha256sum=3Dd0f02f3772=
17f42702e259684e06441edbf5140dddcc34ba9bea56038b38a6ed \
     gomod://github.com/hdevalence/ed25519consensus;version=3Dv0.2.0;sha256=
sum=3D111cafade3ba9c7c3adf66b6a424386e30829c46c60b80dabe288e1837d30e33 \
     gomod://github.com/huin/goupnp;version=3Dv1.3.0;sha256sum=3Ddf663b90b9=
b3bf16e1cfa810a6c3dd904993e8c1155dbf65566ce0361f163dce \
-    gomod://github.com/illarion/gonotify/v3;version=3Dv3.0.2;sha256sum=3Df=
ef3e17f676c8ce98b60f0e2180fc4e3331e6e1604eaf96ab8791e073f96a7af \
     gomod://github.com/insomniacslk/dhcp;version=3Dv0.0.0-20260901064844-2=
34b97448fae;sha256sum=3Dcc63d107eb34d02164738b6cc9276f2b13baeca0fa879533aec=
67615ef0cc9e5 \
     gomod://github.com/jellydator/ttlcache/v3;version=3Dv3.4.1;sha256sum=
=3D486223b9991aa002512e87b68f2db74fad86aff9002bf2ee04b19f19446ce31b \
     gomod://github.com/jsimonetti/rtnetlink;version=3Dv1.4.2;sha256sum=3D0=
8662e20c1a178734d79053305748f108c49f07fb8eae1a60b034165d21bd709 \
     gomod://github.com/kballard/go-shellquote;version=3Dv0.0.0-20180428030=
007-95032a82bc51;sha256sum=3Dae4cb7b097dc4eb0c248dff00ed3bbf0f36984c4162ad1=
d615266084e58bd6cc \
-    gomod://github.com/klauspost/compress;version=3Dv1.20.0;sha256sum=3Da0=
4654d049a3caf33bcb60ee45efd8ccecabb93eb8be88045ed0003b0ecb5773 \
+    gomod://github.com/klauspost/compress;version=3Dv1.20.2;sha256sum=3Df8=
5b4729a966a3d0313310482a11b585f0be445a20b2ea0c967937fe14c17acc \
     gomod://github.com/kortschak/wol;version=3Dv0.0.0-20200729010619-da482=
cc4850a;sha256sum=3D09c15500a0ef54af0796f37282dd5377d2b866e4c36c87dcb6b2894=
cf3114dc5 \
     gomod://github.com/kr/fs;version=3Dv0.1.0;sha256sum=3Dd376bd98e81aea34=
585fc3b04bab76363e9e87cde69383964e57e9779f2af81e \
     gomod://github.com/mattn/go-colorable;version=3Dv0.1.15;sha256sum=3D22=
1144f51cc5eeda0a72bd7b5832181b94240c1d760bde0b3428895e63e63339 \
@@ -72,7 +71,7 @@ SRC_URI +=3D "\
     gomod://github.com/tailscale/netlink;version=3Dv1.1.1-0.20240822203006=
-4d49adab4de7;sha256sum=3Da5195ef600f8d9a0fb8501eea85e4fe0321a74bd57dec88f0=
7b8569d0ee4f55e \
     gomod://github.com/tailscale/peercred;version=3Dv0.0.0-20250107143737-=
35a0c7bd7edc;sha256sum=3D87d0f4f3b1d59ea45c9a87b775b615bebd721a5870dafedc63=
cc860ec4aac281 \
     gomod://github.com/tailscale/web-client-prebuilt;version=3Dv0.0.0-2026=
0917222731-e0ed2d0d0fea;sha256sum=3D766636fd08bfa785d34d10956dda8a9717188e5=
e43fe2bef9d54abce7c559438 \
-    gomod://github.com/tailscale/wireguard-go;version=3Dv0.0.0-20261106233=
718-9e0ab45c16ca;sha256sum=3Df4ccfba2206bd554e178b98de941ec327ba66f39b34bde=
dc1f4eadc62fa521ff \
+    gomod://github.com/tailscale/wireguard-go;version=3Dv0.0.0-20261121000=
637-a8c4fbf26d6c;sha256sum=3Dd7d31da7677c1d49ee3655d0e6ced1462ff0b3922b0242=
5ede3dc11fdb60a495 \
     gomod://github.com/tailscale/xnet;version=3Dv0.0.0-20240729143630-8497=
ac4dab2e;sha256sum=3D438abf28ce5fb03adf529c2cb57a451f9b243c4a2a181d9d06cdb6=
1bb10960e7 \
     gomod://github.com/toqueteos/webbrowser;version=3Dv1.2.1;sha256sum=3Db=
14b0082ec423852240b83a55e45d560da1ea945cd04bbf00481afd2f4647966 \
     gomod://github.com/u-root/u-root;version=3Dv0.16.0;sha256sum=3D3c84d85=
161f9950da2cb1023d1044de58ae8e4cebfb832eba2c1e56ec29963d8 \
@@ -82,17 +81,17 @@ SRC_URI +=3D "\
     gomod://go.yaml.in/yaml/v2;version=3Dv2.4.4;sha256sum=3D1b98a6a498cf25=
5c5f2982d32c74633bc7969770957e98103ac1e14345aa4576 \
     gomod://go4.org/mem;version=3Dv0.0.0-20240501181205-ae6ca9944745;sha25=
6sum=3D9b5037a57122457fdc5c2c0a31e3996b44cf9dfcdee5c53ed72adfd88d077795 \
     gomod://go4.org/netipx;version=3Dv0.0.0-20260823151212-3075585bcbeb;sh=
a256sum=3D6d0c289f57693a2a5b7a64b4a7f79f0954ce8f7d451528fe602ea594fbcdffff \
-    gomod://golang.org/x/crypto;version=3Dv0.58.0;sha256sum=3Db0a45594cda2=
0ddb4264d84aeff9b588b8570bf6a2833c51a0b821734a298d95 \
+    gomod://golang.org/x/crypto;version=3Dv0.59.0;sha256sum=3Db5cff645013a=
39d6b3348dce3c53eb452de71309f9a6831c5b12b3f8d6caf1d2 \
     gomod://golang.org/x/exp;version=3Dv0.0.0-20260908205506-85c1c2202aba;=
sha256sum=3D47318373d2349a65c11daee4239024de4170ced40d9c23add5523c78b5a13c0=
7 \
     gomod://golang.org/x/image;version=3Dv0.46.0;sha256sum=3D10459a17c3533=
cc9ca4d1ac7a86674bf0c0514b7bac721531b3c1178cfcda82e \
-    gomod://golang.org/x/net;version=3Dv0.60.0;sha256sum=3D052e0453db47a96=
ae9567503e7c95ea925ab52682cb1cec31250541f7160107e \
+    gomod://golang.org/x/net;version=3Dv0.62.0;sha256sum=3D50e869800f4921e=
910eb6550369f937c7187d130a7f7f78a26ef9b589a7071a6 \
     gomod://golang.org/x/oauth2;version=3Dv0.37.0;sha256sum=3D82b0472ff31d=
57867bfb95e28c2906acd54764949a215b6a01bda40f4ae4c3bd \
-    gomod://golang.org/x/sync;version=3Dv0.24.0;sha256sum=3Dca3fcf3ea8259e=
75891f7947e1a816a5b89402c542d45d8bbbd9e061b0c58019 \
-    gomod://golang.org/x/sys;version=3Dv0.49.0;sha256sum=3De73a06591ca0d70=
16ce3ccb45c36a8ed7128468aecc1a357f94d815c760c6b31 \
-    gomod://golang.org/x/term;version=3Dv0.47.0;sha256sum=3Dd990d5ab94dfa4=
1ba980645b721bba7490064337a01bb03e6cacace70e8df0bf \
-    gomod://golang.org/x/text;version=3Dv0.43.0;sha256sum=3Db75131f628f6e2=
e4892fd638d33127e952a5027775e0162b94ba069cb4e13863 \
+    gomod://golang.org/x/sync;version=3Dv0.25.0;sha256sum=3Dc27da17d7e217d=
ec0c2f8c715e5ce2b92815fa76fc08da13c41a73dd6a67dfe0 \
+    gomod://golang.org/x/sys;version=3Dv0.50.0;sha256sum=3Db115e8a144a7c9d=
1df3ffb8af20b283e162844b5b624a97ee342955cca69b9e6 \
+    gomod://golang.org/x/term;version=3Dv0.48.0;sha256sum=3D3f6dfe1b603100=
5d556ad54027c191636299aa4496fd631d1b1dcd23ada8bec7 \
+    gomod://golang.org/x/text;version=3Dv0.44.0;sha256sum=3De51c60a7d121a4=
93048b1638023983ce183bd5d70df1db495423ce1415663202 \
     gomod://golang.org/x/time;version=3Dv0.16.0;sha256sum=3Dac27777be80888=
59ba3b1bea3648064dc95ff8bac3023b1b059d1ab126dc729e \
-    gomod://gvisor.dev/gvisor;version=3Dv0.0.0-20260915211658-a6f909f08a72=
;sha256sum=3Dd527abbf3e55053348550a7f0df46cd57e99b43f39355bb84aee208ed36009=
4f \
+    gomod://gvisor.dev/gvisor;version=3Dv0.0.0-20261117040555-0303b2605d5e=
;sha256sum=3D9ebadf87073022ff70a099df3df5ebe3facc91376db91ab62741c5f72b9548=
6f \
     gomod://k8s.io/client-go;version=3Dv0.37.0;sha256sum=3De48557de0d71c7f=
e7365be5f325d033945df0bc55969a30be83a5f7e131835c4 \
     gomod://sigs.k8s.io/yaml;version=3Dv1.6.0;sha256sum=3Dcf88648a47158181=
7b00a42ee8d24fd73eb0e3503998cf46d8e63787e11e5052 \
     gomod://software.sslmate.com/src/go-pkcs12;version=3Dv0.7.3;sha256sum=
=3D93040afe04fce5b2da396bfbf5505cc6f463365f8c9301c0446021b11aa8ef86 \
diff --git a/meta-networking/recipes-connectivity/tailscale/tailscale-licen=
ses.inc b/meta-networking/recipes-connectivity/tailscale/tailscale-licenses=
.inc
index cdba31eca0..1aed19ecc5 100644
--- a/meta-networking/recipes-connectivity/tailscale/tailscale-licenses.inc
+++ b/meta-networking/recipes-connectivity/tailscale/tailscale-licenses.inc
@@ -12,23 +12,23 @@ LIC_FILES_CHKSUM +=3D "\
     file://pkg/mod/github.com/!kodeworks/golang-image-ico@v0.0.0-201411182=
25523-73f0f4cfade9/LICENSE;md5=3D591778525c869cdde0ab5a1bf283cd81;spdx=3DBS=
D-3-Clause \
     file://pkg/mod/github.com/anmitsu/go-shlex@v0.0.0-20200514113438-38f4b=
401e2be/LICENSE;md5=3D45a47c50f5b33ff9ab3347c7db1bfb6a;spdx=3DMIT \
     file://pkg/mod/github.com/atotto/clipboard@v0.1.4/LICENSE;md5=3D489200=
b65f13bcbcb890a96b99a58a6f;spdx=3DBSD-3-Clause \
-    file://pkg/mod/github.com/aws/aws-sdk-go-v2/config@v1.33.3/LICENSE.txt=
;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
-    file://pkg/mod/github.com/aws/aws-sdk-go-v2/credentials@v1.20.3/LICENS=
E.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
-    file://pkg/mod/github.com/aws/aws-sdk-go-v2/feature/ec2/imds@v1.19.2/L=
ICENSE.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
-    file://pkg/mod/github.com/aws/aws-sdk-go-v2/internal/configsources@v1.=
5.2/LICENSE.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
-    file://pkg/mod/github.com/aws/aws-sdk-go-v2/internal/endpoints/v2@v2.8=
.2/LICENSE.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
-    file://pkg/mod/github.com/aws/aws-sdk-go-v2/internal/v4a@v1.5.2/LICENS=
E.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
-    file://pkg/mod/github.com/aws/aws-sdk-go-v2/service/internal/accept-en=
coding@v1.13.19/LICENSE.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DA=
pache-2.0 \
-    file://pkg/mod/github.com/aws/aws-sdk-go-v2/service/internal/presigned=
-url@v1.14.2/LICENSE.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApac=
he-2.0 \
-    file://pkg/mod/github.com/aws/aws-sdk-go-v2/service/signin@v1.9.0/LICE=
NSE.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/aws/aws-sdk-go-v2/config@v1.33.9/LICENSE.txt=
;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/aws/aws-sdk-go-v2/credentials@v1.20.9/LICENS=
E.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/aws/aws-sdk-go-v2/feature/ec2/imds@v1.20.3/L=
ICENSE.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/aws/aws-sdk-go-v2/internal/configsources@v1.=
5.6/LICENSE.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/aws/aws-sdk-go-v2/internal/endpoints/v2@v2.8=
.6/LICENSE.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/aws/aws-sdk-go-v2/internal/v4a@v1.5.6/LICENS=
E.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/aws/aws-sdk-go-v2/service/internal/accept-en=
coding@v1.13.21/LICENSE.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DA=
pache-2.0 \
+    file://pkg/mod/github.com/aws/aws-sdk-go-v2/service/internal/presigned=
-url@v1.14.6/LICENSE.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApac=
he-2.0 \
+    file://pkg/mod/github.com/aws/aws-sdk-go-v2/service/signin@v1.10.4/LIC=
ENSE.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
     file://pkg/mod/github.com/aws/aws-sdk-go-v2/service/ssm@v1.77.0/LICENS=
E.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
-    file://pkg/mod/github.com/aws/aws-sdk-go-v2/service/sso@v1.37.0/LICENS=
E.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
-    file://pkg/mod/github.com/aws/aws-sdk-go-v2/service/ssooidc@v1.42.0/LI=
CENSE.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
-    file://pkg/mod/github.com/aws/aws-sdk-go-v2/service/sts@v1.49.0/LICENS=
E.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
-    file://pkg/mod/github.com/aws/aws-sdk-go-v2@v1.46.0/LICENSE.txt;md5=3D=
3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
-    file://pkg/mod/github.com/aws/aws-sdk-go-v2@v1.46.0/internal/sync/sing=
leflight/LICENSE;md5=3Dbdc234595bc2fe370918f5de5077c8e9;spdx=3DBSD-3-Clause=
 \
-    file://pkg/mod/github.com/aws/smithy-go@v1.28.1/LICENSE;md5=3D34400b68=
072d710fecd0a2940a0d1658;spdx=3DApache-2.0 \
-    file://pkg/mod/github.com/aws/smithy-go@v1.28.1/internal/sync/singlefl=
ight/LICENSE;md5=3Dbdc234595bc2fe370918f5de5077c8e9;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/aws/aws-sdk-go-v2/service/sso@v1.38.4/LICENS=
E.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/aws/aws-sdk-go-v2/service/ssooidc@v1.43.4/LI=
CENSE.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/aws/aws-sdk-go-v2/service/sts@v1.51.4/LICENS=
E.txt;md5=3D3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/aws/aws-sdk-go-v2@v1.47.3/LICENSE.txt;md5=3D=
3b83ef96387f14655fc854ddc3c6bd57;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/aws/aws-sdk-go-v2@v1.47.3/internal/sync/sing=
leflight/LICENSE;md5=3Dbdc234595bc2fe370918f5de5077c8e9;spdx=3DBSD-3-Clause=
 \
+    file://pkg/mod/github.com/aws/smithy-go@v1.28.5/LICENSE;md5=3D34400b68=
072d710fecd0a2940a0d1658;spdx=3DApache-2.0 \
+    file://pkg/mod/github.com/aws/smithy-go@v1.28.5/internal/sync/singlefl=
ight/LICENSE;md5=3Dbdc234595bc2fe370918f5de5077c8e9;spdx=3DBSD-3-Clause \
     file://pkg/mod/github.com/bradfitz/monogok@v0.0.0-20260630033929-b1eef=
977b41f/LICENSE;md5=3D32c87c5071c476dfcb4de7a5890010f3;spdx=3DBSD-3-Clause \
     file://pkg/mod/github.com/coder/websocket@v1.8.15/LICENSE.txt;md5=3D6b=
e4dff96499e563e8b776f92bf18876;spdx=3DISC \
     file://pkg/mod/github.com/coreos/go-iptables@v0.8.0/LICENSE;md5=3D19cb=
d64715b51267a47bf3750cc6a8a5;spdx=3DApache-2.0 \
@@ -50,14 +50,13 @@ LIC_FILES_CHKSUM +=3D "\
     file://pkg/mod/github.com/google/uuid@v1.6.0/LICENSE;md5=3D88073b6dd8e=
c00fe09da59e0b6dfded1;spdx=3DBSD-3-Clause \
     file://pkg/mod/github.com/hdevalence/ed25519consensus@v0.2.0/LICENSE;m=
d5=3D4041895a1f717acb5be52e24edb19917;spdx=3DBSD-3-Clause \
     file://pkg/mod/github.com/huin/goupnp@v1.3.0/LICENSE;md5=3D3d7eee8afac=
fccb446c1ac30289c965d;spdx=3DBSD-2-Clause \
-    file://pkg/mod/github.com/illarion/gonotify/v3@v3.0.2/LICENSE;md5=3D6b=
631a3123c7c679195702a8a35c9f21;spdx=3DMIT \
     file://pkg/mod/github.com/insomniacslk/dhcp@v0.0.0-20260901064844-234b=
97448fae/LICENSE;md5=3Dceaf33b8b657b2d342dbd3bb59578d8a;spdx=3DBSD-3-Clause=
 \
     file://pkg/mod/github.com/jellydator/ttlcache/v3@v3.4.1/LICENSE;md5=3D=
4cea77626c625d583c98a85a8658f9d2;spdx=3DMIT \
     file://pkg/mod/github.com/jsimonetti/rtnetlink@v1.4.2/LICENSE.md;md5=
=3D75a8090d4c02945ad9d61c7cce77ed48;spdx=3DMIT \
     file://pkg/mod/github.com/kballard/go-shellquote@v0.0.0-20180428030007=
-95032a82bc51/LICENSE;md5=3D9d95d1ad917c814c23909addb8692eeb;spdx=3DMIT \
-    file://pkg/mod/github.com/klauspost/compress@v1.20.0/LICENSE;md5=3Dd0f=
d9ebda39468b51ff4539c9fbb13a8;spdx=3DBSD-3-Clause \
-    file://pkg/mod/github.com/klauspost/compress@v1.20.0/internal/snapref/=
LICENSE;md5=3Db8b79c7d4cda128290b98c6a21f9aac6;spdx=3DBSD-3-Clause \
-    file://pkg/mod/github.com/klauspost/compress@v1.20.0/zstd/internal/xxh=
ash/LICENSE.txt;md5=3D802da049c92a99b4387d3f3d91b00fa9;spdx=3DMIT \
+    file://pkg/mod/github.com/klauspost/compress@v1.20.2/LICENSE;md5=3Dd0f=
d9ebda39468b51ff4539c9fbb13a8;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/klauspost/compress@v1.20.2/internal/snapref/=
LICENSE;md5=3Db8b79c7d4cda128290b98c6a21f9aac6;spdx=3DBSD-3-Clause \
+    file://pkg/mod/github.com/klauspost/compress@v1.20.2/zstd/internal/xxh=
ash/LICENSE.txt;md5=3D802da049c92a99b4387d3f3d91b00fa9;spdx=3DMIT \
     file://pkg/mod/github.com/kortschak/wol@v0.0.0-20200729010619-da482cc4=
850a/LICENSE;md5=3D5a0acdb344844a21e2df8bc2e1fe5f2d;spdx=3DBSD-3-Clause \
     file://pkg/mod/github.com/kr/fs@v0.1.0/LICENSE;md5=3D591778525c869cdde=
0ab5a1bf283cd81;spdx=3DBSD-3-Clause \
     file://pkg/mod/github.com/mattn/go-colorable@v0.1.15/LICENSE;md5=3D24c=
e168f90aec2456a73de1839037245;spdx=3DMIT \
@@ -78,7 +77,7 @@ LIC_FILES_CHKSUM +=3D "\
     file://pkg/mod/github.com/tailscale/netlink@v1.1.1-0.20240822203006-4d=
49adab4de7/LICENSE;md5=3D2ade771c7d7211af507864e8dd520529;spdx=3DApache-2.0=
 \
     file://pkg/mod/github.com/tailscale/peercred@v0.0.0-20250107143737-35a=
0c7bd7edc/LICENSE;md5=3D94eaeed21686fd9816f57f86b9914071;spdx=3DBSD-3-Claus=
e \
     file://pkg/mod/github.com/tailscale/web-client-prebuilt@v0.0.0-2026091=
7222731-e0ed2d0d0fea/LICENSE;md5=3Da672713a9eb730050e491c92edf7984d;spdx=3D=
BSD-3-Clause \
-    file://pkg/mod/github.com/tailscale/wireguard-go@v0.0.0-20261106233718=
-9e0ab45c16ca/LICENSE;md5=3D995598bc9de2b4c987c2cb87fc24f341;spdx=3DMIT \
+    file://pkg/mod/github.com/tailscale/wireguard-go@v0.0.0-20261121000637=
-a8c4fbf26d6c/LICENSE;md5=3D995598bc9de2b4c987c2cb87fc24f341;spdx=3DMIT \
     file://pkg/mod/github.com/tailscale/xnet@v0.0.0-20240729143630-8497ac4=
dab2e/LICENSE;md5=3D5d4950ecb7b26d2c5e4e7b4e0dd74707;spdx=3DBSD-3-Clause \
     file://pkg/mod/github.com/toqueteos/webbrowser@v1.2.1/LICENSE.md;md5=
=3D7b9e45681a3ffc9b3d92b1bc3951385d;spdx=3DMIT \
     file://pkg/mod/github.com/u-root/u-root@v0.16.0/LICENSE;md5=3Dbf431bf3=
03eaf01f17bef6624d9f2208;spdx=3DBSD-3-Clause \
@@ -88,17 +87,17 @@ LIC_FILES_CHKSUM +=3D "\
     file://pkg/mod/go.yaml.in/yaml/v2@v2.4.4/LICENSE;md5=3De3fc50a88d0a364=
313df4b21ef20c29e;spdx=3DApache-2.0 \
     file://pkg/mod/go4.org/mem@v0.0.0-20240501181205-ae6ca9944745/LICENSE;=
md5=3Dfa818a259cbed7ce8bc2a22d35a464fc;spdx=3DApache-2.0 \
     file://pkg/mod/go4.org/netipx@v0.0.0-20260823151212-3075585bcbeb/LICEN=
SE;md5=3D628df198dc9e033b86b8eedff039ff86;spdx=3DBSD-3-Clause \
-    file://pkg/mod/golang.org/x/crypto@v0.58.0/LICENSE;md5=3D7998cb338f82d=
15c0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/golang.org/x/crypto@v0.59.0/LICENSE;md5=3D7998cb338f82d=
15c0eff93b7004d272a;spdx=3DBSD-3-Clause \
     file://pkg/mod/golang.org/x/exp@v0.0.0-20260908205506-85c1c2202aba/LIC=
ENSE;md5=3D7998cb338f82d15c0eff93b7004d272a;spdx=3DBSD-3-Clause \
     file://pkg/mod/golang.org/x/image@v0.46.0/LICENSE;md5=3D7998cb338f82d1=
5c0eff93b7004d272a;spdx=3DBSD-3-Clause \
-    file://pkg/mod/golang.org/x/net@v0.60.0/LICENSE;md5=3D7998cb338f82d15c=
0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/golang.org/x/net@v0.62.0/LICENSE;md5=3D7998cb338f82d15c=
0eff93b7004d272a;spdx=3DBSD-3-Clause \
     file://pkg/mod/golang.org/x/oauth2@v0.37.0/LICENSE;md5=3D7998cb338f82d=
15c0eff93b7004d272a;spdx=3DBSD-3-Clause \
-    file://pkg/mod/golang.org/x/sync@v0.24.0/LICENSE;md5=3D7998cb338f82d15=
c0eff93b7004d272a;spdx=3DBSD-3-Clause \
-    file://pkg/mod/golang.org/x/sys@v0.49.0/LICENSE;md5=3D7998cb338f82d15c=
0eff93b7004d272a;spdx=3DBSD-3-Clause \
-    file://pkg/mod/golang.org/x/term@v0.47.0/LICENSE;md5=3D7998cb338f82d15=
c0eff93b7004d272a;spdx=3DBSD-3-Clause \
-    file://pkg/mod/golang.org/x/text@v0.43.0/LICENSE;md5=3D7998cb338f82d15=
c0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/golang.org/x/sync@v0.25.0/LICENSE;md5=3D7998cb338f82d15=
c0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/golang.org/x/sys@v0.50.0/LICENSE;md5=3D7998cb338f82d15c=
0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/golang.org/x/term@v0.48.0/LICENSE;md5=3D7998cb338f82d15=
c0eff93b7004d272a;spdx=3DBSD-3-Clause \
+    file://pkg/mod/golang.org/x/text@v0.44.0/LICENSE;md5=3D7998cb338f82d15=
c0eff93b7004d272a;spdx=3DBSD-3-Clause \
     file://pkg/mod/golang.org/x/time@v0.16.0/LICENSE;md5=3D7998cb338f82d15=
c0eff93b7004d272a;spdx=3DBSD-3-Clause \
-    file://pkg/mod/gvisor.dev/gvisor@v0.0.0-20260915211658-a6f909f08a72/LI=
CENSE;md5=3De566fe37b81dd469e93876dc021ca01c;spdx=3DApache-2.0 \
+    file://pkg/mod/gvisor.dev/gvisor@v0.0.0-20261117040555-0303b2605d5e/LI=
CENSE;md5=3De566fe37b81dd469e93876dc021ca01c;spdx=3DApache-2.0 \
     file://pkg/mod/k8s.io/client-go@v0.37.0/LICENSE;md5=3D3b83ef96387f1465=
5fc854ddc3c6bd57;spdx=3DApache-2.0 \
     file://pkg/mod/sigs.k8s.io/yaml@v1.6.0/LICENSE;md5=3Db5d30dd5bc47d1b56=
b678ac06dead1c7;spdx=3DBSD-3-Clause \
     file://pkg/mod/software.sslmate.com/src/go-pkcs12@v0.7.3/LICENSE;md5=
=3D259f3802525423b1a33efb1b85f64e18;spdx=3DBSD-3-Clause \
diff --git a/meta-networking/recipes-connectivity/tailscale/tailscale_1.104=
.7.bb b/meta-networking/recipes-connectivity/tailscale/tailscale_1.106.1.bb
similarity index 98%
rename from meta-networking/recipes-connectivity/tailscale/tailscale_1.104.=
7.bb
rename to meta-networking/recipes-connectivity/tailscale/tailscale_1.106.1.=
bb
index cb2a71a554..b079d20a38 100644
--- a/meta-networking/recipes-connectivity/tailscale/tailscale_1.104.7.bb
+++ b/meta-networking/recipes-connectivity/tailscale/tailscale_1.106.1.bb
@@ -12,7 +12,7 @@ SRC_URI =3D "git://github.com/tailscale/tailscale.git;pro=
tocol=3Dhttps;branch=3Dreleas
            file://default \
            file://tailscaled.init \
            "
-SRCREV =3D "cbc74fe48ef1b1649f69a4d9a602319427e25102"
+SRCREV =3D "ca97d565daae99bf53b1f45f28c36ee081a14f04"
 # Stable releases have an even minor version, odd minors are unstable (-pr=
e)
 UPSTREAM_CHECK_GITTAGREGEX =3D "^v(?P<pver>\d+\.\d*[02468]\.\d+)$"
 SRCREV_SHORT =3D "${@d.getVar('SRCREV')[:8]}"
