Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797268227;
	b=oSal9sybWZ5XyA8wtKZtvtD/AoAA9eCNu3keDUzMLDM3NfRsU/bbVHY5SBOTVRwMZTgl
	 PW3HkVcoC2v8JSBfO+7C1SbUiMrC0+My38pzR11lmgXgGz9yb75hJfA+wfnGJ9ba/1O/d
	 IFyygr3y1C4IGK6vOzhAzrtLvpcZ90r9Vx+0Vo6LH5pvxUe8JWhY3fGPrdQ9EbQ0rarEe
	 ed6z1O1jag2ojCZWWQxK0hdbD8ReN+onDvS3nY5WmFLY0B/kr/0B7g1sJ1oszS2y7IxrM
	 8wxS68uC0PUjpuMxKgWLU278OIPt0dafH9LMn5gu2c8d5wHkAknr9pLiXDaDY0SjfiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268227;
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
	bh=N++ijfl/NDN06WrTqaoFR7DnItRrR0Egh2EUrcZC5wM=;
	b=NkQpiEM7Cehjqmmj4GZXY2giEM/qN9xnlcLpbqqc08B7Q9T9WzATniNiNtAUC80lDuak
	 mEDfk73egS6tk99EZLi4cQL67IUQm8p0yLSJDT/zhPzQLkKzCqCKK/ekjMlwFXXCZd4Od
	 RG0+bocOrxW2COMvmwgEA27cDLIGms2XGMAyhEI92qKjbdACf99g+NDhG+YcgGwFw7odW
	 zcHYIEde8fTuCJN+y4b/Bmt0b660z6zi+szOYEoXzVOnvtDP/bifbmKSRFotkEydpjKMd
	 aZLLcaP8Lj7A75wEXWq3tjDl6oTPK2S4gBQhoT9Cd0xvEiAKYfSlR5vxdKemdFXQDjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="MzeD/Gf1";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.51
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011051.outbound.protection.outlook.com [52.101.70.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08124606A31D;
	Mon, 14 Dec 2026 17:10:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08124606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=MzeD/Gf1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TYqYaLM4yRNvz5iBU/+Umrkc5DYV27MXc0jrsFJOjMc3zVvtJ3xlfbhDT2gg685STcybFUQzEqP2lXPVZp5dnQP7fFrCxT9TI+hxLXB89Nr3ScMv/PUetIN79SzHAjk0GaBTnFum7SDOP+f4W8c4/gYHAP3AZMRMJPgZ4urSAQxnGfiC6hZtfSxwldXhQjxMZ4FaPlrWUZW0gTBPhM8wimfq175OP2PSN7LBn2TX12TM7sVouvqfOZ5p+nCNYvFY+AkrgVmaOrbSj+kjWfp3KBcifTRtaXEE2JHEgttW1FgA+EicI1/s2TXegQfPs0GS3fMN1dx5E37bCQbk9xqipw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N++ijfl/NDN06WrTqaoFR7DnItRrR0Egh2EUrcZC5wM=;
 b=SU7gVBpDV8S9J2z/SDLLrRld0LXCIECyfV8B77JDaqXH0BCAoNM6zKy/gye8G5G3nw0v4yKwm7qHI+x2CeLcaOy1HX74TDXfX21IcYCJYgd++cGBlH7AItw0XvBkgQ0tD1hMT2/Et+3vlFa7pCaCbs718WkZX1DQ1aLp1NjLLBmcR2nI5qwLrOZk0NQp0OzTLDaf9olzBsIpPvgJZYzvdbOugXBpuwAdJ+72DFz6JdaUfBzob+N1tKzie1Ii7D1+pGKdnm91d5RO+GGSWGpScn23lFVNJqopLX9D03NAhZCuvZG4D0j3rOTEmMH87oCG76Qr4wlQopwshcheAZx76g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=N++ijfl/NDN06WrTqaoFR7DnItRrR0Egh2EUrcZC5wM=;
 b=MzeD/Gf1g/KD0rR0M3cU5KjcXTyjCfQNPgYtREcnV3gSjF2IboUfr7t95G230z6s0pvUTKrogjEBm1STtCpP/UscIn2TcT3qc16hdhtaxUTwncylRc3ROvn1LpVDbLAC6NGTsUGIEC/m636omd8JxqZJ4HSgQcpcCTCZKXdUne1TlwEcvUCia9Yl7G7qjlxwOjhAQAdsSDQbHgeWepCIQQtSqGQDyDRTHI+VE3y1WwPVg0E4BwvvqYS2KPOnumjf2otluBHOWxjwmYl25qeGpb+/141VB6RBcTLVw+0yELubc2mFma0KHms4FvcZ1AR7ogLj9MlArSY4tj2LzEdIIg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS4PR04MB9339.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 17:10:22 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 17:10:22 +0000
Date: Mon, 14 Dec 2026 11:10:16 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Vinod Koul <vkoul@kernel.org>, dmaengine@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] dmaengine: txx9dmac: initialize registers and lists
 before request_irq()
Message-ID: <ayAi-BL3FuzYRPdE@SMW015318>
References: <20261212144613.3793540-1-yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212144613.3793540-1-yuanfuxie@stu.pku.edu.cn>
X-ClientProxiedBy: CPH0EPF000005E6.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::63c) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS4PR04MB9339:EE_
X-MS-PublicTrafficType: Email
client-request-id: b42299ef-d968-4f62-a516-6af709d11798
request-id: f86d92bf-93a1-485b-30ea-08df5a052327
X-MS-Office365-Filtering-Correlation-Id: f86d92bf-93a1-485b-30ea-08df5a052327
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|19092799006|18002099003|22082099003|10067099003|261022075727099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	oswMtlDcU/c/W2+rguHghcpqULBFVZZrxGjZ9wV4Co3Di0c5k94UMqysGFG660Y+i0WwJBXmlQ5hVNCfBLJlAwfXVO4ezecJkM2mN7ch3qoNUsDnEEenGog+z+fyMPSjeAHpJRDByp7FTGagJ2YNigGJSGRjgrxziTUFde26RITxgfSlSdQqQT/rI2w/VOQ3gZbQ4d4zbh0GH4S7FrJV989YFN6JKbNRKI5F5OAFwQM/H5ZO3YXz9NlDRLDCpzDOjuOgJoW+kz48FPa8NR44YFcMx4HIEX/WrRNiViXgWqqWtDZXjm+uc+BEDwXQHMf2a0/mQ7JGfAU5witJjBufczyCblq+eC8bA700LGUJhm/MIGaf9q4opGm4y9wBwjXsnNqvqdUUHmw8hibgaUSv0WPESwjwTG0EGHF+d/VnAU09eKk78xq3orLI+58K28ytgsttGGtz1WCpaNuBimcvh0X/DmKEW2795GSvyvmnD7gOYEEOqA2pbgryhEo6kFlvIzL5db9bjHFrDM97aG3XsIBB83u2crdYJjk94VxFKxfL1s5atttlIWZKvuDLrtBSJjzLWCu9wRW7QPf+xZV7Rwt0fr4muLVLdmbTyJPv2U/rvS0CrEwYzSCnWj4ywaPtMPbX931K2fgYTsqZ49V7cu5IiT3Og7OsmDU0wTdsFnc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(19092799006)(18002099003)(22082099003)(10067099003)(261022075727099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?O7Lvpd1T+p3q/56n3cb1q7EDu4ZZAvtoiKoSCoHZqFs+vzA5F/GuQXYbTKJk?=
 =?us-ascii?Q?qljVLDfmg+Oqi3NXy5l5hHDaRtoFhnXJSdAfcdVJ9uc9wrx9SWzgpv7N5Cen?=
 =?us-ascii?Q?2DqeJc4mLfCfvi5RJn3H5+uwvGFtiEip4mOBHZfB+UC4+JVfWMtu94aN2JeP?=
 =?us-ascii?Q?pwv83YOe2hzgo04BNbyvUMIqj0qRb+yKt33QYZhL1SKvysBy+RRhXEjS49yf?=
 =?us-ascii?Q?XD88KsJE+2YkO+nSSp6WZa5LlOjmNPv54+q+UKtFyO+07wI7a6YIFjLsQ5El?=
 =?us-ascii?Q?L2zGNLc/jly9tP3R6KhCNwkReqq/gwPk8UXEn+SqsMCgxN+2cQaNSuJ4bdBF?=
 =?us-ascii?Q?QrVQmpEFD2BxrHyZ77t8yUJJJQ/GeythIurBxvls7RydmwtQMldiD0Mzmec4?=
 =?us-ascii?Q?Z3QZdqZXYtc2BTnNZth29AviEhzvVhokM+fV+yLommCplfVR8iGNTGgznYYS?=
 =?us-ascii?Q?v3jgu5VXJtksaytw1f/CiQf63urP0h3zOWy55qQhPOjAv75iR22WItxJ8GCo?=
 =?us-ascii?Q?QyGnX2TrmEYiHcbtwCqRR9xzvZ6aRKIFsJIgINT6/OaVNlPIhhv+pJWIE23O?=
 =?us-ascii?Q?hWDV3een0Shy/uk6yu96zEVAdQqyr/D4XXxcB++4yRBIC9f2+IiInHc5Ei4f?=
 =?us-ascii?Q?InBvS9VUakUOHKk7/3b5oWdXwnOg97OKyOxT8tU7B0PDEEQJoaWEiBK19gD9?=
 =?us-ascii?Q?1mxm/J/pGRb4hL23dR3Zmzsx7PQhpv066wvpeESwAhXpMJKyOWkx6+Rhg+4Z?=
 =?us-ascii?Q?BE4WHN7fbCEm4JiBv5BXZzWxE8ft+a9M4JJ4LLEbG22VsaPKXP7HKMF6F3yv?=
 =?us-ascii?Q?3ML3ozsMvSTOxoopX0WzagbtT3MOsf8jmG7jFd1/OqVdTpwvNTyOeV1iyDnz?=
 =?us-ascii?Q?jEvdnUUnJFri1oSsDIiiDbthTrgORhXckwiLaXUnMS9S2XLDhl06m21/w2Jy?=
 =?us-ascii?Q?FIlnIMdMdlcWME1U3TGh0LBjWUUUDCfM3gYpOxy1107hVjCyqTzV0VDpY4rs?=
 =?us-ascii?Q?2EieF4vqToGRgHCH30sJPHQcFObMGjj1EYF/dF7JRtKUiRov3LTDwo0lZoPN?=
 =?us-ascii?Q?vNVq3rKq6c9pabI4P9ax36OdXccaLAMtCe7lYaD+E2lvGEMXGvPBVEeey4Pr?=
 =?us-ascii?Q?ZhxHEaPhUFw5sNnUCZ395/bSM6E5ErpzxzhUJkm/eKmPoR0gFVPjXKzlsROU?=
 =?us-ascii?Q?p+1ET8mC7kGxoCBWuErBAi3qUMLiemfr0mJQQhTXE7FVbaiNZHbAtoHrI9xA?=
 =?us-ascii?Q?ZFA6OqSs73NN6k4HTiPls5QBgSc9LDk8vJwKCLtMFRYuGPhp6eWvh8hnxmPf?=
 =?us-ascii?Q?sBi8rD2+OE7czKsQDL/V19VrcmOx+gUEqcYWcYwKUliz21s1yqmH/tHGApUU?=
 =?us-ascii?Q?dnVlIgbyjLfdN6nQ0ze1VgAT33nRTOMj/464ItRHDkj5Valy8oEkhlP+3eF4?=
 =?us-ascii?Q?UvfwfaGXibW+gJBGr2glX8gG+8xv/dtGbNCVXw44pgC2k/SaVlxB35A1mLYj?=
 =?us-ascii?Q?a4iDx732r4UkTtC+/s0SRB5GYrdb2PCfcHz/nXmiujT3q+Cq1sAyhBH0NmW/?=
 =?us-ascii?Q?L3EhhvluXgv1qUxZZkBUpPmLkl8VGRydu0d5O5piecOkOABpna+lDtCSFi6O?=
 =?us-ascii?Q?5GhLiX5Zc4DKMB8tQjTJnUk0neFgbTif8Y8msxjBlcpf8HfmeDIg+8KrzJAs?=
 =?us-ascii?Q?pZVRZ/ZBgMw5bGPCKtZzdymVzYJrvvvk9rgtyW9m5J6XUDTpm1LaLPD0cEMC?=
 =?us-ascii?Q?/Bq/yGcxas+MSdUF9mZ/8ebLh6Uv+QdaCLhtcK5SIesJ7J3PvnBk?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f86d92bf-93a1-485b-30ea-08df5a052327
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:10:22.3155
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ywhWW8uBYqdj6vufL+3RueHqFjam+zYMs50X5l4Z0h+jZtxd4/2wG1dKiaIEsrM36RZjtNbq6lDDmwB7PCmKgt85NH6EOyzrLqCvhoFnR0J1U0N9k/01gZ3MuzJdehuX
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR04MB9339

On Sat, Dec 12, 2026 at 10:46:12PM +0800, Yuanfu Xie wrote:
> txx9dmac_chan_probe() registers the per-channel interrupt while
> dc->ch_regs is still NULL: the register base, the lock, the list heads
> and the channel reset are set up only after devm_request_irq() returns.
> The controller is already enabled (TXX9_DMA_MCR_MSTEN) and the interrupt
> handler schedules dc->tasklet unconditionally.  The tasklet reads the
> channel CSR through ch_regs before taking dc->lock, so a channel
> interrupt in that window dereferences NULL:
>
>  BUG: kernel NULL pointer dereference, address: 000000000000001c
>  #PF: supervisor read access in kernel mode
>  RIP: txx9dmac_chan_tasklet+0x70/0x90
>  Call Trace:
>   <IRQ>
>   tasklet_action_common
>   handle_softirqs
>   __irq_exit_rcu
>   sysvec_irq_work
>   </IRQ>
>
> Move the ch_regs assignment, the lock/list initialization and
> txx9dmac_reset_chan() ahead of the interrupt request.
>
> Fixes: ea76f0b37592 ("DMA: TXx9 Soc DMA Controller driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---

Please collect similar dmaengine fix to one patch series.

Frank
