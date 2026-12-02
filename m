Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796205714;
	b=xd+f4cv2ks7uFYP2nRYKSauSFrdRZ9e65SVxZ16c++BHYrYUUQj4xGbVlx+XHTiqHgQT
	 do2fskx2ScLLDDXFob3Zgb3QCYqjIw9WLWclm/OyVNfQwLqEc6cbWE4gc4IQ5ORbSHhJt
	 OQIcEEPP6krY6v8Ncm5u8pTkJmRdK+sgaDOt9/ZMMmRBMn7yl1Aw6IXWl79a9Wo7pdWAc
	 SARjPiIdvvg4fGAwbFSlmfzfLFXIekPj1X5I8Qsyssy1j6sedFSj/XBtFm0HPRn8vN8NL
	 lZCOAv1wleagVGuOQ41vchVuGrFNzw5YOBqoshSaKEAI0Qs/sPyCZdA6zztA/nlxBog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205714;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ld-processed:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-MTK;
	bh=ESxmOyZ7vxKNToQdYWHwFKlvK4mAHbA9WGOeoRsh2Ys=;
	b=deljPJM9vQicUAgSCyWvAXDrDeyFyjxlPMUd46OmOGYeRW9/X+nZFA6b1C+ZL8quZmzj
	 VCbQXlZ7rNagcIHoja6tVpNxif7YPwb/yfaufrEAkcRaJIbJid+ls8Q6cUxIYIxjX2Tfd
	 tE0lBLLtM4XnEn33GdWiNRKrEUcu1WxXArzLT9nWtFoUPk2OZDvaPYzF4krGG6NzsvUfX
	 BLjOmfK4/w9/hypshVj17x7+JYa8YGxpffaZPYnQ5gj9Zjt2dr3Bu76dv3zvT7omim4qM
	 4G+I73xaIE3zQmO8p/KHjwixyHNIog4UVFaVUob+ylRxxRIrjWacd0qICUd/H4zUnRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=kFkLQ348;
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=j68Q1QpO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C310606A31A;
	Wed,  2 Dec 2026 10:01:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C310606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=kFkLQ348;
	dkim=pass (1024-bit key, unprotected) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=j68Q1QpO
X-UUID: 6335d708ee3711f1b9cf3d4034dccee2-20261202
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=ESxmOyZ7vxKNToQdYWHwFKlvK4mAHbA9WGOeoRsh2Ys=;
	b=kFkLQ348rY8gbqGJfVX1bHwss/0SuiNrwmVN/N/E7TrunlzZDMP7BVpvFeXgHzlBOsIEEJoLIahrlVmNkUSdtSDzrdkgRukzY72Ok6OavO240b8jI8bW1Bjyl8Xa7VQc85afoPf/VdTrTZEE71qxLnSxjbk1C8f18yONMr3P5dk=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:50ff7fba-637c-4969-b9e4-9389b4b1dc74,IP:0,U
	RL:0,TC:0,Content:2,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:2
X-CID-META: VersionHash:d36851b,CLOUDID:c8282cde-796a-437a-a4da-407afb3bc714,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|836|865|888|898,TC:-5,
	Content:4|15|50|99,EDM:-3,IP:nil,URL:99|1,File:130,RT:0,Bulk:nil,QS:nil,BE
	C:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 6335d708ee3711f1b9cf3d4034dccee2-20261202
Received: from mtkmbs14n1.mediatek.inc [(172.21.101.75)] by mailgw01.mediatek.com
	(envelope-from <jason-jh.lin@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 290328526; Wed, 02 Dec 2026 18:01:48 +0800
Received: from mtkmbs10n1.mediatek.inc (172.21.101.34) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 18:01:42 +0800
Received: from SI4PR04CU001.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Wed, 2 Dec 2026 18:01:42 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A9TDwbI3CFJCHxh5HE9SFnn1imG1knOSciyOhJNUI8+p/D73fcHxp2kAloSMxJohSMg9vtfxF3cnWORtaRWssRk840ifm0kPcotT9L8/JhpN7C0MRAha17z9Rl+PmvmQRwYamrAnRekB8O0Tku4eSSRBGNd+E9kQfh5ut+8mRixzEVGAgEJhpKpn/9N2CRUgGKDvNEni86/9ENe2xiXtbus3Mzrk+/1We4E9i6h5eFmxZiE3IXbin9wjTrnIRJwnD59+9Hupexf0EnGoNBeJbad0IHLWiFF18Ep77Q7CxCMok9Lfz4ILTLusqNO+2gTXmHNKeILUvji9utSZxzC0tQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ESxmOyZ7vxKNToQdYWHwFKlvK4mAHbA9WGOeoRsh2Ys=;
 b=JpY3V4ubOeE6TVk/GNfldxkVlXeoqwDDR2N8+CmExzgWxNWcXNbuI1rSstgqoQ9GjYCL84zRlqYgdRsP6Ly07hBI8cjBROtdAiQDcgLYyRtYDQiODzVz+oIQgffbcaAJOipIhtEDOBPZJ+4VqzLxHVw4UPsbcHbPxGuqXAKEqepLrjfdmcG49fLGJdIcDTy2fogtgrdDy2wQg13d5ncIcmJ2xWS6M/tllxQc1zI15QOuWFK+HLSGXl7fn2a6GIagQQe4PCswmYymNtGv0ofXcQ7kXwPCo/Vc5EVv7wi64w51uelYsh1QnUfKcgg7wx4DuuW6Qu3FtRPbNocZGIlHAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ESxmOyZ7vxKNToQdYWHwFKlvK4mAHbA9WGOeoRsh2Ys=;
 b=j68Q1QpOK7nA8vw3chQBaPMXCYWIRxZRYfRbQFA6MvBCf9ffVkIPLTOBYX4IFdErIE6oLQTd8tEF64eFjJSlGMtWTy0iqt7mvDdPHH3qDA44X9gWEHLZeIm8/qLcpeRa7vgrZfvv7i/dhg5eeTyd/+h6vzlIE/6nl/EwUlIWOqE=
Received: from SETPR03MB10564.apcprd03.prod.outlook.com (2603:1096:101:316::7)
 by KUYPR03MB9998.apcprd03.prod.outlook.com with HTTP via P2P; Wed, 2 Dec 2026
 10:01:39 +0000
Received: from SETPR03MB10564.apcprd03.prod.outlook.com
 ([fe80::9b45:ef7d:a5fa:c791]) by SETPR03MB10564.apcprd03.prod.outlook.com
 ([fe80::9b45:ef7d:a5fa:c791%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 10:01:39 +0000
From: =?utf-8?B?SmFzb24tSkggTGluICjmnpfnnb/npaUp?= <Jason-JH.Lin@mediatek.com>
To: "fshao@chromium.org" <fshao@chromium.org>, "rva333@protonmail.com"
	<rva333@protonmail.com>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"chunkuang.hu@kernel.org" <chunkuang.hu@kernel.org>,
	Project_Global_Chrome_Upstream_Group
	<Project_Global_Chrome_Upstream_Group@mediatek.com>, "AngeloGioacchino Del
 Regno" <angelogioacchino.delregno@collabora.com>,
	=?utf-8?B?WmktaGFvIEh1YW5nICjpu4PmopPosaop?= <Zi-hao.Huang@mediatek.com>,
	=?utf-8?B?UGF1bC1wbCBDaGVuICjpmbPmn4/pnJYp?= <Paul-pl.Chen@mediatek.com>,
	"jassisinghbrar@gmail.com" <jassisinghbrar@gmail.com>, "wenst@chromium.org"
	<wenst@chromium.org>, "matthias.bgg@gmail.com" <matthias.bgg@gmail.com>,
	"linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>,
	=?utf-8?B?T2xpdmlhIFdlbiAo5rip5YCp6IuTKQ==?= <Olivia.Wen@mediatek.com>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH 1/1] soc: mediatek: mtk-cmdq: Fold the PA low half in
 write_pa helpers
Thread-Topic: [PATCH 1/1] soc: mediatek: mtk-cmdq: Fold the PA low half in
 write_pa helpers
Thread-Index: AQHdgYa1FVPWBvJCUEG786td1TqLp7dJJGwAgABgw4A=
Date: Wed, 2 Dec 2026 10:01:39 +0000
Message-ID: <92ae5a199f83ff73115dca3f21739248f06a21c1.camel@mediatek.com>
References: <20261201112523.643035-1-jason-jh.lin@mediatek.com>
	 <CAC=S1njmYg27DqJ3VkhSHUN8gGG+jz0USqqYLfM=X=JKTw0dGA@mail.gmail.com>
In-Reply-To: <CAC=S1njmYg27DqJ3VkhSHUN8gGG+jz0USqqYLfM=X=JKTw0dGA@mail.gmail.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: SETPR03MB10564:EE_|KUYPR03MB9998:EE_
x-ms-publictraffictype: Email
client-request-id: dd83d57b-f70d-4da9-8585-18388f86d8de
request-id: a614dfbb-1de9-4800-903d-08df505b4239
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|7416014|376014|10067099003|56012099006|261028144727099003|261021121427099003|261026140227099003|261026121527099003|261021123027099003|261022105027099003|261102123227099003|261009223027099003|22082099003|18002099003|4143699003|11063799006;
x-microsoft-antispam-message-info: kTE52gXdipD0VrQGTjhui0iri+5eP276j/zRbZ50wsOtlHgHk/rC8q/9E8MFkV5PxUuCVQD7P4c5Cbk5J7IVM8iNA3msmXu5f8nfyCduEq4q7ftu6nf5vjGq57+rs5LcanjMz98s3loFnoyk8Ji8CvbYsz3IVuVn3ICE69B38RPNLXa6ioZHJOqm/fu/oQEC/2M33phucnMNpwFluQ90edSmxRUL7jYbGk/sk3nxztzDdC+xMSL5XO2fTorQeS0XCQovB2WIU5oRrdOxevwFOeBBEjpYQj853gQwDMFZUTM1xHLmpP49k6K+LpSjUtzn4B+yHB7mKL2c9x4kX26Q8Q8/dfSBOumU6Riam8zApsE6aiAIIelkv2Rf6WqX+BJhoWYst9RmU9dLRl1eciiESHhO61gADQe8+jO2ZPW7oXYy1HABGvDrFxKW0xiTkpZR8sG2jzeSCp8DBieUeHGFsyenSZizb4ZbgULbeqroyt34HIGpWmt+qr+KRVgu0tJ35iPt0txar53H9Sw2VIsAX/6VYrtMJ8g26cSW5s/Qg1NjjBIQVlZm7Rql9d7q84VI1J3Z+wfn2+IOLDV6khUgLjmnJK9lxWvDeO3M/zoVmdqqy6vMQ9LWny/HcxfK3IZE
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(376014)(10067099003)(56012099006)(261028144727099003)(261021121427099003)(261026140227099003)(261026121527099003)(261021123027099003)(261022105027099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?SDhuQ2pPMU1BNVoxOEN4b3RrTGhraDdLWWgzamNiY29lN0M4bTVzbWF2RDRM?=
 =?utf-8?B?QkU4ZWptSmRXVGlLTHMxNThocjh5VURienpRZG1jc05XWEU4V3ZBRXRPS0lM?=
 =?utf-8?B?UG5jR0N3eWVrMUNFQ0Vmck9SVGhVKzNFaXp5RXVSa1FMTFQ1VnNKT0tRN01l?=
 =?utf-8?B?bkplb21JSU1xWnFCWTF3YUJBdjJ5azlHQkVDR0NHTWtValdjdzRCcE1sYSth?=
 =?utf-8?B?ZE92eXpEVGJrNTBXZUFHNnFubEkyR1J2dEFhaVd3L1VTVEEreXVjSUNIZGx4?=
 =?utf-8?B?TllxQVUvRExENnJKeG44ZTU2eVhFVDJGU1pKcWJwd2hyOUczS2xVM29GSDhD?=
 =?utf-8?B?dEdBNFRvWS9mT3RobnM4Q2ozbVFJWlVsVmMrZXRaZSt0RG5VeUd3c1Q1Tzlk?=
 =?utf-8?B?WnFYUmh1VHRNeXBxY0RmREdZU3lHNkVJZjU5bWwzNnF4N2Q1UnBydk5yZGpH?=
 =?utf-8?B?dFRuL0pjZFhHUnBaR1pTOHFPT09tL3lkUm5Qbldod2NvODhEUGxpbXNRTjlJ?=
 =?utf-8?B?Uk9WZWovb1BMTmd4QTZySUovT0l2NTZHZkNoVkJKMkxBRW5CZlBLU2JRUm1v?=
 =?utf-8?B?SGdGSjlNNVp5ckdnQXJoMzRKN1hZYzZ1NTk2bHhVMm84RHcrUmxrRDVGaUFn?=
 =?utf-8?B?aHBjUUxvbUtjd1VOMVlIbFFoNHJXTU01cjhpTnlYYjREWVdVandHSTlTR29V?=
 =?utf-8?B?RFdPVGFvS1E3UGJsYVNqZUVJOVREeXNWeVUxZW5qSjI0ZVNYbVdMK2QvekFL?=
 =?utf-8?B?dW1vTWVoSW1VYmZLemNlVE9TcmI4TStBcnVUbzlPTm5BcWZtYkxMbjdXSmxJ?=
 =?utf-8?B?QVJPaFFWb2VyK3ZLV3hkcWZSTnFXUzRxcldEa0dKc2JwYXdZdEkzU0hQM3hn?=
 =?utf-8?B?MnhmaEx5QWRWODg2eVo3UWV0Y1RYVFpodkxlYk5aWmdKR3pYenBQLzkzRGwz?=
 =?utf-8?B?ei9FNHptR2txZXdySDdCTVBrTElyTFVWcXUwZlZqc1kwbmNuNFFTOXNNZjRY?=
 =?utf-8?B?YTQwRFFyWXpNZVplR1FIVmwyei83QlJxeEswcnErQ3BiTEo1c056NDlFVURM?=
 =?utf-8?B?ajJqdFNlb1ZsTmZNWkJvU0M1ZUIyMlpWaUpleWhJM3Q5alduYTFZTlU1VHg2?=
 =?utf-8?B?V0FYY09VeGgxTlVEMDBTVjZhb2J0Sy84VkhyY080MVVZejNzTmdqbWUyS2ds?=
 =?utf-8?B?dUFScTBOOVdLWE5FYVhFbldlNzA1WGhYZGQ4VStLM3llS0lQL0ZBT1BVanF1?=
 =?utf-8?B?Y1B0bU42YlRwUGhWdFNPTGhYTXdTSXNoZVlBa1R3U0gyOEphdzZ5WHRUR3ZH?=
 =?utf-8?B?czV0ajhzcDV6aGhnZ0tQck1MeEtLd0xLMmVqSldpR2Q1TENTeVYxNFNxOCt0?=
 =?utf-8?B?eWdHY2h6TFEzenViem51RmU2VUdMQkZuUWpLZGJVTnpvOEc5bGYzNEhwRFps?=
 =?utf-8?B?RjlzQStXTisyOWJuWVNMUW1OSStXT3pyNGNZd3I3U3QzR1VFbGFMbHlRbjlB?=
 =?utf-8?B?T1h2eFJNcUFNYXVCQ25Vdm02RGtya1VwSCtCYVdZbGFuUjEvUVUrZWR6amNp?=
 =?utf-8?B?VjF4ZlgwaUt5UDNTZjdWUWg5Wno5Tlo3RmFXaUZCQ2RWbHBOV2F3REFtSUJW?=
 =?utf-8?B?NHFNSWdCN3djT2M1L3pyTWxVNFJVOTN1TCs3WUlvdmhZWktlbHB3TjNGYTlK?=
 =?utf-8?B?UGQyNGFmTkRCL25GUmU2Q3hza251M3JZa29MWjZKM3NQUFVDeDlJSlBUYjln?=
 =?utf-8?B?WVQwNnZKNkdtL0pHa0tFTkdlWU5EVS9UVTJLVkI3ckhOZHMwUktMMnBLSUhK?=
 =?utf-8?B?QXhhdDlJaUFmb0VHajhSQ3U2YXRaWEloVHlGdkFnV2trYTFZWDZXNUZhb0Vv?=
 =?utf-8?B?ZE5Mai9ETE5aOFFDdjFmUm9mTWxhcTVvNXhLZEt5b0RPbHFHN0VpMXZLUW00?=
 =?utf-8?B?c09QdStpbUZZZGZvSldrSUVJUm5ZdlFhbkVWZmFBSHh3cTBMSk1BU3JpVXhr?=
 =?utf-8?B?QWVuZEhsa3owMXovVUwrVzQvK3pjMU1aTlA3RENpb3JxeXlNbzhGWitGN0pJ?=
 =?utf-8?B?a3FoRUQ0bE5ObzVpY1FnNXNCczRFYktYbVYxT21kM2phY09QSW9ldFk0djZo?=
 =?utf-8?B?WGpvQjA0TGRkaHd3UnVUZk16NTNPYm9waFcvQzR6QjlSQlpIaTBBcERncW45?=
 =?utf-8?B?VFF1Z2xjTTdsVnZwS2l5WkZwRlQwckF3RkpZRDNqOVRVK1pTdVNRMG91SllW?=
 =?utf-8?B?clcxcmYvR3hnSGFlM1k5WHlKNlFCL1V3bnBKTVlqVHJQTjlaM2FUY1RqVTk1?=
 =?utf-8?B?SU9ucGgyc1B4U3ZPZXhLSHRDZy9lamFRK3ZFZnp2UDhFS2lMS1M0TW90b0tQ?=
 =?utf-8?Q?gACY+vyvzK/k3W54=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <D5B0D3077508874583FDD0D17B1CB31C@apcprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: HXytaVaF7zbilKZg0J1kBah9Z6WLinLozFt7Y2Kiyx/qxVl6vME0zRPYS2zb307HXwW5DRxMJP6yizKMNtBY44t2cVEqOtuz69BmCi00jqHBtlNyHVm0ithiYT2zm3O2WYbt9LD9Lb6T9QgwIndJM721Lw1UR5v+imnXsk75OH426KRjuAXjNYvdxOkvi58mblNCr8CR7yk+6LaWBPVXs/35LdXRnU8P2IT3shhy7aEjbZ2dFdFLwi8XROLjs2n8Fyuo+zzBYO4Qyh2HWv7meJ9EYjZDaY6NOmlpwxbnq47z7OLhAfFzC8uneNdunyZ7FXFQkH3ZUDMGFLGd0amS3A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SETPR03MB10564.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a614dfbb-1de9-4800-903d-08df505b4239
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 10:01:39.2163
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /CTjesHxc8kJmFvAxTLMBFMt1mP1hnercS+MXXe33h0JCbdRIlzN6F60VmHeAu2bKN8kd83QPodkJi0tJ55wBxo6gmWr54ulH24BezBZA70=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUYPR03MB9998
X-MTK: N

T24gV2VkLCAyMDI2LTEyLTAyIGF0IDEyOjE1ICswODAwLCBGZWkgU2hhbyB3cm90ZToNCj4gT24g
VHVlLCBEZWMgMSwgMjAyNiBhdCA3OjI14oCvUE0gSmFzb24tSkggTGluDQo+IDxqYXNvbi1qaC5s
aW5AbWVkaWF0ZWsuY29tPiB3cm90ZToNCj4gPiANCj4gPiBGcm9tOiBKYXNvbi1qaCBMaW4gPGph
c29uLWpoLmxpbkBtZWRpYXRlay5jb20+DQo+ID4gDQo+ID4gY21kcV9wa3Rfd3JpdGVfcGEoKSBh
bmQgY21kcV9wa3Rfd3JpdGVfbWFza19wYSgpIGJ1aWxkIHRoZSBXUklURV9TDQo+ID4gdGFyZ2V0
IGFkZHJlc3MgYXMgU1BSIDw8IDE2IHwgKGFyZyAmIH5CSVQoMSkpLCBidXQgb25seSBsb2FkIHRo
ZQ0KPiA+IFNQUg0KPiA+IHdpdGggQ01EUV9BRERSX0hJR0gocGFfYmFzZSkgYW5kIHBhc3Mgb25s
eSB0aGUgcmVnaXN0ZXIgb2Zmc2V0IGFzDQo+ID4gdGhlDQo+ID4gV1JJVEVfUyBhcmd1bWVudC4g
V2hlbiBwYV9iYXNlIGlzIG5vdCA2NEsgYWxpZ25lZCwgaXRzIGxvdyAxNiBiaXRzDQo+ID4gYXJl
DQo+ID4gbG9zdCBhbmQgdGhlIHdyaXRlIGxhbmRzIGF0IChwYV9iYXNlICYgfjB4ZmZmZikgKyBv
ZmZzZXQsIHdoaWxlIHRoZQ0KPiA+IHBhY2tldCBzdGlsbCBydW5zIHRvIEVPQyB3aXRob3V0IGVy
cm9yLg0KPiA+IA0KPiA+IEZvbGQgcGFfYmFzZSArIG9mZnNldCBpbnRvIGJvdGggaGFsdmVzLCBz
byB0aGUgU1BSIGdldHMNCj4gPiBDTURRX0FERFJfSElHSChwYV9iYXNlICsgb2Zmc2V0KSBhbmQg
dGhlIFdSSVRFX1MgYXJndW1lbnQgZ2V0cw0KPiA+IENNRFFfQUREUl9MT1cocGFfYmFzZSArIG9m
ZnNldCkuDQo+ID4gDQo+ID4gRml4ZXM6IDQwZGM1YmJhZDYzYiAoInNvYzogbWVkaWF0ZWs6IG10
ay1jbWRxOiBFeHRlbmQNCj4gPiBjbWRxX3BrdF93cml0ZSBBUEkgZm9yIFNvQ3Mgd2l0aG91dCBz
dWJzeXMgSUQiKQ0KPiA+IENjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnDQo+ID4gU2lnbmVkLW9m
Zi1ieTogSmFzb24tamggTGluIDxqYXNvbi1qaC5saW5AbWVkaWF0ZWsuY29tPg0KPiA+IC0tLQ0K
PiA+IMKgZHJpdmVycy9zb2MvbWVkaWF0ZWsvbXRrLWNtZHEtaGVscGVyLmMgfCA5ICsrKysrLS0t
LQ0KPiA+IMKgMSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkN
Cj4gDQo+IFJldmlld2VkLWJ5OiBGZWkgU2hhbyA8ZnNoYW9AY2hyb21pdW0ub3JnPg0KDQpIaSBG
ZWksIFJvbWFuLA0KDQpUaGFuayB5b3UgZm9yIHRoZSByZXZpZXdzLg0KDQpIb3dldmVyLCBJIGZv
dW5kIHRoYXQgY2FsbGVycyBhbHJlYWR5IGRvIHRoZSBzYW1lIHRoaW5nIG9uIHRoZWlyIHNpZGUu
DQoNCk1EUDM6DQpodHRwczovL2dpdC5rZXJuZWwub3JnL3B1Yi9zY20vbGludXgva2VybmVsL2dp
dC90b3J2YWxkcy9saW51eC5naXQvY29tbWl0P2lkPTMwNzY3MzQxMDc3NGQ1NzA4MjMyZDA1YTk3
N2YwNDdjMDNlMmE0YmINCg0KU09DOg0KaHR0cHM6Ly9naXQua2VybmVsLm9yZy9wdWIvc2NtL2xp
bnV4L2tlcm5lbC9naXQvdG9ydmFsZHMvbGludXguZ2l0L2NvbW1pdD9pZD0wMDQzNjFmMDE2MjVm
ZGE5ZjZkNDAwOWQwZGM1YTU5ZTMyYjdiZTdkDQoNCkREUChub3QgYXBwbGllZCk6DQpodHRwczov
L3BhdGNod29yay5rZXJuZWwub3JnL3Byb2plY3QvbGludXgtbWVkaWF0ZWsvcGF0Y2gvMjAyNjAz
MjUwMzU4MzYuMjExMDc1Ny00LWphc29uLWpoLmxpbkBtZWRpYXRlay5jb20vDQoNCg0KQmFzZSBv
biB0aGUgZGVmaW5pdGlvbiB0byB0aGlzIEFQSSwgcGFfYmFzZSBtZWFucyB0aGUgcHVyZSBiYXNl
IGFkZHJlc3MNCm9mIGhhcmR3YXJlIE1NSU8uDQoNCkkgdGhpbmsgdGhlIGNvbmNlcHQgb2YgdGhp
cyBwYXRjaCBpcyBjb3JyZWN0LCBidXQgSSBuZWVkIHRvIG1vZGlmeSB0aGUNCnVzYWdlIGZvciBh
bGwgY2FsbGVycy4NCkknbGwgc2VuZCB2MiBpbmNsdWRpbmcgdGhlIGNhbGxlcnMgcGFydHMuDQoN
CklmIHlvdSBoYXZlIGFueSBzdWdnZXN0aW9ucy4gUGxlYXNlIGxldCBtZSBrbm93LiBUaGFua3Mh
DQoNClJlZ2FyZHMsDQpKYXNvbi1KSCBMaW4NCg==
