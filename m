Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796782797;
	b=nVlTuc9tEUhBlx2oV/iNsL1z7B//qNsGvE12/MjlQD3+diqoksEK+RpN9S9KcjVbmfn4
	 XIy90OUxPH9n8lTSnLkX7/uREhLi+J9oRT2njjFzv4yl1qVxz7yV7KdRj6ShxnZyseICS
	 Bu5keKj0l6Xxo45ha218aFv7WneQy2Aq94w32snsJHuqCWcgkiwia7YXVAFt+eMPGh9Ws
	 gBRFr0oRm6seGGJ5g2yIf8bnBsx4RG5jIKCuw2qM2P0LL4B2e1QLKD9iVGhzUFzhFM+v0
	 m5lM7ok4CT/7Qs1aasqREdPcg171G35Etwpcy/7OYemBooUdSvN5/XonmYUm0zWogLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782797;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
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
	bh=6NIx9iIvt46Hv+wbe6HzetTz2ML5zooCubqa8eirivk=;
	b=obp8/K7tX+l/1G8JE2+Q16398ZD4oOw3weMSidcIroSKKg0FS/I209xdYSek/zyX6qdv
	 36zPw0668D55HIFMeK2PJ+3jIDA2gc3YL0TWroPmqGuzfrnRmFm4LxaYfIWPrPYqKhnUZ
	 JgsKVKUsd7+GUiQdLTuGHTs5N9Zs+vQz7kvgCsTqn6Gs3j974iK9ksYoy6ulsmGSNmPqn
	 mrBKip4tsuRey/hwNxgvTG5K8ji/634RkTf5STy7Qi/XBd3gDhML7V6gpBtIFKraWfdq9
	 5esECC9Kjivo/qMYMdi89K5mNfd1qzeInNb6Uk6H7H7ctYzkFZ/mZAcJHb1jCV+LBkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=smu.edu.sg;
	spf=pass smtp.mailfrom=smu.edu.sg;
	dkim=pass header.d=smu.edu.sg header.i=@smu.edu.sg header.a=rsa-sha256 header.s=selector1 header.b=eSnFw0yR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.139
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazon11022139.outbound.protection.outlook.com [40.107.75.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D29E606A31D;
	Wed,  9 Dec 2026 02:19:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D29E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=smu.edu.sg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=smu.edu.sg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=smu.edu.sg header.i=@smu.edu.sg header.a=rsa-sha256 header.s=selector1 header.b=eSnFw0yR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TPxy2kL0P3nt3AndaiJ3WosEE3Tughfjaezw2QnvUE0I/bTdtYxnVkos+le1kL6smod+s4lO/oz0+/QR+KPWVeBkO547pC6IzoE2eG3ar0bN/ZmVw6JmNSCbS+WHaqZuzCsEgbe1soX0egp+98ab2wJyE8ZQ8v7ZzwwIikOgkNpE0YzW67eiBII9P4YEuH7fs1fKLtouu8f1tQ+GX8xMrstdHaesnfWIoclwlGox+66PHUhYS7pxJAEcc6L/bbnwCuus3Mm0lTQJgNNAJq07XatbsnGQWPlZ1MpR54lFn6r75EnPB//evKUMwF03svSI8Sg/05GgvLgyx1oENnnVcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6NIx9iIvt46Hv+wbe6HzetTz2ML5zooCubqa8eirivk=;
 b=gfEIPp12XKkIzQm+Jg28PkmEwCeO+VyZUhDWrygTOWutSHIXnD6u7yI3RAeJhsQPNUJkG4IbXwC2Cr+J+WeEf+V/C/h/TGVWLCvA7y9efC2nN10lhg6F/hZtF8WE5rFMw3jhuEn0Wyg5QQIzViMKIroGysR1q4/eRxaWdJvzgwVYfG36SaaDBaa4NpQYVv34PiMNx3NWrjSTbYI7H6pwYdatHQsAeG3MApI/HEfdTR6akDhrPFMDuDY/CuNWXvfgYQwsacA1EVW89j4IO0J90xnTvXghJsg0bntes7xO3KTCm5Gh+NHNdnUx4GH3jW7ECsi6jIMXNCivjoB/Spqixw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=smu.edu.sg; dmarc=pass action=none header.from=smu.edu.sg;
 dkim=pass header.d=smu.edu.sg; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=smu.edu.sg;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6NIx9iIvt46Hv+wbe6HzetTz2ML5zooCubqa8eirivk=;
 b=eSnFw0yR4e4RCQQWX7GFSH/t+ntKK1yfC62nk5BnsjgTeAsTn8np8YK7xuwxMQ3u9D9IZeerYlFVrw9jjgO81C/CkT6WNHn9ka5uXO5wdhuL6dDBtBq4uOciaHeYwjx29yh9DxkYy2zY04NdM3wGLjqAtRNGcI8c7+uhrhatU5Fx/aVK/14lk0l6+AcPltcqKWSh/4VOSEuc8/dhfkWwgE7EVbS+BHlzgb6DFaNwN+jfeiV1lQOXiVumrKkgUvOG+vU0e5WROCQOXgUwJrOVXmGa9vzx+mpngTSKM1JDoF++O9hOWaeWmPkWrqGVD31F5obo5evd7Eh3QHFOkic8Zw==
Received: from TYZPR01MB5603.apcprd01.prod.exchangelabs.com
 (2603:1096:400:428::10) by SEZPR01MB4445.apcprd01.prod.exchangelabs.com with
 HTTP via P2P; Wed, 9 Dec 2026 02:19:51 +0000
Received: from TYZPR01MB5603.apcprd01.prod.exchangelabs.com
 ([fe80::a76b:733b:2048:39a9]) by TYZPR01MB5603.apcprd01.prod.exchangelabs.com
 ([fe80::a76b:733b:2048:39a9%3]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 02:19:51 +0000
From: HAN Ruidong <rdhan@smu.edu.sg>
To: Sasha Levin <sashal@kernel.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"brcm80211-dev-list.pdl@broadcom.com" <brcm80211-dev-list.pdl@broadcom.com>,
	"SHA-cyfmac-dev-list@infineon.com" <SHA-cyfmac-dev-list@infineon.com>,
	"aspriel@gmail.com" <aspriel@gmail.com>, "franky.lin@broadcom.com"
	<franky.lin@broadcom.com>, "hante.meuleman@broadcom.com"
	<hante.meuleman@broadcom.com>, "duoming@zju.edu.cn" <duoming@zju.edu.cn>,
	"rob_garcia@163.com" <rob_garcia@163.com>, Ruidong Han via B4 Relay
	<devnull+rdhan.smu.edu.sg@kernel.org>, "arend.vanspriel@broadcom.com"
	<arend.vanspriel@broadcom.com>
Subject: Re: [PATCH 6.1.y] wifi: brcmfmac: shut down the coexistence timer on
 detach
Thread-Topic: [PATCH 6.1.y] wifi: brcmfmac: shut down the coexistence timer on
 detach
Thread-Index: AQHdhZUH6eyNoWdhXUGZMCi+1MQqdrdTYEmAgACa2Bo=
Date: Wed, 9 Dec 2026 02:19:51 +0000
Message-ID:
 <TYZPR01MB5603083E6760CFC273E57C5380552@TYZPR01MB5603.apcprd01.prod.exchangelabs.com>
References: <20261206-brcmfmac-6-1-v1-1-f56ad0e483f0@smu.edu.sg>
 <2026-12-08-1-daily-reply-0008@kernel.org>
In-Reply-To: <2026-12-08-1-daily-reply-0008@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_6951d41b-6b8e-4636-984f-012bff14ba18_Enabled=True;MSIP_Label_6951d41b-6b8e-4636-984f-012bff14ba18_SiteId=c98a79ca-5a9a-4791-a243-f06afd67464d;MSIP_Label_6951d41b-6b8e-4636-984f-012bff14ba18_SetDate=2026-12-09T02:19:50.971Z;MSIP_Label_6951d41b-6b8e-4636-984f-012bff14ba18_Name=Restricted;MSIP_Label_6951d41b-6b8e-4636-984f-012bff14ba18_ContentBits=1;MSIP_Label_6951d41b-6b8e-4636-984f-012bff14ba18_Method=Standard;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=smu.edu.sg;
x-ms-traffictypediagnostic: TYZPR01MB5603:EE_|SEZPR01MB4445:EE_
x-ms-publictraffictype: Email
client-request-id: 93214433-0d0a-4baf-9dff-84f54b960faf
request-id: e7c4787e-d954-465f-2008-08df559ae801
x-ms-office365-filtering-correlation-id: e7c4787e-d954-465f-2008-08df559ae801
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|1800799024|23010399003|366016|786006|11063799006|4143699003|22082099003|18002099003|56012099006|261028144727099003|261026140227099003|261102123227099003|10067099003|261026121527099003|261022105027099003|261021123027099003|261021121427099003|261009223027099003|38070700021;
x-microsoft-antispam-message-info:
 rlL4c7obgG93sCN9QOa81BZjP8x52KAwm2jKlEh0S/uWQtw5stlr9RKn85eJOtXELCRIGC4WkYnk4rQbPTmQv/+/2tyN9rVN2Ias02zRzQ2iR28GuKrRRkEwsmIg0ZWijQc8ughwnyjMSdD/lz76L2T2qvnBNyl6VFO945IRij3LUXNFDHAo/pB+UvIJFftCqGMfnCgwwrjGdbOt7fsJ99G+0ynRSHjQX5ONRHZP07NMG3UisApqL9MtQyqI23ycHXThdcIUBGSMzLEPra0ztazzCgkFSFO0U0MvBonaOcnVlOJ31RcPzUiL3LkZO7On7GAHqMvvWTSyl8FaTyDBOlsPdEyHfactSDgxvTdU1pvwNrLmCxaL1CL72twY6b2WCICTsWdf1o7+9ltORCcT0UWk9r0xlp6/OZHGHMkRKhMQH7KVUWp7gzGDJG3HF0Nf/S4MNHuE7TID8f1zT9ZuGLM5siSLJu2VVGoZ+Stdwzn0GEEsyRVljeEJhfB78PHVLetC2FRs50KgzV9e6ruP8iFMnRZY/6MaBg56qZMtHIRrKwUrt8AcnWoNGMnDwBrASjcr005pumZRKHMK8qb36STW9TB/3xr/lDVIWwr3AcczxWlj1HpE1K2D/UYtRX1aiYHq+/t+7H5BC6OfNFNHpitTgb7PM6oZs/llWz4yc7z4PJL9gw2z39GfO7jqP6CRc+LrsFPUQZN0EncA8mWAWaPjzIFWASAMaKsVptmB9/s=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(786006)(11063799006)(4143699003)(22082099003)(18002099003)(56012099006)(261028144727099003)(261026140227099003)(261102123227099003)(10067099003)(261026121527099003)(261022105027099003)(261021123027099003)(261021121427099003)(261009223027099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?bbqn5B25RqBp0e/y2eZ9uockogW+4b2YUQaR97ELREbjWc1kCDxOf1r37V?=
 =?iso-8859-1?Q?5qAglZX+TVJyRYDORnhHPrI2Kr8TTk9tTeM1BJLqT4D95/WdxBjPP+iw2Z?=
 =?iso-8859-1?Q?veMyLPcndtiQ0lhmELEpdLMYcYijvfTKgA/sgFGIWaQfJ1X4v5INNiJWoy?=
 =?iso-8859-1?Q?jgxf4G6ZS0y62cqemxsoFrkm4efLtWqVrVsVyVEJdiF4YbXwXIqI1Tf8AJ?=
 =?iso-8859-1?Q?SN+YlLKK6im77N4T+w0ZoOMlalzwYwysk0zmfEeDAnD1dqK/h0DtKSGYwB?=
 =?iso-8859-1?Q?EpWcbsJnwEHWSJv8hQ852pMOGw0bEYb4X/wLaunj3ke8iZnR0Gtz6EVizR?=
 =?iso-8859-1?Q?L4LHyWSqs1m0S0M0e31bdOVOtVbN2ty2nrfFG0ZZ9u5N108xXRDrKOOxYb?=
 =?iso-8859-1?Q?I4YaCTsx94j0wTx4uBLVoI0IRl2ivuufRTxSfVxKZwVLNSwUZWdzX31hF+?=
 =?iso-8859-1?Q?2jFwycs+POitMcPfzx3aQQO9Ubsn+UeLnCx/JHvPxcGFIrJjrPdkDADW6i?=
 =?iso-8859-1?Q?e7zUC8VcKopx3is3HLl4zP5tLXzJ3GGNA2HFl9viRM9Wp3/qzUNkFkKsCy?=
 =?iso-8859-1?Q?MK0rg0uL1tTca2x/aogw/L7Ymn7YE6OPQHKuTnKo0Lb7Y5aQ4Vbsa3C6gf?=
 =?iso-8859-1?Q?8OqLSqNOavBfbFCmSUPVv48KT3ipG2zlZwv8PAT+kmhe4pYxjWxkpC8u0p?=
 =?iso-8859-1?Q?ZndRDZbMNgad69E0bz4ySI6CD9xX5+aCdo+Mb3vSMOHDBkjNitR+I7V3lP?=
 =?iso-8859-1?Q?4pqTSuXi3h076Vw4yMiSQi33HZIdnjfGeAoxiAAbjJs8ybcT1OXj1Zi38P?=
 =?iso-8859-1?Q?PxbOUbm9nDqx3jAZhV8g5MjKKJlnA0x6H+efKvIIe7jxIyQ1VFxNcEOHn6?=
 =?iso-8859-1?Q?d/OX/LMy6PDKyOPhrvrPJvA6nGy4CFWjqclcj39xgAs9ouSaflFfzfj850?=
 =?iso-8859-1?Q?7JNO5OQpxMV5BnSFdo98iOduG06uaT85B1UWXwAv4oROxF9ZAsgvAeDAhf?=
 =?iso-8859-1?Q?0TmDKyXkZSdfqMszCFc+vyIMj2ofLue4JTQ1iha4/zsklzxQZbj+HuHxd4?=
 =?iso-8859-1?Q?xtVFbd2RM4PgnwL5Bks5UD0YGpNvxrp+HYSaW95CVG11E4oidkxCl4ZrMk?=
 =?iso-8859-1?Q?VEQSJ+WndqpeHKWp3OQ6QoDce/IlOPQQ2VUDtD4LokZI0JlJBBVarrZX4S?=
 =?iso-8859-1?Q?xoNyo4Fv+pqTY04QDsCZtCDP91nMWcg3Mo7UWpU3oCIgi300FIN+rmVVRs?=
 =?iso-8859-1?Q?i8WXY7hxt45phof2ByuzIP7x8QuWpBhU+rPsQn2/mEXw7XrEXYeam5LAeZ?=
 =?iso-8859-1?Q?rBgd1lVllnwX935+TZUww/4rr1iC5ucVvVdDSb2S7/vPCtfA+2/FPS8IVE?=
 =?iso-8859-1?Q?/A/7ly1c1QxGs1cCGZXDuNR3fAsTN7t/coS5HMKD2P+kF8hCX5C+ZkM4Ll?=
 =?iso-8859-1?Q?aSJwIaFigaBzYqBgNLRBxbeMsB2dHyE01vzfWr5W97yNdBheb1f86ujo9+?=
 =?iso-8859-1?Q?z14FYJq9qwmMVq8xf4cPkSmQXowlObYXaKEdsZb0dJdh06Ynk4JcuhXhwF?=
 =?iso-8859-1?Q?XuaGrUJlX26NXK5MEDnKeeNmaGzmDFI7yy8iRvLn+0JQd1FGDeQTcUyMqT?=
 =?iso-8859-1?Q?nCcQS248KkZQjytOrZqBJ68W6pLaWejz7aH3HXWGmrC+Dz3JM5h2NFKxw6?=
 =?iso-8859-1?Q?H8w3HmNC741wlV776eE6b+2FnlfmM2kfvxQF+zh62SQszs1/OJA3v12XJk?=
 =?iso-8859-1?Q?H/tCr/j0xRNeqytyJXwPajLEg61pjEKcZtSPLUk6ngsDKb?=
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
X-OriginatorOrg: smu.edu.sg
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYZPR01MB5603.apcprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e7c4787e-d954-465f-2008-08df559ae801
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 02:19:51.5346
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c98a79ca-5a9a-4791-a243-f06afd67464d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 6ZYymJQFVZLXCe7aALhRwSInBRydURcb/ohHE6RwypxcxQel7Tc1sE7mCIOiujsf2UUVVGMR6iSKk0OQARqnQQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR01MB4445

Hi Sasha,=0A=
=0A=
Thanks for pointing this out. I will drop the `[ Upstream commit ... ]`=0A=
tag and resend this as a 6.1.y stable-only fix once I have an Ack from=0A=
the maintainer.=0A=
=0A=
Hi Arend,=0A=
=0A=
Could you please review this change for linux-6.1.y (replacing=0A=
del_timer_sync() with timer_shutdown_sync() in brcmf_btcoex_detach()=0A=
to complete the fix from commit ae58f70bde04) and let me know if I may=0A=
add your Acked-by?=0A=
=0A=
=0A=
------------------------=0A=
Sincerely,=0A=
=0A=
HAN Ruidong=0A=
Singapore Management University=0A=
=0A=
