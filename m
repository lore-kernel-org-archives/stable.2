Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796828572;
	b=woigUKwTUrjGiKEC/hYTrr+oqPj2BrMsQWnV4lsgbTGq9/1WKmGS49HXn94UC+DW1TnC
	 8IQiA7hR1efltyhcj3gumRlMk2FGnse6I7kcEvNwLzZjPUyoxrWhk+9eA05K214rSsJKc
	 w7tgCk/Noxr4KhLv1s0YvobxMraWvEa8EmrvV5NUMa0zd2r0lqSkhAjAJtAURd8ONXJVV
	 zgwyyUm6TQpcyghI5jMOqfIT+qOo620hbJQK8ns1b5ZzWohqCJRWVwHtSZjwcRQMCLWuR
	 Z6xuJRRiMMpxHwEyS4D9A6MS4pIWeEI6Pzx2kfUjF0+yVGy+xDzv1tJ5NvXXEmdg+xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828572;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=QFiqyTjCNuxhHKqorpnGZJwt04WaDZAtaItUO8oyt2E=;
	b=w2VCFknfXeR5fpDTjQ1O9/gyFOHQIOMMipxyqT5ZVfuPo3M6G6e4bHB8FZyq9RNZoH48
	 JShBimTpUt3MiPRSeOcuHZ+FNt/tJgGbEs1YX8T8Yf5L7prFcWMc+BYyBvy72xbRemwiz
	 Sh83RWYKoVdXq8YUOmLHaul111XRCf6uhEDfrCG88aTbCmYMUaWvT3lIi5npwqLyci72z
	 xDxO/TX96kWQ1pjhixiiiokR7ptTqqT3j1HwNLreKi1fmvaOyG3CLUcYzdNXtDU/U/WzC
	 fyv5k5Mh/j/uyVbT0qJSRtkvs4kzJY+HJjpJxrkm4wJBj+hWKsjaFlaj1pXaZS0TkOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=Bdd8X2Mb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.9
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013009.outbound.protection.outlook.com [40.107.162.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8035C606A33C;
	Wed,  9 Dec 2026 15:02:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8035C606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=Bdd8X2Mb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=B1kxqZNTOeWVlxSkPZnspBgFxFhYndUZc7PW4uK9LjIzTFdcSTSw1fEWOS9aB1Ei35TtTGxlcevPHlE/wDBpCxXP7Gf1fxiydCn4MAiJ9XKKX5NZ1/lAU1qJb1bBVQ6D1cncxb5nLjL7rPzjo0BYT3Nc5XH4a1xTEvzCu9lpwlyWpVs/67GrfZQyWrbOAhXd/mAifywqVuiTgUqigFRH1rO+LykxexO8V2RNP2Td6vEL/zfe03iZa1X5qHVY7gx0Uwj5O6HrITkXH98F0UcMetVb8sSKxe4fG9LOplcN683yc+Cq2vRFtjpsFUZQP1/ghAboorooSey8fPvhrA2v0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QFiqyTjCNuxhHKqorpnGZJwt04WaDZAtaItUO8oyt2E=;
 b=RbzS7I1Sl2t2hCCd8N8lmHOZYy8cIzemuxk0A0jdfMgbUDtEPCWNn1ZdAWQFYS0PVP6+cLaROb0OCUNR993tFBYWK4X/0tWIcX/MzNI2P3qBwIyJ99EWvYzs0dTHkktjprX9lkigDGVbbLgnqqjYGh9qSWjggj2DhqpT7UOl4PFiyOGxrHPT4bknpJBxyxFiMEdX8O/pyQgMT9eUea6Ivde+ETZ+0sTTJB3FYbsm/CDPyiSkiYyg0fiqDMVG4Q7qih/UPOf2ANmZRfcyxJctMwzsoRqhimLhtC1ilbsVG8QxzKvmbmK+lEdtkr+p0nskwHAKYJBK13mHCN7KZMktlg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QFiqyTjCNuxhHKqorpnGZJwt04WaDZAtaItUO8oyt2E=;
 b=Bdd8X2Mb0zb1Gueq3BVjw+kCliaUZg/12OKtzHqzUUPLgoCB7bEKWBCc0i2klSyS85HRBxp2M19rS6CihHnU9Q3OSJlC49zc69Lj/wncc+FtHhHmSAOvPRk52CCmmWaguPN6y5i4lOaKPFnKZ/6whFkLgre0qsPA7uVwxbvU6Qxe/j0qO4TQFKCpdGiFdbKYgXn8aEFdOViwwt61E/uzzJLbENQ7By1sHp8yDbqzbWuzCV+piZc0ACqn2gCPhlW4AlTELwYsnhHx+shJx0PRHj9swpUaC6AfPWnUjltBOc6xIpALFvq1OR1O3kfZ/U1Xito72KV9jBOFKDxQfjozZA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by AS8PR04MB9127.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 15:02:48 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%6]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 15:02:48 +0000
From: Stefan Ghetu <stefan.ghetu@nxp.com>
To: Borislav Petkov <bp@alien8.de>,
	Tony Luck <tony.luck@intel.com>,
	linux-edac@vger.kernel.org
Cc: Sherry Sun <sherry.sun@nxp.com>,
	Peng Fan <peng.fan@nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Ye Li <ye.li@nxp.com>,
	LnxRevLi@nxp.com,
	imx@lists.linux.dev,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Stefan Ghetu <stefan.ghetu@nxp.com>
Subject: [PATCH v2] EDAC/layerscape: Allow building the driver for i.MX9
Date: Wed,  9 Dec 2026 17:02:35 +0200
Message-ID: <20261209150235.325472-1-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AS4P190CA0031.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d1::6) To AM6PR04MB4472.eurprd04.prod.outlook.com
 (2603:10a6:20b:23::20)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|AS8PR04MB9127:EE_
X-MS-PublicTrafficType: Email
client-request-id: 21121932-9219-401c-80c2-2555b5d0119d
request-id: 87d22f75-0143-45b5-3ff4-08df56057ce9
X-MS-Office365-Filtering-Correlation-Id: 87d22f75-0143-45b5-3ff4-08df56057ce9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|19092799006|18002099003|10067099003|56012099006|261026121527099003|261021121427099003|261102123227099003|261021123027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	bmGcinc+anqTqlOdJE8zqm01838oW1RXWNuZf2jPUAhMHFOVT3TE+K566StupOklhxNGBFq3v4Bkk8uMon1rOVqru+qiro0eu0BWrD+uU/yI93K9ulG0o5JikijzRXREnx1/ZNpYf6SyW6ZPyOn7xI9LE6Cj0opWeJJGpV1qHxCNdPeE/8NLEVnZH4W+j+CnR49+VV5Ht7ibby/bBwLSslPqtjn8i7yiTepDGXRqIQtU76ly4YZyDURZIos6FePWl8AwNIxZ205gvqnzZxKj8OTEUuRUor/HI0+/1k0sm3TZivOCmshkPaUH/DDp0i3Z//lkfxtemJbE9tOsnUzVDOf0aJoGdilMEwsww819hr4FgKU1Ajnu4zQSH51yyB0kk3pkosBJfeJeDONjBOZy39vNo0aVAuYcUQ7i88Nd2ru3zGKIOst7td0WrJdnIyFNCx/J19ZDkGeCnjUOXkRLbfurUcGhcyz6EKOg6p0qCj/kpmtjfOy+VBOgzJWziZW/hFccwjWSI8QB8cesPIvhGEM5zhw6KpLCjxS3UGu0Q5XnTfCtkU6Ye1lDFT/dz+4+tmHYG4SVLdlqcW6ieYeq05cQRNy4XwQUeFoUL5Vq9Z1zScYqTdg+7pAlpupLsCV95bUV8uABekqtgIMgBHsQsjiVJJF0bBlNQ34bBcW1aEg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(19092799006)(18002099003)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261102123227099003)(261021123027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?NMT6vNdJjtnlCDpS1ViHaNPkxnsTCuDq/9hNNNNs4iFXXHObZm8MC0DwWkIJ?=
 =?us-ascii?Q?DgmCs2GnSyAhA6VbR+jvV7dS6JzvtxrY6R3jRC5oHVvJnDBDVK7dVxZoh5Qe?=
 =?us-ascii?Q?kFX2VI54IIgh0k/B+CEyF0quJv9qftP3nHOb+aI2JSYZhKwbrDSxWVedOp22?=
 =?us-ascii?Q?fEjwZHT9MnDT5UGMHz0j89n8eucsI3w9/eh9Q7CyNZPXIhiIOWNh7Zkjxu2c?=
 =?us-ascii?Q?tEBsI55HJsXFaWDwEPRVPwMEhCObzIpvfvGSWUxUNCYvWsKVt+eliypUVCdY?=
 =?us-ascii?Q?S9zFXxngJW8ypPIuFiVvMn+e+K/Gc3r5hQ6Z0SPBp8+suK66fJJOt6B5k6WR?=
 =?us-ascii?Q?wKd5FKZY6oc88O39TVL/b1Yo1DHr45Dqs5SC860oAAhqy3YFGPomBEJe5IRh?=
 =?us-ascii?Q?YVdGwYeRpRml9IlMpPUOvAUxZdsMuFpoKXI61wepal4YcW8V0qIHsU3Vs5eS?=
 =?us-ascii?Q?/YA1UUjCRKkvAnmLjHt3j8lbUd+t8HYj6mdy7smc3n0vohWBMaA0XSaUzjBE?=
 =?us-ascii?Q?Pl/vZ8fw27axpA+SsA/raelTIa8+wTotwXdZrKZgtoBy6IeN3qgxhLxahzdn?=
 =?us-ascii?Q?ZDMurrdoxlmIVIzR761jIOIsAxnuIH3QjcnMEjMObEx+C0xbYzE3G1RhzC4R?=
 =?us-ascii?Q?4zsYbu1ZsjM1zExfUrL1EbDhjC9H1XVDqseOQqwWKY0XXYZms/46cq4rZHcH?=
 =?us-ascii?Q?f3uO3BhTfRfP77NTrCHAcNeq4YvxmAxsRTN0MDpDxtne04vmdibekblymp8f?=
 =?us-ascii?Q?Gzm4xasodFPoQ6f3XTHtIR5jpF6hD6CA0cCh5O+PUfN5YD7its0JHsDZ4T7f?=
 =?us-ascii?Q?dqetA+2mwL8/QeNSgWbr2V4pRdpjP7CLXfMNNeCs8LYxmsdsimvmrh9RBubZ?=
 =?us-ascii?Q?WulY1RkEJVsskyNGZW8OvyLZI3podJbYjCg+667pJ37s4iOTLxJ0UAATp+cA?=
 =?us-ascii?Q?Qwp1Rcp60N8K+aBZNeBLgf01/PekeRJUC/fd32m1rjgRQp9yBww05sXTJCQ7?=
 =?us-ascii?Q?BHyry0hqnohgF6vdOFVMohW+IfKo4Jv2Tap9nvkBCC0d+vsXlTzlyZYxWAMF?=
 =?us-ascii?Q?wukOsBp7Har7ugjOGgXYIy16zK9AN5hgeL5P094q4O+HmgMGsQQnYiDjKhQ8?=
 =?us-ascii?Q?QuSuf7nyX8Ta06moiE6unTuhhW/SP+4nbvyEmmUbwFq52HSVfyrKogT18leG?=
 =?us-ascii?Q?6zYTb/sdXVFvRW/HIxvw9Cm+WFFyo9HbP0V1Gwzvjs+qyNqZit7YWMga4K6f?=
 =?us-ascii?Q?AaLBKcstT4WjYxXKpEaoJv2RrVIjUUCWVWgNhjx/iFU16r/lYRywfEdx8H4W?=
 =?us-ascii?Q?LWiU5ppiKp93xkro0P9y+967AmBmhxJKYX4s74qJLOLl8caxx3CHj8PLeHxu?=
 =?us-ascii?Q?7wSLi9T4iE5QJiXaEnTzIL9sJQdwVSwYy88N08w1SnyQAqAtXhBV9+/LYuOt?=
 =?us-ascii?Q?HPCzM+MGoMqvtCnoBlGEj1Zq+A6KZCyZjtVscl2+G6DYaRoNLk5Mc8sQcyvl?=
 =?us-ascii?Q?J0vP//W9HdEATVAlLg5DB19KlaxlVI9cq1dnR7Jpisgvxvp5p1hG+fYuLGLs?=
 =?us-ascii?Q?vlNu4Vu4tYR9O/OayTA3aTfq54gE2fgQ8nRIzDBEdGInLnPc8jxpi3aEbhA2?=
 =?us-ascii?Q?rBLn59OVaB9ltt74+zfSzO4RpKxIPRV3Bh0rjP1eaX2yNlnT796axpuwTFsI?=
 =?us-ascii?Q?w7dHXf9o6OO5yclkntUgprmwx5h9Pxr0xSinp1aoPjNRf7zT?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 87d22f75-0143-45b5-3ff4-08df56057ce9
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:02:48.1947
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: j5R3VAB4JS8YGQo9m2HEAqAmyVcDe9uifT++hM8ljR0anbQjrdT5GGLi/lB/oiQY0h5eNP59QHaorn4VIN815Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB9127

From: Sherry Sun <sherry.sun@nxp.com>

Commit ddb8a8a022b9 ("EDAC/fsl_ddr: Add support for i.MX9 DDR
controller") added the "nxp,imx9-memory-controller" compatible to the
layerscape EDAC driver, but EDAC_LAYERSCAPE still depends only on
ARCH_LAYERSCAPE || SOC_LS1021A. A kernel configured for i.MX platforms
only (ARCH_MXC without ARCH_LAYERSCAPE) therefore cannot enable the
driver, even though it supports the i.MX9 DDR controller.

Add ARCH_MXC to the dependency list, as done for EDAC_SYNOPSYS and
FSL_IMX9_DDR_PMU.

Fixes: ddb8a8a022b9 ("EDAC/fsl_ddr: Add support for i.MX9 DDR controller")
Signed-off-by: Sherry Sun <sherry.sun@nxp.com>
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
---
Changes in v2:
- Depend on ARCH_MXC instead of SOC_IMX9, to avoid COMPILE_TEST
  enabling EDAC_LAYERSCAPE alongside EDAC_MPC85XX on PowerPC and to
  not tie the driver to the tristate SOC_IMX9 option (Sashiko review)
- Add Fixes tag (Sashiko review)

 drivers/edac/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/edac/Kconfig b/drivers/edac/Kconfig
index 4c70729..82f90c8 100644
--- a/drivers/edac/Kconfig
+++ b/drivers/edac/Kconfig
@@ -322,7 +322,7 @@ config EDAC_MPC85XX
 
 config EDAC_LAYERSCAPE
 	tristate "Freescale Layerscape DDR"
-	depends on ARCH_LAYERSCAPE || SOC_LS1021A
+	depends on ARCH_LAYERSCAPE || SOC_LS1021A || ARCH_MXC
 	help
 	  Support for error detection and correction on Freescale memory
 	  controllers on Layerscape SoCs.
-- 
2.53.0

