Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797004134;
	b=Qj4bUVT2IL04pO02iQQ42l7YGYoJeRYgr7PMIcT0MLGGwawkZvBUoBXx/iQHHv8BTwCe
	 od4rbMDsdNUlRPEUgWZAb+gZ3gnpKj6+YtYciKxTooHYIqbFmYuapVOLWSLQBKKHIpt9Y
	 Raxgs7gfJzyjjngnmwn8GY4WPceRrexxGZbD3Xz2t8WzkibqigrbZT3Sn6g94/rwBwio9
	 SIKR/zSIkLKG8hcCHZYtnt55RW0Ami0k7dRZYk8qkHmV/J8Rd/3D9n6pnXFMUmc9qsE+h
	 CzxOdcRfItAgbQdSaDi8WEz4KNwCFC6PD54hWHsNlNvm9/uduhvMg36eV/riKSt/6AA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004134;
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
	bh=RUtbd9N/70aT4nNH7/a9IMjL5AhZw1ek2wyTm8wn0tA=;
	b=fjPIr1AZiumVMfkb6FPMr0A6hxoIXKYoPlY5/S39X3zZS73I4f2gdPgRkNoUmprArnFH
	 UnIQlWWS5ZAiXJSCIi3G8eoZAMnjODAxYY3KbCFkvnx5B5pJHflhbG3PKr+4jSLdcNqDJ
	 JQzI2ZQlG89yU2eT4yexLLtSg4FMVwyuqBo3qjCFNxPK7sN7DXgov68vVlBLxgHDjlne8
	 rh+Zyh1oQpilyM4vev+MdXXDP57nRbOU/Pcv7QzAjvy9H7EeHeXQ5Foh1IL+QfaGwWBQE
	 OHQeiQAXaAvqLoEiIORTMP00az7SzGLbosTgku2imdcQsmiPgVL/a1fAMMcZuB6PCaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hNZ7czfu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.57
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010057.outbound.protection.outlook.com [40.93.198.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04E60606A31A;
	Fri, 11 Dec 2026 15:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04E60606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hNZ7czfu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xGp4uQhuphK1fwh5GIp8wzuZYsl70XQDOdQDOUInwXw1gwi83ncK3pgY6L+fqfYhnVqRz5fEOgLwuI4SfG26Pz7K9WI7cIzdPiaVEKzEovgrQUr3Zlili9aTXjwp9AAvvSNJUTarnW7Jc/N+TxCWdMIWxyMl5jl9TlbdPHoct0+huTpibCs0D/a2tue2uce4I2/s9O7SNNPlx5Ee3zO82CW73W2K0hh4eOe0EkIv4FPVCY45rVyIj1eOgHzisfWn4p/WznTB65w0UnP5QFMKaXlZJQMaXYjitRkSy+dVuXDeaEHGoJuAFe7ngdlM6mgP8z/E4RzhjcH8ahr6ak0ePQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RUtbd9N/70aT4nNH7/a9IMjL5AhZw1ek2wyTm8wn0tA=;
 b=JeORWIRa3JeNBUwCy3OTclYNo3RZIbb35QIhzOSit1bfQPv18TqJoMwg0kxDy9zPjyv6GugWsr3FSlpH42eB+AGkWmb4jo4FTpbHRqlS5+jko7uwFS4EfSSxpJ5byrobuYpEZKt+blt8jOadfPXdsBWMakJ4q+IKHP9ZFUpbGyvVzKkos4mTspCcOpRFoJxVjF55get1Vri0Ff3+XUvRg7nufQPbMgY1QToLDCO3K5K1x5oAXxVldmtRw8ByR7j06/u0gyL2QKLwDfWqmZGZMPnds/gPHFAvDTsLj5SfYcS+OLjsgK8Fe1Fxp3+sjRveV8ayWpE0kZ2VjrHYRvfLnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RUtbd9N/70aT4nNH7/a9IMjL5AhZw1ek2wyTm8wn0tA=;
 b=hNZ7czfubPl+Tpcv/ijhToReuU3N4XHBhp0ixrEJhgozjTSx3WWw7Kcm2b2K2XdkaITUV0OLyjjuRw/iAqiKFtblRJD2xLoinVPyIaqLjhLUxPo/VWzGxF7WiActbzOXj1wg1/AxkPjOnVFxVvyUFdTvsjNvCrslBorh/sDxaNFp71i1PsBLdHC774AeCvtYzNzasQ0h7+x+Y7E5yeqWL7Uw2N+uj93rhAhLzNORITrjag9hsG1v4HY/3Gg0cyR13oHaXrn4q4fE/Ha2+1cAns9lIc9/ppHYbrmv8URhDe7JmM0RRP09YpgojNmlBTTUNns5urlzxKf9JmSEoKf89g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by PH7PR12MB5594.namprd12.prod.outlook.com (2603:10b6:510:134::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 15:48:43 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 15:48:43 +0000
From: Zi Yan <ziy@nvidia.com>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com,
 david@kernel.org, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org,
 mhocko@suse.com, mingo@redhat.com, peterz@infradead.org,
 juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com,
 rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
 vschneid@redhat.com, kprateek.nayak@amd.com, baolin.wang@linux.alibaba.com,
 nico.pache@linux.dev, ryan.roberts@arm.com, dev.jain@arm.com,
 baohua@kernel.org, lance.yang@linux.dev, usama.arif@linux.dev,
 kas@kernel.org, akpm@linux-foundation.org, joshua.hahnjy@gmail.com,
 rakie.kim@sk.com, ying.huang@linux.alibaba.com, matthew.brost@intel.com,
 byungchul@sk.com, apopple@nvidia.com, ljs@kernel.org, surenb@google.com,
 shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com,
 shy828301@gmail.com, hannes@cmpxchg.org, yu.c.chen@intel.com,
 yujie.liu@intel.com, raghavendra.kt@amd.com, stable@vger.kernel.org,
 Bharata B Rao <bharata@amd.com>
Subject: Re: [PATCH v6 2/8] mm: allow shared folios to be promoted to a fast
 tier
Date: Fri, 11 Dec 2026 10:48:39 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <9E809DAA-D3E6-492B-8A7F-BBCBCFD0FE19@nvidia.com>
In-Reply-To: <20261210022805.3519876-3-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
 <20261210022805.3519876-3-gourry@gourry.net>
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: BN0PR08CA0004.namprd08.prod.outlook.com
 (2603:10b6:408:142::22) To IA0PR12MB8374.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|PH7PR12MB5594:EE_
X-MS-Office365-Filtering-Correlation-Id: 573e7a6c-1057-4e7b-2ef2-08df579e3baa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|7416014|23010399003|1800799024|11063799006|4143699003|3023799007|22082099003|10067099003|261028144727099003|18002099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261021123027099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	UYm22r6tTpn0xPeqKoP+IgOa1+a24B2NKXuuEY8mqmHSO29d5DUBQMOyZgMxEIQyV9yKrKq/rVWsTpkjGmiRzP1UtA6qmnCbbjjRgLIWPMA8N9wDxsNtzkwblGYEnV87RTMXWwouP5t2FBxmwwXN+DcP8oVX3maJMHlxZP5ewvugTGRKKF3UtbdDh9PstRHKyWP91Uyg9EidPKxbE7FIQzYJhjxOknN1oPnvcIgq6A1PR3sdRj2bXjR9ddYl2JdgA4SYaXLZIx7fMT8XMT5kYQInm+mBpV15BNxLTYn+ax4psxtSz7D0UAmzJlKb7bQ5zShFh/jinBnj1xEjP9xJXkToHhG18jp8sMZPKv6c4fp86CATgNXZYNXYBN5HtwH6AhTOk8egpRXB9E+eLNJWSO78U1r9WzxtUsGQOHVOpPUipRJDS8oDHjTPKm3h0meNmn+bN3rzxdv265D1JE98IUa0LQGqDU6n+pH5vD26lUyzblV0I8u1Wzmi8+ftAsB9OfiCbAqas1NSbUoXYY5V14DPSSzEXk5Q8cx8waS5p4wv9HYyvNGIcYHzAu3hZ+fdmrClyUQAP1Y26UXVsSAMZfPJ4evM4jnpbYDdB9XzRGf9j9QmSh12R4gM/fEhI0hswNzIbZ0H+r+NEQKimZQBG4xfNm0tkx0npW9JBVVwxvQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(7416014)(23010399003)(1800799024)(11063799006)(4143699003)(3023799007)(22082099003)(10067099003)(261028144727099003)(18002099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?mUcn6mttCW9Oi8CqzLFXZfcN60O6j33DIWfiXgCfja0xxRktRrLtskDzy+oi?=
 =?us-ascii?Q?mL6Jpe5nSivnJ0v2Ds/0DSZYlZbZa3ihRsc5WhBjbocc5Q8U6fvqjqeIfS+D?=
 =?us-ascii?Q?/RC2rva0LX/egKnpYTxdKuuviEQIHb+8YSK9Y5pMdaWxAlHZ6hX0gaIVtU1S?=
 =?us-ascii?Q?Jn3CcRNb2tJo63jVXDRXyfzDm9RQy+hMR0KNQHyMO/TqgN8YVhIDXcAzEdf3?=
 =?us-ascii?Q?wKcVBPG3jFMYJfkM/oypg/ne1hiA4Qavs/mM1kAH6dF2GV4xanYH1sX2MQNW?=
 =?us-ascii?Q?If7IJpn7hlsMx7Bl+7AyCXg5j+it84PhHAJ0SsvCJxHPr0Dwv9NuyMcK3VSZ?=
 =?us-ascii?Q?oIhrFBMZBl3xkFMalyzbIzZsTewrgwqzmzmcheH2ArfyBlNn7lxAbBLXZRGU?=
 =?us-ascii?Q?6oBeIdXp3gYCFr+cQe1XvedUieuwA1Nei4QVexSELIpkdReuAaxb46iIBznh?=
 =?us-ascii?Q?5VzQXa0zkQ+9KNPZlJOQZNDMxThhuXxar2CEcM8RYhIQ3cWduq5Mqu9uq9TF?=
 =?us-ascii?Q?FWOArlOjjXZ1u3PUuIufCDvjpK+LyT+Xaaug7z6OYcwT7das3fG7J29z2XVQ?=
 =?us-ascii?Q?2sG57McdemPVB52OpmsLzMvbOZC4QbqTJEk7aZ6HZcXMqrvB2A5FAkIMztuD?=
 =?us-ascii?Q?pWvMbuNVMc4cxxROvJUetUzodJdEnuyA93hQyt7EcDGnm30MkyXTvb8ZPro6?=
 =?us-ascii?Q?xrdkqMjKr+GStXD+nG0IraX2raSq2VepNNLd5Pd7yAmNQMAwDNcuu42JkUNy?=
 =?us-ascii?Q?Fxr4FtLuwTMZer8keuNqNDHynFPz4LHVaD1I+R0qkpf3txHHcUbKMQ0R7+E5?=
 =?us-ascii?Q?dgrTQODK2FUtNwF7MDKnRYRt0nNturukwprNaeA4CTBkRIj7tT4QPDqL5l1b?=
 =?us-ascii?Q?d2w6uEqp0xca5LIFHep+iL+ODyCdITonzRxAxz6CS3v1y2cB92SiirpAY0WH?=
 =?us-ascii?Q?XkQG3+87QCxzVsinJkMDA9+VG7xgSDRgM5bggieS0/EbqiDdGhHZ9aI8NSUr?=
 =?us-ascii?Q?Dd9WqvADzEpqegpnePtR1BwSu07+Dfum9vTn1mzy1xSRnzHEROPHt1YpVBNj?=
 =?us-ascii?Q?8qH/RC+9yEOoOO7W5assoxRUr2FJJSsgxKb6Vafqf1wibj9lyU0z9i0ssCUc?=
 =?us-ascii?Q?g48mxUBUOZsX15y//XGRL88vN7mwB7J+5EbnOGCcvMqYxu8lZ4/L+ZL3fEdT?=
 =?us-ascii?Q?aENUdSq04rxF4/EJ22J2Nt200kXHF99wQdYtnD849SpoFXXEXrpkqNRhbXue?=
 =?us-ascii?Q?nOrI84+CafpKyVVIe1TCWcycXiYWMFWxbAwtC9KG1/8VGORs1A6cD7XgbMEL?=
 =?us-ascii?Q?UE+EdOiJFNKn6xS1Z82N0ALoHtBeqZcO6nccS0a3aqeuV9/K9r3MDBwAavaL?=
 =?us-ascii?Q?D8Mr0kNHzjZ3XAVPIus/YURnYQ2Zo+YxWh6no8OLBcyrL1qrGtjtLcXqnghq?=
 =?us-ascii?Q?oAtZNUyEm92ksoyWqqNyjUAVCme6YoCeKMvCy2rJiDrXZkOv6ylnWj7eqTAX?=
 =?us-ascii?Q?u9Zo/wheQazTXYfv/zd2J5UYNV3lHDPNDYmqTvrXlJ+HJhVWXN9nxZKnG3Mu?=
 =?us-ascii?Q?/pqqvn6dSKt4rE/9blDUzQCwjGBsgwKZT1pCov9Ho3FC9Vfs2TFi8Q7R60Tv?=
 =?us-ascii?Q?gYZrhoQALL9pGDRTkeumHc8xNWeBGrhcsLLYMaGKUEdmItGOy/clBoGYwBVV?=
 =?us-ascii?Q?hf+QVPkfL5LYkhvZ3YpoE3crLuJsQy4cBM9JFRl+nRrsi0SJ?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 573e7a6c-1057-4e7b-2ef2-08df579e3baa
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:48:43.0209
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dY/Zrc1i6CjCOnBB2+rTBVB0OUVaq937eEvGcFkrZ3oxuCUuD0V0nZaCe0DVL9mW
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5594

On 9 Dec 2026, at 21:27, Gregory Price (Meta) wrote:

> NUMA balancing rejects shared copy-on-write folios and executable
> file folios mapped by multiple processes to avoid east-west
> migration bouncing. These checks break promotion from slow memory.
>
> Allow such folios to participate when the folio being migrated is
> a low-tier folio and the destination is top-tier (south->north).
> This allows promotion, but prevents east-west or north->south
> migrations (north->south is handled by reclaim demotion).
>
> Keep the existing restrictions for ordinary placement and for
> migrations that are not slow-to-top-tier promotions.
>
> Rename folio_use_access_time() to folio_numab_promotable() so the name
> captures the combined memory-tiering and source-tier test. The helper
> retains its existing behavior.
>
> Fixes: c574bbe91703 ("NUMA balancing: optimize page placement for memor=
y tiering system")
> Cc: stable@vger.kernel.org
> Suggested-by: Zi Yan <ziy@nvidia.com>
> Link: https://lore.kernel.org/r/DLHS4KFPQ86I.1J4LN3352RI71@nvidia.com
> Acked-by: David Hildenbrand (Arm) <david@kernel.org>
> Reviewed-by: Bharata B Rao <bharata@amd.com>
> Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
> ---
>  include/linux/mm.h  |  5 +++--
>  kernel/sched/fair.c |  2 +-
>  mm/memory-tiers.c   |  9 ++++++---
>  mm/memory.c         |  2 +-
>  mm/mempolicy.c      | 11 ++++++++---
>  mm/migrate.c        | 13 +++++++++----
>  6 files changed, 28 insertions(+), 14 deletions(-)
>
LGTM. Thanks.

Reviewed-by: Zi Yan <ziy@nvidia.com>

Best Regards,
Yan, Zi
