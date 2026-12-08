Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.195.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796746623;
	b=s0xrI5xIprK2WeWOOr6HWUJq0veDclWjUYmQHbR0j6JVI9fF+HoHmuhxInUWmfThqm18
	 uc9jZiWe+qja5rCeYLSkR5A22kSsBXYaJguOo5aCj2s9PNIJrRsWV3w5rArx7leAPMbYn
	 AKswh0AoEyYpiMyB9MryleWECXt6l/ej7wMQcXions7yBJgONxSZtdGomzcy+KX3m1gWS
	 NHEHqWPZrdIbNRaHGTX60MLGjZU9HbRa6NLmVgQJ8/oZQ4+dXj8pwOweYTuuQOamPJQQg
	 CDkpfqxp9s1CqsJ6a4fjCY9ebzHaN4qjT1GYZfgAI26aURZsiIHYFg4GydWRHrFMnyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746623;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=lb9fXD8YZ2VwyP6dwvqJWGeuA/idB423tuyBamKcd4w=;
	b=xfT3K7iL7UMnMeMSReCMYM3yLpjgzA6Zr09RYJ7kEpmgOhxE80p5hMG+owvREwIOap6j
	 y+fMNbp1AAjE9Z7T0xdBO3MgzVu5c+79r2vFZqalY86/dd5GkQFuupd4OYybkgVvTK1Vo
	 FRmf57qBCIk2yZcHfyIVt8W1UP/wAQH+/KwM9i0i5AhdwdU2nuhJRPfHz2l5WnDLHYQKz
	 NCuy1gjIg+LvdMbb7XFbSphBkdTe3VJJ6bRhbENMe8u3JYhpNrdw/eRGcCriDLEjt40Gq
	 FihbmUaWhob1cuzIqB2z4GCtd0B9scKG2eg+LcadxZFofKBYOoe6ZBqAN0b8sYnehEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=ceBAp3ht;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.195.133
Received: from CWXP265CU008.outbound.protection.outlook.com (mail-ukwestazon11020133.outbound.protection.outlook.com [52.101.195.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA2FE606A31D;
	Tue,  8 Dec 2026 16:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA2FE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=ceBAp3ht
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fcajJo3IRbqzYtooYXE+kuUYZIyCQRBKzQ0zJgarsLlVHQYXD3f7+heO3p4Byc5RUzAIzq6FEHy0S7vi/LswAKdsl19B9pNhuphmNXSuRtveHXpkaFBdZ1th7+pVnqV2kIJvy2OUhv4lFkLA7JtH+OO6oxWmWd1V2pSrirRmDGm1Vt6QxHo5U8APVsDe4E58z2K3mdQOSXsoahMJFb7QnyfTiUjg4wbZ1AVL6xmG+05tlQk2JKuvdk3X1NVmnVz2EKFw2T2W2On7OIkc8XuKLvp85Is4YOZ+Tz3kiEmya7uW7Gk8y32nlpW9L4OLSAUK39Txj+RRbmBIVlQ8Vw/dQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lb9fXD8YZ2VwyP6dwvqJWGeuA/idB423tuyBamKcd4w=;
 b=YrlajpwbUC4mFoyFxrM+wgQmkIZ6kRAh7k0/YOcwE8hFtX/zdsLFt3cFckjYZBSGKqZxavNoG4VGXKYKVYqEJKB6+eKzsnB3Fkd1A9iQD8+kzYVX1/bd4IkTGG0RGUOw5MK3gKuIhQPsw2ukqlHfroH+/b9AARwpHAfGZhglCjo3XVesgx9rCCjHOgyQMSJxng6zZ/Xa5vNS1aMWrWiYV8nJoHhfnJj7yN9kEhBuY4MVNkr8nHXIE8/39qHjtI2LEc3H4IxAs4bBJIh3dlmrRD1t2oYO3Dq2zuaRyyRlJjgvJYjuYMzc1NBC2/Zoa41WSqGJxLdMfVyOt8EMbdwRWw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lb9fXD8YZ2VwyP6dwvqJWGeuA/idB423tuyBamKcd4w=;
 b=ceBAp3ht1Uf64SWFjITnj4VTIfku4uoHa10l1VDwcNOfzKnIv0dEBgtn0boo9G0ojGXqiFBVCnM/A5MZl2WYL6JlUsfRHkLPqAaisS2ZsYaJGTC9e+HIZCpxrtXus4Hzx2h3fk9GUwZuz8cvFN1fgFiy5GOHjQ6qKy7brfISBfc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LO7P265MB7849.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:419::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 16:16:59 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 16:16:59 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 16:16:58 +0000
Message-Id: <DNFHIPMOZ1QK.2NLFWUXR4WPV3@garyguo.net>
Cc: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Rafael J. Wysocki"
 <rafael@kernel.org>, "Johan Hovold" <johan@kernel.org>, "Miguel Ojeda"
 <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo"
 <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Trevor Gross" <tmgross@umich.edu>,
 "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein"
 <tamird@kernel.org>, "Alexandre Courbot" <acourbot@nvidia.com>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, "Joel Fernandes"
 <joelagnelf@nvidia.com>, "Christian Schrefl" <chrisi.schrefl@gmail.com>,
 <driver-core@lists.linux.dev>, <rust-for-linux@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: Re: [PATCH] rust: devres: check that data is still valid in
 Devres::access()
From: "Gary Guo" <gary@garyguo.net>
To: "Alice Ryhl" <aliceryhl@google.com>, "Danilo Krummrich"
 <dakr@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261208-devres-access-check-v1-1-7df0e77b38e9@google.com>
In-Reply-To: <20261208-devres-access-check-v1-1-7df0e77b38e9@google.com>
X-ClientProxiedBy: LO4P123CA0309.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:197::8) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LO7P265MB7849:EE_
X-MS-Office365-Filtering-Correlation-Id: eff02715-ec65-4d7a-6676-08df5546afa5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|10070799003|1800799024|366016|23010399003|18002099003|22082099003|3023799007|261022105027099003|10067099003|56012099006|261021123027099003|261028144727099003|261026140227099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	qSblZjtz9A8aZI63ZvhZP8BJxEglPUrG+yEwQaiRxZ5x8BpkYauCt5Wm+T58IRopndpt/lYDe1FnTIBkzdYQaeDaZsE0i06nKDP8kKgzrpdikBhgJqtO0djG+GLsIxyHIHoEi2x1wOCsxalXRASL8GxtUPaBpiA4+ZIqvaX+YpoCBn9cjT39iFvmmejOERDS4eK6d5oTKTMPhyi6DEv34ZcY+PBi84yW+VDq/6XZ+bfxsAQkeQPRN8vgfgSL9NJePBPXwy0c3UoMeexNHEqt6vHkCo4Wag9NbfpIa2nPaAEmAgC0chPj0x3X6maLXQN2DbsYzGWPRseQ5IB+9oCl2q5+RJeYX7mBEXdhuXBldXlSjDfbRXkqw9KivYdSqkc1Cx+cRiNoSkYK/zyTNqNbPwEuIVs8nxcKyCIV68EikJiZ8hETcU5UOWQ8+E7oBUpd40tzAgd/bTsHIWDAkoYrr3Y/15Wc9e+K89zEZzSVWLKjg3cF7GlEAgTDgRWFszDAbNbn7MmhwNaDEyj8uU6tIRJGjNm8gSV2OMYMgSddYVHI+2eEOs9nTf4d18trsr8IY99d0T9KS7cq4CuQkJbtiDFfyd/8vL0R8lXKiWjXPPEe4icp3G8o00IogBhqw7n97Bgm2+/YFrWedxFxES9Kchdpv3Ir0eFkH70KdvR4rvQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(10070799003)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(3023799007)(261022105027099003)(10067099003)(56012099006)(261021123027099003)(261028144727099003)(261026140227099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NWx6TXFoOFRiV2g1SVRteElsMUk5UWlsbzAzYXUzVTdCLzVPQmgva3ZFQVZU?=
 =?utf-8?B?TXQ5NDUxdWIrWjk5anRqVWk2TEJiVDVSU2ZxbHhRVUJvNCtUbERQS1N0QW1p?=
 =?utf-8?B?YUpmMndYbVhLRGdhKzZPSVFaT1I3a0IxQjlQa0pnOTVOSFVXUlFZN2toZ1dE?=
 =?utf-8?B?YmZCOW5kZU1rcnZSVG5VWHB0WDJhSzAyVFhVSmo2VDVWNlNhaE8wcFlnTG0v?=
 =?utf-8?B?dUFxTjFHSlhiQWwzQnNoZUtWT1BTK3QzcEFOWm9BYXh3VGdPdCtOWStzTTZi?=
 =?utf-8?B?dlRTeXdNNS9mOXFxUTYvVllFSlNrVHZpQllmZSt6T2luSzRVZzNlZlJ5WUhs?=
 =?utf-8?B?KzBLd2FRVFlKNHdiUVlEL0RqZHlNK2k1UXZsNlhIMUtyMjM0YXBFOFErVHRm?=
 =?utf-8?B?eDkyOUgvNlAwdmZ3SHF6QmxFYk1OczVuZ0RUamlFVTBUS25vRlpTWS9uOTZy?=
 =?utf-8?B?MjU3VHhEVjhIR1h6enNMTXYzSGFiaTBQWUNCVXRYR0VnbFEyM20zQWs1SkRa?=
 =?utf-8?B?akNZQ3Mxa0piREloMlJyNklBYzlrbUc0eHl1YVkwaml5KzkzbzlzVG9RTXRK?=
 =?utf-8?B?NHBkTjIzMkt6RHhqaVMzb21RaHdaT25PMHZoY00rbHQ4WEZMSFRnclltL2VG?=
 =?utf-8?B?K0prT1RLKytBbndtQkhtUWp1MWMweG8xMm1Vam4wNEltVlhGTzI2cnQzUjVZ?=
 =?utf-8?B?VTU3YXczeWZTMXdsSkdRYlhMaTZ2RVYxcHJ2NlJleitxdzFsbkFXL1ZEdG5s?=
 =?utf-8?B?RGpteVJiN0d5ZlhoZkZxSXRySXQ2RitCTGFuWG12RGZDRThUVE9teGpDamtj?=
 =?utf-8?B?b2IydlE1WVdKU0I5S3g3clRFUTQ0ODV1VVI0VnQvS3gxZkJ6eVJQUUJsK2xH?=
 =?utf-8?B?RUtsSmhIRzBENXVQYlY5eVZFSG1NRjg5dktIU2FOZm05OTN3a0Jma3drSXVF?=
 =?utf-8?B?eUZKV3J6Q1g5SDlJQ1gzWE1TRVhZZGh4RmZOWEI0Mkh4Rk9VazZ5L0NKUGx2?=
 =?utf-8?B?YldDVHlZVWgybjY5OU1SLzBnUjRWelAwbGxUSG5NZ2RoanM3VklHc2pZRStT?=
 =?utf-8?B?ZFNDMjhHTDliQVRIZmRDTzRnc25aY3hLNFk4OGxUdUpSV2ZadUJ2WmdLWk5O?=
 =?utf-8?B?SG1rZTVmTExrNVJ3WktBMCtEUVFTY3ltWUc1YlEwb1BiMUNCMm9naHlXS3JS?=
 =?utf-8?B?Z1R6aE1OVDlZdHJ6bFFRL3F1WVlqYy9NL082MWM0aElaa0tmNWNSS2ZveXVB?=
 =?utf-8?B?U3pvdkFDU2lrOXEvU0lhZHEwdW4zaU8vdHNBMVc2MG5jWWtCUmNXYzdxWEV5?=
 =?utf-8?B?WUgxOXBvZGVOT1F6NzFSR3dSbHByR0RqL09QY2JJYlV0N0VNV2pSS0FsU09C?=
 =?utf-8?B?K01mbmpRek14SXVuQmwvcGQ0TjlvcnZJbnlMMCtDbG56VWZDYUF6aytZRysr?=
 =?utf-8?B?V1dWZklGdjdDNzRuSlZGdU5kdHY3RFpHZm1HeCsyWTZNeC8rdks5U1l4MHZu?=
 =?utf-8?B?Y21NakF6NEdUdFljY0tIcWhWZXdoeTFDeElvN1VRbGtoM3l1THZDcnBaVXlO?=
 =?utf-8?B?RUdxL3dCWVBMRFU1b1JsSmVMS0xKNjVoc2U3VVFsbzJtOEo2blpsK0FpRmdU?=
 =?utf-8?B?RWxqRFBiZnYxTUIvblVWRStId09MeTlYN2ZpVkRXSUZSZWJ1MWdSS0JZS0R6?=
 =?utf-8?B?d2o1bHI1WXF6T0RKMHIrTTVDbEdRSUU2WWpZRDBoSHM3cHQzSHcraVJNMEJZ?=
 =?utf-8?B?cGNMYTF1Z3ExT1lFRitiZXROSU0xNnROclhqSWRPVm1PazIrZ3pUUFFDNzRy?=
 =?utf-8?B?bk16c2VzRFR3M3ZhcEVkTkdOdks4anJadDFoYU9jM000NFNmYkJ6b2RqdUZT?=
 =?utf-8?B?YWpSYmdiajV2QzhJS0k2b3BVTk1idzRPL005QUdjSEdaS3kvVm5CeDJ1bFI1?=
 =?utf-8?B?ZWtKSzJXVDE3WUZiektZQUUvR25Dd0ZuZW55RUhlbVlBYkFSby9raWhIanpC?=
 =?utf-8?B?eUNuMFl2bS8rbytpbWhUMldyYkhJN0twZXpTeUl6ZVEvZ0VpZWZNS3F5aUhx?=
 =?utf-8?B?d0V5d1dPM2NaTGFqK0pPWFF5WUFrQU9MMm1KS1R4Q3BZS0ZpR2N3NDJrRU5V?=
 =?utf-8?B?Y292U3VZVWV1MkQxRlBuT3hFWW0wbkM1UFFSL2FqZGl3YW51Z2tEeDN4NzRF?=
 =?utf-8?B?Z2p0OXI4REVoTGtONkFDRjhKeERxeFNpNWZ3MU5vUTlKMjZBWVRJY2o3aTFD?=
 =?utf-8?B?bzVmb1ViYWc2MkZZOVAwTy9IbWtEMnIrKzl3UzFZaWVsWDUvbms1eHh1c01h?=
 =?utf-8?B?SkF6VUlnMW5BVTZKNTlIdWhHenNVTE44MUo2TFFsc3BWc1pzNUFhQT09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: eff02715-ec65-4d7a-6676-08df5546afa5
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:16:59.4083
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: w8li2yU1HfHqFFNm0rg+/1g00a+UF+OjU9cDWDqjborpnK9epsCLnZygtlKQadMnmCfXZ3OQhS/38Xbf69HqJA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO7P265MB7849

On Tue Dec 8, 2026 at 9:04 AM GMT, Alice Ryhl wrote:
> Devres::access() currently assumes that presenting a bound reference to
> the same device guarantees the encapsulated data has not been revoked.
> However, if the device is unbound (or probe fails) and later re-bound
> while the Devres instance is still alive, the device pointer matches
> even though the data has already been revoked, resulting in a
> use-after-free. Thus, check that the underlying Revocable is still
> available and return EINVAL if it has been revoked.
>=20
> Cc: stable@vger.kernel.org
> Fixes: f301cb978c06 ("rust: devres: implement Devres::access()")
> Signed-off-by: Alice Ryhl <aliceryhl@google.com>

I think most users that can use `Devres::access` would better be moved off =
to
use lifetime-parameterized device resources, and move the rest of users to =
use
`try_access`, so we can get rid of this API.

Regardless, the fix LGTM:

Reviewed-by: Gary Guo <gary@garyguo.net>

> ---
>  rust/kernel/devres.rs    | 11 ++++++-----
>  rust/kernel/revocable.rs |  5 +++++
>  2 files changed, 11 insertions(+), 5 deletions(-)

