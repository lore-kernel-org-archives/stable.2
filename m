Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796357901;
	b=VoA2bSa0jkc4HkV5rXHcwuWRe7QtzsZrjxHSMg5VGShd9oRaetSlkqEZ8N58BdFjoxXb
	 /sjlrX7W7JTsXGJKPgvethOh9Nj6X7A08fSOsoTXJwpAzRpmNN3bMTAqOxcDW/fWqKYVQ
	 Qk+rCu7VXArjmJEkQPKxnIg+7NzExuFXLHVWywXdpeeNnoBPKhQX6u9rn8vLtVVp7Uk2T
	 vpBM4dRrSV1oHHfA6xayVYPXNGZPkWYAZO6neomllfUaU7ZMcTxHzGhQkrfWNAd3HLe8U
	 /q+mpXR9mP4elapdeBZjk37yQtkyf8hAYMC0elyCeVecKTgCezGqODRQ7tHTBnPe7Ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796357901;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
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
	bh=LwgJDDLf3Bq5CvmDL3PW1fh8CVkb4Sx/ShHGMlp6/qs=;
	b=yjSNagKQOsxKlSG5ihmGdsib8JjEwCoelJJtA0vVpZkHp6VYuHV267tsMH8k2MP/4DXl
	 dR/XQrFFQiefp0HXp6AQC5tOQ2FGFlpUBeb/tM9p4LlAFopDa0QiYYQOieCV/PDGDDmDS
	 Lw9MxuR621DpIRNFKXv8NynJdCuWczbhjONvIi5HmQDRIm0HDbP+trUmrWmO9yARVHfp6
	 JCy+zgGa3FSEKerHRglh/sgCPVyCSrE+BzFx2WX9SfD8OZybbmk87sbS9EbrnbHh56Ng5
	 7yFwiorlFBfDXSA3HGVoG6Ko3in/RI+1GI6XgzlIQVuMZAi+YEbw2Mf2y+cdoZnCLHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="OVZVk/ok";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.15
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010015.outbound.protection.outlook.com [52.101.46.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A96606A698;
	Fri,  4 Dec 2026 04:18:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06A96606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OVZVk/ok
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AKK0oacRKZVfckUJR3XmJHyJ+a6zOZQam6voLXVCPTvxJ0XEtnt5KSB55G5vd5IAv3jyfdREQfV+rCflTAM+rvcrGFFXshYQvGIsTaaW6UNZPo5wuX9ivTSgpJ/dLgU+3SGHiNtLG8pbEm9+09oagI2zbPU7e8YWvCKtW6p3cJmwn7z3YV/gwgoscLFu/4boWBltOagcvZuIYw4bwvziS4zRHBuuKfKsLoUN1yZu8gempBC1s4bW+aWyIvFBCIc/PBPCzvZUseilx9Eq3doecalD0ik81xefE+Rz82w8U0pXMZt0XPR4EE771OK1J/0AGumcfQrMoXqYQBop+FCGpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LwgJDDLf3Bq5CvmDL3PW1fh8CVkb4Sx/ShHGMlp6/qs=;
 b=v7afOAX9oi+/nDCj+I6tj7rjvwtnOj0grhnlnaDch6jgJARvcmKviHA/9dz1JZbHGcBRlQeewKayn1GvYotY7pRrxFq7RZVTzr+RJynArgupehZw0wP/RmQBLWtRMe18pPGh+/3/3tbB987Gu1RGqcVLZ4EliLgCnt8wJXhEay+xKU90CHXoP61ODgSndm2bW0UV5qyRxzs8Uz5rp1T2ySs4e1URPdziIyvcBaS2UdmPoMS09z2LmH3t0SXdWbxI5JoeMMq7sTB4jLwpM3vMnhvkHRO2FJcG9ajY3dfnE76ZeTq+Uae/thEwzd22KfLFJL69bzF4y/GTxnN2x5RQWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LwgJDDLf3Bq5CvmDL3PW1fh8CVkb4Sx/ShHGMlp6/qs=;
 b=OVZVk/okWTKbrRjCy18JsDsv+N19f2ih2o2u/inqw3+xKWKcMKWvRuXlZCnziTfO2rU78PSQh5DsH7HHvjIuGJM6mYFC6rz1fBpZlI/LBd7xZFkZyj63idNzYo6s33GWeyUyCPuqHF4u8YEf0GaPzrB84T8re3Y+QfNgbI1ZcdgVDLeGKtW+BbRbPo0K4Z6B5TMsvGnMtCmVd26dtXeAS2/GT7wih3th3I/P46TEqiHl2wrw0XiB4h9zNBvJiy1adSOkLLLKi8a27MGHSQshXF2DK9eutXfI/QatT1CfrhvCmRZp7I4ooJbfHcFuVr3JUYK856I8/CZeF0TV1j4JYQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SJ5PPF0AEDE5C3D.namprd12.prod.outlook.com (2603:10b6:a0f:fc02::989) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 04:18:14 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 04:18:14 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Thu, 03 Dec 2026 23:17:49 -0500
Subject: [PATCH v2 1/9] mm/migrate: do not clear device private entry in
 set_pmd_migration_entry()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-anon_vma_uaf_fix-v2-1-3d4c746e8839@nvidia.com>
References: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
In-Reply-To: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
To: David Hildenbrand <david@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Kyle Zeng <kylebot@openai.com>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Zi Yan <ziy@nvidia.com>, stable@vger.kernel.org, 
 Balbir Singh <balbirs@nvidia.com>, Alistair Popple <apopple@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: YQBP288CA0007.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:c01:6a::11) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SJ5PPF0AEDE5C3D:EE_
X-MS-Office365-Filtering-Correlation-Id: ac93a955-70b2-43ea-b286-08df51bd9d3c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|22082099003|18002099003|921020|261026140227099003|261021135927099003|56012099006|10067099003|261028144727099003|261009223027099003|11063799006|261021123027099003|261102123227099003|261022105027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	AdR7Q7EWnlQB3WfxNIt48tB6Ncx74RjSDv7CApEvHjnY0JxL8qehAhmguE5MHHVuGHmhHbXPfv0hLeNpmAcPDqAlFX0JVibvzktJ/UdX/AtkPdkU4hKDT8oUKUndDSFZt2lknorjUzc/b5ZtwYLEnfDsPvdKxOtevsL0sZHhsUcNiyAiyNi72l7uikwX0PS0nKnBw4NQbBeRNXdwPcGO3wJzmDe/RdUSlMg0aEq64NhdbMxgugnFWuuxykPOoEe01OpIU6/2vazCG94nbvRopI1/jOSoJD1B+DeTpnyjPjyW+KKo45SxCGASE+y662ckP5DhCSnAiOSqQFf1Xx0rfc2vGyd+vAQOpLqyO+jC/IIdrtVnq7uKe+nTfB+YbamtWHDAyuPX7CeeG1WoMNY84uGxyqQ3/ES0UDLljh17lQziCcLr3dgr5ZZeL7LfFzr6YwJGNKRGRSfLVPETxmUYuinWC/BC8x5SbmVU9sq8sNQNkQSp0Zp3q/03bNsoG4BXzRfcBprf1kiLYiMd0tnaXA7bC7KpeuNyXmCObeG3qe4I3Wcun/urir6cUWaN9xE2pUoBmGP8bXMCU62C2vxOnzmjlNL+EZcFkHrQUCo/8TvYi7HHkKbEe4VZL3p1oTUUhz5Y0c+Se5zqnTAQKDoY6gMu25FUx0aHV6IhrNIkV2Z6CIz++5pzqAmyLqU/LBvWO5FyWzLCi8m0bYpAYpa9JA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(22082099003)(18002099003)(921020)(261026140227099003)(261021135927099003)(56012099006)(10067099003)(261028144727099003)(261009223027099003)(11063799006)(261021123027099003)(261102123227099003)(261022105027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QVQrYWFRTS9GUWRuZkkzVjJrS2dOb0c4MTBQT0I0cDhWclhBV3NlcllIZ2ls?=
 =?utf-8?B?dkYramNBenM2dFJLc29xWDBWNmVEVytndkxqbHgxb1VjbGVFMGhtclNJcEVJ?=
 =?utf-8?B?MmtaUEtUZ3dJVkdTaEZyZTZROVRISWJOd096VVFkNmhhOW9rOXk2enZ1RHRm?=
 =?utf-8?B?bXhraVNSWlUxQzZnUWlRMXJNQjBvUlN1R1krV3IwMFFYR0hUK0JLZjhqbHZx?=
 =?utf-8?B?eG5saUZQZlRIZ3dPRFZPZWR5UVZsYndTWWhRclZlcVoyVEt1di9Nem9BQnQ1?=
 =?utf-8?B?Zy91TFhXenIvM014OFFGUTRGRUN1WTRmdmVOYURSS29mUnkvK1UrL0V5bnFT?=
 =?utf-8?B?QllMdjV2U0IzUDZTc0VydUxhejdYbndvaWIvd2JrZnk2OXNxUEhrYmxYTHA1?=
 =?utf-8?B?Q1hsc2FuYzFlN1hhSlBhTC9KVjJlOU00UERVUGhuQ29zL1lxQlc0ZGlrczVD?=
 =?utf-8?B?M0EzUEdWWHd0YjFWdE9KMEVCc0d3S1dmcEdsNnBjS3JmRlUvV2lZSVJHVEdv?=
 =?utf-8?B?eWdNUnpyMTJDbTNweXBycVVtajVPK1pIZ29neTBDUkc0a3p0NmZ2Q0t6T3Ja?=
 =?utf-8?B?aUhjMlpJZjl5Vk5wZWcwMzZBaFIzRHc1RXR0OWhaVkxWZVlRaVJ5T2hsUFFy?=
 =?utf-8?B?enZhblVyZEdyUDBkRnNFWjlMdGZNanZodkdWNndRMjI3SW1BVS9wRDVLYVRY?=
 =?utf-8?B?QmM4N1plVkRwRU5zRnZUOFg3MFZtVER1cjgycGRSM0FqVzFmU2szbCt5c0xY?=
 =?utf-8?B?OUcvakg3YmdERWxHMFlTa0RrdEpKaUVOYjNYNmJlSU4yWTByMUNhMUZZdUxP?=
 =?utf-8?B?SjhuVFhnR0NvZG00ZktTdC8xU0grQWJpOXYxZmljRWxQcmt1c1NhK2lRWllG?=
 =?utf-8?B?YWMrNWlCRE1EVkxTTkZRMFo5NDlOck1UWTJhWW54cGN4ZEYreE9pb1FEalVS?=
 =?utf-8?B?dUtQb0c1Q3dWMU5seVc0ZW4rYlYwL1B1VWFwREh4T042eFhBTTFSeWE5R0g1?=
 =?utf-8?B?K0t1SGhSSStCVnkxNGQ0dk5JU0FJUG5JOHFuOFpna3lGeFptREZ3bCtUUW83?=
 =?utf-8?B?M09JZEd1WWtHL2xETy9TcjR0eUtiNnQxY2h1Q3FEamg5dHFQVTZLQk0ybGRJ?=
 =?utf-8?B?a2MwSmZnTFlVZExSekJTbXNjWnZqa1RRVW9RTnNBSXR2M1J4bHpCODJpTkhp?=
 =?utf-8?B?Mk9GeG9tNGZROEIzWWZndUphNW83WS9wN295OEY5elhqSDc5cHE0VG43YUVS?=
 =?utf-8?B?N0E5Y1d1VmZ0Sjd0S1ptMkxCQVMxbFhHc0thNWNweFV2ZzBRRlJmcnNQTUlY?=
 =?utf-8?B?SzZ2OHBaSjluS0pQeEpjcUtxcVRveFp6ZzdxejVKSlhTTWh1aGpSaHFZKy9L?=
 =?utf-8?B?QUV2RGdyaERDeGxxT21MZklQSkg5NTErUjV5cDdmNXpuMWQ3d2NmT2dUd0dG?=
 =?utf-8?B?cTVrTDlSNmlpRG5reDFmL2ZwWlVIa2RpZXNIMytVQnVhSERMbDFXb2FvRWRq?=
 =?utf-8?B?ZkppVXlmeWpHOW5JZllzTkdlL04xekVpcGsvRXFZOTBNNXR4aEdIUkIwRzR0?=
 =?utf-8?B?cHcvQkpXQ1RLR1V1bWExNG5rUHZBaWRjNVBESnR3bG5Gaks1U0pJVjVJODBq?=
 =?utf-8?B?RFNwV253c2NvWUlESGlWT3VMQ0hKV2Q3VU1xQ3B2azNOQ1FxQXV4ZEcvM2xl?=
 =?utf-8?B?VXFaMFVPaGg1N05TQWZGZkdSSGZZUEozSTZuVnJHT0hod1JRaWkwWm5WRmph?=
 =?utf-8?B?cFVtVlkrRU1ueStBTjJjL1hTQnRXY1pVbGVXUWNNQWVCelV3UVpMbkp1NEVB?=
 =?utf-8?B?bi9FaTZuc2RGY2RZTXFWYVhRNEYyRGtjUlMxdCtVdVFsSlhSUWl2d3NQN3o1?=
 =?utf-8?B?bnZPcHhjQllvUis1bytWY2syaUtZdEQyWWhLYm83dEpvLzBGZzNRNkxmTDMw?=
 =?utf-8?B?RDltd2QzNWYvcmtNVkxXbWZPSkNkNGpETE1TOURQTUNnc2VISmRCZm9iaW1y?=
 =?utf-8?B?YXM3QlpSQVV6Yk9ycE5BRC9rUTJOdEJ0NGRyVDdqTlV5Z3Y2NlU0NWRGWnBx?=
 =?utf-8?B?RW9pQmdCRjMxWnRpNlh0YmRYaFVzUTVFeEdxTVdjV2dXQk5RRlVZcFFwYmVl?=
 =?utf-8?B?RE56MGJZSmlHcDNQMkRjSEZybmdVMm12cjhTdmVReEM3RUhDQVBaREVzcUZO?=
 =?utf-8?B?NWR0QzhYTTdXR2dkUFlFR3VkSG1HU3NGUWVGb0hUUDF4WTliOVBVQjFSZ2FJ?=
 =?utf-8?B?RTIzOEZMcFpYQzFVY1M1T2RwbHdkUWk0ZGg0c3VDWGxuN05SaGlmcFZKdVJN?=
 =?utf-8?Q?36PeETBvJfo3pIA5hU?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ac93a955-70b2-43ea-b286-08df51bd9d3c
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:18:14.0391
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CJWNds3upVlhVSwBWJFSjSV4WOS4y3Esu5sSxdZkDTeQeBr0dzO0zSv4mab1JlKS
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF0AEDE5C3D

A device private entry is never followed by GUP-fast, so there is no need
to clear the entry to avoid it. Furthermore, clearing the entry creates a
none PMD and a concurrent zap skips it. set_pmd_migration_entry() might not
hold a VMA lock nor a mmap lock. As a result:

1. When racing with munmap(), a "bad pmd" can appear, deposited page table
   can be lost, and RSS stats can be off.
2. When racing with mremap(), the PMD is not moved, so the new address
   faults and sees zeros instead of the original data.

Fix it by not clearing device private entry.

Fixes: 65edfda6f3f2e ("mm/rmap: extend rmap and migration support device-private entries")
Cc: stable@vger.kernel.org
Signed-off-by: Zi Yan <ziy@nvidia.com>
To: David Hildenbrand <david@kernel.org>
To: Zi Yan <ziy@nvidia.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Nico Pache <nico.pache@linux.dev>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Dev Jain <dev.jain@arm.com>
Cc: Barry Song <baohua@kernel.org>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Usama Arif <usama.arif@linux.dev>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Balbir Singh <balbirs@nvidia.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org
---
 mm/huge_memory.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 6305b4e2a6b68..91f3c7e7a044a 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -5223,7 +5223,12 @@ int set_pmd_migration_entry(struct page_vma_mapped_walk *pvmw,
 	} else {
 		softleaf_t old_entry;
 
-		pmdval = pmdp_huge_get_and_clear(vma->vm_mm, address, pvmw->pmd);
+		/*
+		 * The device private entry stays as is since GUP-fast
+		 * never follows it and folio_try_share_anon_rmap_pmd()
+		 * below never fails for it.
+		 */
+		pmdval = pmdp_get(pvmw->pmd);
 		old_entry = softleaf_from_pmd(pmdval);
 
 		writable = softleaf_is_device_private_write(old_entry);

-- 
2.53.0

