Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957278;
	b=yLOT/AqqzkZCu6Jnn4P27r5XzRgfNqef1Sgmn5UZlWuyOyHDqP0SS+cEvwtDEKlPXs1L
	 uC4ip1zTmHr9rTA5l/WK6pP6P8NCee0vsmfXaoAbwbZ5Zeb4XFTSh0xRHUtypXCo7QAMQ
	 DjrOuG9/cqI23854aEch6+Aqt1+ylWxN7fsUyhR+JhxeWhCKWyZr6UfN5NdNAaLD6q+8I
	 +RrnhuRj6ExQWAzyldUMO7e4GRcNahYUNiQpfBJRoh5AtLo2MAFlozmEiToSaP0baJZ3p
	 kl7YyAGn/BTBXGqOvPzM1QjsL6kHZcSEXLY2zQxXk4AGWhiy9kAMR1zEhEHu9OzQJFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957278;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-mailer:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=LMXNUo/YHrDsGBwS5/1E9G82MeEX9NU2WYuM7U0W03k=;
	b=tP74JdsbHL9FCZI4n3wfQ7XP0mOqjKBtWb+c2ZV1Q6+VuC2FaJazkHssamVMeDJ/NJdz
	 GvliobcLjSSHroaUHQ3knkEBf2s/EfW9uqJ8TDmJYVFx3ES2Rl1N2o6O322Opr4E1tb3o
	 ZlRds8RGBQsjKccmKQo3HPIg1LCITVCf5yUxryOC0a5ySppeZlU7L+o26bttP+Sf3OOWq
	 2j9DQRGHMgX6oNAWE4sl4SnR2I+L2mMRo8MVslArLnKKZtXBUFJDiRPMvxRDT8z5sWXaX
	 hlpuEsEjVGuh57FyuRlxoIfzVyBeVM/d9oAf9ZOnhyIousRWkFV/3xxa4crwhvgzGKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=criteo.com;
	spf=pass smtp.mailfrom=criteo.com;
	dkim=pass header.d=criteo.com header.i=@criteo.com header.a=rsa-sha256 header.s=selector2 header.b=Hj4oQiZ7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.66
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013066.outbound.protection.outlook.com [40.107.162.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF24D606A31A;
	Tue, 22 Dec 2026 16:34:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF24D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=criteo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=criteo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=criteo.com header.i=@criteo.com header.a=rsa-sha256 header.s=selector2 header.b=Hj4oQiZ7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ko83p6seU9frtkpfBPz4c3AHvENNI4+1Rv8OF2FvgSmAKXVdj1R99y24OWrXKzOUfpbNLF2A0pEwsxmUstcsRLG0fdm+RPNzlBRHVIRL6X9fDS7DQx6VKbKrGM6z0otju7VA3/Hcd73vURXPWyZa+X7a7X0EF1Km+3B6Zl5EKklTkM7GTgtx0agCMMVzvLzomcHSXgV/vHPsr3Ve67v7Vg6n7ocaDYRPxkvYeL48fOOuSKKsVaMx6b/cbzgR01NukTnPsPb0CGv3Q4NQM6G64X7cg25I1cNoCirCyfJjrQ4my8Yu2mpY1oysU67ksZ60JOiodgFA5E2TiwfYbGOGbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LMXNUo/YHrDsGBwS5/1E9G82MeEX9NU2WYuM7U0W03k=;
 b=g4I9wmdZjEo7Va9ligmIxICOEO4PdcQWp+Ys4ZR6Fz7A//s63SU/K54lMl+o5uHGyStaR/gcsd7Y9RQAbcrNzwuk4sMVEaRJVcQJ2aIMg0h88XgQYJKdyA0amhtRQZrAuyibpm6qeIMO95tXGKH2TG5xHet6FUawrJFljsb90/1l4GKE0fWMR1Bz/mVIY+qF2HHwj7g1rmZ4Cx3Swc0DE+MTDbu55Dbli0KZ9ndNOQkgcO5tmf18Vg9wGO7P3UFHOfzdnlz64d26n2E9NXCFkrX+ptA5y0hIp0atHjdyms7n0ti79knS1ZuV4kMdBYxwf8dUBA1VbXXOAhqvmgZgPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=criteo.com; dmarc=pass action=none header.from=criteo.com;
 dkim=pass header.d=criteo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=criteo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LMXNUo/YHrDsGBwS5/1E9G82MeEX9NU2WYuM7U0W03k=;
 b=Hj4oQiZ7c2A/xBJaPr/ZAMcHKirzem8cgwAMwJabGUDS7iN2VneduPn7/YRXMhIy0kjxREIA1Xt/KuiX+1qprLorHvrCdugr9FDj0r9FPYKfbyJsvTFQl2jbNgIQetNvEsZ3/+5AKpvJCE0a56kcLLXu2plmFuWEn/d+L+2vUb9K/eUJAoZlN1hC6Y5rzMBEYAHqHURGIbBM2JrYmboRNPBJ4R/3wUpyopKuP1hJj18g8mhZaqsMupVp/BJ3tqCaysWefYAbUGPqpNdbMXZIJWbDh/9L5L/tlWcAl/5WqHW1fDxPme423msf+fnSoVKYrsmapNmpT/1osImWEB5npg==
Received: from PAXPR04MB8974.eurprd04.prod.outlook.com (2603:10a6:102:20d::21)
 by AM0PR04MB12121.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 22 Dec
 2026 16:34:34 +0000
Received: from PAXPR04MB8974.eurprd04.prod.outlook.com
 ([fe80::6c1:334d:deb8:5aff]) by PAXPR04MB8974.eurprd04.prod.outlook.com
 ([fe80::6c1:334d:deb8:5aff%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 16:34:34 +0000
From: Damien Claisse <d.claisse@criteo.com>
To: "konstantin.ilichev@intel.com" <konstantin.ilichev@intel.com>,
	"intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
	"anthony.l.nguyen@intel.com" <anthony.l.nguyen@intel.com>,
	"przemyslaw.kitszel@intel.com" <przemyslaw.kitszel@intel.com>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"michal.swiatkowski@linux.intel.com" <michal.swiatkowski@linux.intel.com>,
	"aleksandr.loktionov@intel.com" <aleksandr.loktionov@intel.com>,
	"jacob.e.keller@intel.com" <jacob.e.keller@intel.com>,
	"aleksander.lobakin@intel.com" <aleksander.lobakin@intel.com>,
	"maciej.fijalkowski@intel.com" <maciej.fijalkowski@intel.com>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net"
	<davem@davemloft.net>, "edumazet@kernel.org" <edumazet@kernel.org>,
	"kuba@kernel.org" <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>, Damien Claisse
	<d.claisse@criteo.com>
Subject: Re: [PATCH iwl-net] ice: fix MSI-X max capped by the default queue
 count
Thread-Topic: [PATCH iwl-net] ice: fix MSI-X max capped by the default queue
 count
Thread-Index: AQHdkWzXrhu+UTzId0WKozGrINt/NLdo67wAgABWBoA=
Date: Tue, 22 Dec 2026 16:34:34 +0000
Message-ID: <20261222163425.1504735-1-d.claisse@criteo.com>
References:
 <SA1PR11MB6613C7CF9D8C33B96A8003478458A@SA1PR11MB6613.namprd11.prod.outlook.com>
In-Reply-To:
 <SA1PR11MB6613C7CF9D8C33B96A8003478458A@SA1PR11MB6613.namprd11.prod.outlook.com>
Accept-Language: fr-FR, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-mailer: git-send-email 2.53.0
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=criteo.com;
x-ms-traffictypediagnostic: PAXPR04MB8974:EE_|AM0PR04MB12121:EE_
x-ms-publictraffictype: Email
client-request-id: aca5be11-b7b7-4107-bb53-a3f972742b2a
request-id: bdfba491-c041-4dd3-feb0-08df6049763a
x-ms-office365-filtering-correlation-id: bdfba491-c041-4dd3-feb0-08df6049763a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|38070700021|261021135927099003|261022105027099003|261021121427099003|261022075727099003|261102123227099003|261026121527099003|261028144727099003|261026140227099003|5023799004|56012099006|11063799006;
x-microsoft-antispam-message-info:
 IVv4Uvxs2PbcrIKvOGDqtDB3IyPqYv0FEEMVJPDAQhzVU2pbu5+B+iQMElCXy2gn2rKUTBvwHiJxA8D1UZ940PTSZWx+LW+2+Bre4wvpHuFkxKJ/Ea8SBUYKCRPZsbHcJ1+fg8EfBsU5f0NqIcK/xYk9tWvxKMlCNwUTUxp1X05QdHl3XjFj/b1t5JQZekQtWARg+6RYehP5eVUb5xVRARjypcmRdVOh0XjX6+RRoxAfRpYhkSHdCMpkg8fzV9goTIZ/utj45sJukg52kOgbOZwRFJ1eNQ1ZYM9g9ZfjY97U3DFpX8Q3b+yB0IBqn97ia9cCfblwzuKFEJvUjhtV47dO4t9kQJzR4kfGDe6Q4Niz6HVo2JY+q1c+UO3hkaSDE/6gO7mnlUJYAh8Xd5LT4RU74QVaqKh35e4b4eBknyjF/By9Q6sPLZ9v0srEJT5fSnC3tY6lUWvh8FgnELbDhPvM42+B7gMQ8mnpXV9Zgno1jZFWS2ezgQhBgFWCVp+ay2HF4yoqy09cb8SSYR4dBRkb5gD2PxHpTV/pRKNagVVC+OuEJQN9k1u1/BGtHIuDJQUXJ68x5whBWTlErHjPiL5j8Sh8k+gi5kOZRpXLS65uJtnIyeNmnw/gqrzHNxgNVsvTWNICJc2j7VNNDtrfp62Feq/2Qq5XXvhRVFL/1q90IZuJLjxtsu4QBFYgh4eItssn6VSUXGmFqTA+9oP9pjIcxm64lrn4aJyV07GT5Jo=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(38070700021)(261021135927099003)(261022105027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261026121527099003)(261028144727099003)(261026140227099003)(5023799004)(56012099006)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?ZWI5QjM2Tm5GcURBdGJIWkx0aitHY0FrZnFlM0VoYmxlM0V6QVM5enhZY3Na?=
 =?utf-8?B?cmJuM0t3RXhSTEtJY3JxUWY1NWhkb3BMeWVwME9sWlk5Wm5wT0lMWkNHbHV3?=
 =?utf-8?B?UWp0Q3FwY01zRUN2Yldsck9KYWZucnB5TmxrWHBJcFNGOXQrNWNVeFhLZjI0?=
 =?utf-8?B?bGZHR3hxRzRhMjNaY2sxUmNMYzNwdElHME9abHo5bklCS1NNYWt2Rlg0M2dz?=
 =?utf-8?B?OHIrYzNjT2o5d3RIWDdrR01vN21jNVFlMU93OUdWRjJUaUZPS0ZuaUYrcUZU?=
 =?utf-8?B?RzUwOExrS2oremlUb0JrZmZBNUhGOFJxM3I4UHlGTk8ydmtnOEpvcmRPSWtS?=
 =?utf-8?B?bktncDB2b0RPMENEUVM1MmkwczFIdEZvR3dnNlg1bFREc1E0QWptTXIvSW5W?=
 =?utf-8?B?U3hMRWh0VUZCMExITWMvb1VrTy9KaGNuYlhBOGNYTzhRSjVoVjZ5YnI2Z3VE?=
 =?utf-8?B?a215aFozRTA2ZURvMGxqcVlyVWQ3NjdORWJUcktXTVpCeVlEbHhRLzBPTVdS?=
 =?utf-8?B?SE1sNUdVWVVQMGF0U3NzbkE1TW9BZlRhMEVHWkxQVDZldmplNGRxVFFEZEZy?=
 =?utf-8?B?a1dwZkRuMEMwTkhjTjk0NmZVQVR6QXgrenpVTGdUTTJFV29HOWlyVmpsQ09m?=
 =?utf-8?B?U2RqdnFTK1dLRTZjdFVmTUVQUjVSS2xtZXNkeTFXeHU0QXEvMHFyRzhZWWsw?=
 =?utf-8?B?TDNxYTdPV3dhNk83ZmIwMHFKczZvMzJPS0tHRWQvdG1vVGNUS2M5RjdjaWRu?=
 =?utf-8?B?Q2tFNmpqZlNGY3p6UDlNb3VQSjE3NE1WYWZjdmFoak9wN254WGovTGV1UE5h?=
 =?utf-8?B?OVMxS1ZwZXV2UnJrdzdTR0tWUWNtbS92WnYvKzRCTHp3MUxyV3FpY1YvWnM5?=
 =?utf-8?B?S3gyUUpXZEhmazRFaGt5dHpTeStHR0o2SUlRK09lRHhqeCtMTTg1Mkw2U3o1?=
 =?utf-8?B?Vk92SENmRGNYdlk2Y0ljMmE1a1JWUVNoUmo4ME5ZVmtoR2xrT3ZVQVRsUEtW?=
 =?utf-8?B?ZjIrR21XbXlDMHZoWWRWdDZ6KzAzeC9HaGg3Q0ExOXhGVjM2SmdNVlltQzRX?=
 =?utf-8?B?Y1h3MTFBSnZVT3NaS0p2V0JpSVVtcGU4cUowakIwSStJSVRJdGw4NzU0Y01B?=
 =?utf-8?B?eFdsMUxITGFTNEZtU1BTUW1wNmZuU2tBbWlJRGVrR1orRU4yMURjOHJpQy9O?=
 =?utf-8?B?cjdqZHJ6ZmpLNzNYL3lkQ0Z0L0pvQ1R1VWRiYzJtM3ZqbzVjcUF3bFFaM1FY?=
 =?utf-8?B?eGVRNGU5UEl3ZUVIdjlvNEpJTzVDMXZZNUxsSG9vak9iZTJ5WEFPU3g3TG5U?=
 =?utf-8?B?Z3V1RGVoNUV3d3BUZ3phcGtrMXZYKzJqLyszVjlFaFpBOUQ3cXlmWHloUXJ0?=
 =?utf-8?B?Q01sV3RTa2VqbzJtTFlvVHIwQnpPZ2tKYnJaTWJxajdJbUFOdXpicE9NNUVK?=
 =?utf-8?B?UDdNUTFGNjdqQ1VzbmpXazF4b1N5UHJLaEFVbDFuQmRxWEJTL3FkNGNzWGtw?=
 =?utf-8?B?V1FnT0FRanZQWjFIdHRpS2wzWU9BeVVaelFGWTk1ZlNLSkhPWmpGaTBYQ0lB?=
 =?utf-8?B?YmRkcEhqT3kzK2hYWEMvbUtOZ0FLdHpkV3U3ZENQbFJXQzc2VjR4Zi9URDZ2?=
 =?utf-8?B?bmZwa3BUT2dRTWtBMG1NR0xnUVFsK2RtOVdubTZyWGdQaDZiaTFjYTVKL1hC?=
 =?utf-8?B?cDkraEF3QVRWeDBIdXFEZXlRTnI5eitvcFU5M1prV3l0cDV1WDM2Skw3Skxj?=
 =?utf-8?B?SUgrc0Q4Q0t5ZjUzQnhSc2p2NjZoZlNZR0pIcWtFVDdYc2lCU1grMHpzMCtv?=
 =?utf-8?B?dThzUlFZd1poeFdtUnU4MzU5c2NuVTZJdlBWcnJzcE5MbmRZTWh3YkVHVTZZ?=
 =?utf-8?B?cFFFc2R5WmVNWUMzRldvMGJIMm95S3d4czlLUFJ6RFIrNEtyWkNXaG5xMzVl?=
 =?utf-8?B?WkdoUE9TUW1lK29ZT3FqNHo2MzFYcHJmUHVJR3RKTUVDRlFsWkpHM0RmeXJW?=
 =?utf-8?B?UVNmcmQ1bkZpbVRKRzlURC9oUHlEQUtncUZ0K2xNaHJObEkzMDZPMHVuQy9o?=
 =?utf-8?B?WFp6blJnd1FrelFIdmdHeWtid1JQVUlVYnlIR0ExalJuUk1ObWFFV21qbVQz?=
 =?utf-8?B?RlhJa3R5N2FFVEVNYlRNNEFyWFlzQ1BOOUhIWWRrVW9TcForUDBPMkVWL1A2?=
 =?utf-8?B?TlNDd3JtTWROS3BSUW5yeE5uOERWREtXMjFOMWJ6dUhCbGhUaTR2OVhpQmI4?=
 =?utf-8?B?b0lOUkRIZ1JOaUlCTTNHNzZxSWdJV1Nxelord3hzWUFlQUpUZmRkbmIvNERH?=
 =?utf-8?B?TWNVa1RYQkE3ODdkcEQ2L21ldGFjdUVFdWFrQ0NOWlU0Yk1wYW1VQT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <D054549C3DD7FF47BC67D294E0E80046@eurprd04.prod.outlook.com>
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
X-OriginatorOrg: criteo.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB8974.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bdfba491-c041-4dd3-feb0-08df6049763a
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 16:34:34.2169
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 2a35d8fd-574d-48e3-927c-8c398e225a01
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: rcLtTld3yxLCiojr8DeSJchzVQIFzeOtMKehH2kolm9Ti5RblIiBqI/w6yb2DtRWdlPuvWDcKO4wFSvkW/b0LA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR04MB12121

SGkgS29uc3RhbnRpbiwKCk9uIFR1ZSwgMjIgRGVjIDIwMjYgYXQgMTE6MzAsIEtvbnN0YW50aW4g
SWxpY2hldiB3cm90ZToKPiBPbiBhIHN5c3RlbSB3aGVyZSB0aGUgbmV3IFBGIG1heGltdW0gcmVh
Y2hlcyB0b3RhbF92ZWN0b3JzLCBubyB2ZWN0b3JzCj4gcmVtYWluIGZvciBWRnMsIGFuZCBlbmFi
bGluZyBTUi1JT1YgZmFpbHMgd2l0aCAtRU5PU1BDLiBUaGUgb3JpZ2luYWwKPiBjb21taXQgc3Bl
Y2lmaWNhbGx5IGFpbWVkIHRvIHByZXNlcnZlIHJlc291cmNlcyBmb3IgU1ItSU9WIG9uIGhpZ2gt
Y29yZQo+IHN5c3RlbXMuCgpZb3UncmUgcmlnaHQsIHYxIHJlaW50cm9kdWNlcyB0aGlzIGlzc3Vl
IG9uIHN5c3RlbXMgd2l0aCBhIGZldyBodW5kcmVkCkNQVXMsIHBsZWFzZSBkcm9wIGl0LgoKRm9y
IGNvbnRleHQsIG91ciBob3N0cyBtb3N0bHkgZG8gbmV0d29ya2luZywgc28gd2UnZCBsaWtlIGFz
IG1hbnkgY29yZXMKYXMgcG9zc2libGUgdG8gcHJvY2VzcyBwYWNrZXRzLiBXaXRoIHRoZSBjdXJy
ZW50IGxpbWl0LCBhdCBtb3N0IDE2IG9mCm91ciAzMiBjb3JlcyBjYW4gaGFuZGxlIHRoZSBxdWV1
ZSBpbnRlcnJ1cHRzIG9mIGEgcG9ydCwgZXZlbiBpZiBtb3JlCmNoYW5uZWxzIGFyZSByZXF1ZXN0
ZWQgd2l0aCBldGh0b29sLgoKRm9yIHYyLCBJJ2QgbGlrZSB0byBzdWdnZXN0IGEgbmV3IGJlaGF2
aW9yOiBzaXplIHRoZSBQRiBtYXggZnJvbQpudW1fb25saW5lX2NwdXMoKSBvbmx5IGlmIHRoaXMg
bGVhdmVzIGF0IGxlYXN0IGhhbGYgb2YgdGhlIHZlY3RvcnMgdG8KVkZzLCBhbmQga2VlcCB0aGUg
Y3VycmVudCBkZWZhdWx0IG90aGVyd2lzZS4gU28gbm90aGluZyB3b3VsZCBjaGFuZ2Ugb24KaGln
aC1jb3JlIHN5c3RlbXM6CgogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBQRiBtYXgg
ICAgICAgIHZlY3RvcnMgcGVyIFZGCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHRvZGF5
ICAgIHYyICAgICAgIHRvZGF5ICAgIHYyCiAgIDY0IENQVXMsIDIgcG9ydHMgICAgICAgICAgICAg
IDM2ICAgMTMyICAgICAgICAgICA1ICAgICA1CiAgMjAwIENQVXMsIDIgcG9ydHMgICAgICAgICAg
ICAgMTA0ICAgNDA0ICAgICAgICAgICA1ICAgICAzCiAgNTEyIENQVXMsIDIgcG9ydHMgICAgICAg
ICAgICAgMjYwICAgMjYwICAgICAgICAgICA1ICAgICA1CiAgNTEyIENQVXMsIDQgcG9ydHMgICAg
ICAgICAgICAgMjYwICAgMjYwICAgICAgICAgICAzICAgICAzCgooY29tcHV0ZWQsIHdpdGggUkRN
QSBhbmQgRmxvdyBEaXJlY3RvciBlbmFibGVkLCBhbmQgMjA0OCB2ZWN0b3JzIGFuZCAyNTYKVkZz
IHBlciBkZXZpY2Ugc3BsaXQgYmV0d2VlbiBwb3J0cywgc28gMTI4IFZGcyBwZXIgUEYgd2l0aCAy
IHBvcnRzLCBhbGwKb2YgdGhlbSBlbmFibGVkKQoKQWxsIFZGcyB0aGF0IGNhbiBiZSBlbmFibGVk
IHRvZGF5IHN0aWxsIGNvdWxkLiBUaGUgZHJhd2JhY2sgaXMgdGhhdCBqdXN0CmJlbG93IHRoZSBs
aW1pdCwgYXMgaW4gdGhlIHNlY29uZCBsaW5lLCBlYWNoIFZGIGNhbiBnZXQgZmV3ZXIgdmVjdG9y
cy4KCj4gQ291bGQgeW91IHRlc3QgU1ItSU9WIHdpdGggdGhpcyBjaGFuZ2UgYW5kIGV4cGxhaW4g
aG93IHRoZSBmaXggYXZvaWRzCj4gcmVpbnRyb2R1Y2luZyB0aGF0IHJlZ3Jlc3Npb24/CgpJIHRl
c3RlZCBpdCBvbiBhIGhvc3Qgd2l0aCAzMiBjb3JlcyAoNjQgQ1BVcykgYW5kIGEgMi1wb3J0IEU4
MTAgTklDCigxMDI0IHZlY3RvcnMgYW5kIDEyOCBWRnMgcGVyIFBGLCBSRE1BIGRpc2FibGVkKToK
CiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHdpdGhvdXQgcGF0Y2ggICAg
djIKICBxdWV1ZSB2ZWN0b3JzIGFmdGVyIGV0aHRvb2wgLUwgICAgICAgMTYgKG9mIDI4KSAgICAg
ICA2NCAob2YgNjQpCiAgdmVjdG9ycyBwZXIgVkYsIHdpdGggMTI4IFZGcyAgICAgICAgIDUgICAg
ICAgICAgICAgICAgNQoKVkZzIHdlcmUgZW5hYmxlZCB3aXRoIDY0IGNoYW5uZWxzIG9uIHRoZSBQ
RiBmb3IgdjIsIGFuZCB3aXRoIHRoZSBkZWZhdWx0CjE2IGNoYW5uZWxzIHdpdGhvdXQgdGhlIHBh
dGNoLiBJIGRvbid0IGhhdmUgYSBoaWdoLWNvcmUgc3lzdGVtIHRvIHRlc3QKdGhlIG90aGVyIGNh
c2UuCgpXaGF0IGRvIHlvdSB0aGluayBvZiB0aGlzIGFwcHJvYWNoPyBJZiBpdCBsb29rcyBnb29k
IHRvIHlvdSwgSSdsbCBzZW5kCnYyIGFzIGEgc2VwYXJhdGUgdGhyZWFkLgoKVGhhbmtzLApEYW1p
ZW4K
