Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797259782;
	b=dn+wcBfcDqzeA9YNr43YLQLhgy72aLYAuKolLkI4mCmtqKV6SuxQcCTXTBfgdaeR5nCn
	 MgJ8E4f450TtAMbvCUfS8ANMQ2G0nMahaciCP9Tgkyn0WmZsj2uRv1WAWV7rgc2wEcINE
	 /A3l610WpEUlnWCYuwg6k+ilsVWhCvGa/DW5/v6PldBSU0DJ3Ii4hj5tE5j8JcGqjJ9BD
	 aJ0+p8VbI4VM+4wWjadZ2byoaEE5eqGY9wn9/aTxL7dCE1s0pd0DSHAkqle7nvi+GdnvT
	 wPe+DumyBeWkGZWYpFkhoyJA0ua/4YTueKSf0m82E/cRmmVf4bggr3hTPmtmz7GljPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259782;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Type:X-Change-ID:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SharedMailbox-RoutingAgent-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=izL6B90SKT+8rXsObviu7527vwdHPm9BLzvfx/i/JpY=;
	b=cu5Jp2ae23ooYa+4/3wxTQVNOUAa8L/kCvpg7tAvIHyy34gA9RnNu0PRysEc8/V3JFPI
	 DnhnldoTUXC3UVYFvyzlIzcwcI8R9kL25911uC1JtWrT1GjNR2NPEjtvBgNU64ZmayAIS
	 kNHcl+61s87e0QT4/CZAlKoSyKGL40VYzR+WKXeo4tJ5oGgbKtjVecGyoUUClLxqsI0cJ
	 +gqPdermwyW9mZyHsYdR6hZa37KNLSKdm2h9xpXTCNooG/zyJvfQr68+RVPA2WO90wy2v
	 A1wkUaRTtkfZn8cye5PT0IrHKpgXIu+UGFu6DId7Zv9KesV5qL7qseS8cffYJ0pL0rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=GssxHJYr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.52
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011052.outbound.protection.outlook.com [40.107.130.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E23760712D4;
	Mon, 14 Dec 2026 14:49:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E23760712D4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=GssxHJYr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yGPbLPIqowqTjqMA+xCdHBL6VYKYYEXh7cA2FYFTb6srFMADwEvpSkcey7c7/cRDoPvWgm/00mx+qd7AXZ3kg9KuRh9QFjXFwAo4TvfJWwVXVxna5yaaJX0XhztaOsEH2oBDXZV8fOPZs6HVE/2/ms0FoQF1N0ItH7/63Z30NFMB9JiPCGam9RIplR8XAuiTdDTcDDSAlbzloodhDpQUxV94PcJiIH3vGGjjjFl+VU6YyN7hUjd9UcXcdNUrYYX6LPP5kuC6S6ZChP/h3hFwH8JNZ+5UYDJg2jaKuCfk/nkSdtUlBDkpF+1sYF+E4bwIMOFxatcc/anP8EnFCSfUdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=izL6B90SKT+8rXsObviu7527vwdHPm9BLzvfx/i/JpY=;
 b=QiNpZ8DTBhLMtt1IwUMipFNPuSfDGoSiRbLyECc8Ml3nlXC+xajGJ0okZLKnBrG6GQc669b5IRv/lwx0XxTi/e0V6K2MSO2QlMT8kGvrNPD4z11wrSePVS+yrpD/1QgyXYP7nkUkXWqlsiS0ser76SMt1zj94syWQNz1mv+gSiY44NO/5BcJaYEXFaue3m5GXn3BhcBlPjrQs5GqV5+5LX4SqlW+slDghpCYU0zlmmaZ4qn+/P5Zcw5jqI+se4E4NMviKzcCrvVGgRFB4wRG2sUY8Mhd7gQrYFAnjibBGqBWUF1IaqjEEMrfDB5/VZHRZtSSHB6IKldF5TAmyrJAlA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=izL6B90SKT+8rXsObviu7527vwdHPm9BLzvfx/i/JpY=;
 b=GssxHJYrxFGzCXDj6yFsHneoVu+K6ITMH+QNsn2r3Whzkq04SK9ec4d9neWkTR5Eph+1N2NCZzlpvbpaMyV+T04f8G6yAPBC2dTPaB6ybYN98RvvEJYiWWAedYIHFEf+4r3lti3tvt+NkkP3WuuVmFF/vDljwL1Xf14ZZZK7N/WCNy7N7R2CK5JiF0ALCIKpj337uf8Hj/n2s9Ad7lpdLiNFiuoUkSSt+qpkI8n7DxUJNbpnwcmiocBLx1uxqqq6lZXE6WKOKQEnfEAHEAdg9eg/34kEJ/2hro/X5MKhu5rGhYeF2pOpJTNXVW5/aCTix1/mcWhsKCcWeTbJLPE/cQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12318.eurprd04.prod.outlook.com
 (2603:10a6:150:32b::19) by WAWPR04MB076675.eurprd04.prod.outlook.com with
 HTTP via P2P; Mon, 14 Dec 2026 14:49:36 +0000
Received: from GV2PR04MB12318.eurprd04.prod.outlook.com
 ([fe80::a498:2b5a:cbdb:d6fa]) by GV2PR04MB12318.eurprd04.prod.outlook.com
 ([fe80::a498:2b5a:cbdb:d6fa%3]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 14:49:35 +0000
From: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>
To: Abel Vesa <abelvesa@kernel.org>,
	Peng Fan <peng.fan@nxp.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>,
	stable@vger.kernel.org,
	linux-clk@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] clk: imx95-blk-ctl: Fix probe error handling and a prepare_lock deadlock
Date: Mon, 14 Dec 2026 14:49:25 +0000
Message-ID: <20261214-imx95-blk-ctl-fixes-v1-0-7470d3fd7879@oss.nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261214-imx95-blk-ctl-fixes-f9563fc02f7a
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: AS4P250CA0007.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:20b:5df::11) To GV2PR04MB12318.eurprd04.prod.outlook.com
 (2603:10a6:150:32b::19)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: GV2PR04MB12318:EE_|WAWPR04MB076675:EE_
X-MS-PublicTrafficType: Email
client-request-id: 907d2fe6-9c4d-4553-88bb-7343f5732700
request-id: dff2f416-a9ec-4fc3-d720-08df59f1787e
X-MS-Office365-Filtering-Correlation-Id: dff2f416-a9ec-4fc3-d720-08df59f1787e
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|7416014|23010399003|376014|366016|1800799024|11063799006|261022105027099003|261009223027099003|261021121427099003|261021123027099003|18002099003|56012099006|261026140227099003|261102123227099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	J7jualhE/tVdno5/hPOdsD7qUjl/IvErcaUQq9reDZFHFmXBrtR7Ws22xm8FTKJ04hcwmQRERn4ZLidJRm+ijA+D0PParShr+wuIZompQkueN9XC0B+7nNZygD+EQNmfLMMsk2n1Rzg1C+jIdYPpXsV1tY7vWifluMHGwQjyPq56v7yvfxAmL/KOEz4J4o03RsTmiZXttim5ne7RCv3V/QVtMZPFZUTlg5HdPoTkMui/COG9R6hzogniScdgIs8etxqLUkMpmJ1v1exh8BVVBF2UGJf8b6ogcwRXWAOXsNNqIy0+6R9MXnsFBbHXuPDQ/2fvtG8AVudqGLke2GC9BsZZE12ChocSYQsXc6XgS395b9Q7Fv7/mtGRmXDiAIjTf9TZeX15IXK08OqP5xBJB3gQF6waHAFnHH9vw2y4eo+LJrYqSOYSxVA0DaqQqpX/VW3qfmSsBNo6m1qckbWMiq4pD4qJdorXMxfJlmeYBrgTKF/TE7hU18HftabdXMmhsFOt2NoEtMUSkkD7Hha6OntZIT9YSJAMu3rWufdoyIpHSCyI6/AsQ1EOyvYCIh76kWE60DIptG0gJ7Xvjn6m+Y8z8PsMr9/JCukOKtnNfRJnA/SSU8nHbdQ7RCOZTb3vaHSx/onLXsUMEi41SuKeIv+9q64toE7lRh/J73AsTwE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(7416014)(23010399003)(376014)(366016)(1800799024)(11063799006)(261022105027099003)(261009223027099003)(261021121427099003)(261021123027099003)(18002099003)(56012099006)(261026140227099003)(261102123227099003)(261026121527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WWRtRFR5MTg2d0dMOHBqMCtKYVB3UHVsak5LKzM1YnhSdjllSW1KVGVETHpO?=
 =?utf-8?B?M1g1c1V4Q3V1UlpZNjNsVEcwL29XUGx0S0lXMS9DWkVVczA2eUJyRXFSZ2N6?=
 =?utf-8?B?SHJsZG1MOTQxYVJNRnZFSzNNSXJpSEFUNTR0c29wMnlnLzNDeEVCUjYzaVpN?=
 =?utf-8?B?N3EzNDQ5VGNUd2IweFViNmtTSHZvQUY1RHpxMGd0UUxVRWdUdklmYVlRMHlJ?=
 =?utf-8?B?d3RYZjNtVDhmV0xqZ3JmYkQxcjVLSUo4NTNhdjAyRTFzdUhxUTdibm9HU2ti?=
 =?utf-8?B?dUpTSndXRTg5eEJpT0JnSVBSNmlKSVJQbFFNdURubGEvOHQyZm11cUEzWU9X?=
 =?utf-8?B?TUY0ajRRUVpFUUJFcHZ5dlUwM2FXK3F5OS9lTlBPNU5DdWdURm9CZDF6T1ZF?=
 =?utf-8?B?TUNVODc5b1VmeHByNnFBV3BQT2pnWndoL0Q2N1V0UnZqWUFla1VWK2xVSytD?=
 =?utf-8?B?a3RxdkZFSmlxaDd3cyszc2g3ZW1STWlTZEhOcTZFNkdRN3VucUJCSi92d0gx?=
 =?utf-8?B?TUVrd1I2cXhhVTU2UTZUd3Y2ZWNqUkJXcXo2N0k0KzZwUW85OHo2amwvSG9G?=
 =?utf-8?B?UEh1cVlZc3FTY3NOb3dPMDRGQTVzSUowaHlLMkw4Y0hwdXlCQlNyZEtQREht?=
 =?utf-8?B?ck02Z3c5RnpiUGRRZXRFTHRHbWN2VG1yNmdsZEY0V2h0TkVxaE9DanAxY0tt?=
 =?utf-8?B?ZmhONmhpazRPOWxQSVhsRXdaR0ZPMU84Y01RbDB6QkwzK0kyRGlLUjE4Y3A4?=
 =?utf-8?B?YVdFLzc5aHlhaDlKT05SZ0pBc3h1empqL0VCeTVrTFJRWnJpc3pOdmZGSFBJ?=
 =?utf-8?B?Q0RxT2t5bFhEY2RIYkxacmhTYThta29pdStKNGtweldzL2pKejFKWllBN1Vv?=
 =?utf-8?B?NHM4TzNGeTN4Wm53eWh3cFlDaE11c0NQc2ovWWNaNXlUdFp1RzNmWWRzTEd4?=
 =?utf-8?B?RnE4U1JhQUEyamRubEFXNFdVUXM3Zk1MT04wSWJRMkZpUFhnL1g0REdVZklR?=
 =?utf-8?B?R0JkNHRQYUIrMmdUQjRzU25abWVsUEJpNmZ6Uk1keThSQjQvYWtwQWtlbnFI?=
 =?utf-8?B?dXlQTFdkeTYzRTBuaXpUcHJzcVlVd3RENzl4eG1EZmtzOHdVMFA0dmtoZ1ly?=
 =?utf-8?B?bWNGVHZDOXJadWxYSFd5cC9jN3VRUUdocHE2KzRDT3Q5dEV5OGh3emg2UVUw?=
 =?utf-8?B?aU1iRGlkdW1RTVA3UjF0ZDdlS1M4bEYrcklCQm9xUFhrY09udXNCT3g0TnpC?=
 =?utf-8?B?V00ycEh3YWJ6bnIrMXN0eCt3TGk5aXc3NTkrNGM0L1ArSThvRzJ1R1hFOTJa?=
 =?utf-8?B?VlpyL2FLYXEyY0NBNXA0RnZMaHNTQlVsM05XeVlTOWdLZ0svS3UvT1NqVUtX?=
 =?utf-8?B?MThuMVQ4eEdXSzFJL25JMlBqa1Z1NlpaQzJSalkyVFNCOTBEaDRMbE5hZGNt?=
 =?utf-8?B?Sm5oMG84eHFJM2Rzc202bDlTZVhwcHUvWlNxZWVmcG50dmhtT0J5dFpXS0Jn?=
 =?utf-8?B?bkhCWm5nMVAra0hKSE5vdGhMelMrZUR2MVNGREthSmFQWDU1eGx2UWtoR2hm?=
 =?utf-8?B?Tm0zbmt6Q2tiMnhxWXZld0FQdkFiT3lvcFUvT3dnYThsZkNFbGNjejJ2VlpG?=
 =?utf-8?B?angxTXlVeTJWaElreEw0czBnSzZXY0xlajIvV2tKRzcybmxCYnlxdEc1bm5J?=
 =?utf-8?B?STlmbFBocWZBcU44OFQ1cjUzU2VHY2xKanRoSWQ3NzAzYVBLMHhuNFZHWk1K?=
 =?utf-8?B?bjlxUzZHTU1ZREdKY004dS9BcjNYblV4T0V5VnB3MGN1RHBUNWRLb2VYNXRa?=
 =?utf-8?B?SkQ4MWUzTmROdWp4YnJKYmlVTlo1SkgrY1ZzWThTWmxHZ0ZQaFRGQlpjL0NW?=
 =?utf-8?B?TXdVdFBBZzQxRjQ2Y1lwMXVCYkNjaHZ1T1hSWGZ6R25VZXBwdXdWRkpKU3A3?=
 =?utf-8?B?NG5hZ0Y2cG92V3BBYWtMUHVqbml2YnlsSGhKdU1pMlJZTCtPSitkQysxdUR0?=
 =?utf-8?B?amxWR28vUlhDSWtXVzJhaUlub2RkYjFGVFQ4bmN4citKc24xdEIrQ3E2WkRM?=
 =?utf-8?B?bUZCbHc0eGJIUE5TdUZ0dGRxZHRDMUdnNHdySUdmWnlUdHYzZURFYm1jL0g3?=
 =?utf-8?B?ZWc1Z1IzL2FnbXBtNXc0dDBQaVU1cjRJdVdkVlRnQ21iVEQ0eXRGczkvRERN?=
 =?utf-8?B?NlpRemJ3TmkvWXBZVmhzZ2JIdXRmOStqV2wxSTNvTk9rc2s5WUxoUnBRdWpG?=
 =?utf-8?B?cGdUZGNNNU81OUZHdUVsNGEwcGQzOWdqQTM3Z05RaTZqZ0JHLzFZQ1pqMDFx?=
 =?utf-8?B?NUdGNjdVS2F6RkhqNld1UXhRS1RxUHMweHNwWHAvck41RGM0d1V0Vjhja3RD?=
 =?utf-8?Q?bCJQmfT/5A2xCW5E=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dff2f416-a9ec-4fc3-d720-08df59f1787e
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12318.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:49:35.5696
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: z224CK5OV4l2faPcgqw+SClsYruPQet2dp5kUEf40Esw0MCYad+z8r3h/hZRuJeI0kWP3uB7Lk6jJh7x3gEDew==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WAWPR04MB076675

Hi,

Two fixes for the i.MX94/i.MX95 BLK CTL clock driver.

Patch 1 fixes the probe error paths, which leak the APB clock enable and
the runtime PM usage count, and ignore the return values of
devm_pm_runtime_enable() and pm_runtime_resume_and_get().

Patch 2 fixes an ABBA deadlock between the clk core's global
prepare_lock and the driver's runtime PM callbacks, which prepare and
unprepare the APB clock. On i.MX943 EVK, reading clk_summary while
unblanking fbcon (or clk_disable_unused() at boot) hangs in the LDB
enable path. The APB clock is now prepared once at probe and only
enabled/disabled in the runtime PM callbacks; system sleep still
unprepares it. Patch 2 relies on patch 1 failing probe if runtime PM
can't be enabled.

Tested on i.MX943 EVK: without the series the clk_summary + fbcon unblank
test hangs, with it 100 out of 100 iterations pass.

---
Laurentiu Palcu (2):
      clk: imx95-blk-ctl: Fix runtime PM and APB clock handling on probe errors
      clk: imx95-blk-ctl: Don't take prepare_lock in runtime PM callbacks

 drivers/clk/imx/clk-imx95-blk-ctl.c | 95 ++++++++++++++++++++++++++++++++-----
 1 file changed, 84 insertions(+), 11 deletions(-)
---
base-commit: aa03f4a2a38462d1f5efdf1b47f7b68b70388459
change-id: 20261214-imx95-blk-ctl-fixes-f9563fc02f7a

Best regards,
--  
Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>
