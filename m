Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797413028;
	b=sdCDBiscqNAEJbCKH4MUTodtJOE/QqnZAl8DCmkUO2ndm9OqQ/zIunzMiP22jpwBw7pM
	 58DcMgJpOdKzaSA9uelwhXYdN+qgez4+J1aTJ4BuY9O5HdtuEXlsAj1pGPmT8mZCWJhQX
	 ErYfRHeadwMGDoqO3+UOZt/AuDZKDuICOhnEfAx98Zxh0FtfFwKafd/h4cdIJ0j/rngAH
	 LCaVklPY6oJKcsj11PiMrCFmxvJpIGlUEIY7XtjAY2fMvteYbGFb5l9PxPI0sYTNd2VFF
	 gwnUOvvq/+Zb9xjqIbtTGN9n+Ac+I1RHAadI4S/bQpQVdfuhef+bQO5COIF4Dkxw3ZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413028;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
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
	bh=9MMNrGHDiSs605F6K44jwtE6Nn0QvMHSgH7lTDKWxhs=;
	b=kO+3Bz4IO59gebdP9MWtUwyq8vgXi9CqaGZHy/XNiGqrPmta4Zwbc2fWf+R64Log++kC
	 w+KBNTceiXIHWXotie5F1WXIcJDCymEU3FTiGL6Fe7V6t6pE/dh2jDfsmmWr1UidC3vbs
	 DCKUcI77TdZhOXP+s5Zypgyl2s35pxg+sWzdl1Xy2Aj2KhNX/ci6StsbeWgdjQ8biodoE
	 eDlB03ymkiDo0gjxt14Ml10hMvwp8iTsjnwD4cKyS6K8Ne+6VH4Tsl4xHI4H9M7lP5qmO
	 Ti8vVgdCuxj+129pz1YQI6ScJe1p6bOrstRKStGvAIueK1L7+EpkeMpthMwCBg0fvzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=eg9hCEhG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.12
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011012.outbound.protection.outlook.com [52.101.65.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F014F606A321;
	Wed, 16 Dec 2026 09:23:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F014F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=eg9hCEhG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b3x4CMKc/1C1LvFgFehhjwQuHlPOzgTUPOwqyO2Suj2gwsGH5vOov25P3TO8awjk/17K4d1vdW4VF7WHpq6HAw6SvTy+el0VIgiVkWlCk4hBHbq1Kl/YYu4dfJrpSfKmoML23yWD9pQbDovaPjzZiXMAi/qedQcQQP7HropZ09+c92IAvoh9kBj3hMd7es7UbYl+RUXJK/oYHxB1uyeDYwLOkER5QlrsPgrETVgutJH++NjQA8kYXJWCgqTvcODzhUyWH/bdl++Zq6SlV9vEUIq/gRgre7dca0J69x5c3GNg/7H1LZ7U08C16/wWH/8hSSi6DyDAgtQRUhUUQbKhdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9MMNrGHDiSs605F6K44jwtE6Nn0QvMHSgH7lTDKWxhs=;
 b=JOCKd26QoqUGj3h9H4cxUicy/68dFwQ9YWIw2rUWDLcegUn757GVkfXPI/kpkyOseD8gd+Pl35RsA1P9ZEJOshz8Z2LxfI5eeLGXORuDUdHIVePQ5YVV/KQQyJb91+m4Qw4jaKGvIsk2ehmtz6MUPFFJLg740S3X01O+2Vr6aG3tSz/GmK1sIQBlfuzUTgPM75ESu7RNpSv6I36f3Aw2STNwg5chvXPYgpTTltMDnBloCfc+N2NgSWFG2qDTlDB4SyDOPwkVVgwGxFQP33xzgYqaoZkSar44qYYPSf9GQjyTv6adttx+YiCSoYS957WQawB63vSM5V3xQJoyMkIPPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9MMNrGHDiSs605F6K44jwtE6Nn0QvMHSgH7lTDKWxhs=;
 b=eg9hCEhGglrM9TovhUXw9c8O/44k6P4b/qGJK1Zew1KG0nNHjcimQMgN9lFy3AJzPzQQ0snY45D1WJ9Ywxnu6uaYDmyMxLM7ZM7sV1KebcJyHWQgY0HTpINgqsCevcSY9jc6kZ84CeiIpO+elp9B+5lxw+uV75RNmDwrGkV1THfjSUf6ByvjTZZ9Pn6fFekDhfQNv6xcwUS4UgQE2yuPB68WLwVJKJxmeoaEu6K+5Qkgvez90FziP8y1UWk7tG/2H76pivoIOfRyYIGtmEX8h5tB7pwrItmC/ukYUmIr5SmWzXvS3vNoez9cazs0CpVXJj3jrGKv3ZDnwVSIlhYstA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12318.eurprd04.prod.outlook.com
 (2603:10a6:150:32b::19) by PAXPR04MB9325.eurprd04.prod.outlook.com with HTTP
 via P2P; Wed, 16 Dec 2026 09:23:43 +0000
Received: from GV2PR04MB12318.eurprd04.prod.outlook.com
 ([fe80::a498:2b5a:cbdb:d6fa]) by GV2PR04MB12318.eurprd04.prod.outlook.com
 ([fe80::a498:2b5a:cbdb:d6fa%3]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 09:23:43 +0000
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
Subject: [PATCH v2 2/3] clk: imx95-blk-ctl: Don't take prepare_lock in runtime PM callbacks
Date: Wed, 16 Dec 2026 09:23:28 +0000
Message-ID: <20261216-imx95-blk-ctl-fixes-v2-2-18223aefa39f@oss.nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216-imx95-blk-ctl-fixes-v2-0-18223aefa39f@oss.nxp.com>
References: <20261216-imx95-blk-ctl-fixes-v2-0-18223aefa39f@oss.nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: AS4PR09CA0025.eurprd09.prod.outlook.com
 (2603:10a6:20b:5d4::15) To GV2PR04MB12318.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: GV2PR04MB12318:EE_|PAXPR04MB9325:EE_
X-MS-PublicTrafficType: Email
client-request-id: 261411a2-847e-483c-9e88-790b895cdc7d
request-id: 960bf268-acfa-4a7c-3a33-08df5b564759
X-MS-Office365-Filtering-Correlation-Id: 960bf268-acfa-4a7c-3a33-08df5b564759
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|376014|7416014|18002099003|22082099003|10067099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|6133799003|56012099006|5023799004|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	1VoeyGlCnRb1hxPiHW+bmNvL6/NbK1LCjRA/JSsD+xnhhAjwx89Rwt2VIkw2ZU6ZPV8y7DV/Qn5FL717ymiieEcGkt0qr0Itqm5xxjY2/j2O20582Op0OAsQWWlOtP1+ZTVQMNA6Dkw8xP1HOrL3Ooz9vyOLKzjCR62PjrW/15Ep2MPvhEmUTuoGqjlGD/OwxTTmNeL6LfQR6fzMz4PYRFBWylU07shZmxrB/2B3XWS5Y5g62s4z1ioRp+pVg+RnRBSRxQ4STsgH06ad0VgYCGHS6Rr0PS30rwvFxS6F0YAwkFxrQakMfV9ekwMlT2ZxR9g31L8/42RPFHLT74IkkQUGLKNFtswh71BzX6U7tgdqb4EfB1NUgC+vM4a8PlcHyqP5jvOH/H0r2dIyE0V5LB2qaHvBY20sc0lGEswrat+1WBSmW19TDnPFumgTyUJ2RwiQTbThfnh5OgKHHil47Z9ZByQGL/KlOqYtzcidnLNTCKkawhIbuHabJxDmSnCIe1/3tlN6o5uRFq1fFiCCe9ec6PkGl6XiPAEiIJn8GSRcdOWVcAN8nzTw3KSOh5gyg0VpITrZquRsB1VPZM+86p6JaiToIYjnTj4150JZtIJu840K8bh4pPMGq4LA5Zn5
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(5023799004)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TlBsRnpHT0hncjNGZ0UxWFdmTHBrdFUwK2RuME1RUjZYd0NQbmtpNGd1cEV1?=
 =?utf-8?B?UTQ4R0xXakM0RStWM2Q3NUMzQU1pT0pwS09VZFFNcUlOb2VZNWpJMXp3aEJn?=
 =?utf-8?B?ZFIycVRMcXZkZldNMjdLSCtTWUtpZUp3dWtlZEN2TzI5NHhldmtQQVMvaGht?=
 =?utf-8?B?NlQ5WDE1VC9uRml5aFZwdTRpaUNmSHNndHBqekF5eTduUHdLVUdadHB1RlpM?=
 =?utf-8?B?NWgzUExZUmVhbHVmRWhhTlA3V05aMXVTbURCWGV0OXdvb3B6VVVGUXBQcy9n?=
 =?utf-8?B?OHdJNUxVSUpZVWVRMGdXVUU3OVRrUjliMXlFQXNwdjlXNmlWbHJaS1kvZ3p6?=
 =?utf-8?B?ODExS1NBTnh3R1E5S3ppamhWK0xOdnFiVlpUVTlEUXd3ejNaQkk1S0lvbW5T?=
 =?utf-8?B?U2lyRHB1WW9BS1dBTWFaUjVmN3hsSnBrcW1HWVUzKzVWRGRGaUpmdzVHUHZ1?=
 =?utf-8?B?VjJFeDVJRzhqdXRBRFozWUpQSERvK2Y4SzVja1JjUkhLQThRWVBHV1BSTUk2?=
 =?utf-8?B?Y2xhdzlBZmhDOC9XYW83QWNXWTVaRWRZc0VzK2kwSm1tT0pZRk9sL0Z1LytD?=
 =?utf-8?B?c1NDQmx2OEo1VHMyMitpUm1lUWMxSk8yNnRhSk9qbU85aXQxNkRlbVBpU0Rt?=
 =?utf-8?B?TCtYNy9uYmFrdkQzNldsWEpzK0dUYkhYQWY2OXplZzI5U1NMNUtkVSsyb2Ew?=
 =?utf-8?B?WGtXSFdDU21XQnFZL2JLbkdxa2lTMVZxaExIeW5zblZqRm9rVWU4M3B4Y3lL?=
 =?utf-8?B?MVBaZEVlSU9oVHJmaEhIdGpIUllmc3QrSm9XZkZYdWJKYlBJRllWWU0yRVh1?=
 =?utf-8?B?bVQzMVZQeDRyVWdlMTJIVmNXZ2drNVVNZ1poV1MzcXVFSE5GNzBNbXBGMVRP?=
 =?utf-8?B?STgwWHF1amZIOU8wL2xvSGZoZnRmWHVHdjdtUk51MVNwOE1Lb20xTlh5ZHU1?=
 =?utf-8?B?RmRvQnVqTDdyVi9hQmd3cWtOSDl1YW1TZUpYVFZSWW51WDN6ZHE5Snl4bURs?=
 =?utf-8?B?MG1UaEVMMTRldzlSN05MdW5JN0NDWm9jZ3UyQ0pHVEFiTjNUSllXbTVpMVFG?=
 =?utf-8?B?Ti9CK2VXRm1UcEZLUUh1bG5MeSt5TUdzbWxjc0k0NjFERkhiSnJ0VDMxeXpx?=
 =?utf-8?B?dEZJZ2F4N0IvQ0xaeFdKWlZEMFFpTHdjYlFJbXJxZkJSNmF4WEFXeWlVaUt0?=
 =?utf-8?B?eWs0QjhpaEo0SE50R1dkZkNhRUxtYkNwb0d1em5qY3lFWVVVbVVjenZPR3pq?=
 =?utf-8?B?RHd6Qy8zNHZ4dVhqQlVMdnlUdnJ0Q054bGNEV3FReVVLb1Z6NTNkK1RpaDZZ?=
 =?utf-8?B?RndhVXMvRm5zVU1xazhkQ29XdXZoT3k1bVMwcFNCQ05ySmM3NEJpejN4Lzl3?=
 =?utf-8?B?b2tSVkdNUjdsSzc4cFZ0SkpwakpXV1h4UHhLWGRZSy84bnh3TEVGR1VKSlhr?=
 =?utf-8?B?K2E2bzZTend4TFVIMDhrN0JqaHA3MVQ4MllMTEtpZXV5a1J5QmNQSjlzOU1O?=
 =?utf-8?B?b0VvUTBnek9VeDVwVHlhMEwxWEM2Nzg0M2Z0azU1ZTkrSTJWZnpyZGF4NXdW?=
 =?utf-8?B?eDdaUzVUSGRacHd6VCtJRjhhakNGRkN2eDJ6a01TSEdWakMzZUFOSXNJbXFn?=
 =?utf-8?B?YWY4d2ppMUpyandvbTdvSUFyeEFMdEZXSFdQQ0xZNGI4ckhHemRuUVh6V01I?=
 =?utf-8?B?UU5TVGZFUnJJYklURzQrL2VlOTQ0cWYrL2VnWlhvZytDazl5b2Y4M0tSSjlp?=
 =?utf-8?B?a2N6am1iNzU3WXNlOENEZmg1bFo0VWhIL1FEMWFHNlRjY0VLYjVWcUxUUnRE?=
 =?utf-8?B?dGYrODZjQ3ZQM1IzcmM5Wng2cnhXU25EYm1MZDliVVhTdUgvSzJZcmdtTnl4?=
 =?utf-8?B?OUxSTW12czZrNjk4Z2xlcTJscmNmUC8yS0xFeC9xVmJDSXBmQm51dFlVOGtI?=
 =?utf-8?B?TGJYSUlTcVhvT2F5b3QvUXJqSkJ1bVJhWDN6cCtjYXhxc09QU3JvS2JyTExl?=
 =?utf-8?B?cVhMSkoxUC8rZG1mRC8rTzVyVEt5VEh2b2srdmRNenduSEZRbHpRVFI0NVVq?=
 =?utf-8?B?MUZsUDdXUzhvM1FUZEtkZG9kMkhEMFNNWTQvNmZyMWpObG5LcXB5bFhCTUs4?=
 =?utf-8?B?dmMramI3c1BmUFdPTlh2dEtFQkJhWlNobGdqNFR4RHRSdWQ2YUUyeHhEZW1L?=
 =?utf-8?B?VXZnaDFaV2RheGtaYmh0RU1EZmxMcFhvdE9Ca1QxTE50VzYyeU9oQUtRdVpP?=
 =?utf-8?B?T00rRmp1cmFqbTcyR3FNT1huMTgybWxucEJVTFl2WllhUDBOQ1JoTEw0WEpT?=
 =?utf-8?B?eHNDWGVWcysxZWFuYXMwZ280citWWHVvSkVPZHBpMERmeXE3d3dDZWdPcFFT?=
 =?utf-8?Q?Y7p9NPOtaj7DO9ds=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 960bf268-acfa-4a7c-3a33-08df5b564759
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12318.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:23:43.3850
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cAbt9zillHMb3yDA14VQloBCqs01KWgLSO8U6wRzBx9LuELb7mN11DrF9Zrz6szBV1TBhDcxbdKn9evG5TALCQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB9325

The clk core runtime resumes clock provider devices with the global
prepare_lock held (clk_core_prepare(), clk_core_set_rate_nolock(),
clk_change_rate(), ...), and rpm_resume() waits for a transition of the
device that is already in progress. The runtime PM callbacks of this
driver call clk_prepare_enable() and clk_disable_unprepare() on the APB
clock, so they need prepare_lock too. When such a transition runs in
another task than the one holding prepare_lock, the two tasks deadlock.
Any path that changes the runtime PM state of the CSR without holding
prepare_lock can be that other task: clk_disable_unused() and the
clk_summary and clk_dump debugfs files (clk_pm_runtime_get_all() and
clk_pm_runtime_put_all()), or the power/control sysfs file.

On i.MX94 the LDB is a child of the LVDS CSR, so no device link resumes
the CSR before fsl_ldb_atomic_enable() prepares the LDB clock. Unblanking
fbcon while reading clk_summary hangs on i.MX943 EVK:

  cat clk_summary                       echo 0 > fb0/blank
  clk_summary_show()                    drm_fb_helper_blank()
    clk_pm_runtime_get_all()              ...
      rpm_resume(LVDS CSR)                fsl_ldb_atomic_enable()
        imx95_bc_runtime_resume()           clk_prepare(ldb)
          clk_prepare(clk_apb)                clk_core_prepare()
            clk_prepare_lock()                  clk_pm_runtime_get()
                                                  rpm_resume(LVDS CSR)
                                                    waits for RPM_RESUMING

clk_disable_unused() takes the same path at boot. Toggling power/control
of the LVDS CSR instead hangs the suspend side, with pm_wq blocked on
prepare_lock in imx95_bc_runtime_suspend().

The clk core can't avoid calling into runtime PM with prepare_lock held as
long as the lock is global, see [1]. Prepare the APB clock once at probe
and only enable/disable it in the runtime PM callbacks, as done in
commit 048bbbdbf85e ("i2c: stm32f7: Do not prepare/unprepare clock
during runtime suspend/resume").

With the SCMI mailbox transport, clk-scmi implements gating in
.prepare/.unprepare only. To still release the clock during system sleep,
instances using runtime PM now unprepare it in .suspend_late and prepare it
again in .resume_early, around pm_runtime_force_suspend() and
pm_runtime_force_resume(). Runtime PM is disabled in these phases, so the
runtime PM callbacks can't run on an unprepared clock. If the clock can't
be prepared in .resume_early, still call pm_runtime_force_resume() to
enable runtime PM again, and fail runtime resume until a later system
resume prepares the clock. Instances without runtime PM keep the existing
.suspend/.resume handling. The sleep callbacks tell the two apart by
pdata->rpm_enabled, which relies on probe failing if it can't set up
runtime PM for these instances, as done by "clk: imx95-blk-ctl: Fix
runtime PM and APB clock handling on probe errors".

At runtime the APB clock now stays prepared while the CSR is runtime
suspended; its power domain is still turned off. With the current System
Manager firmware this changes nothing on i.MX94 and i.MX95: the agent is
not granted state control of the APB bus clocks (DISPAPB, VPUAPB, ...), so
clk-scmi has no .prepare/.unprepare for them and the firmware keeps them
on. With a firmware that grants control, the clock is still released
during system sleep.

[1] https://lore.kernel.org/all/20240325184204.745706-1-sboyd@kernel.org/

Fixes: 5224b189462f ("clk: imx: add i.MX95 BLK CTL clk driver")
Fixes: 9678bc7661cb ("clk: imx95-blk-ctl: Add clock for i.MX94 LVDS/Display CSR")
Cc: stable@vger.kernel.org
Signed-off-by: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>
---
 drivers/clk/imx/clk-imx95-blk-ctl.c | 65 ++++++++++++++++++++++++++++++++++---
 1 file changed, 61 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/imx/clk-imx95-blk-ctl.c b/drivers/clk/imx/clk-imx95-blk-ctl.c
index c81a3cc0bde3b..fec65ca86576d 100644
--- a/drivers/clk/imx/clk-imx95-blk-ctl.c
+++ b/drivers/clk/imx/clk-imx95-blk-ctl.c
@@ -32,6 +32,7 @@ struct imx95_blk_ctl {
 	struct device *dev;
 	spinlock_t lock;
 	struct clk *clk_apb;
+	bool apb_prepared;
 
 	void __iomem *base;
 	/* clock gate register */
@@ -392,6 +393,7 @@ static int imx95_bc_probe(struct platform_device *pdev)
 		dev_err(dev, "failed to enable apb clock: %d\n", ret);
 		return ret;
 	}
+	bc->apb_prepared = true;
 
 	bc->pdata = of_device_get_match_data(dev);
 	if (!bc->pdata) {
@@ -485,12 +487,17 @@ static int imx95_bc_probe(struct platform_device *pdev)
 }
 
 #ifdef CONFIG_PM
+/*
+ * Don't take prepare_lock here: the clk core waits for runtime PM transitions
+ * of this device with prepare_lock held. The APB clock is prepared at probe and
+ * only unprepared during system sleep.
+ */
 static int imx95_bc_runtime_suspend(struct device *dev)
 {
 	struct imx95_blk_ctl *bc = dev_get_drvdata(dev);
 
 	bc->clk_reg_restore = readl(bc->base + bc->pdata->clk_reg_offset);
-	clk_disable_unprepare(bc->clk_apb);
+	clk_disable(bc->clk_apb);
 
 	return 0;
 }
@@ -500,7 +507,10 @@ static int imx95_bc_runtime_resume(struct device *dev)
 	struct imx95_blk_ctl *bc = dev_get_drvdata(dev);
 	int ret;
 
-	ret = clk_prepare_enable(bc->clk_apb);
+	if (!bc->apb_prepared)
+		return -EAGAIN;
+
+	ret = clk_enable(bc->clk_apb);
 	if (ret)
 		return ret;
 
@@ -511,11 +521,16 @@ static int imx95_bc_runtime_resume(struct device *dev)
 #endif
 
 #ifdef CONFIG_PM_SLEEP
+static bool imx95_bc_rpm_enabled(struct imx95_blk_ctl *bc)
+{
+	return bc->pdata && bc->pdata->rpm_enabled;
+}
+
 static int imx95_bc_suspend(struct device *dev)
 {
 	struct imx95_blk_ctl *bc = dev_get_drvdata(dev);
 
-	if (pm_runtime_suspended(dev))
+	if (imx95_bc_rpm_enabled(bc))
 		return 0;
 
 	bc->clk_reg_restore = readl(bc->base + bc->pdata->clk_reg_offset);
@@ -529,7 +544,7 @@ static int imx95_bc_resume(struct device *dev)
 	struct imx95_blk_ctl *bc = dev_get_drvdata(dev);
 	int ret;
 
-	if (pm_runtime_suspended(dev))
+	if (imx95_bc_rpm_enabled(bc))
 		return 0;
 
 	ret = clk_prepare_enable(bc->clk_apb);
@@ -540,11 +555,53 @@ static int imx95_bc_resume(struct device *dev)
 
 	return 0;
 }
+
+/*
+ * Unprepare the APB clock only here, where runtime PM is disabled and the
+ * runtime PM callbacks can't run on the unprepared clock.
+ */
+static int imx95_bc_suspend_late(struct device *dev)
+{
+	struct imx95_blk_ctl *bc = dev_get_drvdata(dev);
+	int ret;
+
+	if (!imx95_bc_rpm_enabled(bc))
+		return 0;
+
+	ret = pm_runtime_force_suspend(dev);
+	if (ret)
+		return ret;
+
+	if (bc->apb_prepared) {
+		clk_unprepare(bc->clk_apb);
+		bc->apb_prepared = false;
+	}
+
+	return 0;
+}
+
+static int imx95_bc_resume_early(struct device *dev)
+{
+	struct imx95_blk_ctl *bc = dev_get_drvdata(dev);
+	int ret, rpm_ret;
+
+	if (!imx95_bc_rpm_enabled(bc))
+		return 0;
+
+	ret = clk_prepare(bc->clk_apb);
+	bc->apb_prepared = !ret;
+
+	/* Only this re-enables runtime PM after pm_runtime_force_suspend() */
+	rpm_ret = pm_runtime_force_resume(dev);
+
+	return ret ? ret : rpm_ret;
+}
 #endif
 
 static const struct dev_pm_ops imx95_bc_pm_ops = {
 	SET_RUNTIME_PM_OPS(imx95_bc_runtime_suspend, imx95_bc_runtime_resume, NULL)
 	SET_SYSTEM_SLEEP_PM_OPS(imx95_bc_suspend, imx95_bc_resume)
+	SET_LATE_SYSTEM_SLEEP_PM_OPS(imx95_bc_suspend_late, imx95_bc_resume_early)
 };
 
 static const struct of_device_id imx95_bc_of_match[] = {

-- 
2.53.0
