Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797262660;
	b=wG6X0kOAZz4zWtcs3K3CLhtKjSwrLy+Uf7sxNbV+dMQ3Xa9KLm5gzyNJs6aW3+Ivm6JX
	 Op+bxDCN9vSnBSxfWeVkSbnnfQHBqa+yflLzsiUDTmEbF1l5e/XJmI8nMrETOnhpG4xQH
	 xPw3PCQOSP1gfAb1wZNi75u8ri/mYkJoJYoLc+zMUhG/GbCJcz6y8bAodv/84AXJosqeV
	 OAsQ/LUyGKGrOvz54xG6FZu0RGu3Vt+2f1wZHF4obMH+KU64M6gPTViFYlphz/1zXW8Ps
	 1W3O38/sILDQ9iTEQ+fGU1Tryg6SfXkA81lRqLtJ6hyOnBjg2bwfA8VSR7RsMm4fg5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262660;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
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
	bh=9MiK2npNFnJYJek8beoJ07CTy2VuWTN7c91Qh8bUTjw=;
	b=r55oErakej5NZEVM8eswMdLBnZeU8N1sYf7rVI4C3hryO41Z+fZ2vvAp0R3PVirO6n6v
	 jnTp6/vJLhPF8jhghnS7U8tvdM1BgL056qohhhyaNW6dRv3UoDaOc2tc1YE4MoY2Snvmc
	 yTZtqVQIcfFPSBoJER2bO8U7e+WGDn/FKcwh8H7sHDFBWbKvl8MWf6BemLmkaTBpv6srV
	 E4JRHZLXylcTlLqpyzDcney5S2gj8dfbCpvLtOumtHgH/dq6lom25kwPmqvxax3IqWbAl
	 252e3hBTN/c2oYf/UJmVnTqfp56O9AWKWGULcBKp0f3LjW3vo0Ei3ywDBbtCo1pBOqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mf2TNUrX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.46
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010046.outbound.protection.outlook.com [52.101.85.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57872606A327;
	Mon, 14 Dec 2026 15:37:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57872606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mf2TNUrX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AQXI2Y/sQwUtkkUkgJlEc0BHu+91rDpsqbY53xy/j/v4JyzohLSxiwdaU0vwlQsMwyNWVf44uJdKvfvll+BAMq6LvWbe37vp/Df6zYujJgyo1fyGiv0YGaD9All8OksHOggeC3yaguQFw12sPvKfvDuj5MoOBNzD3r4lRCmd7aRgAgPgElMKMYm9kC2UiNWpNCBRafMQtHOsTgexaPoCbkUPCX5+yNImgBPH1r2gBOnVElnuNQtgW/MTOgz39oKk1SlQJkrpnapUuG1Or54rRcqWiIemRcPh5uNjH2mt3rl6igiI/NtE9BdGfvoluF6IMod5HF3XdE46G92EFaJMXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9MiK2npNFnJYJek8beoJ07CTy2VuWTN7c91Qh8bUTjw=;
 b=NIjeIvzuH6aPYvhTmgUkTxRNWpA9RT4acvxjUZQ0PNnFO/Wgyep0hmhEGcTbGkPhwlu3HlRiolngsD59R8YWrOYI8h6WNxMLYzZReM5/LhLBapCwukFFmSwyRB+zkEKb97WVfNbEM3fP7wMBS5Caf7HhRu2pG6W60VARb032ftfC9pMSXawjzCv42wSX4SePWxxtl8yiahrOp6k2N0d4F3jKrvJBBdPkCorP2ukwirO8Azcz9QVsrDnoESnaZFOn/yaSbkrFFUPWYfpSUXYTydJSbRVkzrZHegShFakghBOLk7WTnxuDngqNY6LzXoONr7CONc4v3mhsAsvbEw3OXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9MiK2npNFnJYJek8beoJ07CTy2VuWTN7c91Qh8bUTjw=;
 b=mf2TNUrXY5sv4jkU0QSrk/kZoGn59n6gWUg+W4iDiT0Jo3hUBJ1ZQ6hDUkOrHOyIh6urovgS5fCObmMa86N0P/CBBSe5yTjqXd4h5156ogMU9qftgzps8J9rR1AVXl9MvKcFB8UpZQODAf+VDz+U3buKjgk5QeYcqpjmXmGkJWQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 SJ2PR12MB8692.namprd12.prod.outlook.com (2603:10b6:a03:543::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 14 Dec
 2026 15:37:34 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 15:37:34 +0000
Message-ID: <b7558f88-c555-43cd-80ef-9a0b3182b3b8@amd.com>
Date: Mon, 14 Dec 2026 09:37:33 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/4] thunderbolt: Defer DP tunnel creation while DPRX
 is pending
Content-Language: en-US
To: Mika Westerberg <mika.westerberg@linux.intel.com>,
 Basavaraj Natikar <Basavaraj.Natikar@amd.com>
Cc: andreas.noever@gmail.com, westeri@kernel.org, YehezkelShB@gmail.com,
 Sanath.S@amd.com, linux-usb@vger.kernel.org, stable@vger.kernel.org,
 Mario Limonciello <superm1@kernel.org>
References: <20261214104633.2490836-1-Basavaraj.Natikar@amd.com>
 <20261214104633.2490836-5-Basavaraj.Natikar@amd.com>
 <20261214152546.GU210128@black.igk.intel.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <20261214152546.GU210128@black.igk.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DM6PR02CA0118.namprd02.prod.outlook.com
 (2603:10b6:5:1b4::20) To DM4PR12MB5867.namprd12.prod.outlook.com
 (2603:10b6:8:66::18)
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|SJ2PR12MB8692:EE_
X-MS-Office365-Filtering-Correlation-Id: 7b11c00e-682e-4fc2-84f5-08df59f82cac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261022075727099003|261102123227099003|261028144727099003|261009223027099003|6133799003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	sjqyUJ2t6YpG85xbOZSd9hbJ3NfW20gLUxmS2EuA2U0mBjWIJkE4hLJwP9nCFNNMGRD17ARJkaErTll5X7274EgRiSx5O00KyKXiz2WC0CIsE6gt1n65xsbI0y9pWgS3WQYA8obDRRTb2FqsOoR99LjCVXxknCk/RiZUqZlDJr34x1EBd6RhQze85leX+2eHowrzeboCQYFFDpBgebcguVGJQAsbzbBYcvowk8HYft9H4IFW+w99orws7rWsU53klzEfJuAOMGSBI86hHDHclooFGBVP5taixydOTbUHC7ilA+RUoS34sUFw3E3xzMIJI/qwamLvGNyQNO7mEu7qxra5UXFc1isG3IBQ1HpmxFEgo9h75R54anNcc3v4p4Li8hswvnH+hqDljsQPp7eCOTI25QgPcWjFLP8pXHvA71tCzXCYy5h5i/j9PZ5kGLJnYVBEAt/tnC0zj4EETdaA6mPgdUKrMUKw6ZZ+igPAd+dsBLHPw+rd96V/2yg3MBtZNKAAOebLQn0B+wDpRkzEgicIlj1rptBjSO8LSn9krVMyaDDQzgq16JHtOq2fM+kSMmxN2PtKbeUV/p4sIPpacAu/C2dnUdPugcTXjKDHfqU+MzCm2F15XFXbIwzYbNQ0ecaWyt2vuU6crs3ITXPdm9yYJrUwu3gB+kxOLgQDTtc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5867.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261028144727099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MG9oZXVMZy9xRHVMRTJkbDhXWld6d2NEbGZGL2dUVW40YUxVTGV1Z3BDbVJO?=
 =?utf-8?B?eUVCYWFUYTBOeGhsdE0rNnVkNU1OMG5zaCtiMWdQNERjOUFGdUJSc2wxVTE0?=
 =?utf-8?B?dWRvcVpyU2szTHZjbzJpWTBTZktCTE5tSndTVUYyK0s4MCtUR2NMZDRmRlZ1?=
 =?utf-8?B?S29McVNaUWQ4eTBiM3hiVGU2M3E4N2o0WDFxblNPak15azVuRGVKY3plajZ1?=
 =?utf-8?B?OUtMUk9KdHlya0xZSFlYL2lkdSsxZzF3N0hBc0NadE9XaEZJYVJoNVRrYmRQ?=
 =?utf-8?B?Rk5iVUZ5d3FXZWJteUM3OHhZOGZzV1JQWEJyRXhhbmNzS1lTUnh5NCtLdmFN?=
 =?utf-8?B?VkFiY2syK0NzdEwwK0Y0cDlORkhqWFkrc2hqd1VWcmhLRkVWMkFzdzdkRkor?=
 =?utf-8?B?WVdDSG1SU3pZMDRSSHZwZ3BwWjNZV3hPT25kRnFoL2h1UmJwc1lOSWdaNzgx?=
 =?utf-8?B?UmFscEorOERFQ3RZdWE1cUZSN01XeFlUQ0JWM09kOGtxWGoxQm9DREdEWHh2?=
 =?utf-8?B?a3Z6MDkwQis1azVub2RWUGprSkhPdUt2aDZMZ2kwTzR0QU1kMy9ESmwvTmJ5?=
 =?utf-8?B?aFYvcFF2UEUwb0d1RG1qaVNmWGdaaktCNFN2cWhrN2F4bjNQVHlFd2hkNjN0?=
 =?utf-8?B?enk1VHdOVTJKTnVldGphUHJ1M0h4UjdpWlp6V0w0QWxKMm9HVVdlS2tLQTJ0?=
 =?utf-8?B?dVdzM2FLUmVDRDk0SlU2YlM1a2RTcGFueFJXazN4eTVTNExJekxHaHlwMng4?=
 =?utf-8?B?TFBFcU00QjljdjJqQ282cDE5NGlzQmlZN1U4bnh2UGMzNndDZ25qcktYTFdr?=
 =?utf-8?B?TFUyTE5iRDFyK3Fid3V0dGxNdHU5cC9kalFXcXBKeWRoMGRuZllJZ09nTWlr?=
 =?utf-8?B?SmFFQzB2Ui85K2k1U2ZGd2JmNFREejZ1SGNMcjlSa1NKVFFYU1NiRVNLbjVW?=
 =?utf-8?B?aldSaDVHVkFaYVl4NmppZVR3Vi83MlgrZ083OFhKM2x6cUhkQ2YzdENNUjkx?=
 =?utf-8?B?M2xwNHlCbFc3cDFWNExrb1plNjBvVVpEQUFEM2pwbDFINVFIQTlCbVpVTXdI?=
 =?utf-8?B?OXppYjNnWkNpVGRHNGN1aThkRDNNaG9Zd3ExczFBbVdTWTdQd1NrY1NCbzRt?=
 =?utf-8?B?b2ZkZGtuWHVEenkxc3NtYSt6ZlpkNmY2bmpJeEFpWlhTaG1WQVZsVHNNZUZz?=
 =?utf-8?B?NFMxNHVRK0YxN0FrSDlCRTdzVEVTMkdXSXgrTjUxNEcvQ1g4UWJUVm53QS9B?=
 =?utf-8?B?M0craS90RndXOHNXSnFyaFpkK3hTYTlwMHRZQkdEUTlXcHliQ2lLa0l1Rm43?=
 =?utf-8?B?bHA2WE5PNHhaamZ3aGZnOU9JVk9jUXNuTitVZExjeTFESlRpZmVEU1RtSTll?=
 =?utf-8?B?V296ZlFhNC9yZW5FN0lxWjBremM4SmkrUWw0RWt2YXVJNThJZjBWbDlBWHVL?=
 =?utf-8?B?T1VnZlh4Zk80V3dCc1Fia3NRNG1kVUJtaTEyOWZ4S2Nsd2pPOEZaUnd2d2hh?=
 =?utf-8?B?TXNXWnNIUzJodmtlcmxCLytkbElQYXdLVmxYbU5jZHF2V2hjUWNId0lGUE84?=
 =?utf-8?B?RDdyYjZaSFpBTEE4RlBmekVYaUxwQzdEa0VKVzMwbXBKcFpCVWdTazBra0pD?=
 =?utf-8?B?TlJDQjNJaVI0ZFBQS0tvUCtFTTVtMER3bitPMjhIeUYybjU3dk1iYkJSeDE0?=
 =?utf-8?B?d2U3NUVLU3NEUWFjdnNldEdOT1NFZmpmcW9kU2hrWlQ4czdXVERYUnhhY1FJ?=
 =?utf-8?B?WDdBNjhXLzgwakhZVmxCeDNaWXVRTjNBZjRpY0VGT0NYNEJmMVd4NnFoTzVK?=
 =?utf-8?B?eWorUXVOQXpoSk9nbktEMWxzeW1sb0tWOW1ZMHYrd1lnNkF5RXh5UHpheHls?=
 =?utf-8?B?NzViaWQyeVQybGRJbEdpcWMvK3ZDdEtrVEFZb2JLUEtLU3VWWG9aUnp3VkZB?=
 =?utf-8?B?SnNNcU8vdUUvZmhYeFFsRUF3Y0t2WkZMSmhNODY1THpvTlRmYVlWd25qeS9X?=
 =?utf-8?B?dlZFMmtKM3hsaCtDQlo1WHdqUlBQbXhhSjIrSUZaUnNlZ0Z5ZDFwak5LVnlQ?=
 =?utf-8?B?T00wRWdGdGVRK3lWejNuaDM3R1Yycm5vYVl6MHF6K0U1ajJmRWZ5RVVtKzRL?=
 =?utf-8?B?MEF1SFdxQ2djSmNDY3hqS3JzNEVWY2w2TEVLaWo0bUpyWTNrWm10OHYwcHJ6?=
 =?utf-8?B?ZTI3bi9lalRMcEFGamE5Z2c3OWdBSkZGeTdITzg5d01xNWFtVCtjWGRhTUhw?=
 =?utf-8?B?SThVN2w3RkM2TERvaXFHVkhqL1JXbkhHZk1mQ2d5TUxvZEw0Y3Rmbm1zVVYv?=
 =?utf-8?B?bk5veFRxNExETmZLQ2ZKSWtteVdRd1hqeERmd2Nxb2JLWTNGRjdtUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b11c00e-682e-4fc2-84f5-08df59f82cac
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 15:37:34.7500
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9ttGS7tryoh0Kgr+CF3HI1u02oxnNtCchwGTQV0XC0zwsWw6HIHyZGASSpLBfRtOy7JoIhpomT1sHTUYjzI70Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8692



On 12/14/26 09:25, Mika Westerberg wrote:
> Hi,
> 
> On Mon, Dec 14, 2026 at 04:16:33PM +0530, Basavaraj Natikar wrote:
>> Since commit d6d458d42e1e ("thunderbolt: Handle DisplayPort tunnel
>> activation asynchronously") we do not wait for the DPRX capabilities
>> read to complete anymore before the next DisplayPort tunnel is created.
>> However, until the read completes the tunnel consumes as much as it
>> reserved initially, see tb_dp_consumed_bandwidth(), so a tunnel created
>> in the meantime may fail or end up with a reduced rate even though
>> there would be enough bandwidth once the first one has settled.
>>
>> For example Apple Pro Display XDR has two DP OUT adapters. On a 36000
>> Mb/s link the first tunnel reserves 25920 Mb/s (HBR3 x4) and consumes
>> 17280 Mb/s (HBR2 x4) after the DPRX capabilities read. The second tunnel
>> is created while the first one still waits so there is only 10080 Mb/s
>> available and it is reduced to HBR x4. If the monitor ends up using
>> that tunnel it cannot be driven in its native 6016x3384 resolution.
>> Once the read has completed there is 18720 Mb/s available and the second
>> tunnel gets HBR2 x4.
> 
> This is exactly why bandwidth allocation mode was added - the GPU driver
> can then, once it has figured what supports what, dynamically tune these.

Right.  The patch distinguishes between the two.

If dynamic BW allocation mode is supported by the HW then it's used and 
bringup of tunnels remains parallel.

If dynamic BW allocation mode is not supported, then serialize the 
tunnel bringup.

We confirmed this on both sets of hardware (HW w/o vs w/ dyn bw mode), 
and we also confirmed this is how Windows works too.
