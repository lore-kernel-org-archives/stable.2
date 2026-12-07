Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796674283;
	b=yuoYG1uMA6e26zkodFGvhdeokN6OrgCnWY/iLg6ssCC0EYR2gIuy+rKJjU7Z5a2SUYd2
	 OFuD/MJGi6qofNQRDmwrMO/pkKF91pkAEOvss3sd9pOEJhvPm2L9qYAuZfDj/0FV0O6wu
	 eQOm19eRxRrbvqpTzCsJ5g/KDv9dvsbw0UvljI24vBnoXS6QZ5twHdPqUbw8OZoDshX29
	 cEFkN4+UZpjkTw7wSM2TNUzJDg/Ol2uRFYOG2do1j8la5UlNliq++ci6RWR2y0AuqMe3m
	 Bzjd3kTd4RTWhTkZxdq0d8vf2hEcJL2BtO8IrO+ZNpPhFJhA0BfuqxaPLR03i9MjV2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674283;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:X-Mailer:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-MS-Reactions:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=MuKezms1PWxPROp/PmYHnkPArO+3Bxg6sLBZzsA92p8=;
	b=HfE6QmVRN4v/UX7oo3gsPbQMC3ZrOE08pD7x2nP/eLtg7c1+re+d/fIDrVGIMsRHcRCI
	 4Oa5bjVBXp6BhSIJlltE/kIIVMZRv/5wVaV2j7P+UgoNFxvV2lUipb+cQFtQlLIu/Gz99
	 jl70gaTdVoQwzvs6WxanPltQoBlYvbPqac6x+VovpW0r0FlQdu2ishw900TBC1rrJlr8/
	 UrbZZ3o+34C3UBzT6uQxRK7MtNVoM1pbOB+Te5BkDs6bu+HHsCO2DjULOJEhiqIMm8+OD
	 saNz+CyqfbywhtjvXC5tOHmH6vez5p/WFRU+ls1d/s8IoDgV1hdENvuQj0KQvGVpBFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=p8BErmiz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.65
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010065.outbound.protection.outlook.com [40.93.198.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39938606A685;
	Mon,  7 Dec 2026 20:11:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39938606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=p8BErmiz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Niqq4VK7C6aC1T2iRbfch+RKe0taTQofqKpNgFCgVslHsk8CBnwfZDWyEmNrAfbK+7YGx4bahi3T3bXpDqudaJtKqMVrRqDbtDgc96RXwMpR0kt8Z1JdLLG7iwJH7on6nRjU6JUlbfDfHp3ZtB8KA0VOLfi8rrOBs/r/U2e9F9kbpMCAQA3FM3I5FnulsGJltdSNbrBUAR8stfOBSIUmzZ47UHh9lit2k62AnijDo2gM/RUv8+hji7Ay4/bkOmv/Pukoh0YvpotjvyWM5qMu8kyVSZ/qFpt2e7OLrUroZpOb5g5OML3EmveK+RID0FENuXjuBx4djtavLUEsvddc5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MuKezms1PWxPROp/PmYHnkPArO+3Bxg6sLBZzsA92p8=;
 b=lAwQhSzwV/+KveJvnr0T/ErRQ5pe/ZYAiPQKgF1OKepPsMLQcC5EVVKeBJsJK0D84iT6QHhLe0PxME4q7AnYNTGeW/tehiy62z24WkFC+QRZ+AP/AeRXGkAS8WVb6psZtrZ9x/a/rm+H/lIkbUMomCY0Haps91yuN7lHkQL5eGW1BHxYjNwsgUBfffE17fkMrmrqv3S130clYSGWTIgBN/c98ClM2WL3io7le3zir6bPgd9vddeMN2vMlMFS9Im/0STr7xkf9Sd6ZnmEbN4y6SyixGWAcdRwVownmzS4Ufw3/JGCNZYnqORd3RUW0AUwGU4Nz4V45CZiJcrwCpRINA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MuKezms1PWxPROp/PmYHnkPArO+3Bxg6sLBZzsA92p8=;
 b=p8BErmizly6ba0jEGMHB51wPu8EQMnIiSkzaA/5bYktx7Jv0zT/8OinPZBhlY1qR7EzlJG5uyozebHLp3SaLzBWRyAqOCi0Se1DRtnqprsAwjYZgPbJJrxx3KVi/q6q1qwf+xMMoCSnplnwESTtmNwg6kRWO0olb7X62OJGaiqI0dGncWTqJsOslVmfn+G2PpI3FvM8k/kXTmZutqO12PY1OqV+SSPBG8XktLUZ79LhXNBCOJwT/fbUMdV8fjY+lmGLBVjpb65aK+BArRHUlEDFLqYICgzzsu80yjAyY4iVuwnjYCjE94fC2tpscjVpWCMvDyH7Pil+vIKI/P5gV3Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by CYYPR12MB8656.namprd12.prod.outlook.com (2603:10b6:930:c3::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 20:11:04 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 20:11:04 +0000
From: Zi Yan <ziy@nvidia.com>
To: Lance Yang <lance.yang@linux.dev>
Cc: david@kernel.org, baolin.wang@linux.alibaba.com, liam@infradead.org,
 nico.pache@linux.dev, ryan.roberts@arm.com, dev.jain@arm.com,
 baohua@kernel.org, usama.arif@linux.dev, kas@kernel.org, ljs@kernel.org,
 riel@surriel.com, vbabka@kernel.org, harry@kernel.org, jannh@google.com,
 kylebot@openai.com, akpm@linux-foundation.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, balbirs@nvidia.com,
 apopple@nvidia.com
Subject: Re: [PATCH v2 1/9] mm/migrate: do not clear device private entry in
 set_pmd_migration_entry()
Date: Mon, 07 Dec 2026 15:11:01 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <8A856865-FED1-46A5-9F78-2D81BCE23975@nvidia.com>
In-Reply-To: <20261205040642.59485-1-lance.yang@linux.dev>
References: <20261203-anon_vma_uaf_fix-v2-1-3d4c746e8839@nvidia.com>
 <20261205040642.59485-1-lance.yang@linux.dev>
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: MN2PR16CA0055.namprd16.prod.outlook.com
 (2603:10b6:208:234::24) To IA0PR12MB8374.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|CYYPR12MB8656:EE_
X-MS-Office365-Filtering-Correlation-Id: 842707f1-2d11-4a14-cd39-08df549e381f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|23010399003|366016|11063799006|4143699003|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261021135927099003|261021123027099003|261022105027099003|261021121427099003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	CY7z3rhL3K84RvDJsYfTyhWlVxgi43wEQeB59rV/RnqPrgLfhSzPKDejyuQ23kO+9Fs9n8ivrYqs4HJzhWkOwgsHYl+3MXs4DGMfdOEoF22QUrpkzAvWM1DYudxP+6c7xr45dkBrz5DAWqzx+cH0g3eEO/Dtc7ZOxfxOaUo3I3dO9fLE9cnCJwiTWCBDny3lngSlAmBEQMs0KjoxukZgikAlx37mrsMfDyCvjhIP7xRn1D4gA8p4vgdLY0271Gc/n1uYCvgqUXhMvmMxxdqCnGxFBQt+ppqr7OMRB7vaZHPFghgwuL1YhCUyqBHWdB5vBcVbt7O51/pt7MUAnQoKtMC86jklXfbMTSEY2Idx/rjt3vp2dFzkbw0R8mUxcZsWWlQHOARcPkY6oCAmm3xJmnmIzMseVvAuWYmyFS5aucVIlNbXCq7CrEoLGOwBePt4xm665Pi3c3O55oZeLMMIf/0MFLYiYi0jSDsh8vWzrtSDiKRsV8owQTAlk+luXBverixup7OrJ6jE0q3wFEausGw5sULAbp0XYTzcv16h/PzyWOrmo5S/EbD2f32SY1/xRoD0Em00bJ2UVkY9Udf2l3Ax6d5z7onFDOEK0YXIZtZuorvTclXr9cuk9m18pFs230tzqA5MrKQTqBO1t879Yta4U803+P9wumK3St9Dthk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261021135927099003)(261021123027099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?oYbBGHoHb9Lgf5/ufVF6aC9WQY0w+vAEwoIKyWz8wBBxy0Ky57sYnVXwVlyk?=
 =?us-ascii?Q?99vvxuwDv4Jc/Jj3z9OulDvGrXrZGB8lOIX0+5T+Siz+fuJY0r4zjPZiTT/t?=
 =?us-ascii?Q?J87FxeHFwZ9OMht7IRuhUAjqEXd60HVPbEHOy51JgEN/Gzw17sph/GTnJ87r?=
 =?us-ascii?Q?pUDU5LyMlAPdHxCpr5zoXuz28PpvOumV2jyMo6kRnz1bvP9Mk/93h+lQaYhF?=
 =?us-ascii?Q?5fKxtNtUU6mqiYDxgoSufHyWS13QzzFoF55O9NlsN/cS/qabup+4O0PALVW3?=
 =?us-ascii?Q?Hq0aJhHdtO7hMiUe3dJ35yb36BpgNgCsx5ajqTKKdmiYE3RmowkCU147pfjm?=
 =?us-ascii?Q?BZsrfQYz02oME8YmAzn+GylRKwkL0G9hKgWucFvSQ/CvIlJArmnEUq/X0Gbc?=
 =?us-ascii?Q?M6ReUJDGo0k41uF6NUeQ3A1AaWc6gw9aU7WyRC+fesiTeWc0464HjA41BGpa?=
 =?us-ascii?Q?F+8fNqvU76BvOdcm3XTUYma8lK9L5j7pN5UGc8bqycAC1zr3CnTrkos8EH6s?=
 =?us-ascii?Q?h1wLjtBsOiTal62wMrBNX3dD2HqbZGoakyaEGnIy53XOTg1dCG0nruuyBh/Y?=
 =?us-ascii?Q?qxnd+GDEhkAOSdUBKpdS3myN6VPgPkFXG/MlOvEE0MhcUSvPYlu0RaMkOoJt?=
 =?us-ascii?Q?ME1sd8CugyW0D6Csc9uwxb2OJeULjqz8H548XjYcC8n0m2aMbgtePKo6b4Tr?=
 =?us-ascii?Q?WDYpVaFBhwgk0oaKb8LpRN9ZTKvFvtfb/ZWHCE+11Xm4B7mfJAaaDE9Cyhcm?=
 =?us-ascii?Q?g9bxueOcM/zVcojBcIsKyWEOMOpyJE5EYRCz2wP4Cev8JHKFdZ1/E2HMy8rC?=
 =?us-ascii?Q?fE7uQvy2KHhps4ED4/fyWPcBczwbMtDOxeYMf7rr5p0X5tHX2zYpHDCL1xwE?=
 =?us-ascii?Q?aZxd+hDJL+3was93bmyO5GoP6z7cGyJ9Jair8I9hFJkEF6+hb3t8TdDdwiN9?=
 =?us-ascii?Q?GmuzO+p0cmclRG/8I3DTEtjiYGgH3aX1/T04U4cAXAHIAjaaoLRfbZu/9mxi?=
 =?us-ascii?Q?OVBk747MtVunqODiAGDdpY7L/pAbPNYyOKY8THbgF+hUIaUuo41rICABDVdb?=
 =?us-ascii?Q?Uz6JmWN9SJdCBJASZlji+b3tE7LKyrjBY/1YBvxfsFYGWcsGnLBXvX93V/xJ?=
 =?us-ascii?Q?SUPhUtLJuxKoTOQ9w5zjWhd6hpvvtzAunlG8hnz78ZV1Y+zsrsOlEZ90+1Xy?=
 =?us-ascii?Q?0rh7kBC6w8u7OQwTbMq2U41iOHtK6LmkuEKMhwXctSOjtL/EChzYFo694loP?=
 =?us-ascii?Q?aoAIDhDTdv0qA3wafT8SHsvgyCE8xrGqEQWxvQG/CvfeFuZtJ2fhRRDY34Ry?=
 =?us-ascii?Q?V026sk2Cf2/HOER04A3Jb31IZ520gRULgDhGeyOmauF6qzVyMaK58oiw3Nsy?=
 =?us-ascii?Q?Su4EH9BGkgKEYk0AjEccQZyTa36wHTRhK+usNWkOdbkN9pPW6q9gJ33CXEQy?=
 =?us-ascii?Q?ES7EvjNtRUfUnDm9XqrYzjVa174F/U3ynyHQZce2OHMf2lWQV62Vf631mPfe?=
 =?us-ascii?Q?44HKR6zeukhodk0lRep4IGXNhuiE/Wt4eO+gAYX+QP77SPUoBsMoyU+hfh7D?=
 =?us-ascii?Q?aFnmXyQKP5rzn2/umhivkNyfDyq/bpoAiAqqfWiJ6Udtn5vkfSQC/E0kzrhw?=
 =?us-ascii?Q?/astl+TVDus1O0XeYt0yknIcGG8AGskyl2QEyUgHZZgwI4dQzKGxX5fUl+a0?=
 =?us-ascii?Q?7emLI/QDWTDmZg8OyJ0jf/3tZLZRQjdpprhUjFTclLZccPhYhgd0YhrWxabW?=
 =?us-ascii?Q?btnDjbpevA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 842707f1-2d11-4a14-cd39-08df549e381f
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 20:11:03.4003
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GSQrf6b467WPo2F4dLs8puYtmrV6YPyGKsN41s2MezwGHHHG+8sy2ImZQMbBHudn
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR12MB8656

On 4 Dec 2026, at 23:06, Lance Yang wrote:

> On Thu, Dec 03, 2026 at 11:17:49PM -0500, Zi Yan wrote:
>> A device private entry is never followed by GUP-fast, so there is no n=
eed
>> to clear the entry to avoid it. Furthermore, clearing the entry create=
s a
>> none PMD and a concurrent zap skips it. set_pmd_migration_entry() migh=
t not
>
> Nit: maybe "a concurrent zap or mremap" here :)

Will use it.

>
>> hold a VMA lock nor a mmap lock. As a result:
>>
>> 1. When racing with munmap(), a "bad pmd" can appear, deposited page t=
able
>>   can be lost, and RSS stats can be off.
>> 2. When racing with mremap(), the PMD is not moved, so the new address=

>>   faults and sees zeros instead of the original data.
>>
>> Fix it by not clearing device private entry.
>
> Right. Going straight to the migration entry without that none PMD in
> between:
>
> before: device-private PMD -> none PMD -> migration PMD
> after:  device-private PMD -------------> migration PMD
>
> And, took a quick look at GUP-fast and folio_try_share_anon_rmap_pmd()
> too, and neither cares about keeping the entry around :D
>
>> Fixes: 65edfda6f3f2e ("mm/rmap: extend rmap and migration support devi=
ce-private entries")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Zi Yan <ziy@nvidia.com>
>> To: David Hildenbrand <david@kernel.org>
>> To: Zi Yan <ziy@nvidia.com>
>> To: Andrew Morton <akpm@linux-foundation.org>
>> Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
>> Cc: "Liam R. Howlett" <liam@infradead.org>
>> Cc: Nico Pache <nico.pache@linux.dev>
>> Cc: Ryan Roberts <ryan.roberts@arm.com>
>> Cc: Dev Jain <dev.jain@arm.com>
>> Cc: Barry Song <baohua@kernel.org>
>> Cc: Lance Yang <lance.yang@linux.dev>
>> Cc: Usama Arif <usama.arif@linux.dev>
>> Cc: Kiryl Shutsemau <kas@kernel.org>
>> Cc: Balbir Singh <balbirs@nvidia.com>
>> Cc: Alistair Popple <apopple@nvidia.com>
>> Cc: linux-mm@kvack.org
>> Cc: linux-kernel@vger.kernel.org
>> ---
>> mm/huge_memory.c | 7 ++++++-
>> 1 file changed, 6 insertions(+), 1 deletion(-)
>>
>> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
>> index 6305b4e2a6b68..91f3c7e7a044a 100644
>> --- a/mm/huge_memory.c
>> +++ b/mm/huge_memory.c
>> @@ -5223,7 +5223,12 @@ int set_pmd_migration_entry(struct page_vma_map=
ped_walk *pvmw,
>> 	} else {
>> 		softleaf_t old_entry;
>>
>> -		pmdval =3D pmdp_huge_get_and_clear(vma->vm_mm, address, pvmw->pmd);=

>> +		/*
>> +		 * The device private entry stays as is since GUP-fast
>> +		 * never follows it and folio_try_share_anon_rmap_pmd()
>> +		 * below never fails for it.
>> +		 */
>> +		pmdval =3D pmdp_get(pvmw->pmd);
>
> LGTM!
>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>

Thanks.

Best Regards,
Yan, Zi
