Received: from MA0PR01CU009.outbound.protection.outlook.com (MA0PR01CU009.outbound.protection.outlook.com [52.101.227.27])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5929.1796706280108729864
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 21:04:40 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bmwtechworks.in header.s=selector1 header.b=RcMp8n8y;
 spf=pass (domain: bmwtechworks.in, ip: 52.101.227.27, mailfrom: upstream_ip-jj@bmwtechworks.in)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WH7npFee9WpP20TvxVwobSn1kTu0MWN94+kIShLWk5HW848GgSAhVVsvyROFGCPVzdAajFi9MYSKbhJMJKK1cVbtvEyM+nB+y+6ooK6LMBBGGiWOHoSOsDothxsms3kNYGNs0RXEqDOviFXQUB+LQLFGlcggk4akXCwBvucbCMw3xs7BsHKmKwn5Xe4jFOGCvdug3By26mlZOXv7GVa/C3h2FdjqUwmCklo+GB4uJwcR7tY/v9lHLsgLM1Vrv7Wv6e+m9S+wFM9HS7O4evpcIVLJ91BvkC8V7noEGdMPZvg8GMkzlLO+37Z2vIE8ED1unI5W7ReEiMKXDo8Z+GILmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ODBWnwMM/Jsu7vdPjrhpqFLlwDrwvJVUWPDvx69JhSI=;
 b=NgG5yd8MKNGQ7HPo3mfgK8U2g17Dh1ndbIVtU0Uh7caH3dBQqIGNX9tpe3l5PYbOfQUx5GPnZjUaMLjin51kZQpNnY+eNHjkCaCJdEDYg8tDrN+KHnum8XMtaW3kSaulLs8Hnj79h+vUg17pELFBdMGNlMGaNB1dOfTc9EzjVA8SN7tPVzlNMfa3OVy5A4AykNa+c5KuLDgUwTRI8Kh5AxNv71fh7i6T2LNneGCcOj9zkyyeullOZEZ59eiF00bbYIlmOAQQ1s6CxPeD90C3HrR1owmxL1LYtqdxrbcdJ34SGirFrbuODQDTAu3iqdk9rZg4vbfeYSyEQbsbJP536A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bmwtechworks.in; dmarc=pass action=none
 header.from=bmwtechworks.in; dkim=pass header.d=bmwtechworks.in; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bmwtechworks.in;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ODBWnwMM/Jsu7vdPjrhpqFLlwDrwvJVUWPDvx69JhSI=;
 b=RcMp8n8yVyPaz18h/hckx9EEtvF8cRlIR/6gi5eEIhn0laf6BXZFdAtHKhkBwZuHukq1fWgD2hKiKsb67iQd8cV4tPZ+CZGe9rjdCwEYTQDZDNxMsyFIH4ZUKFE4divi86wa1btsKT8yNe+BNl2tRiHjv7LkKml5m8YW78g0PiknvokMLk6BARd/Q7nirvD7f9JD89WMh3Yzjsg3yFy7kn6IpDl54rgt4kboBpmspQo/3sh+Taf5zTHOunAE3GM9mADD/Xuf8aGGneqqN2DGoCIy0b+TTWRWFe9/BcBkypagIcv+AoRDu1Zde87cyYA10Tl8yE77cXpOP36vQn9OOg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bmwtechworks.in;
Received: from PN4P287MB5052.INDP287.PROD.OUTLOOK.COM (2603:1096:c01:308::12)
 by PN2P287MB2159.INDP287.PROD.OUTLOOK.COM (2603:1096:c01:1c8::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 04:47:34 +0000
Received: from PN4P287MB5052.INDP287.PROD.OUTLOOK.COM
 ([fe80::fe2f:5529:1a86:4f36]) by PN4P287MB5052.INDP287.PROD.OUTLOOK.COM
 ([fe80::fe2f:5529:1a86:4f36%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 04:47:34 +0000
From: Jackson James <UpStream_IP-JJ@bmwtechworks.in>
To: openembedded-devel@lists.openembedded.org
CC: Jackson James <Jackson.James@bmwtechworks.in>
Subject: [PATCH 2/2] nginx: fix CVE-2026-118899
Date: Tue,  8 Dec 2026 10:19:12 +0530
Message-ID: <20261208044913.2023091-2-UpStream_IP-JJ@bmwtechworks.in>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208044913.2023091-1-UpStream_IP-JJ@bmwtechworks.in>
References: <20261208044913.2023091-1-UpStream_IP-JJ@bmwtechworks.in>
X-ClientProxiedBy: PN3PR01CA0087.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:9a::12) To PN4P287MB5052.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:308::12)
Return-Path: UpStream_IP-JJ@bmwtechworks.in
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PN4P287MB5052:EE_|PN2P287MB2159:EE_
X-MS-Office365-Filtering-Correlation-Id: d232a2c3-5207-4f70-07ea-08df54e66008
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|52116014|23010399003|1800799024|366016|11063799006|261009223027099003|13003099007|55112099003|18002099003|22082099003|260925021911599003|260925021311599003|10067099003|261028144727099003|260925022911599003|56012099006|261102123227099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|38350700014;
X-Microsoft-Antispam-Message-Info: +k+WmaiiiKHONrMonJiH3p4oJQT2GvN8XIZL/AbtdBYVQdX8iskoa0rvRKXjjEQFQxKkC7A8g89aPlg3GPuw2FKfh5DEV7Ld9/Vq8MQWyhODmyU5m48ce+6WAeYGkUbJydro5SXbUM8s/QDgeAFDJz5PKd+eUtukfH6Yzf+BNkZ6WRTFv/hgR8yW9i1DJKuqGP2cNhnUUdOxsumViK3HkCgHUQRBSyTSTY76ym+VjjttVd0kTLXuYdWnE4id+rWBADcK5zaLJjvmsc9H0g+PTdUOozWpQ5c7+1FnxOaoDJjuCSgVDhKlKgfGGnKdgQhPusZ+awo31XOggX9BikpDnPp5BnCD+e1KvmwNKx2FDcTK/3I2EP1FJpujpMhxs29kZvcLqbCUMx3UCKLaonmwmLpewlcX0s5C3xahkKHUgVpUMWzGmSPuToKp94W+zxWjJ/lSiKyOde9qWl9aLupf0bylrPnU6/NIqKDDa3CRzvDGSV1jJWszggwIYZ1LVaTODYZ5AyAb4oXUlpll7SvbZfLDckjrCcdKNghOrYN5tQKB8ZZzFIW27ghw79axlx1Fns+rXbc0hjSWNtLzvOSUhU+7m+NKw7GsWevYFJbqvOUTfaXS4QmNLk5cvmAig43fhcBpXQ/741ZHpdoWZLf05E519r0RKSTNdQL1O1YHQ88=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PN4P287MB5052.INDP287.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(52116014)(23010399003)(1800799024)(366016)(11063799006)(261009223027099003)(13003099007)(55112099003)(18002099003)(22082099003)(260925021911599003)(260925021311599003)(10067099003)(261028144727099003)(260925022911599003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(38350700014);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?4fvQk++ANvciKfQm9H9RX+5XAm9rfZEMyJgmdkK178TLL42eFxSnCWo3AsBO?=
 =?us-ascii?Q?L4FuKUuweR0wam92V8uRErl8MIZvzPaJLvLqFRsNLoNwwVyGO3IXuQWaXC9F?=
 =?us-ascii?Q?srFXHUc9UgJOoNYFYXBMu3bUhZMP/YGcLOnKYcNMCDcwGhi2msoVfPMwJN9Z?=
 =?us-ascii?Q?OVssmeNSIC3Ga7KhLbuG00L1O+M7Ugm0syCReh04BpWI9pgBqqtQWPX+AIk1?=
 =?us-ascii?Q?km5HGMlICd44QwROWhMclWaf4ExwKyRCQQfBrULNHzO1QOwvRR7LqdBuQGEr?=
 =?us-ascii?Q?tkiC5nENlF10Nu1gOThyQZpzOwew4J5MxzqPiEM0gt50KhBV0Lw9/x1F3kc4?=
 =?us-ascii?Q?SmCNdARlJakq2Nb6nP7Kbq+IjUr7D8oPF1ilkOeTOWANl5ZizJv4JQydcLUQ?=
 =?us-ascii?Q?5lvy9RRE8GcjCSNjoHgKSjoO+s58sZhMrl+D1e/sIh8G0kU1l09jj6PfpsZR?=
 =?us-ascii?Q?APJT2AsNi/NVVvNc9HmYY1gyXQEGZrxFsF3f76JoPmg9HQQMgYtTfet+qvgx?=
 =?us-ascii?Q?b05XmI1pK4999C9CgAb7HijFng4oUv/QQlWCCX4Tj29mJZrwnk0gUmrKqhSQ?=
 =?us-ascii?Q?Xnm9gExd0BHo2Ec3OWb7eGjWUK06OSw1vn1bJWvGzZOvkUnVeJl87aqFngyA?=
 =?us-ascii?Q?KXT5OrIAfOkIWL5g2fN3tgLUS2t9okUJfjWzdLhOCk3ZkVC+Y+itk9pvsGtp?=
 =?us-ascii?Q?57k/rnZukmReqfXlWJSkSpf1mWrGv4d1YG0WDuMEaNZ6SEqgsYwcU8aVuOhN?=
 =?us-ascii?Q?9x+0GES6MkDGW/B6aEqqOtlULEQA4I1W8Rzpjq0w0YaqBFPW0k2JDWdwU1ng?=
 =?us-ascii?Q?N5NGj7yXc3M1jR7EqtKmWyFfPPCXRynuF1H3ffJ1DMLQNgf/LOpoaX4ztwdI?=
 =?us-ascii?Q?VnD7G+SXmsWrvPH+b/SEeV3icOPqmtQfYsPwHIjB/YIRdqoQyzhd4iFAXoRM?=
 =?us-ascii?Q?B6o2d0MC2qjUWSVDG7D+6Yc9o/o9SP641QtMD5vgMYg1BZlaXYIW09VR7bS9?=
 =?us-ascii?Q?atv7Lh0dZHDrearX0eVSsRjroV68eDw3gucW931z04mxs+KfU6cSN9KMKY1l?=
 =?us-ascii?Q?1oGsTSC/p5sPe9T+NUI2xiy/EihsSzzIt9MzCWAiKgUnEn0IcoXqknAeXzc8?=
 =?us-ascii?Q?6L84YSg5vWcPj46/Di2JaLd/SizjwPaoDrh3N1B/ZFeR63MbIrbU5Dbavyf0?=
 =?us-ascii?Q?oOr8yXkXiklWJsUqzfDUXLI6eovwaDbvyUtdinhnqa+JGozYEhseyzbCSnjM?=
 =?us-ascii?Q?3+VZqt8sfhABZzhWlDiyxODofVYQf33Yhfumx3pJ01H0eks/MkgPJiULmkCk?=
 =?us-ascii?Q?33YL2iQetRWWgVvPgO7znugBwAzvmdPObPst9RKnf6pIZbr2cHsd/zGEOCtl?=
 =?us-ascii?Q?4Lp2CLGV/2AeDRktv/RwyHh4+c7rB95ESSztnC/kH8iqVRSJSFo2d+gm/tYw?=
 =?us-ascii?Q?j1CbFy+HYlJ0ZSn7paUcs4WeV7NhQ2fJ4xSeBcTzJTizNpfuzxDkmMLwXLry?=
 =?us-ascii?Q?N9u1saFmrivrSNA+88AZ+CWfjkFAGr2FhnCU3Q47rSbWRqU2tRye8EZWNX59?=
 =?us-ascii?Q?eYfP82hl0qzdgszXwFd2/MHwbr+DST/CmE7hrY3ovmTiLczSJ/vBJt81vMiZ?=
 =?us-ascii?Q?yiT8alFxIWjR0j+5rRjwkokIvUP7vld1kbBDt7CVqkdyOS4dH8V0nxiYD8rl?=
 =?us-ascii?Q?4cAzc/JXiC2hf53v5Qeun0xljjfLSADqtZcy8xesMqOsa0NurzPgzWnl4oWC?=
 =?us-ascii?Q?91aaBGVho35VMtqOqi0nbity2z2GRX8=3D?=
X-OriginatorOrg: bmwtechworks.in
X-MS-Exchange-CrossTenant-Network-Message-Id: d232a2c3-5207-4f70-07ea-08df54e66008
X-MS-Exchange-CrossTenant-AuthSource: PN4P287MB5052.INDP287.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 04:47:34.1555
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 970fa6fd-1031-4cc6-8c56-488f3c61cd05
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VPnuxpR/Tn9jV5VYdquBvz57MU2LUk+1NNIOcsVbqCXCXGBFzNqDdFTGUUaMg/cLEUyl7Qqt3brw9Ef1CvJpfuwHrB0FuzYNetTnca833/w=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PN2P287MB2159
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 06:05:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134208
Content-Type: text/plain; charset="utf-8"

From: Jackson James <Jackson.James@bmwtechworks.in>

This patch applies the upstream nginx stable backport for
CVE-2026-118899. The upstream fix commit is referenced in [1],
and the public CVE advisory is referenced in [2].
The individual backported commit links are recorded in the
embedded patch headers.

[1] https://github.com/nginx/nginx/commit/1b723277aa556ba4c6e40cc8f0f0b465e=
29c0a13
[2] https://ubuntu.com/security/CVE-2026-118899

Signed-off-by: Jackson James <Jackson.James@bmwtechworks.in>
---
 .../nginx/files/CVE-2026-118899.patch         | 43 +++++++++++++++++++
 .../recipes-httpd/nginx/nginx_1.24.0.bb       |  1 +
 .../recipes-httpd/nginx/nginx_1.26.3.bb       |  1 +
 3 files changed, 45 insertions(+)
 create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-11889=
9.patch

diff --git a/meta-webserver/recipes-httpd/nginx/files/CVE-2026-118899.patch=
 b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-118899.patch
new file mode 100644
index 0000000000..1a32e40cad
--- /dev/null
+++ b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-118899.patch
@@ -0,0 +1,43 @@
+From 1b723277aa556ba4c6e40cc8f0f0b465e29c0a13 Mon Sep 17 00:00:00 2001
+From: Maxim Dounin <mdounin@mdounin.ru>
+Date: Sat, 30 Mar 2024 05:06:59 +0300
+Subject: [PATCH] Request body: explicit handling of NGX_AGAIN.
+
+Request body reading indirectly uses the "do { c->recv() } while
+(c->read->ready)" form, which is not really correct, as for example with
+SSL c->read->ready may be still set when c->recv() returns NGX_AGAIN due
+to SSL_ERROR_WANT_WRITE (see 7351:2b5528023f6b), and therefore this form
+might be an infinite loop.
+
+Added explicit NGX_AGAIN handling for the sake of correctness.
+
+CVE: CVE-2026-118899
+Upstream-Status: Backport [https://github.com/nginx/nginx/commit/1b723277a=
a556ba4c6e40cc8f0f0b465e29c0a13]
+
+Signed-off-by: Elijah Zupancic <e.zupancic@...>
+Origin: <https://freenginx.org/hg/nginx/rev/392e8e2fd22a8461e75a67d5d33d85=
c07974e1e3>
+Signed-off-by: Jackson James <Jackson.James@bmwtechworks.in>
+---
+ src/http/ngx_http_request_body.c | 3 ++-
+ 1 file changed, 2 insertions(+), 1 deletion(-)
+diff --git a/src/http/ngx_http_request_body.c b/src/http/ngx_http_request_=
body.c
+index 93c69220c5..6e24131518 100644
+--- a/src/http/ngx_http_request_body.c
++++ b/src/http/ngx_http_request_body.c
+@@ -307,6 +307,7 @@ ngx_http_do_read_client_request_body(ngx_http_request_=
t *r)
+     c =3D r->connection;
+     rb =3D r->request_body;
+     flush =3D 1;
++    n =3D NGX_AGAIN;
+
+     ngx_log_debug0(NGX_LOG_DEBUG_HTTP, c->log, 0,
+                    "http read client request body");
+@@ -432,7 +433,7 @@ ngx_http_do_read_client_request_body(ngx_http_request_=
t *r)
+             break;
+         }
+
+-        if (!c->read->ready || rb->rest =3D=3D 0) {
++        if (n =3D=3D NGX_AGAIN || !c->read->ready || rb->rest =3D=3D 0) {
+
+             clcf =3D ngx_http_get_module_loc_conf(r, ngx_http_core_module=
);
+             ngx_add_timer(c->read, clcf->client_body_timeout);
diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.24.0.bb b/meta-webs=
erver/recipes-httpd/nginx/nginx_1.24.0.bb
index 4a268b0ba3..b1131786d7 100644
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.24.0.bb
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.24.0.bb
@@ -27,6 +27,7 @@ SRC_URI:append =3D " \
                   file://CVE-2026-42533-5.patch \
                   file://CVE-2026-15176.patch \
                   file://CVE-2026-56434.patch \
+                  file://CVE-2026-118899.patch \
 "
=20
 SRC_URI[sha256sum] =3D "77a2541637b92a621e3ee76776c8b7b40cf6d707e69ba53a94=
0283e30ff2f55d"
diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.26.3.bb b/meta-webs=
erver/recipes-httpd/nginx/nginx_1.26.3.bb
index 2e13f308a1..5e45304c4b 100644
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.26.3.bb
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.26.3.bb
@@ -9,6 +9,7 @@ LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3Da6547d7e5628787e=
e2a9c5a3480eb628"
 SRC_URI:append =3D " \
     file://CVE-2026-28755.patch \
     file://CVE-2026-56434.patch \
+    file://CVE-2026-118899.patch \
 "
=20
 SRC_URI[sha256sum] =3D "69ee2b237744036e61d24b836668aad3040dda461fe6f570f1=
787eab570c75aa"
--=20
2.43.0

