Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797447711;
	b=1F69qCrY2DoPsTChqTheu8tAd2f40bGUUmvqt33zC4/b0pYEsNEtU/PovV0ruEGmoOFf
	 rTHFMWNuW+fw0CKo1rkPIRh2W2G8pWocmbAM1489URIVInpP772fk8sPi+dxKowTBW3lN
	 h9fvQSH1YTJ47zvd6B4kwfmHuQlzQHs8kVkVGIlHn0yUWap1BYRILFeBb7Vmer2tEhumu
	 9aDWY/uj/ca1HPltlOnCSYXzaqgsnbUzt8SXDgeGRkWrYUgu4oYUo0BqpwqM+LAY2WUsj
	 4dMn2ledkCQFtxNprMt3mmIOwvf+FeJ68+K/d0MpDtjTsT+QU2K6OpnTrVSVZvEUrQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447711;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=aLysx/If8Azg0KsFiKi7kgIZeuPH/W3Ws3pdXry+3SM=;
	b=PBiAVbK96V3uasH0qtKl/QWOAqcHtSP0d5QmTY8p7EIYP7INuUs3sTXY+m848WSqToTr
	 rg2MDneSx4Mteh1p2e7iJdcuSv7UTFjs+FO9uo88CJoeAxkr/OCwJo56wOufsAxtV5GLh
	 2tLQ8vOjLCNOZI9AzcQHQD/hWoYcDwOgH9/S3vty9McZ3cNxpXWAJ9Orh93u04lAxtwzS
	 9sFH8itsRhldC7aifnvNEt1NWL/1WR2GPq/uOsItU3+lZs7X1BxYh3QLVns0XzFqwf8gA
	 02gmuoTB9Xc7CDHLjcE2amv2WNtmRciLmy/NJS6Ycv8ZFhsZstwWeuT7XIAVxelgueQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=micron.com;
	spf=pass smtp.mailfrom=micron.com;
	dkim=pass header.d=micron.com header.i=@micron.com header.a=rsa-sha256 header.s=selector2 header.b=UaVhHmRy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.62
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010062.outbound.protection.outlook.com [52.101.85.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 809E2606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 19:01:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 809E2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=micron.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=micron.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=micron.com header.i=@micron.com header.a=rsa-sha256 header.s=selector2 header.b=UaVhHmRy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f5bTJ+4M7pkdAA7uhToUar6RcnrU3HxRa/8jFsc67r9YnY2XkuXB1nfwIrWkvJxJgNG8kb1pcqO4G4WccOOrZDLwFiXpn9urKh0lVqaLJwpwDDXb1I4KQRcVxLFQvAC/07m2yUumQcokK2ejVP1YnXtoKmvZpmdR341W4x3sHb705eSSpOExT7RGrW5ZDhaiRDASUi23+Hia+QNbMC+Y8h9dcrumroV4eTNNU3Hwo5ohrb+jYDR1UO0BJL2OxJU+dNcD1rx3EHDlaSiHIt6qhPsf07QtJ9848241xV247bGecaLsg7TQrqlHMcCIeR1t40La2anwAm2LV1/v/MhhDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aLysx/If8Azg0KsFiKi7kgIZeuPH/W3Ws3pdXry+3SM=;
 b=henfws5WgJYYMWRYK7Em6mBnn9eQoXYgNFrg+ZXO2F+Kh0ZJDKeCdzqXXTKKuBDAv81LjRVmekIsvJSfwvHJ87cnYAHaOqvB56+3k2xLPLPiN7FwCY0GNw9wH2M0ohey0bSlZEjZQ5HvcpyHIM1KJJtQM7505k8amIxP7pFn6QIETQk72I5lZ2egS/jHdaXk8BGPE0/kH0nXsFIB+8j4Z76RF8SOUEnE0Gc9WAj2GJHBNyd6B24A9k3lHlg2qKyMCdQdwcYZOM33NeTs4tO8B1n+QVrIFAZ54uTnd50LeOXGt/mwRlW1qfTtXagPlcA7r/lT4qberbf2qdSAh2Bh9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=micron.com; dmarc=pass action=none header.from=micron.com;
 dkim=pass header.d=micron.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=micron.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aLysx/If8Azg0KsFiKi7kgIZeuPH/W3Ws3pdXry+3SM=;
 b=UaVhHmRy0dlJCc89jHNGPFxKmUI8wk+92X9SMgiTd9L4/v/B5LTIyg23QTJ3drYMSoJ3r5+1r0fRIGOOdznKvBdgjmg1S30L04VxAmZBYMuxumjTn0JWB8qasQSQUfyjraf5TRIRk8j5E8DczmIoV4dXjLracXOee08C4WPDMZNBp+YxcK4bVIcb4TuCM6keCuVhD17WMNVXKTFhRXK5W6BUc+YVVYoxDprbBb8zlBuGv88Z9hrjYnAUWQ/rVbPIa/2fC0TJsTwRYJzy4Fkg48I62dd/Juuinyd3ZtVetv4DEqTPQ6e+tUp2rAlOZUUdGhwR8vSjSB72KKk84tfVhw==
Received: from IA4PR08MB791158.namprd08.prod.outlook.com
 (2603:10b6:207:113::19) by CH8PR08MB494724.namprd08.prod.outlook.com
 (2603:10b6:610:709::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 19:01:46 +0000
Received: from IA4PR08MB791158.namprd08.prod.outlook.com
 ([fe80::8ed4:fcd3:3859:8f12]) by IA4PR08MB791158.namprd08.prod.outlook.com
 ([fe80::8ed4:fcd3:3859:8f12%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 19:01:46 +0000
From: Brandon Busacker <bbusacker@micron.com>
To: Christoph Hellwig <hch@lst.de>
CC: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>, Sagi
 Grimberg <sagi@grimberg.me>, Weidong Zhu <weizhu@fiu.edu>, Chao Shi
	<coshi036@gmail.com>, Sungwoo Kim <iam@sung-woo.kim>, Dave Tian
	<daveti@purdue.edu>, "linux-nvme@lists.infradead.org"
	<linux-nvme@lists.infradead.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: Re: Re: [PATCH] nvme: allow Host Behavior Support Set Features
 passthrough again
Thread-Topic: Re: [PATCH] nvme: allow Host Behavior Support Set Features
 passthrough again
Thread-Index: AQHdjY/lBg37Sve3dESJL2SDc5q/Ug==
Date: Wed, 16 Dec 2026 19:01:46 +0000
Message-ID:
 <IA4PR08MB791158B094004D5F8B95357BC7D95E2@IA4PR08MB791158.namprd08.prod.outlook.com>
References: <20261215-nvme-hbs-passthru-v1-1-31c798fbf08e@micron.com>
 <20261216055909.GB19945@lst.de>
In-Reply-To: <20261216055909.GB19945@lst.de>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_6fdea275-d6f3-438f-b8d8-013cab2023d3_Enabled=True;MSIP_Label_6fdea275-d6f3-438f-b8d8-013cab2023d3_SiteId=f38a5ecd-2813-4862-b11b-ac1d563c806f;MSIP_Label_6fdea275-d6f3-438f-b8d8-013cab2023d3_SetDate=2026-12-16T19:01:46.184Z;MSIP_Label_6fdea275-d6f3-438f-b8d8-013cab2023d3_Name=Public;MSIP_Label_6fdea275-d6f3-438f-b8d8-013cab2023d3_ContentBits=1;MSIP_Label_6fdea275-d6f3-438f-b8d8-013cab2023d3_Method=Privileged;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=micron.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA4PR08MB791158:EE_|CH8PR08MB494724:EE_
x-ms-office365-filtering-correlation-id: 0cf62b47-3e99-4bb3-34f8-08df5ba7083c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|56012099006|4143699003|5023799004|11063799006|6133799003|261009223027099003|38070700021|22082099003|18002099003|261021121427099003|261022075727099003|261028144727099003|261102123227099003|261026121527099003|261022105027099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info:
 vnv2iYLVw10CbeSzdGso3GymsgH6YdGR+oVXbuQg/vtCN4qNwAAhj/U90gRWYuP4TZRXzoorQwIQc58kMH97duyD2keadNDenBbGELH5WcUyyreXs11qignidfr3kT3XGR6dYpevP+EWX1KcayHfsiNJ7LkeW8e96kzyqnDqZz9gtTIVd/e+pm+9U6+oHo9QeFk2aqAVJfE/zYV7ce5NegiHX9PYR4x0MGGCn71DH+ynWL27QbgQKyiaQNupxb2TI3+mmffUzg87UEzAor7tmMGIRDDnprTIJn/Y+uAOWUiG4Mynen227FkNpgNxen6YvpfWTD6p6aYXMiKkmFZlBSXOR2VrwwMGjHPNQsZWe0+WAiqOf2WN/KEPTKbeDjXCUDP8jBb8V5meP+u5JMSlQldSk7ogmXABvxDEAdZKueuS2UmmhHsWilFDmzuYXtAjp43A4dUFEDowzApBk+fXs37r3KL1yB01KJpSlM1HxXHd655UDoMDXFqy5hNuo0fdpu4jeEcLgSlAGwqauow8ZHdUPCM++FO+JeUOUgWaPMAvQ6FuePo6eVHyHQv9RroPZUvRCLm5L4DUifWGxJfZI31FzvI/t9qlRUu2CrFHdNAZHMXawZq9loXTHg8vOUHZ2Wt/8xInU1kQAi2pCG8U4SgSeHVxWpvpnccTADwaaI2gm34amIXIIp0C9on5g/KvhFKyeDMPe88WzIg+kzPtHY0DqUR7MFRaeMz5G1OSuhQ=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR08MB791158.namprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(56012099006)(4143699003)(5023799004)(11063799006)(6133799003)(261009223027099003)(38070700021)(22082099003)(18002099003)(261021121427099003)(261022075727099003)(261028144727099003)(261102123227099003)(261026121527099003)(261022105027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?6LjOVQAwK9UyPEtT1yeqIBjVdWqLCAbkqFjG+9EtQCbGM4m/6sB+Flr+v9?=
 =?iso-8859-1?Q?cY/ml4qj464taWejmwAneYF7jId9O95PVwD2hKJ3QplVb4G+5lHBgyPU3q?=
 =?iso-8859-1?Q?O72MNtrHUlIRKbu4J6fujXM5c3VZSpyJ88P/ERG79t5i540LDJRK2WIRPC?=
 =?iso-8859-1?Q?HGTYF/f5Fj2nTfJX+ugkTSM7O1js6cZx8fcF8TDjZ5RU9D1oKK4gdQX/i+?=
 =?iso-8859-1?Q?P3T+FtGDlCD/0EihRzx8ZjOSnAqmZBYyVJdzvDVa0eiekhxJ4REYJ7rDpp?=
 =?iso-8859-1?Q?h2pxpeyk55DCM9hfnm8AKksFLK7tMpOPh9fB0uRr+Vn4S7GzN1gIU1h80M?=
 =?iso-8859-1?Q?N56S14fUhlqvpoS4WlSls9VxoTEBmIXVY6jk3BFNFsC9S5eJ7hXI+tWUVD?=
 =?iso-8859-1?Q?P7kf2KehyOMRr7ZHHTQGufcERzis0PHn7HyeEkc3kPm9IWRXfOS9I3A5HJ?=
 =?iso-8859-1?Q?GNc8irAcEuFF/QqVv30hPPFYiqzp7f42Q0oAmjHKxqb0E66TPJamMBjhhh?=
 =?iso-8859-1?Q?1jcOEGWQKLWPKHt7HwygQEri3s58CFjkTylp4nTZDF4LVkAZdfan81TzgM?=
 =?iso-8859-1?Q?qGC1GA7UuqsJ73FUD18TJ8Z9rtkOhb9CfbOqXB5Rmt87y7hvgEA2gLlbbh?=
 =?iso-8859-1?Q?wX4rqlfVC0XjZxhUrC+1YqzUoLeTHa31ze4txTwboxE8iqMJIIa0MBOaOa?=
 =?iso-8859-1?Q?iJ/jfsP7PILaL0BhYBcV5d7oUcXgSJ3HGp2TOge94yjihX+YR550MiBgGZ?=
 =?iso-8859-1?Q?+Fp0q0Lx0ROvJyqLma1NtgN+iGFPIU3cQDEWHQHFsn4WPvj4ZplmNZiK0X?=
 =?iso-8859-1?Q?2ZOh5w1pRLnueUoMIPnIk6UZ5ICiQ/ja7w6jLuWRGEpHl52EcK/tG8xql7?=
 =?iso-8859-1?Q?tLUhPyd26eWBoG3tcxzAWkWkQ7pkiBaxfchDic3JQPWN5BtX8nD+FSWl9V?=
 =?iso-8859-1?Q?1gfBlgPtkCXt23I9PPlscLFhQDqhjQv7u4l8MXG05Owq2SgSnSLh5VK/pa?=
 =?iso-8859-1?Q?iDPRK1HKhCamOUn7hACxHIFtAY3XBuQ9HVLktNNxXhO/EsVOuH1OQDOQTl?=
 =?iso-8859-1?Q?w75bmoV4CmUAgp742j5OSx8nkwD4bdGP1b3jhRX6+pGXJGU5P0jeFMneSd?=
 =?iso-8859-1?Q?+nRePXqmkbK3PvmA68HO83g1cFZL1lVRuB3cpfrfLYPk+Cm10YXUc7XiBN?=
 =?iso-8859-1?Q?zB0VZhDXRsu5k9XxAKgaGw1ipJ30mRMJb+kFr3Q5r1dP4sq2NeImGeNl5O?=
 =?iso-8859-1?Q?2VIX5iVlwn0I6CMlIGC9W1kDT/wtCDIjnZPBUbPs0NqMwV1Cfs20STRdtz?=
 =?iso-8859-1?Q?Wg5m+wH/qH5tcQcbBc2OASpsajKs9M6YjhGgJB5EM6ScRo4u2IjQwHBXaK?=
 =?iso-8859-1?Q?UOxmQjxrTi/SPfG/cxq9W+/EhryLqFfyUaOIRlNmbV1SI+nogo0xZANsS7?=
 =?iso-8859-1?Q?5B0bhM36A1lngmf+wJS05r8zM+SNWV3s2yYntTEReZlur/S6X32olD8JUq?=
 =?iso-8859-1?Q?yayuPJvsAVoi41lbm1nlAOZYxI0DFTkNhxDr6xZJdlnwac/5nLDPp3TQbE?=
 =?iso-8859-1?Q?ekgDA7zbAC9VnBlT/Lz0caMRyKJvTC5u89qOBUU29AswwahcmTb9WJHaJO?=
 =?iso-8859-1?Q?aLpNHdOYXpdWW0oWS51dJZjNXQR/wC3TbH4Dhv9hyXwngDni4EuSnYULA2?=
 =?iso-8859-1?Q?rWPf/yqgqkCz+WuSxXcMqPmu7yPbXUmse+pQ7+Bj/JKG0Y5kZYKeOAWWmh?=
 =?iso-8859-1?Q?aa95KHXU6dveWaxqLJIOcgKqo+QAH94wVvhunfr5TxGeU5iBOnuiECS+dn?=
 =?iso-8859-1?Q?FAWdBso7aw=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: micron.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA4PR08MB791158.namprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0cf62b47-3e99-4bb3-34f8-08df5ba7083c
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 19:01:46.5555
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f38a5ecd-2813-4862-b11b-ac1d563c806f
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: t6gaCCCe/Xmvh+K7ZFF1gVhj1VF+LfNWYNAuYksMVn2MXX6UELYxAfvF9BtFiufnynigScp6g/GbGeOrYHVC3Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR08MB494724

On Wed, Dec 16, 2026 at 05:59:18AM +0000, Christoph Hellwig wrote:=0A=
> On Tue, Dec 15, 2026 at 04:19:34PM -0700, Brandon Busacker via B4 Relay w=
rote:=0A=
> > That breaks existing userspace.=0A=
>=0A=
> And that is intentional.  The Host Behavior Suppored bit is the guard in=
=0A=
> the spec to not allow passthrough users to enable features that the=0A=
> kernel driver does not support.  Allowing passthrough breaks the whole=0A=
> promise of that handshake.=0A=
>=0A=
> I have to admit I have no idea why the Telemetry supported used a Host=0A=
> Behavior Supported bit, so please do some research why that was added in=
=0A=
> the spec, and then add the required bits to the kernel and enable it=0A=
> from the kernel.=0A=
=0A=
Fair enough, that makes sense, and it fits the spec better than what I=0A=
sent.=0A=
=0A=
I went back through NVMe Base 2.1. I don't have the TP history, so this=0A=
is from the spec text. ETDAS (Host Behavior Support byte 1, Figure 407)=0A=
says the host supports Telemetry Data Area 4. Only then may a controller=0A=
that sets DA4S (LPA bit 6) populate DA4. The reason it's a host behavior=0A=
bit looks like log sizing. DA4's last block is a 32-bit field (bytes=0A=
19:16 of the telemetry header), while DA1-3 are 16-bit. The spec has the=0A=
host size the log from DA3's last block when ETDAS is 0 and from DA4's=0A=
when it's 1 (5.1.12.1.8 and .9). So a host that doesn't know about DA4=0A=
never gets an extra-large log or a different size calculation. That's=0A=
the same kind of host-side handshake as ACRE and LBAFEE next to it. The=0A=
telemetry theory of operation (8.1.27) also lists setting ETDAS as the=0A=
host's step 2.=0A=
=0A=
The kernel never reads telemetry itself, but it does own Host Behavior=0A=
Support, so for v2 I'd like to:=0A=
=0A=
 - keep the Host Behavior reject from 1161be71d1ec as is=0A=
 - save DA4S from Identify Controller, and have=0A=
   nvme_configure_host_options() set ETDAS when it's set, alongside=0A=
   ACRE and LBAFEE, so it gets reapplied on every reset=0A=
=0A=
That also keeps current nvme-cli working without changes.=0A=
libnvme_set_etdas() does a Get Features first and skips the Set when=0A=
ETDAS is already 1. It only clears ETDAS afterwards if it was the one=0A=
that set it.=0A=
=0A=
The one behavior change is that every DA4S controller gets told the=0A=
host supports DA4, even if nothing ever pulls telemetry. As far as I can=0A=
tell, that only means the controller "may populate" DA4, plus the host=0A=
size calculation above, so I don't see a problem with it. I can put it=0A=
behind a module parameter if you'd rather it default to off.=0A=
=0A=
Does that match what you had in mind? If so, I'll test it on the same=0A=
hardware and send v2.=0A=
=0A=
Thanks,=0A=
Brandon=0A=
