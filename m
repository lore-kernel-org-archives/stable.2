Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797932187;
	b=gR9v6X8KtVUOzCgWxpP29n6yArMs9zRJJKVvao+/lOJev2AluU6NqmFrzgrXAZwFjKwd
	 eKSkFht5Gfw1hhYljPt6ooSl3ku4zlF+ikuGmmFMv48CLUz3dQoe5fcJYkt5Og592aafD
	 E9BVCG1+rm1LkHrDw4T6cbz+45T49RrkCsvkIVJ/iVaxa3K9FuqIivsjtAsd0CW342MbE
	 nNmBEaJf74O4b6cA+n1QSUtZfMcHwzNDrRXsgf0d/yE95CE+BjVs/TBA8v1yxzM1/B1tN
	 XebOdSVqlPUmpUUwZ+MX9vT3fsTO35Yzlvg2+pIuBJgalWnyjXeWJJMcAiToCoqAgTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932187;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	bh=mHtldRTTY3V5VCqzFrkRXPZ/PHQRgFak1yXfFtlVS9U=;
	b=5VeXLqIOEJTkgAUIgrhBJfJyHGW1h1vXWAM+Xi5wHNMrZjSumvNpilOrI4JN8hxybGeg
	 fcClmHmA7kgzY0gsZwTbzWf/1HI5Eubr8F6uIB6JH0sAuTxRMeFKSrsAc+B8y9DYgH/3k
	 N02xoMAvNSshm5hUZHmmBjyzuJXHx4/COhP28Vl27vtLEANxufmxmj8gKR4UvNGG2iwHb
	 Jmkl0eSNDMfiR/7+hsQ/iQMqXyCYWRZ0mhqJtbgfdnjpl3QLN0yYG9kMdHBj/3y491oSE
	 tl4WMwzbNGXgPGlj0S7VFNhjhBJh7HECGvvZdG0B1JM5n+7MxA4tFW7BKzy5HFNeoPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="mTFnl/dM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.15
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010015.outbound.protection.outlook.com [52.101.46.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69181606A31A;
	Tue, 22 Dec 2026 09:36:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69181606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mTFnl/dM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G0NjdTOSUCQi941yAhREL8SgQlT9dS55ww3MZnu6BJo70CtqvlxPXBWow5kMpIOzWeSJshPUCs9bfqd2k/gCc45glU2aiWUIekYYyV/KCt/Z7uzZUY7Mv7HVgps18+gDlf5S8P7YK+3Mlo5ilM4Qxp8HKD8F/b1VC4a03AsIDpDdnkgkq06sZVaZuUbhgnYjXSDTSjh03j9z7xVgH5OHXROdW1UkkcabGOvGO5ucLelfXHdwaVX2ETy7/rdljC/59BPe4tkf6hoQkijX2adP9F5MUs0NSmvEM/BPgmAFCEgnzazbk0liQ4moNET3F4toZmFa6s2eykQSZ0GLrM1ruA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mHtldRTTY3V5VCqzFrkRXPZ/PHQRgFak1yXfFtlVS9U=;
 b=eWvLGHKe3eZoJVvHvakHIuubvskQkHRxZyjsGcJrRCoATdpMbv4mO3+DrpTFSkvmDszfYlIzSgCIZpy1yQwqpv3GkWbKS7yMwb4fJbd+lTu5VbioQHGrtMw2edsRabqFylHoKXZUSYVbwCXCJaRZ33S39cldi4TVcg+/ddWI8ru+OeosuzXHMI0S2Gb6bKUvIH6lipeGkOklxx4Oc3VZDUwx9wF5VZbGaNG9OgamvCYWHCpVBNXHeNjMTruV1CuwaxKhNm2Y+z3kPSTuqsqnHZ6cBpj6gbNHohw34WeVnc4VblVdwV1t5MdaRa6aBhfxN4FLNj59dAcq05HNQnpZDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mHtldRTTY3V5VCqzFrkRXPZ/PHQRgFak1yXfFtlVS9U=;
 b=mTFnl/dMHMZWzgLUGDacntzbq8bNTq0HpgPIQst12Dl2sHKgNktGN8Y3UCZ4zkszWCFt9gsHsgM13jEwQdsOnLd6MPL2iaUy1/c82MfrPNHXcp5sD37Y+J9XdXgGgPCf/DBRUV919h9Yc2Sv+M5YkEMhv3fQzZBBRqHnAqvbQnI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SJ0PR12MB6807.namprd12.prod.outlook.com (2603:10b6:a03:479::13)
 by MN2PR12MB4142.namprd12.prod.outlook.com (2603:10b6:208:1dd::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 09:36:21 +0000
Received: from SJ0PR12MB6807.namprd12.prod.outlook.com
 ([fe80::9b22:6b26:982:abd0]) by SJ0PR12MB6807.namprd12.prod.outlook.com
 ([fe80::9b22:6b26:982:abd0%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 09:36:21 +0000
Message-ID: <1d51b4c5-3569-451b-bfc6-4b44e01d29b8@amd.com>
Date: Tue, 22 Dec 2026 15:06:11 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 3/3] net: xilinx: axienet: Unwind reset state on
 ndo_open failure
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, radhey.shyam.pandey@amd.com,
 michal.simek@amd.com, linux@armlinux.org.uk, shubhrajyoti.datta@amd.com,
 daniel@iogearbox.net, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, git@amd.com, stable@vger.kernel.org
References: <20261217122704.3807004-4-suraj.gupta2@amd.com>
 <179785749806.3147.1368029974756927559@kernel.org>
Content-Language: en-US
From: "Gupta, Suraj" <suraj.gupta2@amd.com>
In-Reply-To: <179785749806.3147.1368029974756927559@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN4P287CA0028.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:26f::15) To SA1PR12MB6798.namprd12.prod.outlook.com
 (2603:10b6:806:25a::22)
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
X-MS-TrafficTypeDiagnostic: SJ0PR12MB6807:EE_|MN2PR12MB4142:EE_
X-MS-Office365-Filtering-Correlation-Id: a6fe8247-cabe-45fc-7f39-08df600f08f8
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|7416014|376014|1800799024|366016|18002099003|22082099003|10067099003|261021121427099003|261022075727099003|261026121527099003|261102123227099003|261028144727099003|261022105027099003|261026140227099003|56012099006|5023799004|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	eIZsIM0untRSWwMA3Z5fDwUFDtaKty3lq3M51veVEsB3KEmRd6LdQNrJlmJJ9MYcJLnmqapeKHYMk5IdhJMMLVz4WtXgDzuaibhZikyX4NmRy5QqNvVn7xYHB64NpkrCr6gISBnCNZOT3K8walmi55G8D37Fspa9f7fkfKUw+ie/cypQ/wQhlOytHZD/TYLrjdGNz1U/qcTFRODUuhTV8O9nyEZMyXPS50VtVnDuUncGGYHYIH3jAeDQlsPwBdWROoga2Q3IqJxJuj3cW0xO8ZPICaG7jZ5hqmPcnHMDyQFDmzH+ZF2ZgVCvQHKkuv9GCEB0WFX5wZrVm+RjyOXNtvsC30x18tL3YgvfrNULb+D+eo26CqgZj0ILJruqcmPOLFqze0/Oy/w0ZSjln4L/sGuB3pcMgZ8yDspwxCr0nkMPfabHKT0CNr1ReUrBwExoYw0owBRAt2fWjveCFjlDVx49KRXL0ezrAT3zPcsPmy7nExAAy0jhI7tO3bBq4XRAj6nwtrAeYAuhIlOvDkeAx6bD4AntuTe0xylbvl6GPl1cx/AlMxR3YWOy42o9or9vanDTowMjCjyBXoZkkSD9t1dZ2o3j8UM7yeln1zzSVEJPEnoPQTCC5ncsMlVO1VGhROx4oL2wZfRKAccrEvTYRBJWuRm3halAQdAYzeRx+ac=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR12MB6807.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(376014)(1800799024)(366016)(18002099003)(22082099003)(10067099003)(261021121427099003)(261022075727099003)(261026121527099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026140227099003)(56012099006)(5023799004)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?V3lNZDJQcFNmTEI0aUNjVEtqeHFRM2g0bUhMeURHQVQweU50SGdESjg2dUJJ?=
 =?utf-8?B?NXgrdnUxaE05S3YyWHZjMEZjTWE4Y3ppN0VlUHFmODJxU0lWeGZSK1lDLzFE?=
 =?utf-8?B?Rlc1ZnB2N1dKS0V1eHg2TE8wNHQ3K0F1ZUR6ZnJRMGZCVDVBRncxczBjbGFt?=
 =?utf-8?B?RVdXNzAxS3l0M3dxeDZjWWZIOWlVdDQydW03ZGx1QzF4ZUpkdmtONU00Y1Jy?=
 =?utf-8?B?MTlweDcwcEN0eUxVMmJaL3hxN3BJOWRvd0M1MXBMTzd6MjhaMkptVkZpeS9k?=
 =?utf-8?B?K0s4bzlIWTFrTHBVMW5TWnJSblVYbXJqRVpmdzdIMXNxY05sWUplRTB4TWFW?=
 =?utf-8?B?MnJuT1BCUFRJYy91a1dJQmdvdE1oVmp5UllTYjMwQ0N3SXBGdkVrVXFldEht?=
 =?utf-8?B?OStESlk5a0R0UTVKbjFCUkJVNlBuN3VMb0V0NDJuSWdCRzFJQnVFd0pFSE9W?=
 =?utf-8?B?akIwRE00N2Y5aUhFZ2dOdUJYYWQ5bnhTMzJPMk0yRSswN3pYa3JTQTN5RExG?=
 =?utf-8?B?VVBqYVZRa1A1aUNJcGFhSjBsYzdMT3MwaE9ucmZ5SzIvUmdnamd6VGhBZDFw?=
 =?utf-8?B?YXRYNGxzaXNDelFxcGdHckt6S2ljeGpaYXBYZzNvVjVlaHNWL210RDFEbXc2?=
 =?utf-8?B?Y3RFdDJtZ1Q4UlJwYUUzUUJtakZsVGpKa3M4U2VXWjZnaEc3MC9TejZHU2x6?=
 =?utf-8?B?Q1ZQZlptOE54WDRNNHRqdkIwZkZ6OW9LVXM2THhuTVRxakROOEszOG1ydlhQ?=
 =?utf-8?B?Vlo5ZE82d2JmUm9YbEpWQ2EvR0RNK0UvUVlVUjd2OHpYUXVpWDdTb1lsejE1?=
 =?utf-8?B?ZlVoT2gxVUY3SitxWjV3VnVQWThGaVg4VW5pb0lXcHB5K0UveGs5bmR0MHVH?=
 =?utf-8?B?dzYzQ3NkTVBvRDVLblRHMWlLdUxTUXdmdUJ6RE1lM0J6Wm41L1dWbkhiS29W?=
 =?utf-8?B?UEpIU0NQZjJpa0Y1by9IdXhWYmJCazBWNmh4U25PcDQzZEtRN0hOOWlpTXll?=
 =?utf-8?B?MTEyY0JQd2VtVG5CK1hsU1pjMnBUaEpxMVNRL2Z3VVpiby93UFM4TFc4Z0wv?=
 =?utf-8?B?ejRLSi9tS3VwQk5nbmZaWUN0TjYxcmFhMFBzVWdKUUFoQk9mcXpUUFI5dm1h?=
 =?utf-8?B?eHBlMXJURDBnaGlCVk1Rd0V4VkNOcjYvQXpMTEx0Znc0dGh2M3hRaHBPckdE?=
 =?utf-8?B?VVR0cjk2OXZ3dU9aZzluWUEzSmhYN1lyZXIyOTN6aG1LaWxtUHJkTG1sS0lI?=
 =?utf-8?B?eG9DWXBZTUJSU0Q2QmgyUXJnSlp1cm1mSWVNQkZMWDk4V3RzdUp3dzh4RHE0?=
 =?utf-8?B?NWN3WXA3VVExTjYwMVNkS3BYVlJIT3hNeG40bzlIdUdUSytOWTBaTXZkdUZh?=
 =?utf-8?B?V1IzclhpeFJCRDROWHI1Uy9LZUY3dkgxVmYzUEwrYkwvVWxoUFN6M2VTaDN3?=
 =?utf-8?B?blZzU0J1dlh4SXBTdUE0VUFxTVNsRFhSNE1zdU90NlBkUGt6Nk5YZUVzNFBX?=
 =?utf-8?B?dVFwSmNmWHkrQUJzeWt4T3RYYllJVDZUTFd3cFNuZ1VOS2srYUVOaEowdjNs?=
 =?utf-8?B?Yjd3SGVldXBRaFBBbHc5OTdKbCtjaTlyYmV2ZTZXaDFrcUxLNFFuZkw3ZDdN?=
 =?utf-8?B?QUhFZnZJV21WZVFQMDltLzRBd0pkSk5aekJUSFVyamM5d2V0enFYRXJ6dFZD?=
 =?utf-8?B?WlFIRXErMUIyeXBETG9JQ3NVL0tsVDFQckZtSm9lNm9MRGRvZlh3MDNLa1hY?=
 =?utf-8?B?QUpFZUtDcm5iSVJ0aXN2WmYwUGl2T3M2U2tjWS8xZGI4alZCcTRNaCswMlJJ?=
 =?utf-8?B?VGR3NkcxN0VqNmIwUUM2bG9xdjM2Nmp5MURyWU4yWUR4cGRodi91R3F2RVhC?=
 =?utf-8?B?MWZOUm1RMEs1RjZINEZyWk1jYlhac251RFlwTEpqeFUxeUZLMytVMTR2NjF0?=
 =?utf-8?B?Y1gxMml2dnE2akxHZGl6RmxzT0d0SG9KT1p1OVI3cWJJUXU0bEp2MTREblVR?=
 =?utf-8?B?WHB6RVVRS010eEU1TE50NUFHN2twaEVVN2NEV29MaHQ4emVYanZJOXlZOTNz?=
 =?utf-8?B?WUhndy91MDJDK0J1Rk9kalkvNmQ3UkVoY1VKQVpyRVpnNHR3QmZiY04xcXdI?=
 =?utf-8?B?blVzdUZPMFJYSllnTzBpYkxCWW5MNFViQmxvdFhxanRYN3VnRjlvQ0Z1UFJs?=
 =?utf-8?B?eGhNa1QwVHF2UG1hUXJaNlorTXdWTGJTUU1lVCtlcisxbHRjUVNYMDZZUEFl?=
 =?utf-8?B?SnF4ZklVajhXSnlCTW1jbktjamFVdTU5SkhmVHJDckpJYUp5Y3VlaVo2OFJl?=
 =?utf-8?B?NGQ3M0RFNGp0a043VU93R1duaHZHbFVQZDN5OEQxQUxKK0pETlZvQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a6fe8247-cabe-45fc-7f39-08df600f08f8
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB6798.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 09:36:21.2262
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gwRfYr9Jqged/IrHo2ZbIaR0Va7htMtJCje7UUogMt55QxDU/c+vYlcOY4zreemZj3HTWv/T/HS9rDDDS76xzA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4142



On 12/21/2026 6:21 PM, netdev-bot+sashiko@kernel.org wrote:

> [Severity: Medium]
> The phylink failure now goes to err_reset. Does the descriptor allocation
> failure path just above it still leave the MAC transmitter and receiver
> enabled?

[ ... ]

> Could the bd_init failure branch in axienet_device_reset() disable TX/RX
> after the core reset? Alternatively, axienet_open() could jump to a label
> that only disables the MAC.
> 

Yes, the transmitter and receiver enable bits are left at their reset 
value on that path. That state is harmless, though. The DMA was reset 
and never started, and no MAC or DMA interrupt is enabled, so nothing 
reaches memory and nothing raises an interrupt. Received frames are 
dropped in the MAC.

Before this series, open ignored this failure and carried on with NULL
rings until the first transmit dereferenced them. Patch 2 makes open 
fail instead. "Nothing to unwind" in its commit message refers to the 
rings, which axienet_device_reset() releases itself.

So I'd prefer to leave this path as it is in this series. It can be 
covered by the separate rework of the axienet_open() ordering mentioned 
below.


> [Severity: Medium]
> Does this unwind run too late relative to the free_irq() calls that
> come before it?
> 
[ ... ]

> Could the hardware be quiesced before the corresponding free_irq()
> calls instead? That would mean clearing XAE_IE_OFFSET before eth_irq
> is released, and masking the DMA channel interrupts before
> axienet_init_legacy_dma() frees tx_irq and rx_irq. Because the core
> reset in axienet_dma_stop() re-enables TX/RX, the final
> axienet_setoptions() call presumably still has to come last.
> 

This order is not new. Before this patch, the error paths freed the IRQs
and never quiesced the hardware at all. Patch 3 adds the quiesce but 
does not move any free_irq() call. The window needs a shared line with 
another device and an interrupt from this core between free_irq() and 
the quiesce.

The underlying problem is that axienet_open() enables the hardware in
axienet_device_reset() before it requests the IRQs and enables NAPI. I'd
rather fix that ordering in open as a separate change than reorder the
unwind around it here.


> [Severity: High]
> This isn't a bug introduced by this patch, but can the
> axienet_init_legacy_dma() failure that leads to err_phy hang forever while
> ndo_open holds RTNL?

[ ... ]

Agreed, the error path should follow the axienet_stop() order. It is
pre-existing, and I'll address it in a separate patch.

Regards,
Suraj


