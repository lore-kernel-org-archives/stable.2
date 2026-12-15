Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797340686;
	b=3YNAKJJ5rTTFWV3kxYHyLOHqerqNZrtmBChxUMbWzIcT0wGusDflOB1/MzQ3ln73Miwq
	 e9HWj20D9VFVR/BsZymAuAFN84e9cJK+ZpkGnVng5iDVtSA9VA4S14YBnIG1Y4AkoXYUA
	 YBbSln8TN6rlYV8Q9vq6Et1OI+YeOG/0AWbCNtdf9xHx0UXz5xps3exNAG4x618MidLz+
	 A9IZTJZsPOlKBPi2GGE/99W7/LKSq7E7E5qGlsXVVbSTVbiIoHT5+FcNG7lqP+vIUj0Y8
	 n4vIMqQlp7hip8yyy5R73r5/hCcJhftGuT4VVJ33gXAqOwuTzOvd0fKbqqXrgMH41xA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340686;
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
	bh=cD2/prvOhiqoYmBTf2bHlFzj8bx5ncqU25nVwsHdJZI=;
	b=v7AgUwf9oCSCkZeAIwAyOuTol0LxmJjIwHPBh7TAo0HqYd+0Sy79tdBO05Ya2FpDzAlb
	 OwjcJ8SY9Q68yJBjTvxRU3g/1KgQi25o9pCY+I7V756vQrgFJP3F81oIgcp9dfjmRq5fq
	 dHwnFajP2rnl1MXfwrMlzCby1b4a6AeVGyadtxaa/JyKwv7gSj9H9mOOG1hDlPrW1IBLK
	 zZwIkc53e3t1QWnirS+q4zCbv2FuRo5xWY8smy0H0MVaA1mpj+HjfbVf9cAdKCTwWElsm
	 NkzAEhonX8kt4GB9XVNvciFr3j8d/02AHebAsbP1LZBhdKdmmBY1jLlxGlR6urB9fQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jZM1V4Nr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.70
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012070.outbound.protection.outlook.com [40.93.195.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EEAC606A31D;
	Tue, 15 Dec 2026 13:18:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EEAC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jZM1V4Nr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P5tyHm8ttXxXdIJnPsA9vFWQDAy946JERzdRhkKW+gD1JrxJpXWojrCAo7uKAgC6jVg724jDjXUakD2ydes2SV1xiQN6jeR2FvMYmkrLH2WXRpFV2nreFXz0cix0r7y0ZMNC4/GjDILf5hedCbkuBCgH5A7j0ThNQtea2fk/yslV0O9KCRcddcUosKxxuHfUZtqcT28IlQDn40D7i7TjWAAGCMCxZ1JYFy2Xw9HzCigtkdlG7jzhY6A2r7cLl/lnvsPjRiY6xujLB4jIa0nxoQvQW/5X9D+8V5WYgI9B99j1zb7meIzBw6jrEIYbuWKsB3+oWgxZbVighNWjU6W7hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cD2/prvOhiqoYmBTf2bHlFzj8bx5ncqU25nVwsHdJZI=;
 b=DTH62HsgFdLBuNNTm89OCDB9IXcDRCxoqk4LOvO7JzKxekVpGP96cgqHtV6SCn8jf389M+6I78JwWIMRUNhnn6XHbWFFfhJQ0XDV4PA8dn4G8TwZz8gTlLO3ePtr9GifIJqw3CRJCERFAcYx4gKi4xRD2mKtbSZ3Z7/4aZGXb6qY1peM3SiT/73rRx+Fj8rBxV2FBkS9aABjzlpexYaXunvE2l0BrjpCZCG9gjIX5ngx3VCT+51vPVAzgNyxNmI6KZYK7hBwrc3lyGOUpNw1fp5rZUlu64/xpx9ivOwZ+0yZfEmVfEhyxjapca6A0Eqq3CJV19qThC0dv56wISKXDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cD2/prvOhiqoYmBTf2bHlFzj8bx5ncqU25nVwsHdJZI=;
 b=jZM1V4NrYN+5YjC/rDLNzyrmNK1EKZO3PN+ySvLukGnUE7s0QbSdCvXFQi5Bs1nXBlCKzknd6tVxLZg7xq/SRBkCngRjZZ6ldorHlsVeOaDo9SoBbyAcXisfoxHnj4hVUdWB/LwWZlfYqGqgA1RWuTLuxodJW249MpQTmh48Kiw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS0PR12MB6559.namprd12.prod.outlook.com (2603:10b6:8:d1::6) by
 CH8PR12MB052106.namprd12.prod.outlook.com (2603:10b6:610:709::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 13:18:03 +0000
Received: from DS0PR12MB6559.namprd12.prod.outlook.com
 ([fe80::3f99:f532:cf6b:ea46]) by DS0PR12MB6559.namprd12.prod.outlook.com
 ([fe80::3f99:f532:cf6b:ea46%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 13:18:03 +0000
Message-ID: <42340a16-783e-4fbd-966a-822189f7d4a3@amd.com>
Date: Tue, 15 Dec 2026 18:47:56 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/5] thunderbolt: Do not complete DPRX work while the
 domain is frozen
To: Mika Westerberg <mika.westerberg@linux.intel.com>,
 Basavaraj Natikar <Basavaraj.Natikar@amd.com>
Cc: andreas.noever@gmail.com, westeri@kernel.org, YehezkelShB@gmail.com,
 Sanath.S@amd.com, mario.limonciello@amd.com, linux-usb@vger.kernel.org,
 stable@vger.kernel.org
References: <20261215103728.2585571-1-Basavaraj.Natikar@amd.com>
 <20261215103728.2585571-4-Basavaraj.Natikar@amd.com>
 <20261215105139.GB210128@black.igk.intel.com>
Content-Language: en-US
From: Basavaraj Natikar <bnatikar@amd.com>
In-Reply-To: <20261215105139.GB210128@black.igk.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0255.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1f1::8) To DS0PR12MB6559.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS0PR12MB6559:EE_|CH8PR12MB052106:EE_
X-MS-Office365-Filtering-Correlation-Id: dcf1fcfd-32d8-48dd-93e7-08df5aadd93e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|4143699003|11063799006|56012099006|5023799004|261009223027099003|6133799003|18002099003|22082099003|261021123027099003|261022075727099003|261022105027099003|261028144727099003|261102123227099003|261026140227099003|261021121427099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	fpUBBNbEMd3lsX2/dldUAIWOc27Wa9XLvs2AVvNXC3VmoxhAv0Z8A1BJfsCFiOp6zYGMI8tJnviYNTUokXh0Hp/VfKj/pNFJtPsM3O7b1IvPDlBTfiPnuzYWzggZet/qfwz7dZsm5G0DzFra4t7293XAnjoBDb+3zqpqKDRrdVBpWhEes1QyDn7WIUPplcLZPvpuD65niBDGAv0lFaxL7zF+yL6MsvaDbUeoTuKyIE/e870Qb0X91I3F0pmYnDeGP3t6VuX8PCNEBNMTlpAUTcSq/t/Fsl7lDFlxdYtJvVct2z+r09sAMBw1BBUAxGjoYagmG/qD8uXDgYu2qbMkQLbnhNsjH72Ez6ZERjGFSgcA++GcYR5gt9mI79ma9NivSo5P2YrtUzN3P63a5bhIU3OA1DfJKbezFpaExOO1eTScLQoJVX/Ui1Z8F9C4/F5dSxF+yhD6GGi0JgV1GKFP7IIHgY/UvViDIDrO5l1bzDbptLxDCii8YE4hCZRpuMVUREuhzUTdJFEaQtDHsYWH3fvOhCG/IlBzS0qSRRVCZINEAN8TB+45qsVu3KjNw3eFVedQCeBRSp0dk63iKg8nwoSwemEyh+CVwLA8j9HlEqKtkPX7rGb2kY6DYyuCZ2N4l76oDrMTp25/fchRPShYyOwHT3f8pUi4C4izSovPGBg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR12MB6559.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(4143699003)(11063799006)(56012099006)(5023799004)(261009223027099003)(6133799003)(18002099003)(22082099003)(261021123027099003)(261022075727099003)(261022105027099003)(261028144727099003)(261102123227099003)(261026140227099003)(261021121427099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?L0xoaURMekF0cDNuU3FQRlZuOUpPbEFEQTVZM1VuaGpEaEk1eFVqbnkwUDkv?=
 =?utf-8?B?RG51WE1HZjJiaTVaMk1lMkFoeFN1YUF1M2ZNc05zQVhxUFpTMFhhTWtUY0Jt?=
 =?utf-8?B?TnFOYm9ydzNjYngyeHpvOXVjRDFWS2dqSzhQYms4b2ZoUkFZa09ndTNsUVp6?=
 =?utf-8?B?MkRlRHFJMmhsVzNiekRVT2VONlJWVGJSWVZwNVlmTlZ1cFBneHkrdlI5TGda?=
 =?utf-8?B?RXBJbjBKTkFxZ1VRMEh3aVhjaU4xM1YxY01LOHlBRGJ3ZXBSNlJ3T2JMRmE1?=
 =?utf-8?B?Zy9VbUlEcmlPem1nQVFPSWtFM09ReHdNQkt5REFvV21yOWRqRlo1SHVoQ0c5?=
 =?utf-8?B?MlBNSml0VlE2V25paXE0MjdwdzZmZjBvZkNEaENRRW81S0xsL3dKdm13WmZ4?=
 =?utf-8?B?VUp6emdJYk9pUkc4akl1Vk1SemF5RS9MbUVPbkE5RHgzYm5ZSHJUazduelFl?=
 =?utf-8?B?bVEzdDhzUUVtWnNtdVYzVzl3SDdjRmhQeUlEbyt0dVQ5bFRpZWF0Y084WUFE?=
 =?utf-8?B?R3VBMk5mREVFVEtEY3BRWVdaK3UzUW05R0R2Wjg5aXh0TGplY1hpTTBzTGlP?=
 =?utf-8?B?SDJOcE14amFxalIxdUMxV3ZBb203ejVyV1h1QnZHb3VqQTZBTWlBMjN3NVJP?=
 =?utf-8?B?eTVyZ2VPVng0RXJmNTlYdnpzWURGM2Zka3FFelhsZFU4bi9OWWg3Zmw3V0pp?=
 =?utf-8?B?Mm5hN2RSLzlCSldWVzc5RlZhdFZxUlIrMjBxbkJIRlJXWXNQQ0txWXhyM1Vq?=
 =?utf-8?B?Uzg0SmowZ1hDZ291MW56bWVPREhHVW1lcXg1R05XSjkrVytQZTZEYWZ4cmhH?=
 =?utf-8?B?ZWkwRTl2UDZTMUFXTjZrb3hOMWc0Q3NsODNlOHk3TTdiZkNjK3RHVTkwcnpX?=
 =?utf-8?B?UE0vN3BkQzRXNFR5Qnh3OFlsZlZuQWtsMDVYdko2ajBIMDVZY0phQkE0bHU0?=
 =?utf-8?B?TEFuanFVTy90ZVArcE5vaFBqMUdscHRRVDFFaCtYUXdxa0VDbTZMZktoTHp0?=
 =?utf-8?B?RTRpdnowb0YyQW1teVFKaGhTL3RRSnNBOHlOTUY3SkR5aXN0MEhDTzREZVlu?=
 =?utf-8?B?QmtCK3pwWDZpaS84MlZZWnc5OHNnU2d1amRqK3pnQjhadnVLV2J1TmZ2MXNM?=
 =?utf-8?B?YlQrUVpvZ29pVXZHYjVYRzV3UHdwbnNUa2pucUNiR3pVYTJMUXRmRTNRenpQ?=
 =?utf-8?B?U3QxNWxIbE51R1Y5dlZNZ2pVdm13YjVNUHJnSUpCQ3hVY0hQOXRuN3AzTVlT?=
 =?utf-8?B?ZzJ6M1VuTFRkMGJoRWxmZkJZenQ2ZlFDWVY3ZDhpK2FYekUxRnhQZ01ybGI1?=
 =?utf-8?B?UG8wRWhFWGtaTkxUMCt4L2lxL01HeDBORm1ZZGtNUW14bW1EaDRPVStIT3h0?=
 =?utf-8?B?N0RXM0wyYjhWeVJ0UkxrZHlVS2YwTjZmbThTdEdVSCtQc001KzZDOTNKajBC?=
 =?utf-8?B?Z3ZReDJTM2F5TS9Ndm4wVVRnNGtnc1ZvTTVXRUFtaVpjMFRQYzJUeW9EK0Ev?=
 =?utf-8?B?SGhha202eUg0cjRmZFhYY2ljUmhkK2xrMXBaQmg2Z0YyTHI2QklNWStqY2pz?=
 =?utf-8?B?enV3aHhXSlpDY3NiUEF4c2s4Wmw5WlB0UDdTbnRvWEFLa1JmWlJQRDZCQU9K?=
 =?utf-8?B?MUo1VmRiVUVBUlAvbG4zeTZRdmJpaUtDa294WnFUK0tHdDQwOGIxT0hvRHcz?=
 =?utf-8?B?bEVib3dxUjJYb3Rmemh3UERzUm0rYXlRdVAremc3UUJjOGR0Nzl0c1ZFY3Vr?=
 =?utf-8?B?L2FwL0k1ZXZ6NW02KyszaytIRUs3UXVZTGFmZEtNeklmd3hzTGN4bmwxZzFr?=
 =?utf-8?B?VTFZYjI0ZVo3d3hMV1Nmb1NabVRvK0t0WDQ2TG5xSnlZbkJENitNVEpnMlow?=
 =?utf-8?B?bjJNaHpPVDY4VVdXUzBiV25wY0tmL3lBYXgrSVlFSUt1dmdUSFQxRnlua0Vl?=
 =?utf-8?B?NXp2dWZLdnFOaUxUN0R4MFNRSTBqemh5QkR6U29PblFJWFczMmhsUHl0cUZI?=
 =?utf-8?B?TjJTMDJGN2xoZ01FdkdUVUsybStpYXE4R0tSK2JMMWJkcXF0VkllU0JkaTNa?=
 =?utf-8?B?Y3FEWnc0VytIQXNsakxsdVFIWmR0RVJ1SFpIK3J0VW9iMG1Kc01heUR2YXY0?=
 =?utf-8?B?bkw2b1FaNEhXclVaUnNVUE00QkhQd3JQRVBudGxtS2ZEeWJvaXZaZnorQUpM?=
 =?utf-8?B?VW4xS0NCYU1Ec2pMY2VTMFUyK2N2akRDcjhqSG85SWpCS1VCOVRZWnIrbDQz?=
 =?utf-8?B?WkFUWGMxaWozU1hSNENFOEltM3VEaDFOZEwySXdZQXpsWjdTdFpoTWQ1UjVn?=
 =?utf-8?Q?LTyARB8lJXAxyrN0Dv?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dcf1fcfd-32d8-48dd-93e7-08df5aadd93e
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6559.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 13:18:03.3783
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SNueLtJdbA6PpontH8W+dbR0eYzNoNn5tOiYtMmb4QcecrbMSJw87YgiPTNiCi/TnL4y99RJTuRFJax5ybg5qQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR12MB052106



On 12/15/2026 4:21 PM, Mika Westerberg wrote:
> Hi,
> 
> On Tue, Dec 15, 2026 at 04:07:26PM +0530, Basavaraj Natikar wrote:
>> When the domain is frozen for hibernation tb_domain_freeze_noirq() stops
>> the control channel until tb_domain_thaw_noirq() starts it again. The
>> hardware is still accessible but tb_port_read() and tb_port_write()
>> return -ESHUTDOWN during that time. The DPRX work of a DisplayPort
>> tunnel is not canceled so it can run in this window.
>>
>> Commit 2794d3a2040e ("thunderbolt: Reset topology after
>> suspend-to-disk") put DPRX polling on hold while the control channel is
>> stopped. However, this only covers the routers we poll, that is USB4 and
>> Titan Ridge. For the rest the work marks the tunnel active and calls
>> tb_dp_tunnel_active() right away. With Thunderbolt 2 and Thunderbolt 3
>> routers before Titan Ridge reading the consumed bandwidth then fails
>> and we tear down a tunnel that works fine.
>>
>> Fix this by calling tb_dp_dprx_poll() for all DisplayPort tunnels. For
>> the routers that are not USB4 or Titan Ridge it reads the DP IN adapter
>> with tb_dp_read_cap() instead of waiting for DPRX. This returns
>> -ESHUTDOWN while the control channel is stopped so these tunnels are
>> put on hold the same way. If the read fails for any other reason
>> nothing changes, the tunnel is marked active and tb_dp_tunnel_active()
>> deals with the failure as before. With Thunderbolt 1 routers the tunnel
>> is already established and there is nothing to read so they are left as
>> is.
>>
>> tb_dp_read_cap() is moved up for this, no changes to it.
>>
>> Fixes: d6d458d42e1e ("thunderbolt: Handle DisplayPort tunnel activation asynchronously")
>> Cc: stable@vger.kernel.org
>> Co-developed-by: Sanath S <Sanath.S@amd.com>
>> Signed-off-by: Sanath S <Sanath.S@amd.com>
>> Signed-off-by: Basavaraj Natikar <Basavaraj.Natikar@amd.com> 
>> ---
>>  drivers/thunderbolt/tunnel.c | 101 ++++++++++++++++++++---------------
>>  1 file changed, 58 insertions(+), 43 deletions(-)
>>
>> diff --git a/drivers/thunderbolt/tunnel.c b/drivers/thunderbolt/tunnel.c
>> index 787ff53be5f4..8f60c349cea7 100644
>> --- a/drivers/thunderbolt/tunnel.c
>> +++ b/drivers/thunderbolt/tunnel.c
>> @@ -979,6 +979,38 @@ static void tb_dp_post_deactivate(struct tb_tunnel *tunnel)
>>  	}
>>  }
>>  
>> +/* Read cap from tunnel DP IN */
>> +static int tb_dp_read_cap(struct tb_tunnel *tunnel, unsigned int cap, u32 *rate,
>> +			  u32 *lanes)
>> +{
>> +	struct tb_port *in = tunnel->src_port;
>> +	u32 val;
>> +	int ret;
>> +
>> +	switch (cap) {
>> +	case DP_LOCAL_CAP:
>> +	case DP_REMOTE_CAP:
>> +	case DP_COMMON_CAP:
>> +		break;
>> +
>> +	default:
>> +		tb_tunnel_WARN(tunnel, "invalid capability index %#x\n", cap);
>> +		return -EINVAL;
>> +	}
>> +
>> +	/*
>> +	 * Read from the copied remote cap so that we take into account
>> +	 * if capabilities were reduced during exchange.
>> +	 */
>> +	ret = tb_port_read(in, &val, TB_CFG_PORT, in->cap_adap + cap, 1);
>> +	if (ret)
>> +		return ret;
>> +
>> +	*rate = tb_dp_cap_get_rate(val);
>> +	*lanes = tb_dp_cap_get_lanes(val);
> 
> You can make these optional but if not..
> 
>> +	return 0;
>> +}
>> +
>>  static ktime_t dprx_timeout_to_ktime(int timeout_msec)
>>  {
>>  	return timeout_msec >= 0 ?
>> @@ -1015,9 +1047,26 @@ static int tb_dp_wait_dprx(struct tb_tunnel *tunnel, int timeout_msec)
>>  
>>  static int tb_dp_dprx_poll(struct tb_tunnel *tunnel)
>>  {
>> +	const struct tb_switch *sw = tunnel->src_port->sw;
>> +	u32 rate, lanes;
> 
> .. these can be declared inside the block below:
> 
>>  	int ret;
>>  
>> -	ret = tb_dp_wait_dprx(tunnel, TB_DPRX_WAIT_TIMEOUT);
>> +	if (tb_dp_is_usb4(sw)) {
>> +		ret = tb_dp_wait_dprx(tunnel, TB_DPRX_WAIT_TIMEOUT);
>> +	} else if (sw->generation >= 2) {
> 
> u32 rate, lanes;

OK, will move them into that block. tb_dp_read_cap() then stays as it is.

> 
>> +		/*
>> +		 * No DPRX done to wait for but this tells us if the
>> +		 * control channel is stopped. Any other failure is left
>> +		 * to tb_dp_tunnel_active() as before.
>> +		 */
>> +		ret = tb_dp_read_cap(tunnel, DP_REMOTE_CAP, &rate, &lanes);
>> +		if (ret != -ESHUTDOWN)
>> +			return 0;
> 
> But should this return just ret here, or convert it to -EINPROGRESS?

Right, with 0 the work is not queued again and a failed
read is only noticed when tb_dp_tunnel_active() reads
the consumed bandwidth. I think converting it to -EINPROGRESS
is better. Then it works the same way as with USB4 and Titan Ridge:
the read is retried until the DPRX timeout and only then the tunnel
is failed. In v4 I will drop the early return so that the switch
below handles it.

> 
>> +	} else {
>> +		/* Thunderbolt 1, the tunnel is already established */
>> +		return 0;
>> +	}
>> +
>>  	switch (ret) {
>>  	case 0:
>>  		return 0;
>> @@ -1044,16 +1093,14 @@ static void tb_dp_dprx_work(struct work_struct *work)
>>  	 */
>>  	mutex_lock(&tb->lock);
>>  	if (!tunnel->dprx_canceled) {
>> -		int ret = 0;
>> -
>> -		if (tb_dp_is_usb4(tunnel->src_port->sw)) {
>> -			ret = tb_dp_dprx_poll(tunnel);
>> -			if (ret == -EINPROGRESS) {
>> -				queue_delayed_work(tb->wq, &tunnel->dprx_work,
>> -					msecs_to_jiffies(TB_DPRX_POLL_DELAY));
>> -				mutex_unlock(&tb->lock);
>> -				return;
>> -			}
>> +		int ret;
>> +
>> +		ret = tb_dp_dprx_poll(tunnel);
>> +		if (ret == -EINPROGRESS) {
> 
> Because otherwise we don't re-queue the work?
> 
> I already sent my pull request for v7.5-rc1 so you have now time to make
> full test round and get this sorted before sending next version.

Sure, we will do a full test round before sending v4.


Thanks,
--
Basavaraj

> 
>> +			queue_delayed_work(tb->wq, &tunnel->dprx_work,
>> +					   msecs_to_jiffies(TB_DPRX_POLL_DELAY));
>> +			mutex_unlock(&tb->lock);
>> +			return;
>>  		}
>>  		if (!ret)
>>  			tb_tunnel_set_active(tunnel, true);
>> @@ -1287,38 +1334,6 @@ static int tb_dp_alloc_bandwidth(struct tb_tunnel *tunnel, int *alloc_up,
>>  	return 0;
>>  }
>>  
>> -/* Read cap from tunnel DP IN */
>> -static int tb_dp_read_cap(struct tb_tunnel *tunnel, unsigned int cap, u32 *rate,
>> -			  u32 *lanes)
>> -{
>> -	struct tb_port *in = tunnel->src_port;
>> -	u32 val;
>> -	int ret;
>> -
>> -	switch (cap) {
>> -	case DP_LOCAL_CAP:
>> -	case DP_REMOTE_CAP:
>> -	case DP_COMMON_CAP:
>> -		break;
>> -
>> -	default:
>> -		tb_tunnel_WARN(tunnel, "invalid capability index %#x\n", cap);
>> -		return -EINVAL;
>> -	}
>> -
>> -	/*
>> -	 * Read from the copied remote cap so that we take into account
>> -	 * if capabilities were reduced during exchange.
>> -	 */
>> -	ret = tb_port_read(in, &val, TB_CFG_PORT, in->cap_adap + cap, 1);
>> -	if (ret)
>> -		return ret;
>> -
>> -	*rate = tb_dp_cap_get_rate(val);
>> -	*lanes = tb_dp_cap_get_lanes(val);
>> -	return 0;
>> -}
>> -
>>  static int tb_dp_maximum_bandwidth(struct tb_tunnel *tunnel, int *max_up,
>>  				   int *max_down)
>>  {
>> -- 
>> 2.34.1

