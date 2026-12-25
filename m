Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798182516;
	b=Yy5p4iEKxA6CPsQBQL3bkIoYrY8+QNRtIcF0X3m+1uN5GGFrpO/nocj1V5t7ALdmYvU6
	 rw55Y8V855cKGwAnDNXnnEn3INpWKMTnSkEdCxooXDIVVpWCB5hfDYbReS8oFv/6Ss7nA
	 5QyES7TqsQ+LjCoAp66dUkoZ2TbwDg3TWtqAeswHvhxr0nN7IDtDv2ADOdsPViDMVmfXr
	 Xf6TgrgEnwhu5T8md1GbUORSNYXOyYVWFjwp4qIp6O/9t4AfdToqPBSpXnYlSgvSgE6B2
	 pq0DMgY12SiHI6CN+cFASSJv60Yxfx5MXLfwyfXpZ/6NFRTPY8XpfPEY8NK54REDMwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798182516;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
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
	bh=J2z9Prd9doMX2dalHy8GXlAGlI888EyIALbaZ7yt6FE=;
	b=idt0FcnocaZYhyMLqtbXNCdNhxEbH8DpU5HQpak4LzvPifvYw9y1y+kHOkJc26980IcE
	 AS44q0esviJJ/2amp3jC+QJjcG5FWi0iMohFx0pqRwkDEvpDh6TSw9EWRIpPv0XRaWNzi
	 OYg+SN+kuwOPhZ6PeG1BwDwRw6rl67VZkbaavZ0/WMU9jTg/AVFHokd6moWCJ67EpsdoL
	 86glnDDSiiIfm00iVSOSf9dHGZWr0TskpLKCwthUlTJYUuWhj96ActxY7dooGFiWKHPO4
	 vqIWyYeF3Gjd0B7zi2N4IZMBqukQBI6TtR5SNAbO54sFoLrcoS63+ouQykd/a68Qbhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rpkceRx5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.48
Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazon11011048.outbound.protection.outlook.com [52.101.62.48])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A349606A31A;
	Fri, 25 Dec 2026 07:08:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A349606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rpkceRx5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oV6ev6wealT6ryW7MmMs0EVbhoVNO9Odk+82WOIL/L5wxy3hD+M0cVsWLS03L6duS0Kkf6aHy09RTaI3OL0OA5Be42KJ4rvmtiXD5NnLFjR2UTGbq1n15utiHq4qrIjZHPeW0EE+Uumm6N/MtLZOqhVDq/rMITJC0GMVaXYIOgHqSS5lGRMi5Hhg1ROnI4E1o/k/rrH7Q4M8hE/u0uygArlEOpwTRkoteXUFS/imaoMgI4uv9jQAAjoJZ5dxfednBATYjh27ZVa12p6/YVSrwbgszc0Z9/MMQ9ZVu/P3HpWuhcfIRiiUMbHkfP5TPc7AKv2kUp1rddJ2Dltt55yAmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J2z9Prd9doMX2dalHy8GXlAGlI888EyIALbaZ7yt6FE=;
 b=pWCnj8Z4LET/p5Gq41v671hUJS4gWsialh49inTdILmc511nd2nbJ6NiBwUmJL+ywHkLCWKIf+3fVYq/283JRCDxFLf5asGtS1oPaGsh50PMiG6tuDDZXM7W1uqvXWbHvDlXeN2slDQO0VY0Kxzq+rZgghGgpaRpi9yfsiPzlY1likcpuJs2euoN5g0LEN1BVWR4MHXrInwEpak335djde/GoAQpFKRoVqa0hRLl9rmWWDo3Wgs2K4I+P9mcDNpToVQv1v1lsPCZl6Keu5nCJG4VTfLL7yozrlrFx7IxxkbUbpo86sYOsTpdmbNotpvw0QTRgxwgZNzoan4E1RGWmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J2z9Prd9doMX2dalHy8GXlAGlI888EyIALbaZ7yt6FE=;
 b=rpkceRx5qKMA25I0RFOA8WwUqkEJ3jpmrGYX/H8T8dxnFaEmZS7A8mBop4lBcSKekFL13VrIFtme+Cj+HD2tfsPulVF43CrAmf4n582b7fiZ5mBTWK62ndAUGzKA9yTeQYzwCJlOFWAIcOK6Vex70fYWCuIC43h/dGFhKT0YUuZAa9ZcgKPFsTJy6e7AoIH73qBaxCZRso9y9GGVL5OT5k1vna+SalFp85ciNvfXBGgBY4yHzNXAbR8MMN8kchIGNVyxjVA0Nd/B2VA8amiq97nYVQE9hmndiA/ZbgP/Om2gs32tYA3pjEpFqrw9y9NC7bgba2xh06716CaQf8GeCw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DM4PR12MB5248.namprd12.prod.outlook.com (2603:10b6:5:39c::15)
 by BL1PR12MB5706.namprd12.prod.outlook.com (2603:10b6:208:385::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Fri, 25 Dec
 2026 07:08:32 +0000
Received: from DM4PR12MB5248.namprd12.prod.outlook.com
 ([fe80::92d8:797b:4db0:d385]) by DM4PR12MB5248.namprd12.prod.outlook.com
 ([fe80::92d8:797b:4db0:d385%5]) with mapi id 15.21.0755.011; Fri, 25 Dec 2026
 07:08:31 +0000
Message-ID: <2e5c75f7-0db2-4676-bf38-711298ade0e0@nvidia.com>
Date: Fri, 25 Dec 2026 09:08:24 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] udp: gso: Fix checksums of tunneled GSO_PARTIAL
 packets
To: Danish Khateeb <danishkhateeb03@gmail.com>,
 Willem de Bruijn <willemb@google.com>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 Alice Mikityanska <alice.kernel@fastmail.im>,
 Alexander Duyck <alexanderduyck@fb.com>,
 Daniel Zahka <daniel.zahka@gmail.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>, Phan Son <sonunix@gmail.com>,
 kernel-team@meta.com, netdev@vger.kernel.org,
 intel-wired-lan@lists.osuosl.org, regressions@lists.linux.dev,
 stable@vger.kernel.org
References: <20261224105826.501365-1-danishkhateeb03@gmail.com>
From: Gal Pressman <gal@nvidia.com>
Content-Language: en-US
In-Reply-To: <20261224105826.501365-1-danishkhateeb03@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL2P290CA0013.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:2::7)
 To DM4PR12MB5248.namprd12.prod.outlook.com (2603:10b6:5:39c::15)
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5248:EE_|BL1PR12MB5706:EE_
X-MS-Office365-Filtering-Correlation-Id: b91eeced-8b79-49e0-a62e-08df6255e229
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|261223233116899003|376014|18002099003|22082099003|261026121527099003|261022105027099003|10067099003|261026140227099003|261028144727099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	0rLZZB1Fak++of7LWOKTMJ8FNAPawKx5Nq/XoahTWmqJLsQiHi3W/kyWH980zPou6d6MlqVx4G2Fsccv9d692vsOSWFmxsEMaF99ghiRmC086lkufETncUXraxFbcVeYcp3SoFh1RpbG4C/Nc8+bB/cyxx4KhCykfna6532CXMUeh3Q3lRX7O5dNWH998VLSetpRQrjr/GZi+rPdeeM7j6zXK3aPtx3tX/B+lNpnQlU7ZnQgf2ggk/OZBO27JlK1+sTG3D8/Yj3Qfbvjes+T9fjzyeG5V8OMZ9sJqfpxQUc5LO+EDDKdBock1WxaM07e9mDAyYhGFB6vlUpl5hSqtUHXhlMA2lAwJE2Ujojmxs5MzITMlz/Mv4eMLE9wYWzpgtkobC4DWyUNwCBSlBth+UouEIiCxW/IgecCFjasVrfgTlXqQKEBzZsJRtE15ofFyNTWcX+thBMy53SvEMZlWKJ1xbzPRoibAGbLnUeejuLeAy9rdcaH+X04YSlB/cUodn49hDKp/29nV+i3NfuMYbGmixI8gGHJ1oen6u0Se1JoTGwaO5O8iGhaS4nxgLXTQvug7OQ1myVzlCSBKZIPDEq/YasTBoSzX5HevKR/JxVNJ5UclO/el0dSDZ/Malov3qA+bMNWdlctCJNA/dK0AqpZooqwrl5cIO4i5YVkLxc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5248.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(261223233116899003)(376014)(18002099003)(22082099003)(261026121527099003)(261022105027099003)(10067099003)(261026140227099003)(261028144727099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WDlPYmNLcytSNnMxcitzWmxIblVpeC9DTHhXU1pRNW5jVWNMTUlJOHY0UXJw?=
 =?utf-8?B?bkJiaDkzRXRxWHVKVmxzOHN2MjZHN3pqRHQvUjF5WWNzRTBuOXc3ZlZteGFH?=
 =?utf-8?B?UDdpVEgwTHlxM0xpS3Mwc3V3QTlqWmFWVndKaXk1QU05YWIzUWc5RnNWVlV0?=
 =?utf-8?B?RENOdHFhYnJaQmNZK0QydlJrUEJRdkNBS3JZejh2cUNJTVdSb3ozUVdPWi9K?=
 =?utf-8?B?WFc5czczZDNEQW1TSmVmbTNtOGVtQVhsWkp2bUx1UCtKeWtTVE1kVnJJWWRV?=
 =?utf-8?B?aGwxdlFLbTBuUUpvNmF0bnRXazVhWEFHZk1HMFBFVUFKc3Rjck0zWmkvcERB?=
 =?utf-8?B?S3NOc2cwdk1uWUdyYWFXdUg1em1pYlpVQlk0aHljblpnOUxndXNOaDFQb2xE?=
 =?utf-8?B?WnBaSGhMYmduNGdNMGd4VU55M0N4bXk4L1hONU5SWGRWbUlMZisyeEJSNEF3?=
 =?utf-8?B?UkxYZG5UMjAwU2hVTkFRbFdWVTBrMVVFbXJnVXVIc1Nsbmk3ZGpJenR5d2s1?=
 =?utf-8?B?ZG1RL25qUDJwUGxNT0tldnJ4MFprUmVzWXFXZVJieUVjS2VHaHdPUmUzcDFH?=
 =?utf-8?B?L1QvL3pZbStsaDh4KzFqTU0yQ2tBZVR2aFNZdHBYcHVjWURReGJCelZvaTlh?=
 =?utf-8?B?MjBCSDVmZE1YamZ2THJYZlN2Q0YyRVNPSTJQSkRGcTljOFQwUXdmM1Awd0hW?=
 =?utf-8?B?NFlRSHZkMWIvd0J3a1NMWi92WjNvdFlBVWNJWkJPVVgwNGpWODRNNkpVblVZ?=
 =?utf-8?B?VjcwZmdweXdXbFhVcm84TXI3ZDl1TnpQa0dodUxrTnlwOXd2Y2VmOVdRYVM1?=
 =?utf-8?B?OGExSkpmZlAxMnpVQXhnR2Q4OXNFcktJT0twcDhSNnZOK3pEdGtvVitGSG1X?=
 =?utf-8?B?T1g2RzdnV0lkbS93RjQ5bndGL1N0T2t5K3VoelQ0aGdYOSsxYTZkZ0hFVWw5?=
 =?utf-8?B?UnhBa0dyRDc4RzRjeUFDdXZScVJEa2hwYWpCakdmanNVd3B1UVppRWRrY2hW?=
 =?utf-8?B?SDlmNWVmbTJVR0dxRlpWMUR5VDU5bHhMLytEVnVyT0xHY05iRGxadnJwUXlz?=
 =?utf-8?B?emtYUnlzUGpWa1czQzZ2czVHZVVCUW83eU5vTElyUlpsbUptQkwxTjM3ZmVS?=
 =?utf-8?B?QU1BMnpEenhhcHV2TjhOcjQwOHR0QUlvbFNUblRWN2hSWFI1ejgvQTU3bUN6?=
 =?utf-8?B?YUpDZGVHTzgwR011QzJabVRiMUg4WWV3M29qK2Q1M3Yxd1ZKU201elNCRXI0?=
 =?utf-8?B?R1krRjBrYmM1TmE3YnMxVGFuUzMva2ZSWjdYTEI2UVZQMklzRlp0UkEyQW1a?=
 =?utf-8?B?OFRuaXZIYlJDWXgyUkVtclZlMTF2L01XbTZGRXNJdFZtTHVBUDFrL01uWi9v?=
 =?utf-8?B?Z3Z3cnBDSUMzVEhIWjM0NmtBbVJHTkFIQUhlZ0FDMEdUMUlBT1krRWgvSVdZ?=
 =?utf-8?B?a1B4SlVQbFZrZkEyZzhiZk5aSUVKdW5Sd1VTYU44Q3h1OXl3Vnp2Q2ZFd0RX?=
 =?utf-8?B?MklJTExLQ210ZTR4S0xTSEw0Rkl3RzI5V3J0UEVMVitkMjR0WmU3NHFMV3U1?=
 =?utf-8?B?MnFWajdZVkQ0UEJxbDlqZVRnUEN4ZTJ2WWdCRE5kSzdsZkQyQWx1U3ZBLzZK?=
 =?utf-8?B?d0NJNFJqZTNTR1VOYVhUYzhva29Oc2ZpMDVIbHpwNllXZ2hMK0NkMWxzWGtl?=
 =?utf-8?B?NjlqOWM4bmtDbTFyQVF6TE1oNlpTNGN2RlZOb09RSXR6N1FUQ1hHMTArMXRM?=
 =?utf-8?B?aDZ4Um9qSW9nSnBEUDBoR0JwYzhwMGd1Z3RzQlBBcGgxaDM0WGVyU1M1M1Fy?=
 =?utf-8?B?dHUzUlV1RlF5d3lDQVpRajdzZ3pxQ25CTERxdC9pM0xWNkZnUU1QYmFCK3ho?=
 =?utf-8?B?QzZ5d1EvWjVmVzJ4T01SQWUwaktqU3ZkOTJXd1lyOTQyRHVjM1c1aFBjbzdU?=
 =?utf-8?B?THJXV2NTSjl1MXQwenc0cElXY0M4cFpPdjU3OTNyRmJQYnJ5OExyMGFlemRG?=
 =?utf-8?B?djZaUE1hdnlBZ0RUTzFOcnhIZU1XTU44YUpRbHVFQ2VLUUN6MGx6YUM0TkdN?=
 =?utf-8?B?ZStyM2Q1Rkd3VjYzbjhSS3R1MDJnV0VWOFk4NU9MbHg4aTdkOWdGKzlqWDJR?=
 =?utf-8?B?KzlwWlE1cVRpVnFYSDNpS2tTUnUzN1JkWmVXeVJNcTZXaUpYdzNXR3lMaG8v?=
 =?utf-8?B?eHVqRmVQMk43YlBxUk44QnpLVE15cE10WTZ3aHJuNDVURVZ2SWVyZHFKQmxN?=
 =?utf-8?B?anFscFQwMFpvbWpSeUFyelE0bllGSjluR21ZNWNDeFlxZDEyU1FGc241aHkz?=
 =?utf-8?Q?HaDsHgZvxDSD0sCGhE?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b91eeced-8b79-49e0-a62e-08df6255e229
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5248.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 07:08:31.7467
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WH6cLoSKNxuUIobe1nAGzjTQK4Dj2qQZ0KmT8Nc7joEVrnDQ879tpf8V5+2HtJtu
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5706

Hello Danish,

I started reviewing Phan's report but haven't had enough time to make
much progress, thanks for submitting a fix.

On 24/12/2026 12:58, Danish Khateeb wrote:
> Notes:
>     VXLAN packets that are segmented a second time in software, after
>     GSO_PARTIAL, have a wrong outer checksum with and without this patch.

You mean nested tunnels?
See my comment below.

> @@ -488,8 +488,10 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
>  	unsigned int mss;
>  	bool copy_dtor;
>  	__sum16 check;
> +	__be16 oldlen;
>  	int ret = 0;
>  	u16 newlen;
> +	u16 len;
>  
>  	mss = skb_shinfo(gso_skb)->gso_size;
>  	if (gso_skb->len <= sizeof(*uh) + mss)
> @@ -545,6 +547,14 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
>  						  ip_hdr(gso_skb)->daddr, 0);
>  	}
>  
> +	/* With GSO_PARTIAL, uh->len is the length of one segment, but the
> +	 * checksum covers the whole skb.
> +	 */
> +	if (skb_shinfo(gso_skb)->gso_type & SKB_GSO_PARTIAL)
> +		oldlen = htons(gso_skb->len);
> +	else
> +		oldlen = udp_hdr(gso_skb)->len;

My agent tells me the nested tunnel issue (because of
udp_tunnel_handle_partial()) can be resolved by always doing:

oldlen = htons(gso_skb->len);

> +
>  	skb_pull(gso_skb, sizeof(*uh));
>  
>  	/* clear destructor to avoid skb_segment assigning it to tail */
> @@ -573,7 +583,10 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
>  
>  	/* compute checksum adjustment based on old length versus new */
>  	newlen = sizeof(*uh) + mss;
> -	check = csum16_add(csum16_sub(uh->check, uh->len), htons(newlen));
> +	if (skb_is_gso(segs))
> +		mss *= skb_shinfo(segs)->gso_segs;
> +	check = csum16_add(csum16_sub(uh->check, oldlen),
> +			   htons(sizeof(*uh) + mss));
