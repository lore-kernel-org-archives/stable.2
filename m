Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797467984;
	b=QEu2k/NAOYz46IBYBzR8zEF4kKGBxmnECiaLLmjo2Qlvt3wghFwakuaz+hESaeZHZlL+
	 O7pna7yS9M0J1aXqOIe9PGM6tgRu/6Bc9H19+xDkeLRqq0KWSrGR/Y7L/rUBF8ApQj6iG
	 wq2w9o4jb7dD0CtJy7YUic0ccDhwcFn1qL5Kvi3vLWFRgXmzlaReSGRBwUcCAKIVmQtRU
	 DguvC8gtn5wksawPJUU71XPsmfqZsBq+XyPO12KobQ9grLzAVYuuEggLKuZTUaEYhcprY
	 dWKu6Tpj728FtkapQCXzzf4ngxbRfZQ3IKpuSl8z19i2WZciHO9Dkrtb1GMWhMvxWkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467984;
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
	bh=nvOCzwlB1GaDs3QkNX513Gw/sarq4hKFwc/uCUH09lI=;
	b=IF3Zq4nuiHpjezDCURO2mnWzWWqXaDwq15/ahVPO9OJjQNxxSQ1eANlOjch7cqlsiqMV
	 sOV4TnLXAvxQFNF6Vs5NRYGqlPPke4isXzq3YRnCvU5YkIUnOFc69JYP5ElnW4LSzOFUy
	 LzAHw1wGUQtxp++0V1Uwz9ub/4c3zu5fEieMaz/X+y1M6ceQ3w5Yno6cXQzaPKNF8oA3V
	 a6ZLdAShsz7HhIqykLXzv5hZMvdS3afUlSXMCsBx+zB7PRXDTjDA8QdZJs+A5iGx6VLkV
	 eM6UcxDwv6u/9Cv4uQZWIkwT0ZO/UyNownUaAr6iQ9ZxxEWkuylNp1w48zAY63P4iRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kXH6fkO4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.39
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011039.outbound.protection.outlook.com [40.93.194.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA98E606A31D;
	Thu, 17 Dec 2026 00:39:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA98E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kXH6fkO4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dVK//Lby3uCHO4sbGp7LnM0FNmY2JHXyxJh4kNV9tTJthMcfgUpVPzuajq02b/MJ+9NCrUg+vmi5sET8VkAakhaXEs4YjYJyKoN6Lw7gqQK+ZQN5sse7mlFkF+mThK6Iop+nuQAYHO3GQBQHe6+A+v1m/3xH8q44Xhjub6bKqNDc+Tk+tbGDsnquwzIKDumQIXJOjRCJs4zbB7vhC2vmsJtY5nkK+zVbBFZ9pscJnnrDnicVKoxYI+dQc5W0FXKNyi8ph9gjOzmbDMBh9CsYGngSdoRkSVxLG7l6gF9plHhTEIx6GPVXsTf9pmpOa8bdm6om/oMepS9aqKdXzoxdVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nvOCzwlB1GaDs3QkNX513Gw/sarq4hKFwc/uCUH09lI=;
 b=SxSpjesRCUjF2d8ajghE5LOhvEPYQPKjPHtNARrvktkEIN1AhL4/PA1SeoMUusqmidjuGFpj1Dn0aPxGsNtBJ7oRPiCvJC0alwkb014TODYtkogob+Y8ZvlnB5HVmeEfJAxzK7PvP/b8OjWCJuSzUct035taqi/JA6xaLODG0jpJHywJF4iXeFBdSxdE5/v5ul/fX1nlcF9CyZ47qaTD81lbklj8LJq6pHu5w9J7mYoO8GkUEHIjG7hG7QQKCMaE6lazI+z0c5kj+Fd5llyI8TJPhSTdQyhtYMm9PF4EmplOdyEgAtX3FNOvmLSkYCFCrD07U36TI/jLdBY5RgzTwg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nvOCzwlB1GaDs3QkNX513Gw/sarq4hKFwc/uCUH09lI=;
 b=kXH6fkO47AnRZKH7pnFC2/zbotQIeesoP6D1eBo66Y+VjXQlE++pLQywP+lyijvzG2XP0i9csq4KrRl+MapnKPi+vKHbCSMlUS3sH3YEkJpjvh2HcwtyxhAv9876MZoTEG7W/C7TjB7jJ0UAr2+M+yBpryq9RLorZHHR1tYWtWw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from IA1PR12MB292992.namprd12.prod.outlook.com
 (2603:10b6:208:5a1::21) by PH7PR12MB6934.namprd12.prod.outlook.com
 (2603:10b6:510:1b8::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Thu, 17 Dec
 2026 00:39:39 +0000
Received: from IA1PR12MB292992.namprd12.prod.outlook.com
 ([fe80::4b88:460d:65c0:def1]) by IA1PR12MB292992.namprd12.prod.outlook.com
 ([fe80::4b88:460d:65c0:def1%6]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 00:39:39 +0000
Message-ID: <3373579d-4cc2-4189-ad9e-f97adae09012@amd.com>
Date: Wed, 16 Dec 2026 16:39:36 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v3 0/4] ionic: fix register reads racing the BAR unmap
 on PCI reset
To: "Nikhil P. Rao" <nikhil.rao@amd.com>,
 Brett Creeley <brett.creeley@amd.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Eric Joyner <eric.joyner@amd.com>,
 Abhijit Gangurde <abhijit.gangurde@amd.com>,
 Allen Hubbe <allen.hubbe@amd.com>, stable@vger.kernel.org
References: <20261214-b4-pr60-v3-0-2dacf1c4d348@amd.com>
Content-Language: en-US
From: "Rao, Nikhil" <nikhirao@amd.com>
In-Reply-To: <20261214-b4-pr60-v3-0-2dacf1c4d348@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BYAPR06CA0029.namprd06.prod.outlook.com
 (2603:10b6:a03:14b::27) To IA1PR12MB292992.namprd12.prod.outlook.com
 (2603:10b6:208:5a1::21)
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
X-MS-TrafficTypeDiagnostic: IA1PR12MB292992:EE_|PH7PR12MB6934:EE_
X-MS-Office365-Filtering-Correlation-Id: 93d255bc-dd24-4f9b-ecc1-08df5bd63b9f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|261028144727099003|261021135927099003|261022105027099003|261026140227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	hyh6Pqe4WdrCiIYtuO9h+tiPHKp+BbYBGRUHOb4nZqQk3QXITyBPYmWtEU9nls+kEUJVqRifouOVH37Y0zPxhHz1YEdxw9Gf51dlcZ98y6MwikcerEsvLfgn3xJaplHjKQ7NJD4DO5nOb2QHxFhgAGK58mWnXuBspKX9Bs2Rbpji2xDRYdmddAB0RlbDICigGx/z1FEVh/edMD62pqK3mYVglIU+Krzk5moQ3mWKbA/fzefyVPizIBcWQUGGSqddOAli/jDax2lwgTQqTVs9SgH45phfNZZl91ICbnOTTmynEIa0jWaHSgrqqBxphQtOkXZsLhmPz+iMWXXHXONnFnIPoxMBJTJr+to5ZLg3H9zvtFt4pY62Djbo6X8p4mEBwdhD/0kYzstudvG1CexrComujZ44ICOv15eEKb0hnsitR8VVcodddCLgMpBEawUXfe+hqd4sYbSHzdWVX7Tt1czazCqSMrL/9OzbW/7w1Lovtyr+aCt3Ijx9I1l8VigXKsG5E2q6KwtX7gwAS5jLslJCSj6z+GR4cIlXH/E3ZpQ0aggKNf2gOrq+WiLMjwGlachnOR2WUdZ+JO716hBVT3IHpxUlLJ4OWNEEqr7Gzr6kfp6DCWcS0x2p/VanC2LY7mPWpwnw2SIRrzhygy5L5dSC3H7SI2yEmupL9NUCGuI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR12MB292992.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261028144727099003)(261021135927099003)(261022105027099003)(261026140227099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Z1loSG9vZlBtVFNFd2twUklFM25OVHZjcE51VDVGMEFTWXNEdno4NnRkeFBN?=
 =?utf-8?B?QmpVb2xET1lROGhLdFltNnFNNVJoOEp0QS9JUDh0SDhaRy9JekQzcU1jakZS?=
 =?utf-8?B?WFgxR0lMY3Bubko4cHpkcCtKd29HVUF0ZGlHTW9vR0c0a2paMTJWeXBrdVY0?=
 =?utf-8?B?WmpwNGNZbHMwK0ZLbU13VXBIcjZFQ241THhOcW5MS2dOMnZNTmthdS91d20z?=
 =?utf-8?B?ZE5zdEMwRThJVWczUzdqLytBS1BkRlBtRGVNdUM3Z0t6R21wMHZHUkpvZUsr?=
 =?utf-8?B?ZFZHeVE3eS9WVjdEanBES3ZGeHlZdSswaWNHR3VtL3VqMnpkcE1IRFdSbVZx?=
 =?utf-8?B?R3BWcG1oS2pnTldFaUZiaDhCUEVnN0JLZEphOXBvUUhpVklTTThzandla2Ir?=
 =?utf-8?B?TTVOeU00eGtYOTkxaXpoWWpWcHJTKzRIejVNMXc0WG9WSlFTQ3FpMTZKUHBE?=
 =?utf-8?B?ZzZnTlhpWUZDQ3p6QVdRNFdnVU9ubkhWNDJ3d25LcTVDbmxZOExUSmxRMFI1?=
 =?utf-8?B?a2FJZXdCc2sxeEpqTy9rQ0s0TTB6dDJxSm9ITElSTVp2b2NPSk1YdFI3UE1N?=
 =?utf-8?B?Q0dlY01sbTE2bmZ3Sk1RaGtDcGtqakFOeHdMSXhLODhWS1pZc05sY2VoblF1?=
 =?utf-8?B?YXNqVHlCL3J4Q0FhSVlIYy9hUytncDB6dGlCL1B0V3NteEdvdDNPYjZWNnI4?=
 =?utf-8?B?WHRHUW1jQmlxQk4wN2ZHVmpHVVhTTWM0WXAraFhpTDN4QUVPVCtwNHRwOTV4?=
 =?utf-8?B?T1V5V0oxREd0c3d6NU9YWVVUQW5BSm1QVVBjNEFwNS8xNEN0R1FINWhXRndW?=
 =?utf-8?B?TUJ2TkEzQUY3a3BabGpRN1lkR3JLV29QNzM4RUpwYWRya28wTXNJV1FPaTFG?=
 =?utf-8?B?azhWZ212U2grRlVFNDhmZkxJNVJ3MFprVFNOZmR3dW5ScUdQWTdvVW5OSEVj?=
 =?utf-8?B?bWFJR0p6elJ5MTdRajhMTHVsQ2N3L0pSeThSOGhEV1BSMnUwMFpOSHNaQzJQ?=
 =?utf-8?B?ZE1jMmd0dXNhcUJFNFdtN1dlazRCcFNPalpicmZFUVhZeWwwY3hYWjNnaml1?=
 =?utf-8?B?ellCcEVGR3dlenZMQW1KREhJNlNESXpja2pFQWtGQUUwOFRndE5QNnErT0JE?=
 =?utf-8?B?UUJEMjlSVmVqMzY0OWlvQ2pUU1IvdUNHSnZHVEZzcFNyOTZjN2RuSEp0Z20w?=
 =?utf-8?B?cmh0WTBmOWYxYUZPamQxUVVmU2xFSnpJVnVPRDI2eGFFRFplRlpOYWgwa2c0?=
 =?utf-8?B?bzRHd2diQTllMm5vZFdYQ1VudXpPem1tbEcrM0VaYU1oMHZNeXlMVmtiTzZE?=
 =?utf-8?B?WkVlaW9KelRBZFVTRENPd2N1cWg0RG5zUzNvYTA5NHMxZnhoeTFVRUpRVUtK?=
 =?utf-8?B?SVJsWjhJRTZKblY3QmxVSUdxajV1akFHMzlsVW5zNjc3NmxpaGk0K3FuVnZC?=
 =?utf-8?B?RWVYMk9KeU9kZkl3b1R0U0tNb3RieGhpQktrekpnaVlMWEFXTmh6dWs0cFRS?=
 =?utf-8?B?TlRjcGdlNGhBZnkzVjVVSHZ0c255N3g5VzN3RlV6QTNmQURnL2ZWaXE0TUdy?=
 =?utf-8?B?Mi9yMm81bjRBcTVSa1pGbVorNEhNWXVlUEVGSkYyekpWeS9uanBmZ3B0eG9E?=
 =?utf-8?B?V2FWUEtzTy9UYXVCZUlPN1loMCtBWDAwQkJqbUwrV1VjRmhrQVo0TXRQaW5N?=
 =?utf-8?B?eVVKaXZZK2RQYnQ2aGhPTXh4bXowRkpUWTcvUjdQL0RGQ2k3MzFOZ2xERStp?=
 =?utf-8?B?YXgramNJU1VndWNlNjd3cTc2eTdBdVpkMmVOTERuYm1FZFNUVlAwZmJaSWF5?=
 =?utf-8?B?VldwbzlLcUNSRVY1d3Q1YmlGYjhHOVFSWWsybi9CN2NuV0lUUDI2Q1MwQWI3?=
 =?utf-8?B?ckh1ZEhmZVRaTEpHL2tzclVwTUo0MHpXYzl0VFR6dlFyek51M1kvaXA1L2xq?=
 =?utf-8?B?R05EZlR3ZG1BcUpUOVRaazZiWXF4djRzcmQ2cG84WStkYjR3N3VQaWNCVHpJ?=
 =?utf-8?B?YWNjbjBaVEkrdGlOQXRVL2Y1RUlDYUhlMHlqbUYzUlhFQXBWcmViVm4rWkJ2?=
 =?utf-8?B?OExHVXJEcU53cmxuclB6b2lHc2ZjL2Nrd3piZ1ZLWlY2cEw1TktIUFNUU0Z5?=
 =?utf-8?B?U040dGs3VUU2ZXNXYUZUSkNYYUJNVEh1WkhZSnQwR3hrK01rdTk3aTJDOGFa?=
 =?utf-8?B?RE1JWnpPVEdSVVZrUDhyb3Q4Q0hGMnN5elM5dHhVWEdtU1hTSm1xcEdHdklx?=
 =?utf-8?B?OWU3cThpZDRRaUFybmFtcUFDYzhRY2orbEpUVWZuRHVQemxmTFkrRXlNcFEr?=
 =?utf-8?B?ekFUbXExSkUzc013S3MwVDRiVFI1RHdGRUc1YnllclZIMXlOU1ppUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 93d255bc-dd24-4f9b-ecc1-08df5bd63b9f
X-MS-Exchange-CrossTenant-AuthSource: IA1PR12MB292992.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 00:39:39.3096
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nPK/y+oMGboqw/xMAQTL1wsjDwRdSFO1Bugrsc6sPMxqyKhe+ge7IQlFfn7+ujvsIeUsW1FZOb6ZLE6nxqvdTQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6934


On 12/14/2026 11:49 AM, Nikhil P. Rao wrote> Patch 1 clears and sets the 
device command registers under
> dev_cmd_lock and takes the lock in the two readers that did not.

Patch 1 conflicts with 243b74542587 ("ionic: make the command timeout 
per device") in net-next, in ionic_vf_start().

The resolution keeps net-next's timeout and adds the unlock from this 
series:

         ionic_dev_cmd_wait(ionic, ionic->cmd_timeout);
         mutex_unlock(&ionic->dev_cmd_lock);


Thanks,
Nikhil
