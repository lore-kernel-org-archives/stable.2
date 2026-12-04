Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796415630;
	b=Uou7qSqewlhxdjNeYNIdf3wYufiTnXY3a/72cgdiIGAVg1E9a1P3/7z54ByM6WrA0oRx
	 T3bEhqTBYUibEDe3dupQVlRinkqVuSj1yXbmKyHDhg8RAVTk1PbBTr7waL/irMECMnQQJ
	 /ZFxkybc3E6piKxYyzxjY+PDS2hupUC6JXGgM3u0xC6TG9Ut+EAYtaotA0Fncp7Of7A/j
	 7Q2dGX3NZOlaq2N0MgK+7ObC9Juu5ToGWQ/+qLLiGjLtMkPyr4TRPubOeLO1gwuksDZnm
	 tKTObZ6gom0yRuQwYysDE6bR24kDlLuMatIYV1SbC8AAgxaF/q+kRY2fIF045mDKa4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796415630;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=cGsF7CxgnlBBMbDc8OfYGHy55nHrGFNx7f05drKKE+c=;
	b=tqZ6BlcK2R5AOgTAVRa5NWT5hIaKVGZ6AxqtT3HfgoGTBJ2n8g5SLGfuEkXFseRfhZD1
	 +4R7MYFKbmQ6RZyYOAE+f5Sc8a9lipUFWeXUfeGyJQGNGskbuY5uG/FmfnRryq+kk8Bf8
	 U44pZm+JWIl6duQkq+ik4V7z41mSvtdwvGn4pSxkEzK3zVWgbi9+sMLM5dOHdoDDlkXcF
	 1wZA60Kq4+g1RAFbSSdVyvfUh2CZYSGLi+7VWKhG2j4I9sagITL+bZeJMVQu7cFIooXrQ
	 M1JYJUZBCJRmGYxGJ0rLKkJj4JhKeBbHCeNXxj3PRXrKJETcxkEWrsJnduw3gfRDD2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=b8C8zfq8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.2
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011002.outbound.protection.outlook.com [52.101.65.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 871AC606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 20:20:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 871AC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=b8C8zfq8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pNhFA9JVe5UVYoCHImqGmTenRjXWZljctm1fSQOEzDCaPbKVPZcyxnCkfY4LmlZKqU6atzHHPO9Sxc8WG67Iv4sE4Y2OGxQQJVeNSVU4EZe6zlQsEkfImcdioREzatWCY05CHbOsewDna7aT7J6cTuDur/v02CRCI3ca3Oy2B2lqhLTifzGLB/XFUhF64bx3EjBq7tB8Y1F2/HOCUAzBBUzIMg6XGJ8nlVBMqC/CryI0x+C0K0do5y8EyPmFfaiGZfz7eoannE6Az9tHU0onb7m/Fjfmjz6fDtxwlbFEp7qtcFY69Svybyl9ftwCdFZUv0Sq3ekBWtPpHGbkoWkojg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cGsF7CxgnlBBMbDc8OfYGHy55nHrGFNx7f05drKKE+c=;
 b=s8J8djPvqzS1jy3A5JTB7GejUM1L2LBUn9cvyqYYr6An0cfM1jC4O3q1mDooxvkNEoOvlzFRjMtnJf/yVaSrwvXYvbg7/4IP9Siw/cTbfcHA2wJf4dxKM+grCpLe4cqkHAeNlr1H9yQllbuovXQBSRLFM/HTRGM38D4iIAx8jF7fgcEPTIpN7Brd0bZCfMsJQbsVgE1Neo8vUYC8I2fciF9QwunHhkcNrwLtze6Z3SuzVYW1LtwOjOfiJO/XM4JAWZUYFt+U3t0WA3Vh2iXPBK5ctK30FAaLaKiGRdKxU8bJxGc/0vO68xKEEkyQaqNI+EG83gXOck1g+4Pg2qN0xg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cGsF7CxgnlBBMbDc8OfYGHy55nHrGFNx7f05drKKE+c=;
 b=b8C8zfq8xExlJQew3ld+jT2/R5WR1kKtUsSNkGHo50D/nI2ilBdADzq7O1FzVeJoH4Y8VqzJpA7OWRgdZhMZ7uuAadtRr3kIiaAZfnlsfbSajGMf96cAZTvFJ0xAszGayPeiERsSHIKIfGO8maoNd92En3HEw5rKTHGL5/GzYyOYOFJrvrfmn2Jm6Co6kUTHw+WZRdxC2U5XKSkP4UIur4u0gifcegwpx3F35SrPg0p569wf3gWxRtBg1nR7DY+/wSKonbjBce8PL4az13eZbZjiD5dwvN5Qv8ZDMcxhKQe96FIhA+y4Hm2gFi5EDYumSgjsZgEoNe5gmFqyEwwLBA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS8PR04MB7589.eurprd04.prod.outlook.com (2603:10a6:20b:291::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 20:20:26 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 20:20:26 +0000
Date: Fri, 4 Dec 2026 15:20:19 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Maoyi Xie <maoyixie.tju@gmail.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Frank Li <Frank.Li@nxp.com>, Jeremy Kerr <jk@codeconstruct.com.au>,
	Louis Sautier <louis.sautier@ovhcloud.com>,
	linux-i3c@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH] i3c: dw: limit the DAT depth to DW_I3C_MAX_DEVS
Message-ID: <axMgg65SACNMDLDL@lizhi-Precision-Tower-5810>
References: <20261204082119.2977813-1-maoyixie.tju@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204082119.2977813-1-maoyixie.tju@gmail.com>
X-ClientProxiedBy: PH0PR07CA0101.namprd07.prod.outlook.com
 (2603:10b6:510:4::16) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS8PR04MB7589:EE_
X-MS-Office365-Filtering-Correlation-Id: 355b94be-44f5-485f-a8e1-08df524408af
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|19092799006|22082099003|18002099003|56012099006|261102123227099003|261026140227099003|10067099003|261028144727099003|261021123027099003|261021121427099003|261022105027099003|261009221727099003|261009221227099003|261009223027099003|261009220027099003|261009223327099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	wlL/fFa5CVffGa9NQlGytJeqNOxP0tdoAtREX9RpTHaauT/rIX2AXPilyULfSsjyAkX9pzC80csm49e0v60Cyus4UZLOU3TjuPCBJO19p6HrfodmBdBGiHwywibmGdVV658Y3qkMg+eP3+4u9Ykess0E30l2ZyOxugTOg2xSAW8/bGT+hABpmQTqad4bYccAmpyyXqKjpCaOy3qOFWzzqOd53aFjg9LRhMMujBTLxWlcSCV4e+ytcPVq8vviLtJ/3YoqlFkRCT8opG4KegpHDZtFD93WKSShRZzpHDBSEIR36q16G3CA5AWvFRpDpYusZ5MFn8cWhN0aMqjauqDdDnEhUIlg4G3FmUykObCIYGtlUn2fm1dPbm/jzfRnQ8pRlGs65A9uLtficJav0917zRWcDJUu2VS44soCMM7Hnq5ffPECqGrwsJwXrMcgykiOwONMNAyMplv+GJuG4c7aJghuamPbTO2qZAawqsJl/fvOJAuMMks9EinkZjQH9l0F6z3c6KfBtNZX73sPNnKLkoUguKOuvUiDZVwDqHsOE8Vuy3jc31drc5kbha6zngGmRFJfXVd4UEuoC+e/F+oCWTwGQsswQ/RMPublEtysBrbfXhLoCcewpnSrJY77NDIg
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(19092799006)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(10067099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009221727099003)(261009221227099003)(261009223027099003)(261009220027099003)(261009223327099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?8Y9e2nVO998eNcGA9ANE8ds1D8MCy1YQ/pCCPVXIVBIoRdPO/yDg0fyB7AHm?=
 =?us-ascii?Q?evcm2rKIAAxNsG45rIH6jvkDmN86JjaCIyKTk4lBOjimOyaRNh50M84Qf2jF?=
 =?us-ascii?Q?CoNRI3Bmuwce+cByw7RURwIAEFfmozwLF3HsayQdksB/Yz9058E1HIjdADp7?=
 =?us-ascii?Q?CS9xwGZyKQIllFI4e7EFUEuW074ErLC1xqI4YwcHl1bn9EMxsjDoYmoHLf3g?=
 =?us-ascii?Q?qhEIclhbJPLljh5XNjC1NFR17LpbJwrMu7FjkcxYO2o9jsD0d+/qr2Az0AwO?=
 =?us-ascii?Q?vIYF/fzm/UQHkVHJIBgpR/HUIpKlSfRsNjqZqUJq0dJgWOqkDDmNXRW+vZHf?=
 =?us-ascii?Q?VkbJVKq3k6nuITBbmhcsUR4UKViU8PKPRp5L/u/cm3f1d5T5zpfZhZgWrKpS?=
 =?us-ascii?Q?cp7PT7eP31BOJc9izfHMsy2UlD335in3gISu71fTtCXtLLo1HI+Sg0ta2o+t?=
 =?us-ascii?Q?MA2+SbukGtAuCQml7E4HQRVkHBTWUwx155247HbTWU5Lnj4clbct1P8Xf85K?=
 =?us-ascii?Q?8sIl8CS2gWFg35ysf/iDMqsUGB7yE7wA+6P37pJ0UsuAwOiNt2xwaJ+03x4x?=
 =?us-ascii?Q?RPGzzxk7fBCulukO7+nTXeirgCtjaMoAQK3iJYauLkL1t6GZbe8xfvrtqpdW?=
 =?us-ascii?Q?JwzVaePXyycRx6Rcwd8x66Rtw/IiZWwHlDwyhlk8rUxk5ANGrvkUn7J/uhw3?=
 =?us-ascii?Q?JVes+XI6Q81lV4OemQvzUfW0AjAj04YYn5Q3vXUZ8TXbPGRWxgLYi28tITBi?=
 =?us-ascii?Q?i4BnL451HYQealue0z9Mpuf5g2Znz3NlLV7Zk81zijppdnb+QZ30bBbShaEr?=
 =?us-ascii?Q?7Jg52GNmadYHwrG88xXiLZDLMa/DQrYdvEDn5oCDns68mEfcPo4zEfn0mTU1?=
 =?us-ascii?Q?WDMoYcxNHHuj9mC3lonNHMiz0pB+I+TDMrS8dhu+m4xgmieSVRe/lYeLNL0r?=
 =?us-ascii?Q?MNwwo8kJ0JVOXVrx4mNat22c8NDeFYmNnDB+rcSZTkoFgQN3pbz2XmtshQrg?=
 =?us-ascii?Q?NObAc4qyuqOJXpj0g2Uhi7Paw/HfGrAlJw5feBAJ+tOXqKjDRon18P5MpM58?=
 =?us-ascii?Q?GQWgJRm6Wp8NBTJagRljnbD4vDAYDBE4CVTPfsDMamSF+ksU9nzpYj2E4DEm?=
 =?us-ascii?Q?xJZMJvPtMVc3tQut1ahAiQNfSJkPVJ8ePcg5GPowoeOmWMYpM4zz+2ueC4pA?=
 =?us-ascii?Q?opPneHNWBF4xBjunrliFW7LLGM5a9cAOYxnrsOVg31i4pLw6obOp3VqP1gvd?=
 =?us-ascii?Q?yHNeBlJrjhpnoDWPjRK2H4X9sAwXBJ89Jswl88XiH2h2fyDibYXv+s2JzJNb?=
 =?us-ascii?Q?OTApR9srFmwKXBM6FwYrBbnubTKeKre6CUgA5CGqsrKnVKFYtL5bpFdowffO?=
 =?us-ascii?Q?xbyLPzqtIdhGKMm7PVTlqQKjrFao6CRefgMosEfraY4Nvs3V6eWMIpbvKj3L?=
 =?us-ascii?Q?dBzzq+/JwxTe7MQtdGYbkGcEUJDJPZMtrghs0eDFIeFD9zytkniemn3ahrYA?=
 =?us-ascii?Q?9rreJD9zcfOEzd1/AmfI1+upismEoI7qUF1DV9VP+xuD6DUJqXa6SEyloBN+?=
 =?us-ascii?Q?4v8vMmE0MAXLAzwslCChYmGMaqZePo0Go7Ss0e5Ge+tGXZItrFlQtWo+lOmr?=
 =?us-ascii?Q?Xsud8lQ/8Aio/T/b02VmuYM+o5GSudYmnrpkApKCRAFVlF1QIm1zDcgBZX4X?=
 =?us-ascii?Q?Cdd0/WLdZfdZrCSQxhO6uESs5DXugMLQrDL9lyaJ3A2U0LUMYy58IgdWMQEa?=
 =?us-ascii?Q?kFYR959xXhFj1PaTW7b+o553piYo1UvqJVDXPXD+uRZ+uPwKteCP?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 355b94be-44f5-485f-a8e1-08df524408af
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 20:20:26.8086
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: G4djowOaBN36LgTs8VtzfQKsI6Y6izVoxfYu3xSdqGvcEXgmABPb+NR2JXMLpgo9CYzIhSCxTj/PPNIiHtUwiFgA/X0lkQ9xW/Qw7H0C2mh/XYHj5OfU0H/aLpgm6nH1
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB7589

On Fri, Dec 04, 2026 at 04:21:19PM +0800, Maoyi Xie wrote:
> dw_i3c_common_probe() takes maxdevs from the upper 16 bits of
> DEVICE_ADDR_TABLE_POINTER, so it can be up to 65535. devs[] has
> DW_I3C_MAX_DEVS (32) entries. The DAA writes devs[pos].addr for each
> free position below maxdevs. dw_i3c_master_restore_addrs() and
> dw_i3c_master_get_addr_pos() read devs[pos] up to maxdevs. With a depth
> above 32, these accesses go past devs[].
>
> A controller whose registers read as all ones reports a depth of
> 65535. GENMASK() in probe then shifts out of bounds, as reported on an
> AMD server.
>
> Limit maxdevs to DW_I3C_MAX_DEVS.
>
> Found with a CodeQL-based static analysis tool and compile-tested only
> with W=1.
>
> Fixes: 1dd728f5d4d4 ("i3c: master: Add driver for Synopsys DesignWare IP")
> Reported-by: Louis Sautier <louis.sautier@ovhcloud.com>
> Link: https://lore.kernel.org/r/55935d9e-a647-4cd0-86a0-915c4aebc302@ovhcloud.com/
> Cc: stable@vger.kernel.org
> Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
> ---
> I used an LLM to help write the harness and this patch.
>
>  drivers/i3c/master/dw-i3c-master.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/i3c/master/dw-i3c-master.c b/drivers/i3c/master/dw-i3c-master.c
> index 76875301b5ce..fd0b7be34e7f 100644
> --- a/drivers/i3c/master/dw-i3c-master.c
> +++ b/drivers/i3c/master/dw-i3c-master.c
> @@ -1772,7 +1772,7 @@ int dw_i3c_common_probe(struct dw_i3c_master *master,
>
>  	ret = readl(master->regs + DEVICE_ADDR_TABLE_POINTER);
>  	master->datstartaddr = ret;
> -	master->maxdevs = ret >> 16;
> +	master->maxdevs = min_t(u16, ret >> 16, DW_I3C_MAX_DEVS);

Please GEN_MASK and GET_FIELD, suppose only 5bit valid

Frank

>  	master->free_pos = GENMASK(master->maxdevs - 1, 0);
>
>  	/*
> --
> 2.34.1
>
