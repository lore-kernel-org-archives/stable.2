Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796731572;
	b=2MCawpteVaAanmST55tOmAx+8P5gAqjTtmgwlwzg/gQ0zkW5inHkrR3+wPmfliF/ZxUw
	 cRH49y7daxMgL/fov+Srwjd35hMUVwNAQaXsli4s1II1QFZUbu2enIlL1NOBMDWsrIgh2
	 s3A8cxMufi+vGWEJQP+RsCgv6bznju0wBNB2b1ax5IDRhXj+FyG8nx+fAAPvwwJLpDEDk
	 Ek3/jD1pqnH/xDVUAQ/W5yJctru0tmvK7SV+dLl1hfzpqp6SJOGGOCImhiawbjg+2XY1u
	 4jtQ/q4STGXAGr4xt+W3MSOMmmbjtq9vCbvfjxXyvmlw1OfL4jlvQMPfLFHN+FFqxRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731572;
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
	bh=n3CALKJY9nZFVIk6HZdeKV3dzObEBOqBS3I6QZ0MSkg=;
	b=NqOCtlCbzGD1tw/dYv1uLeRJYvywnFMudnO+xtYdSzJzrkLxXroJlAl8FlEG2tLpGaUJ
	 FNRzHteBd5ULcECxunEn6zhYhxJPWmICK79nli6etMwZsPDIYMIDzPES+Sn87Sv5pu+x2
	 wI5uz6BeqVu0cX5Xzye3awVyB4B70PWjS8ByZaFvVL8XRtzyBDPUvVTzjDwB+7tWbzN3a
	 nBRLIGv0pQeeu5JJbMaesUJYzmIlkh2gPfXgkvSEP8KGR/GenDU2YZ+JnN/4rboylpul6
	 vnlsbatd/JrAdvZ3IJWllqGLUhUaocFGX5JEqajMTsatgxKKDDK+WRqTC4G77EZiPug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qvmSk2uw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.64
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012064.outbound.protection.outlook.com [40.107.200.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D53606A31D;
	Tue,  8 Dec 2026 12:06:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99D53606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qvmSk2uw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ho0a/8O2B1I0KnkaXhSNIhLhotsBdjqA4QY5lkQTA0oEGd8XfES6j3z5+x/ZBkeISjtAOVP2BJA72wVDfiNHwyskLJ3APMmrGoDUeHNSnhPfhYOjfQQal+4xorxc8frqny4v9wYeu2E4oYro7x7RLFR2Y6oah1WX29HDugXfbo+0IGO5EVwr8myqBdzfp6TEA/BW3uMH9gZN4Xv8ZAKA9LyfI9FBSw/OL84EhLE42qBazEMTFCDRfilNpbH3WPKFD7hFKlrOacOAKj+VfJ+l64X5P5pjgUz+5RojJbYhfWRAhwtUuSGo1TmwSNOOShlRg3cdq3h4kNDeI5RvGb3W9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n3CALKJY9nZFVIk6HZdeKV3dzObEBOqBS3I6QZ0MSkg=;
 b=k/o0td1OUODPhYNjYvLiw2D0bHd5f2HW3wZs1LTF76vRAEcvvz0QXGJ5nspQuM+IxycRo2HhL3s5/nxGaTRn4CBL173ZJCUqCU5Egx2CA+BiGE8GJ7YtNf/Dys5huaum27dj39qWFJt5PmN+TVlV9xEuo54muNz78g1gaBHjStvBiIpBNvZRsB9BIKkJwUIEESI5n2NDwtQYn7KyBo0EvR40CxQW2RxpFl5eH+q6h7yeL1hAZ3jTFjOObUAQXzB3R8XoZPoFR7BEyTfpJX5hFYgMn1QCad/JZPoeUo1R5txBIGGoFY8K20Gd0GcoIkeNwcWIGYgB1xcpTdQZeXKndg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n3CALKJY9nZFVIk6HZdeKV3dzObEBOqBS3I6QZ0MSkg=;
 b=qvmSk2uwX8Njn1EPzAT3Mpg0am9XpU/emjGryOM3QwQK6uVeWyHJxW8Hf76BgXuxPZPwCe0zupxVwTuViMHqdwGNIQKavua39mu94YT2sMillDWxYRVmvZECUyPQ/Qqlqz1cbf4JBQwCcAAcZX4P5x+Vr3RYB0r6/F7nKks/+MM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM6PR12MB4283.namprd12.prod.outlook.com (2603:10b6:5:211::21)
 by MN2PR12MB4063.namprd12.prod.outlook.com (2603:10b6:208:1dc::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 12:06:08 +0000
Received: from DM6PR12MB4283.namprd12.prod.outlook.com
 ([fe80::9eab:812b:ad20:6087]) by DM6PR12MB4283.namprd12.prod.outlook.com
 ([fe80::9eab:812b:ad20:6087%6]) with mapi id 15.21.0688.011; Tue, 8 Dec 2026
 12:06:07 +0000
Message-ID: <edf7d6ae-3e1a-4995-8cdf-a87b18f86de7@amd.com>
Date: Tue, 8 Dec 2026 12:06:04 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] sfc: clear efx->xdp_tx_queues after freeing in
 efx_remove_channels()
To: Yuansheng Yang <0xbeac@gmail.com>, Andy Moreton <andy.moreton@amd.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Edward Cree <ecree.xilinx@gmail.com>, netdev@vger.kernel.org,
 linux-net-drivers@amd.com, stable@vger.kernel.org
References: <20261208095227.288494-1-0xbeac@gmail.com>
Content-Language: en-GB
From: "Austin, Alex (DCCG)" <alex.austin@amd.com>
In-Reply-To: <20261208095227.288494-1-0xbeac@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO4P265CA0003.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2ad::6) To DM6PR12MB4283.namprd12.prod.outlook.com
 (2603:10b6:5:211::21)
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
X-MS-TrafficTypeDiagnostic: DM6PR12MB4283:EE_|MN2PR12MB4063:EE_
X-MS-Office365-Filtering-Correlation-Id: 900eb1a1-8d88-45bd-172b-08df5523a41e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|18002099003|22082099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021135927099003|261021121427099003|261022075727099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	iwPDUO3Ziy0Z0omNIawcqjsvNLxYzOf1bjB70InRaYVNX9IQQmhWyXNvHHdHf/6vvuQXJy76nmB+OqCPEKewWVfiZUJ0y3d7WZZQr1YeI5ZyGQb1ItHaE6FtGPyc0mNpgiZzQJtW/RgU7s3B2wqc8uOjqjxjQPMMoAox3Vhs4MuYf7lGGN0NeOfAcJjs0KvR+oVy9QAsFO5wqSdGDHWzGGfv9vHYxoma6NrVhD6io6ZS6Ckp+MyROERRp4WkrzkiIz0hbl5qL9P2/28oou/XbCkiDaMZAl33zatBPvx45d/0AKxCdARCSlp+YImEHxki25Pt36GWI6/I8giq4dLdz9bFssMfSb8JKViiDEBl3uLWlw7iEDWcTuWlaAMACHzJ6STAPSk0DpSAj/MQ5g8q2ooNsJZ6ubUjemR9tXtuITny9bMLY5Zk6BQa0CuUAJGsasdlLe1NQY0VTm1ri1IwPwvh5vTIzyQ3+0ZG39MoalQ9Re2Ce5WAMRJjlmebDfjTZpOlSot1u5hhUnDbmZFzQe0L3pW49nhaQ5rbkGkE8JnpqOK4K4ncIE6OipZR5z3LiwnXNI9X/nht4q2MG4iEPDPK+97o1emcRb8GmjVvEzRrQ2uHaY86OOYol09Uj7pfoyV/TmRLfKjGRgnAG+0dVCZxyx+qK/mzciZ1Wcdv2XE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM6PR12MB4283.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021135927099003)(261021121427099003)(261022075727099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MlVtenpOMHVJVUduSUs5bmxVNjlwWXZ2YklBYnBRdVg4WWVremM0emY4RW1R?=
 =?utf-8?B?SmpyMjZpRGV0b0dweWxFTmJnTzVtWnZYcVBCb0VjUHNLTnQwVitpNU5PK09p?=
 =?utf-8?B?UFprdG1oRk1HOHlBS1IydzIvNWRiSGk5bER3ak1CYmU5QlZYcmJZenZNV0JM?=
 =?utf-8?B?OFRORFNlWkdQZ3Z6ZG45ZUJ3Y053L0lNUXp3TUdpQVYvNFFMQ2VQUHRHQzBC?=
 =?utf-8?B?dTV5ZnQxK0xtOWN0YjE1NWowMlVPcWRaNURIRWdNQkhHMGQzK2xBV3hMaVRH?=
 =?utf-8?B?UG9hek9weW5NdFNOcUR3c2l6SjdUMFdHTTdybkNwUnZHYW1ZVmdJNlJwS3Ri?=
 =?utf-8?B?R08yUHhvdnY5eE4xM1o2UjJSMUpWT3FiRTVhSjZXMWh6bUM3Tk1oaTZ3OXFG?=
 =?utf-8?B?S24xNk0zZk9mbjJIVDh1eTA2V2pWeE9odmdscXFueW50cjN2K2JWMVloOHlu?=
 =?utf-8?B?MmlUWVR0U2puNEE5R2txQy8rMzVmTEwzWko4NWlhRW9QbEhpQzhwc0NQNHM5?=
 =?utf-8?B?cVBlSnFldGZlbHhqVXVzVWpFeGRQSzZqYW9UblFENlVXeUgzbVRkWW04SmYy?=
 =?utf-8?B?M0dOYVgrMzlQdGFyMTBUY2l6VkJBTVVZaTEzcmRVZkNrc1o0ZmxkSUJhZmw3?=
 =?utf-8?B?MEhTU1l6TEpaOTJJUTRxTHJzRjBTR1dyZVNMdmxSNW00aDB1SVM2Q3huNDls?=
 =?utf-8?B?aDI0UW1OMHFFY0kyeHIzZWJKQzVPK2ZUWlhaZWFNZTRVa2dYSVYzUlpLTmUz?=
 =?utf-8?B?YkM5dGlCeHoxeS9QT05rSU85QklYbjkzbGozNWpGZEl0UitDRG8vTzJXMTFP?=
 =?utf-8?B?dktva1BCLzAxSVZBOUZiNVF5M3B5MW5Hdlg2cUg5UW1qTzVWdzhtZ3hyUXdh?=
 =?utf-8?B?RDlqSC90dEVGd0s4d1dyRlFBRnlyZlloYWdvSzZ2b0FzNUlyZk95SW1Fby9G?=
 =?utf-8?B?TGVBc2hkbndCSnZnRHdYUUFPYTRMdFZEOE1zUXliWUd1OWw4Ym5vc3kzVWRl?=
 =?utf-8?B?ekJIaG03RkhIK3BCYjFDVEtvdmtDcWlnUmlVR0pLaHdoWDh2RWVkR0xnTUJW?=
 =?utf-8?B?Qk11UDltSXJMdXFMSFpwOXVYYTlmc2pFT2ZQdElVeTEwVXJocWNQeWs2OW01?=
 =?utf-8?B?Nkc0elN2SlhobmNyRlQvNTc5NTV5cUlodlI3QnJMT3I4VytQdDZDTlV6cW02?=
 =?utf-8?B?ZmsvSG1SbGdodGtoT3J4ZmUvWjBWQ2IwVVZCSzNoU0xrMnpYMEdjSDM1elF5?=
 =?utf-8?B?aFlFaEFEUVkwc0lYK2UrNW0yU0hFbExERlUzRlUxcDg2RG5uOUZ1MHc2T3BW?=
 =?utf-8?B?N0dNZStCUmVoUFdKVHhXbUlPeDNUYVBRQ3J0VEl5ZWhPNnFldU1PNW9OMm0r?=
 =?utf-8?B?RXJqdVpGVkVKMHpMRFZjaG5JWkRLS0dKU3hsZ1RSdjdwaTZsVVQwK0pUT0JB?=
 =?utf-8?B?WFFuTGtaRFBHWGRMb1V3TTkvOW5jVmNWYjlFUzFhR0FVVWp2SUxpL1V1TTYv?=
 =?utf-8?B?Z2hIRFZRMFhGQllvN2RRN0VwNkZObkNMWm5MbU5uNkxPeHhtSlJIVU5wU1o3?=
 =?utf-8?B?dGY5WE10RnlXdTFvZHVFTlkzWlF6NUE5UkQ1Wm56d3JFNWkvQ0Y5Y1JPS2My?=
 =?utf-8?B?UmV3SzFIL1AvaFIzZ2ZRSUwwYkpJbHI1SHdtWTJXSVVhZ0ZEdUJnM0VtK212?=
 =?utf-8?B?M3BGZGRsNFdkeGJFSEpUWmNNOE1BcDZzZXdrQndrUW9vaWlzYmtiMDlBa04z?=
 =?utf-8?B?RDkwaytEQm8vYVhYeHZvRW1nc1plUlB0QnlkSVMwQzduMUhldHl4dGZCWG1I?=
 =?utf-8?B?WGpnd0haNS9CdXlZakFoMC8vNmM2dHdkZFlJc294WHFNZk8xUWp3VXNrZTRt?=
 =?utf-8?B?TUdUNCt1ekVuUnJNc2VybHVoOFpIb1VmNk45M3pDOG04Tlc2aitEMUlYQ21i?=
 =?utf-8?B?bGV0UHRWMFpUZG9xd2hoYnl5NHIrY0xUUDlqcy9lOTFXbTRaR1IyU2VuWjlW?=
 =?utf-8?B?dXBaaDhqTHp0SFpveU9JSkY2WkVOeW45UlBZY0krL0x5Z29PS1pIbm9EZWNv?=
 =?utf-8?B?dnc4RjJBdms0UElzazVsclBmQVl4VElKanJBbTlBUzVidlBrb2FSWm1QM1Uz?=
 =?utf-8?B?ZEsyVkxlNnphbVV4bzdOa2R1T0E5Z2xqVDhZTDVoT3NXbkg2eFVMV1pPOG0z?=
 =?utf-8?B?ZGxaUlQvV0lSakI1bVo3NFhCN2RXSVJETDZOM3FXUmtjSnhvNzFlRVpqbGpi?=
 =?utf-8?B?SzFDcDB1VFpDTHFQRFkzK292U3grRGJRMi9EcmV3ZjNrZ0RlOXlwcEZaSVA0?=
 =?utf-8?Q?jsASzscBXuEoPmevt4?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 900eb1a1-8d88-45bd-172b-08df5523a41e
X-MS-Exchange-CrossTenant-AuthSource: DM6PR12MB4283.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 12:06:07.7597
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UwwgpOoDsPWCuaxkl+Re8Rr6HqbeFqt+n9hHDIpTJqyvDPTTTx87jxZwXh51LLqT3mY0UML7pgzavYJevk7vBQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4063



On 08/12/2026 09:52, Yuansheng Yang wrote:
>
> efx_remove_channels() frees efx->xdp_tx_queues without clearing it to
> NULL, while efx->xdp_tx_queue_count remains num_possible_cpus() and is
> never cleared.
> 
> On EF100, ef100_net_stop() calls efx_remove_channels() on every
> interface down. After a single up/down cycle, any subsequent
> ETHTOOL_GSTATS query (ethtool -S, which does not require CAP_NET_ADMIN)
> enters efx_ethtool_get_stats(), observes efx->xdp_tx_queue_count as
> non-zero and efx->xdp_tx_queues as non-NULL, and dereferences the freed
> efx->xdp_tx_queues[xdp]->tx_packets pointers, causing a slab
> use-after-free.
> 
> In addition, although a subsequent ef100_net_open() normally
> reallocates and overwrites efx->xdp_tx_queues in efx_set_channels()
> (after hitting EFX_WARN_ON_PARANOID(efx->xdp_tx_queues) when enabled),
> if ef100_net_open() fails before reaching efx_set_channels() (in
> efx_check_disabled() or efx_probe_interrupts()), it jumps to fail ->
> ef100_net_stop() -> efx_remove_channels() and frees efx->xdp_tx_queues a
> second time. The same dangling pointer is also left behind when
> efx_probe_channels() fails in ef100_net_open(), since it calls
> efx_remove_channels() before returning directly.
> 
> Clear efx->xdp_tx_queues to NULL after kfree(efx->xdp_tx_queues) in
> efx_remove_channels().
> 
> Fixes: 965b549f3c20 ("sfc_ef100: implement ndo_open/close and EVQ probing")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
> ---
> Compile-tested drivers/net/ethernet/sfc/efx_channels.o with W=1 on
> x86_64 (0 errors, 0 warnings). Verified on v7.4-rc5 in an x86_64 KASAN
> QEMU guest using a small out-of-tree test harness module (as QEMU does
> not emulate EF100 hardware) invoking efx_set_channels(),
> efx_remove_channels(), efx_ethtool_get_stats(), and a second
> efx_remove_channels(): before this fix, KASAN reports
> slab-use-after-free in efx_ethtool_get_stats() and double-free on the
> second efx_remove_channels(); after this fix, 10/10 iterations complete
> with 0 KASAN, BUG, or WARNING diagnostics.
> 
> Note: drivers/net/ethernet/sfc/siena/efx_channels.c has the same
> kfree(efx->xdp_tx_queues) without setting NULL in
> efx_siena_remove_channels(), but siena does not tear down channels in
> ndo_stop (only on probe failure before netdev registration or PCI
> remove/reset), so it is left untouched here.
> 
>  drivers/net/ethernet/sfc/efx_channels.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/net/ethernet/sfc/efx_channels.c b/drivers/net/ethernet/sfc/efx_channels.c
> index f4dc3f3f4..1a933c970 100644
> --- a/drivers/net/ethernet/sfc/efx_channels.c
> +++ b/drivers/net/ethernet/sfc/efx_channels.c
> @@ -760,6 +760,7 @@ void efx_remove_channels(struct efx_nic *efx)
>                 efx_remove_channel(channel);
> 
>         kfree(efx->xdp_tx_queues);
> +       efx->xdp_tx_queues = NULL;
>  }
> 
>  static int efx_set_xdp_tx_queue(struct efx_nic *efx, int xdp_queue_number,
> --
> 2.43.0

Reviewed-by: Alex Austin <alex.austin@amd.com>

