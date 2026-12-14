Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797254604;
	b=iH0VqGlXPoskP/Vk6alHGcTvBB3egyeV+yi4yXqaSIJ6gQPwPGDgTEM1GUlgT64S8lx3
	 oSBgsBuMdfOP+yjOYbXEIcqzdGu/ezuCLTvH1dDL278QPnUoi0NmEa7+9gwPQSN2dti5m
	 U2bbshwr0cdq+Nw2Da0ihpafoeKXyQ6Kdo6c+z8tEonCz2zO4yq3evujKuPPohuzEf964
	 IMWcRveBZSU+oPAgwCRDSMGBIe10MmfUhHsB04NFoI5CRabUVp0AtDSfCMWdiAiiUTdeT
	 TkLiLfeB3QUC+gPYH04Qs8MgGUSfvwYRORjIc6MT5L0+pboGPXo2oLwlcFd9nhzUMjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254604;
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
	bh=NiUizH41oR989+ASXpDTzecKrV+SlKREYwJCUsRK/kQ=;
	b=LfwJdSAkXA+W4Qqn6+DHAyAK14aC/YHVOzMWgKuC2R60P9vdvs1dNHqOkf0U5RZfyJVy
	 TT22dot18wBeWbeGL+G6sLINLmFfpz/t9gJfZhvmIOV2OR/4eyaOzGJJHoZYkc+r5XveE
	 1YfhmBsTr3VdDg7WE2w10A+qIzN7QdipvSRlY/OoE/KnooW5LM3g4xg0Rxv7EASjxeQ8m
	 7ALvvq1K2qQw2Fs4LhwVkovlaLLz5E9GkJ5HPM/KD6b4ak90NUv07y1XZMypGc8xscEx4
	 J4qMEEHNb5sGzEg/2Y0rpWkDgWbUuNqSAX46oWHQLypzw1y9UBnXNga8Ddy1ceksvjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=cBoKMnaR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.15
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011015.outbound.protection.outlook.com [52.101.70.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFCF0606A31D;
	Mon, 14 Dec 2026 13:23:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFCF0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=cBoKMnaR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RUFTeaJzoFxrUMu5saEPN0PT+AQzQOrX9NEUfydfZaBjtPdxwnUlzJALCv7diXCU/pOI1hCazlBLoDlBL2WJ4T0k0PrB0BT71yX8Dhv8YA6Hxx9AY5dOqw/TxDUaFJrURmeUZzofBZaecGoPWdczazvTHG+X2iLSI2nvrYO6IyoZKM1qmpYWQCf5yXgWoPsGIKPkeUEu8xb/SA8UNqTYN1RYEaJYB7p+upqI35H1vpXWULJlWPlltJ2oOWLP6mRoIGHUFvYzjgwtRu9uESXsLGJgjShGeQP+vwrExZLNXheH5KYd+Qi84diGoc7Gmj5YIJC8VyMb7S2xkGyT9is2CQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NiUizH41oR989+ASXpDTzecKrV+SlKREYwJCUsRK/kQ=;
 b=k0smCFueBSxYnV19m/VIEI8qMSzbAc9/U2h3iPRFJH1ye8v0c4DWPCePqzW8qiog8Uk+NENTGd3KGwEr/6tbaHpdpPtFMWXOd3GyITyLrAOcnvWYpue1tFhoZ32P2XsKcI/z8LAtAfdmQSPGrgWNY6tiI8q1BXjIAb2Fg75D6meTc4fwDHRnsKpQpwr61Irjr1e8FGVuXMrcU75G7ycQ3Squu/QwLMHagaKchjV4z2hkrfiAYCprI2dRlUZulSBuYh2rXYPAwJCshHpxzDCUqTu8eXeFBu1hlVrh/C+bSWQNCFfMQZhBuHp+dspmL2DZ88/gi49RSpbnN9yAnKFn4A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NiUizH41oR989+ASXpDTzecKrV+SlKREYwJCUsRK/kQ=;
 b=cBoKMnaRwc/b0pLy7chkHfv+cdK8N4sHMwo96mkkObPaZXGIOUZI2RBGsg/4lDcPxn0583na8KOyvtHcrQ3kII+VCI5xSxDK7dvxFl3dMeSXbEX6yrLg/3NEUMRyj3WaaINDQYT68GcHQvUNXAsFAwnBoHtm72ASlOBgxDz+ET8jGzMpjXX0kjOwHHQUda6gH+hGqi00AmJNBx9dZvY16ff2cPH2nVar1+rqM/E8nhCBj77cixjDh78yhnlW3KLRq2/5sKDDsYeZ71Tl6MHSBTy2nAfqVgxE197tVEg+BRgHT8uQH/URAfIXe8dXNxBsMkNjsLHgM0L4oYt1bYUQ3Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from DB7PR04MB4474.eurprd04.prod.outlook.com (2603:10a6:5:3c::17) by
 AS4PR04MB9481.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec 2026
 13:23:02 +0000
Received: from DB7PR04MB4474.eurprd04.prod.outlook.com
 ([fe80::c22a:1b5e:12e7:8b3e]) by DB7PR04MB4474.eurprd04.prod.outlook.com
 ([fe80::c22a:1b5e:12e7:8b3e%4]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 13:23:02 +0000
From: Stefan Ghetu <stefan.ghetu@nxp.com>
To: Shawn Guo <shawnguo@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Dong Aisheng <aisheng.dong@nxp.com>,
	LnxRevLi@nxp.com,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Stefan Ghetu <stefan.ghetu@nxp.com>
Subject: [PATCH] firmware: imx: scu: reset rx_size before sending a new RPC
Date: Mon, 14 Dec 2026 15:22:51 +0200
Message-ID: <20261214132251.2110038-1-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AM6P193CA0008.EURP193.PROD.OUTLOOK.COM
 (2603:10a6:209:8e::37) To DB7PR04MB4474.eurprd04.prod.outlook.com
 (2603:10a6:5:3c::17)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB7PR04MB4474:EE_|AS4PR04MB9481:EE_
X-MS-PublicTrafficType: Email
client-request-id: 34cfcecc-0fb0-49fd-96de-b9245fefd9e8
request-id: 5e95b9c6-14c9-4bc1-7802-08df59e560f3
X-MS-Office365-Filtering-Correlation-Id: 5e95b9c6-14c9-4bc1-7802-08df59e560f3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|366016|1800799024|376014|56012099006|11063799006|261009223027099003|6133799003|18002099003|261028144727099003|261102123227099003|261026140227099003|261021121427099003|261022105027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	M0WdSn1k7T24j2ZmQcWalILG4/u4P70HMvzQtmKcSRtrivVqsLchvzqk+kKAuyC9yTN7WfYFeHv9TmWOQzeNxQxMiVxdCxfHGSaOVTZhnpX/VtuYIXtqPU9zTC9HGinnf+l3/D7QzspehCaE+OphWiMk9ErPyM58iSNesPglYi5KedBI6x/U2q185fVfMdxvCI/TJGak6vBGoua+E8s+us7U7cKfL92GBDRoLqdcCRkZQWlIe/FF1TxC9K36Z788Q6dfwOqvJDxriWBd6QpooSpomwza594g6xDoRW41865eQjkjNbmtdRk6zfWO8DT7xHTMqXCpxjBTy2kQhmzElCtz5kdeQWHhcqGbeMOIkcQ30EI6CPfbV1kNJIpnMZ/8s5l/PJiipnbbzCbSwPLJd5nHkpf9Pwrh8sNYxq0832OCcMDFlpgc4f2SFCRoniIS8epNlCJ7j5ffdHvBJvj3PXHBN+bzCqpoRa79X/ySeTyhWITYHjjWEX1kFLOQhgOO221lHLBCOjAbd7KWFDZDhWKbBBs0HX7b06HYtURaH/fCjLffa8+hq9oPX61udNqqXPXvaykVpsBgEu/S3A+mkjvrOxNHIdG2DZFyCWj565C2oKRymrFQqgN+t9j0osHitRKzkLZw2ByuO/PcVpjZSmtsuQQKBTS08WfzUg+FVw0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(261009223027099003)(6133799003)(18002099003)(261028144727099003)(261102123227099003)(261026140227099003)(261021121427099003)(261022105027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?eIHwWokTyXvcevWIfNiSv9dcONNoPdt4Bybk+c37B6p7zvyDjA2wPESFJy0p?=
 =?us-ascii?Q?a5wydLX398ZZNCsSFyM7CmCvEKFBCD9OtGSKWqND6OYYBtSxfVwZUwVLfkDJ?=
 =?us-ascii?Q?Eer64RB+4medeNTLJXyh1tsZet62a9VqHHT4UCQzYnf1K8OZpe6V0JzlE98q?=
 =?us-ascii?Q?17dHHZnIJFVP99x16NstqhPszbTHEnbaUZXHZ+VBQUZTzeVYeaYgUV3T3QXx?=
 =?us-ascii?Q?31DhdorITukcRhGOpR8ukC9/ypc4JU1b6/h/0Wxr/i+l+WJMpZbRVKr8I1qK?=
 =?us-ascii?Q?xUZIQNq8M1sfRYMB7wjyd681uqSxuWsO1Ovh2llgKfx6knB8qSIo05ofz4ob?=
 =?us-ascii?Q?uIB/LzSqb3PiC+bFT0aLwNgX1/BNDp98Qt+x09U2eGzc/AacyW+ovEhyCq4I?=
 =?us-ascii?Q?imF45n3PZAvhuoViBvSC2qz3TqhjTdeTD5lzNxnbVW4Lf6yaYmRUyCCa7RGY?=
 =?us-ascii?Q?7C+f+vFHSkTRGGUrMXiyF+O/8+LsJZWTeLeEkcCYVSDtZ5pOjv1xDzu8Ue1z?=
 =?us-ascii?Q?jTXvyzV+/mDMRQUp623isL4+gpXB1lGn1IzSXBPxZQ7kkHR+Hpqx405YMdDQ?=
 =?us-ascii?Q?Ttq5nyBxFPF/8KEDDAHxx+h3ITBMfXsvo2wYk4u2uT6lB/T76/BtCYA7chCD?=
 =?us-ascii?Q?JiGf4eDYvlOHz6V944yL0dUi3kWN6Fr+enyL5pTCwbk1RNNW8cUN9GnB2Qj0?=
 =?us-ascii?Q?iaKSWxYNnHjyKbjTTCWz6qDNbdSGqGDTxFOAKFy99jIdauyu/gmJvexOzQS2?=
 =?us-ascii?Q?V5ZdiydHa5OtEUztpg8dSg7sMeyD2I3ZWTWL+aDawgTxPc4hWxD4KhsxaTGk?=
 =?us-ascii?Q?19kaOpqNpedtT6tzmoKSfUMqkYjvftu9jyHeDo8VuiMiicfNwPx3fYrgldjD?=
 =?us-ascii?Q?pQWxjkmkxlnNnlWs3Ox7QGXMhvtJzFFbItl8JobRewxbP/fNoRwEixan8hmE?=
 =?us-ascii?Q?iZ8jhy8mMiJvY2QfbYB7xC0/hvDhSELm16mTKUx7k285uC3JFki/SCzXz9+s?=
 =?us-ascii?Q?Hd4q3mHT2DWGLvQibHzKxV3396S/Qcmaa8Bo5K4PhFywS4wHCMxeAPQXRgGd?=
 =?us-ascii?Q?gcZZPS+YSRC9v5TArd3n8NT2Sc+tSBDrpGD+R1cDcuIjy+itMPzk5tDu5pUt?=
 =?us-ascii?Q?PrWMWYNSvo4HmCtQL872mKJ50daElHXmckAulWaNZ5nqIj/b7MLCSlbHJpXQ?=
 =?us-ascii?Q?As0KxGmt9UDagrdJfQLCDBDAlWw6kjDb8DVZBtExuCHusRCK+WM5qDT0zI8X?=
 =?us-ascii?Q?6chWOnQgUCiQn6Lik8WMwPyhktW5bcCSDr5/soP6gg+UoA+6mLfDyc+JDdHM?=
 =?us-ascii?Q?PUX2/xg5V7Vs4xkZVhDHj+ct3Jin3hQfmMqVs3M017NWzrOIvUQTg0PN7qL/?=
 =?us-ascii?Q?3aZTQzNTYUWsSFS/QdTX+iMBMKQFFg3MVJU0/S+YWXOE+hyyFvnNQXZtzfy1?=
 =?us-ascii?Q?lnoqDxYF+OBQ3r74eWj9RFHOfmoGR8b3+KBB3eTpOWIm1lIJEjA9wgXgGkFX?=
 =?us-ascii?Q?cdwTiZ1QRk8Jq9wvVLHQmBP7+8dK7+PMf3HgvEdJhRJ0o+rotLfpyWZ31wCt?=
 =?us-ascii?Q?p5Qy/YcQMMAOY7VXSxqv1iMoHg6OUupWguLuuFgEy3ySOQ0BVYxxtvaXI5ff?=
 =?us-ascii?Q?XGBtJyXn6xK155EfxCoOBSqxn359IdtPofsKwaM38RMHDnUKRfNdfdama4Ih?=
 =?us-ascii?Q?1HwaXdNjttAcGpHKgkdqHLSxU24k7kxWoYPeLxsJfqk4JG8pgaaYuodl9Vyr?=
 =?us-ascii?Q?ckFWyLgXXw=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5e95b9c6-14c9-4bc1-7802-08df59e560f3
X-MS-Exchange-CrossTenant-AuthSource: DB7PR04MB4474.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 13:23:01.9806
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BDfX8FmRV/TAdnAZccR+g0Jhu5hEJyYt9aUs4ND7NJYmV5gA2tYILxaCreUzbNufDujTrXt0/bEWwzz+xBVyOQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR04MB9481

From: Dong Aisheng <aisheng.dong@nxp.com>

imx_scu_call_rpc() resets sc_ipc->count before each request, but not
sc_ipc->rx_size. rx_size is only updated when the header word of the
reply is received on RX channel 0, so until then it still holds the
size of the previous reply.

In the non-fast IPC path the RX callback completes the request when
rx_size != 0 and count == rx_size. With a stale rx_size, this check
compares the words received so far for the new reply against the size
of the previous one, instead of waiting for the new header.

Reset rx_size together with count before sending the request, so the
RX state starts clean for every RPC and the completion check only
triggers once the header of the current reply has been seen.

Fixes: edbee095fafb ("firmware: imx: add SCU firmware driver support")
Signed-off-by: Dong Aisheng <aisheng.dong@nxp.com>
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
---
 drivers/firmware/imx/imx-scu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/firmware/imx/imx-scu.c b/drivers/firmware/imx/imx-scu.c
index 203aac4212529..37c5119461d53 100644
--- a/drivers/firmware/imx/imx-scu.c
+++ b/drivers/firmware/imx/imx-scu.c
@@ -230,6 +230,7 @@ int imx_scu_call_rpc(struct imx_sc_ipc *sc_ipc, void *msg, bool have_resp)
 		saved_func = ((struct imx_sc_rpc_msg *)msg)->func;
 	}
 	sc_ipc->count = 0;
+	sc_ipc->rx_size = 0;
 	ret = imx_scu_ipc_write(sc_ipc, msg);
 	if (ret < 0) {
 		dev_err(sc_ipc->dev, "RPC send msg failed: %d\n", ret);
-- 
2.53.0

