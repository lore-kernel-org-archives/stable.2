Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797341248;
	b=TDmnjnMrUWVhAP+/Smm1z8rFvTbNjff+aZt0HWBJ60IQhxJ8M7dI+nUb/Cal2evy9ZVD
	 QcgYPQN5y5mnLLgMsaA+ONRE+8XuuzEpS8gwqYRW5x3vgBo9fgiSq6L2TVV5EiRzfgE4w
	 slnCwXlf7ZxL6xN4zW3jBWrrL3Nj2C5HWfIehFiE5hTLTqzvwWVZ1iwHIfFxtqGRd+u0K
	 FbCPr62mn6nVXtGvTQHn+IimqQ3kHRhDkvHFnoXn0mRu0iGoAUO3VeE1eDJzkVODclqbN
	 YKg0io8J2XmOejB2rFscjcMU0sldLnu2v1ukamy7k+jLOZ+YNzG3Pv8QvbTWEIhcDFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341248;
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
	bh=OlWfQtj8N1iJUHQPRK/20Tf/7+h7hMcUwfjBCv5Cdqo=;
	b=H8W15a5dgGTd4zg3P1CiGnPJUViDEcikO50indsJieE8E+iSthKnOiQjNz+hF57u3XFN
	 yItke5FK1RSQPzTEsPf4c9IcxDL+n3aLlScYmR7AqaB/ENA+h03ovoeHLIIgcLnPUlTHY
	 GRIlumk0mX53qflvjMrDRB4c6CPM/LnSX+uTKhlTUWMbkYUg8YSRQAGesnZHs7PNNuNvQ
	 bMUVQABU5fcbnEs/uR8MXwarZX2f1FH58EEtmwDmMCnEm26RQRtxsSYqyy8zeS0OD4NkA
	 7x+EeLep/dQy3R6RnLM5Hz3c8gAIpO7vTlu06rCrUcxBWQSvhXKEk93211uhA8b2kAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Ghdplf8m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.12
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012012.outbound.protection.outlook.com [52.101.48.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E35606A33A;
	Tue, 15 Dec 2026 13:27:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88E35606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Ghdplf8m
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=okTxlOb22MbaRoUGathLcUHE7CbiCUW0T8q+KDJ+Lia3/tbthgjlROgwmFPeu+YOaS97n3RCj0Oi1FOGMNDkLC/5rMO95gMJKTChA9YAwDwcMzOzmxQsTzEYzHZ5o2pLpX6MvI3exqRsv93PnYvjzpsB0xj9+rw1B/oUNjTa3THJvUzwfygcptGN7cOCZisoEV1cExmpSCPDiClagUbYkJc0N9ffsXg7EN7dqwY3qHnV2m9zQLNPD+c2PE+cty++m+M29/WzK7ZxfC+n1fQ065OBzKPfaCbGoGqfLOC2AZKwq6PvWuxGcG+hGfuy8erN3WjZxI9ggvbmcOtMbsLrNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OlWfQtj8N1iJUHQPRK/20Tf/7+h7hMcUwfjBCv5Cdqo=;
 b=JqLk5EE0hPQQwVBqgEGulwqupsXjQfV0h4RtugjVRezjWhvGIXW8i6Zync2A2nmpusGxVdBEaaHbN2p0XSAGAUeeQS1if+ooxiI0wqRJlZeGuToYd1qNXJOtUPSIf4cpb8bS6kJPPJnT8N08CBZxZ7bJNOr4Uu0c+4HM7pDKwAI1fa7D+/5bDahX0ITR/4wyZGknmG6W24B3rtfDSYxOjjE0yg1uEScRpoiTnqxITDDe3EBqb6vfxreKapOFurEP+/wBmbA4QnxQDkFyNLQ4WYH0YTm8Cifl/cr4iqlpyeTx2FY7pYnqolmsIVV3d+zXb7BmVwKGVI2aZ5r4jb+XCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OlWfQtj8N1iJUHQPRK/20Tf/7+h7hMcUwfjBCv5Cdqo=;
 b=Ghdplf8m3guZIKz+m3kWuvVlJqUZOTpkfZH8BqAjVMSToZdQgFStItXFb8M+5p0zuPfBkx+qJ2cravS5aRnG/VApdmI7ML3gHq6lYtrXEOF2sR4a4P7w1nJq+1nvN/9uOsLrJmo4QzcHDoWeKuxjKYhDi0YSRuGTWxCtk6CDrpg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS0PR12MB6559.namprd12.prod.outlook.com (2603:10b6:8:d1::6) by
 PH8PR12MB7181.namprd12.prod.outlook.com (2603:10b6:510:22a::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 13:27:24 +0000
Received: from DS0PR12MB6559.namprd12.prod.outlook.com
 ([fe80::3f99:f532:cf6b:ea46]) by DS0PR12MB6559.namprd12.prod.outlook.com
 ([fe80::3f99:f532:cf6b:ea46%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 13:27:24 +0000
Message-ID: <313e8945-1478-4730-b20f-4cf593eb97a7@amd.com>
Date: Tue, 15 Dec 2026 18:57:18 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 5/5] thunderbolt: Defer DP tunnel creation while DPRX
 is pending
To: Mika Westerberg <mika.westerberg@linux.intel.com>,
 Basavaraj Natikar <Basavaraj.Natikar@amd.com>
Cc: andreas.noever@gmail.com, westeri@kernel.org, YehezkelShB@gmail.com,
 Sanath.S@amd.com, mario.limonciello@amd.com, linux-usb@vger.kernel.org,
 stable@vger.kernel.org
References: <20261215103728.2585571-1-Basavaraj.Natikar@amd.com>
 <20261215103728.2585571-6-Basavaraj.Natikar@amd.com>
 <20261215105637.GC210128@black.igk.intel.com>
Content-Language: en-US
From: Basavaraj Natikar <bnatikar@amd.com>
In-Reply-To: <20261215105637.GC210128@black.igk.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0263.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1f1::11) To DS0PR12MB6559.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS0PR12MB6559:EE_|PH8PR12MB7181:EE_
X-MS-Office365-Filtering-Correlation-Id: 5f3b0663-5470-4076-610c-08df5aaf27b2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|260925022911599003|260925021911599003|260925021311599003|261021123027099003|261021121427099003|261009223327099003|261009223027099003|261009221727099003|261009220027099003|261009221227099003|261102123227099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261028144727099003|6133799003|5023799004|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	GdvZTKkS1xsCn2VsCa9Nv9l8sa/kAXs7nHuv5tdI4e4OnzCCBVYL4SpK/0oCQo6n+cb1LeQaopJd3B8/BPP8ammAhpO0sSRfcnk9NcCkNThPCKsDwdaqxVJLGt3Mf8pFyZMGcczshl/gWkX98qZ5ypNh38PuD85PMQPxWR/nINqFHBEhcPSfMEMMeJiLnH7THIXRlxGuX4LQzGB8BkTAMnKWGeRc+gWAf1DyUxRHg1xvpBWi/4vA9mWWi0AVYnC5k98Ki9WwmKSVFmXIORWpLrooUWu/Y6B3aPN51+ZtFSCBiLUsIMgqx8loOlnILlMqfN48bVBFjsyVM/OEsJ7UKMAB/LX2L7OvYc24fXS2Si6Ti0SLW+jUrHR2apF63ZixmynAQfO6+Fh/Yla6tl1pGxxaO6oZzG5hS2voVYZk/Nser9AKceHuDYwk3D+aRHl1AdbpyhSzPCAa+SXVnOjaMhx0jkRtfcysaw7XK4uPuZlISQwZ9jn8ukEseuCFAekemtPDX8jaQO+ux09whxhwVCzfeR4EUekThYUSzWCuiHHBcOR+tXgofFK4lrpAfjOKYhSyFi5ff9N1IInOOwzvEAFI4k9ZCvhwLUyDMtxbGGK1qEXC0KtMd5+cw1RCk1NoRgmWDTBiBMfXdM9WlPKxW1Vq6XSsCvkj/05Yx2OUdhY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR12MB6559.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261021123027099003)(261021121427099003)(261009223327099003)(261009223027099003)(261009221727099003)(261009220027099003)(261009221227099003)(261102123227099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261028144727099003)(6133799003)(5023799004)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?S24weVpLbTV4YUpNekM0NEhjR0tlOVRhdzFBb0h4eUJ3elZhdlNQUHo2M25H?=
 =?utf-8?B?VHlrakxrVVdTUmtENDhMZm1mOFJTdVpHSGlJNmRxNDZhOU5TRWp3Y0l5TzRi?=
 =?utf-8?B?UTg4cTQ3VlZCOGRURjJoZUtXalhYTTljY1Rxbm0ySVk3S1dGKzVmZm9VRGFH?=
 =?utf-8?B?blBFcTFqa3gvZFBWNzZ3aGhIRDRIbGF0UzhDRGUwQ3NySVJ1eHFuakF1bXJj?=
 =?utf-8?B?TWZteUk0Qk5QenJLbTlsNHJjRnJpSk9DUU05dnkzaXd3L0ZITTRNSEc0Szhm?=
 =?utf-8?B?VHI2NjBnZjFiZ2FHRzQ0MkQ2MUdVR2tEaGpXdEtKdE1BMGJxdHNSSTJuN3VJ?=
 =?utf-8?B?WDU0R240NjV4cTU3TTlpcUp6Qy9lN1VwRENrNDRvd1ZFa1ZTODhTeWpGcElh?=
 =?utf-8?B?aDFXQm5XWnBqUUdzR2htUzVEenBHU1lYbnE0TFdXcmNjRDltT2NuYjBiQXFa?=
 =?utf-8?B?UCtLTzllRVI4SXM5UENnV2FiNElIckVVVzdnNFU3NlhmbHpwL01vaHAzbXVD?=
 =?utf-8?B?VVJ1eUJpMmEyZ2I1TXkvdGNzand4bnpZU2U1UW1tTjVPZ0NwNVUwM2k1RHJF?=
 =?utf-8?B?cGp2aGRMMlpNc3BqRFMrVlRSWmJaMUdLbTBLK3d4ZW1OcEJxNVArK0YwdzFn?=
 =?utf-8?B?Wi9tUW5pa3Vyam1iVEpBNGJiNjcxdWJDeGY4TmI1Rnhra1Rucmp5Ry9ocVlT?=
 =?utf-8?B?N3hDTmtNc2U0VWxUNVZBeVEzTlU1WW5TWlZvMWtOcUVKU0orcVJJRElhUWJ2?=
 =?utf-8?B?aFdiSXJqL3hFdEEzYTRnNDRNM0UrZlVPejgxWE80cDVsTWRwT29HbkZqelps?=
 =?utf-8?B?OEdTK2xES3ZwR1JmTlpOUHFQWnViam11VWxzM1c5RWJhK2dTK09iMkFtNEJi?=
 =?utf-8?B?Ryt3dmNlSzJWTVpHd2N6RGpPWFo0YStNUmtLeHZ3TW9wNHBHcjFWbWRSdXVQ?=
 =?utf-8?B?UWtiU2lrVDdVRkJwcVFLWmt1UmxCMkFSN1pQWlBWdzgzODh4QzI4aFJNOUhs?=
 =?utf-8?B?UEFSZ3E5ekgxdCszZFdZaVRQWnpaMjVQcUsrTDZsZU1rZTdBeS83ZmdDWVlk?=
 =?utf-8?B?OXFhMGo2MWJUWTg1dk9CeDdFYkl6Y29SYTlsRmNIdnVuL3F5cENHdHl5ZnEr?=
 =?utf-8?B?em82T1VmR2dyK2lMdUVwRm8wUHJJem1jMnNlYjErU3prNzk4dk10KzFmY2tn?=
 =?utf-8?B?TjNSNnBZR0s4SVRSMXpDSjVSY0ZJRk5talIrSTJSdW5NTFI3anpGb2RITEx6?=
 =?utf-8?B?MDhwcllrRHBnYW1rSlpLVDYxNGwzYlQyNFlHNUNmcUZBcmlaTFdJVm9OemVi?=
 =?utf-8?B?YXJJbTBVUHBjTGQxWE1UcGtIVE5tdEJyTDRxSm1jMS91MWhjdnZpTGtxZzZD?=
 =?utf-8?B?bGlvZ0hnSWVZMkt6YkNacnR1T3FlVTJYcTdTaVFjWkJodGxpWFR4WmMzcHph?=
 =?utf-8?B?aGpTT3RzUkRENjVkSE5ScjFXbDhTVERSMDVtc1c0T3NJQVVSVUpMUzBZN1hh?=
 =?utf-8?B?VlZQSXlvMVQxb1VteWRld3F4U3M2aWx5Zy9Ib2w5ekg2eWYzU0NWVXVrUmpC?=
 =?utf-8?B?Mm9xVzVnRnVNY21UbUFxMWdLaVhGTGhqVUREZWRXTXQzK3g2UDV0cjV3TWM3?=
 =?utf-8?B?TkNnR1hUUTNZZkU0Z2VESkcwRDNmSWhTM0g3cGFuSVVEL1JRQVNtc1hhZStq?=
 =?utf-8?B?UVliZERzZjNGc2J0YjUzcUFvYnlPajhHbFRvdjQwS2pjSHJoZDRMRkZWNHQ2?=
 =?utf-8?B?K0ZPNzBUM3dFZnBKSUJEL1g2VmRuU1E2RlBCZjVabUM4aXFFVHBtWVRyNGhn?=
 =?utf-8?B?K1FkZ2VOOVByRCszYXZqUmNiR2ZKK2t4RGVuTTRiM2tKSVBDTUxFaDNkNmt2?=
 =?utf-8?B?d0JFQU1NbDVrTXVrcXp0SmRxTDl4MVFGTnI3WXpjZlBkbVZaS3M2bmdaclps?=
 =?utf-8?B?Sm1DTFhORmVQVWpZZkgxM3J0WEl6VHhQVlRMeUxVWUx2WncxckM4eU54blBi?=
 =?utf-8?B?Q1ZMcDA0Zk1LeUlzN25pVEJuNnlyU1V2M1pPcVFtc04zMmN6NXhxQnBjYnBv?=
 =?utf-8?B?SVE5RlFhRlJKVERYNGRXMmM4aERxZFF3aXhhY3NGbi9PMXg3STBJRjhmeTZV?=
 =?utf-8?B?VkcybFVSRXplalBXVmtvMlRSNDduQVh5RmR3dWNZTnlEYVlzVy95eE5DeTNz?=
 =?utf-8?B?a1NLa1FzTWxSQjlORmRKRW8zYWQwVWdVWDBMRWp1eDlDYittbWV4YXhKc3hH?=
 =?utf-8?B?Mk9WOHF4L3QvRUlGSzlITjRhUVJtOTJEblVzSE1iNko0V3ZNMS9qUitzaXMx?=
 =?utf-8?Q?kTmpEjLPWcrqA8zuOV?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5f3b0663-5470-4076-610c-08df5aaf27b2
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6559.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 13:27:24.5080
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uOtaesrV8zkQ6F0u1k23qJzhFccRkpjSTTxfFzRy1HQ5i25/iH3OoYR2Do+k/kww+ZK3CaxpiR9vuY4TXicGJA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7181



On 12/15/2026 4:26 PM, Mika Westerberg wrote:
> Hi,
> 
> On Tue, Dec 15, 2026 at 04:07:28PM +0530, Basavaraj Natikar wrote:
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
>>
>> Fix this by deferring DisplayPort tunnel creation as long as the
>> activation of a DisplayPort tunnel in the domain is in progress, that
>> is it waits for DPRX. Once it completes tb_dp_tunnel_active() queues
>> tunnel_dp_work to pair the remaining adapters. With Thunderbolt 1
>> routers the callback can run while the domain is frozen, so the work is
>> used instead of calling tb_tunnel_dp() directly: it does nothing in
>> that state and is queued again from tb_complete(). If the DPRX
>> negotiation fails or the tunnel is torn down the work is queued
>> already.
>>
>> If reading the consumed bandwidth of the tunnel fails we tear it down.
>> However, at that point the tunnel is still referenced by the DPRX work
>> so its HopIDs are reserved and pairing the adapters again would fail.
>> Handle this the same way as failed DPRX negotiation by calling
>> tb_dp_resource_unavailable() which removes the DP IN from the available
>> resources and pairs the remaining ones from tunnel_dp_work.
>>
>> This applies to tunnels using bandwidth allocation mode too because the
>> graphics driver enables it only after it has read the DPRX
>> capabilities.
>>
>> As a side effect a tunnel waiting for DPRX now delays the following
>> DisplayPort tunnels of the domain. In our testing this was between 80
>> ms and 3 seconds depending on whether the graphics driver was already
>> running. If the read never completes the delay is dprx_timeout (12
>> seconds by default, no limit if set to -1).
>>
>> Fixes: d6d458d42e1e ("thunderbolt: Handle DisplayPort tunnel activation asynchronously")
>> Cc: stable@vger.kernel.org
>> Suggested-by: Mario Limonciello <mario.limonciello@amd.com>
>> Co-developed-by: Sanath S <Sanath.S@amd.com>
>> Signed-off-by: Sanath S <Sanath.S@amd.com>
>> Signed-off-by: Basavaraj Natikar <Basavaraj.Natikar@amd.com> 
>> ---
>>  drivers/thunderbolt/tb.c     | 33 ++++++++++++++++++++++++++++++++-
>>  drivers/thunderbolt/tunnel.h | 15 +++++++++++++++
>>  2 files changed, 47 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/thunderbolt/tb.c b/drivers/thunderbolt/tb.c
>> index 1452343854d9..7d61874154b2 100644
>> --- a/drivers/thunderbolt/tb.c
>> +++ b/drivers/thunderbolt/tb.c
>> @@ -1931,6 +1931,7 @@ static void tb_dp_tunnel_active(struct tb_tunnel *tunnel)
>>  	struct tb_port *in = tunnel->src_port;
>>  	struct tb_port *out = tunnel->dst_port;
>>  	struct tb *tb = tunnel->tb;
>> +	struct tb_cm *tcm = tb_priv(tb);
>>  
>>  	/*
>>  	 * If the DPRX read was canceled the tunnel is already being torn
>> @@ -1953,7 +1954,9 @@ static void tb_dp_tunnel_active(struct tb_tunnel *tunnel)
>>  		if (ret) {
>>  			tb_tunnel_warn(tunnel,
>>  				       "failed to read consumed bandwidth, tearing down\n");
>> -			tb_deactivate_and_free_tunnel(tunnel);
>> +			/* This also pairs the DP INs that were deferred */
>> +			tb_dp_resource_unavailable(tb, in,
>> +						   "failed to read consumed bandwidth");
>>  		} else {
>>  			tb_reclaim_usb3_bandwidth(tb, in, out);
>>  			/*
>> @@ -1973,6 +1976,12 @@ static void tb_dp_tunnel_active(struct tb_tunnel *tunnel)
>>  			 * CL0s to work.
>>  			 */
>>  			tb_increase_tmu_accuracy(tunnel);
>> +			/*
>> +			 * This tunnel no longer reserves all bandwidth so
>> +			 * pair the DP INs that were deferred. The work does
>> +			 * nothing if the domain is frozen.
>> +			 */
>> +			queue_delayed_work(tb->wq, &tcm->tunnel_dp_work, 0);
>>  		}
>>  	} else {
>>  		struct tb_port *in = tunnel->src_port;
>> @@ -2087,6 +2096,23 @@ static void tb_tunnel_one_dp(struct tb *tb, struct tb_port *in,
>>  	pm_runtime_put_autosuspend(&in->sw->dev);
>>  }
>>  
>> +/*
>> + * A DP tunnel keeps its initial bandwidth reservation until DPRX completes,
>> + * so the next DP IN has to wait for it.
>> + */
>> +static bool tb_dp_activation_in_progress(struct tb *tb)
> 
> Can this be const?

Yes. tb_priv() takes a non-const pointer so it needs to take a const one
too, will change both in v4.

> 
>> +{
>> +	struct tb_cm *tcm = tb_priv(tb);
>> +	struct tb_tunnel *tunnel;
>> +
>> +	list_for_each_entry(tunnel, &tcm->tunnel_list, list) {
>> +		if (tb_tunnel_is_dp(tunnel) && tb_tunnel_is_activating(tunnel))
>> +			return true;
>> +	}
>> +
>> +	return false;
>> +}
>> +
>>  static void tb_tunnel_dp(struct tb *tb)
>>  {
>>  	struct tb_cm *tcm = tb_priv(tb);
>> @@ -2114,6 +2140,11 @@ static void tb_tunnel_dp(struct tb *tb)
>>  			continue;
>>  		}
>>  
>> +		if (tb_dp_activation_in_progress(tb)) {
>> +			tb_port_dbg(port, "DP tunnel activation in progress, deferring\n");
>> +			return;
>> +		}
>> +
>>  		in = port;
>>  		tb_port_dbg(in, "DP IN available\n");
>>  
>> diff --git a/drivers/thunderbolt/tunnel.h b/drivers/thunderbolt/tunnel.h
>> index 5dedf742b14d..0c483f2ce9d1 100644
>> --- a/drivers/thunderbolt/tunnel.h
>> +++ b/drivers/thunderbolt/tunnel.h
>> @@ -151,6 +151,21 @@ static inline bool tb_tunnel_is_active(const struct tb_tunnel *tunnel)
>>  	return tunnel->state == TB_TUNNEL_ACTIVE;
>>  }
>>  
>> +/**
>> + * tb_tunnel_is_activating() - Is tunnel activation in progress
>> + * @tunnel: Tunnel to check
>> + *
>> + * Return: %true if tb_tunnel_activate() has been called for @tunnel but
>> + * it is not fully activated yet.
>> + *
>> + * For DP tunnels this is the case until the DPRX capabilities read has
>> + * completed.
>> + */
>> +static inline bool tb_tunnel_is_activating(const struct tb_tunnel *tunnel)
> 
> You can now make tunnel.c::tb_tunnel_is_activated() call this one.

Sure, will do.

Thanks,
--
Basavaraj


