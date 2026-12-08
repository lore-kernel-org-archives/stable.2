Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796720974;
	b=lZKyxKap7Zq284c5skwqkFnYk/keIy28h+yQkGbLJqI1jAn2PzHbfPhzbxz9DWEQW2hR
	 jxmxUH5dpsob9znvORwI4XfSYQ8SZlhYmLVD83T/WpaDSlXZ/iNRHSE3rrOcM6Ye7O3t2
	 AnAjZTByxpEgr+WRAzbrWbeWmtUzY3KVBDBXU4/f9ZhrRrPl4yOrowAksyXV6SShJEZlo
	 CsH1unXPWlHYMKklQN5zDPWm5vR5WLhPaHcrjL8pd9IaXyPzS7g6DHF8LunObxFRf+7wv
	 WM2KI16aCCUUrck01BfMPI4krOsj8QhYfoIM8HyNoo/q5kfFijoFPz92izvp9v6dMAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720974;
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
	bh=E2Q07+RcN92u+b5+1xr+988cZ6DN5sO8mz6xsxGreoQ=;
	b=gIIr+jS4R0EFREoI0yDClOK9BIrxnarebACzPXV4Yn/WQIwJeCfWL0KDGri7692cBl9D
	 3A1pYMB0uUrMndPYzQ5e39NwuzAP/cn/5LkxFENRD5YGMI7a26rh208Wom6wDBia1k2I5
	 x3FO7nIkYzHs8x0wt+uTkR0bqP/o8qn7fJ07ZlA/N/KYqyhSPt8gOoQUx0rtNHAWr+vue
	 46nrRGc7qT0flTJU/YidUSQ7nd0cDG5xk2/ZOOCHEhnWwd7nHJLRQR6dLeM4rbs4c9IZn
	 y388S0Rdl2/4GdOiDvXaggpNTaPlxDbyxt4Kv+O4xRUToFAtc1KEhTx1FO8anN8evJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bPD0F978;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.34
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010034.outbound.protection.outlook.com [52.101.201.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF685606A330;
	Tue,  8 Dec 2026 09:09:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF685606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bPD0F978
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R5J2MeOt1Qm7DEKoMHw9FaeicQDpreDGGKUuWrfzTYX/Na6sAEmZLrgw0y6XgZCocJO1jeA6ReuVboxps0yum5YLZSd8j3+EK4YUs9TvJfjNyWbFwvB0tXhRIildwbpQV3fJPp8AdPwlrKHNS4SJ82OTUgXDr4pNldx5W9ZQkgY/n0HDX7ogTimVIce81wQJYg7fCzU/I83x6JDE7lY01chnOKaWahg/TbTUqo0Y4f5Jp1LYMHiXb9tmTt3qdNXljbZyrAVcOLLfE47v9Yjy1GsEdCIiO6ZQG8o4HyKaNsvuJxhGstQKnoNzwYJPO0p/VDFk/wyIH15DXEW4mls6GQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E2Q07+RcN92u+b5+1xr+988cZ6DN5sO8mz6xsxGreoQ=;
 b=iUdaImPHZuGpwqVHTDnDUTONRalwO4lvZyLvyZs5yVEl7OhP4C/Q5rN5YgBKcgfPSJGj5/HrCK9xO2tuVGFg3BZhUvhbt28A114ZqggFXNWEB+FMRTAvZyxkoRf+x6ENpdewKCAltcrytdiwGRZaUe7FFx7oqXuAh7L5bb9Z5ruw2rB2hS9/QfcgTTh2DDHEmipeh5hq0SqhQttgOw6FSAP0c9ioTMVoUoXwmoY+pebo/lZt8wKkixsIkMYyEB7JTNlqE+4SyzM2cZhADbdjDHP+X7T1QJgzwnaTFOeOFvhrlp7KXoDuPGeLlQ+9wrn2e0elBlAwaOOwBd6IHmgWWQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E2Q07+RcN92u+b5+1xr+988cZ6DN5sO8mz6xsxGreoQ=;
 b=bPD0F978B9yr8e2DCGA113NQsCewGfUru7KLAIECruh3Hoz7yQOKcAaKUkZsA4tIONQNDfxSSIn9UX+oQnp+bFsFfBAXGRXroWe1Qz4X9J0UYs/VjqPizIJY04gZL2z9yIYf12yXduMKnrox1JWo7SKpjWdTvC6DPz7MWUaxFPALOB7rusn1TjYUL3BC6xlmTUqi6fJlXH4ztVkwQ25idiJP9UHcV6qIZDRnShmVzIt0CYKY7dqQlJL1GvY5Qotfb0uMpMrmcSuqlu9SOxp9dyX2g6XNQ4GZglxtbu4pn4zw6MFn0QQM7E0oydRYxOuTdxz+T/khNJBq3sV8jypD3Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CH3PR12MB9730.namprd12.prod.outlook.com (2603:10b6:610:253::9)
 by DS7PR12MB8275.namprd12.prod.outlook.com (2603:10b6:8:ec::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 09:09:27 +0000
Received: from CH3PR12MB9730.namprd12.prod.outlook.com
 ([fe80::843d:c1f0:b2ed:4128]) by CH3PR12MB9730.namprd12.prod.outlook.com
 ([fe80::843d:c1f0:b2ed:4128%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 09:09:26 +0000
Message-ID: <8e256644-22b3-4fbb-bdc5-62cccd23bc64@nvidia.com>
Date: Tue, 8 Dec 2026 20:09:16 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 01/10] mm/migrate: do not clear device private entry in
 set_pmd_migration_entry()
To: Zi Yan <ziy@nvidia.com>, David Hildenbrand <david@kernel.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Kyle Zeng <kylebot@openai.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Alistair Popple <apopple@nvidia.com>
References: <20261207-anon_vma_uaf_fix-v3-0-1f2bc85c5583@nvidia.com>
 <20261207-anon_vma_uaf_fix-v3-1-1f2bc85c5583@nvidia.com>
Content-Language: en-US
From: Balbir Singh <balbirs@nvidia.com>
In-Reply-To: <20261207-anon_vma_uaf_fix-v3-1-1f2bc85c5583@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MEWP282CA0023.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:220:1e2::11) To CH3PR12MB9730.namprd12.prod.outlook.com
 (2603:10b6:610:253::9)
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
X-MS-TrafficTypeDiagnostic: CH3PR12MB9730:EE_|DS7PR12MB8275:EE_
X-MS-Office365-Filtering-Correlation-Id: c0e56997-d57f-4482-aa24-08df550af571
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|7416014|1800799024|18002099003|22082099003|921020|10067099003|261021135927099003|261021123027099003|261021121427099003|261022105027099003|261026140227099003|261009223027099003|261028144727099003|261102123227099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	HkPbqNC5s1MNgD2CZ6nFS8StBzXr9QGDB6PaW4gUmbBFcr8jAnM5oRFrQnX2Hj3Dc1WH0xZz6DkwWaELTMlW5PCUo2mByWjALf9FYCrdCO87ttEgCr/mMPPzqzMnHgRKZprPQAazJQ1vliUCZZ3n/4k55dCFFGIBxlXUHns4OLs3svenm1rPpE98PvEfLIOVroZEhWmUSJf39gUzEIdCId1a1eiNQSIs4wsqnjLoKKnAzpPpFUSW79QHbvJDw9Clg2yqL+LhzbIr5isHznC2by/z0ogMWA93ZVDIoZ8SA02PW7ZDBGsqHnwzWww8XwUlYflyj1fktmX5OL6RFFetRycTxVRd/AJK6f1gJcDEvlUBTCw72OEef8T3eLAi+aJ+MBkdqVEBUN/0WBZVvmBrJbejOrOuECwhJDZ6f/ntx5R56NUU6QDZ9TNlbXlVQmgTY6THYMy9zArxVh+7oUdWPgNQMjjGeY1ahvAJj9sau5rLvYQm7YRykCgx+skxWlUEMv4ukCCCY/1znjxFE5Wf2gaEvWJm3NVzsH3iPKnPiaA4LQbtSjDKfWuzOBL9KFheUUdyHe9X7LkHBKZmHeCZ3xG1+B+yC180oW2Ipm3j/1WdEd6SqgSr0Q/uwqfk1oqYTBAiqUrtGF6G5wjaWFVqWZexKTTPZ3Jye+qL/Xw8Ptxt0v6VTX2Hykhht8itSAgpeeUzQPF/W5KO5d75AsvCZg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR12MB9730.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(18002099003)(22082099003)(921020)(10067099003)(261021135927099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026140227099003)(261009223027099003)(261028144727099003)(261102123227099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?M0c0ZmFQNEpFN1RKU25uS1VzanZzcjRLczVCVDZoVHBGYk5QR25VSkVhUzFs?=
 =?utf-8?B?R3VPMnBTUENwV1RzOVFoc242ajYvNzZKYUtHeVdHQjB1bWsveWxWMzMyMW1D?=
 =?utf-8?B?YVplMzBDenZ0ZFY3Z3VnY1pUNzlORm96U0R3dnk1NXZ5SExMN2dYYnFxcHNE?=
 =?utf-8?B?SjVORU5xQklmcVl6cFdHbVR6QUF4dHMrVVlZZ0tFdHlvUFNRSGNzeEtNaERF?=
 =?utf-8?B?YUFzMlIrMWJkZFZrMVJhRGpMNHFiRTFGR1lQNk96MlNxc3VmMTA2Zk9vU2Vp?=
 =?utf-8?B?Z2dkVG8xcXZXckhuMnUrZnhRcGZMRzVXZVp1RjZwVy81eWo5ejdEUTJMMkQ4?=
 =?utf-8?B?RkRnZkR2aWlERDFHdUl4NUZldC8zQ24rUWRicnVkUEszQlVxQk5QWWEraWRr?=
 =?utf-8?B?ditiWFIxVkFjbDJwRDVkUG4rM0RialAyeUVGRi9xRDVwNTY1b0dQdjNNbG5G?=
 =?utf-8?B?SEVlbFEzVFE0NEpsVkhiR2JwaUpHZzNNNzJRbXEwK1BJV2tycnA0Q05abkgr?=
 =?utf-8?B?MFN2MFpFTXdTSnkxV1krMXZpcXBJVFZRZnZSTnphcTBzNFRVTmpxalR4bEJj?=
 =?utf-8?B?bFJkQ2cvVUFEQ2NKUDRHNng2L2ludi94bm5yV2xVRmNKYWl0bDVvVWppcGZG?=
 =?utf-8?B?TVgwSGRTdWc3WVVjWVVNSmsxYjJlQnhXTDYrRlpIZjYvOXkybHFuSTFZL0h0?=
 =?utf-8?B?dnVUQzgzNFFObGxHb2NTSytJMEJ2VWM2Rm8rUGxIK1pCOXlMbVZodk1iblda?=
 =?utf-8?B?V0FHa0djM1hmRkpES3RZMy9MMGVrSzlQZUJKUDRiUzNlZmk4WGtXbHVZQ0ZE?=
 =?utf-8?B?a1o5cllMeG1iTjhpQVJ4dDBBYXkzOFRXZWR0RVpEaHlyR3hSbi9GU0JBdkda?=
 =?utf-8?B?RVV6MFFJMngyRnk5WGl2QmdqK1V4ejJZTFpWREp6TklKQllzU1F4eVR0Ui9a?=
 =?utf-8?B?WGk5Y1d5cXZkck1ReVFoYXdldjN3anBQcGpPby84QVovcTFDd2ZSa05mR24v?=
 =?utf-8?B?WDMvV3EvWUtmTHpibGwxdW9HQTYrT1BQYW51MU9VSFRRK0tCMTZzajkzWDc4?=
 =?utf-8?B?OXVhSTNXRkVVa1hLUGtxZHFGVVc4WVZZY0VMRnNEOTFYcEVMRjBvaFhpZ0Nk?=
 =?utf-8?B?c0haMTlPK1dNRGpNeDQ2bzZrWjRRc3FuQWhVeVU0TVRUM09GNUFYSy9YOStl?=
 =?utf-8?B?anhaM0dJL01mdmY4bU9zWDkweWxVSjdOUWI2T3Q5M2FDbjNmd1F4QWxKUjlV?=
 =?utf-8?B?RnU2ZU1ZZkgvT0VtekZZTkFrRHBNMzJyTXlMcWRnZUMzZDVVZWdLU1FoU045?=
 =?utf-8?B?Mm16VFdIdnZWOUFaS3YwMlgvZVJMNVNyNHFyVS9KM081OUhFTXBaM1FSYmFq?=
 =?utf-8?B?L2dWbGwzb3BLWUZxYUFFUHA5cnc1eVUxNEw2QjJKRU5IbzlKT0pRWWZhbThK?=
 =?utf-8?B?NzVwMEFpeUJMUE9nakhVT3ljeVdpUnFFNnp5eDlzZmlRSExPRGNxR0djNERa?=
 =?utf-8?B?MURxQXhIQWVXNEVBR0ZrSmlYL3krdlU1ODdjV29kM1l2L2hJdmxRczYyUnZ4?=
 =?utf-8?B?TU1pWEc5SVBvYnJjc3ZOTFV4WmR0OE1pbmtFS1F5Skw4RllGZTFuM1Y5THRN?=
 =?utf-8?B?TkQ0WUFJWU0yRzJmTHVLb2dCdWk1bTRWL2pYc0VNNnQwZmdRYzloTi9RSjdv?=
 =?utf-8?B?MnFsem1uOFR3VWE0V0Q4OHRLcTBGQm5nK3VwM2xtMm5kSW5KbWc5cG85SzFa?=
 =?utf-8?B?MFRJVm1UTk9rR1NWNjJNcUJsTkhnWU5CQXVPVXlqa2RudnJjREZSRXZkQkpa?=
 =?utf-8?B?WWdlc3dxTFd3UTBkNXhqWUI3NzNYTmF1QlNKbndYOW9JTmhvMElnZEQwbW92?=
 =?utf-8?B?aEQ4SGZ5bzVSR2pqbFp5RkhHazZ2d0FJblJ6SFo4R0I1QURyY1JMUEVnY3Zu?=
 =?utf-8?B?TnB2QUZMWVY1VVNXMXpIZXNWNXN4c0hDQ1FVUWt6ajdrSXdnK0NsdGRwWEE2?=
 =?utf-8?B?K2NnODBpMCsrN1pFZjNyeHk3VU05TnE4QVdHaHBSMnZHcnlmeVNRenhXOXJD?=
 =?utf-8?B?UWNhWGN5ZWJsSlNmZk9KaTViSGdlUzJIdGRCbkFxTlFkR25KTFh4cDRra0Ro?=
 =?utf-8?B?YW1hN0dnZ0UwS3M0L2tDaGl2V1J3VCt2eWFUVnR3K2syaHdCYU1RYmF1cWJu?=
 =?utf-8?B?OVNqeHJCRWthOHYxMzRsMVJxTjQrM0R4RmF6aGhIdWVlak12NFRydUxCdU5N?=
 =?utf-8?B?aGtjTjhmNlA4bHRmeVFqSWxyWlVvRkZ4Wm9WdXdIVExKNEptV3BDS1hvK0VJ?=
 =?utf-8?B?QXNrbE0xSkw1Nit4RjVTdU9hbi9JQ2Z4OHVrREcvUjVlMTkyMnJqdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c0e56997-d57f-4482-aa24-08df550af571
X-MS-Exchange-CrossTenant-AuthSource: CH3PR12MB9730.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:09:26.8712
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /mnQBWdN7jueu+kC/TmHMWRKQLlIICWsFjN8mQb6xUIhjAD4PsExUsmJRbxrAa4wLzby4GSALRSOjsUDknjLaA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB8275

On 12/8/26 8:38 AM, Zi Yan wrote:
> A device private entry is never followed by GUP-fast, so there is no need
> to clear the entry to avoid it. Furthermore, clearing the entry creates a
> none PMD and a concurrent zap or mremap skips it. set_pmd_migration_entry()
> might not hold a VMA lock nor a mmap lock. As a result:
> 
> 1. When racing with munmap(), a "bad pmd" can appear, deposited page table
>    can be lost, and RSS stats can be off.
> 2. When racing with mremap(), the PMD is not moved, so the new address
>    faults and sees zeros instead of the original data.
> 
> Fix it by not clearing device private entry.
> 
> Fixes: 65edfda6f3f2e ("mm/rmap: extend rmap and migration support device-private entries")
> Cc: stable@vger.kernel.org
> To: David Hildenbrand <david@kernel.org>
> To: Zi Yan <ziy@nvidia.com>
> To: Andrew Morton <akpm@linux-foundation.org>
> Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
> Cc: "Liam R. Howlett" <liam@infradead.org>
> Cc: Nico Pache <nico.pache@linux.dev>
> Cc: Ryan Roberts <ryan.roberts@arm.com>
> Cc: Dev Jain <dev.jain@arm.com>
> Cc: Barry Song <baohua@kernel.org>
> Cc: Lance Yang <lance.yang@linux.dev>
> Cc: Usama Arif <usama.arif@linux.dev>
> Cc: Kiryl Shutsemau <kas@kernel.org>
> Cc: Balbir Singh <balbirs@nvidia.com>
> Cc: Alistair Popple <apopple@nvidia.com>
> Cc: linux-mm@kvack.org
> Cc: linux-kernel@vger.kernel.org
> Reviewed-by: Lance Yang <lance.yang@linux.dev>
> Signed-off-by: Zi Yan <ziy@nvidia.com>
> ---
>  mm/huge_memory.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index 6305b4e2a6b68..91f3c7e7a044a 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -5223,7 +5223,12 @@ int set_pmd_migration_entry(struct page_vma_mapped_walk *pvmw,
>  	} else {
>  		softleaf_t old_entry;
>  
> -		pmdval = pmdp_huge_get_and_clear(vma->vm_mm, address, pvmw->pmd);
> +		/*
> +		 * The device private entry stays as is since GUP-fast
> +		 * never follows it and folio_try_share_anon_rmap_pmd()
> +		 * below never fails for it.
> +		 */
> +		pmdval = pmdp_get(pvmw->pmd);
>  		old_entry = softleaf_from_pmd(pmdval);
>  
>  		writable = softleaf_is_device_private_write(old_entry);
> 


Acked-by: Balbir SIngh <balbirs@nvidia.com>
