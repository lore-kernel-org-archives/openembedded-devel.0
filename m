Received: from MA0PR01CU012.outbound.protection.outlook.com (MA0PR01CU012.outbound.protection.outlook.com [40.107.57.67])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2013.1796364990661314902
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 22:16:31 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bmwtechworks.in header.s=selector1 header.b=TbiEz/2o;
 spf=pass (domain: bmwtechworks.in, ip: 40.107.57.67, mailfrom: upstream_ip-sh@bmwtechworks.in)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uXJdTgYhTfmSgCSFlEB1L9I75lhNdqHEQUNI4W9gsHCrJqNUO/uFq5TMZJZ6GmWFx4LqDkEANcOgFxgoQhYp5VqshciAd3JyYLSaCsTa3QwS8XiLaEuRYVrrCcWNsZsxV/LF+OP9IbV2pEGlyXrpa+SZ2PVlQuu+Ipd5Lboc5Uj4aZuRTHUQxx8yMNcsziN4HGsAGvzfobGDGEgXF7uOBhf6D5lCM4tRblflKlN4dC86hKN4xZPcel+KmdjoCojdKaa2S1BWDPNprev5Gmt+6WYIJKHtNddbiRNK+gJytGFxDGidD+lu2bFadtOGv/ovprdTYsc09KcqbGhU7r2iYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qNcbsXVjqwI8jI/tIczz42OhElcyPKg35q6G0HD6f9Q=;
 b=t5XO7rJ670HeNY7JEU2P2mP1RdRYow3RSfu9wrAXoG0jhYQPKxieH+y1t0nTomgxO75hMRLcICAPWnnouTViW6q9E0nor0LJKVVw+iEUkfvgZB94ppdl39TTx5BjCKFz0sRCacFUC4912xF4zw/leh7mJw2SqNsLz4yBtxpWa7KKmy3aNQsMKTsC414/x4AzLNwTiiVQPeuc4eu7SHfgi0B2g4O/5oifRXIxnezjcAP6B42P4k2Jk1DHmYEhiOS20LTpnEEfyb25yAoYE6qz06nNjYV4pK40Ez5bux7Bum7K4K2HgOfmQJjTq4HX0i5vyIR2M9IBTLkNyBAKyRdXMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bmwtechworks.in; dmarc=pass action=none
 header.from=bmwtechworks.in; dkim=pass header.d=bmwtechworks.in; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bmwtechworks.in;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qNcbsXVjqwI8jI/tIczz42OhElcyPKg35q6G0HD6f9Q=;
 b=TbiEz/2oDWaSkJGFhwbws2irEf2pjDfXGCXU31vvq02DL7rvz94WS/H75DXnzd05QkALp30eq6PkleJhsrv9q3GAx4512vFO2RyExqGGEf/Etnvqv/+5So8WpKh/YJyEPNFo054WG28WKKBexvSMOtlz/JYnbPtQWAOiCo76e/9a2To+GCKkVCtzi51sY838YfJUhShjamIAIGhS/c60ahPOfdwbUvdKGl7M+PphoeJ3spy8e9burGSyu8XO2kTAf+rnWsXLf22oaYUk5cVXtvICmQNMjPVMp27u/ndHGcIvKa9r+uAHhIyoF/WC1Ifuh9MpZ28q6RnyhGpoVNgomg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bmwtechworks.in;
Received: from MAUP287MB4780.INDP287.PROD.OUTLOOK.COM (2603:1096:a01:1a3::20)
 by MAYP287MB3689.INDP287.PROD.OUTLOOK.COM (2603:1096:a01:14b::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 06:01:41 +0000
Received: from MAUP287MB4780.INDP287.PROD.OUTLOOK.COM
 ([fe80::bfdd:13d0:6cd2:f14]) by MAUP287MB4780.INDP287.PROD.OUTLOOK.COM
 ([fe80::bfdd:13d0:6cd2:f14%2]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 06:01:41 +0000
From: Suresh H A <UpStream_IP-SH@bmwtechworks.in>
To: openembedded-devel@lists.openembedded.org
CC: Suresh H A <UpStream_IP-SH@bmwtechworks.in>
Subject: [poky][scarthgap][PATCH] curl: mark CVE-2026-80231 as not applicable
Date: Fri,  4 Dec 2026 11:31:33 +0530
Message-ID: <20261204060133.42098-1-UpStream_IP-SH@bmwtechworks.in>
X-Mailer: git-send-email 2.43.0
X-ClientProxiedBy: PN2PR01CA0091.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:27::6) To MAUP287MB4780.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1a3::20)
Return-Path: UpStream_IP-SH@bmwtechworks.in
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAUP287MB4780:EE_|MAYP287MB3689:EE_
X-MS-Office365-Filtering-Correlation-Id: c4a63cb5-ff45-40c4-a751-08df51cc1104
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|52116014|55112099003|18002099003|38350700014|10067099003|56012099006|261028144727099003|261022105027099003|261021121427099003|261102123227099003|261022075727099003|261021123027099003|261026121527099003|261026130827099003|261021133027099003|261021135927099003|261026140227099003|261026135527099003|261022113327099003|261021130227099003|261022115727099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: 1uLiEGBBkdE0O+/BBKhIAgBb3RFrbSdXhw/NrBZkXKENow2eY38zLFWq3TTzjTdC5yayPPgRFCNEm9g+fLBfjCBNVVuQvEElOPXUjJTe6pY8Rtol4QVXkDIwC925AdYHoT9vOCIOEnmyWcJ6L7jsnbHPkrtbj+SwSTQwEx3K94iKqKKDfgeR/CowxPyIxthG4hf56R1eua3CeoNSjPpQMMDdVQ34TE30sBQkL+bD53FgPLVGR8+VjgM4PP0FFntOb5eJEtb4ehvMpu9CtHmcWPGsc8CDREQW7ZzKiS+NvI+KzLMrYWbrUxUC/Co9Ck8rtVR63ocbdrQ1NnVKIu5054c3+7dOqqsv1RtPYx65XZkOBDBQ1EPoWoqciodDWJO01mzoMpP5tzvjqSMxBzwTXoZmSXvhcdjugcCodF0Pm2TWSYJpWdj2hKHzLPpwnPqNnq/HM8jHUNvTppJ/mVETpLF+O8ZkUlqqkvSQ1mMdvr4ixnmRlOZ3ErkHFVU7mJiaCvjJ3LttpXx1zkfh98lCwe/zrui0zkeQF8al4xZTuZbBPUVacMr8hpIonN/2bQDGRi1UpyGCfIX2c6ujDyEOa6/tTOutmNz0oP725a6YZKWzoh2DHaCThUT4597r49VKKVs2ABwzSHGKLanY3zzAmk0/j5chRTsTQL0pWmflo3h6WYyZpBrGLgAHkSNvgeN1nVtumIc3ndXDzTpu/WM72byhzC7LFdx9+arewi9/bns=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MAUP287MB4780.INDP287.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(52116014)(55112099003)(18002099003)(38350700014)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261022075727099003)(261021123027099003)(261026121527099003)(261026130827099003)(261021133027099003)(261021135927099003)(261026140227099003)(261026135527099003)(261022113327099003)(261021130227099003)(261022115727099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?sQrPTJ8lOJchsRnjGS6Nt++WYsjTLAON50jJqbeu8Vb+Jjid/N37qfWTCUNk?=
 =?us-ascii?Q?F2IPerzQ5ke8N1AQIP5Up08PDggLPh9EEJfP/DjTgCNHO+mG7oYYx1F4LXzx?=
 =?us-ascii?Q?bnW5/GeOVdoMI23eJfufRDxyuH6h1U2224SifSxLJTsH1zgjdWck1nmNnBxh?=
 =?us-ascii?Q?siYxdL3Ym9GD67DR9N4ypsb6cyfdR2n9cTtuXH8UJysukmP+NBzhrz0tZmUX?=
 =?us-ascii?Q?GcHMtq4ACo2xnGc4X5MO+ShyulFSpDvkwSMhcs9sks4YbXKwUP4u1TkNQjOW?=
 =?us-ascii?Q?ruydI5IR72FqsAARcMy68mLtRyfjARjvegqkiLSszxbisBtJrDwk3o374CO3?=
 =?us-ascii?Q?SoU0RO2qYu1sTstWaQ/fH+GLg2RDKnxYsDK7rkAbdAG/PJp2nVKI0bro/Hs7?=
 =?us-ascii?Q?bGEx9piEMdAYGYk2861h6tXCk2iFZosjWwWOY/AFNvAaTav8f6mIuEr+uiDl?=
 =?us-ascii?Q?vFD3zaxvrfJr/fAFxd7fNixGv+H+HJyLQBmTTIHDZ5CBUxnpb6qzm0e/BvDM?=
 =?us-ascii?Q?oMDialyYHzUtiphzZqfYj/3c/U5eQCaHAHau0IVHWx3e7L/OihJanNpuPsTK?=
 =?us-ascii?Q?8WpehF/Dc/8jowTNcvsmCoXoX0/Liu4L8pmmalcxybk03TGKPLLnCii8CNCR?=
 =?us-ascii?Q?Nc7XhdlVly/A5KHgXjVwSmcNjCvitmEOuQZECma9KwIRMPGolBLUw/m1/BDN?=
 =?us-ascii?Q?MJKT8AGxjNcHgGU1eh0vHLV8e3DbXIlmnq5byVGzb7jlnti4pLlLa+YyodsU?=
 =?us-ascii?Q?Ejr7YAu20ziDBW7Yi3BINhaZWeKcTPNv8WwOSC3M9yBQfUXk0/QeRQ+EU0SS?=
 =?us-ascii?Q?T7Z/kSAdYuaSw29Qjn/jOHjVfXCLP2KFiyt7+UmcBr2hzT8otXdqAYaowsJ/?=
 =?us-ascii?Q?lO7vEaiQaonzuXYX/6AtqYsQii70mQcJF3yHx5CU2QRs/XsRikQnPpqumVZS?=
 =?us-ascii?Q?aKfcf/KNoWpox19frP4l+rPhm1GlcmsNtrXR4YwxB9UnieZAuIQIosMYf9Gd?=
 =?us-ascii?Q?LWuSJyKLpQ0pXQsqONEa19MNobbDax7Qgmmx2D+KRyrrAvFnvoRr0OY9If6Y?=
 =?us-ascii?Q?8O1HODrMNvDwWOTPts7MK/p5/MbtsQAUfVxgzhUUnhIHzLJY0XgVoaY72M6i?=
 =?us-ascii?Q?Be7knAEO9eqz1EUUxGfp3jO7VIup3/0ZMNcNDgfcCJg8iEGxJelKusM1EfaU?=
 =?us-ascii?Q?qIG3hrNEV1kxg6ZImqn6cPpzUNrWhPw2nlnn+Pbv0qCgbMslL/+9VD4a0aJO?=
 =?us-ascii?Q?wk5lnvWZrB4Fh5D8QtCdNsJozrqIQlw0vjYO5ejvJ8Eg9kOf513tWu0dk3K4?=
 =?us-ascii?Q?9aJRK8NyPFrnWk7QAD49Ph1ME7iL57zr9Vm70zP/j0zlEqaUYo5GPTeJZe3j?=
 =?us-ascii?Q?/Zy2crkUkvRlE98V9yR+HJZSO5BhTRyu/nBKHK9SYptjhcQ7nJ2wbr0d0R1R?=
 =?us-ascii?Q?fMKFVizrHX0v8EVCvMgwqW0KT/m9nMPOD18ZwzhemTNfZZtyblbj8vnWe0mV?=
 =?us-ascii?Q?o/nemkw6CYbH7J4vVGobIFSmbYBwYDBl+Ykrm/AAkA3E7SMQ6AB9UT/iARY0?=
 =?us-ascii?Q?JnsTfzxmQlrcu/VzjyXDZuefBa/d0C1E6xYjC04J0qfNf9g6menLG/TuANfu?=
 =?us-ascii?Q?u5snJE7iJXFDCvjanQCejrBSHIuUtCaX5lnWh6juE465leaEZRAfpAfTOy27?=
 =?us-ascii?Q?AT5Fu0qL5lyAHcwkS2LZXzKglxwm78C4bo09epMXXXiGMkdKz6Kwbm74nKCv?=
 =?us-ascii?Q?3tFv5NebpK5t+1MVJW6qpkhdLWsvHOQ=3D?=
X-OriginatorOrg: bmwtechworks.in
X-MS-Exchange-CrossTenant-Network-Message-Id: c4a63cb5-ff45-40c4-a751-08df51cc1104
X-MS-Exchange-CrossTenant-AuthSource: MAUP287MB4780.INDP287.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 06:01:41.1887
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 970fa6fd-1031-4cc6-8c56-488f3c61cd05
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QZ/GiJtEdVeh+lKgD0Cc3p2ZzjjmYheSJIB6gCP5U+Fq/iSDThOx3KSYl7SVj2WXU2kZ1Zy3meHSU7hmOuA5AKXH+JPV/B6Sjau04njX+WI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MAYP287MB3689
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 07:08:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134010
Content-Type: text/plain; charset="utf-8"

CVE-2026-80231 describes an issue in libcurl where HTTPS
connections may be incorrectly reused when different Native CA
Store settings (CURLSSLOPT_NATIVE_CA) are used.

The vulnerability is specific to Windows and macOS platforms that
utilize the native certificate store. Linux-based Yocto targets use
OpenSSL/GnuTLS certificate stores and do not exercise the affected
code path.

Signed-off-by: Suresh H A <UpStream_IP-SH@bmwtechworks.in>
---
 meta/recipes-support/curl/curl_8.7.1.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta/recipes-support/curl/curl_8.7.1.bb b/meta/recipes-support=
/curl/curl_8.7.1.bb
index 4f6ffbbed5..945588c25f 100644
--- a/meta/recipes-support/curl/curl_8.7.1.bb
+++ b/meta/recipes-support/curl/curl_8.7.1.bb
@@ -72,6 +72,7 @@ CVE_STATUS[CVE-2026-9547] =3D "not-applicable-config: vul=
nerable libssh backend is
 CVE_STATUS[CVE-2026-82209] =3D "not-applicable-config: public suffix list =
support is disabled by the recipe with --without-libpsl"
 CVE_STATUS[CVE-2026-12064] =3D "${@bb.utils.contains('PACKAGECONFIG', 'lib=
ssh2', 'unpatched', 'not-applicable-config: SCP/SFTP support is not enabled=
 in PACKAGECONFIG', d)}"
 CVE_STATUS[CVE-2026-19931] =3D "${@bb.utils.contains('PACKAGECONFIG', 'krb=
5 negotiate-auth', 'unpatched', 'not-applicable-config: GSS-API Negotiate i=
s disabled', d)}"
+CVE_STATUS[CVE-2026-80231] =3D "not-applicable-platform: Affects only Wind=
ows and macOS systems using libcurl Native CA Store (CURLSSLOPT_NATIVE_CA).=
 Linux/Yocto targets use OpenSSL/GnuTLS certificate stores and do not exerc=
ise the vulnerable code path"
=20
 inherit autotools pkgconfig binconfig multilib_header ptest
=20
--=20
2.43.0

