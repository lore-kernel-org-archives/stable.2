Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797413022;
	b=tIVwOYVC/AIxiOTVsVQL6X7w/e8R0yxQzaiJ2Ciup0cipZ26t9nO1F95PUCtnjkOdiEl
	 OYwpeJHiUhtONqSpui4DGKyGQ5vN6MXE4HHUNKKCWccghpvKkbWFpkInnWkvr7a6amLXP
	 LqG7PxW0rN9+dkP82M7t9EY236/JbKF2ssTZZ3y0Vr5atlxbW0nw9LG1jcvDg36DUkdXo
	 WXzvGLuwdAViJB3K0b/tQ4fCJAd/TfrtIP94BCfGg53Dd1fORhvGUoYXlgpANRodo0q7l
	 uBVR9HAgCFQOtV59ARZtG0FwpLNiqA6Wgtn6U3KGrXmvbQRsjrpQnlidp57T3RfAEGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413022;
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
	bh=L+Dc+E3Kt6mrqyMXBrCwlJT0K1AaCPnUkgszbGZV4Qk=;
	b=uQ/UoQdglsqMzxCJehmOFg5DNad7XaGQsoY8wg/0SGLZ6vpo0fvjWaDoWyAwy4aA47AO
	 +/hZwJU1BqQ+hKmigDpWABUY9t0djsQBVwNRtzCdgDMUZ119Pgwb5NwXIDWRbhBzARFRy
	 AS1rly+NCpezvR2sXlnicGR5j4R5hqUxQZ2FOQm9nUUFZ/hCgJnTZchWAaCAaUwUcaqsT
	 VVI7XQGyqDprlgd5CJdgb+rOV6wtmWd4+QYs8NFXBQRDqiSEPkGOYdQoHLIXEIst5Xstr
	 iiBqFxQx1Qo5RQltPoOUA8kxV2Ijl0NVAmYuduUJJgUoKj72fmkTYCXLRUKvoEnSIrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=oQQ3Xw0y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.24
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013024.outbound.protection.outlook.com [52.101.72.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB6E4606A31F;
	Wed, 16 Dec 2026 09:23:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB6E4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=oQQ3Xw0y
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SUBFer8QtrAG0eIwBf7YySIia0M5qBF+k+3sE4SR3o5ET4Io8XLBwQdwo9Kuo+feZJcB7aBZOab2s+Tspe4A7AJY8cW0fSMhWb0wITkTfrkMlxoMd+Vpzn1cpf3M1ZIDLRxn85cU9HGYaZE0dJzPlyff1HwEhnbRkLJwOK3SgLYMVTox3wj9reamPUC/FhVlFeCoP0cuYuulIQct4qnG/QlmVn2VnBvGii4PC63ZXHFa96HO7/ulkjRqHWOnyLVEczBrW8O2Rt9l0kx5od5+dB1Syq5Vx6MViqBGx0heouVhvANAB1RCKcwvNPmGNM6hwXu3hPS6NT815lQq6Tul7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L+Dc+E3Kt6mrqyMXBrCwlJT0K1AaCPnUkgszbGZV4Qk=;
 b=aeqL+wn/jvL/JH6FV9W8uVvKFyLyNcGSTZhf2aDxRm+urC/BZznhX2pdjPVaVjANMqBQnr7YWpZgsuHa4G5h1izE8NI4v0l8JgXBaw6iv4GkUJ3Ge+bqd7pt14eDig6sZxXNpazU5iX70/kvRbe/suxL834pMwlbcsgeN9hazSJGqvgqh9HijBUdQEHkVaTEcoGn6eTQ+nX2wTiupdDrXtTaW9i4q4lwSE4UL3T9Ol/Qp5bLJRunCdQAg527JnvPQUen0kTqB2OMzwVUi8PliEn0ol2Qlk+iO/RlVRHt8MXQqD6z3lt1s74+/cmNbJok44z1Xtzdkwx1i9c1/k9/dw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L+Dc+E3Kt6mrqyMXBrCwlJT0K1AaCPnUkgszbGZV4Qk=;
 b=oQQ3Xw0yWH9a9edV4uRfIzxR7n2kyd0BC5JGh8hYDsQPr9zdMzniFsinGzvs8bmVT87YHMEuBuZ13b3GY8cFcoTm9hqiiTbso8MKzUc8eiyEEg2q5e2hsad0p8SFM8zgKABFwfB0disQ3Wjdep1OyPDgtcqwNLNKmm76CRa5w2Bsl181oP03zLGTiFwICHP3JIwtN7zbJWex/RhXq+T9Cfh89r8/hGJ5nOcfKt4+FyoYii33Ge1fvFjUDtx/kbsFEVYMUrDTHe0J+NpQr3O3S5bRYn4k2quo50Ag0V4V5RAP7DQ3xqPvEJS8fA+PTI0tCr+EPR5ILGi+P6g6BVb/GQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12318.eurprd04.prod.outlook.com
 (2603:10a6:150:32b::19) by AMBPR04MB820487.eurprd04.prod.outlook.com with
 HTTP via P2P; Wed, 16 Dec 2026 09:23:37 +0000
Received: from GV2PR04MB12318.eurprd04.prod.outlook.com
 ([fe80::a498:2b5a:cbdb:d6fa]) by GV2PR04MB12318.eurprd04.prod.outlook.com
 ([fe80::a498:2b5a:cbdb:d6fa%3]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 09:23:37 +0000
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
	Miquel Raynal <miquel.raynal@bootlin.com>,
	stable@vger.kernel.org,
	linux-clk@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v2 0/3] clk: imx95-blk-ctl: Fix probe error handling and a prepare_lock deadlock
Date: Wed, 16 Dec 2026 09:23:26 +0000
Message-ID: <20261216-imx95-blk-ctl-fixes-v2-0-18223aefa39f@oss.nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261214-imx95-blk-ctl-fixes-f9563fc02f7a
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: AS4P250CA0017.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:20b:5e3::6) To GV2PR04MB12318.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: GV2PR04MB12318:EE_|AMBPR04MB820487:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4497fd2d-0995-490c-9bbe-dbfd71964910
request-id: f26b00df-1cd0-4462-b676-08df5b56439f
X-MS-Office365-Filtering-Correlation-Id: f26b00df-1cd0-4462-b676-08df5b56439f
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|1800799024|366016|376014|7416014|11063799006|56012099006|261009223027099003|18002099003|261102123227099003|261021121427099003|261026140227099003|261028144727099003|261026121527099003|261021123027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Ux9Ak0wKY/cRS/fOZoGbLM40+vrFjXaarKv3ujcxO7PiHX+Huawxrp6A4VBSoy1UjoGpd01OaskxdgGYCIulB/5Mjj2fTCjkwktmMo3pHKxILHMkh8TwWCxHvhVTIwLxIqnc0Fl3pcs8e7vWUZOov1z9DBLP/N26JdhdVrkQh594KgeDuB5BV9m7+gz1tSvOP79caINXmYVH3oKCR+eamInGiCMhpA06WFb3B7sAJ+YipdcmUp+HpnBNdLYailwK88EtB/SDdtBAL9tEWluFkXwDQ9+pfABbwY8NBLGkKzLgLpUuswnBTFv3+jcNeazWSPDW4YuBsgCjiKjf50CB/y5qnReOt7nx/T0NYB+Y45L1jPzh6QelszpC4+G2CM7ZMSO8Y8To8osOeXXwBCZGMmMJeQB8zNURLdecWQ7hx6cCmHWw4fRHlbkmEv7xuuhxEQoRAiSLmwtOI2WEtOgpR+m8QXoy6kpcxd2mDxbhd+9Yx4NjOiVe5Tu+BKhnLDfIuz3mOs9HKMfFKrpXn+zE/ERSghp/UkvBWVgCdU6YiLjw+Ip4SKkI8uhXHH4+u407/LgxskuchEku5z9Ctf9tFXDbv2ovTif66Koh8Gr+7Mk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(1800799024)(366016)(376014)(7416014)(11063799006)(56012099006)(261009223027099003)(18002099003)(261102123227099003)(261021121427099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021123027099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?S3BwQnh5MFV4anIrMUNKZjNnMytGdGxnVEtWdlZqTmFBU1JnRVQzdElHdmxN?=
 =?utf-8?B?TnpKcHBRZ3ZJWlIrY0pQUkY0VmNEbFJDdGY5S2oxRVBZRlJZUzMzVTkxTUM0?=
 =?utf-8?B?bi9XeWFlTTdjNEdTbnZFNWM1UG5OcXFtVEcxdERiaGVBbzdENVVpQ2NmK2VJ?=
 =?utf-8?B?bVVTSGkwY2U1SEFpNUszdk9wRkRvSW8vRHBHRXVTWUhaWkF4VlY3cU9VTEln?=
 =?utf-8?B?MzdmU0VlRHZ6VEZjVjZHNjM4U2R5dnJOZW1VdUdlWVF4VEk1THpJS0k4OU1X?=
 =?utf-8?B?L0dmWmJZWHJhQ0dYbUc4WFIwbHhPK0I1NlZDTzY2a0dsWkkvWU1uaWdWRVll?=
 =?utf-8?B?RVRwQVFSV2d6NFo4YitDZ1E4VzU5OWdFbVErdVlPWVRqTEJSWHc5L1llVmVL?=
 =?utf-8?B?b2F2cUR6Z01vL3l4dVNSV1M0Q0N0Y3FlQmZqQmNCWEN2NndWM2VLSFdqZEZX?=
 =?utf-8?B?cHlVcEV1TERPRWpmZHc0dXh2YnFqeVhqSFZrNkZpM0hicDZSLzNKakNZUktV?=
 =?utf-8?B?ZHJDK0lYblJ2aEtTSk9vaHpEYy9ndHUxQ1VBNDladDVmOXpyd1YzWWdkK3pQ?=
 =?utf-8?B?NFlOSmZ6RXpDd3ZQdGY1WU92TXJJYTcwcGdYYzZrOHJjYTc4b084R09PdEpD?=
 =?utf-8?B?M09ESmdSZklrZkMyOWpMKzRwRjdwbUJWSnFoT3phS1RyUk5TakRMTHJNd3o1?=
 =?utf-8?B?MzhlS3VkOXA2SUhEL0xqYWM5dHE5MzJZSXVEZ1hJK3pMMnBsSjhEVm9peFlW?=
 =?utf-8?B?bjd3blZuUG90OGM2R2wzdVIrSGo1L3VpN0RiNENhS3RFUUpiRGdSZWtvbjJQ?=
 =?utf-8?B?eXgyMmJhOFNVUWZlenVYTUV4SFF5RU1vMFRUbG9LU2NzS2daTEYrN1NpT1BZ?=
 =?utf-8?B?OGM0WjQwN0xzK2xsc3A5YzlXS1VGWDRFTmdRTS91MjhSTFBWUFhxM2VESitM?=
 =?utf-8?B?L29rV093RHBuczd0L1kyYVAvU1QrR0cyNzZENTVnek5RdmtTNDE1MUFGKzBm?=
 =?utf-8?B?K0pvSFhIcnlpaXFqRCtTeVAzcGY2N1gvQXlOU3NBQUxwMW16OForSWVXVGZI?=
 =?utf-8?B?SFYrMGx3U1ZOaGNVVFd1bW1KWDdzSENXcHY1RlR4NzN4eURQQ2tFSlhtcjE5?=
 =?utf-8?B?bVluVzYwN1JEcTlMTlBsRXRrUjUxYklGbWp2TWI0UDVHR0F5WW1ydjZmL05T?=
 =?utf-8?B?YzNFeldLSlROWDZZL0JwcFVaK0x3ZHlRR0txTWpOVHIyZ1lMbUx1Ui9LWTha?=
 =?utf-8?B?RkVySHBLZkdNZFU0WTNDeE8yZkRvZlcxWW9Qeld6TFBQZ2gxSk5ZRkN4WENn?=
 =?utf-8?B?OUlPNDNCMFFlR3dYZk9nQmdoRVExbTgvcHVXMzFoVTdNWmF2cTJyNW9uTE1V?=
 =?utf-8?B?U2FScjNCWWxxS1RJeHZsVThnNEsrZk15ZW11M0ZVZmpybHNrNDdTNmtZWUNo?=
 =?utf-8?B?cXMwdEZ1UXZBRFJUTWRTSXRRWmVvUEd0VGR4bmxjZ1lpZURvOFZCNkJablQ4?=
 =?utf-8?B?ZG56TmdGekh6a2hEMSt1UTVsd2tDMDQveTlsWlRKN2pMbUxSaHAya3oweXVv?=
 =?utf-8?B?dkxZM3RCTk9TNlJrWkw2bnhHQnNwM3hmY2VKZDRlZGdIb0NhOVZ4dm9rNmpj?=
 =?utf-8?B?ekpBUWoyQ1p2RmgyL3NscWt2QnNvVzdKaUNDNHVKM1FBZ2hBUFphRFNvWUMy?=
 =?utf-8?B?Wk03VXdVWXVKMEI1L3diNlZBNnVkcldjTU5GWGFsWk4yWWsyeHh4R2xDT2pQ?=
 =?utf-8?B?K1NPRE8zaVpmZ1BEVVl6UUhMSUZVc09OMmRLWEFLelJ3aDZQRmJNUkYwVTBV?=
 =?utf-8?B?cDg5UStWNzNlV3VOeVI1OS9ic0xoeE5rWWJxblhCaFc1YWpNb2N3bGU2NU9R?=
 =?utf-8?B?MFFqYlJJUldySENRK0ZlM3dkWFAwNmRGQ093cWFtb25mNUI2aDJvKzNxQkRU?=
 =?utf-8?B?RGRuTlpnZEpBYnNodW9mTERwNVcvQzI2YUJUNHVZRi9aNmlRWTArMCtXTW44?=
 =?utf-8?B?VVZmQjlUbit3R0ZYN1I5cldoRmwydFhMalVlQjg5U29IejJVUDhLait3MzBK?=
 =?utf-8?B?cVlnclNocUV5eXZ3Z0hUU2lNUTd4Wlo0R1ZKRmFveWtrSHlQaHZyWWUzVVIv?=
 =?utf-8?B?dm1kWEFGTmRyMktZdE9UTGRwejJ1dlRYeGdZcUh5TmNYN1ZtbTVqQ3FGSnZz?=
 =?utf-8?B?dG5VSklpQmg2VFFhb1ZMMHR0THowMTJ1b0dVUGs0Z2xtQVhTTFN0b0ZaWHRJ?=
 =?utf-8?B?TzVZdi9CVlFZTDc2UHNKUGZaWms5QzRtOGZ1T3BxenJQSUo1YUlCNkNIRWdv?=
 =?utf-8?B?YWRkUmVrMjV1QkNJSUIxcWNHb0dMSlNDQkR2T0xaME1Qb1h5dmp3RFVoQjBD?=
 =?utf-8?Q?MozZEuY8WuLhOs1M=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f26b00df-1cd0-4462-b676-08df5b56439f
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12318.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:23:37.2519
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LHebEe28f0fBE7rYL7E80xZvRlgjlFl8GKyClgNALqzT8rmPJzXANgIOqfK40IwO825mGWWoDhLejS5ckCzQFg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB820487

Hi,

Two fixes and a cleanup for the i.MX94/i.MX95 BLK CTL clock driver.

Patch 1 fixes the probe error paths, which leak the APB clock enable and
the runtime PM usage count, and ignore the return value of
pm_runtime_resume_and_get().

Patch 2 fixes an ABBA deadlock between the clk core's global
prepare_lock and the driver's runtime PM callbacks, which prepare and
unprepare the APB clock. On i.MX943 EVK, reading clk_summary while
unblanking fbcon (or clk_disable_unused() at boot) hangs in the LDB
enable path. The APB clock is now prepared once at probe and only
enabled/disabled in the runtime PM callbacks; system sleep still
unprepares it. Patch 2 relies on patch 1 failing probe if runtime PM
can't be set up.

Patch 3 replaces the #ifdef CONFIG_PM guards with pm_ptr(). It is a
cleanup on top of patch 2 and not meant for stable.

Tested on i.MX943 EVK: without the series the clk_summary + fbcon unblank
test hangs, with it 100 out of 100 iterations pass.

---
Changes in v2:
- Patch 1: Mark the device active with pm_runtime_set_active() instead
  of runtime resuming it in probe, and disable runtime PM before
  releasing the APB clock on errors. The v1 error path leaked an APB
  clock enable if runtime suspend was blocked, e.g. by power/control
  (Sashiko).
- Patch 1: Enable runtime PM with pm_runtime_enable() instead of
  devm_pm_runtime_enable(), as the error path now disables it.
- Patch 1: Use goto disable_apb for the instances without match data
  (Frank).
- Patch 2: Drop the clk_disable() at the end of probe, the runtime
  suspend now releases the APB clock enable taken at probe.
- New patch 3: Use pm_ptr() instead of #ifdef CONFIG_PM (Sashiko).
- Link to v1: https://lore.kernel.org/all/20261214-imx95-blk-ctl-fixes-v1-0-7470d3fd7879@oss.nxp.com

---
Laurentiu Palcu (3):
      clk: imx95-blk-ctl: Fix runtime PM and APB clock handling on probe errors
      clk: imx95-blk-ctl: Don't take prepare_lock in runtime PM callbacks
      clk: imx95-blk-ctl: Use pm_ptr() instead of #ifdef CONFIG_PM

 drivers/clk/imx/clk-imx95-blk-ctl.c | 114 +++++++++++++++++++++++++++++-------
 1 file changed, 93 insertions(+), 21 deletions(-)
---
base-commit: aa03f4a2a38462d1f5efdf1b47f7b68b70388459
change-id: 20261214-imx95-blk-ctl-fixes-f9563fc02f7a

Best regards,
--  
Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>
