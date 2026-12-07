Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796674334;
	b=ryqotO62+St37IeofryVO7WgIXkPBNMIOIb2MJNLr+Di4/+87tRB6AwvAdlxlwueFKle
	 69IPpSDJiimcpaMoR65GD/OyzqoAM+a1PPD0Y2J13WJqBfZdGERO0ln2j85NbP54bEy1d
	 BHSmYz+uLeFMUZEBIzMXVIYub+fwGjZ1PkjFFqbDbJM+0aPTE3Fp0im7kFA/y6Yd4pP62
	 peSEWPeipXjD5rFy21sdmQ70WQv0goZwwvql3uqt8IZE6pcZ7ZLKYiDbRk/41j/Waiksh
	 cq6I+qfdOUxNwlafUBKgqwYJOWKbqYqGuoqKCZZGZ+A4VlsNOU6q0G9/X2Jl4zNZnuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674334;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Content-Language:To:Cc:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=W8C0S5HRMzkLNTsyu+aXp/P5BuwoV2pcQtuMN5bC+do=;
	b=zWVCei5snp0LKx6/k4lR16pPix+YxEaA9k/0knVy6yuOTCWJkcU8Y/J0OCUGHfAKaYHc
	 52Wfe+U4LlH0XamkOjOGmM7kMFekmvUuv084MWrOH2njs0l+ltK39MryouL+q0N34g3Vx
	 EFDe4Cg7/1fOnPizV1F3brUCIv79qmnkArSB4Apxc6WV0HchfEUM9yTI9HCQQCTpcrJw9
	 kkkkF9Vc9GE0GDocGUN3nysC/cEzldh5fn28qDGuFdcyRLYpkvnJumYUNZNEa8aqkm1L1
	 UIL9ut4mXY5P8J9e/RcVLqthzREoscaVbJCsGEPG0oWGl6Y8MBq63FemFCTd76LkYhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=iLeXvJva;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.67
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011067.outbound.protection.outlook.com [52.101.52.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EEC2606A31C
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 20:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EEC2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=iLeXvJva
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Xx8W0W3iQgKmCHYk1X+M7NgjXqwEBGCthN+oQopmz0CGxLO55dBlLrdbQ71divi+vzr2ZoIfMnafJQ8SLVQOF/2Gi2Dm6a7qOO2fvHc0ot/SDTa/R/4pRiGhd8P3E50dHFLubEirMsAE2TsB2VUGZe1fWCOjnXNYslfifkSLS8vzgnhLsGpn5twzOFYDu0AOl7E4sbX5ZY7kZoc1RhXUQVAd5zzmKRSUjtsv19Umxk+a3TANE7Bt2r2BCaU0Nmp2CrhVlLtaPbsj3aI0f4zBfDumZl14skPJOqIiG5ulk/lW9Za7EMeyIB8XGuBq9ZQzF43s9bAWR9Ip0d0V2ET70g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W8C0S5HRMzkLNTsyu+aXp/P5BuwoV2pcQtuMN5bC+do=;
 b=hZry0M3TmLZPJrEi0LXqSp6bqJNDloQEWlwvvuTWs7yeiB+J+TFn7G2G4C3jhrbIPlWGjSSXyf5MBYdNoljCkNJt+VfZFGKxXB7egEvtrQ4PVXTFZjTlSCPdl+ltBv64zewpCu8r845Qxk5ufJl3A/7I30daNmSWpGPKwR+U87mp25sw7CKrJedPX2gdPyRuhUE/qxTHdGwCyG4KNcbhXkYsGLiWdJa2ZdhsUkbUFw2kjUTg8IlP3wVXtdZEwdlvhYaCNBNBfMGE3XdSEKogbhaJlm1vwnlhZCCZIPdPbOK9cMbj40c3uY/nfzS1+366Vm/cULbcYC+WENuSii8Gbw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W8C0S5HRMzkLNTsyu+aXp/P5BuwoV2pcQtuMN5bC+do=;
 b=iLeXvJvaEujk5UN2VFPD9B0lEi5WRB56eNJ5rBbdM5PqVhMX+wYh7z11ivoB07awiLVdTMCkk4nb+X7sOhxY40RY42ZSs7KCxspjKCdIc3ek14f9mQOVik9w1i7vRA9Xcfyo9K4upIKMku8nDCRFRPvcWJNc1QoV77a28oQREpE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 DSSPR12MB999235.namprd12.prod.outlook.com (2603:10b6:8:377::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 20:12:10 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 20:12:10 +0000
Message-ID: <1d44eb6b-11a3-4acb-adb4-49bd6e37701e@amd.com>
Date: Mon, 7 Dec 2026 14:12:07 -0600
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "stable@vger.kernel.org" <stable@vger.kernel.org>
Cc: "Gong, Richard" <Richard.Gong@amd.com>, "Lin, Leo" <Leo.Lin@amd.com>
From: Mario Limonciello <mario.limonciello@amd.com>
Subject: ACPI UID handling changes
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH2PR12CA0012.namprd12.prod.outlook.com
 (2603:10b6:610:57::22) To DM4PR12MB5867.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|DSSPR12MB999235:EE_
X-MS-Office365-Filtering-Correlation-Id: 293196cd-aa82-4e19-88e1-08df549e5fd2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|18002099003|10067099003|56012099006|261026140227099003|261028144727099003|261022105027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	Pha5SmnlwlCivpqfw1fQhqV6DGIIlesBtfKA8uJPVLZuonBd7EbV6hg4kFdhDZjaOuZOrZqEQErMQrZXvT3hjN09Edz8BfmvqMmlDGnWv+DFilu4aCctBUrhsQRmyioxImHTpir5cs7NA707HXw0NZfGLdqUkJHjOU2OYKUxp/hdi93wNn5AV8z2b7RC5HBa2sKd62VNkR8mzilYr9dEvVrv7xyT61DbzSx/elvH5STXU7Agm1UVuYMmNGohWlLdyTBpuFTspx4oDVubu6ZudPgdQrBzbPJm8MeU6/ISBpPC0cJ+T4+QazIOa4jxWfpdXOrw22HffIvAS1VZFrhUFUWIujuphjoAmi68FE1Qp6T8sROGZ67+8rgeKN7mThPDmxBB710MgGG3d+SxAD/TK2dkZvcbo1+9fAlXm8Eut55/OJg0cgVCUPlVAnFW6pGAEuLNvFZdXuf3D6WLTQdnPmxXA1MYqEaEu2KcIgLeurqbTv0ShBdwP1uXDW/TT8a5Uj4Rq+oGha/5WDdnCVEj9VlZsHvYJuyPkdNnJG4dWzPjgFMQIEJbEmPWFQ4VlSps2CtXA6XJHnGyfgwZFzJfUxMXFpNxSKa5MbY1QBzOU1fFTq8pT1cS3Di/5MbHr/rcMwfde64HWZh2WDestBYJyTziZB54gaXCZUR9O3iv3Io=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5867.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261022105027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aG1HRDdqU3V0Q0NkdWhoMCtmaUVGbDhOZUNVR0grai9zKzU4TitUZnNONkZN?=
 =?utf-8?B?QWttV3VTTlB6RkpXSWZQU3liZ05obDFzWm5TMXFRd1RpOXFlNlYvOVVxL0Vs?=
 =?utf-8?B?YmVaNmEvZUZxZUx4Yk8vQzJtMHQyOXVXcXhKWUNtSkEzTXArRC81QjlYRDZC?=
 =?utf-8?B?UXFRTkdVcUs4S1E4SWhQWlFsZXFMb0o1b2hQYjdiTElQeWx3UEcrd0RXZzNj?=
 =?utf-8?B?eXlHb1d6QzgrSG1HMHRmWWMzSERkVXpUdEdoMWMwS3hER1lLTUk5QzRzWGNV?=
 =?utf-8?B?WDhmMnNWT3JFME16Q05lNmZaallNRTEwaDYvc2xXQVpMOFhxRTF2TnR2RE1Z?=
 =?utf-8?B?Wi9Wdm9Reno2NjZtZ3ZkWFlncmViaEtGTFZvejdGb3hZL0tQbjdhL3VBWU8w?=
 =?utf-8?B?ZzJLSFBnQnVzWkpyaS8yYzBnNGRGSlloc1VBby9tanpKL1NCOVlXSWdMVjF0?=
 =?utf-8?B?aUwreEtUR2xMZ1RMeHNNekJXVnpVVXFOYjVGZjhPSFpEaGNrbmdVVGp6bFZa?=
 =?utf-8?B?WitpQWI0R09ZMGM4dGNwTGpMTWY1UjFkUU9oZUdLNFd5MllyTjJFK25TQ05v?=
 =?utf-8?B?eElRZ2JCY0I1TDNUeXZTeG56dTRuZHJDRTRMd3J0Q3hXbkRUOXlzYStQeVJW?=
 =?utf-8?B?Sm5DNzhoN0tFVFlSSXNFdTRrZlVUSkJwWEd0SHNnZWR1SS93c2Z2bzhWZUdT?=
 =?utf-8?B?QWliS25vMEpCS09PejFNYW8zSVpwQUJaSVdoN1pOeUMrcWxEaGpFUkJ5Q2xQ?=
 =?utf-8?B?ajltNEEwK3VWalR3NlhQUjNkQjJlK1k4YkFLY1VqNElBd2lxcnVhR0I4OGZB?=
 =?utf-8?B?Ny9FRjk1RzVLLzM1UXNaakhzTGxyTWFNWUdOT2VZd1BHdEdHM2dRQ283VWkr?=
 =?utf-8?B?Ukc0clBzZGFWdi9CTjFNaUY1MHlFOXNtczg3K3VxaTdnQ1JmSTFvQjRyc2Qx?=
 =?utf-8?B?OFpQVThrNXE2ZTU1L1J3TzVxanN2ZmpWTUtGVEpSZFpCUFROTEZVeWxMNGVY?=
 =?utf-8?B?UDArUHBMblY2dlZ0L3lJQTB0dFV5akJhVml1S0hodDdRRWhiTTBBMEEyYVA1?=
 =?utf-8?B?MGs5a2YyYkxBRkx1cW05Ni9zWi8rTXRVSmZUQ3VwcG9nV3BJaGdnV3dEYmMy?=
 =?utf-8?B?ZE14S3lMVUJmK3Y1aXZXeGFiQ1pLdEs2QWRObWFhUG5SazBHK0xuK3B0L0dx?=
 =?utf-8?B?N3BEUkJZY08zaklNcnU1OGliekhDd0pjQ3VYTHpVN0RXa0FERDAzK0k4WW55?=
 =?utf-8?B?NmtNcHZQN2F6NUUwcWJlT1ltVm1halBKWjZiZ3RNRjM3bWc2cTFzSW96YjRz?=
 =?utf-8?B?OG9sYmlNamYxajlHRFlYTnljWFpzNGdFMUlXdk1JaXlrM3VYbmlGVm5reSty?=
 =?utf-8?B?S2RFVlllYWh3aWVudkNuMnc0ZkZiWWw2Z2RSQWQ2cUFxOTltWmxudjlwOE1a?=
 =?utf-8?B?WGIvN0g1cURXbWFOSEdRclAwaXJzQlA0SzM1ZnFVeS9CMWFONGUwR2JLOWVm?=
 =?utf-8?B?TitMbGdWTmlCM0dTdnYzZ3VpVzlxTmdtV1NzNFRRbmdBSkltRWovbTU1bGg5?=
 =?utf-8?B?UjZVdStpMExWMDZaZUMzbWN0WDlMLzc2MmNwQWZTZ3J3UkRERnpLb0dMSmxY?=
 =?utf-8?B?L0VCWnp1cmNETFVVc1hRaURvZk1MbHBpRDBEQVBBQ2hGT0dtZkdIeXZMMVJT?=
 =?utf-8?B?UUhValF5SlY2SS80Szczek91L2ZRcmlIV0FWdHB2aWkyVW5SQlRtMGl3NUhS?=
 =?utf-8?B?Lzg2S0g5amxIMXFyeHNiSkdha2Z2eWs0ZXl1RUN2aTNhd1BXK2E4YU5zcVlV?=
 =?utf-8?B?ZStqNmNyLy9zanF3Z2hTbVdsZDJQK2l1RmNoTHEvTmdud012a2tVNG4zQ0RS?=
 =?utf-8?B?eUVkdi84TlhpMFBqbUt4UmFKbVVXTFZjUjBHOG56MXduWWdMYTluSjFGTXQr?=
 =?utf-8?B?VmZhb2hSNCtKaktkelVIVGRPVkpNUUgxa2tSa1RnZFNZbjduclFWR2E0V1g1?=
 =?utf-8?B?L05kTWMzc0xXL2liTmFyeGl5ZzM2WXIwaitzTVd5eDZTUXBhVTF0Y0RQZkVr?=
 =?utf-8?B?SUkwU2hqbW5ta0RaN0FibUlvNUxneE9BM2EvNFFQbUtMMFpyR1llQlN1eVNG?=
 =?utf-8?B?aWU5dFNJU0c2K29pTGVjVWNrTjJtamJEZ1YzREdZNjFIUnNOREhQRW9kNks5?=
 =?utf-8?B?Q1dFWnpYRGg0WCttbUF6Wm90SnVuRUtKcVViU3h1UUx1WXNOUnNoRHR5L0c2?=
 =?utf-8?B?TEF2bG5rcTdRVkJweE02ZkVTTmYwRkhOODRHQTlSNFdLZkZrNjZVUjRHcno5?=
 =?utf-8?Q?ATLTqR3NattG/VoJRW?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 293196cd-aa82-4e19-88e1-08df549e5fd2
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 20:12:10.0659
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZhdEgUauwQ2tFFnTQ2SP4QKFAsJaORpIrqeUHJytoaONnIK8qbKhn9omQwSSg9t3fi/i41THPpgQ9fhh6HfRCg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSSPR12MB999235

Hi,

A commit I did in 7.4 was reported to also affect some older remaining 
stable kernels too.

Can you please backport

commit 3107a9a3241d6 ("ACPI: utils: Ignore leading root scope prefix in 
string _UID match")

to 7.3.y, 6.18.y and 6.12.y?

Thanks,
