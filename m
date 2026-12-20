Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797746866;
	b=VZ5m9W/0hlsfDfV7c9uYX4HC2fROegQKZ0qU5XKyW1g0292w2sfuwWhyBF1mLzPgPFtE
	 H05vadxaN5aaLDr0VNeVb6WC50rfTrEVuWvjq2p3NDUCOb2AYlnektZTBGOuMwY+Vsz79
	 zx4ZzjctjuB1yp2lo/VhcnYdUyL6lxGAEeroBxcvVFaLym6k4CImxUE2iKFfJiZjF0ruH
	 MZ0V9bvRNrM4IYmuLOTTMH3+U5gsGvBMY0WD3Bf+O/HWXXPYeZTgZZSS0o//jzIcNz1VT
	 1BEUrh4MqfpJvX5t1YH9VyF+v7JmMt4TYD0CV8P98njmUexyuXxteHNm/FS5r+mvbBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797746866;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:Cc:Subject:
	 From:References:In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=6FXe3q6EAlOQKBLXsMLLkPT4Qeqs6r+5A/Q5ypH1YJY=;
	b=ZgNYPrqtJGjbPHc1UAHgq9+zmMr5fr74PGgSkCUXgQgjpL9Z9+3gmr1VU5jt2AiplEc4
	 CeGgWVQo93mfOr29IV0/in1yt2sk3uMcoZ85XpnFpv105kVA9w9r+GUqA+xya1Cil4KmS
	 FNBOfy2tduA3VGvmZS8a1aq8Qx5NUmLKjunSX5nMKyGAtpP0JaMCMceh9I8K9wSfRGab5
	 zkI5TMPhsgw1/P/O/8w5WfCZ/kwJsb32uKhPigh3AxFGSVlQrIErCkU2K+rdiaX6F9dsW
	 DP7zRS0CkLQlt1ydMYRT4rIQoXrKYrEPMZHI7qZDKgjBrztKurZE8M28T/sPjXV+anA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="XF/9NIVK";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.54
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013054.outbound.protection.outlook.com [40.93.196.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFC59606A31A;
	Sun, 20 Dec 2026 06:07:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFC59606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=XF/9NIVK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ds6eMNR9mJIqL0Trce4Vge+FrRrUtqihtlM5oW4hSA4iD+cFDi0+1tLS7YMnIoMhGe8J7CR7YNoW+j10Bf921Q4/qYK1ButPBPCkrGPZ62Hl+BVOXlDBX9ieyAP3MKdyJLHczU9TAAbjbypw7/d+3xjrKYCccMc5PCR/FmczkdxxrZZWraVo4v/Ju0oXiYMW6LwJo2fchtJBU34D0aHOi+2maVebKAY0NlUesU7Xq6oJdlwNx18EhiAYdEG2371mYVAiyOgdbIpoAHqpsCGCaDQBZYx+xUnVrLRHZFdeWoFcQEBvY59lJ12AsMeJgphHqIjyagjLLv2RVzk/I3jcTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6FXe3q6EAlOQKBLXsMLLkPT4Qeqs6r+5A/Q5ypH1YJY=;
 b=EFczjCXASKUtRvhkUwQ/ogR+85MlBuB+YEoQf/4KU75K/V7egFmyhXA4INByQtkU0sX58DV78ChoHWJ+xdHkP0BHQPyGfBUYSLZpvXGYi9hIxoUVoSacghjkqh3KerdrBuZC8IrmFAO/f4rfgMIOdx79l7iGSC48cHbCiPLpy6fPZ3PfsvpSig/tSlhhnObCD50bvTOimedDbSG16yY6OfX8ATd1RoGN88CsArw1fkep9AdzFY6G+z2DcXhxcckQxmDa5nAhseaErJh2VIk566smNrjEOP8D+FUHdS03XYBXJtY5SLU5tyyMI5jKrqW39zBjB7Y9UUt7UkZbWRP3ow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6FXe3q6EAlOQKBLXsMLLkPT4Qeqs6r+5A/Q5ypH1YJY=;
 b=XF/9NIVKNxGmiBB/j2FVMqFgzRVuBEwW2D4AnzHyBedCl+Pqh3iofYDkYXyTlSXdW+s5dMTL7BJel4WnFR4JOGBu1QXwxoFX1lOvXw6GkTx66uoGhryhyRaP1UpWLk8BGJKTzCIF33qiOOlg8KjngSpn+S6Kb0CUtUbqWlDp1y5UjyLuXDlWhi+CTOir2955xAvDPBitbYgyGjorxQsb/thoh4gyCxESYzTnQO92kWqwcidE3Y02YV9ycQ8ZuNRKxEYV3wwf/bTbSHsX+dufw5Sh/ssTh0nMn7TfX6Uvon0+Ymg1XyHEOyJ0jgEUzTwVxIA8imJyIn9SamEV77JkMw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by DS7PR12MB6310.namprd12.prod.outlook.com (2603:10b6:8:95::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Sun, 20 Dec
 2026 06:07:37 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0731.011; Sun, 20 Dec 2026
 06:07:36 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 20 Dec 2026 15:07:32 +0900
Message-Id: <DNPC2MSGJKRA.ML21K3Z5HPMM@nvidia.com>
To: "Georgios Androutsopoulos" <georgeandrout13@gmail.com>
Cc: <dakr@kernel.org>, <rust-for-linux@vger.kernel.org>,
 <driver-core@lists.linux.dev>, <stable@vger.kernel.org>, "Abdiel Janulgue"
 <abdiel.janulgue@gmail.com>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "Robin Murphy" <robin.murphy@arm.com>,
 "Andreas Hindborg" <a.hindborg@kernel.org>, "Miguel Ojeda"
 <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo"
 <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "Trevor Gross" <tmgross@umich.edu>, "Tamir
 Duberstein" <tamird@kernel.org>, =?utf-8?q?Onur_=C3=96zkan?=
 <work@onurozkan.dev>, "Lyude Paul" <lyude.paul@maintainer.cc>
Subject: Re: [PATCH] rust: scatterlist: reject DataDirection::None
From: "Alexandre Courbot" <acourbot@nvidia.com>
References: <20261219194138.1281692-1-georgeandrout13@gmail.com>
In-Reply-To: <20261219194138.1281692-1-georgeandrout13@gmail.com>
X-ClientProxiedBy: TYCP286CA0197.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:385::11) To MW4PR12MB6873.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|DS7PR12MB6310:EE_
X-MS-Office365-Filtering-Correlation-Id: c61ae34f-d314-4ae8-ff78-08df5e5f8b27
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|23010399003|366016|376014|7416014|1800799024|56012099006|11063799006|6133799003|261009223027099003|22082099003|18002099003|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	jWqQDygJ2kKHLYMSruaiXaMt6UhzjL5L8QhxtGpn80HV/UyLhbEzKrlB8VJ8Gqc5eBy7O6NhcoofzKokEYd441THPodwv+6sFL1mK620t+GalMJctmgnpvEK0PDXrFFwVpqjV0XLVcbDOPrVmvKckiNT+zJnreJpwa9CQap0atYiULLYqjTMFqA3Zo2Q84tcq2qiYCsPKrORwqJf2hCyqFA4ClF6QXCyhskWB26p8z/4PUlYFKpPn1IJkhEh8g1QMQKWhMnZ1Rj7mpygRnvV3Wgg95LeVJUZOZ3VR6Noyvcel5o/5SqePOoEMGyW0KETv+8erSAGkU6kAv09t9DekQeBL6MnKadsKQZm405l/i4OUMQJjikaLVmFa9Sj4wm6vKjsEOKwotjd65AlnQJAU/MEDiTjkbHwTNWXmizjGfeKl73fSKurJrXjb/81LnkQC/S6jLnJF0F6nrKEMQvSqzFpmzX8pp3exoGZzNKDb/5qWsLoEaBbdpWTv1YWqwLtwtUJJnmqPJKwyGq3G+aaFy4gx08Ru2wzYZTWfgeH7QnjZkLXdE4jpDeoNYT/WEGJoj0uT8epw3rS6oz6djm+LvsHd0vY84b1EpEbHoG1jMquG6f63Sf+pOuglkgsuAAPtKn2apxJCB1e0ykV7QRWFjtXTm8DIv5pVFaL+zMNT70=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(366016)(376014)(7416014)(1800799024)(56012099006)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Zms2RVdNVTRHN2JVN01waGl2ZklXSlRTUFhYZHJQSlFmOXRYTVJmWnlVa2R4?=
 =?utf-8?B?Yk5nN3d6dXo1N0J1cThPaVZxczRKV2o5bWJRNDhsNDZ0ZlNaYzhlNHhpMkdP?=
 =?utf-8?B?Zko5bWRaY3lRYWJBcUFXeGlMNTNZZDR5TWpscVVLYWx5L1EveS8wM1BZSVo3?=
 =?utf-8?B?RG9wRlo4c2J1M1o4bXdrK2M4S0g2OEtNdVZRMmw4blhVZkRGbHdFQUE1S1RC?=
 =?utf-8?B?Zm9SMUxtbXAxUktGWWU2N0JMRGNuV1FCUzVxaFZmblNBR3RLQXlRNTVITVRs?=
 =?utf-8?B?bmVxejR4TEl5djRxVjNQNWxieDdIRXFsSlNqMVJyRDFFMzdSZGhZdk95ZExp?=
 =?utf-8?B?ajhkKzc4aGdjelhENitZc0s5WHNVRVZ0QjYwWVdWbzVNZ2YxSkJjNWZnL29P?=
 =?utf-8?B?TTRGeEVWTjNIUGllQjZERTlIU2E0alQ3OVNCWjg1T01vQUhVajdBOVZXTVAz?=
 =?utf-8?B?amxCWDE3alZxdlNTSVBSbGh5cERSMm1Pd2ZPUHNYSExVb3dpaTVuNG50b3Mz?=
 =?utf-8?B?WXYvcWlwRiswTWViVWNPYnB1VDhkUnhXeU9QT0hkYVRIMWZ6eU9UOHRycnU3?=
 =?utf-8?B?T1UzTUJydTdJWThEZFN6a216R3UvYVpyZHE4dkZVeHVTczNTNGRQR2JuSXN0?=
 =?utf-8?B?UW1Uc0hYU3BSNXBpN2FER3B1K3kvT3cwdzBjaGNDUkFDL2dHQ0F5TGhxYXBo?=
 =?utf-8?B?V0lqeW8wT2pOd1B4SGJwYzc5WkxsZ2E3cDFtVE9ISFRGaHM2VXV4TjFPaCtt?=
 =?utf-8?B?VWJVbUpkaWMwWEF5VVFkeHk4NW9YemJKaHptK0tWNVhWRXZzWTkxSVJYdldO?=
 =?utf-8?B?WitvditheUltWFBXN1J0QXlNd1dnU3lhZjlxcEdnN2RnUlJtR1haZUJTMGhu?=
 =?utf-8?B?SXZEWTBuc3l1VC9GNEhRc3hoY2NSOHBaRkF6bHdmVEplVlJnaUxlYXNsbEVU?=
 =?utf-8?B?NlRjV2ovNzAydXVGQUlXdFlTQ05mb0hoSk4zbVVQWmovZ2NVZ0R0V2VKQXFz?=
 =?utf-8?B?YzdCVnoyZ3dNR1ErRnRLd0xqZFFRaDJFR1YrTUZ3eURFa3FXZWtxbCt3cUNR?=
 =?utf-8?B?M0ZuSFZjTUMwVkdHci9mZkJCelp4R2VlR1NMMEdycFE1aS9JbUZieFg4UFdz?=
 =?utf-8?B?bUk4SkxMcXpFYldwTE45R2h6NGZJNFA4MlNjWXczbDRxY0ZZZVdrK3NxQXpO?=
 =?utf-8?B?WUZzS2J5MnNvbXA4b3hrL0FSR29QcHM2SUFDTThxWFI2c2ZqT3VtbjF2b0Qy?=
 =?utf-8?B?T0hWcTQ5VlA0VmtKcm81RmZaR0t3andOSVFiV1grK3IxMFZRTmxOcWpzVWFq?=
 =?utf-8?B?MEpoRnpOeFV5QXZYOVVINTFZemRTcHdJTFpDOEFSVjJUZXIyREQ5ZE5iYkZY?=
 =?utf-8?B?YkFJc285ZGIzVjRjanhDVzg4R1RPMEIxYWtKcmkwcmJkQzBybWxLNFJWenkx?=
 =?utf-8?B?UitjMk9SQlVIS1k3NUJsZDdubjIzZDFvU3ExR2phTGZlUEpiTmJBb0JEZ1Ja?=
 =?utf-8?B?SnZLTlhTbll3S3RNZ3NFUUN2UmRvWks5ZGkwbzlDOWdiWlc4RUhxM0JTOEhG?=
 =?utf-8?B?KzJpcldvOHo1NEI5V3N1cjlJd2R2RU42Wnc5ZEt3RXFtbnFhUGcxbkY4YlNI?=
 =?utf-8?B?SlgwalpIOGhQYkdiZ25sejVpazYzMWpwWlJseDhKTnFyRmtqZFcyKzV1eko1?=
 =?utf-8?B?QzArRzZBUVoxWkZyTjdndm5sai8wZXduc1JYcGg1OUZUZzl0bERkcE55aWhW?=
 =?utf-8?B?UWR5TmtKVWZHeVVEVFNzcWdXd21yall0bTVmczNFanljckFhSVo5YnlHSWQ4?=
 =?utf-8?B?ODMyeVpHUk9sZS9DMW9vUjl3VzJvTW5Fcytzd0lyV2lqL2QxYzZWa1E2QzI4?=
 =?utf-8?B?b3ZGai9GTjZrMW5jWi9IYXAyK1ByODVEVkdFdlRXMEVjaCttalhsaHk5c0NU?=
 =?utf-8?B?T0srS0YxZG9OSlFhc2JlcUl5bVJjSk5JcXlkTXFUcytSRnJ1UFBRTmxDbStQ?=
 =?utf-8?B?NHJ4L0lpdWpoV2NxTE5sakp6V2lGeEh4L2x5cU5OS3pqN2k0Q3lSWVh3TG5K?=
 =?utf-8?B?c1ZpS0ZhY2ZnYm5mZ1N3bGdmVEQwa3FYNVlYWXoyTWVhcGRxQ0xZSmhMTGR1?=
 =?utf-8?B?UTVPUWttemRrcncxY2Q1SkkrajYvbE9QUHorWVFpeE1nczhiWEVBWWVkZFZ5?=
 =?utf-8?B?SFdrbEs1T0xnMGRtdnpXVElHZ2NhL2dGYlNKM3hYRVgzbU9OdCt3b3RVdVZ4?=
 =?utf-8?B?RE5mRk01cTF0YnlleDErSDVxSFB5NWtEYU9BNytzK0VaQ3RFUWFjcS9kQTJ5?=
 =?utf-8?B?TkZIOFV0cW9PS2wyMlE2L0Q4YUtTVEl1MUIyM2VmUVpOV0UvM0txdXpVZEZ2?=
 =?utf-8?Q?gPvLUZynwTXDZhkmTyxVWTRl6gIWG6TJrwxt59rPjkxaN?=
X-MS-Exchange-AntiSpam-MessageData-1: xFE8dM2L3B+uMg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c61ae34f-d314-4ae8-ff78-08df5e5f8b27
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 06:07:36.0577
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yLRv41FZyONzo2GDjX1bg/T+sOW8Izq4FkQx+ODDturJGjcplmWNgN2eO0w0go92jTlyhbf8FgeciDqbQiQqKQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6310

On Sun Dec 20, 2026 at 4:41 AM JST, Georgios Androutsopoulos wrote:
> DMA_NONE is intended for debugging purposes and is not a valid
> direction for DMA mapping. Passing DataDirection::None to
> SGTable::new() triggers a BUG_ON() in __dma_map_sg_attrs().
>
> Reject DataDirection::None with EINVAL before calling
> dma_map_sgtable().
>
> Fixes: 05aa6fb1c21d ("rust: scatterlist: Add abstraction for sg_table")
> Cc: stable@vger.kernel.org
> Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
> ---
>  rust/kernel/scatterlist.rs | 9 +++++++++
>  1 file changed, 9 insertions(+)
>
> diff --git a/rust/kernel/scatterlist.rs b/rust/kernel/scatterlist.rs
> index 3a5250f85000..8d670952ebf0 100644
> --- a/rust/kernel/scatterlist.rs
> +++ b/rust/kernel/scatterlist.rs
> @@ -204,6 +204,11 @@ unsafe fn new(
>          dev: &Device<Bound>,
>          dir: dma::DataDirection,
>      ) -> Result<Self> {
> +        // DMA_NONE is intended for debugging purposes only.
> +        if dir =3D=3D dma::DataDirection::None {
> +            return Err(EINVAL);
> +        }
> +

This made me notice that all the mapping and sync ops in
`kernel/dma/mapping.c` do a `BUG_ON` if `DMA_NONE` is passed, which the
Rust interface currently allows easily.

How about just removing `DataDirection::None` altogether? It is mostly
used as a placeholder in C, has no user in Rust, and the equivalent can
be represented in Rust by `Option<DataDirection>`. This would solve this
issue, while also providing a compile-time guarantee that the core DMA
ops will never hit that `BUG_ON`.
