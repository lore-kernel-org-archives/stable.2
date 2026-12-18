Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797627495;
	b=2/Kva5zmL5vSjI0LaR47PAtU6xqe7YnsnrBqrI3LahZieZPDE6EK+ZPViPBkkhFz0Mfj
	 bOAb2uyL4s/6TBi0EkY9F/PyxvoW8xHNPgO7SWN1O7LnltwC8U6oYJYHLxSnbgMwFlGiS
	 ijNgwrAhAdYqPqmYGGWUgY0NiZAhuiI+GhCIGuPmxlTKUvuE1Z9mflwoCSOLaWjpNV3Ka
	 YqJEXRqebI3pm2zVpPhZhVqEDeOYge+5cl72csz411ap2ZpufXUsyADu2IPKtGcQTVQiU
	 UVAkW41dthQaVxa9XlNuGOeM1O2iH+Un74IK9eJ64uDNPLh5PR94YxrvVkTwzoQo+1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627495;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=olyfcez2B7L2j69zKFU96VV87w3CyvZ+07z5zNBNLTI=;
	b=1zoQ7nCabj0w0MglNREzoRL2sx58hMmtba67EmKtUZNomTg2A4OPRUWHeY0HL+DSNQek
	 EOnzkjb9dVPKz+I/xC0Haxh+vJSTXE2Nsv5iZ259Eteot8hTCk6XQylRCnyT40KGT8gwu
	 tB9AYWDtqF0szKymQ3Ys4+4TTV5iwWE4VfC2B80pjde2TZA0nlSzY72VL9R8A9o0S9hz7
	 wiMWBqZq8DUpKJlILNSoSDDzzVTIGnwJGAxUfjn7O0HpVtfPkmz58hkpPr4ncGWQF18ME
	 e7b5hZUZpAJ2seBOyw9FyUtvZFWMSyAMFxGB3MA9PZ76nJDKe4fx5eqp6CN5XE3tcGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b="gGTW/CI1";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.0
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazolkn19010000.outbound.protection.outlook.com [52.103.33.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED628606A32E;
	Fri, 18 Dec 2026 20:58:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED628606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=gGTW/CI1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cvcpx8nWIMRvpRbLpaXH9zruf8MdZtL1rN36OsZVJXYNjrJh2lbrApSkvBbiGaJpAknkSHpIDVv+TGU7fg/cQ21aU7Lr7I3ur2tAIn/WnXBFIWOFdcrhtPHJ3wT+rQxgdR3/wgBzMY48JGm+mWr1hvXeRf3paGnIJ+6dT8cXkbaHgmWEB5bDxPjFF6sStea/1JQAZyS9rovZO43XoKtqDYMkKEzjZWvVpwp2ujEirOBSu4J95nhEobfIrIAegyEFTPlqgFkOChIxSk+7yr/3fgK7ua6fpQoPAMuG4veRlzpsAZUbEB4q3TFx7FGTM8McBBJek11ty9liLsD8E3vGUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=olyfcez2B7L2j69zKFU96VV87w3CyvZ+07z5zNBNLTI=;
 b=TgaATHQLYgGDXgkqXFFKfDNeLlmMK+yo5zAyMiOFfjklDp0R/Z3QpPNS3RdaQgXkUWUnXsZ8fj75673rfWpgSlBcz7GABZymsuub64gO8P6MO39Me1RVUB/kjFmjB4b8a2XbSRM0vuKAAxuZTnMuIMRjr8h2ctdw4Lgb14ZZdvcpGRXDs8KIrAIJ8VJK5jgHjMpY1CJvLsud09e8pRpPZRCjTvhthVA+p/nr0DvWjPCCpq7JIeh9EYE8WpERA1SFr0iN+h5ucE+Y2Pd2jHhQN1u5cz2bwgsrT0kARQUUySi4N13/oU0XIwHKfwk5bSnuYXwUUd7Aj5xT4AFF6llmMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=olyfcez2B7L2j69zKFU96VV87w3CyvZ+07z5zNBNLTI=;
 b=gGTW/CI1EdPJxRb6FywcIsjTyAXUlLRvP/sTWkyUG1ayUSDXydymMW/bquoA1K7n4nHLzJ3DQ7+IpDTk1xft4R/PM/JnuJnVWpAsOLeoUAQI/0JwA5kEmauvv2GU6ZvvW8aPF9YHPPghoxzrHSRO56GLZjj/nW6itnEyeR7wcQLoWJ0f1ZXg/ddeeNZQl1LgNW9D0b5XUoWBUjWMa4FFkemo0BsRFG8VwuFtT3u1F0bQ6X/CefbirQtnJCS6i9sIpI58o9se3OQk6oYhWgHYyW2C3HH3UbIToHjaqFge0F6lyzj7+UiFxq5cTZUXrzNptNzGrz2GSaUfkJG5EmPneA==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by WA4P194MB334412.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec
 2026 20:58:12 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 20:58:12 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: Kuniyuki Iwashima <kuniyu@google.com>
CC: Willem de Bruijn <willemb@google.com>, Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>, "David S. Miller"
	<davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: Re: [PATCH v1 net] tcp: Don't queue skb to listener's backlog.
Thread-Topic: [PATCH v1 net] tcp: Don't queue skb to listener's backlog.
Thread-Index: AQHdjzJ+MUQb7Tg880W3oHjB3DqKKQ==
Date: Fri, 18 Dec 2026 20:58:12 +0000
Message-ID:
 <DU4P194MB2971FECFCAA4652EE214E5BEA75C2@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References: <20261205112906.1410872-1-kuniyu@google.com>
In-Reply-To: <20261205112906.1410872-1-kuniyu@google.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|WA4P194MB334412:EE_
x-ms-publictraffictype: Email
client-request-id: 2e080fcc-d5c6-4abe-ac80-c97f9b769300
request-id: cfb55ec3-058b-4675-1d56-08df5d49a0f3
x-ms-office365-filtering-correlation-id: cfb55ec3-058b-4675-1d56-08df5d49a0f3
x-microsoft-antispam:
 BCL:0;ARA:14566002|2604032031799003|24021099003|19110799012|8060799015|31061999003|8062599012|51005399006|38102599003|25010399006|15080799012|55001999006|37011999003|24121999003|25031999004|22091999003|40105399003|102099032|440099028|3412199025;
x-microsoft-antispam-message-info:
 =?utf-8?B?KzNEK3YrblBHci9raW5uZE1SRFdjbWhyYTZZTCtGTXNVZzVkam9kcHYzM09B?=
 =?utf-8?B?NkNHUnVKODlXNnp1VU50a05peHV5UmxQUk5jUjd6U0hQOWJaNnFRUmQxLzlm?=
 =?utf-8?B?NEhTN2I3MGhUZlZNWGtlVWk3L2Q1cnFwamhtZUZvL3BwQVZURGpuVHlYMDVW?=
 =?utf-8?B?TXdrSGFXTjdtZTZ5QWZRWlRHbFVJdnlrNUxRVlJxOGRkZ05QeGVWdTVKSkth?=
 =?utf-8?B?VWdTTnhUQUxOaUdXYysvWTQ5QWJWRWRXVkNGeGFCTStzQXN3cUtQdWhUdkFp?=
 =?utf-8?B?VGhoQmVaNkhsMys3QTNrTW5pckpvM3Nsa3RMWkVDS2VnRmdCWDlJMVVET1pz?=
 =?utf-8?B?dzBmc3BGOFp4QjNmQnFFdUpkVkFJTndOYkptSFpyV3o2NWdoV0ZtYVREYVNt?=
 =?utf-8?B?OEV5dzRXckNYaXkvSVZ1VnlmQXAwZitqc2t4QldiMCt2bk4vSHdtakxaeXVV?=
 =?utf-8?B?VkdqdVIvZ3lPSWlTYUM4TkdvcFZMb3NoZUFxNVZPNTlnVVpPRWE1ZThXUUNs?=
 =?utf-8?B?aXpIa1Z3L3BzaDRaaW5Hb1NpTjhreWp3SVVocEUzdXdYdWxUVFk1SHByS0pD?=
 =?utf-8?B?RVd4dkZkNlhVVlE3SXY1Ynh3VlRWMnBmUXdSbWFNNUp5MnF3L1ZpZUViMFFC?=
 =?utf-8?B?MXpiRHo5SFpqVWFMb1FjenZtNXIzQk9rQTB0dE83emFvWlU3SlFLYjFmU2lV?=
 =?utf-8?B?Q2ZUby9NNERSWktmMHNicC9KYUdza0tEa2FDL0w0dk1OVUlWN1ZqeXFqSUNW?=
 =?utf-8?B?RlpJeTBubnIvNU8vNkoramhVand2WWp6OGNqbDR0TnJGZTZUTkxiZ2VpRmhC?=
 =?utf-8?B?ZzhyUlB6MzFBMng5RFUwclg1VE4rSCtrb2pxR0xOWE41VDFIWEdQTHF2WGlU?=
 =?utf-8?B?QjJYc0lXV2FGYzNKMEk4TjlvenUzRGJ0NTA0RUlYS0pRVnEvTkt6VDUreWIx?=
 =?utf-8?B?dzlabjl1RTE5T0x4YStITFYwMnlnM01vS2xWeTI3OHZjbS9waEpHTVZuN2Vi?=
 =?utf-8?B?N1hxOVdQWjlRR05TQ2YxdzBWRzBrblVSVkF2aUJ4SmhIZjBsRTlZYWNEUndL?=
 =?utf-8?B?NjNBNDN4VkpCd0YrdU9nMVNuQTIxTTNFSURldWdaUGN0MDV6c2ptSnk2N3dp?=
 =?utf-8?B?MkJveVFLcUpMUWJBY01OZGV3NFBHaWNmL2p1aVRlZy9qeXZSdWRnY2tCRTBj?=
 =?utf-8?B?aFZnMlJGVkNqVjR4SUV4M0lJbk9UMjhkRGsrZ2h2ZWVCbWtsUFRRMTZFOUJB?=
 =?utf-8?B?aUtrN1hoOW1sZzQxY0xiZGZxOXYrUTBUN3VCcll4b0xqRU50NVZkTEhFc3Vz?=
 =?utf-8?B?OURtZmZlL1JiWW1TYW5Id2ZBcGJDakVIQkRXRENheXFaR0V4ODZFYWV5VnNV?=
 =?utf-8?B?elEwRW5VM2JFZnJUR2ZTc0FibjlMVStaa3ZMV3p6c0FKNW9LbEkvUHp6a2ti?=
 =?utf-8?B?OWZOZ1d1bVd5eFFkSWdIakNkN0l1cTVKT2granZSaWVtTTRqU1lwQndHNDM5?=
 =?utf-8?B?SjBCc21GRmR0Q29Dekx1V2J0WllqdEQ1cktadFhnYjNJcU9TRFJ1MHN3T2dl?=
 =?utf-8?Q?uXGpZQ8q9hutfdFAamJY5+rEE=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?WUw0SjhFQ2JRU1BEWWtNT1VDekhOVXVuL1ozNEFNb3JXMkVMZVFrT1pTQ2xY?=
 =?utf-8?B?amVEbVhLUC9nQ2srVzR0WmpxbTJHTjVxQllZaTU0aXVBK3UrNlpQbUNEdEk3?=
 =?utf-8?B?bWM1NmZRQXEwNE9ZaHR1MC9LaWxZblR2K3p5ZEdOajZocnJ2RU1LaW0zbCtj?=
 =?utf-8?B?TjdYdEFrREpKTUVFcWwrU0lTOTlGWDBxOXRXRm1vcUIwVmdzRHc5MkFhVHhX?=
 =?utf-8?B?TFhOYnNhNWZQMlYxV2pEL3U2R3kvY1BUOG9mSXlBOGJFY054LzFQaHppMEFT?=
 =?utf-8?B?VG5XakxTdkEzVFhrSVNmakhsNGVrclRuYTU4R0NSVkZUaEowRTJ2YVgzTU1Q?=
 =?utf-8?B?YWE0R29sL2xqaDlqeHBaTk9TRFFMQkJHUlB4M3JqTCtrSGxLV01ydm42cXdD?=
 =?utf-8?B?RVlIVWpiSUVaZ3M5bnlXR0JGMVdxWCtUOElrVUM4cjVMc3pYemdXV0lCZmdR?=
 =?utf-8?B?VWVEUG5pT2RncXplUXRTNTd0RUlDdzQ5ZHNUUXloTUsxSGRPWFdYd2g4djA4?=
 =?utf-8?B?MFZRL1hNbVI3WUdYVnpBeE9qai9tREJ3QnUvMHR2VHRUeHNxNndTcFNyNGNG?=
 =?utf-8?B?Mk82bDdlWWxDcmZiRFhCMlN5OW4wV0FiQ0xpelRIWG9VK09SK0JNRCtjNTRs?=
 =?utf-8?B?QndWS3BwclErNCtPc21CdzRJdGlSQWt1QlJjemJSWGtwdEJzWVAzQVhKMExl?=
 =?utf-8?B?N295SlVjdTRmV0tpWngraENoK2tRdElTSFgwTWxnRWNnY1lGQ0pScU9xUytj?=
 =?utf-8?B?Y3JBRW5nbjNOZ2xvRnNXYktjZTdWTk9UdTFZWUY0ejFFZUdDb2FoWC92eVRy?=
 =?utf-8?B?d2hrOXRmV0xXM2t6bTVTaVBCbHJ1QzZ2Y2MzTDJKbGZ4Sk5rQXBsSWtFU2tF?=
 =?utf-8?B?NTZWc3ZxM0VnTDUrREZBcWxQcFZqMmViaTFHbFZxdEVYQklIMVhOTHNkRFE1?=
 =?utf-8?B?NzlkVExJeFRFem5yaFZRc285cTB4VStCck1xYkQvaGZFM2NRc1ZBZnV1UEhM?=
 =?utf-8?B?T0ZSMStBemg3aXVFeDBJaGdIOFY2MWtUYTdCT2s3UG8yaXV2UHlFbVBQN09v?=
 =?utf-8?B?dHdFRzZpcURPZGp4MUZOMlFYWlp4cTNPTERjZXQ3ZDlWOTQ0VVZQanlYaGxC?=
 =?utf-8?B?QzQyZUdyNTVLRVBmbjBCaGRFdnpieHBHRzNPLzczc0srOG5nTmFKazNOMWhV?=
 =?utf-8?B?ZUk1dFR6ejBVS1VocWRwUUlBekMzd1RFVXBkNEVRRlhPQ215U0J1cWhsSHcr?=
 =?utf-8?B?NW9TRTJNTnhzOUVvQUZGb3lCRXNMci9ZY2JJcW56SHRzaENaLzNOMUh6b0Zm?=
 =?utf-8?B?ZEFENlltSGZ2L0xXZHJaK2tmQWFWZXZibDZFRlVXbElUUDNQSWRsL2g0YWV6?=
 =?utf-8?B?M2pOK3h2Uk85aDNMSWFzTzZMZW9rRVZJaFlRN1VmU2loekF2aEVXaGlaeGpx?=
 =?utf-8?B?OXptV2hGOWxUd2F6ak5Na293WWNLaDBpRnFDaTdyc0dCUTZOZEZCUTh2RmVB?=
 =?utf-8?B?VGJOOHZ6VitjTDFldUZzWDZjMkRIaStZL1RwWVZzOFRGL3NYaUQzVmptL1Rl?=
 =?utf-8?B?TnV3d3NZejdwRjR6VkMrRWRLSzVmdk1LblJKVURzekxnRENCbVplMWRaaEdJ?=
 =?utf-8?B?T2VyZERkUWhCR1BWeXdWREJWMlorM003Yzh1WENkNFJwL3Zva0liRXBoUU5m?=
 =?utf-8?B?bnVOU3MvWjl6SmJrVDNWc3ZWaThOVi9nbWdEV2ZvVVpEZGpEZW1EcmpxTjBz?=
 =?utf-8?B?bS9mYUhxVW1scGVNTjdOeGVINmZMWWQ5N0FJbnFkY1g0N0Q1VUlMaU5GZm5v?=
 =?utf-8?B?M3N2dC9Za1BrMnpmb0tZYXgwVWI0cUZHeFQ4MytlSTRGQjlGWkpQRG9LaXhI?=
 =?utf-8?Q?5oHqJ3kv+56c6?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <D190A5850E4C9E4CA4FAB39E430B7F6E@EURP194.PROD.OUTLOOK.COM>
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
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: cfb55ec3-058b-4675-1d56-08df5d49a0f3
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 20:58:12.3659
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WA4P194MB334412

SGksDQoNCkNvcnJlY3Rpb24gdG8gdGhlIEhBUHJveHkgcGFyYWdyYXBoIGluIG15IHByZXZpb3Vz
IG1haWwuIEhBUHJveHkgY2FuDQpoaXQgdGhpcy4gV2l0aCBhIEx1YSB0YXNrIGxvb3BpbmcgUHJv
eHk6cGF1c2UoKS9Qcm94eTpyZXN1bWUoKSBvbiBhDQpmcm9udGVuZCwgVWJ1bnR1J3MgaGFwcm94
eSAzLjIuMjUgcGFuaWNrZWQgYSA3LjAuMC00OCBob3N0IGFib3V0IDEwIHMNCmFmdGVyIG9yZGlu
YXJ5IGNvbm5lY3Rpb25zIGZyb20gYSBzZWNvbmQgbWFjaGluZSBzdGFydGVkOg0KDQogIENQVTog
MyBVSUQ6IDAgUElEOiAyOTQyIENvbW06IGhhcHJveHkgLi4uIDcuMC4wLTQ4LWdlbmVyaWMNCiAg
UklQOiAwMDEwOnRjcF92NF9jb25uX3JlcXVlc3QrMHhkLzB4OTAgICBDUjI6IDAwMDAwMDAwMDAw
MDAwOGYNCiAgX19yZWxlYXNlX3NvY2sgPC0gcmVsZWFzZV9zb2NrIDwtIGluZXRfbGlzdGVuIDwt
IF9fc3lzX2xpc3Rlbg0KICBLZXJuZWwgcGFuaWMgLSBub3Qgc3luY2luZzogRmF0YWwgZXhjZXB0
aW9uIGluIGludGVycnVwdA0KDQpJIG1lYXN1cmVkIHRoZSB0aW1lIGZyb20gY29ubmVjdChBRl9V
TlNQRUMpIHJldHVybmluZyB0byBsaXN0ZW4oKQ0KZW50ZXJpbmcsIHdpdGggYnBmdHJhY2U6IEx1
YSBsb29wIDItOCB1cywgU0lHVFRPVS9TSUdUVElOIDE2LTMyIHVzLA0Kb25lLWxpbmUgQ0xJICJk
aXNhYmxlOyBlbmFibGUgZnJvbnRlbmQiIDE2LTMyIHVzLCBzZXBhcmF0ZSBDTEkNCmNvbW1hbmRz
IDY0LTEyOCB1cy4gVGhlIH4xTSBDTEkgY3ljbGVzIEkgcmVwb3J0ZWQgZGlkIG5vdCBmYXVsdC4g
VGhlDQptaWxsaXNlY29uZC1zY2FsZSBnYXAgSSBnYXZlIHdhcyBzdHJhY2Ugb3ZlcmhlYWQuDQoN
ClRoZSByZW1vdGUgc2lkZSBvbmx5IHN1cHBsaWVzIGNvbm5lY3Rpb25zOyBpdCBjYW5ub3QgbWFr
ZSBIQVByb3h5DQpwYXVzZS4gU28gdGhpcyBpcyBub3QgYSByZW1vdGUtYW55b25lIHRyaWdnZXIs
IGJ1dCB1c2Vyc3BhY2UgdGhhdA0KcGF1c2VzIGxpc3RlbmVycyBvZnRlbiBjYW4gcGFuaWMgYSBo
b3N0IGZyb20gbm9ybWFsIHRyYWZmaWMuIE1hc3Rlci0NCndvcmtlciBtb2RlIGFuZCAteCByZWxv
YWRzIHVzZSB0aGUgc2FtZSBwYXRoLg0KDQpSZWdhcmRzLA0KSmFtZXMNCg==
