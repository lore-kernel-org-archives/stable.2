Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796094416;
	b=r1zlolssN8Y/r8Eq6P4jmP+r07Wc0zCFnM3P0VtA+dO0emWCyw+/+eT+442RgJjqY9Pg
	 HSrN2V4VOOZv78iof517oZ8Ya7N0myMDcjEEwEV6uV6Y4cGLkI9liKUPJY+kE8Yflx6GW
	 XRgFiuWcbaqNms2KRbtFkwSu72uIbiEvDwm6NGB9I15E8lZ7ijFCsxJ6fJZKS94pgijl1
	 pqztl3Y5a59v/HdHpECKBcRnYWfR/+PcUUM8jfqIKK17Kl6Nc0YiTiKvcODAtGBad7sJ8
	 9CyeeLdlfCVeIFsY0V5D+eO5YTl9s2AVbpIPTUzt0oq58UKUtDIzJBrQ8KOYp8xSv/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094416;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=o9ehniBt1ou84HF4qOBJxrTSjYmeaM+0hPFPco+4XxI=;
	b=Tj8PXvOJwPNDD9J0K4n9gyjsKhja/7rwLRnXD2oJQqTO0gtR26EbztHWgDWx3goua4mr
	 H4WdXiScjAU8wxKBdgx1ooVDWxkOXrqXn3GEOOOBRNIFhSdtt7GUvpmACoTAvzhwzGvc9
	 V5gw0N52Z6mvss+QGfHMZMqMxavOSNL8mX2Ez53yedZDFtNuio3zxUBVFmVxJEYK7ANRv
	 KN7+lfUH+CNokWSYSpO3z4RB/rcsWUFo1cLgH9SYRD/EIH2ZHeqkFHkOHhN0vmiIEywAX
	 4XOXpTNg0KN4LuFNbdyFjDPggqy/90y/kHL/JG1/gv7nhf/RtR3cVVVrTZAMepB+Zew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=0cGzzLkE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.45
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011045.outbound.protection.outlook.com [52.101.52.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2F9E606A31A;
	Tue,  1 Dec 2026 03:06:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2F9E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=0cGzzLkE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ofUngRNeDYUAcAcPBPd5IOqIhH9k1aZRuDRFdMMRLi+QSWalmEdS9WY2xCJc7p4k3Yr0YgV2abIiaM+cH8I/zlymVb7Dji3p/Q3S5DRz8J0XNNyquzvj9p7r6o1/dr4blkCpEc02tEqr/4kvS6IMOfmSf2n/5MHvVCK4LwPA0izqyRyfc94y3MAmF78m70+0ELN8Ml3sloSJD6AsTQBsmQrJxzIqkTnA45xH/Sf/coI0WaawggMfz7mFSjgqwgNHaf3GKk/OXPngtH++pf+vBgzGtfTar7MbPdBNIu027zR7sGHj9fitTR4WtI3imhjWfRM6RXCfVy1M2owsU3xPUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o9ehniBt1ou84HF4qOBJxrTSjYmeaM+0hPFPco+4XxI=;
 b=CiWsW3gG2s3l6whyC2WcH990RwR/FZudwZ5y7zApdqLjT4by0nFbZ4IQlyahoP3g7LmdO+9Q3sHYUnntf/pU9ptW2XmUh7lVn2ZZuhZYd4P5wvqHiZUmljIvUsYvaIQYLiaronrhXYCNFa4x1bkPB39J3wtvW5iL5nb8l/sSnYgmjKN5tPgWYXpmYhsuhdxfzBCM3GKJTJuscxD/XvS09mTmX72BJc6L7JzHXipEpNDDOit/29ckEV7ynaLbGRG1cX7d2Xv7o2qZJcBjinSiYABCZkXxTCccs7GmgFH07xfglrTg2Un02JbUgM1YXIg/OP0FWKqf88xHklYy3YElMw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o9ehniBt1ou84HF4qOBJxrTSjYmeaM+0hPFPco+4XxI=;
 b=0cGzzLkEbAKDJ3q5vD88bmGcFJ2ef386ageU8VVBWGZ5gUuqa0jKF0DC7BIWY+E24f5aIIvWhrYFBHmPbYossSkIU/Albchl69e4qZ6vh1ayTRJ2cEdFhEUNYXIOMV8olcse0FV0QtNe9SdUmpCgabjAYcb4ocxRahvMQGyWs1Q=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from IA4PR12MB663679.namprd12.prod.outlook.com
 (2603:10b6:207:12d::18) by SJ2PR12MB7920.namprd12.prod.outlook.com
 (2603:10b6:a03:4c6::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 03:06:52 +0000
Received: from IA4PR12MB663679.namprd12.prod.outlook.com
 ([fe80::ef2:e849:3d0c:c6af]) by IA4PR12MB663679.namprd12.prod.outlook.com
 ([fe80::ef2:e849:3d0c:c6af%5]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 03:06:51 +0000
Message-ID: <97a0a9ae-454d-4aa1-b78b-6bfc7e549c72@amd.com>
Date: Tue, 1 Dec 2026 11:06:44 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] media: amd: isp4: fix self-deadlock in
 isp4sd_start_stream() error path
To: mateoamadoares@gmail.com, Nirujogi Pratap <pratap.nirujogi@amd.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, linux-media@vger.kernel.org,
 stable@vger.kernel.org, "Li, King" <King.Li@amd.com>,
 "Chan, Benjamin (Koon Pan)" <Benjamin.Chan@amd.com>,
 "Limonciello, Mario" <Mario.Limonciello@amd.com>,
 devnull+caspar.adriani.proton.me@kernel.org
References: <20261130-isp4-start-stream-deadlock-v1-0-9bf5a6647ef9@gmail.com>
 <20261130-isp4-start-stream-deadlock-v1-1-9bf5a6647ef9@gmail.com>
Content-Language: en-US
From: Bin Du <Bin.Du@amd.com>
In-Reply-To: <20261130-isp4-start-stream-deadlock-v1-1-9bf5a6647ef9@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SG2P153CA0027.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c7::14)
 To IA4PR12MB663679.namprd12.prod.outlook.com (2603:10b6:207:12d::18)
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
X-MS-TrafficTypeDiagnostic: IA4PR12MB663679:EE_|SJ2PR12MB7920:EE_
X-MS-Office365-Filtering-Correlation-Id: 53f500f3-8bda-460a-5a22-08df4f582520
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|6133799003|261009223027099003|22082099003|18002099003|3023799007|56012099006|10067099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003|261022075727099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	hRTN3KWHKsAEI/zWW5QVMPk8vA6cZjIlfgecBRv81YoWr+pwh4PSk84Vb1YrUYpoLkSKQW59FBpspAyQVhkhClO/XsW3gZIss1mrX5frmBQV2PPEsPauQ4xsjmQeTAwtHhL5sC1cvPs2u3RePmpugh07PDdcu8EMproMwN+IC9bz0qvKiujXoYz6BQWhPM1FmrjpWdR0Bf8nxpCJdJ2Nw0i9mcXxTduoUUuXF1IjB49to9cwwhKvVVTSiVHLMxgV58ktml3/wVHdrUpuGNaC7BcHade+y/y34glqPmxpAlovPE+jaSisj19TzEpEMwySKtvIgVQ9OE/9xoxHhoSio+9ioDWh2eQlNSy8e4M9ixW2ODTF7NBkhE5XcyQgbrJ5gH75nEwlDibFU+qIn/PNeaCANUtmInz/hLf7QI855LOzIjYRY+v7AEDdsl5UHfxLQja8kymaJzsKbinjRwNyym7oNL6LED0U5TjD2cKNSwzdgP+fVwU3v231601XwCd+rhuM+Md0cS/XrjUQkFqqDWnmPkar09xnVjSLvQvbbShlnYCf7C87JZCRHRa5s/NZX/hrXU7wMuSAFvWCqODpt1+Ea//37xBaObecz4NvpKRwLcupkDPH3dmwUbQNexIW
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR12MB663679.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(3023799007)(56012099006)(10067099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?b0NwWllSWDZPak5USWEwY25qbXVkQnNiUUs0TVF3cldXTUJvVUZwdm9RRWhu?=
 =?utf-8?B?NWtHRjYzeGQ3QkJnbVhQcmdXTFBpSFNtdWQrSnB0N0xkRktVUXVRUGYzL29R?=
 =?utf-8?B?U3VXNEZTejVaTGMrNEU0QUp2OUhNekhzb3liQ3F2K0Vud0IzYXYxRVZjcEwv?=
 =?utf-8?B?U1pwbWlQbXhXTCtOcHlLUWVMd1ZVVTU3R2tnTFA2bkNmcEdrWm1QZTJDbXdG?=
 =?utf-8?B?aUltVU5mMHljRFhHWUdSTm9KQ2xJV2I0ckhxMWZLOFI4bXpqL1ZHUUFrY2VY?=
 =?utf-8?B?eGJBaEdHem1GdTB3Y2dpM3dZMmc2QjFyaHNoSHFlNjc3Y1RDQThDT3pvU1pm?=
 =?utf-8?B?SFltVytrSW1VNVV0OUsrdjFXOGZUQkZXMjNMd2V6cVFoTTNkblVaMnBpY0hK?=
 =?utf-8?B?amZ3WnlvTldDdk1MM3p0amxVamVwWE80NFdsRi83YzA2OERES2RWY0JWcDZ4?=
 =?utf-8?B?WHE5ZXZNQ1BWV2YwbEV5bFVMUndyMU01NVQrZ2RFcDBOT29DV1VqVVpnVjB6?=
 =?utf-8?B?NGpxR2xWbElNTWkza1RtTHYzbDk4SWpJNzRZQURxWVJrNmprVEtNclo1Rm81?=
 =?utf-8?B?TjZudkNNY0QvYVR2Q3N6WEovQTkrcjNLMnVSdTR4K1UwMWxmU2U4WlVjYnNv?=
 =?utf-8?B?R2JkZks3dXBIM3RmT2lZb2xSUzd2YmJzN0pJeDVrM08wZ1cxaSsyaUxqMmJx?=
 =?utf-8?B?OStaRnJ6QnY1bU5IWkw5UVJCdHR0ci9oNnZvZFgrUitOdC9ZRDZsR0VuMHRr?=
 =?utf-8?B?bTFZZFRUTGx3U0J2dnpjQ0R3VTdIcWdGS3NsOXF1Q0FYbWcvQU85cDlSbDQv?=
 =?utf-8?B?WVhyZ3g2eWhCZ21Sam12Rm9vUUJYZDkxd28zNW5ldFFjMnFhNklYcmtpUUha?=
 =?utf-8?B?MkExYklIdTFBa21aMWl2aXJJVU9PVVFCenltVmZWMnFRbXZacDFWN1FkeER2?=
 =?utf-8?B?ZmdtNUtad2FvZWV3ZnJNYm1Kb2hGMmdoNitmTXhUR0NIbC9oV1BMbjc4WEph?=
 =?utf-8?B?RWZFdW5IR2FyZ0dOSjFleHRJeExrUUpUcXJ1dS9PN3FKd1NsMEhWYjhobmJC?=
 =?utf-8?B?S3NaNVZhQ2VHYk1JNDRJdmFKVml3bkxua3p2NEdCU1IveTF4a0cwTUtETEhX?=
 =?utf-8?B?UVU4Ui9OQkszRnhOTE94Q3I2ZEdQRnFGQ0RVQkNwYy9YWEtLQ3oyK2VlSE4v?=
 =?utf-8?B?VWNEUk5vVjNGeGNEOXdFUm1uTEhIYmplYjRaOFhUSUlQM3F6cjlkSEc1Q1NR?=
 =?utf-8?B?b21vcFVyRXl1d01pTWQ4c3Foc0phWU5KTkRtL3ZLYU1OU0RzRnh6NExoNFY0?=
 =?utf-8?B?c1JITWdZNDdLUWN5bUR4eUxGdnlla2tuMXh6dmtLbHNRcmlXTTlUYUJENzhS?=
 =?utf-8?B?N2lKN1pWd21EN1dGZUlHM2FGYzFsWHRJOEQvT1h2OTFVR1RwWGk4WFZYeFVt?=
 =?utf-8?B?WXQrNEZvNk1Xci9CaCtoUXFhbnF6OG53K1BIdkw2TUdnWmJsMi9weFEyN3VY?=
 =?utf-8?B?UE1tVEV1RGVqWmd0ZGM1b1diSmFJcTc3dXc0eHdtVjVWeTJhRkdTbmtoemF1?=
 =?utf-8?B?eEVmQ3VHY2pvZU0xZmxDcExacFNWbnYzNFlmVTV2dEQrWkJBbmZyOU9TUjBu?=
 =?utf-8?B?K1gvSGYreW5hUGR5dkdjSFNlVjA3NWxTY0ZIWUNBUGJpeE92Y29YeEV0NmRl?=
 =?utf-8?B?am0zZlp3L1FueU94RFNINHhpRGtka2RiYmlIYUlnVDQ5RWhUWmF0bjJ3di9s?=
 =?utf-8?B?YzA5Q0dTK1lVbUp5MDQwNENOSGRaMUxIaUtWeXhqWlJRSnEvWlQ0dTdxTVdr?=
 =?utf-8?B?cnV2bFpXQ3JwUTB2NjFrWGJWTUhkdTFNdWlmQTFnS21TTFlRUm1NbGVZVDMz?=
 =?utf-8?B?OTJXUWpzSjJzVExOVGZjZ3NJbUkrWmFIN0Z0aytZTHpaSk1qK24rRE5kRXB3?=
 =?utf-8?B?eWpWM3hVcVBuK2E4KzYzVGN1RlFaRmMweVBoYS9lZDVSM05jWkEvQlZNWmIz?=
 =?utf-8?B?a0o0WG5SNHdneEFFeS8wMTV0YzE3R2k3enVxVDNSY0VaWDYrb2hFdThYaFls?=
 =?utf-8?B?clhrWWFvOFJQZmdaWEVOZFpTOHZwcTdNSzI4OFZFWThNdGJwZWZMRWt2cytj?=
 =?utf-8?B?UkIveUQ3bzFJRjVBMUt3MEZVbWNCbXNoVDA0b3dKa1p5UjNRbVJkMGhiNnQ0?=
 =?utf-8?B?dzVROFV6UDBrcmtieHZPOUU4ZmhQNElNMUd6aHYxb0dDQ1RsYkY1bnMrclFR?=
 =?utf-8?B?d1FGaEFRL0U5d3lid3FzNGFvY1NlNTAwUnhrRncrQmIrOXJSMWRzUjlvUlBD?=
 =?utf-8?Q?KKEOMWiDfbO9uFPbyd?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 53f500f3-8bda-460a-5a22-08df4f582520
X-MS-Exchange-CrossTenant-AuthSource: IA4PR12MB663679.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 03:06:51.1569
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VLWZd7HGJLNY+VRIQwqnjmg4UwkhZ3bygS3y3QMaBCzd09crUc6GteJ4LcIFR4Xd
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB7920

Hi Mateo,

Thanks for investigating and testing this.

Caspar Adriani submitted the same fix on October 28:
https://lore.kernel.org/all/20261028-isp4-start-stream-deadlock-v1-1-babd80273148@proton.me/

Regards,
Bin

On 12/1/2026 6:24 AM, Mateo Amado Ares via B4 Relay wrote:
> [You don't often get email from devnull+mateoamadoares.gmail.com@kernel.org. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
> 
> From: Mateo Amado Ares <mateoamadoares@gmail.com>
> 
> isp4sd_start_stream() holds ops_mutex via guard(mutex) and, when
> isp4sd_init_stream() or isp4sd_setup_output() fails, jumps to
> err_stop_stream and calls isp4sd_stop_stream(). That helper takes the
> same ops_mutex, re-acquiring a non-recursive mutex already held by the
> current thread, so any stream start failure deadlocks in VIDIOC_STREAMON:
> 
>   INFO: task ThreadPoolSingl:893936 blocked for more than 245 seconds.
>   INFO: task ThreadPoolSingl:893936 is blocked on a mutex likely owned by task ThreadPoolSingl:893936.
>    isp4sd_stop_stream.isra.0+0x52/0x200 [amd_isp4_capture]
>    isp4sd_enable_streams.cold+0x60/0x2ad [amd_isp4_capture]
>    v4l2_subdev_enable_streams+0x27f/0x400 [videodev]
>    call_s_stream+0x48/0x110 [videodev]
>    isp4vid_qops_start_streaming+0x114/0x190 [amd_isp4_capture]
>    vb2_start_streaming+0x67/0x130 [videobuf2_common]
>    vb2_core_streamon+0x98/0xf0 [videobuf2_common]
> 
> The task is unkillable, every later open of the video node blocks on the
> same mutex, and the camera is unusable until reboot.
> 
> Move the body of isp4sd_stop_stream() into __isp4sd_stop_stream(), which
> expects ops_mutex to be held, and call it from the error path.
> isp4sd_stop_stream() keeps taking the lock for the disable_streams path.
> 
> This is the same bug as the one fixed in isp4sd_pwron_and_init() by
> commit ef46d80a7015 ("media: amd: isp4: fix self-deadlock in
> isp4sd_pwron_and_init() error path").
> 
> Fixes: 4e5e7a7ddb4a ("media: platform: amd: isp4 subdev and firmware loading handling added")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Mateo Amado Ares <mateoamadoares@gmail.com>
> ---
>  drivers/media/platform/amd/isp4/isp4_subdev.c | 15 +++++++++++----
>  1 file changed, 11 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/media/platform/amd/isp4/isp4_subdev.c b/drivers/media/platform/amd/isp4/isp4_subdev.c
> index a108d90..08512f0 100644
> --- a/drivers/media/platform/amd/isp4/isp4_subdev.c
> +++ b/drivers/media/platform/amd/isp4/isp4_subdev.c
> @@ -745,15 +745,15 @@ err_module_disable:
>         return -EINVAL;
>  }
> 
> -static int isp4sd_stop_stream(struct isp4_subdev *isp_subdev,
> -                             struct v4l2_subdev_state *state, u32 pad)
> +static void __isp4sd_stop_stream(struct isp4_subdev *isp_subdev,
> +                                struct v4l2_subdev_state *state, u32 pad)
>  {
>         struct isp4sd_sensor_info *sensor_info = &isp_subdev->sensor_info;
>         struct isp4sd_output_info *output_info = &sensor_info->output_info;
>         struct isp4_interface *ispif = &isp_subdev->ispif;
>         struct device *dev = isp_subdev->dev;
> 
> -       guard(mutex)(&isp_subdev->ops_mutex);
> +       lockdep_assert_held(&isp_subdev->ops_mutex);
>         dev_dbg(dev, "status %i\n", output_info->start_status);
> 
>         if (output_info->start_status == ISP4SD_START_STATUS_STARTED) {
> @@ -786,6 +786,13 @@ static int isp4sd_stop_stream(struct isp4_subdev *isp_subdev,
>         }
> 
>         isp4sd_uninit_stream(isp_subdev, state, pad);
> +}
> +
> +static int isp4sd_stop_stream(struct isp4_subdev *isp_subdev,
> +                             struct v4l2_subdev_state *state, u32 pad)
> +{
> +       guard(mutex)(&isp_subdev->ops_mutex);
> +       __isp4sd_stop_stream(isp_subdev, state, pad);
> 
>         /*
>          * Return success to ensure the stop process proceeds,
> @@ -836,7 +843,7 @@ static int isp4sd_start_stream(struct isp4_subdev *isp_subdev,
>         return 0;
> 
>  err_stop_stream:
> -       isp4sd_stop_stream(isp_subdev, state, pad);
> +       __isp4sd_stop_stream(isp_subdev, state, pad);
>         return ret;
>  }
> 
> 
> --
> 2.56.1
> 

