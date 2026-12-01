Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796096859;
	b=uRDVjSQFC+V3VNFT/TE7buCLCFvZvZ0QnOSzQz1aI82WjYDoX7NVnWUzetnZOhuyI/Gh
	 VCppDTP8OGM1RT2d47zlxDCi1slp2E2eg6SxH55EnmuJGtDwt+ZDVCTx3NlVYXGRAj/ic
	 fDtgpKAp69NXxdqWb/OBm/ab3Eh3bA2dh95nLkr0ooCuEMd/v1qkmcv7tbIRyQwxWxiVX
	 elDdANa/+ZGrKv5D6dPt7hjhEUSXj5qVKSAqsuOaAl7fROPX673kG7ZLuqBDCmjSKUMgm
	 Xx2n36FS2XNszMRToXnn+tDZ6eHhHoKgAsYvvqBGEwdLb383GLOAyB6/Qjcqz1xxRjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796096859;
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
	bh=Y/KmM/s4KFhy2DyzSuTJ1sxG6UOiceyhQfdS7spd+Vs=;
	b=A0Moc8jKUlY7lww/ZP5qL0/7rLRS0M884ErkyDl5UX9XGVxgVJZqJwJzK1WTPtxnts6q
	 TEujr5Es8rWFXLwasEg09rG/x9aJ2QCxZPwJNjyn7ND0VI9uRNriYyBtp+XHeLmawBoNi
	 WaHL0MqPfpTAr4hwlXs7bxvjD/t5CR7y+nEIpb5VZOKRD6y9IpmbUxauKCwu29qmRH7ae
	 7rG+sQ+OM8N8lBQRgMycqGdFIjwf6uBf2dRwkrDUA1nPQ2IQMZzjWCRL40QrDcka18VxB
	 l9bjAVXVWCNE2N4GdFHSLZz59fV95qBnRn4mxeNFDr/3WGpthTsncH41o3Hw+EB7VvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="vc/XjG0m";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.32
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010032.outbound.protection.outlook.com [52.101.85.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1EF2606A334;
	Tue,  1 Dec 2026 03:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1EF2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vc/XjG0m
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aNm6WSGsv7vyp0XbP0rbM/A1fOJiQGrXEdvDx3YHEtzHI+Anhwjfznnp0z1tGPOQC1rhVxOSz6RIXeWvdE9W27CH73WHlJEN6p0t+H9/U0GWqyjuuZloRTqCz72XG5h4FRfiDS88L+YxLjv6IlIyi5bDuu0B5PDmM7tJY6lQcyNdjFizx+aSWlxRLZX1Kwh1VZEbhZb9ue9//rnxJk+zRZ8FRdEEIDdFOoPn17Kg15y8IL1iGeEckkNnAGAmqQsVGUx7P67E2ra4ykswDta1iIO3bsIYcs9EtQ8x9Fypi3zPlGMsTA8nxQv/KGoLWq8FINjkyBsLrVVakLDHuXLJaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y/KmM/s4KFhy2DyzSuTJ1sxG6UOiceyhQfdS7spd+Vs=;
 b=JBQSyDgQshiGst+ekPdPDz3Kt6GHikJ6czoVWVHnHqkAMoprN62bzE6v8T1GcKfP6Dna7uSP+YGv3i23K2lpvrn9lW6l3b4SQu3utxOOw8+Y4wQ6UZdWqFnHeLNOhnY+a3xd6YMwNFFjN4Ll1lpLG63yA6Qno+nJINsy3otsfztPSsqsnq+vtYB7RcLXjkz7RsOwdqiGn2ncnV3yAnCtWjWeo5Qw+Z8c5RKdaNpqZFNKmXH/0b0X3SijPor+FvMdyu4vcMOP1GA27GkNH1e9XLxQgAp8mTDbEE311+0Ctp9AJ7/K6jk//RYceCk7BqEhL2THO9uBDryBhI0RalfFVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y/KmM/s4KFhy2DyzSuTJ1sxG6UOiceyhQfdS7spd+Vs=;
 b=vc/XjG0mGC+UQAM23JaRVKooTvey4eAbrmN/xO6ZP1Qr/qyvyfZCjHtkuvI58Mm61TrdCMHaFgt3GDnC50YDRFOTZ85g77lWSJPi5Kkwi2fz4CdrBReQgUZhd9oxtiZnpjoF7X9tmbHZv0g+JzE0bLNvCtHo9SHiF3tHp1VR+T0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from IA4PR12MB663679.namprd12.prod.outlook.com
 (2603:10b6:207:12d::18) by DS0PR12MB7994.namprd12.prod.outlook.com
 (2603:10b6:8:149::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 03:47:34 +0000
Received: from IA4PR12MB663679.namprd12.prod.outlook.com
 ([fe80::ef2:e849:3d0c:c6af]) by IA4PR12MB663679.namprd12.prod.outlook.com
 ([fe80::ef2:e849:3d0c:c6af%5]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 03:47:34 +0000
Message-ID: <7343f33e-6958-423c-8d29-6c2e4411c405@amd.com>
Date: Tue, 1 Dec 2026 11:47:27 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] media: amd: isp4: propagate the capture format to the
 subdev on stream start
To: mateoamadoares@gmail.com, Nirujogi Pratap <pratap.nirujogi@amd.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, linux-media@vger.kernel.org,
 stable@vger.kernel.org, "Li, King" <King.Li@amd.com>,
 "Chan, Benjamin (Koon Pan)" <Benjamin.Chan@amd.com>,
 "Limonciello, Mario" <Mario.Limonciello@amd.com>,
 "sultan@kerneltoast.com" <sultan@kerneltoast.com>
References: <20261130-isp4-start-stream-deadlock-v1-0-9bf5a6647ef9@gmail.com>
 <20261130-isp4-start-stream-deadlock-v1-2-9bf5a6647ef9@gmail.com>
Content-Language: en-US
From: Bin Du <Bin.Du@amd.com>
In-Reply-To: <20261130-isp4-start-stream-deadlock-v1-2-9bf5a6647ef9@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SI6PR03CA0015.apcprd03.prod.outlook.com
 (2603:1096:4:285::19) To IA4PR12MB663679.namprd12.prod.outlook.com
 (2603:10b6:207:12d::18)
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
X-MS-TrafficTypeDiagnostic: IA4PR12MB663679:EE_|DS0PR12MB7994:EE_
X-MS-Office365-Filtering-Correlation-Id: b5998f67-97a5-427c-0140-08df4f5dd575
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261026121527099003|261026140227099003|261021121427099003|261028144727099003|261022075727099003|261022105027099003|261102123227099003|261009223027099003|6133799003|22082099003|18002099003|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	XKEu2+X3XsXil5FYEtN9wr7JieRdtLLJmx135TfPxytWZAGMmyjpg+Dvdz5zaJ7baJGHuyJLeq+vb82C93wb2aRSC/4bVCrSGRY8mYGZ5nMWeWOnfumQ0i4v9pfp0QFCNtwB4AGTX2rf0tJcgzv5hDMUPS8X0i1SNr0a83Kz8qT5knST1iADoQtx5H7oUYzVNVbar3DDxbRBppnU+h/Qv4kTd8XTWoyV2zUPugr+C026IdJ/dIGW6WESKEEjwdM5v+VLFhHulVzQUG+Btcd6e8zHxB5UN5u3WiRdBlhP6TELnc2MTlxAk45WfMxBD43BUVdg9mDiNzemyhvgQKXuPHaEseMl4ujNWaA5kBbJp1/HTXY9dDlLEzfihQdhYpfwSfERS3W+zSg7O/dnuVp+OPbUmz2h8X5u3KXEtsEldEq57WxcePufllY+szrBQN+URKIGaSrVg8h81XLPI7SJZXRgzCdGc6SE5h2GeOkHw5C/96yNVATlxld9E4jS9BvlTxa7DyHSsatAJ3ip496MeGnhi7u2KEijQSOtqWjhclxuJnhZdJ9uhkYhzzAhKxYCKM9zLPXEC4hLAYndA8y9oFjuWVdX/e9AneFuouE1j9uumzYPAYdcHsN3WzEO9UUw
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR12MB663679.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261021121427099003)(261028144727099003)(261022075727099003)(261022105027099003)(261102123227099003)(261009223027099003)(6133799003)(22082099003)(18002099003)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RFB3dll2NVVUWWI0MjFiaGdIQUtXVCswRGJCSWYxL3gxeFJ2dThsRDRaOWF3?=
 =?utf-8?B?emdEamNENExtZXU4UElZZlI4a29yZnZnWFROVWRaaHBBSlc4SVBldjZSM0Ni?=
 =?utf-8?B?VHU1Vk41ZjhFbjAvZGhkZ01TOXFNQmRLTm1rRDlOdmFXYnk3VWpNbXBkM24v?=
 =?utf-8?B?SkR3VU5CcjJ5M0VlVTdLMm1XdXNXK0VDNWZ2TnZqdlRpOGo1SXo0bE1WZVdN?=
 =?utf-8?B?alJlYS95SlprTndoVW9iOGc5ZGxSQ3lLQzlLYkFrM0xBSDBnN0ZjSGFxR3c4?=
 =?utf-8?B?Q000aWhkRkNGcHlIY3IvZnBtNEdFVWhEcjNIZTVkRDQ1R2s5UEM4ei95dTA5?=
 =?utf-8?B?N0pNcHZQSXIrTEhYK21HTndsaWJCR2EyUzRkeWkwQWpFRFlQSkdnTTIxQkNS?=
 =?utf-8?B?eWJJemYrbnVQZ0I3dWwzVFVmOTRQeHZhSEhQNVVCakM0TGk2NXVKMXRCdExo?=
 =?utf-8?B?WUZJOXpvMHZnaGZSYXVuanlldU40R2JIZmdhVTRId1R5dmFtSzhKMXBCdk5Y?=
 =?utf-8?B?MlUrQjhvVzJGdVlsWldaYS9uSDJCWFpDdkFJMGRSUmFXNGNZdVA2ZXRPRzhO?=
 =?utf-8?B?dnQvbTJRUVdOeno3dUo3V2RidStKaFJsQWdsb0VLUG82RW9Sb3R4SXRnaE1Q?=
 =?utf-8?B?Qm80b1JxL3k0NmJ4S3NTbHY3SC9iWFVGbmNDN2M4U3dabUJ6RjhOdlFETnRU?=
 =?utf-8?B?TDFWcFA1VE1wbHFtS3Y2ZFEzaUxONm43SU1KV3pPYndhVFlwNTMxNjRCWk4y?=
 =?utf-8?B?UkFseU1jVTNiSkcwMFdGOG9LbyszTm1hNGI1YkJYKzAzRHJsb250cmU3bmZm?=
 =?utf-8?B?eWtyaVJ2QVVKeW93K0tEYlB6L3hRYnYzSUs4RnNmdWFLSmlpSW9PeXd1QlNo?=
 =?utf-8?B?Y1UrWmc4a013UHRJc3hWMTRqZmkzNUxvOWs2N2xzeXh6V215Z3p1SjdsN0hi?=
 =?utf-8?B?dFJaL3R4ZFUrOUc4RlA1YVN4elFLM1NHTjZPUHI5OGVhcS9tQzkxNGdQQXlk?=
 =?utf-8?B?clpzMDI2TnZmZ1dCZ3NKNEN6cThXVmJEczF1SXE4bjhsemhoZkQvV29sVUw3?=
 =?utf-8?B?R3Y0cEdxMDl6QmlMMzJRK3RuNFNDOHQ1MmszVWVldWVMQ25vUXJqNjRTTWhr?=
 =?utf-8?B?UjZmbkhiWHA0N1JDbGtVc2RRT2FoYzZsV2lEamM5aEhSSFhzdUxSTGdINlRu?=
 =?utf-8?B?S0M3Wk9GUXh2U0ZJb2ZSRStDYUdDTzg5dGFXNXg3c3V3VW1IVW5CTlVLdGxC?=
 =?utf-8?B?ZXY2N2ppaFlPdEhjMDFETDczVCtRYXg2WnlBSm5TVC9XR0xrdjBQUVN0dkds?=
 =?utf-8?B?NkRtZ29xVjhDSktXTkxaWFFXUUVsMmtnNFBvWlRwU1k4MkhvVVZtK2lBZUtJ?=
 =?utf-8?B?QXhXaWJIT08yaEd4bnlEbDBTOWY2cG1NanhxUHVpcG9EZnRHc2xxbTZORUJl?=
 =?utf-8?B?bUsxL0lwK1BXb2lQMjR4b2picW01Z3ZFTnRPMXZ4cm9NWnFsa2V3U2xleURM?=
 =?utf-8?B?YnZia2VuSVltVnlDQkp4YWlLSUlEZEZmU0xkVDh2UEpMRUtqbzlSQy91bEVx?=
 =?utf-8?B?YXNOU0tUQUpsYTF3U2ZwQnUvQzI5OXJ5UmsvWi8xVjArOW1ldWZ1S3N1WFBm?=
 =?utf-8?B?RzQ1c3ZtZHNWSXhLdXJXVk82VmRzUVFmYVVHSGtLcHVIZ2xWQktTTnNMK20w?=
 =?utf-8?B?czNlcWg3Ti9UN0hYREs4VjM3VjcxTnUzSWY2TlJUdFVGb2t5YmJOd2cyc09O?=
 =?utf-8?B?YWtHaXptcGhqNlZSNjQyL0tRUmZTSUlYRWVFdmUyM2VtNlh3b3J0enRNL3I3?=
 =?utf-8?B?dWVvMDd2aXFtT2hiV1VxYmdMb09qNFd5cDdMdWI1SFQ0d25rOGQxMEs2V2pu?=
 =?utf-8?B?a3RGRjhmcXFERFFqNTUrbW1lbXd5SHQ0ZVBINGVkQVNacU5rbE1INFlNY0lL?=
 =?utf-8?B?aWppYm9UNnFPc2w3ZlArRE1wSW9pOWUzckt1WFU0QlNOeWV2TVBPQWhuYTE5?=
 =?utf-8?B?RkY2RWluenpKMWk2S2tJVGF4WFFpeW80d3BrL0NqeVV6QnRXR3VNWVBJeGlE?=
 =?utf-8?B?S1o4ZVNiNVVHdFNsbmozQ2IySFRIU2V3OWkwYUUwMTF6ckNjbkhNdnE0djVr?=
 =?utf-8?B?QmRrdEpOVEY3YndoUW02Vkpqa09yK3RqWE1nUEN1enlkdm0wM05jRnVuMEtr?=
 =?utf-8?B?c0ppbWY1L0llbmVvZ1I5aGo2U3VmdzZYWDhEMms5aTQyZGhQdkpoN1l6aWk0?=
 =?utf-8?B?NkN1Y1lkRjkwVjhvVEdVR0dGRmFtblVCTU1XckU5cEtIdUxaS0ljcUVQQlg1?=
 =?utf-8?Q?3JfJlFRdBG8pWgut1+?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b5998f67-97a5-427c-0140-08df4f5dd575
X-MS-Exchange-CrossTenant-AuthSource: IA4PR12MB663679.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 03:47:34.4580
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kfc5Y1Sg+aOa+0y+CyMBKHdkFy/q9OOmM12+2pmDsRreaf0RgMZ/euyln2WmazT/
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7994

Hi Mateo,

Thanks for the fix.

On 12/1/2026 6:24 AM, Mateo Amado Ares via B4 Relay wrote:
> 
> From: Mateo Amado Ares <mateoamadoares@gmail.com>
> 
> The subdev pad format is only set from VIDIOC_S_FMT on the video node,
> there is no init_state, and isp4sd_uninit_stream() clears it whenever a
> stream stops. Any STREAMON not directly preceded by S_FMT, either the
> first one with the default format or a STREAMOFF/STREAMON cycle on the
> same file handle, therefore reaches isp4sd_setup_output() with a 0x0
> format and fails:
> 
>   amd_isp_capture amd_isp_capture: fail to get out prop
>   amd_isp_capture amd_isp_capture: fail to setup output
> 
> Both sequences are valid V4L2 usage. This failure is what triggered the
> isp4sd_start_stream() error path deadlock during a browser video call.
> 
> Set the video node's current format on the subdev in
> isp4vid_qops_start_streaming() before powering up, so the subdev always
> streams with the format the video node reports.
> 
> Fixes: 2ccf48af2270 ("media: platform: amd: isp4 video node and buffers handling added")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Mateo Amado Ares <mateoamadoares@gmail.com>
> ---
>  drivers/media/platform/amd/isp4/isp4_video.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> diff --git a/drivers/media/platform/amd/isp4/isp4_video.c b/drivers/media/platform/amd/isp4/isp4_video.c
> index 856a2a0..85ee9d5 100644
> --- a/drivers/media/platform/amd/isp4/isp4_video.c
> +++ b/drivers/media/platform/amd/isp4/isp4_video.c
> @@ -540,6 +540,16 @@ static int isp4vid_qops_start_streaming(struct vb2_queue *vq,
> 
>         isp_vdev->sequence = 0;
> 
> +       /*
> +        * The subdev format is only set by VIDIOC_S_FMT and is cleared when a
> +        * stream stops, so propagate the current format on every start.
> +        */
> +       ret = isp4vid_set_fmt_2_isp(isp_vdev->isp_sdev, &isp_vdev->format);
> +       if (ret) {
> +               dev_err(isp_vdev->dev, "fail to set isp format %d\n", ret);
> +               goto release_buffers;
> +       }
> +

Would you consider preserving the format in
isp4sd_uninit_stream() instead of restoring it on every stream start?

The default format is already initialized in isp4vid_dev_init(),
and S_FMT updates it. Preserving it across stream stop would avoid
the additional format-setting call on each start.

Sultan previously suggested this approach, noting that “the subdev
format shouldn't be cleared when streaming stops”:
https://lore.kernel.org/all/auJEaXevXj6hNTsK@sultan-box/

>         ret = isp4sd_pwron_and_init(isp_vdev->isp_sdev);
>         if (ret) {
>                 dev_err(isp_vdev->dev, "power up isp fail %d\n", ret);
> 
> --
> 2.56.1

Regards,
Bin

