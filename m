Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.144.73
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797379532;
	b=fGyoJFlMF9/XKokMmtJo1T9ZFLSwkoWE6D5knNPN8sllppcBmhy20Xx/C88GGm65OKm+
	 RoyKe1RnW9meLBqNaEw34EsufX6CFXVmo9Vq8igmANHo1N+rUK4mt4LKb8rb8SbsQVHyt
	 oFeZDEwFkHA2CukSWObEtaeI8verMZO6vJuJU8zDuEbnNMWAChPIiab2HIgH3hIMG3V9q
	 DMF1tOEYMj8FkJrCtfsTb23l03A/5KQ6GXeDjLhzvKN4+JWdiq+5mPcbpMtvGT7d5zK03
	 9nNrqQBCmKdFUPV8KQFlasySZ6GoYbgE7Vo+6Rmi2ZywDyMA3M/cjqg0pQQ11ODObUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379532;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hnJrjMGQUNnpuX6IdsnVRKpkuULj4h1vd5EDx1XLNpU=;
	b=x7eblMJ4N49oD3PunsdiWi/BtaOm6fvXHV/FHfvoqKTIrpYJVrUsnqdm0zy0AGnRILqD
	 9tC76Sfn8cJNo2qYHEEnvucVBVp2hbQdPLZ8L1f8yCnLVUMYr+RMn/CEk065YtLfGfLjs
	 Pv33KH0I6qk66pQ17lcDe7u7Th4xFWb/DC1+2wSsTsSLImoQzYldcTBzrLw/64QUIZcv2
	 zOmsoa1nWs1uw/YGhnj1W8L1AoXLDpcUBFttrFCF8szDffKIelhh4BYIZgaQLsshff5Pp
	 yfpxsvKVNna88TET/Wa/QaA8uOaGZnPLF2o0qWtWmfwfWLaWFTchyE6YjA17bnXhs3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=JohnDeere.com;
	spf=pass smtp.mailfrom=johndeere.com;
	dkim=pass header.d=johndeere.com header.i=@johndeere.com header.a=rsa-sha256 header.s=S1-Feb19 header.b="Eu8/iR7I";
	dkim=pass header.d=deere.onmicrosoft.com header.i=@deere.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-deere-onmicrosoft-com header.b=yywyWFkh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.144.73
Received: from mx0a-000e4101.pphosted.com (mx0a-000e4101.pphosted.com [67.231.144.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9F05606A31D;
	Wed, 16 Dec 2026 00:05:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9F05606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=JohnDeere.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=johndeere.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=johndeere.com header.i=@johndeere.com header.a=rsa-sha256 header.s=S1-Feb19 header.b=Eu8/iR7I;
	dkim=pass (1024-bit key, unprotected) header.d=deere.onmicrosoft.com header.i=@deere.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-deere-onmicrosoft-com header.b=yywyWFkh
Received: from pps.filterd (m0205679.ppops.net [127.0.0.1])
	by mx0a-000e4101.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGpAM1277672;
	Tue, 15 Dec 2026 18:05:17 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=johndeere.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	S1-Feb19; bh=hnJrjMGQUNnpuX6IdsnVRKpkuULj4h1vd5EDx1XLNpU=; b=Eu8
	/iR7IfbF6XOIUBXWrS/caE9kxc40rBKcJTn++nnhOZroM0qXcyTLJ4QNT3BoiUBP
	MEVGp2UK0+L5inIoHk9bc5r8rpqJpm2QPfqhaJsDSIeX9o3gYf1Mt0Gs0FwVU7oy
	Wr9OBYkXLCGws2xQwgFnbXxkzzgRHK6xwd2+xquV5xzdSShk3LD09O1+2UgGJwkL
	TD78txXn5cvtxJUO7+a7eIeyygcU7WXXqvR5ULJ67fOhIGcxdIwLaqVoqWiV0wee
	9znFXRLXxbL2r5YhrUVKgGtkDVS2mlnA9hefVsBxNohCng1Hpz9VTv2iLn6z+9s6
	+NaFdjJljUYEuuxtrjQ==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11010029.outbound.protection.outlook.com [52.101.61.29])
	by mx0a-000e4101.pphosted.com (PPS) with ESMTPS id 4jkb0mjjsr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 18:05:16 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x1mcVxYpANsplcE1w2f1vu1+lZcjRwYsPEqfryclLeGP5kRgEl7WLwvOzkUk47ATuOtzuNcC9OX7pcXIvIlNrA+mIk7buNlHWr9i0AertBdcAghlhi9uNA1eeuO32BIkiHHXFXPegZP2cVBc3hl8VBdrUYdN+6cdCm1RcmLXXEYorjxYgZlDt0Zkp8X3ewP21CvvdIFWTdsQZ8Oa4xZeNCtxd4+dUzkX4xw/6hG6438qqMRPN/C9qNNSlWwNVfOk//Ivh1Gqn6HmPsY7/NsfuXltPan4g170LEgaNC2wGI5mOrSwBcKEzVkbr5K1rHAYyTk8oemzWkNB1UVTFhoj/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=hnJrjMGQUNnpuX6IdsnVRKpkuULj4h1vd5EDx1XLNpU=;
 b=lxwdFFBwASg++nYBPHXWDB18MITSPKRZomYyT9GhpXs6rmljkBg7a5qb1PFpH2MzW0cmxy/dxOxFKLlutEKaXNkaNV0i2iqLtDi1YcsGDb50zXrpFyotHr9SP8L2Z42+urJxTeuufXJ3OCGlv0a9d/6Opc1+HQpAZ6b/VZLSIxFUzZJcNXNxvn6BSMJeXlE/A2H8t3NouQcDc1JDf7SQXTBFIDgHMgJRMXFS7LGNGaMhNSfKS01Sz91fx4mSAYDyCJvtuv+aI7YaGG6FqwBuldqEAqZVsITfJiYzws+vY1K57Z7nXmvaiCEM3C8nbU7uDLb7CV9J8D3iFTHgyi0/pg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=johndeere.com; dmarc=pass action=none
 header.from=johndeere.com; dkim=pass header.d=johndeere.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=deere.onmicrosoft.com;
 s=selector1-deere-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hnJrjMGQUNnpuX6IdsnVRKpkuULj4h1vd5EDx1XLNpU=;
 b=yywyWFkhwXmwMGkaEbVIUkOZO2kxKFguRyiBTYg25p57z2vQD3WpHq4zmw4ZvwFpEHDvWvO3N/WTNySKxhu4wJCE+URjb6haUfbRRxK/EySjD3Alt7WlXaM2AIPyte8aGY9mZ+f4hepBo7UmclxRoJyLybhs6HYgY1vNLbxdfxU=
Received: from BY3PR05MB8260.namprd05.prod.outlook.com (2603:10b6:a03:3b7::5)
 by DSWPR05MB998790.namprd05.prod.outlook.com (2603:10b6:8:4e0::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Wed, 16 Dec
 2026 00:05:14 +0000
Received: from BY3PR05MB8260.namprd05.prod.outlook.com
 ([fe80::ed38:9dcf:7ed4:13f9]) by BY3PR05MB8260.namprd05.prod.outlook.com
 ([fe80::ed38:9dcf:7ed4:13f9%3]) with mapi id 15.21.0688.011; Wed, 16 Dec 2026
 00:05:13 +0000
From: Alexis Bouzigues <BouziguesAlexis@JohnDeere.com>
To: Jon Hunter <jonathanh@nvidia.com>
CC: "linusw@kernel.org" <linusw@kernel.org>,
        "brgl@kernel.org"
	<brgl@kernel.org>,
        "thierry.reding@kernel.org" <thierry.reding@kernel.org>,
        "pshete@nvidia.com" <pshete@nvidia.com>,
        "linux-gpio@vger.kernel.org"
	<linux-gpio@vger.kernel.org>,
        "linux-tegra@vger.kernel.org"
	<linux-tegra@vger.kernel.org>,
        "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>,
        "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: Re: [PATCH] gpio: tegra186: Disable unhandled interrupts instead of
 warning forever
Thread-Topic: [PATCH] gpio: tegra186: Disable unhandled interrupts instead of
 warning forever
Thread-Index: AQHdiVAYeAhsgjVdDEyW3ytgHUiU67deyzxO
Date: Wed, 16 Dec 2026 00:05:13 +0000
Message-ID:
 <BY3PR05MB8260CAB2AF22E261E03FD6E9A05F2@BY3PR05MB8260.namprd05.prod.outlook.com>
References:
 <20261210-tegra186-gpio-unhandled-irq-v1-1-7447c3c964d5@JohnDeere.com>
 <d716b0dc-6c7d-4d8d-9881-f9a61e2b83ea@nvidia.com>
In-Reply-To: <d716b0dc-6c7d-4d8d-9881-f9a61e2b83ea@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_029374dd-2437-4816-8d63-bf9cc1b578e5_Enabled=True;MSIP_Label_029374dd-2437-4816-8d63-bf9cc1b578e5_SiteId=39b03722-b836-496a-85ec-850f0957ca6b;MSIP_Label_029374dd-2437-4816-8d63-bf9cc1b578e5_SetDate=2026-12-16T00:05:13.342Z;MSIP_Label_029374dd-2437-4816-8d63-bf9cc1b578e5_Name=Public;MSIP_Label_029374dd-2437-4816-8d63-bf9cc1b578e5_ContentBits=1;MSIP_Label_029374dd-2437-4816-8d63-bf9cc1b578e5_Method=Privileged;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=JohnDeere.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BY3PR05MB8260:EE_|DSWPR05MB998790:EE_
x-ms-office365-filtering-correlation-id: a7ec9d42-8eff-4312-f427-08df5b084234
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|56012099006|11063799006|4143699003|6133799003|38070700021|18002099003|22082099003|261021121427099003|261102123227099003|261028144727099003|261022075727099003|261026140227099003|261026121527099003|261009223027099003|261021135927099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info:
 qmcy1jLI8QkMW/Dxt7NeKEDJeYERH6OpBvspazoX1kIctdlAl4cLH3TkMjkMBNftY21QjLYx5cvGWlWkVT9cMlBYHx4xqSaL9FUAcabKKuDWC/tMMSywQI+OZfynM2KEpedHMrQud56HCZpHzkR/YuNw2U6cA7V5nFD5xGSgZY8vSHXMzg7ZB/8qmhF59/Oo4e+Vv1X7jgk/JbJ4mBOuosb1Ppq9ZJEfblZA20cliBIgIYQhSxtJpP2I42YX3mzzGQuosfM//MZZ88ZjuW9O3qb6k9mMmWjTl/TTijsDxnmb6I/1Ovb7lZtlXWOy7exWA/5m/81au/oe+Tzdvoj/SO5/ngR6dT2xeLHZNPlFetrlPo8VFYxk7Oa4CUnoyBT+XxpFVxI/85Y3O+AgQGQ6BQwKEebKtYB9g73aI/MUVs5VlJ39JJzYcLbBT6lmMVuB1tjudui+IErRG2rctC2X3Ewzq6IsShWCnW6Ky7CJvVAShbZH1Rro9osz0oP9alZY/2EUf2Vxh7efqUcK+Sl+w5pJW6wRLQlofBm9TTeXPuYU4caSirfGy3BuB2EGBcGKmYe6rueJ8d4IrqrqApQP2ZZl3MzS/+4C2G+qj4hSudL16VfJTpgwL9dMM0RCHx2GvGu92ss+LMRxCUToXq6rbGRpidazPxhEuGbPimv+t8k5lWFbKi3bYEd0ySwmDJJiWqCerEOulL+mQ89CBm9OfdH25RmA0928oeZ23eRh1Bo=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BY3PR05MB8260.namprd05.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(56012099006)(11063799006)(4143699003)(6133799003)(38070700021)(18002099003)(22082099003)(261021121427099003)(261102123227099003)(261028144727099003)(261022075727099003)(261026140227099003)(261026121527099003)(261009223027099003)(261021135927099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?eJCPVp6iziRGcUO6mdh71zQippbrLS1pHANprdOUWyA/9kzsY62YoFIje7?=
 =?iso-8859-1?Q?2sPEYjhVjN/hfpSKz3LS74ISCe/2GhsB59Azn4+oSXiQoZcT3yc2hGXyBM?=
 =?iso-8859-1?Q?7jq+uUp9B7zaFS2Bg85d3sbsAOXBVD921jQfVc9S4a0vb4y7bhvQaGekxq?=
 =?iso-8859-1?Q?I4wFmBSBQL2iyqHwJWzNObu8TbwMKQl7p+qrAmvxFwnwzbuAAKgBsT/e22?=
 =?iso-8859-1?Q?Ed5UJUmhhFyh/A3fjesAccFzc18Q/Usp8I+PFPyoopawklZYl1pLHaH+UZ?=
 =?iso-8859-1?Q?kVSjWkukVyvO22lACeJvF3vgLlvUbTeDVWgZgnqTnZWTiQ996erhujTO0s?=
 =?iso-8859-1?Q?CXwrSyq+2XzceWCBYImR8y7RfQKIG4ujekOhyVJADTjFrrZQoj+Fhnt7+Z?=
 =?iso-8859-1?Q?NQIH7xB7a9vIWy7CYFR4SElXjBNdADiW/VfzvVfrvKNr/yEmqmZ3srzWiG?=
 =?iso-8859-1?Q?LXxgK1u5s6HptZE29F8BBI/kdqnhl4ckcwkP91VvbEcVOT9QnjcGiUnr1n?=
 =?iso-8859-1?Q?C8l3svdkZAyEONGOyslawt4HMrF9QNaXB2Sqc2xaKIu/IIuMkbA5hl/0uF?=
 =?iso-8859-1?Q?LADyCaeLBZeettLYSdNdWZ/QzcjePf/bFRFmdQbkWVmR2V8r9lrQFwikOA?=
 =?iso-8859-1?Q?zXVR3J4E1kcymOv/wUbm38G34i1+Pyp4JLjVpIkbMPXeWeldGllYhkSw8C?=
 =?iso-8859-1?Q?jCgQWhl8y2tbrf1U2iRS8bQIjuqCKojYOfnYK0TueMOv0f5UHPCUWCLqTm?=
 =?iso-8859-1?Q?cqUyhPZ2YQGAhFoq5K0mydNfw6jhEYHGm6mbrhx518LokiGa/MmSbBzkVS?=
 =?iso-8859-1?Q?/ht/9L/Ha9bmenqlyWV3IN5wd6tir0AH0365kSIPf8EpaI1uip5hgjowFu?=
 =?iso-8859-1?Q?4ERpTl0Ihdwf7mLVep9Cyi4SggCMYwqYXJkBGaePtrTY8M0Qg43oaY+7z+?=
 =?iso-8859-1?Q?FapGC37m9FpIG01/+Cmq4qbHHi0WdbHwJJYEoxW+N4i5ty7Q4ks4G6EKP3?=
 =?iso-8859-1?Q?HJIhpDW3gyXql9lLO4DIqIVVLPSGmQQ7cmK/mXEpHgvyrc9XVlHLQ5+dYy?=
 =?iso-8859-1?Q?b17Xvr6yyDdIBkzJgdcD1nitBqcfGSN1KQQO70NP9O7UjzcGLG0UfHWW3k?=
 =?iso-8859-1?Q?U5kqwTcyttkomIOSvbW+92DnV8NJNQHQC0lBu+INve8Od5FQexZXpn3Qk+?=
 =?iso-8859-1?Q?4E5I3UsleIAr91Ph5wJSXeJqAijsaAChvhTCYKiKGfpnvGw6vrrEPv9E9w?=
 =?iso-8859-1?Q?7rvK9sPqk+r2dt/s5yw7MhpWJNn/y2fW7MERcV7Rjqimp4M9B4C81d46Ba?=
 =?iso-8859-1?Q?ad7QKm+xFr9wn/WZbbVm1k5+wh1TNcGB40ENTOBWaCYG+U1S7NjKNzd1yN?=
 =?iso-8859-1?Q?a4hpkGtSS67bUjM6g3+VASPVOWrx4n93BP9oIK69BtXebxrwJGbrOLdNgP?=
 =?iso-8859-1?Q?sXQvLrC8yCyb5F58IrWotdiRhqM1Nt20tP8ykfBbmNpdqGpWbAT/jQ+6ir?=
 =?iso-8859-1?Q?rKLujAtdPY+5K2qLc0eRAK3IaXznSpaxt4i6Cq7jAq9zC3CHl1kuDcI0F/?=
 =?iso-8859-1?Q?Yl5z/Ip8XbGwvS6Eb/09uOrrJFIDPg/m9/cY2NpzHDiogmqv77neeZi5uM?=
 =?iso-8859-1?Q?aFyI/QeG6/8wTu7B5S9KqhNMSGLu/VA3nsBeYkRZ9mColsc1fvyE1NHOn/?=
 =?iso-8859-1?Q?L/0W5qElaNBjUeILBYTZlq5dj+MS9KloKegBQTkU9tsyhnZ9f7lbNS5GbW?=
 =?iso-8859-1?Q?Du0GNQ+D8jpd8GROyrnVnQ7woZpCvcu+sQKr0C7etWv467leXRzVKNV/aj?=
 =?iso-8859-1?Q?tNhVap9/oA=3D=3D?=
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
X-Exchange-RoutingPolicyChecked:
	aNtceJCS69Jl5JedN3M1gCMCvHxnGkNgj0I9/bejfHgKY/1WopZghZ4b+lAYaisVBT4lIW3hQvSsxFHh/EP4jjqW4AOgqy8cvWHWaG0PuZf9BcjUmqZb6m9vS0dB4G1SiBbq3yk8a5clYfb0F1GsvenwZKc2RHByuAkgmcFSzdOKMuDuNB0B3YA/tOdTLEau19bZFpgVrM12a6P+W8zVuyt6ioFBCXzEuJUElGbH0u6oq7Ojejl53gkRYPa9x5XwIKa/LchYyRoka12U8sKvftH2AvpHZM5l1I8kdK47fMfGAcXDkg2wY1BwkWVBzpuUzHA3HlobKcZLQ1SLQilbCg==
X-OriginatorOrg: johndeere.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BY3PR05MB8260.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a7ec9d42-8eff-4312-f427-08df5b084234
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 00:05:13.8467
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 39b03722-b836-496a-85ec-850f0957ca6b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: JcMY15HvyLMiuL9oag0T1Lcn7hzYsr8w/2FrHx6SCtgoTevZIEeLcTN9ot6lxFQDoHhu4ms/Ipr6QEyl2cfRHFT4seUTHXXn7W+suvr3/9E=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSWPR05MB998790
X-Proofpoint-ORIG-GUID: wmzWvmVGqK7-mlLWTiwkMTIMWuNRNMMR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMCBTYWx0ZWRfX+Ozhng0mdTB/
 RXNEu8xemjXSBajjGoLA0/5NEort7xlvNUH/C7B4AguX7r9ulfST9RO1LaTBUSttwBN1Uf3QsyC
 JLDAcsVST+q2S9hxywLwMKseoC1iNOc1zXtPuJ9bTfQ8CDPbWqaG
X-Authority-Analysis: v=2.4 cv=C6d8WgP+ c=1 sm=1 tr=0 ts=6b21d5bc cx=c_pps
 a=cmOV2DJVr4PNgr62m/JMKg==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10
 a=pUM-KoujPXoA:10 a=1NsiIDWdgNUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=EwEtIDNmD2uUauncVptr:22 a=C25seJZOEtR8Gq9vB2PI:22 a=uCpXVW4bHMn-aDCGEx0A:9
 a=wPNLvfGTeEIA:10
X-Proofpoint-GUID: wmzWvmVGqK7-mlLWTiwkMTIMWuNRNMMR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMCBTYWx0ZWRfX+eZzKR5Ya+TV
 IeWE8O+qpHR/3SA5RdOgGsoAh4cNDV6s+Tev42PNwCNmWBOI4LC/8Vnwx99EmJ2634NlXpc/7Dh
 3qP2sY7cH5tBPgkg0XvAeiWe3eN/VGq2R2dCReKPu31TPoLZd4KpMNlQm8I5SF4Fl8j0Z4L8vTp
 is0QmVs+kdO2VO5bI0H2WN0jE6XCulXSqhzegjoK6Yl0+PF47CI3IcK5Si8IUHgIj9Y9wv4nEN9
 IvMB9hVsD6zGcckm/5EJL6ggx9hZrT70L8fQMQkzfR+2UaFM5V+71VVDVjKpUxD/aMieGqIxY1q
 DlmhyVos0ia+X6q7hupNv+gZoxIhV2mq3i3G7RpbUibkGn0rLm1CVYwYm9EbAP2KPxB+u2Enjmj
 knTbCOVO+H0birO1uF4zlbAVBnsv0nxObUTVSgwygjaMeG0EQ0Q2jly8FpMF3iD52bFmuE4KpRd
 PB2Hi1AYiCPRpd5PMrQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 impostorscore=0
 bulkscore=0 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501
 adultscore=0 lowpriorityscore=0 clxscore=1011 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160000

On Fri, Dec 11, 2026 at 09:15:00AM +0000, Jon Hunter wrote:=0A=
> I don't understand the 'not mapped it' part given that this is used by=0A=
> the ethernet PHY driver.=0A=
=0A=
The ethernet modules were not loaded in the kdump kernel.=0A=
=0A=
A kdump kernel may not enable the full set of peripherals if its main=0A=
purpose is to compress and save /proc/vmcore reliably.=0A=
=0A=
In general this is an issue for any gpio-tegra186 interrupt used by the=0A=
main kernel but not the kdump kernel.=0A=
=0A=
On a single CPU, the vulnerable window is from vpanic()=0A=
(kernel/panic.c)'s local_irq_disable() to=0A=
machine_kexec_mask_interrupts() (kernel/irq/kexec.c). If an interrupt=0A=
becomes pending during that window, the kdump kernel will storm in the=0A=
gpio-tegra186 trivial handler until that interrupt gets mapped. If no=0A=
driver corresponding to that interrupt ever loads, the kdump kernel=0A=
makes almost no progress indefinitely.=0A=
=0A=
> Any reason why this is not tested on something more recent?=0A=
=0A=
I was able to validate this change more recently on a kdump kernel=0A=
based on 7.4.0-rc6 (03b7d7c0643b) (on the same Orin).=0A=
=0A=
 [    1.061940] ------------[ cut here ]------------=0A=
 [    1.066796] hwirq =3D 125=0A=
 [    1.066810] WARNING: drivers/gpio/gpio-tegra186.c:692 at tegra186_gpio_=
irq+0x1ec/0x26c, CPU#0: kworker/u4:1/27=0A=
 [    1.079896] Modules linked in:=0A=
 [    1.083107] CPU: 0 UID: 0 PID: 27 Comm: kworker/u4:1 Not tainted 7.4.0-=
rc6-kdumptest-00455-gf202fe9f6165 #2 PREEMPT(full)=0A=
 [    1.099490] Workqueue: events_unbound deferred_probe_work_func=0A=
 [    1.200799] Call trace:=0A=
 [    1.203364]  tegra186_gpio_irq+0x1ec/0x26c (P)=0A=
 [    1.208035]  handle_irq_desc+0x40/0x58=0A=
 [    1.211971]  generic_handle_domain_irq+0x18/0x24=0A=
 [    1.216822]  gic_handle_irq+0x4c/0x110=0A=
 [    1.220758]  call_on_irq_stack+0x30/0x48=0A=
 [    1.224878]  do_interrupt_handler+0x80/0x84=0A=
 [    1.229273]  el1_interrupt+0x3c/0x60=0A=
 [    1.233027]  el1h_64_irq_handler+0x18/0x24=0A=
 [    1.237326]  el1h_64_irq+0x78/0x7c=0A=
 [    1.240896]  mtree_load+0x19c/0x328 (P)=0A=
 [    1.244922]  __irq_get_desc_lock+0x30/0x98=0A=
 [    1.249222]  irq_set_chained_handler_and_data+0x50/0xc8=0A=
 [    1.254710]  gpiochip_add_data_with_key+0xbc8/0x10e0=0A=
 [    1.259930]  devm_gpiochip_add_data_with_key+0x38/0x8c=0A=
 [    1.265327]  tegra186_gpio_probe+0x560/0x868=0A=
 [    1.269813]  platform_probe+0x5c/0x9c=0A=
 [    1.273660]  really_probe+0xbc/0x29c=0A=
 [    1.277411]  __driver_probe_device+0x16c/0x19c=0A=
 [    1.282079]  driver_probe_device+0x3c/0x114=0A=
 [    1.286470]  __device_attach_driver+0xb8/0x118=0A=
 [    1.291134]  bus_for_each_drv+0x88/0xe8=0A=
 [    1.295160]  __device_attach+0xa0/0x198=0A=
 [    1.299184]  device_initial_probe+0x50/0x68=0A=
 [    1.303576]  __bus_probe_device+0x38/0xa4=0A=
 [    1.307784]  bus_probe_device_deferred+0x2c/0x78=0A=
 [    1.312632]  deferred_probe_work_func+0x88/0xc0=0A=
 [    1.317393]  process_one_work+0x194/0x470=0A=
 [    1.321602]  worker_thread+0x190/0x318=0A=
 [    1.325538]  kthread+0x124/0x138=0A=
 [    1.328926]  ret_from_fork+0x10/0x20=0A=
 [    1.332677] ---[ end trace 0000000000000000 ]---=0A=
=0A=
(with the fix applied)=0A=
=0A=
 [    1.062919] tegra186-gpio 2200000.gpio: disabled unhandled interrupt, h=
wirq =3D 125=
