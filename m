Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798013583;
	b=rLMvwMufVnYM2ojA9TFIHl7IFRjzfXROpyOVO3u62w1dbX/vGD9HZ/QO5QdMFmqVnvKk
	 Sv+JVSct78UaO2UrNHKUVLKZ+b2XNUo2Im0QYlwtdNPS/p+COujNA8ISRakEFbr2qEKwQ
	 K4vWJezwr2/7Ro02MruzLCgLuA6J/mbtjM3aXSLxMTjvjjIxXhBJA0I7BQmeorlGFS71/
	 v6G3QdhMT6Ht/Sh8ZdDlT4EEDjAP2YXN8I+Gr1OUnTWmIm9Ea77T35XC9z3SxnFr7FbWZ
	 Z+yQP1xsIVI93ih3dSFBwVEMsTeAtwDLtK4UXP/6uhrvxkrEQpJMs/DsHTkYtp0AtrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013583;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:To:Cc:
	 Subject:References:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=3laka2RSClo40/DEkGzJ0DDxoiON8HfJqEWrzfjB6Ms=;
	b=mPlaugK/5k3k7ef0wSX72BdzV1TM8wAO0hk1MkAqvGAUXY58R6j+UQ3aG79v0lXDvLbe
	 6WANy5FJHcofqGm7eEycFw2vuCpvkWtlCS/YCtkzJfKLMgq1gzapITY9c7eIgCcQOHocV
	 luDJISXNiiS8/A0sCMueo8NAnOBEnzuasZYWb3y71rujHCt9PhcrxJZWANnMTZB7cYvHW
	 qCHtE1A56A8BsZQMTupMb2mKE9Q8g/SJioWJ+jHmHzmjOsPlYBeyVKEzZyQdfkLBZAVPG
	 FGS6JvVHqEqX/j9oHPQU6uVG+CQuzy2o9nw51fTcnBBowPQZx/Dwj0FcImvQPzZvZvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=V7RQc+Fs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.48
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012048.outbound.protection.outlook.com [52.101.43.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B7E7606A31A;
	Wed, 23 Dec 2026 08:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B7E7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=V7RQc+Fs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qWBnMVvpD8+cygNNe9ytGaJvL2w9bnscCT/Za3ZDT71eVXyGjI2CA3BHtAK2+N62UdeCGWLjyFeX5AN+HNdlrl0A3Do69Z5+da2hFzrfT/trCW38+U6BVsrq5ccbg6IkjYmwjCC8GWuUAq+nqd1MKXWQNCHD+Nz5HObDVQA8rMyXvUagl4o2+kt5EcwTd68yzrcyaB5rgGAaKVw5Rb1wPp/JeFQjCP+Kzj0xTJjgvqsJ6hpsgBvez55HnwBQ8qh8dAbQ7hCPvsMARFW2kdq4P0bzAjwkY2ZpkKv0CTISB2qZB0MN8rD7a2XPb+pry/1TCKawAb1WadHlc1PfBwduww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3laka2RSClo40/DEkGzJ0DDxoiON8HfJqEWrzfjB6Ms=;
 b=wkCqQc7jRQaSKfMbsUDdKbVNkxVkpIoLejSRNRYy1HpC+zHLdCcafMvtA+K6u8ACP1kaQwu/YQqnQjMJMBnBU5AowI3XrDmktQrt32jBk8t+5kdwut4ZhhiUv5sQXenb32kaSpZfkD5I/6G2sUcTljKWp24OO+WFq5b79kfdeqsCjlAChpJSxSrJg791hq+pB0ApGjr9vwMnmUsnPvCsLBf2/OGWNqyYcxmDGpgtW+8TvHqdYridvfpQxKhiyo0ZIMlII8WGAJarMhgiO0iV6MF9X2du1yVOdkW1KD7X7b7aZqRn3McmLuEw6CuIxW/wL1ag4MqGrYIzMa/sHQz4iw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3laka2RSClo40/DEkGzJ0DDxoiON8HfJqEWrzfjB6Ms=;
 b=V7RQc+Fs4hP4NooilEb8FusCn21FXhu9u/gxoostrVBE1+NEmPkywQvchERAKdCb7u1B4/aiD1dLPj3OGyFg6YjR3L/gYn4XxUR6BB3vW3xsDvKrGYBxiENYELkOdSN3bx/RzHRMqkdBenxpjjOv9Kd2Z9ZziA9f5TUwxSg4BXir4QCK2VFQZWRJ5ZAXf8yYvvCUyzaBtQYFmUnVARZOjpJg5lPssZBSazz18RYHsi0TBacgdGBYUGJSrnkW7iMw/6FRyCgekD4ciceMjWJa4+OUj3ZjuGriqfE16a+p3XlkTyagw//1LdOpwzjHcdxCQpszj9ZBiWgMXm401sSkqQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by MN2PR12MB4343.namprd12.prod.outlook.com (2603:10b6:208:26f::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 08:12:59 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 08:12:59 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 23 Dec 2026 17:12:55 +0900
Message-Id: <DNRYM9OD4APV.2HMGJ8F942ATZ@nvidia.com>
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Georgios Androutsopoulos" <georgeandrout13@gmail.com>
Cc: <dakr@kernel.org>, <rust-for-linux@vger.kernel.org>,
 <driver-core@lists.linux.dev>, <stable@vger.kernel.org>,
 <abdiel.janulgue@gmail.com>, <daniel.almeida@collabora.com>,
 <robin.murphy@arm.com>, <a.hindborg@kernel.org>, <ojeda@kernel.org>,
 <boqun@kernel.org>, <gary@garyguo.net>, <bjorn3_gh@protonmail.com>,
 <lossin@kernel.org>, <aliceryhl@google.com>, <tmgross@umich.edu>,
 <tamird@kernel.org>, <work@onurozkan.dev>, <lyude.paul@maintainer.cc>
Subject: Re: [PATCH v2] rust: dma: remove DataDirection::None
References: <20261222160254.2340035-1-georgeandrout13@gmail.com>
In-Reply-To: <20261222160254.2340035-1-georgeandrout13@gmail.com>
X-ClientProxiedBy: TYZPR01CA0013.apcprd01.prod.exchangelabs.com
 (2603:1096:400:361::12) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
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
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|MN2PR12MB4343:EE_
X-MS-Office365-Filtering-Correlation-Id: 9a988327-13f1-4cf8-edb4-08df60cc8e5a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|10070799003|376014|7416014|18002099003|22082099003|10067099003|261028144727099003|261022105027099003|261021121427099003|261026140227099003|261102123227099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	yflSPa4Bl57VhW1VsliIqfSj/1dIGCkjQsMToE+yuMjPcW4nL8kfqj0jfxs2Nh8aPRSxNVN7JgLVDWlI3/8VRHzHtDTucXsm4dB3o1q8YBtfShvr9v1GwWhZFApiYqRhQMo+8rjJRMN2l1i1y2oJ3mq/uw5qEm7WHmoNIrs78ht3d/IuVeGPUmU26iGqFu+G+8s07D6qPv38vAPdfCIZJ9JKgONw6e28M+6d+7QsEt7i8duhuoeDCXxLwFkNSr8kaFXTe/2UvTMKaXs35sNXiFF+uWOhwnEUK21O5QpABCKHUB/JkAvCA9zH00UpM4R60GWOsn2x8xzf1FK251oSOa7EPd86s4S3FDLkcXukCqZX8qpLsRDmtHMLkr+iijUlIIXet/NdYBNVR++oufWP3Aeyrzajhgs5Jrztm1slQbZatSlt0eXDfs9D1oSRB+Yryk1YxmKvhaN3eaf1JMQ95bG36B/Vd/tn59V0J8+QbhNb1V+GwJHv+fj4ebFt5DinG9aEyTKz5srntftNu+4biogECOD7IZ/heOEf2rMWFKjee1OtjvqLkY0kxXwWpn1v2Z3swtWGYzUW2GxkVSn6+zp5MTwmYfKFIMGuSCnKcsJqOUh2Ywfi9DGE4Nag+JdNwEQSYQAC4c9hW/VCR79mEWuZd8m8BPdeL7a9OlMs69I=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(10070799003)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261028144727099003)(261022105027099003)(261021121427099003)(261026140227099003)(261102123227099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?N1RPR2Nyd2RiaEY2NHBxenVldUFHbk0wa25PZHU5U0ZsZUxnZXFlOENSZi9V?=
 =?utf-8?B?Z0VYTzV2SU9uVXczMXp5LzNVSUpwUk9GQzRCZWdvZnJCYUpRVmU3RlQ4SzRS?=
 =?utf-8?B?N05qcG02SEZEZ2cwVm8wNGV3R3ZpUGt1STJPNG8wcG5qVThKY2UrVGkyRzNU?=
 =?utf-8?B?eTY0Q09ObVZPTlBDc0pQMDhjWCtzeHhGZ0NWMGJtdWltY1dEaGVLcDhFKzVz?=
 =?utf-8?B?c3cyV1ovaW5ZRmMyZnBkSlhpL0tmeW5HdmtBYjlvZDBaNVl5Z202cytBZTV3?=
 =?utf-8?B?RDlnMUV2WTFPeDZOQ2JzM1BuTFFtS0FsNjV2bWVQZE0wdDlmM2RmUC9jVFor?=
 =?utf-8?B?OTlibks1QXFKcFNMckhyM3l4cCtHT0ZhTWFlVFZKTjdJVVFyR1g5ZEdWek5S?=
 =?utf-8?B?RWx3NUdNWk1IWVFmSGhwWVVzU2cyUkdacWpWMGxyVVlTQWhGTFFsc3pIR3ox?=
 =?utf-8?B?Mk1rY2ZHcElhaDF4dVp3ZlVDU3p4ZjIvNkVOVUtnUnRyb3VIcDZoZk4yeUwy?=
 =?utf-8?B?VW5YU0RnTlp1c3FhSFVMZlRZOExRTWk3bVFDREV4RTdwbGovUnUxMjcyZWNP?=
 =?utf-8?B?ck5xTDJwRmVpQ3d2Mjdhd2FGNU90dFR2Z20xQjhyK1EwRENlU3FWMGh6WEZp?=
 =?utf-8?B?dVZiT3kzRSs0YjU2Z2ZBRURwc3I1d21Id3lRd1B3U01RZWNHQjcvWHBncng4?=
 =?utf-8?B?ekpZaUZXR2pnNS9yTEw3OUpRdDgra2NoNlB5YUNZNnpGcWpkbFNyVDBIUXVB?=
 =?utf-8?B?dTA2cHVEQnlBR0w4eHc0ZG5pdjRDY0E3QmtDT2hWSXdYZlJ3cmlZUnZQWUli?=
 =?utf-8?B?OWg4a1FpbWUvWGZhZTh5Qkh3VFhodW56dytjbk13RCtYMGRuenlZMTROaUhs?=
 =?utf-8?B?T0YzdUZqeU94SDVQcGloU1BXdmhJLzdiTEtnTTlxdEEySXhJZk53ZTViUSs3?=
 =?utf-8?B?UFZMV3ptR1BNNXlZWXYwbnpER0xUd1JSbHY0TWZmQmZyR3ZyNGJuUDU3Wldv?=
 =?utf-8?B?anA1VWE2c0I3NzJrNElMOFd5SkF2RVdHZnB5bjczUGUrYkU2OVdjblhGbGpi?=
 =?utf-8?B?Sk5uQmlOK0lDb0EwVDgxSTgvYmNjT2lRSXNKYlVGYmJSa281cWMxK3ZNNzFs?=
 =?utf-8?B?UEZ6THhSNHdnajlsN2RBZlJjZk5LcThudHM3SUNaODRhaDhDb1I3UFl5b3Fj?=
 =?utf-8?B?NzBaQWI5eVdKcjA2ZXBkRjhmTFh5cEdMbkpxcXg3Y0ZROVBEejNZdnMyY0dw?=
 =?utf-8?B?L2F4YXJUUkE2WFhGWVBCZVBING5BbTJERm8yS1FScHRUZUpTaUdrbThTUldm?=
 =?utf-8?B?VnlCOWYzUndKcFZRRmUwY0xkcU5kMzRZMGVxWHN1NjYwK2o3cHFYaEtYZ01X?=
 =?utf-8?B?ZkZxc1UxeUs2b0NiU2gvTzIyZURIaStXa1lnVVZBOXdJQ2hOM1Vud3lmYWxC?=
 =?utf-8?B?RXZKbU9mKzR5SWZTTDkrb2hTK2c4NkQ3KzY1SUt3NUR2bStKcmozYjlRaERr?=
 =?utf-8?B?TkxUdTVWS0c3VkY3WXc3ZW8rekFTays4Mnd0dVcxeEtwV2RXbWd0UC9vWWhL?=
 =?utf-8?B?Y05adm9ia1Q3c3V3eDhLMXJzNzFaM3A1ZUtEcTdTS2NibkpQaDl2dXZXTWJH?=
 =?utf-8?B?bG0wWDRFQWJWaWtialU4MGRGYW8vbVVmekd5RXo2TUVTNUpmOFRSam1YdWY4?=
 =?utf-8?B?S25ualBvMm1Rd1c3YUorNEp5azVHZFhQcVJIUStZa2RoUndmNGVuZHlzZFBh?=
 =?utf-8?B?bTI2UmhMNDA3MWtzOVpxcGYwRnR1azkwMUpOWWNtU0RnQ1ZQQkVWbmZPaklM?=
 =?utf-8?B?d0VmeWhMd09ucFp4dTBxWVRmOU1JekhoVUVnaHI0MC9ENnMyaEdDYlFEVTBq?=
 =?utf-8?B?dDFxUGxRNmVOMHZ5cmVkelNkbmdUUUQxdUZFa21wM2NpLzVSbDRNbndnWkl6?=
 =?utf-8?B?Zmt2UGZZekluald4VER0dFhHYUZVMmlxbjdTY1hjWXl6bDROZUgrNTlLK0ls?=
 =?utf-8?B?NjE5V0hGTVNnbEtySW1VYTlsR3pVS1Z0ZjYvV1lCRElMQWsrZlpOdDlmQXdj?=
 =?utf-8?B?WGk4ZUlDL09BNU9uemJIQ1VSY3M2ZGJWNFVaQ2p0SUxsdEVkWm8wRThMNmRs?=
 =?utf-8?B?Qk5RMUJzU3FWS3FHZHpSbitJYU5HWHMxVG1GcjBkTDVxU0dPelhlQmdwZVc0?=
 =?utf-8?B?NTg2REIxcDZDVGJzbHcyTjZDTktNVHVuTWNIUWxpdXQ3dklXY3ZLdE1VdFpo?=
 =?utf-8?B?THBBVWp3eXczSlBVNXFKMU5BUzdtbVRESElTd1g2NTBObkxQZmxnb0doQXVH?=
 =?utf-8?B?TzV6cFF6NU05T25RSU8vcTZPQ1l6NmhSUndRdmVFK1BVM0w5QU1IUlFoUlBP?=
 =?utf-8?Q?s0NqfJn3FGzOxGXDxYjJKnMQL8OPyqLuEO20KqTlxFQ3q?=
X-MS-Exchange-AntiSpam-MessageData-1: hk7dS2sTgNoIFQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a988327-13f1-4cf8-edb4-08df60cc8e5a
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 08:12:58.9689
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oKSWH1hsopahTrAaxZY6RJM52efZV7krJn0eDBv1FIiSYigLSbuoEn39hGQGWEZ0Hw0JcXCK9v9veFjoa7049w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4343

On Wed Dec 23, 2026 at 1:02 AM JST, Georgios Androutsopoulos wrote:
> DMA_NONE is intended for debugging purposes and is not a valid
> direction for DMA mapping or synchronization operations. Passing it
> to these operations triggers a BUG_ON().
>
> Remove DataDirection::None to prevent this at compile time. Users
> requiring a placeholder can use Option<DataDirection> instead.
>
> Fixes: 05aa6fb1c21d ("rust: scatterlist: Add abstraction for sg_table")

I guess this should now be

Fixes: c2437c43cfb1 ("rust: dma: implement DataDirection")

> Cc: stable@vger.kernel.org
> Suggested-by: Alexandre Courbot <acourbot@nvidia.com>
> Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>

Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>

(the kernel test robot error is a false positive, it applied v2 on top
of v1).
