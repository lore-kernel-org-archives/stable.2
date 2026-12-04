Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796380583;
	b=ZVnbG0V1HuT+JbGc69sel5SYTH3EDPTJ6pCPIYbCrIBeHPMR2gXeVi8IEhLhY+O8lL+Z
	 RCs0k+Ek24yjgye5YbkHkcCobc1dPfFwiujl9nnkj9yWz6kl1cAd1jJzfvxOUOo+s7mii
	 ut9wo6wF1OaSfyc+RnGyiQbUFsthoZDDsJaol12L+Ral1e9zMw+W7KvCCgUP0TZW3qgZG
	 4Ym51Dr7cuGZE8EBz0tF7dPGpq7OiqHRvo8B0inFltsKGh6C4PZmWaWrUUYXJkmqTFILX
	 wum0p9zA3iLq1PjBmdD/+2XY0eogm7F2Ewxn+2kxzU25iQ7LeHNrOsOrOv6YP3sIGmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380583;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=eb+LV1G/ItPgg/u9N+dodg4YZ2O0S19xba5OQJ33g5Y=;
	b=RAHEcxNbAl3JCZtm8or8OiDP95fCm0aSZwKNw/f2ZXA4KiVTDSL6oWoKUDUtvfWy8fLD
	 gV0ehC9U6CLLclFeWpTtteudMsbq5JYspgKqiLPu6OPDED9LBf0ekcpL1OAAh/HynXd2x
	 3g3QyUz68ccVp0Q/tXpcxd9nxLTNG1XG/hsuRuMwIhu4B29TzXafemvHeUWnHEfEsWjEC
	 woPYTzneE24H2pmSp5Ocaxq0RAuZAbgsDyTZ2W+/zAniYo2RQJ9sxmKg3EFcEr9WU22Ny
	 0CI2osa4uaRCJT+mu2nLUBYrLMeQRa1CEy76pDN4sChZmLovPbhQBtxx8oTM00Dg4Yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=rHCZ5LL1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.20
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013020.outbound.protection.outlook.com [52.101.72.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F3AD606A681;
	Fri,  4 Dec 2026 10:36:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F3AD606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=rHCZ5LL1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pmmZTmWwRKIFGfK1CmmXo8EYqDcMCeDJNMqZqG8Dkc/SmqOEnodBKbd/ilJcWXRoV+WVC2J/b1/CBjBnoBJlnDKfpXbw9XEa6CzjaSelVvm9kpwWmsJVlsspKAPmSwOeVyK8sfAfmV5MrIcAqpF3zurxWj1x/J6872XMuGCzTzpNJTfCYTWVdMoV+zVoWDE4WwK2M9QxRsh7GQ0QFXhYD0z9wM0QlXm+jxWF2xCba8WOv3kHwCQy/wNpajHL+Pps4DyzYw1NbncyVZbRxist6lEDZPocEL4I6x0xcG2SQAvS6s22J1oWvRGPlsM2GQlUrqwISGveFkwSEwChDHt65Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eb+LV1G/ItPgg/u9N+dodg4YZ2O0S19xba5OQJ33g5Y=;
 b=QossPfta38o7WXjcnnuGdQ0i/Y6805R0lV/IerYtjBKeop9FsAACWndRypBslFg4wzkwqv4IgiSLvvVZkCmG7F6zLpSqryIBZaVeBrW6fh1uGKi4AdoeZFA+tcE80rdEGD69pwNgpCOgx+zIB4NScDzcoXnrjfKs/oLyclY22ebJeDAaJ8rfBe+rgRVn+pHuGv+aQ6aJdZR6O9YTokMg79ntVzTOznJEPt7wLZ5rD1kno6ku3IQtBQ1lKPpMy2Q83if7BT1CU60O31RkLufm7iBOa13bLb9pNJ1B0QWxOygzkzfwviNX+zVfepFyUWPsorlwseD6qPq7ljGFL5ezcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eb+LV1G/ItPgg/u9N+dodg4YZ2O0S19xba5OQJ33g5Y=;
 b=rHCZ5LL1AHNUEsiVYZ/djV9klVbu9OTmaRW07euosGzbg94t2YL3hBE8zlnA9zhsX5KLbUUhXSpgcdCJnvYe1cvepQTw5POWrIeJaDfeotbAbFNKUZuITcgSz0+msCdbPwzIq0NktgqJYY5VBQ4cBd+/r8MaOiDo7hvQqZZMpqNSz+ksg5JVmFWdeUz8UV6ByBSVjBUxmChFQvriwPaKfZ5+uoxFZbCFNLEnk1HLeAyAC8EKSoI5Fa5k/ik1RKegla8EebRfObP4wLkl7O4XFhQRIwXM9pY35uPwSq0G4h5n1VCjpsnzV57+DQ5K5YnBORUJy/O7srOyIiFeuU2XLA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by PA1PR04MB11311.eurprd04.prod.outlook.com (2603:10a6:102:4f3::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 10:36:19 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 10:36:19 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
To: Lee Jones <lee@kernel.org>
Cc: Peng Fan <peng.fan@oss.nxp.com>,
	Dong Aisheng <aisheng.dong@nxp.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Carlos Song <carlos.song@nxp.com>,
	Gao Pan <pandy.gao@nxp.com>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH 01/10] i2c: imx-lpi2c: Clear rx_cmd_buf pointer after freeing in lpi2c_imx_dma_xfer()
Date: Fri,  4 Dec 2026 18:33:00 +0800
Message-ID: <20261204103301.481134-1-peng.fan@oss.nxp.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261203183214.1939736-2-lee@kernel.org>
References:
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR02CA0053.apcprd02.prod.outlook.com
 (2603:1096:4:196::16) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|PA1PR04MB11311:EE_
X-MS-Office365-Filtering-Correlation-Id: ad2ea78e-e4b6-4933-1a67-08df51f26eaa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|7416014|376014|23010399003|1800799024|366016|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003|261022105027099003|261028144727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	wSQGBZ2g+P14mvyJESr5v8cENR4UWX5JhE1cOQVf8mr3MHZC9gx3NPdBHFV7QAs1yw8gAjB0J+5+BQL2XS74i9wqkothwyQimL0Gpg8LAF2XPoh1oVpuP3l/rOHVZBJbtfLQcsD1+ls6z7vQ9VrMGgPbNBXZaFcBphufyrj1+XOoCJCJ6V2M2G8DZ4SMBFW2vnf+fLT4Mc+JxCaJii5PI3argof2o9lxrQIH13LPKY6E73c9vwDr7UlAHrx342SP7jnItRDZgzcrPMdVtCSlWNaeWxXui9ZRHwx9iLoa5waRcp82GLiEuou+7UDOpI1EdAHyXTm48fV+re+7wdA7BfrbPUdXI5XefC1vXr1dgMTnyf0iGRvrA60WQVj+FDeOpqK40pO4E5TJNR1mD48OWXc2TaIoy3hBwTpXW50FiIE3o0iBp4Y8EX6ef8Fp88yGAOEbEi4E6ZmgQH7jy8eyGM+5/H/INeIGoYXQWWxaYTHh9N5ce97VRJJXBmfbrBg0JW/H2VdvW5mv46WYAAsfKqY/y3P7qrzS4QwAf8h3Dh0CI+EvW5ebc3isT7xEDCH0xRckVCAVW0OmISacBOrkbAPx8cRG86AfOFRCrT6XlLs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM8PR04MB7874.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(7416014)(376014)(23010399003)(1800799024)(366016)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261022105027099003)(261028144727099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?euly39tbBnMEosI+0+Fe2UF+Nn49X3/4rOW6JAHa04eHg71NdWC7VTguHiU2?=
 =?us-ascii?Q?tVgLcJT7kXBQRcfiYVyUjGXYT/Cjt7SU1kbTeBM6sXvcp2UQQk9xCysNslOt?=
 =?us-ascii?Q?G4vNe1HEz9L1paaNZFk/TQnvURi/7sViZmqPtxoOQ1n2sLfvnRznYwJ5j+HN?=
 =?us-ascii?Q?Y1PC4MihN5+LYdAR1+ONsEGv4wkhORvfxERJPjvpxX5xkxrz8eiqnNgJF9EM?=
 =?us-ascii?Q?ywaLSYjRyaDNzu7H7q2MzCgliUcioZDJKDgZwgJvvsPGugpW0lxou1stoPdo?=
 =?us-ascii?Q?6YApUjh4flOH2noQ9wxiCsoVMIiGeXrKPM2DUXqwk8y/4DD4MEd8eLEspIBk?=
 =?us-ascii?Q?UOI64nN44nOCpwrTxjJsD3zSxLrtwb2BQBYU5PwMGAleViGS3B6wIjreI6bw?=
 =?us-ascii?Q?qQFSMO2WHugTPTq9+dDewZ82WO3C9hJVjX2Mk02k7DBQeKxQMyvZc5UJ3gXg?=
 =?us-ascii?Q?e19WAiU8OVb7yrfdwsylHVWzioR4itSnECfNkczz/COzja2EB9CbUAZOnVJI?=
 =?us-ascii?Q?ABTKTPTgwOgmWtI23A2Lct/u6n5mkyXw/7A4MvtYraWLQ74YwhqclxpBHBSo?=
 =?us-ascii?Q?VpBgOkAGHvCu95XyOXym0oqRukxP9hAApF6ngzbc+Yuren08MuIpoGyRay7Y?=
 =?us-ascii?Q?DwzHFQgAMjO54kBCxigy80dBHpXtT41dS2SEDeIxMwti08k5k8VxdHHWVDEe?=
 =?us-ascii?Q?Bz03H8daYGl9WC7AY3rBw0BS8x1ZgJirRJn44MxQe0+mOwM1DTaIAO/6VSEQ?=
 =?us-ascii?Q?CvvVICIZBhn4cTAZAovdJMkJozpEpqwHGehZ6hFXX6PELMgREabJC9F35W15?=
 =?us-ascii?Q?wxuRRkt+7rS/aUkqAqFgr6vQr+Xm4l2FNgOjEZHXTea5Mall81Pw+piq+ioA?=
 =?us-ascii?Q?B2/k3YtHlfXPm8g+wgVYbh8bgnIUlxUFNTexYggQ/FgpPgB0OnGldBCXoQkF?=
 =?us-ascii?Q?fQMK+LRUW3Dp6U30ftJCbs9VdopnnfvgY/1TyEoXUBi6sqrXWzJNl6JvH9S7?=
 =?us-ascii?Q?dgABE4EdYKOuBoDjczH3cDFhmxVc1mklG7d6bozgMsCxFNywFNVVX2iZH4nh?=
 =?us-ascii?Q?V3NPTrsw+rRWHyY9FVScImWr9SfCPT/+1JiUa5r+Bxof+WxQuPpV5ClfNwi5?=
 =?us-ascii?Q?qQPBUBGYp9vS52gglV+aJbNOi8iIwQFqQdTiBwltVpFfy+pFINGokCQS3CfJ?=
 =?us-ascii?Q?H+HSkg5KFaF2Mz+WmpikoeZ3XJiJwtYge2xU3hTy3X2BrL6LoX/eRZ/cTE8B?=
 =?us-ascii?Q?Rkl7SjHdQ0i2g0SC/BKhNBcLngyIPrRiyLQwGLzNA1t1hFMqP9rv9Sa79xQ3?=
 =?us-ascii?Q?ki3EKkv52A3N0Vo5kPFJPV3z5CHSPSUELU284OfPUmEv233OHtMC+ngRjvyU?=
 =?us-ascii?Q?s26iZam9jChDel/JX7XG60HVhGY7uej8/y6ue7U2JCYVU0GcWMU48IJpEYJ0?=
 =?us-ascii?Q?31TCGM08p8QpxDpJvrPYaKSkRL2DajYv7qWL3JQj7Q9ZIr8AX2lygftTQ8Fy?=
 =?us-ascii?Q?MThcu1zcGQD+xx0GOZxSk1qazF2qn+e7FZvAkrs3srOFwk1I5wHrSDGGa9Fw?=
 =?us-ascii?Q?lcoxLtETQNwVl9Xx7GZmPyqdDgdjkH+lxyzPbp7rPOq/mBRGd/dYFqgX4DXy?=
 =?us-ascii?Q?46b/UfTDAdrMkqic4bnN2RXTFelMQXtA6Sj4oHnBTxko6IlY/27Z5V89ooci?=
 =?us-ascii?Q?f+us4fRObpSWzm3v94r7/ig4qVfc18ki7elu/jfs+cEXQrZRLDw4LV6rKH2+?=
 =?us-ascii?Q?IdsbKFWCQLDttvVuxLVNvTe3X0evG2nPkfcRBELyoYKoLdwuDitX?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ad2ea78e-e4b6-4933-1a67-08df51f26eaa
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:36:19.2392
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jvWbwJ2HvYwu6E1l1IiKL7Xt067uC56C9tJIIuQDRjxciAYd256I+35LzGjrrceswuivrn/rgkNeVXva6ztngWU3IT/kEx4zfl0qVkDh/YrWD7IEr2HN42MSxqa3gnjE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB11311

On Thu,  3 Dec 2026 18:31:05 +0000 Lee Jones <lee@kernel.org> wrote:

> lpi2c_imx->dma persists across transfers.  On a DMA read, the
> disable_dma path frees dma->rx_cmd_buf without clearing the pointer.
> If a subsequent DMA read fails in lpi2c_dma_config() or
> lpi2c_dma_submit() before lpi2c_imx_alloc_rx_cmd_buf() runs, the
> cleanup path calls kfree(dma->rx_cmd_buf) a second time on the stale
> pointer.
> 
> Reset dma->rx_cmd_buf to NULL immediately after freeing it.
> 
> Fixes: a09c8b3f9047 ("i2c: imx-lpi2c: add eDMA mode support for LPI2C")
> Closes: https://sashiko.dev/#/bug/linux-17d925e1-8c99-4efb-a920-2c90ce2b53b5
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Reviewed-by: Peng Fan <peng.fan@nxp.com>
