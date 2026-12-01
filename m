Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796126189;
	b=OXQVRyi+2bhljuAAD3to/Hix3JUi8B8MCDYbZGYvNXjkyqC0XfRgUR7C92tLDeVVSoCu
	 d5BILhW/oUDBFmfj8Eyh8HNStGppjdCHFxPSLIkgzkBc49PSQk8wr+If2yLICrpWS0Bvm
	 hnCznSC/JQ3yAoA7oEuDpJMGzcF9UK8bxT1TzkMUKdBQKru6JGdEJC/G6hoMgT5mBKsbw
	 pzIubg2iUdMUHdhjrg9vFq/eEjSQ7WbMrFBK18KsOO+mvdAzUbP16QXf3R4oNNRl2fQf1
	 N8eNNlBxnLGYlrdtLOQMDKfvX7/1Pac7dLMwX9C1uM2DYwpPxx/EkYvJI9AoY2Rr+Fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126189;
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
	bh=MTFaJ3BACtQsjVjJvxZuZtKYWF85ljsFWhmU8w6LmRo=;
	b=fekUHCbx852Ibwlcvik8A9zvO50PvjsbRgA6ceApUW+Wk/VSxkTrFwiYeK+jcPDh3l0W
	 GRrdfIfVc3vIPqY+G3XB1ATdKO+QRUyyMsvK8iW8NWcKW2Ltt6ttdMTOWYTofultjy402
	 +8X9bGiNxX1xsqah7AQOUn0Q85c460xLUOJdekEyiNdumu/MKiNFkZwff180ZtSYk6ly8
	 qJg58pUfrr+OK5gb2tySXpT1pThDNmC0PJGiHxaVxsz1jDmvjuoP738eln9Y/LuVUHJjj
	 CwxOpo0b8Gp/GFoI4NOGB6SjWIgcgM1j8irco3u+EPwSYVdYGhqBrJr44s32WRU3OBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SRe0mphQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.30
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010030.outbound.protection.outlook.com [52.101.46.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11A3B606A31A;
	Tue,  1 Dec 2026 11:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11A3B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SRe0mphQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DhnnrKXV3Xuk4aAsAUlXOJ3LjnV2wgxQg2au8A7vR6JfIEuy1MXi9soNXQQumDNaSIHRFk6l572qy5UYjfvhzSqJt/oDEdjRAgYsS0zMP+C9Nf8HHEARWkcxUGPsZE8LnE0/U63IwD03EGVWmQGt0mWeBxpJniemWobEgN6R4yPbUNh5PXLmvmCJoIrASvyOfa2p/rgxnimfi1ChKKBrnOdUQa80uhxFMiQR5Szw+ZSfyYR/NDWiJB3r28UA+yfS1Z/EIKP3pqlXfV9W0hIZksKJXfZ7JdC07U6TlYsgl7Z3gSM2jsMaKDgv6SWSki8TSyfd/aNBSesZ4cbWiGHx7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MTFaJ3BACtQsjVjJvxZuZtKYWF85ljsFWhmU8w6LmRo=;
 b=UrAEmXrFTSUwjHnomm4aYdsB5GVdsmK/2UAOI5D6FNHCrrNYKQnpoSDru83s90zvkHX321qpyvlyJhDQQUfFWlQ7Xipq68FpBlV3MSfAp+HfxT9z8Uis37/sM4rxbzH3ReKO7SZdtlY97e8v0ou0ogvXpknVhqU3dNSGOmOHtNMp4bxI3PEhBRL5Hgss0eBGM+Dyf/FR5LS2Dci/GTJUZS+5fhPivIl3K9qFVIdQneZMc+bcZ4lKWBArIL6Os2C5K8N//Z85VfN6uhnMSDW1Nqs7gGpUXcGKdRlbzFSjxs7JoNYKq8DQdD0T1s/Oe94RIdFcgYXOf5ZgMeJGWX9eeg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MTFaJ3BACtQsjVjJvxZuZtKYWF85ljsFWhmU8w6LmRo=;
 b=SRe0mphQLaq+xWixVtK5Wn8g6QS5QMDuoy8QLuvn2l/4Z5RlcQWT6VtZ2/TH6eTg/O/YsH9ykUySBrcENGnJCFcCNCCb+h7TYAkX70gybwBf8OEZWsUp6OsaY5v8RtjcMceaSTvvx20Yj5/93yuwbdHZzb0BgsJdl3FqIfPK06kg+4B8/nBgku/1bMvKeSOGkPIwHIscZU19fLbJD3QdAJ8F2DW3FYpQStukZ6kYNf+0YLJEHi6qLBfw55/Ch7JbF6AsNXPuwntbBTBs4GojKKTiMK3nYzW0+iHMoFR2oTyrCrP4uG3ybncOtq/eIlRBPhtjYChLX7eTKWJ2kmb6Cw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH8PR12MB7110.namprd12.prod.outlook.com (2603:10b6:510:22e::11)
 by CH3PR12MB9430.namprd12.prod.outlook.com (2603:10b6:610:1cd::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 11:56:26 +0000
Received: from PH8PR12MB7110.namprd12.prod.outlook.com
 ([fe80::736a:e1be:ec64:5740]) by PH8PR12MB7110.namprd12.prod.outlook.com
 ([fe80::736a:e1be:ec64:5740%6]) with mapi id 15.21.0662.004; Tue, 1 Dec 2026
 11:56:25 +0000
Message-ID: <6eaf09ad-07f0-4926-add0-177f5f91e31d@nvidia.com>
Date: Tue, 1 Dec 2026 11:56:21 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] soc/tegra: fuse: Read the platform from HIDREV on TF-A
 based SoCs
To: Alexander Schwankner <mrmoor4@googlemail.com>,
 Thierry Reding <thierry.reding@kernel.org>
Cc: Kartik Rajput <kkartik@nvidia.com>, linux-tegra@vger.kernel.org,
 stable@vger.kernel.org
References: <20261130220842.95038-1-mrmoor4@googlemail.com>
From: Jon Hunter <jonathanh@nvidia.com>
Content-Language: en-US
In-Reply-To: <20261130220842.95038-1-mrmoor4@googlemail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AM0P190CA0018.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:208:190::28) To PH8PR12MB7110.namprd12.prod.outlook.com
 (2603:10b6:510:22e::11)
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
X-MS-TrafficTypeDiagnostic: PH8PR12MB7110:EE_|CH3PR12MB9430:EE_
X-MS-Office365-Filtering-Correlation-Id: b6dca30d-f56b-47fe-4950-08df4fa22071
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|5023799004|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261022105027099003|261021123027099003|261102123227099003|261028144727099003|261026121527099003|261021121427099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	Hm2kj4t44tNx1KsylwZpZMgn/MUC2e6FEXD1TrWbYLoIAedMpvI2EUmWtUCkY1DhFV0FJUViccVmm7zRvf1W1upRbuBrrHCpv3CO4/1i+xIswRnStmgLHgqOuzWHxB0IZPOHoYww7D3IKRmwLHV5hr5Tc4/05S5Dw+54fHg1snQaEZsCpxaid/ULcKoOwhOOse2bdwPIGT3vFS2sf6R2/hf3zl1LM6+zH7bmPd9/vDtiPbTJJZ26fb3piqO2ZA3UW4khhIDvW80WoHH8OsZiLCgx+u8tsyBNdf8Ki1dm8p8mcuy5r73gQxjzMuU4AieHAhdcKbwNeL/ROxdtx2Xfsq1Sz3wvdsgAC0YsUmihlSPmyiWvIWUD0HzQKqGemVq0y2HrQ5/A3OuVBYkzpZrJK56VbQxE4vcMF+ApnA2iOCFdQRCzfZAnzsWOjHH7GXK7HAzcuMqFWHLXZ/R2JTv2N9d3xhAkDOP0w/qpAwREk3787ceBzOTzWSnSVbSLuJUGHtsRp63fvsRu/8o7cn1o3McRNDbuAy3oam92FGkQpaHoP15MVOrIkiKRO/2EBvqprDz8eko4fEDgcBvtFCrQfbToAvBFsAR1WUpODYPyR2rmZYDaDbxAYCh5GiQvIGhyMp8pCT81+uW/XIY12w5qZAGptb0hgO8GLKx+nSPvWJQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH8PR12MB7110.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(5023799004)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261022105027099003)(261021123027099003)(261102123227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MURoYXFjRzRtYm4xU01wY25hUHVTY3pHZFFndVNXNHJvT3psVGI4ZkUrQzFY?=
 =?utf-8?B?NDdKVzU0UmNTWnBYU3pXQUNyMWxVWUpPNjhSQ2dIWWtEUmZIcE5vWEJGQ0V0?=
 =?utf-8?B?ZFlzN2QvYjRWQWZOV3FsNE9POFpOT3ZxWE9JWTBGRFFOcytHaFd6c0RHL2p2?=
 =?utf-8?B?Rjk1YVhkQThBb3U2djZpNzFxZUpKV3ZuZVllSTN5UEgxV20rOFlrMWtvSzRu?=
 =?utf-8?B?MlRSc0Fla0VnTitiRHBSREhPS0hLQUlIcmtDK0sxR0lZS2JwakNYdFZMWVM0?=
 =?utf-8?B?Q0tLb1hpQU1RRzNROEdTUjdSWkNUM3JyMkwrYUcrMzJaeXpIdEVKS3padkNv?=
 =?utf-8?B?TVJ6VzVSa1phWTh2c1c3aCs5UkFrdHFwZzhlV1ZEaGc5ZWZRUXE0dkFsOXRG?=
 =?utf-8?B?TytDY0lnd3ErM1VNV2FYajh1QjZpbitBczN6RHRuK09DQnBhUXpXOE9mRUJp?=
 =?utf-8?B?aHhUVUtMUUV5aVI5UkNYbjdjYXRjeUw5WVc2b1NsUXJpR0I0Q1JXM05SbFZr?=
 =?utf-8?B?ZUlXZHBYcHlDTlZDSlRybVZPN2NST3ZlS0VmTzEzbVVtaEpTSE5PMmU0ek4v?=
 =?utf-8?B?NUIweVhFV2trYkptRnhnN1NORzMyMmtUVHZUWDhJN0NxTW1HUlkvcEJrVGZy?=
 =?utf-8?B?Z09CajRhOGttVWxxK0k3MzJaU1dUN1libkVPN1NsNHZrSU5pemFiamxXd2lw?=
 =?utf-8?B?WS9ubTZrTkdCQ29FbGFJOTg1dnIwSHlnRkk5ZEpNMkFHRW5LbTRQOFJweUlk?=
 =?utf-8?B?Yjl5bzY5aGd0WHQ0RDdtcFBJNlNYWlorTXRyZ0tUQU5ManN6YXB3Ri9MZ0VL?=
 =?utf-8?B?Y3IrYThkK2lUcnBMRkdqSGVLaTdkT05ESzZxQjFzZzhjcnRpRlBFY2xMdkt1?=
 =?utf-8?B?K0ZXOXN5dE9NQ21XS0gzS0lKWFphMmZJSHRvOGNreUpXRHY3dENYaE4reHdE?=
 =?utf-8?B?NmVnTFlhUWJDVThUN01jZGorLzZQeWxySExLRlplYXNrZStreFMyK3pmc1FT?=
 =?utf-8?B?eW5CalZRVHY1eXBtZ0hiTzY3RGsrczJxVkJXSEs4dFRwdjZObU1EelNzVlIr?=
 =?utf-8?B?N3pZVDJ4ZVhibmZPTVRNVHN0UXU1WWh0Z0hxUmRWNHJINkw0M2RnSjlLWnFW?=
 =?utf-8?B?VUIvTjZ3bE40bGxmNm90QWpaRnlNSVcwa25oaDlucURncVp4UFRZN3k1UlA3?=
 =?utf-8?B?amhMTWMva3BnU2F5a1BSeWhUNUpITmtQVnlOaDVCbW9POFFLLzJuSXlEcWNV?=
 =?utf-8?B?ZmszU3hrbVQzZTNONXV5WmRrSXRIZlp4WDNGcVh0ZXlNNGN2ZFJzaVdXc012?=
 =?utf-8?B?QkZzVHFHakUvOEFmaHVkdy90Y2NmRDJrWkxCNVMwV0gydTQ0Q1hnUzR1NDBm?=
 =?utf-8?B?NktFL1dXejc1WWtRc211WWx1QzN4WUFIbVFwSlc1NEQvYXRobHBYcmp4bWNv?=
 =?utf-8?B?aUYxbGFHbDJKL2F1VDl4N0ZjVHhsYjR4QnBBdFQrUE5vZGpjR0F0YWhOWjBT?=
 =?utf-8?B?VmpjemQyZW9HaXlVeTZjcHZTNmJLZlRNNC9WYUVWMnBIWTRXNDJjSWp2aTdC?=
 =?utf-8?B?bWE2bEVkcFVQZksvRE54MlBDR1VZWlI0WUJGRWxzbE90ZDdSVmtqeGxGUEdl?=
 =?utf-8?B?SkJqMzBRY0NsUUlSVE5wU2hhMFdWRE5sRTVmVXdYVFg5R1kwbFBIbUhsOGN6?=
 =?utf-8?B?NkJoempkYjZGZHdCUG43dzNvdzJvUWY5ZCtabVo4ZG41ZVI0WGhnSEsySGZM?=
 =?utf-8?B?Yi94Q0dwSWhtZ3hzVEJ2di9uWktQRkIrSUloWm9razQ0V0wxU1g2TmhHNERy?=
 =?utf-8?B?elp5WENzcGlBL2VlNzM4MFdaQWs1MkFxQ2FYQmRWaFpabDkxSk9oQkowR1Yx?=
 =?utf-8?B?dmY1OWN1N0VFQ1o2YVQvVHlSYndETFo3RFAzWXZqWllEK2EvR1hVT3E3RnJs?=
 =?utf-8?B?U0lYZEFPQXpkZzBHWENQODVXay9yN0RtTEpVRE0rZ3RTMTE2SUp2NGV5bCtO?=
 =?utf-8?B?RjNUNmpFUEdDT1F6cXNjREFZZjUzekR0NUZhRDVLWG81WDB6ZVRxWGZaNVNl?=
 =?utf-8?B?RVBXVjhzemxORVdiRWpaZjh4dyt5MEJEd2VmYXhUYkVrdFQxd3QydHJoREJp?=
 =?utf-8?B?Ykk3S3RKWFJPQ05aRFVMN1Z6RC84V2UrYlcyRmI1UkExU3BVYjcvYmlwTE1a?=
 =?utf-8?B?NllJc25OWjM4ZnAra0NwQTVWLzJ6a2tVYVBUaDd4d1hISnNZWFA1TWh0UElt?=
 =?utf-8?B?ZnRnN2x0eUlza282TFNvVG5GSnorZm9mVFlCeTRHUWd1cEpraEs0aUROYVlu?=
 =?utf-8?B?T2pDck1LZG1FV0F0d0cvc05wUGExeTNSRWdRRTNta3NsZTVOSlEzQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b6dca30d-f56b-47fe-4950-08df4fa22071
X-MS-Exchange-CrossTenant-AuthSource: PH8PR12MB7110.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 11:56:25.8953
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HXH7Cz/34RfBW+wE0efzTVBxNHvnWCiw4bNVVgPW/0xxn6nTF4/pFgAJRnT9Ps31i2/ojVHl9ElxU/SB7gqe0Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9430


On 30/11/2026 22:08, Alexander Schwankner wrote:
> Since commit 8b8ee2e56f95 ("soc/tegra: Use ARM SMCCC to get chip ID,
> revision, and platform info"), tegra_get_platform() takes the platform
> from bits [15:8] of the SMCCC SoC revision. But the Tegra TF-A firmware
> puts the major revision there: plat_get_soc_revision() returns
> (major << 8) | minor. On Jetson Orin the SoC revision is 0x401, so the
> kernel reads platform 4 ("Asim QT"). /sys/devices/soc0/revision shows
> "Asim QT" instead of "Silicon" and the chip revision, and
> tegra_is_silicon() returns false. With NVIDIA's out-of-tree nvgpu
> driver, the GPU then runs about 7x slower.

Thanks for debugging and finding this. Can you tell me if there is a
particular version of L4T/JetPack you are using to help us understand
what ATF firmware you have?

> Read the platform from HIDREV again on Tegra210, Tegra186, Tegra194 and
> Tegra234, which use this TF-A firmware. Keep the SMCCC platform for
> Tegra241 and later. Chip ID and revision still come from SMCCC.
> 
> I found the cause and wrote this patch with the help of an AI coding
> assistant (Claude Code). I reviewed the change and tested it on my
> Jetson Orin boards.
> 
> Fixes: 8b8ee2e56f95 ("soc/tegra: Use ARM SMCCC to get chip ID, revision, and platform info")
> Cc: stable@vger.kernel.org
> Signed-off-by: Alexander Schwankner <mrmoor4@googlemail.com>
> ---
> 
> Notes:
>     Testing:
>     - Jetson AGX Orin 64 GB devkit with v7.4-rc5 (arm64 defconfig, booted
>       from USB, NVIDIA UEFI r36.5). The SMCCC SoC revision is 0x00000401.
>       Without this patch: /sys/devices/soc0/revision = "Asim QT",
>       platform = 4. With this patch: "Silicon B01", platform = 0.
>     - Jetson Orin NX 16 GB and Jetson AGX Orin 64 GB with Linux 7.3.1 (the
>       NX also with 7.3.0): /sys/devices/soc0/revision shows "Silicon A01"
>       again, and the GPU has the same speed as on 6.18.
>     - v7.4-rc5: drivers/soc/tegra/fuse/ builds without warnings with W=1
>       for arm64 (defconfig) and arm (multi_v7_defconfig).
>     - I could not test Tegra210, Tegra186 and Tegra194. For them I rely on
>       plat_get_soc_revision() in upstream TF-A
>       (plat/nvidia/tegra/common/tegra_platform.c).
>     
>     One question: since 98442683d858 ("soc/tegra: fuse: Support revision
>     B01") in 7.4, my AGX Orin shows "B01" instead of "A01", because its
>     major revision is 4. I am not sure if "B01" is right for Orin. Is this
>     expected?

Yes that does not look right either. My understanding is that A01 should
be the version for Orin. Have you compared the major rev you get if you
don't call the SMCCC function to get the major rev?

> 
>  drivers/soc/tegra/fuse/tegra-apbmisc.c | 22 +++++++++++++++++++++-
>  1 file changed, 21 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/soc/tegra/fuse/tegra-apbmisc.c b/drivers/soc/tegra/fuse/tegra-apbmisc.c
> index 3ad4629335..1aeb67b986 100644
> --- a/drivers/soc/tegra/fuse/tegra-apbmisc.c
> +++ b/drivers/soc/tegra/fuse/tegra-apbmisc.c
> @@ -81,12 +81,32 @@ u8 tegra_get_minor_rev(void)
>  
>  }
>  
> +#if IS_ENABLED(CONFIG_HAVE_ARM_SMCCC_DISCOVERY)
> +/*
> + * The TF-A firmware on these SoCs implements the SMCCC SoC ID call, but it
> + * reports the major revision in bits [15:8] of the SoC revision rather than
> + * the platform. Their platform has to be read from HIDREV instead.
> + */
> +static bool tegra_smccc_has_platform(void)
> +{
> +	switch (tegra_get_chip_id()) {
> +	case TEGRA210:
> +	case TEGRA186:
> +	case TEGRA194:
> +	case TEGRA234:

I need to check if this works for Tegra238 which is a variant for Tegra234.

> +		return false;
> +	}
> +
> +	return true;
> +}
> +#endif
> +
>  u8 tegra_get_platform(void)
>  {
>  #if IS_ENABLED(CONFIG_HAVE_ARM_SMCCC_DISCOVERY)
>  	s32 revision = arm_smccc_get_soc_id_revision();
>  
> -	if (revision >= 0)
> +	if (revision >= 0 && tegra_smccc_has_platform())
>  		return TEGRA_SMCCC_PLATFORM(revision);

We may as well move all of this code under 'if
(tegra_smccc_has_platform())'. Ie. there is no point in calling
arm_smccc_get_soc_id_revision() if we don't support it for identifying
the platform.

Jon

-- 
nvpublic

