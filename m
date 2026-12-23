Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798035328;
	b=ObIKRyfKAmBFmhqDZu6/YveFDKR9ez42sLbIeeb/qxU5f0yhVPz2M6TGd1XfEIEqJAW/
	 Y/Rhi9CxmKGUH8sUQ/FZemVwdzk7pjtD4gxgQl3qbnHKV709k7ISK1XQAfY/dlkN7kKqB
	 poIcK+8GF6R+as3eIapAI0kJ0bZggQzrWVrwxYppHTOUPRi283wO3cpoeV5bKw7jah5IW
	 6YNSPcwdU1JdnpMcv8yqd0yc+VR359o7twjHdyoVPJSKrT8I0iU7vsKcBAnu9OowFYNQu
	 0EQi8zkBgcKc35PEBsGO1MRSH75zRmuQmH1gxHD8Wz85dawm4TUS8+uoVHcldYKT+/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035328;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:References:In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=7ZdJABjt+JMNGgTOPmMOfrV6a1YBrRW2XKHt9CefmaE=;
	b=xMwbAJWr23wJK+H2rjN92KfzOL81GkOQBuTVbu/nuWBvbk5TxxSjcMGP792LLfEfo+Q1
	 TQ0WYJNkwNqkLzKU9t/xI/6shM3S9SMlti7Q9XWmPVCKWnE0WzcZQPMG1B1tm/3jeub/1
	 QqCs2q8tSJ2BL9F+HNgfNKtJvzQdJ9JomXVaNEKIIq1X9kc060mqlq7NNg4LGhuxXWuVS
	 AJKtOvNFk0dKnGdffVGYdicFuZgDzgPXFUgCOwjbtGYeS0MwR9iq0lVijZQrs9SVb+oQZ
	 asBgNZGZu3MMBvgx9BMXaqvg+haxMaeIGxx68o1wQNHc3CHmTd7W0sB8qrvdXoOID1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kiouwy7g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.25
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012025.outbound.protection.outlook.com [52.101.48.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EE20606A31F;
	Wed, 23 Dec 2026 14:15:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EE20606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kiouwy7g
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U8i2jHQDRRcYXbiumfTnJFHPWkpp38BvTcuul6x4BKMOkpf/Gb7prhw205S5KiFhlgavEJr+YagSYEqY4fXa3b8wJfczgQWJWiJUEMZuadXEuRXaSFNchAeCvwnIhMeMuLueA5/hGHZKFsYTq++AvxeM2rHOdn5CXcX9y8nbg04W6Ki2utrGwok8vTpOQkG5mjGCcbaU6YJqibcp9H5AcmlhKmuGObWA3lICXf+r2/spMUtzaaIIBQfX8PB9LK15dyC+3zMERrrVnGB1pFtWJHpq7RL/rh7N71ZThM0WInwPpvmWy6VrRr9ARe3NNfMBGXVyC9ZGwFV0oHZdV2X6KQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7ZdJABjt+JMNGgTOPmMOfrV6a1YBrRW2XKHt9CefmaE=;
 b=ewpKaFJBEk64iEwrlMbWnNaqjRAanaku85U8fvYPF09dqCPOpW0DgOtkUBq2QkjnpY0BYXH0DszO4jhUDpAUT5R2ZH/05ZYfS7kSR14wc+zVy5nAp4oGzghN6+dwGjHemNjEgWEWuwVuKYS0T1kZq7strtR1EIFfDJ5oqMTxs1HYjzWcq9qFqIheghuQZpJt+E/Csk/rqBDamkHyMM9jW1fYuBmoSbzISSZFV/umOBKK1SwhHZDPFvOzQu+dE1OZ4hNv0pr9nAbduTKyVcGmpH9zqzwrALTh29KngHTxaYhbxYbJlAzdwfKhI6CEfrn1HydLfB0DvVkioDq4Zdvhhg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7ZdJABjt+JMNGgTOPmMOfrV6a1YBrRW2XKHt9CefmaE=;
 b=kiouwy7g687X0ujeU6wK7F4q7clZPhJ6ba/2z91Am0s7S5lZq2szam7+ghtlFgBlo35JovCKKNKkZY87wXziiQ42h5x1F8I5FctsmBnl6uXYy2Uwx1tpf2DlAXqNLh/j9LzMs5L4NAedrbWOCtMF7nVKEpBKT3fgBxJJKBdDnm4v+Y8ZXG5YepCyI/36WteGP/nvRrgGgHRv1gyIz310EI34CYXn/nh0RyPaqs/GpaKZ8q2b55LwbGNkQGfEtpsei5Mkcg3xws2FbtpDHQ1SnQiryJ6RJGYOxmsdN5cpSoMGSqGZ+Sb+PdC0251goIwqXmowru7rnSfzn+M4P1FJ0A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CY8PR12MB7588.namprd12.prod.outlook.com (2603:10b6:930:9b::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 14:15:22 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 14:15:21 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 23 Dec 2026 23:15:17 +0900
Message-Id: <DNS6BPPJAF85.271YGMPLB06BS@nvidia.com>
Cc: "Georgios Androutsopoulos" <georgeandrout13@gmail.com>,
 <dakr@kernel.org>, <rust-for-linux@vger.kernel.org>,
 <driver-core@lists.linux.dev>, <stable@vger.kernel.org>,
 <abdiel.janulgue@gmail.com>, <daniel.almeida@collabora.com>,
 <robin.murphy@arm.com>, <a.hindborg@kernel.org>, <ojeda@kernel.org>,
 <boqun@kernel.org>, <gary@garyguo.net>, <bjorn3_gh@protonmail.com>,
 <lossin@kernel.org>, <aliceryhl@google.com>, <tmgross@umich.edu>,
 <tamird@kernel.org>, <work@onurozkan.dev>, <lyude.paul@maintainer.cc>
Subject: Re: [PATCH v2] rust: dma: remove DataDirection::None
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Vishal Moola (Fractile)" <vishal.moola@gmail.com>
References: <20261222160254.2340035-1-georgeandrout13@gmail.com>
 <ayvMbA37ppH-llJz@C422HJQPQG-Fractile>
In-Reply-To: <ayvMbA37ppH-llJz@C422HJQPQG-Fractile>
X-ClientProxiedBy: TPYP295CA0049.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:8::13) To MW4PR12MB6873.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CY8PR12MB7588:EE_
X-MS-Office365-Filtering-Correlation-Id: 3df6ea81-a827-46c3-d83c-08df60ff2e01
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|11063799006|4143699003|56012099006|6133799003|22082099003|18002099003|261021123027099003|261026140227099003|261028144727099003|261022105027099003|261009223027099003|261102123227099003|261021121427099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Hzk9i2Pta+H01BHIuTn1vq3IT0fyo8ni0o/j5ev10pyc6kUsiVQ6s458zYQqO67WDTZJj8OuO+7q2NMPmroH2y1yi99kkhMRMb4pGtaBbjxjXMj0eoffbaxaS2BvfXYBH1iTShfyf0BA73a478gGbQ6aAMTqnlviyY8MoBMWAXSmi/2VBU2Acxc+q5MnJw45j5hImUN6KOz9SCbk56ljMPFvsuRfn8BE7dg6q80RnO4nTyaRKyaz71SHZs75CE3XMIJhOsk2xuj3yHNEIaDnNc9YRRYuMTC+zbXmF+w6b+O6+PlbPfE5xB880mapyFQB7ta58C7SdjdZ+Df/3uMBZN0qadWk5vXdjIYV1OWYpmmSVApV241UXPxg16g9aDOLH5yVv+GTNIkgDTpIUGWxlZWxC758Lll9N8n7+06rc03YJkRcbZekI5PVtLh9OjUJMmXvGdx0fVfjCoLCgCaWL83AB/tcD+cNFAvLUjFRzFhjiH20Nkxe0Pom/cCCiO//G1a7t0TJgvGv23TzBZueE2D2zCfQfG1MLO0thojihEhRtOoRmAQCx2hVUM2aHOYp4saSXfMtUUP2l5/rrMZbD25T/d8SUEb/neGMfFgiEbGzTV3l27oYo8REeiS8Q1nCt3s9POaZ0N6GL64uAZGYOWVM1Y+SL0xpRqJbafNizq8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(56012099006)(6133799003)(22082099003)(18002099003)(261021123027099003)(261026140227099003)(261028144727099003)(261022105027099003)(261009223027099003)(261102123227099003)(261021121427099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cjVDcTBWK0N0b0IvM3NMK2NudFZUQ0EvaXlWZU1PbmRGVU9DalRUVVJNLzZL?=
 =?utf-8?B?aVBBcERtVzFraHdjQS9FYmtBTUxwdWZETXBPUTVUazRsWjVmTll1eElxR2lp?=
 =?utf-8?B?TktBeWFzV0dTeDAxeXpCRk90cVZuYkVLT2p3Z1VPTkNrZy9SZFdrU2hwQ2lK?=
 =?utf-8?B?RXMwMHBHNnphMlhrcVdINlFJOGpyTGczU0dvdmxUWVlSV2RmcUlrU1NIMUNR?=
 =?utf-8?B?UTZ4TlBueWlFRnpIYWVCTFBHekVnS1krYXpGMkZiSFg3ZlM2M0EwWlExQXhG?=
 =?utf-8?B?YmhmZS9HT3hyN2J0Y1NuWU1YQWFxRDZ4ZE1KTmphSW1NazBzREhFVzBTczVo?=
 =?utf-8?B?YnJ1K3BzL2E4OVRVUDRNU0pXc0czUmRaZWgzOFhWenBiT2F6bEtobVpnQ1R1?=
 =?utf-8?B?WmFpVnhZaHFFMW1rNkdWQVREd0FtbmkrTGttWThtdVErbFFzcDkvOU83K0tT?=
 =?utf-8?B?WFdNTjhsd0h3dWhMTWpOcEp5RFhaV2Y4bGowSGczM1IvVi9pbllqSXNKeGlI?=
 =?utf-8?B?VklwQlJ4U0JkYUJnTWpEUjU1bHJUaXg3YWdYRUoydGlQZGxSVU05RlExZFRm?=
 =?utf-8?B?MkM4TXYzQ1Y2ejllVUU2Z2pvdU9MTFhPQjhmc1RrZkpXQ21aeG5wOTZWMU5n?=
 =?utf-8?B?YkNQaWVraVM2VE1KakhzdWY2Nmx4ZTh2M0ZHN2w3L3RlSElMQXRZVTJwaXEy?=
 =?utf-8?B?OWxDWXE2aS9OWjVzaGU1VXZNWklzZEtabWpGbC9DSWNBNFZJNElYcXNnQUdy?=
 =?utf-8?B?V3RFektGeUxyblZXUUY2NGZXalpVMG1WQUJaSHd0WTNxSnZKS0dLMUQrdEEx?=
 =?utf-8?B?b3daU3M4dTZZcFMzeVc0M05QMS9zK2x2b1RjMlpmQWxBaFNIVGlScTJTcTE1?=
 =?utf-8?B?eUlIWks0WE8xaC8zSW9sMEdXQmUyQzlFV3NrOHMrWFZxamY2NWYvTkEvUGFn?=
 =?utf-8?B?d01zZ2haQjV4WitrTVUzaFlRYWZRc0RVUUlOMTNPY0hrYVJ1N2Z0eHhpZk1j?=
 =?utf-8?B?MVBMaWNQamVEWXZEUkwzQnJFcitKRmFTT1RyQ29TKzlJaDR4TXY0ZVJkbnY5?=
 =?utf-8?B?Uk1Oc3dMQTlGNE9KZVByVFpycnAzYjY4VE9uTG83RE9RWkNCZGNTODZSOHA2?=
 =?utf-8?B?WGpPeVphZmQwSldxMzF0N3M0c21XWHc4cElNUnlpWEZhRzFzZWFlL0FuS3lt?=
 =?utf-8?B?MW5sR0puaE5aQzJ6N0tlQnoxYy84eWNZb1lWak54L0lSWTJIeE1QRVJoTjBJ?=
 =?utf-8?B?NnV1cDBmMmg3aWdoZlcrSzVnSVJZdFdlOEtYd3dQd0s1QzMwTGlKSElwcmhK?=
 =?utf-8?B?MlV1bmx0Q3ZuUC9Yb1h6emtGU0Y4Wk96MURDQVJIa2c4czV3clZQZ3pTcitX?=
 =?utf-8?B?NlBxN29aa3NJenEyS3ViM0x0dVQwYlhIUlVkZ0UyNG1XL2xCQlhBcmJ2U29n?=
 =?utf-8?B?Tmp5RGQ0N0JDOXhrR3ZOTmlyNlc2V2pmQWFPamlqZEtJcEN3RUZSRnBiZm84?=
 =?utf-8?B?SXJaSTQ5SEVFWHRDRWhOVkIvVTNoZlVLZjBoVm53THJNVVhHYlk2YUhNRitr?=
 =?utf-8?B?ck0vRm5hVy90YkpRT3JpM3EvcGNDQ3ZleldTRDRveG9FSkQvakdMUEM2T2lH?=
 =?utf-8?B?bVlhcnB1eXVXSEdRYkVheFF1anFUZCthR01BbzJXRlJsWlhIY0VzeTdBZ1VL?=
 =?utf-8?B?bWlJR2VxV2FSOGVwUXN4ZnQzRTU1UUp5UHJtVjdZeFJsWnY5R3VYK3o5RHJ2?=
 =?utf-8?B?MnF4Z3g3R2dudGczOSt1elQrZ25wamRQcnh6eGU3V3NCQmJrSFM0eHZvdi9Y?=
 =?utf-8?B?Y251Q1dSdm5FSEo3OVdZVDZpSkYrbkM4Qmk0UDZkUzk5dmRjclpiWFhlVkd2?=
 =?utf-8?B?VWJqQmpJN0xmb2tGMjhGTS81U0EvUGw5dkFOeEhHR2oxYTN5cUhEOFRiSWRa?=
 =?utf-8?B?YVBWTzRmajV5Y2hVWXZKa2pqSU9nZGVBelN2OGxyVDlscG1MUngvWVRQbS9M?=
 =?utf-8?B?bmZ2d2ZvLzVXUGludlB6Rjg3bHBqVGZtRk9jSENTZlU0ay9OU2p4ODRZQnU0?=
 =?utf-8?B?KzJ0VkVhRnJaQVp6bWE3ek4wZE15T3NSZ1V4N1h2eVlnVUZvSExZSzZuVUc5?=
 =?utf-8?B?dzlKLzdCNlZBKzVrZWpYekRCRmNuS1QrV1dIeGdNaWM0VTVFTmMrWU9UQnpU?=
 =?utf-8?B?NVdkYzdoVzB6bWhmbFFSQm9vL3pGSFBZNXF4c3FWMHJFQXN3TitKbDlWN1lz?=
 =?utf-8?B?b3lQclkveG5XRHJTdFhhcmd4WjFLYzU2dW9KZG1tUXRZVmNSWWhjemplSzd1?=
 =?utf-8?B?RTc5USt1ajYwT0JLclUvcXJZb2xTUGw5Y1FWNkNWZStKc0tabldMZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3df6ea81-a827-46c3-d83c-08df60ff2e01
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 14:15:21.8168
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rvVoL8+jjcuE875Ec/CwbhorpaSm+gvdQvvl2Hdj19Yxz8T0vQYZvEMTOxzFcxQkzLKVnw7wTD/ngO6ic4VU4Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7588

On Wed Dec 23, 2026 at 10:28 PM JST, Vishal Moola (Fractile) wrote:
> On Tue, Dec 22, 2026 at 11:02:54AM -0500, Georgios Androutsopoulos wrote:
>> DMA_NONE is intended for debugging purposes and is not a valid
>> direction for DMA mapping or synchronization operations. Passing it
>> to these operations triggers a BUG_ON().
>>=20
>> Remove DataDirection::None to prevent this at compile time. Users
>> requiring a placeholder can use Option<DataDirection> instead.
>>=20
>> Fixes: 05aa6fb1c21d ("rust: scatterlist: Add abstraction for sg_table")
>> Cc: stable@vger.kernel.org
>> Suggested-by: Alexandre Courbot <acourbot@nvidia.com>
>> Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
>> ---
>> Changes in v2:
>> - Remove DataDirection::None instead of rejecting it at runtime,
>>   following feedback from Alexandre Courbot.
>> - Link to v1: https://lore.kernel.org/r/20261219194138.1281692-1-georgea=
ndrout13@gmail.com
>> ---
>>  rust/kernel/dma.rs | 7 -------
>>  1 file changed, 7 deletions(-)
>>=20
>> diff --git a/rust/kernel/dma.rs b/rust/kernel/dma.rs
>> index 580e1c3427bc..19d05f667758 100644
>> --- a/rust/kernel/dma.rs
>> +++ b/rust/kernel/dma.rs
>> @@ -322,12 +322,6 @@ pub enum DataDirection {
>>      /// The device will write data into the buffer for the CPU to read.
>>      /// The cache for the corresponding memory region is invalidated be=
fore CPU access.
>>      FromDevice =3D Self::const_cast(bindings::dma_data_direction::DMA_F=
ROM_DEVICE),
>> -
>> -    /// The DMA mapping is not for data transfer.
>> -    ///
>> -    /// This is primarily for debugging purposes. With this direction, =
the DMA mapping API
>> -    /// will not perform any cache coherency operations.
>> -    None =3D Self::const_cast(bindings::dma_data_direction::DMA_NONE),
>>  }
>
> Thoughs on leaving a comment in the file explaining why DMA_NONE is left
> out? The enum's doc says it corresponds to the C enum dma_data_direction,
> so its not obvious. Maybe something like:
>
>    /// DMA data direction.
>    ///
>    /// Corresponds to the C [`enum dma_data_direction`].
>   +///
>   +/// `DMA_NONE` is omitted. It represents an unset direction, which can=
 be done in
>   +/// Rust using Option<DataDirection>
>    ///
>    /// [`enum dma_data_direction`]: srctree/include/linux/dma-direction.h

Not needed IMHO. `DMA_NONE` is C band-aid, that is not needed is Rust,
and thus not worth a mention.
