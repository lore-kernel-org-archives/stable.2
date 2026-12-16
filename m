Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.149.90
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797432975;
	b=UDccvUaZZCngcnJyRGzlD+tW8saFnmUoyLqlYy2vtm6wF8Bn0eTMmCgvJQa4oz6+C4IG
	 2FSjdX9r57lDhNFjQ/BzVIgZKob8lNlQh9vWW8FmnQZ/PaaveYkQM41KY8cl47DXvXygx
	 80w2iPi8ymXimSeyQhvl7b2w16DiSQFNQCSE21Vw4p0UVTNq+9GVkVyNqlAms2Gl0U65c
	 rUCDaYueOhksVeYd5mRQkXZXbrdISeTnctqiVne3rHD7/d3yy0QalmpjSCf4V8uhhZc3/
	 FSqXD/soH9bm4DWrTbTaXkr8r2eCmPKN7wiSMO2LZ0cpqO5vEPOTP9OmMYXI//JALgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432975;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=S6Ojb3Ay6KyvBJ6Y+sY0zwbr539ajzrUMeTvX6L8Ft0=;
	b=YTfDq6OxcqG+ELxoodlGA+SKspfuo1wq1I3Q4+bOCdSDsU2dd2A3NkUpdRykPZop9KY3
	 /O2aE+6/uNMuVeZghGs8RDcUUTCzNg1tw6DfHjXlvlIzaHpRXgdzZFe2HzlC/DXYpaS6c
	 mcpORPsHap2c7GSaCr3yPHD3lBk2unY3XCOz65ufR/8ZFGvFmFlUqGphi5TvzbDUgEheF
	 Q5JAZqMRO7MIN5W85GI6dYMGL6GC6jzQ9Amr8SrPmiEOHfuJ1o/5u8tTc4sINWWz9f/ix
	 5BQOmIfpfvERPp1HaVNfJ1qmIhY+ioNlcnW84xKDKVquPKz7P72UzNWKpfERg5fRMHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=eckelmann.de;
	spf=pass smtp.mailfrom=eckelmann.de;
	dkim=pass header.d=eckelmann.de header.i=@eckelmann.de header.a=rsa-sha256 header.s=selector1 header.b=ccAUa0Pf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.149.90
Received: from FR4P281CU032.outbound.protection.outlook.com (mail-germanywestcentralazon11022090.outbound.protection.outlook.com [40.107.149.90])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AB3A606A32C;
	Wed, 16 Dec 2026 14:56:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AB3A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=eckelmann.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eckelmann.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=eckelmann.de header.i=@eckelmann.de header.a=rsa-sha256 header.s=selector1 header.b=ccAUa0Pf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sKj3DdxNGKkF3iMBWA7no5lLYWIb0xes8WtwfWtE1MiLc3nOE2C+XUYUmHyYkuI/jUMuoIUjQTukjlhF5TPszpvYV6PifI4sYFR77Yqam+NBQK7GykuEO35dzqyM7BYsOtxCwD/WE8YdGqP/A/oR1yur1M8iMeLSZhEiVcsPJl7MVBbGzdOC1f4dE1tH2Thr6lqQn+BPTvGto2sXjOs4FQZcZtYi6OVnNHSpsNjOCWmLGmWXgfgWJkaEdWEutI+Jt3C5QjippY/Zbu4jRVVgYq5KUsmY1lf/0iZAE4BPlwkS0ZVnbmRW8gxud+HRR2fDhpbxVvlhD7pSCBiFWMZItw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S6Ojb3Ay6KyvBJ6Y+sY0zwbr539ajzrUMeTvX6L8Ft0=;
 b=GYe53+x/QvrIcLIhvpeF0uUlj8bzDK8kOfQhXcTbmOFjASz8meYg4w/0UmJVbOUzdBos5JeZrQRNbUfeu4X6fw8C/MYX1qpUpVhSzSX5q0oF0ZYIE1UXUPdUxzyzumXa9YYSwzEsZYZWsA8nk2v7IROvylONmFq6FTxx407XSmsms54Jc0o4AdVYZcN+9dXrjiuD65LDOCDJCen/Bi+xNF+HVJiYGUjIF94JY8dnc3cyLHDiEe2xOU2BqPUeSz7neNtcte0HFVlK/PNydPHcwcrTczljcL+fptrEcn4h/NtNQ47uECLrlllonu8XopeT+hoAssOqrQ7CeFYXsQCVIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=eckelmann.de; dmarc=pass action=none header.from=eckelmann.de;
 dkim=pass header.d=eckelmann.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eckelmann.de;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=S6Ojb3Ay6KyvBJ6Y+sY0zwbr539ajzrUMeTvX6L8Ft0=;
 b=ccAUa0Pf5RyhTEVl97/lHexLaZn8mmrc1nCfMbeC4AY1IXFiXL92WrikSs5XCFpJm3uXuigh0o3wMdkF9XfCOjJE1LiHmwO9Ma09NGlLL3/wzpKNuSeU+uUcgctFKLDEZpWJJhQ3WRkVnkySnF1tPJNJ2B0A2k6rbs2QZiUpb0kullfDc7CGL+k+AAPV3x8Bydl8aa9rTjwES69DWIcF4Zb7QVYvF/2lj39q7gtmjmMopzJAFql7ML6NwOTewPSzTY31gfWGx9noykB1mA1poFXVTe6j2oRWuVlQpr66+s8CBWAD7G2CQMZptzwvSMip3Q2rNMUM6NF7flXJnJ9GmA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=eckelmann.de;
Received: from BE3P281MB271779.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:132::23) by FR7P281MB6534.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1ee::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Wed, 16 Dec
 2026 14:56:10 +0000
Received: from BE3P281MB271779.DEUP281.PROD.OUTLOOK.COM
 ([fe80::2f15:bb82:27dc:8260]) by BE3P281MB271779.DEUP281.PROD.OUTLOOK.COM
 ([fe80::2f15:bb82:27dc:8260%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 14:56:10 +0000
Date: Wed, 16 Dec 2026 15:56:03 +0100
From: Thorsten Scherer <T.Scherer@eckelmann.de>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@pengutronix.de>, 
	Gavin Schenk <g.schenk@eckelmann.de>, kernel@pengutronix.de, linux-kernel@vger.kernel.org, 
	Guangshuo Li <lgs201920130244@gmail.com>, stable@vger.kernel.org, Haotian Zhang <vulab@iscas.ac.cn>, 
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Subject: Re: [PATCH next 0/3] siox: collected fixes for mem and kthread leaks
Message-ID: <ayKj6RvJngi1y96I@NB822>
References: <20261215-b4-siox-fixes-v1-0-dd1090dfb875@pengutronix.de>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-b4-siox-fixes-v1-0-dd1090dfb875@pengutronix.de>
X-ClientProxiedBy: JN3P275CA0095.ZAFP275.PROD.OUTLOOK.COM (2603:1086:0:c8::18)
 To BE3P281MB271779.DEUP281.PROD.OUTLOOK.COM (2603:10a6:b10:132::23)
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
X-MS-TrafficTypeDiagnostic: BE3P281MB271779:EE_|FR7P281MB6534:EE_
X-MS-Office365-Filtering-Correlation-Id: 8dbc4a10-2a66-4408-b9fe-08df5b84b90a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|10070799003|22082099003|18002099003|10067099003|261022105027099003|261021123027099003|261102123227099003|261026140227099003|261028144727099003|261021121427099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	FFDI3IqTjfMo2jeQRAm5qYIvzzskcPGTKdSQSvGCYokIiNmmmte7GIZWUNfZQwhrZyCgj7nirPs0RSumdzaxVvtGIBzkR7b62kADwgFJjqn7r79vI5rCopL/0uha6Qh6RJa5p7FwdwjwdEi5kYrGdCHEiurCj8NTQrrR3zfMoc0jElEqmRqW3NQepiGS8rdPCGXSxwBQ0hJdS+zhR52Maf2lNUsFTNj+CQRyILUHA3kDpMZ14P3n/RvOpX+mZ7GPv4UmuvbYmA4kR+A0nkLaQeUVab+bcwqCvLLhKcdwNcKXiPD23qCiRwhBKfWCayVgU1SIBgOQE/x4YtxARtACwCa6LlxtExM5e4cKFwD48HmRAxzVj+ENHUdF0WkGHoXZz7k/ErsOCfJaITboViYvydmbt6FInx1s+Ba/hAs2zXZi6sGA0uQvIkB1S3yLEf+6UAjeyRyLuxBwg+aHUnPSNzT240WhcK3hibuIid7UwqgFY1RSnFn7FzuyusiQa2BbL0Wcf6ZqBM1aGudiElApTkcF2pm5YntKE1NT2k+GSFKORMomHJMTrILZ5GaVkLVb3imAbkSogjlSi3k/XaVAMLsc7ToHm/m5DyPm2ZqS0lvneHa2aCbZ17uZ7VzGyKW9gt6VfJ+/dmdmusgIFzWaERk3GmcYrOvM0q4rI3IjqT4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BE3P281MB271779.DEUP281.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(10070799003)(22082099003)(18002099003)(10067099003)(261022105027099003)(261021123027099003)(261102123227099003)(261026140227099003)(261028144727099003)(261021121427099003)(261009223027099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?SoRzt3ilrOl+trkOQTavkg+7p44Wq15L0M6RmHTgrIwtSSYq1RXNJ8woxgfs?=
 =?us-ascii?Q?acCFM2eFW0w2hG6l99gRW1DGavkKWw50YjVwJrzDDZHKtqvDc/2WM3/b+Ee9?=
 =?us-ascii?Q?KgoKj3KLz9oOO4ibXV3VbaKbGjHzHtN+1EMT83HDh9RWGPl7en3itph0/mV9?=
 =?us-ascii?Q?h5c/2XHy4/igiHQMzhcyJHANs+Oa/+7VtSCz+z6EVTAKowTi7yZ82Jg50eHi?=
 =?us-ascii?Q?tkBej6SSHEGHNnOkoYTdJ1jZMgrAC7uKl3ReIk0iYwC9QavC4KgJGvRLSEsa?=
 =?us-ascii?Q?BDKU3lSKTG+rIIOEwRQInBFe3SBuUSGmqohVHwG+QnBDfsItrjsS+nSqaCZJ?=
 =?us-ascii?Q?eZrI+MhXLITWIui4kIDAVOK+xb5Cx7tyQH9XABIhCk94HHyyCaiqV4hlS3Yj?=
 =?us-ascii?Q?WrlR/zvR9J2sefVtAw40dZcVads4nChq8N8shr5L6iAoKArl5yr0vRwxE5qS?=
 =?us-ascii?Q?dbutZouv3o9/d3nWxFWi87BvAfCjZM35FLHA8YlhVcGLbJQ6ODdUb+OiNQgj?=
 =?us-ascii?Q?I7ij6Z3ZZq6bEclHU6hDDXN+lVlHuHhv16c7gLu2NcOYQ7hZw7xvyd6pkBbe?=
 =?us-ascii?Q?H+8FhGo9aTuYZ/NZd197oHT09dLdxi5g4/5tSz/1uCb09WATIiNoipItCLXg?=
 =?us-ascii?Q?8/icofAwEKobuomlnBaTcQGcR+4nP2v6S/Hd8oXVwSVOB//H5I03Rtr1493A?=
 =?us-ascii?Q?xPhhqL2/ZoO8NwsCjRYvRliUNqm/eJ87DYGuudsLRBS7KWnwcztov+aK9rUG?=
 =?us-ascii?Q?QAG7mvmAEGkLlXBuHYP4TZwwanBTmGRUhoiUvk+u+ImTvvplJsuhLh2CuryX?=
 =?us-ascii?Q?RNpDqRHjwQZVyav4/CpODmiElp/hAjSugzhZJi0zkDHRRu7SBkcXud3HzfKl?=
 =?us-ascii?Q?UqQRBV5EWWwVdeLFUbiWsP6Uv/ouZuL0JqQ40Xt2yfhctd0U/GceZEueLNdb?=
 =?us-ascii?Q?RdxAZnJNaTQEqPPRE1P3NIWjmI+0+czS7FC5RHTsxtWqp4cbqB2SIyO8MRkn?=
 =?us-ascii?Q?xcbSuIfGrzUxuyr4MpI0hAb6YYQW2LbvokLdGzXKUSTKmmL6SMSwAY5cq0hg?=
 =?us-ascii?Q?Y71rvtFkqPWxqiZ/R6qBt66CP/cZv63zZYoBOvXI50QzpDarp4ow3PSt+pUy?=
 =?us-ascii?Q?kpOPw4sYYNwiEz/yfkNgixY6PCK0MH8RHcGXHtbKA5TXzoCy/csz5GQmolds?=
 =?us-ascii?Q?/cQ798flo3Cqn4Aqecwr4/5tNpXkqxnnoi8NwejSfLJi2BnzKtoytOMAIrH0?=
 =?us-ascii?Q?/4kkMAISjfoWcUmf3I5CJkKUKdxjvCp1q8LgIlzMfiD1Q1W0HKKwQmCJ2Lb7?=
 =?us-ascii?Q?3Yx8/pk1kpQyHFpKgWVQx0BzVJSPhO98hnTVMV7D/7I05KMGVXfLR5w9CtWq?=
 =?us-ascii?Q?B0TIKiDB2YATFbSoM/e2MXHP2LRLG75dRF3y9SyomN05axSOGi/JqiMqPvuA?=
 =?us-ascii?Q?OfpbDFZuqV9d+gLNLKL+AoAbsUrFy+F3a87kNlZFNsxSwM5Q8c05hZ89fbR5?=
 =?us-ascii?Q?32vLACkN30uqiyLilAyVeM8P5C+uIjIhtQhkMptbvS7w9hxv94t8IrtMWFJm?=
 =?us-ascii?Q?4vDahlVZ7vTYVnOJvSmh66lBiyuSt9ao7i8Ka05WVVio/nyXK6sVSoRJ+6uD?=
 =?us-ascii?Q?tVZ5iOpvRMRxZT7186QeC+0PRTra/F4Qy/vB3j6BIjkgqhsMpssILkt98Mwe?=
 =?us-ascii?Q?V77BfgR2yZbFdlM7NaqcSodkfN366vgZPe+h0KxCEo+ZyMBvUdFHbwLNhixC?=
 =?us-ascii?Q?mL+C+XZIcjtevMK8iTn6kOqV7ROz29+OL0g+R90/13zZeHDp27L98UnI5EGD?=
X-MS-Exchange-AntiSpam-MessageData-1: vFvZh3sT6Gczeg==
X-OriginatorOrg: eckelmann.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 8dbc4a10-2a66-4408-b9fe-08df5b84b90a
X-MS-Exchange-CrossTenant-AuthSource: BE3P281MB271779.DEUP281.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 14:56:10.9048
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 62e24f58-823c-4d73-8ff2-db0a5f20156c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +4WPp2jVcOKfsqf8FMXf37lj7sYEvvOs30Pr/ljd9VxDpDSs8XGwQ7ATwDFLLNgk4k3V9c5sjRZ5FxIZ/KWDjA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FR7P281MB6534

Hello,

for this whole series.

Acked-by: Thorsten Scherer <t.scherer@eckelmann.de>

@gregkh: Would you please pick up this series?

@Marc: Thank you for taking care of reviewing the collected fixes.

@Guangshuo Li + Haotian Zhang: Thank you for your contributions.

Best regards,
Thorsten

On Tue, Dec 15, 2026 at 05:54:52PM +0100, Marc Kleine-Budde wrote:
> Hello,
> 
> This series collects the various patches that are currently in circulation
> for the SIOX driver framework.
> 
> All fixes are created with tool/LLM assistance by their respective authors
> and fix memory leaks (1 in error handling path and 1 in device remove) and
> a kthread leak on master unregister.
> 
> These problems have not been reported by any users, so I consider this next
> material.
> 
> regards,
> Marc
> 
> Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
> ---
> Guangshuo Li (2):
>       siox: siox_master_register(): fix master memory leak on registration failure
>       siox: siox_master_unregister(): fix potential polling thread leak on master unregister
> 
> Haotian Zhang (1):
>       siox: siox_master_release(): fix memory leak of master buffer on device release
> 
>  drivers/siox/siox-core.c | 13 +++++++++++--
>  1 file changed, 11 insertions(+), 2 deletions(-)
> ---
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
> change-id: 20261215-b4-siox-fixes-fb0f860271da
> 
> Best regards,
> --  
> Marc Kleine-Budde <mkl@pengutronix.de>
> 
