Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797330050;
	b=W84QxBd/A41/kVNBiFDEcZUIoQ2q/o6x9Q+iba/4tscLfU3bgtFxqkj9GOBd2v0njdJ4
	 FPoDF20M9xk90iahSA2SVIsIKgtQAY3JSMnzmSK4U6QYXtTyK9FTet+72sg3Lw60gUMbc
	 4VuRvP4UT1OsuDjM3Yd7cucsHZdMSVrmlY0hDwyUrRe637/QMMHpb8yXUL2/a5/h+Ptm2
	 o5GW3XSxUcgb6inTxYAEDEn2dwg7ZzBkZAtFDKdEgmDlqsut5eZmzf7pQIWUmm5JT6Crt
	 iFk0iEHBQybo1OVK7eOEDM1jz9+k9gFYQMuvWqydApWgEdp61sWa99+qPybGXCppIVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330050;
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
	bh=OeJRW8AaCRBSpacEFm8JMaOkr7De8Ag2xvSa2Q2UR1o=;
	b=C93DaPLXMdAQd15+Ec/E9gi3A/KSChjwNAVoP15SK6G4IbfxJg2mlswQpIn4HrXef3I0
	 R0P8cTM4FuplIaO6Sg27B2MNhLClNucJ0fbLqPlHC9QW/kg7j/ZAnKlq1kMLjgBDhCprn
	 ZtYOiuD0PrH1peE24PoRBVdzFkBORE2MP5iStATfkzmqJphZT2vnH7Tm5wII6gqdwA3yL
	 tRLFvBEUAHwUrUcLCGhs5TwE29MpZQ4oF2rGXm5PdqxYwSy+ZYum6zB9YLWfe8BfUTtdd
	 2FlZ5TUpq4GVGs7rcysfdbuEBf4oZMQicU/xo41frAYN+GhnZDb+SuRWd1rRR2lPROQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Lc1iTMd1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.38
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010038.outbound.protection.outlook.com [52.101.85.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 461A7606A31D;
	Tue, 15 Dec 2026 10:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 461A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Lc1iTMd1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QMA8UZQKCIdlKtXVFPe6OBlI5FMbyev0JHuCpYPF0jTPIkloWY97SS1Um4NVcxxkB/ibTOQ2X8R/4VIB1dM14ACwe4es0de8igavgiMNFLPVth+eEpHzt1jIzZoAwhbUXHKqfrLo2FIc9ma+jFc47dCUCi5HY2qPS2FxRbBZRjWdQ+7yZqGdrEnMAbeIkpQssUS5jZsNxHVkwOYMoLxlCfhzT4wc5VEGOHotZYWqLLKphGIGMi1iI9aehr23Dc5dGWvCIbUa4A9AuQ54wnIlWAIAkNhq3buE30y7GUZKWV+RvhiDhS3NHK46XAlMfYCDrrXb49Izj9r7IVexIf0Q2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OeJRW8AaCRBSpacEFm8JMaOkr7De8Ag2xvSa2Q2UR1o=;
 b=dAbyEduJ9bHt3b3z32JgiMQzpKBc5UT61hpsGm8Tboro00NOzwpx2yW6GAgYgVkF5No1qyEB3+F5bJ+xSTD2eAFyHD3mFAPdtVFf+fpka65SlP172q0DvwdKRLk2/OfI2UPsxCCZVBn8CiCrh4lAgAz45nosZvHVwBHRK8RPu3z419CD4ZhzSWau6J1FyAKdSiIpJEpWn7/Aff8Jo6PEV5zIr/kqjYh+bC9N91agX/TvGOfM3owVZxN9Uhmjfg1Z/xMt5pfz6ahHuzwDGJNe1+K0pBkTZGsc6egqWpsnIkPKqjqTz29AKeGXfIbFonbAN+gr1Rspi8vpM3CmFJSZCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OeJRW8AaCRBSpacEFm8JMaOkr7De8Ag2xvSa2Q2UR1o=;
 b=Lc1iTMd1HVDRl3lgnPkwbnLWQSBIGW5vt+sxUxJpSLfS2xRQlvBVAVrZD38AbWMX//PkUTsIAIq/Emzq6iFbG/Z5Bh1HnvPvqEDufsrt0A0OQZaj9pZ/UAHWqJJxMA6ruFyWbgecEwmKS/4k8CEyjkhIRc4gZJ3jyIo/NyyRjiU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS0PR12MB6559.namprd12.prod.outlook.com (2603:10b6:8:d1::6) by
 SA3PR12MB7902.namprd12.prod.outlook.com (2603:10b6:806:305::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 10:20:48 +0000
Received: from DS0PR12MB6559.namprd12.prod.outlook.com
 ([fe80::3f99:f532:cf6b:ea46]) by DS0PR12MB6559.namprd12.prod.outlook.com
 ([fe80::3f99:f532:cf6b:ea46%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 10:20:47 +0000
Message-ID: <b4dc3a3a-ac37-42fc-bb7b-3b1fc30d9116@amd.com>
Date: Tue, 15 Dec 2026 15:50:41 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/4] thunderbolt: Do not handle DPRX completion while
 the domain is frozen
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Basavaraj Natikar <Basavaraj.Natikar@amd.com>, andreas.noever@gmail.com,
 westeri@kernel.org, YehezkelShB@gmail.com, Sanath.S@amd.com,
 mario.limonciello@amd.com, linux-usb@vger.kernel.org, stable@vger.kernel.org
References: <20261214104633.2490836-1-Basavaraj.Natikar@amd.com>
 <20261214104633.2490836-4-Basavaraj.Natikar@amd.com>
 <20261214152144.GT210128@black.igk.intel.com>
 <03b96eef-b232-4dc2-a5a0-adb8a4fcba63@amd.com>
 <20261215062303.GX210128@black.igk.intel.com>
Content-Language: en-US
From: Basavaraj Natikar <bnatikar@amd.com>
In-Reply-To: <20261215062303.GX210128@black.igk.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0152.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d7::11) To DS0PR12MB6559.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS0PR12MB6559:EE_|SA3PR12MB7902:EE_
X-MS-Office365-Filtering-Correlation-Id: e4b82742-c337-45b1-8bb6-08df5a9515ed
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|18002099003|22082099003|10067099003|261021121427099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261028144727099003|261102123227099003|6133799003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	tJWTBbV2YnaZi/8GBTIwwQrljNbdvOY4KkcLFR+FXRm6Pre9+It3SCJ/Q1QQkZr6LaxEGsPSUaNI74yzWd4iefrbV/zGRJM3Ata91jZjCuAaA4KJEF10tP7x46gIYnsQCtNDPgMa9g+vj8j+Vfu4UT+OUlseNuohBzAsZ0OQf6LfMz6mLTxB4/9lEaPbrHY1zVRPWczI2ERCTFFN+WZqKJNL1Z8l7AyX74yVoo6VLbipEi5gHfLoxGtViE75I4LGZI3F6Alcm/m8lbz2U8eYHwdUiwMRiARAauLKGyXGj7o9FtmtyaRBzRhrzPCaxCf8VxM8VlLofKWSJolOvgDbp+tNuwAILgSGq4ojZKbjW8EiKIwelBRx/228NST/qp7mzV1lUz6c4+ykz90anQ+sop6VQUKdbbSFLfbGzpAIEoJoK/t+Kf/dveOWIL0eyxmkDELx1t5k4ENa2+9u4QnGqM5su89vTebvoRvQm9QlKAbCC3aynETA3A7XculBs+zWugjagcz9QDsJb7FDYyBsOb++4NZdknMYI38KKw6w0gC3RGgVfuQPWLagT1e2kSrJOau1v5LNWEZK6Qrki8ie5HSoMnZsI8l/K1HD8006hW6REvfMO9JAMq4ttmWCHXZMuHAxLyo40rlMh/uOGdmYkYssyuc1Yoy3n2WOXARYp58=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR12MB6559.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261028144727099003)(261102123227099003)(6133799003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?T0lrSVFjalRKSVRGSzhDV1Y4Z3d2M0laRHRmVisvdGtCcDhnL0ZaTWVwZkEw?=
 =?utf-8?B?VUQ4cUNMSGdZYTU3ZEMwVHdLTFhGd3g1djZ0eGRSNkhnLy95NmsySU5nbnhB?=
 =?utf-8?B?NVB2RVM5R0cyMDRWSjlrS2hZem41YVlzaThZZDVqbUhZTktBY21vWnZFVys4?=
 =?utf-8?B?K1FhcEtQWjErNjduVGdvV01PRkVwQ3NNejBCbGFZd2FEV1VreWZFTUhyc0p1?=
 =?utf-8?B?S2ZkcWp2S0F1bDZ1Qng2a0g3Z1pVYk56SGlHbVlVNUY3eDhicEttSjBOcjNs?=
 =?utf-8?B?Qm16MWVwWkVwOTI2VCt0TlBVZmcrd3phT3F1MW51WVJySFpHOUJha09LdHRi?=
 =?utf-8?B?ZmVtM0lWRVJyWFFDVzFxWWtsZUJyS2JJWVIyVkQ2TmVnNWxEM1BrRit3NmFt?=
 =?utf-8?B?Vmp6MlRxOTEzMkZ3OS9YU3VSVTdXMy8yWkNDVVdWcm02d3BxWWt0NXB6ZHdN?=
 =?utf-8?B?Y2M3Y1dBVlVmODhxRkh4MGoweUpiT215alRqL0RvQnh0SVNyVmZpTjdpZU5r?=
 =?utf-8?B?WXJzcVNxaDhjb2tPNjBvOHp4V0RtWWxnckhaek9qM3d4U2tFMVNLUENRVGRN?=
 =?utf-8?B?MHh2TEVPVXNXNGkrRWdSQnZsSjVNaG4xL1o2ZkI1LzhjeGhYdzFYSUFVdW9n?=
 =?utf-8?B?NkJDRHlxYTk3TlZ4UUpKZXY4T254OXo5TkdVbTdKQTc1cEdKdnhYajYwbHBW?=
 =?utf-8?B?UkpJemN0c3lIdW0yUCs2MzVEYUJHWUl2cnlRc1duMFlNNEpsT0pHWWVTNFFN?=
 =?utf-8?B?S2FWVjRtZ2l4VWF4L01wbHpjRWZSMGVwUDB3bW83bkgvd3lpdVBRMk5WMEdN?=
 =?utf-8?B?Ym50eGtVMm92RHBZL3VudFlmOE03Qkh0RUtaRURnL0JtR0lKUVdYMUhPWDk4?=
 =?utf-8?B?aXM5b2IreCtrRUttajNiVkRQYjJkelQrK0pDV1dPL1M3cEIwY0ZyS3ZBQkM5?=
 =?utf-8?B?VzRuNkFPdzYwbCt3c05kVzVnVERvWCtVT0NuOVZvL3dPRURaSDQ2cGppcWht?=
 =?utf-8?B?RVdMaXhWK2FnSjdieDNRR01VN0FwUldlUDQweTNoaHpjWm5EUFhRdHhHQVFV?=
 =?utf-8?B?NUlHelp4M05MRlFXczFrU3FqTS9YNWV2VEYxNERNOFRBWk1WS05nTWNreDlF?=
 =?utf-8?B?TnhnMk1lOUhEMnpVWDQwQXdmOUVISFd3V2ZmaEgxUnpMcU42NURKVzZYZVRn?=
 =?utf-8?B?SDUzMi8rUnVjdjFLWmR0YWc2dHVFV2FqRGZoWTdXWlN1VnppMUFrdE12ZjhB?=
 =?utf-8?B?bWFmWVJnSjQ5cGZGakN5aGZCZWRSaStIclZKaWd3TlQycldMbllTdW5zdlJ2?=
 =?utf-8?B?TzZzZk5VY0lzd3hHNFNObkJuN1ZkZ3cyU3dSMkxPendUU1V5ZXFGdHFyRjBF?=
 =?utf-8?B?TVI5OGNZalB4RjFmeE1WdDZOQ251emlKd29HSTdDS3F0ZWpBL3luREF5L2w5?=
 =?utf-8?B?dVU2bmh3Qmp6aitycHVXTktOeExQTmdacXBUUTRMMFNvWTRMekNYYkNkb1NB?=
 =?utf-8?B?SFd2aUhSa1JGS3VYRGpSWlZld0piYmVRazEyME1vMW8vYUpObGpNYm1IWHAw?=
 =?utf-8?B?dkxZUm1GZ3BmbHJxS1lZTk54MW9UcDY5SXBuVEdaL0ZCdHpTMUdFL2tlZlNv?=
 =?utf-8?B?cWRHUjNVQVhZR0NwdlNPVHpjTnY5WU9kNGlSaG9lNGZMMENwc0NveWo0SCtU?=
 =?utf-8?B?dlJmRVdRNFVWYVJlakJQRXN5ZmJhYXdPSElFV001VzdKeTFKdjIya1BlM1VN?=
 =?utf-8?B?UjFiRUhiVVV1N0liWTk3d2ZHZVErOUFYM1pzMmFGMHd6a0tjV2NQVUJjcDl0?=
 =?utf-8?B?S3ZXTHVZcXlWc283NWJRdHJOU1QzeERvM0dQaVNXRHY4djFIVy9lQ0grN0t2?=
 =?utf-8?B?K0pvQlpucWF3TmszNzU3Y2NvcDc2ZjlqM2ZRQ3JpNzNKVGRVKzFaZWlna3hR?=
 =?utf-8?B?SVlYNUFBL3VLQVF0ejU4anpqTEMzYXArdEY1OWtuTHMzNGt3d01UOU1mR0RG?=
 =?utf-8?B?a2ptT0d0Z2dSTUptR0ZRaXA5dUY1dTQwUys2VVl1eG05L2prYjJrMktUKy91?=
 =?utf-8?B?ZkZKU2NkZHp1cXNNYW5xZ2tkY29vcDBzN2s1MTFRVWZWaklMdkFTb0JWcStp?=
 =?utf-8?B?RkljQ1NocHE2QUcvbnNRVzJsaTdLQlQ1dE56WFBrUXlUQXc1NVRidmFsemNh?=
 =?utf-8?B?KzFUdFJMcWN6TUlGMTkxWTlHZ290YzA0QXkrTGxvZ3VzaUFnQlJMUmJhN0J4?=
 =?utf-8?B?eW90NnFYZldadmN2Q0d4OHdmbityNDVRQWtrM1JlSmlsYTRTK0F6TnBIbGda?=
 =?utf-8?Q?OKINgWUC/2mdZSiAdA?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e4b82742-c337-45b1-8bb6-08df5a9515ed
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6559.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:20:47.7255
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YPja7p2HaQq7Ze8X/4YiGA24g5jA9i7l7oa+EBvKJ9DppWwUxqaBsIggcUIqJaFfIFuTiOHVcvLae9bljZQdxg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7902



On 12/15/2026 11:53 AM, Mika Westerberg wrote:
> On Mon, Dec 14, 2026 at 10:14:06PM +0530, Basavaraj Natikar wrote:
>>
>>
>> On 12/14/2026 8:51 PM, Mika Westerberg wrote:
>>> On Mon, Dec 14, 2026 at 04:16:32PM +0530, Basavaraj Natikar wrote:
>>>> tb_freeze_noirq() clears hotplug_active and the control channel is
>>>> stopped right after it but the DPRX work of a DisplayPort tunnel is not
>>>> canceled. If the router of the DP IN adapter is USB4 or Titan Ridge the
>>>> work keeps polling because reading the adapter fails. For the rest it
>>>> marks the tunnel active and calls tb_dp_tunnel_active() right away, so
>>>> the callback can run while the domain is frozen and every access to the
>>>> adapters fails.
>>>
>>> What you mean every access to the adapters fail? During the hibernation
>>> snapshot we briefly stop CM activity but when it is finished continue. The
>>> hardware is accessible all that time.
>>
>> Sorry, that was badly worded. The hardware is accessible, the driver
>> just cannot use it. tb_domain_freeze_noirq() stops the control channel,
>> so until tb_domain_thaw_noirq() starts it again tb_port_read() and
>> tb_port_write() return -ESHUTDOWN.
>>  
>> Your commit 2794d3a2040e ("thunderbolt: Reset topology after
>> suspend-to-disk") covers this for the routers we poll, the DPRX work
>> keeps polling until the control channel is running again. If the router
>> of the DP IN adapter is not polled (Thunderbolt 2, Thunderbolt 3 before
>> Titan Ridge) the work marks the tunnel active and calls
>> tb_dp_tunnel_active() right away. If that happens in this window,
>> reading the consumed bandwidth fails and we tear down a tunnel that
>> works fine.
>>  
>> We have not seen this happen by itself, it came from the Sashiko review
>> of v1. On hardware we could only trigger it with debug changes that run
>> the DPRX work while the domain is frozen.
>>  
>> What would you prefer for v3? We could let the DPRX work check whether
>> the control channel is running and queue itself again if it is not, for
>> all routers, so that tb_dp_tunnel_active() only runs after thaw. 
> 
> I prefer we do the same as for USB4 without actually reading the DRPX done
> bit. Something like tb_dp_dprx_poll() is called for all DP tunnels and it
> then checks if it's USB/TR or not and for not it calls tb_dp_read_cap()
> instead. That will return same -ESHUTDOWN when control channel is down so
> we effetively "hold" them as well. For TB1 the tunnel is already
> established, no need to poll anything.

Sounds good, I'll do it that way in v3.

Thanks,
--
Basavaraj
