Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797447279;
	b=5cS18JbcsnjZb2ubHmKEL0DdKahWHGaj/VLUNC3MMpxtb6l8yJeLeaV8+rHGo5hi00vy
	 1ngfgTdWY7kC/znOun+AP0qn53PPfYvfGj7iDf4P1YBUVz3rKAJT7by+DUSSwkVmhFfb/
	 5id8HXn27i+5e2zg3iaGQEJbDTeJ3el+2tP5IqKQRgBOa50URGMh9SaLzyO/FbKXqS/S1
	 EbOgWT7FelVI31VpRLVTIoh7hMj+rrRpCklNP4wVy6XEGfqWz+PP4LOhcMwXxuB9QpUOp
	 Q+91sSSgnAPl2Bgj/9LQ5gmNPOOpvuVTtYGIWiv/dPMNtOio1Rc+oiVoDX+MQ+/v+ZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447279;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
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
	bh=1z/w9vUZTs4mRRCAMfwK5t8Vlk1Tkxl1qSlsgXiv+Cg=;
	b=emoiSr/rSDfepxMgR+xVzUFLgL7jk0+DbR5Bq5sBrdbNJtIOxt6Pl3w0TNlmnc0ithhH
	 OKruhVP8YN4jWThxW0BHnN5zeL9TmnDy8fIT/BE4Wxb6mU+ENBHSGnrerOKV+2bUb6yj7
	 lElPG3h/o3DTifem4v/8DVl1BhLsotx92+KaNV++eOFbhEssH0lDBZwX64sPhdMHQ2RgL
	 INIFszNBU/7XLRh9WvxEVU7Vlv9tcQNCli1caAle8N0OH7q0qSZJmshlZ9vEE2Hs+EX4+
	 3ArrKfAG8AsV9Y2MMai+kLFERsbdLsMfY0nn1FxgJ+JT/zKDfKrr6G5UgN5t7pHNp0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=MGGSIN2O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.46
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011046.outbound.protection.outlook.com [40.107.130.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07072606A31D;
	Wed, 16 Dec 2026 18:54:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07072606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=MGGSIN2O
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dMwEgNyo6qNekKTQzjmOFiJIBJuW7mhzY/gr/Gx+H/+gf6YQ5J30bXiOQkMKPBqkQIMy8w+4+R6y3oxEVu9wSkevmUf1a9bUavPS+frzOu3T4bA9ScF8HgnLCccafh+8/8msdwsT/D4j5eBJnsbXY/tvfqfMm3mWAVdqoqCuv1UGcdRtc/HwGJSP2nDqgXTKqixipddzs2vlCQ4T92p5LA7FEE24YZXitTyXticylNY8t2g1dzfXzD9fd/mqGc+WU+I1aNYJc7RM9POnpeuxIh18Co+de/QyVUNyf7gUgQgNI+rL9AG/1A5+DEVfnG7SYABIk4fujlDAwTqP72E0Uw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1z/w9vUZTs4mRRCAMfwK5t8Vlk1Tkxl1qSlsgXiv+Cg=;
 b=gMpoDdIBZdX1en3dP4/pi2iyjeNbO+i9qIU3irsMOoNGBL02p8vEWit5dAjZdRI3+UF0XJ+4S+ELHNRDIouwTSVORCfxq35CVOHss6yGBc4N/Wrgjdtd3XTCHGJf+GNTBUqQ79278QL2wFMyea6J+q719HI5ZIsPLmH0Sr4KgLaYsOWySKpJ/ZK6KEdIGkAKYMvdtX+djfnlniup0beYMCJsxAMPWerQ2Ccri0q9tC+/CRu11vGVB1YXk0tBv6Y9dULtqt2GtNM10QfEn4hzb9xIuyrbTL8HT84t9uOZZqICDVESe4cmbN9AwRXHtv4fFoM3hfmbHlQ/YoLs5/C9qw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1z/w9vUZTs4mRRCAMfwK5t8Vlk1Tkxl1qSlsgXiv+Cg=;
 b=MGGSIN2OY8/w0BDks0hoXODCRNUJPcrNZSZsLzQD5clE+SHs3fwCgLhBvTsbsmnJcrnl3WV+hSYOjJZ4asGEIOAWyxO3Mhg7p2sTjdlBN+2cox0GU6RsVirsgycnJmcKTXRfO5E4W4jMky9GAtnBg4bh9+3k7CWSMhcYZpGbCsk7ymzksGA44eTVjI4gAzZf1agksfN1uFqvgfDDKbKsPHxSy9mk11DRLLgY7f3yESlmTKtE0DOvTOkOVKvE/eKCjmigJDvwTYH2u8CY/1FoZHSqi0cD0MD6BEq8uqopTFvEw/U6N4wMnzbA/aSOsH8NT2Cj8P33zLgs+udTM+K6Kg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DUZPR04MB10039.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 18:54:35 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 18:54:35 +0000
Date: Wed, 16 Dec 2026 12:54:26 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>
Cc: Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>, stable@vger.kernel.org,
	linux-clk@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 1/3] clk: imx95-blk-ctl: Fix runtime PM and APB clock
 handling on probe errors
Message-ID: <ayLeYpNjaq0Qu3Zy@SMW015318>
References: <20261216-imx95-blk-ctl-fixes-v2-0-18223aefa39f@oss.nxp.com>
 <20261216-imx95-blk-ctl-fixes-v2-1-18223aefa39f@oss.nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-imx95-blk-ctl-fixes-v2-1-18223aefa39f@oss.nxp.com>
X-ClientProxiedBy: PH8PR20CA0014.namprd20.prod.outlook.com
 (2603:10b6:510:23c::24) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DUZPR04MB10039:EE_
X-MS-PublicTrafficType: Email
client-request-id: 530103eb-1494-45a3-af87-e4e96733f1fd
request-id: e2f45912-4451-4a0a-82c1-08df5ba606e1
X-MS-Office365-Filtering-Correlation-Id: e2f45912-4451-4a0a-82c1-08df5ba606e1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|366016|7416014|1800799024|376014|22082099003|18002099003|10067099003|261102123227099003|261022105027099003|261021121427099003|261026121527099003|261026140227099003|261021123027099003|261028144727099003|261009220027099003|261009221227099003|261009223027099003|261009223327099003|261009221727099003|6133799003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	os57vGJpmiATZj8RYaNmJgxoVDpYU9yEzOHopyBuo+QfRU/MMS5J2GIWILD0tTBIlNRva5v1HEGUAFOa6mfgeIsTi9E4vCwQnXgbyK+RxXTHRqsrPRWWS8uTJUGZmnAY+rc1b8+xhAsBH4EYv1wyjDu5vpwwYS9JI82QL5mn6/vxyoeQra+jAchU1qD+gnJIbiikJf+3XI4LOfgk+7VFky78I0dak/ToTT7zs7kXWlq+HgIjnKR7JtlP/8f1DPDtAhXlV4uFH+p6DDm4QcPIRTKRktU1dT2vB5bRw8i4UBA8ixRiTPZTH+UZtFRLiF5HkjxIJ/dNyAdCCDhGQfFx5rAvU1EuuOueAVahgR6e/tuOfyCCVPSC3UvzkejU7OLftj3R3SVABX2PJo+iJen537kVEKOYosj/IU4gutyN4G6r2athRkvz9BUqYy/1GaAHdIjWPxpUWaRiso+1fE8CFOvQd4qpp7YGPzoBOMG1/Y9CfzA4ixnmNhTzNucotgu4ZLmF7A5qD7BGNKqKiN1yC3DJx8MbK8VxpfZf1W/MOLQjfP2BZU9NB003NmTSy8B6bDt7bbDNbD/kMxzdUikLdOFUdXMBjDhEmzKwzAbp1D1Tk/qun6xasEtT/rWiigEW2cOCWyOBAusv/YFx7LJe5IVZHpFwU1DkF+OMKkMuThA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(366016)(7416014)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261102123227099003)(261022105027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261021123027099003)(261028144727099003)(261009220027099003)(261009221227099003)(261009223027099003)(261009223327099003)(261009221727099003)(6133799003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?A5U7VxLpGDGcAegTIu9bG4X0xs6PI15iHNeMk8fjYrogphcWxzHB36Ecyrf4?=
 =?us-ascii?Q?SyNeepAeoA8ubi54D8zzZl2HWo6daFG6oWMkVeVUDC/9P+18NCYlWLkuFlu+?=
 =?us-ascii?Q?sP3R/6e4vK5miq1MvLHH02vXVAJrqaFajCIdpazYO9Iwv08/Gud0NjHCoH7C?=
 =?us-ascii?Q?8awpcrBpfi7Vr2Cm118e0fyMNP7Y9SLCDs7fCkQfRdJsvjkyWQ6JGC107daO?=
 =?us-ascii?Q?avR4+GpDWOvYQGLUBYkDN1YP0RXDRv8OzrKoI1WxkxizX2ObeIJhy2q09qOU?=
 =?us-ascii?Q?ni6WyQDJuPVLm9uHdD19dG9nuDSoYRmNdEYIIdFdy3LdmH8YKIhgmsmJfvxj?=
 =?us-ascii?Q?P0Ki3q1KUh2u15xrQi9D9mZJLujvsyFp3GQUsYNNegNvomqzta8/sIjW5Esl?=
 =?us-ascii?Q?u6t6z3xyw+RJpG+bF72eIxTku8chNbyVlTQVt3UmOM/0S6+QqZ6BGF4v5lvj?=
 =?us-ascii?Q?ZaRpUUEo4xBnXjFjnxp6Gx1HMRXDKZPJWF6CbwJCzPQ3ngRF70iBsWNOAJs5?=
 =?us-ascii?Q?wsHX+LA9DKDPQXzlFz4ziTzaVnU2qokiAb8kfgWFELHgXuX60EyVyZEdAbAr?=
 =?us-ascii?Q?FjIqDsK/Gaz28rRRpNM2BAQjH0zUI8C0LT+wHra9Qx3g/FHbZ8aqK2YJ7+V6?=
 =?us-ascii?Q?IwvLM1aYy7g5IKBz8eksx8SZ9fhvzye4V2VrT1xY3fWMF0iPrjOnkDxcucRG?=
 =?us-ascii?Q?skO4+7rV0Rmm1sXbGQ+b7CO8CN3D6X4PE9WarzVgbW+2XWyvBcPgGG4tUMoA?=
 =?us-ascii?Q?hs1XBUywu9OadkS9UPQS7bpniW7FH9gZ0YVvaEe38z3PXgCVYMMlTIIwhusb?=
 =?us-ascii?Q?w5D1239VakIFDGILibmQTvbyIz6shkj4QCfkZlTw3aEy/9AMd+cWsgWGKEpx?=
 =?us-ascii?Q?yfHxxmk1kSgooGh4gLuQ5NbmcDPXXwMcbE7/XPDYqPJJcyqAt2G7snGo1Jgf?=
 =?us-ascii?Q?/IuiRiMyH+Xyq09gof/SuM/0gNl2+sGVku+cAUw+pWFXHuaePTi8+/EL4wOs?=
 =?us-ascii?Q?3lxyZebNdvEQEZWHrorZb+nFFhAn+wJYo8YyltV5YPlr4z4m47Ha5i44jEpr?=
 =?us-ascii?Q?tWioCaUcNXsLW5Kzu0k0w7DRTWtCewVPF/25anFiqW6Cq1HGNxRpjkGA6CmO?=
 =?us-ascii?Q?4r4B1rJ82Higo9uxfqXaDSbj7Z5Xx9YbOegUBgryX9O11yZOb4/Iupz/TnXb?=
 =?us-ascii?Q?DAJDgkVB28V7OkyPLWKbK7yDI4izrsD/mcz5fW9/d4HjkdwoNcis7LhtXxk0?=
 =?us-ascii?Q?8NNMRztuQRIZKJyIJNjhpJ/VDKz+Qza6QQdwktIqwVd7aWjJK5rP+0aK5hqG?=
 =?us-ascii?Q?MbELNwOiTdJ6Mdep/7KumuIY1yB8cb3/oO113uYKKLn4rWRJPstzMfKFI088?=
 =?us-ascii?Q?O449jpIXbexbgMNttwsRL3v8T+3uxyqL113aZpH56P/j8aZpri2A1RuFZc3W?=
 =?us-ascii?Q?QbPZjKcuxCKVwqQAh5YmB6Ety6kbWBMFQhunvhIFeMXRtTv1COaSwiM7VArV?=
 =?us-ascii?Q?y1pozDhNhMkxP70KJ/nbWdgM3h8CZq1Z3CUi/wMaDYr2wYWGqDin5FLeo59U?=
 =?us-ascii?Q?ULNZCds4i/I8BdkkzEuNBnWDAvYn2vn/KZwO883HvSyDRQKHnABZobqTg3Vv?=
 =?us-ascii?Q?+mesDvyNhMkLanjkVxM6fj0Mey3AeWHJnP4Mg/sA6j8eiA5PX5Po/v7bTWOT?=
 =?us-ascii?Q?MEWCrEIrwc66WverJRpkJzvFHP0Ozb94Ocmo6DL12LAaElakcSwX8jYEScr2?=
 =?us-ascii?Q?hMZqgsXUrMZccKFHIfESbOvNm0jE5orJNe80QLeO0+BoIZt6YpPN?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e2f45912-4451-4a0a-82c1-08df5ba606e1
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 18:54:35.0449
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 27V+2k63lBAGjNJ6u+rF35uKEDpc4eN2egf4xcwZlgtCUeNnI9K3j99dn0TgZhaW8kt2rlh4ysWU7qTK+awvqmKchtrATK/OxQa5fat7UV2KTbeLMM9AkdHltJE5SiVP
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DUZPR04MB10039

On Wed, Dec 16, 2026 at 09:23:27AM +0000, Laurentiu Palcu wrote:
> imx95_bc_probe() prepares and enables the APB clock first, but none of
> its error paths release it: a failed devm_kzalloc_flex(), a failed
> devm_of_platform_populate() for instances without match data, and every
> path to the cleanup label return with the clock still prepared and
> enabled. The cleanup path also leaks the runtime PM usage count taken by
> pm_runtime_resume_and_get().
>
> The return value of pm_runtime_resume_and_get() is ignored as well. If
> it fails, it has already dropped the usage count, so the
> pm_runtime_put_sync() at the end of probe triggers a "Runtime PM usage
> count underflow!" warning.
>
> Dropping the usage count in the cleanup path is not enough: the runtime
> resume in probe takes a second APB clock enable, which is only released
> if the device runtime suspends again. It doesn't if runtime PM was
> forbidden through power/control before the driver bound, or if a child
> is still active, and after the failed probe the device is marked
> suspended without the runtime suspend callback running.
>
> Mark the device active with pm_runtime_set_active() before enabling
> runtime PM instead, so that the APB clock enable taken by probe is the
> one of the active state and the runtime resume callback doesn't run in
> probe. The PM domain is powered on when it is attached, and genpd sees
> the device as active, so it stays on while the clocks are registered, as
> required by commit b08217a25721 ("clk: imx95-blk-ctl: Fix synchronous
> abort"). On errors, disable runtime PM before marking the device
> suspended and releasing the clock, so that no runtime PM callback can
> run in between. As runtime PM is disabled explicitly, enable it with
> pm_runtime_enable() instead of devm_pm_runtime_enable(), which would
> disable it a second time. The driver has no .remove callback and can't be
> unbound cleanly anyway, as it never unregisters its clocks. Release the
> APB clock on all other error paths as well.
>
> Fixes: 5224b189462f ("clk: imx: add i.MX95 BLK CTL clk driver")
> Fixes: b08217a25721 ("clk: imx95-blk-ctl: Fix synchronous abort")
> Cc: stable@vger.kernel.org
> Signed-off-by: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>
> ---
>  drivers/clk/imx/clk-imx95-blk-ctl.c | 39 +++++++++++++++++++++++++++----------
>  1 file changed, 29 insertions(+), 10 deletions(-)
>
> diff --git a/drivers/clk/imx/clk-imx95-blk-ctl.c b/drivers/clk/imx/clk-imx95-blk-ctl.c
> index 84b6609343b15..c81a3cc0bde3b 100644
> --- a/drivers/clk/imx/clk-imx95-blk-ctl.c
> +++ b/drivers/clk/imx/clk-imx95-blk-ctl.c
> @@ -394,17 +394,29 @@ static int imx95_bc_probe(struct platform_device *pdev)
>  	}
>
>  	bc->pdata = of_device_get_match_data(dev);
> -	if (!bc->pdata)
> -		return devm_of_platform_populate(dev);
> +	if (!bc->pdata) {
> +		ret = devm_of_platform_populate(dev);
> +		if (ret)
> +			goto disable_apb;
> +
> +		return 0;
> +	}
>
>  	clk_hw_data = devm_kzalloc_flex(dev, *clk_hw_data, hws,
>  					bc->pdata->num_clks);
> -	if (!clk_hw_data)
> -		return -ENOMEM;
> +	if (!clk_hw_data) {
> +		ret = -ENOMEM;
> +		goto disable_apb;
> +	}
>
>  	if (bc->pdata->rpm_enabled) {
> -		devm_pm_runtime_enable(&pdev->dev);
> -		pm_runtime_resume_and_get(&pdev->dev);
> +		/* The APB clock enabled above belongs to the active state */
> +		ret = pm_runtime_set_active(dev);
> +		if (ret)
> +			goto disable_apb;
> +
> +		pm_runtime_get_noresume(dev);
> +		pm_runtime_enable(dev);

why not use devm_pm_runtime_set_active_enabled()?

Frank

>  	}
>
>  	clk_hw_data->num = bc->pdata->num_clks;
> @@ -448,10 +460,8 @@ static int imx95_bc_probe(struct platform_device *pdev)
>  		goto cleanup;
>  	}
>
> -	if (pm_runtime_enabled(bc->dev)) {
> -		pm_runtime_put_sync(&pdev->dev);
> -		clk_disable_unprepare(bc->clk_apb);
> -	}
> +	if (bc->pdata->rpm_enabled)
> +		pm_runtime_put_sync(dev);
>
>  	return 0;
>
> @@ -462,6 +472,15 @@ static int imx95_bc_probe(struct platform_device *pdev)
>  		clk_hw_unregister(hws[i]);
>  	}
>
> +	if (bc->pdata->rpm_enabled) {
> +		pm_runtime_disable(dev);
> +		pm_runtime_set_suspended(dev);
> +		pm_runtime_put_noidle(dev);
> +	}
> +
> +disable_apb:
> +	clk_disable_unprepare(bc->clk_apb);
> +
>  	return ret;
>  }
>
>
> --
> 2.53.0
>
