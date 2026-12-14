Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797266659;
	b=bDw2kDff4/snsTpMzze66fCdm5n49MeXaftIyKaL693DrCgzXdg/ZheUpcTduoxub7do
	 wHkJPaEGrYCDotJpXw4ofUo6H97uaGSU69ahNd809KUvbih7ClxoEjBKlecOZaJBlDFnm
	 v+KeTZNFUBQj/8nDZKhaqP85FZYurPn7m6wg8g4W23F9B7Lt1L/8moNtouSET8Izemup0
	 5a34YGXD1B+4BfuBvO6kjD18k8RUdJSaBJsyekeqUvQxoUCv57zC7fX/6CirRH95CGeXp
	 nC9UbnOeEpxpDlOR0m+UJs2e9B8PdmJpBNV9kBDvR0U+fnY2ifVZ/GXbpo1XX8jbcWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266659;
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
	bh=DaNq+RrApUbNG7iSVHwjWTY5wre35VijohG/17zvUM8=;
	b=bA7YZt9UJUs3ccKuhfHAzx52k9H428bzo7ddQRUHa3yJ7Qv1QNwfbICEK1mDIq8tJ67K
	 p+n08czk5XD8vX+AtXcjlNi9jI3xO9bjnAZEdx0+7Gant2/flgipRfzUQ1E7qaBqgAE46
	 KcKUtvya44Ot11BDSRbBe4BbibGkc1ln3foBmXSIYfreV8iZw2UHqre0vvvZM6a9P/8+s
	 QQoAWSUVgFOOiYGxJYc+H2/E1w37Eo3pOQpiHdiDPMO37EMPb/xcYPRuXbH3H6kl/fkv5
	 gKeQXkULJvxqq2j0dUqPWskDMFP9jHmHDnZOvRBsy/nkylinpJ/IySkbv04fRhqBmmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="Hra/YXl0";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.14
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011014.outbound.protection.outlook.com [52.101.57.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77CA8606A336;
	Mon, 14 Dec 2026 16:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77CA8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Hra/YXl0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z/pSiA9hmLFwcMGHTbBydCOMa6A9rrHUXlAfe1lbKUF5U+a5vrlbP3HFqnKdvX+/3Z3OEO2xFoAH14FitEDsZ7gWypB24HWFs2HoI2jOsqYwL/edZt/aMp+y5b+XtN8k7neNSHT6dxRccuaacud2IwFAJ+jlp84APy+kUkGYrg8L1REeX6ZSFnQOu29Kr5/JGEaMOYPlNybP/G1DZorW8SEt4zcSqWI3Y38J3GkwykZuke0w5tgIGQpLIxmJYNJZTx2bZrNsLo2cDrAvUhZY47thV7OXTkS5S4m7g5mWEzUjJOyVDolTAz7kzHXcWlJjfvWg+PUPIaJbzNimIBQcBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DaNq+RrApUbNG7iSVHwjWTY5wre35VijohG/17zvUM8=;
 b=LHxKN5ylGQX7ul1/9ZyTHYaTKM5lP/p2SsBhdy4Bepa6MXvF3VMoDYKBkgMW/meB47cjvTMRMve5gqv5tIPjIjEgOvnkgUqoKbkvMTF/Wn7UpaHmaokQ0rZhMAzy6hsJ9Gdk2TKtpWlidVUNJZdORGXvsQ8K8/u0/8Q+qjh3Kku/GULDVGhmeq500Rk+eqIh6PGdis4aDuF+FmxRcHI1bW+H6osjdLcqLYHYFDzaWRHasTDFJRtfXfhKQrDP1rpr/Ucn0k/y0tu1mDfEyDtcI2LvoZa20abud9+0jqVAWIazQLd6sX6IjQqwJEM45gf52Keq8dhjt/9LliXn6nIqiw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DaNq+RrApUbNG7iSVHwjWTY5wre35VijohG/17zvUM8=;
 b=Hra/YXl0EKzUb4A9PRNNkPQV5DwKzElBBM9BHGzPbiDrtl9LeNK0LuZquyng9fzghE4K8WLVNWLCXgrusIEN9+MN4VzUwbtw0/YeBYg1ZiNdB5KSEeJf6y1fBxj87rJDrN4JDozBYJYI0fs+1Mx3DUl6fcNglwsDLVigTJQ1AVs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS0PR12MB6559.namprd12.prod.outlook.com (2603:10b6:8:d1::6) by
 SA1PR12MB6845.namprd12.prod.outlook.com (2603:10b6:806:25c::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Mon, 14 Dec
 2026 16:44:13 +0000
Received: from DS0PR12MB6559.namprd12.prod.outlook.com
 ([fe80::3f99:f532:cf6b:ea46]) by DS0PR12MB6559.namprd12.prod.outlook.com
 ([fe80::3f99:f532:cf6b:ea46%5]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 16:44:13 +0000
Message-ID: <03b96eef-b232-4dc2-a5a0-adb8a4fcba63@amd.com>
Date: Mon, 14 Dec 2026 22:14:06 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/4] thunderbolt: Do not handle DPRX completion while
 the domain is frozen
To: Mika Westerberg <mika.westerberg@linux.intel.com>,
 Basavaraj Natikar <Basavaraj.Natikar@amd.com>
Cc: andreas.noever@gmail.com, westeri@kernel.org, YehezkelShB@gmail.com,
 Sanath.S@amd.com, mario.limonciello@amd.com, linux-usb@vger.kernel.org,
 stable@vger.kernel.org
References: <20261214104633.2490836-1-Basavaraj.Natikar@amd.com>
 <20261214104633.2490836-4-Basavaraj.Natikar@amd.com>
 <20261214152144.GT210128@black.igk.intel.com>
Content-Language: en-US
From: Basavaraj Natikar <bnatikar@amd.com>
In-Reply-To: <20261214152144.GT210128@black.igk.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0309.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:21a::12) To DS0PR12MB6559.namprd12.prod.outlook.com
 (2603:10b6:8:d1::6)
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
X-MS-TrafficTypeDiagnostic: DS0PR12MB6559:EE_|SA1PR12MB6845:EE_
X-MS-Office365-Filtering-Correlation-Id: f19eed89-fde8-4020-3c34-08df5a017beb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261022075727099003|261026140227099003|261021121427099003|261026121527099003|261022105027099003|6133799003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	9XK3aa1y+rnbJEw6WTWVzpcUk/XBu59XKqt1nF638JVx2wyxK6V1zoNow8dvV0+IlqwS5r+uZmt5+M5EoC1E8GvRGK1x4z9Iu2h0kt2WLJxx4CDS3WNbPyroTjsunePRQjPWhFGHWlq2Y4DCFstUzqGV7bWIVIdiVI3QyqdAdvNmDlQhoQjSdW90Qn8ipTc44uzAGj7ER0U0PH3/cG9AwKp8W9yb+2cRiUi/zW8lupgOsu+eegwBImiGXnmEnkcRuwOoNdNOfPXCA81Tw2H04LNZlCzvmzcaizlOhf7ffzYnyk9I/AyahlPFIWQV986Ew01GkXZh21ElL/jmsBlOoLnKlI/ydDBEY+VHAQNNaUA2tcfCb999SUSMVI6PVJxLBODZ4bI0+mv2XRgHhlUzI2wPCpKRRo8QGFyMJ86ntZUGrDRHrjAawZgrq3b4noM16eRB2v3AnyI/kfKJKTVYrUmIXBrw4tdNAElnizYSPN4vNixARsOUHoxzon8yUEvT51H+sUQfOOIgH61u0Wijv0g3YJxW3n378prndXHYvz34ZipSBHukxbimdZ0o3IcWtXpq0EKRvHD4leGhIckIrlHu/2GeTFTHfz3NeONdLzIPtymGzTh2KesXvDioV5uaX/1l6dFTSjFDu14ZVGuO6ul3PCdpeirwM4GZZOuqrKo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR12MB6559.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022075727099003)(261026140227099003)(261021121427099003)(261026121527099003)(261022105027099003)(6133799003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Y0I2MlRjcnNvb29LQWl0dEhCRXZwOWZ5b3VTbTZHSDErakZVRmRTTHRKdjV4?=
 =?utf-8?B?TDhyeGF0all2SlBOekZ1dlFSc3RzR0YySERzQnIrdWQ5MWlrZzlqZmkwdFZI?=
 =?utf-8?B?c3QreWsxdjlLaEo0VWFpblNYL0hUK2tQYjNEakQ1K1c3S0k5NjhRc2RqODFs?=
 =?utf-8?B?NWdhUW1ZdUpFakhQWnFzaU81WW1oVUw4bDJwTjhSb3IzZXUxWWZXSDRvWVY1?=
 =?utf-8?B?OUdsMkRQM25FOERIaFdtSU5rcGxSNnZPZmkzR2gvT1lzSDlYVXRHYnRJU0pl?=
 =?utf-8?B?N2Q0R0VDRnhLRytwTjlKdk5GbzFLdkNLY3dUZC85ZEFNRm9LR2U2NlE1UURV?=
 =?utf-8?B?aENUYVNTSGQwWEJxd25paGxVNXVmdFE3ekVzOFdoY2Y4ako3dEFmekxkNEdJ?=
 =?utf-8?B?N2hYT3VuUHhRTy9PekVtMlZRRHdRV2ZGMXlWeFdScXl3SFdhWjlJN2VwWWls?=
 =?utf-8?B?c09nSTc0bzFaZFIvdkhDdU9OWnk1ZlRuZFRGMEdsUlpUNjdLU3oxY09renBQ?=
 =?utf-8?B?MUFsZHFnUXlIODlwRDVHOUM3MUZpclFBS216cVcybkc3a0ttNlV6akYwY3FL?=
 =?utf-8?B?VThxQ3g4elRjdUhuVDk4K1pXMDVjU1dKdDNvdXBRUndZaWNWQXFwZHNjemQ1?=
 =?utf-8?B?V29CWlYrcFJpWjU1M3dDcTBPY01YVTVQelEyR1VnQkU4bHpuTkx2YmU0Qmdu?=
 =?utf-8?B?d0hRYUpOMDBTQmNtVkdmU0dDVUNPeVlqajB5c3lVR0F2WE1BVjBkSFVENWl5?=
 =?utf-8?B?a2ZrekpYQzVIRC8yblNqM21JVUpUODdZNmNvcVFodGtjeUNURFR5dUxaaWtk?=
 =?utf-8?B?d3ZlT3pqbEdZOEw3OXpJdy9hN0ZFRW9rSU5DVHIybVlCMUNDWmZLMWx0UnVo?=
 =?utf-8?B?UXF2aWlUMTl1QlNPU3l4R0g2TkhubUIyUW9FQ1d2R1FnUlFYQmpKQWNseVR6?=
 =?utf-8?B?ZW1hNUE2UDFQMVhaclJVOXNJRGozNTFJMGZJVWY3akFlQnVYL1J3MWZkVTRy?=
 =?utf-8?B?QkZDdkltN1k1dXNFYTNidElEZzZWQ29Jb2EzV1dLdERKcmtQazVTY25jVk1O?=
 =?utf-8?B?clMwbmdNaTI5Q3Z4MUJUb1dRY044VEZjU1cwSnorTURlbnVKbjZDK0xLOTVF?=
 =?utf-8?B?MmUvUGhDUVZGUTJXSU1FWEtua3lCMkNlZHdNeFg1Mlp2V3JVSkt0djVJMlJa?=
 =?utf-8?B?QkliQWwzMW1wWm5yeXU4MVZNeTdPTmZqODhVS0xsVDNWYU0zTzhIakFmMnhk?=
 =?utf-8?B?NDUyYkpDUTROV1h3Y3dLbUt1MXNBL3o4RGFHZWdVb1E2UnFRTXJsQzFIRVpy?=
 =?utf-8?B?YWI1dHBnRlR6VXJ5djQrVnJoSm1nSHJENHgxYUJyRHo3L1pNL0JVOWV6RVhl?=
 =?utf-8?B?Wmc4QUY5bnlPK3h3ZVh6bExRNisvSDNhcjZ5cWRMSlVCN21YWnkxWkFDQUF2?=
 =?utf-8?B?OWQ0OWhBS3F1NHRPeGU2NmYxYTNuNzFmRklpWUhtSXNHYVRjZjJ6bE5ObUVL?=
 =?utf-8?B?Rk44TGkzZDZiV2lpQ2JkZUxRRkdPdk1jcDZIY3NZa09yKzE4K3Y1NVVUdnor?=
 =?utf-8?B?NjhPdkw1MHpGYTczNUVYbDlsazF2NVlKc2wrNjU1aGpMa3RENHR0RFNwK2w3?=
 =?utf-8?B?UldhNGl4S0RaOUpPWVgrQW9YUERUbXhtdWpPbElBeGdmZ1A0VDNwRUNQRjV5?=
 =?utf-8?B?eWRwalE0SjJYMW9FbC9ud1IzNXEvTWxGNnhWVHlpY3ZkT2g1TmQ2MFBtQ0VT?=
 =?utf-8?B?QTM3MnAybmY4SWNUMzFpNjQvczhVSkp5cnFtTVY4YTB0aGI1eGtGRkxSTERi?=
 =?utf-8?B?NlNDZXNUYm92ai9xQnNhcGlnSHIyR3ZmNWJBbHVYZ3VVUjA2aXBnTlRSZnhV?=
 =?utf-8?B?RmpjdUZjSEw3YjRHV2lQbUdSZElQRGtmY2kzNlgwaFlBWTlzUks0T0x1NU5P?=
 =?utf-8?B?WTlmd3dEM2xBWlI5cTJsWFNIckh2ZDBLeXlIZ0lsTEpaME5FYnpRQWpyZWlS?=
 =?utf-8?B?UE03Q2Z1T0JPeTBJaWlnNUxabzloWXo5dTJZb0ZLVGFkdlFrR0VsN0VFTnd5?=
 =?utf-8?B?eiswdGZXSDZWVWZHcFliTG05SDFLaTY4aC9MTnFwVE5aRTc4YUdCUmlIUzRm?=
 =?utf-8?B?czk0YmQ2bytTbHFJQ0wxR1NueFBYQnM2Z1pOZHFTcjVIVHVBYWxZeWxheWJ5?=
 =?utf-8?B?M3Q5TEw4dkdKam1sTldma0xKRjBWTUNXY2RoSEw0NWY4cXVVUlphTnNYbjRQ?=
 =?utf-8?B?TC8wUmtVRHRLR0l6YTNidE1uS2UyRUJlQ0dyTnhhb0U4NkRzbW1wZE9VcjBV?=
 =?utf-8?Q?3LVTpH6j7Hchh2qhor?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f19eed89-fde8-4020-3c34-08df5a017beb
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6559.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:44:13.3669
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4phur9MW4wjlwgOvCmqkk4zpYh+4Y1edpiAD74MpE1f/60EJpDLohWlyQVHJBWBF1pTvq3747/t2eALfQiljiQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6845



On 12/14/2026 8:51 PM, Mika Westerberg wrote:
> On Mon, Dec 14, 2026 at 04:16:32PM +0530, Basavaraj Natikar wrote:
>> tb_freeze_noirq() clears hotplug_active and the control channel is
>> stopped right after it but the DPRX work of a DisplayPort tunnel is not
>> canceled. If the router of the DP IN adapter is USB4 or Titan Ridge the
>> work keeps polling because reading the adapter fails. For the rest it
>> marks the tunnel active and calls tb_dp_tunnel_active() right away, so
>> the callback can run while the domain is frozen and every access to the
>> adapters fails.
> 
> What you mean every access to the adapters fail? During the hibernation
> snapshot we briefly stop CM activity but when it is finished continue. The
> hardware is accessible all that time.

Sorry, that was badly worded. The hardware is accessible, the driver
just cannot use it. tb_domain_freeze_noirq() stops the control channel,
so until tb_domain_thaw_noirq() starts it again tb_port_read() and
tb_port_write() return -ESHUTDOWN.
 
Your commit 2794d3a2040e ("thunderbolt: Reset topology after
suspend-to-disk") covers this for the routers we poll, the DPRX work
keeps polling until the control channel is running again. If the router
of the DP IN adapter is not polled (Thunderbolt 2, Thunderbolt 3 before
Titan Ridge) the work marks the tunnel active and calls
tb_dp_tunnel_active() right away. If that happens in this window,
reading the consumed bandwidth fails and we tear down a tunnel that
works fine.
 
We have not seen this happen by itself, it came from the Sashiko review
of v1. On hardware we could only trigger it with debug changes that run
the DPRX work while the domain is frozen.
 
What would you prefer for v3? We could let the DPRX work check whether
the control channel is running and queue itself again if it is not, for
all routers, so that tb_dp_tunnel_active() only runs after thaw. 

Thanks,
--
Basavaraj

