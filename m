Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.53.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795965421;
	b=PLOlQVdkRDr+cmIG2Qi4rNd9Z+FEmpPKQcrh3vaAw727bp3b2RNcILTaADWiH5SducpM
	 7KCfCeVD7qaOfDiJ9U3tW5Da6w2uICvhbq+c4SWkG9o+cF5+F51zf7T2rWpxmHZ7ohO9Z
	 nwBGQ39ucRSY2wsyUi9tI5TWpfqTN4xMmaYF7ke6RjPkv7QOsYdA+nbVOhOSlSv/Q0RNF
	 RmNwyTxPFvUZSYI/Pq2KBkQWJHUx2wO5Ywqirh7e8M8eScpU+RbJw5oPHvgqhS3Du7iSW
	 305i6uIGfH7xvjpGyUoRCqYsYzgCplcHfIynJflvtbL8X35xLwawGoyI0kOtA6psX9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795965421;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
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
	bh=4smFbKi8D6Sy1BUOERbPauqR430IsCjdKW6CfgftfTQ=;
	b=qi46ZLLlOzHBwCpwjKrCci9DSiSjs+/s2TNHlPrxwqKEKeCWimoUCTB2v0L7z4QAwHap
	 UvhuPjRUq/WK4yneIF3QTiHEiz6eyVfUixG96pb6GFBf2L5ED6EnlbimyDROBejQufa7V
	 inCj9PmzWmCC6c2Dbab9kVfKhGhunuy/XAln/S36dx8nv25G+YeVcTxFQpIAgjPUmbd1B
	 hfR9EZZi18qJgg6iaoXfkD6R0S3bNH3rZy+3n52E8OiAl7NfbU/O06GA9DUQDhEG+wvpo
	 +w5/BlgRmeRUFatiTFmWTKuwtbRWFa1TPK4VYKOOfSDbYbHMBH8HxJFQZ+lyWs94wyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=TJ0WtYOP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.53.77
Received: from WA0P291CU002.outbound.protection.outlook.com (mail-polandcentralazolkn19013077.outbound.protection.outlook.com [52.103.53.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BDCA606A33A;
	Sun, 29 Nov 2026 15:16:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BDCA606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=TJ0WtYOP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XSxO7jhc3vYBrdRaybQXxDis3UC4XtmbC6AEdefcFLSmKRWXVTEAQcfbKh7UNCU4Vq7noOjYRBk4AY3AP3iRWl1ifp5auY8fh1/NOXyALoB2TkbNDNNv32+vtjz2cThSCEmc03nY/j1wj2DxBrKmmFGm0wvBlMdyOwp2xpjM2f3pHG5hrWNvPJjwhZ1+4eNmmbX5McI0oMhIVqRaZOGVLnyw+BAbVMtDqn/vP6cOVYHki7qbZua2tcR6W/DDgXMVERB4wuEbPTiAFz1nHlY846Mj+QXIN/M3h1lZh/yfRNYQqUHm4a6CO7OgSR7XDUAiS3PMJJbmmdl7Etcnxa/8iQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4smFbKi8D6Sy1BUOERbPauqR430IsCjdKW6CfgftfTQ=;
 b=MB4rofO2i3oM4i3t8C7oxw+wZUpQSEtRYGIefL1E5ewYLtbaziBTXKlE1Vbce570URNf1cGJmdb2bAEiQ7i5u3nOQUTsnaQkioBj6UCaxSWmAu3jbO6SzcKSaRvssXBQopXXqAJzI8qlHu3zoOSWbOKJxFaERbruQZ9Gwy2IiWl8J+ebbshHH88zsI9vBIhrLUkspUsB7YD6gdbZ9uq17TO1h5r0OrBqnHYkz7zrjQwPP8lGS8/tGiEnrDEy615wXdvulHK6cU7Tu2zWfFLpkPY+suO7Piey0fuRpSMZgVm3+kLncfk2pwSFyEYXHG4vfjeNZywTRSuEaGVApJr9KQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4smFbKi8D6Sy1BUOERbPauqR430IsCjdKW6CfgftfTQ=;
 b=TJ0WtYOPO/5WCGyd3swmpi6gJqGSpPiZncE9yqS85PxK8YUojOjR5kL6uXdZIdmaYXSSosFAhc304A4ZLDhAkXTbU+jt0uRfrnSNSL0Avb+vyoBfgTsR/ruZjxmV/Nds7WrDo2yvBGk5RtVTo35ekSKLN4bMOx7ed5w4FTmrBJKbiKa5WuarEyU1j2eZkcZMyrQSpPMYPcXNaC0Cuhb3Y6Z9sMdr4T/5kelS9bpA62DncWEdh8gLyJjUkZVZaa5qQ5Ks487HfthRHEQzHgA9GmhbnBRzj1kt0p8cD/xbZClBOZl7/EH1lASbhU9z/WxPk0AkdJ8YEzV1EpBGaHDPbg==
Received: from WA2P291MB0187.POLP291.PROD.OUTLOOK.COM (2603:10a6:1d0:26::11)
 by WA1P291MB0274.POLP291.PROD.OUTLOOK.COM (2603:10a6:1d0:10::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 15:16:57 +0000
Received: from WA2P291MB0187.POLP291.PROD.OUTLOOK.COM
 ([fe80::996b:1617:ce96:404]) by WA2P291MB0187.POLP291.PROD.OUTLOOK.COM
 ([fe80::996b:1617:ce96:404%6]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 15:16:57 +0000
From: =?utf-8?B?SGFiaWwgRXJlbiBUw7xya2Vy?= <habilerenturker@hotmail.com>
To: "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>
CC: "arnd@arndb.de" <arnd@arndb.de>, "clemens@ladisch.de"
	<clemens@ladisch.de>, =?utf-8?B?SGFiaWwgRXJlbiBUw7xya2Vy?=
	<habilerenturker@hotmail.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>,
	"syzbot+fc3a448093c17a792368@syzkaller.appspotmail.com"
	<syzbot+fc3a448093c17a792368@syzkaller.appspotmail.com>
Subject: Re: [PATCH v3] char/hpet: Fix missing TASK_RUNNING before put_user()
 in hpet_read()
Thread-Topic: [PATCH v3] char/hpet: Fix missing TASK_RUNNING before put_user()
 in hpet_read()
Thread-Index: AQHdgBSsN7gTSJcFIk6IVodY0MdjeQ==
Date: Sun, 29 Nov 2026 15:16:57 +0000
Message-ID: <20261129151655.26418-1-habilerenturker@hotmail.com>
References: <2026112926-upstream-unmixable-c0af@gregkh>
In-Reply-To: <2026112926-upstream-unmixable-c0af@gregkh>
Accept-Language: tr-TR, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: WA2P291MB0187:EE_|WA1P291MB0274:EE_
x-ms-office365-filtering-correlation-id: 5494d419-35a9-4cfe-ea0c-08df4e2bcef5
x-microsoft-antispam:
 BCL:0;ARA:14566002|25010399006|51005399006|55001999006|24021099003|31061999003|38102599003|19110799012|8062599012|8060799015|15080799012|21061999006|1602099012|10035399007|40105399003|102099032|3412199025|4302099013|440099028|1710799026;
x-microsoft-antispam-message-info:
 =?utf-8?B?T09BSndaRlVPdW5EOVlPa1FCVTljeEsreXdhS2w0cjBoN3NQcDloOTY4OXVW?=
 =?utf-8?B?Q3RQVjhJSGVIM25jTTdjQzVINGhYNjJIdVBML0lwY0VVY3RBSnViRTdJMmJm?=
 =?utf-8?B?TGdPWnJGUnhheVU2UHFjekMxMXl4ZDhwSmRpWEJQR1lZWXg0NGNGazE0Mjcr?=
 =?utf-8?B?bDZIekp5OVZsVkZIeHFOaGtwOGJvSmh1cVYxVURxZmtDdUpIbkhyN3p2cURQ?=
 =?utf-8?B?SmtOTjJyUnQvdFEzWUIrY21qT3h4M3RUaDJ1N2hTZ2VST09jTmdVRW16WDAz?=
 =?utf-8?B?SFRvcjF3b3ZSV0wxMlA2eVFRNzRaL29mK2h5MS9jdy9Wb2Zib0NPcERpallj?=
 =?utf-8?B?SURyc25BUjFGVkpURGJzUXJqN0s3OFBLTmpKd2NyRmdHUVJLV1RQYnd2M2lw?=
 =?utf-8?B?QnUrckJuMmtVRkJXUTFnK1QwWkVmcGdlUVN3UHJQQzh3dWJrMVEycGtmN3JZ?=
 =?utf-8?B?YkNqR0VmYVVOQVZaM2p1emtxWWE3cVhXZjhQWVp1bEdQaFk5VVJ3WHZ0bVNQ?=
 =?utf-8?B?WVp3UzdNMW1EUDkwZVdZUFBMemtVcXBEenRMWDRPNzVtMXV4Ry8wZW9lOWxx?=
 =?utf-8?B?U2tEUEdHZ2dnRHNMdzRENUxVU3Vrak04VUhjNjhsa1ZuNCtNRm13aFNJekQy?=
 =?utf-8?B?STRlTjNOdGhZamp3ZzNBTGRUZTBpMDRYcjZxU2d0WktEK3FSWktaZ1NZaWFX?=
 =?utf-8?B?WEFYNkFpSnZnVUQwaFBDbjMxR0RwcFlLbVI3L3dDYTczVHJsbUQwa0pVRVJB?=
 =?utf-8?B?TkV0MXdQUThYbHVHMzdJZGl3bE1XaXlhbzFQU2V4cjAySGpBczN5cDY2LzUw?=
 =?utf-8?B?REtUWXpWOGNDVlVKM0lCVVhVQ3RreDRvZEZaanEreGZUb1Y5M1BwVVpqMUY3?=
 =?utf-8?B?K2NpN0ZEbmN5ekwzdlNHQllNemVlVEpBQlcyMURnM1hNSEF5SDBZQUJqdUZD?=
 =?utf-8?B?cjI3MDdTZWlFSXJIMWk3U2tScmxSeWJyTTJJbFF4ajNQS3EvVmtNTTB3RjBM?=
 =?utf-8?B?dTF1anF6dlppVWtJbHl0N3RIWXJQS1pzVVg5Vk5CaUdaSVA0SDBVcFhQN2Mz?=
 =?utf-8?B?L1RIbEtWUTFSeGxQd1RIcy9US1U5djF3MkRVMm9DMXNtOHdnYktaMW5qbTNn?=
 =?utf-8?B?OFpQVklIUkhnejhUY3h6d1gyZWlsRE40MDAxUEJIRWZJWUVGdmJPQ0dqcW04?=
 =?utf-8?B?bTEyOVUvVmdHYTBqbGp6UmdQV1hXMk1FYnMxTStuSlFPckh3L2lxRGtaM1Jv?=
 =?utf-8?B?b3E0TE9NOW5KSDZtOFZudTF2WG9pNzFvNENrS0dkcm94Q2Q1dERtc0pQUkxv?=
 =?utf-8?B?dTFUOEJJdGcxNmtNRzRFK0N2RkpxOERxL2RXMG1qeHV1M05TcjIxSlJLUGlh?=
 =?utf-8?B?d0JoT2NsWmtQaUZTR0Ezb2NtNHFkcnF3cDgzS2p6WXZKb0ZjSGhZamNSQXg5?=
 =?utf-8?B?NngyaGZMaURkRCsrQ3J3ZWJGQkJ0dVVQS2FNWGtOYzVXZEh0Vy9YcDVoaCtM?=
 =?utf-8?Q?cHwOD4=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?WlIvSzdvM0IvZ2daRk5ML1F1OVJUUitzQmxITWFTUS9MaVJETXhIR2hsNnNV?=
 =?utf-8?B?Y3cvTndhSVFncU9uVFBGaktwNmtVSWtoQ1FEbEpVZnlvR2dpK2RTdmwwU0Jv?=
 =?utf-8?B?SUsvWHVFMW5aZzlVYUwzanRMUFJHOFArdm1idWJzVFJCQ3pDeDFkcUxjcisv?=
 =?utf-8?B?SkdDeVNNc3FTKzBHVmZzZkxRVURLeGdUeTI2eFlYWEgvWnk3eGt2aWlacnVy?=
 =?utf-8?B?M2ZiZHJlam1jMEtYL2NvOU9GZjQwN00yc1k5SGtRS3ZqWHgrWlhmVm4rYmV4?=
 =?utf-8?B?S1MzTEc4VzR2TVIrVUtWNGl2TXVkVC9MVkZGTDFia0I4Zk5YSTBtQnBoa2Q3?=
 =?utf-8?B?dkNYcjYxcXM1S0tlQVhaYjBjRlRhZmVvV0pQV0lyeWY1WjNTNFdNYjN2Zjd4?=
 =?utf-8?B?b1pjRTE5OUpQRlpXemtRRDJIakdPQWV2YkdvU2YrbnJGSEpLUXpJZUY5dHEr?=
 =?utf-8?B?Ui9PSDQ3MWwxKzU2cVAvcGcwNHpPQkJZc3ViM2VvN3BRanZ6b0U0NFhqcXlV?=
 =?utf-8?B?WHJyaDZrck9ta1N1Rlpzd3RzSEpKZFU5YzExNHdlMmFWeTZXYTliMWEremFW?=
 =?utf-8?B?OW40a24rNlFXRTJHcTNsNnQ5VmU0Y0krRzB0TmxpU3BOZFhib3F0TDZ1WlJk?=
 =?utf-8?B?S2F4QXo0UkdPREQ4OVZNL0lGalZvNWptdzl3dm0xMy9zUTFBcENRWmxjdXJh?=
 =?utf-8?B?Uy84SmhhMHR6WFpONW12QTBqOXRZVW9VUEUvQ25JaCszeFAzT2IzdTRaa3Rk?=
 =?utf-8?B?dE94ZGFrTXE5QkliMlQ5Z3Z3SlFjSjk2bVhnTzNuUEV3RzQ1YnNoTmR6OGcv?=
 =?utf-8?B?RUp4UUdkYmpYTzNSbERndjA5TjZjVnBaTGFkZ1ZqbWRSNExpYjdNQWZobDdv?=
 =?utf-8?B?NWdDL3c1cFdNdXIvemlCb1RVdWFuNG1ybnR0NG15SEdMRFoxZjhIT0xyblls?=
 =?utf-8?B?ZVg1RjdsY1hMVHUrTnRISHhTN2paRW9DNlczZ3JCaUJZQjRXcWRUZzBES2lG?=
 =?utf-8?B?THVsM1B2cnI3MEFMOTlzMXFlbUdsWWt5aGQ4a0wxb3BsMEZqbEhidnUyM29Y?=
 =?utf-8?B?VFMwTnI3NmoxMW1mN0lzNTg1TlVNU1QwSVA3bkxKRHA5eGlWeEFrZ3lLSU0y?=
 =?utf-8?B?c3hBMDM5REhEYlpDTGtUZFFlZEo1T3BXT0Z1ZFV2YnlkTEhxVyt0VzRtRTgz?=
 =?utf-8?B?UG1RTlhKTFdaUGtrZmpyM0lNdmdYRVdUK1gzUk9TNFlzVlJPSW9FK2hvQ25L?=
 =?utf-8?B?ZTJuSGsxVDh6bVZwQWFGT0dvNHZYOHk0NHZBTTBscytlUEh2NnZIV2VHQU9F?=
 =?utf-8?B?ZjdEdjIxRW1jaG1wMFpSRlJETlNSblFHbHorZ2RjQkU1RzQvNVhFd1BZZDNx?=
 =?utf-8?B?enFGU3FnTXF2bDY0aCtEeldhK2x1Z3h1K0ZWdG1NdnhkRTlJOTZoWlRmeTNC?=
 =?utf-8?B?aDBzR2tmdGkvbUZ3MzErT3J6ZzZLYTdWSTNTMTcxSmNPWTFocytBOVpIUkdF?=
 =?utf-8?B?ajNJcnkyYUU5U2pUV1VoY2V5Z3V4Y2NmZVZ4QVEybi9DMHVrK3NxVUNNeHpS?=
 =?utf-8?B?Ujk2QzQrLzVqQ2J0NEV0d3FWUlUxeng2aElraGhZR2hSSkdoWlZTbGRwOUx1?=
 =?utf-8?B?SitIcFhKb2dKMllDb0RmZjdCeGZxVUdXU3FNR1p6SGJsY095UjRwcXpZTU5p?=
 =?utf-8?B?ajJyUmppVk5uaDJSTnNOM3VFT01EL29McVJDdzIyTFVNd1puMVJiNXlJZFdi?=
 =?utf-8?B?OEI2WkRuZXE1T3FkMjUrYjIwTW9MR2RQZkFJakxCODVLM3dQN0g1VEllZXly?=
 =?utf-8?B?QVl0ODE2STBUc0t6OUlxdkg3Y1dWK1M4Zk5vNHpYQ3FNSldwR252dWRITUVF?=
 =?utf-8?Q?OlReW43dybj9r?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <42F8304694EFF342822B637269A69909@POLP291.PROD.OUTLOOK.COM>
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
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-2112e.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: WA2P291MB0187.POLP291.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 5494d419-35a9-4cfe-ea0c-08df4e2bcef5
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Nov 2026 15:16:57.2134
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WA1P291MB0274

T24gU3VuLCBOb3YgMjksIDIwMjYgYXQgMDE6MjI6MDRQTSArMDEwMCwgR3JlZyBLcm9haC1IYXJ0
bWFuIHdyb3RlOgo+IE9uIFNhdCwgTm92IDI4LCAyMDI2IGF0IDEyOjEyOjU4UE0gKzAwMDAsIEhh
YmlsIEVyZW4gVMO8cmtlciB3cm90ZToKPj4gSGkgR3JlZywKPj4gCj4+IEp1c3QgYSBnZW50bGUg
cGluZyBvbiB0aGlzIHYzIHBhdGNoLgo+Cj4gSSBoYXZlIG5vIGNvbnRleHQgaGVyZSwgc29ycnku
Cj4KPiBBbmQgd2hhdCBpcyB3aXRoIGFsbCBvZiB0aGVzZSAiY29udGV4dC1sZXNzIiBlbWFpbHMg
dGhlc2UgZGF5cz8gIGRpZAo+IHNvbWUgZW1haWwgY2xpZW50IGdldCB1cGdyYWRlZCB0byBuZXZl
ciBxdW90ZSBhbnl0aGluZyBhdCBhbGw/ICBPciBhcmUKPiBwZW9wbGUgdXNpbmcgTExNcyB0byBz
ZW5kIGVtYWlscz8gIFdoYXQgdG9vbCBkaWQgeW91IHVzZSB0byBzZW5kIHRoaXM/CgpIaSBHcmVn
LAoKU29ycnkgZm9yIHRoZSBsYWNrIG9mIGNvbnRleHQuIEkgZm9yZ290IHRvIGFkZCBpdCBhbmQg
dXNlZCBnaXQgc2VuZC1lbWFpbC4KSSB3aWxsIGJlIG1vcmUgY2FyZWZ1bCBuZXh0IHRpbWUuCgpI
ZXJlIGlzIHRoZSB2MyBwYXRjaCBmb3IgdGhlIGNvbnRleHQ6Cgo+IE9uIEZyaSwgTm92IDIwLCAy
MDI2IGF0IDA5OjMyOjA0QU0gKzAwMDAsIEhhYmlsIEVyZW4gVMO8cmtlciB3cm90ZToKPj4gaHBl
dF9yZWFkKCkgc2V0cyB0aGUgY3VycmVudCB0YXNrIHN0YXRlIHRvIFRBU0tfSU5URVJSVVBUSUJM
RSB3aXRoaW4KPj4gdGhlIHJlYWQgbG9vcC4gSG93ZXZlciwgd2hlbiBkYXRhIGJlY29tZXMgYXZh
aWxhYmxlLCBpdCBleGl0cyB0aGUgbG9vcAo+PiB3aXRob3V0IHJlc3RvcmluZyB0aGUgVEFTS19S
VU5OSU5HIHN0YXRlLiBUaGUgc3Vic2VxdWVudCBwdXRfdXNlcigpCj4+IG9wZXJhdGlvbiBtYXkg
Z28gdG8gc2xlZXAgZHVlIHRvIGEgcGFnZSBmYXVsdCwgd2hpY2ggdHJpZ2dlcnM6Cj4+IAo+PiAg
ICAgICAgIGRvIG5vdCBjYWxsIGJsb2NraW5nIG9wcyB3aGVuICFUQVNLX1JVTk5JTkc7IHN0YXRl
PTEgc2V0IGF0Cj4+ICAgICAgICAgWzxmZmZmZmZmZjg1YjZkMWViPl0gaHBldF9yZWFkKzB4MjFi
LzB4NmEwIGRyaXZlcnMvY2hhci9ocGV0LmM6Mjg1Cj4+IAo+PiAgICAgICAgIFdBUk5JTkc6IGtl
cm5lbC9zY2hlZC9jb3JlLmM6OTE4NyBhdCBfX21pZ2h0X3NsZWVwKzB4OTQvMHhjMAo+PiAgICAg
ICAgIGtlcm5lbC9zY2hlZC9jb3JlLmM6OTE4NywgQ1BVIzA6IHN5ei4wLjg3My85MTI2Cj4+IAo+
PiAgICAgICAgIENhbGwgVHJhY2U6Cj4+ICAgICAgICAgX19taWdodF9mYXVsdCsweDhiLzB4MTQw
IG1tL21lbW9yeS5jOjc0ODAKPj4gICAgICAgICBocGV0X3JlYWQrMHg1NmYvMHg2YTAgZHJpdmVy
cy9jaGFyL2hwZXQuYzozMDkKPj4gICAgICAgICBkb19sb29wX3JlYWR2X3dyaXRldiBmcy9yZWFk
X3dyaXRlLmM6ODQ4IFtpbmxpbmVdCj4+ICAgICAgICAgZG9fbG9vcF9yZWFkdl93cml0ZXYgZnMv
cmVhZF93cml0ZS5jOjgzNiBbaW5saW5lXQo+PiAgICAgICAgIHZmc19yZWFkdisweDVkOC8weDhk
MCBmcy9yZWFkX3dyaXRlLmM6MTAyMQo+PiAgICAgICAgIGRvX3ByZWFkdisweDFhYy8weDI3MCBm
cy9yZWFkX3dyaXRlLmM6MTEzMwo+PiAgICAgICAgIGRvX3N5c2NhbGxfeDY0IGFyY2gveDg2L2Vu
dHJ5L3N5c2NhbGxfNjQuYzo2MSBbaW5saW5lXQo+PiAgICAgICAgIGRvX3N5c2NhbGxfNjQrMHgx
MjMvMHg3OTAgYXJjaC94ODYvZW50cnkvc3lzY2FsbF82NC5jOjg0Cj4+ICAgICAgICAgZW50cnlf
U1lTQ0FMTF82NF9hZnRlcl9od2ZyYW1lKzB4NzcvMHg3Zgo+PiAKPj4gUmVzdG9yZSBUQVNLX1JV
Tk5JTkcgYmVmb3JlIGJyZWFraW5nIG91dCBvZiB0aGUgbG9vcC4KPj4gCj4+IFRoZSB3YXJuaW5n
IHdhcyBhZGRlZCB3aXRoIGNvbW1pdCA4ZWIyM2I5ZjM1YWEKPj4gKCJzY2hlZDogRGVidWcgbmVz
dGVkIHNsZWVwcyIpLgo+PiAKPj4gVGhlIG1pc3Npbmcgc3RhdGUgcmVzZXQgd2FzIHByZXNlbnQg
c2luY2UgdGhlIGluaXRpYWwgR2l0IGltcG9ydCwKPj4gY29tbWl0IDFkYTE3N2U0YzNmNCAoIkxp
bnV4LTIuNi4xMi1yYzIiKS4KPj4gCj4+IFJlcG9ydGVkLWJ5OiBzeXpib3QrZmMzYTQ0ODA5M2Mx
N2E3OTIzNjhAc3l6a2FsbGVyLmFwcHNwb3RtYWlsLmNvbQo+PiBDbG9zZXM6IGh0dHBzOi8vc3l6
a2FsbGVyLmFwcHNwb3QuY29tL2J1Zz9leHRpZD1mYzNhNDQ4MDkzYzE3YTc5MjM2OAo+PiBDYzog
c3RhYmxlQHZnZXIua2VybmVsLm9yZwo+PiBTaWduZWQtb2ZmLWJ5OiBIYWJpbCBFcmVuIFTDvHJr
ZXIgPGhhYmlsZXJlbnR1cmtlckBob3RtYWlsLmNvbT4KPj4gLS0tCj4+IENoYW5nZXMgaW4gdjI6
Cj4+IC0gVXNlIHNldF9jdXJyZW50X3N0YXRlKCkgaW5zdGVhZCBvZiBfX3NldF9jdXJyZW50X3N0
YXRlKCksCj4+ICAgYXMgc3VnZ2VzdGVkIGJ5IEdyZWcgS3JvYWgtSGFydG1hbi4KPj4gQ2hhbmdl
cyBpbiB2MzoKPj4gLSBBZGQgQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcgc2luY2UgdGhlIGlz
c3VlIHdhcyBwcmVzZW50Cj4+ICAgc2luY2UgdGhlIGluaXRpYWwgR2l0IGltcG9ydCwgY29tbWl0
IDFkYTE3N2U0YzNmNAo+PiAgICgiTGludXgtMi42LjEyLXJjMiIpLgo+PiAKPj4gIGRyaXZlcnMv
Y2hhci9ocGV0LmMgfCAxICsKPj4gIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKQo+PiAK
Pj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvY2hhci9ocGV0LmMgYi9kcml2ZXJzL2NoYXIvaHBldC5j
Cj4+IGluZGV4IDI4NWM2MDM3NDE3YS4uOTQ2YTM4MDZmNjY0IDEwMDY0NAo+PiAtLS0gYS9kcml2
ZXJzL2NoYXIvaHBldC5jCj4+ICsrKyBiL2RyaXZlcnMvY2hhci9ocGV0LmMKPj4gQEAgLTI5MCw2
ICsyOTAsNyBAQCBocGV0X3JlYWQoc3RydWN0IGZpbGUgKmZpbGUsIGNoYXIgX191c2VyICpidWYs
IHNpemVfdCBjb3VudCwgbG9mZl90ICogcHBvcykKPj4JCXNwaW5fdW5sb2NrX2lycSgmaHBldF9s
b2NrKTsKPj4gIAo+PgkJaWYgKGRhdGEpIHsKPj4gKwkJCXNldF9jdXJyZW50X3N0YXRlKFRBU0tf
UlVOTklORyk7Cj4+CQkJYnJlYWs7Cj4+CQl9IGVsc2UgaWYgKGZpbGUtPmZfZmxhZ3MgJiBPX05P
TkJMT0NLKSB7Cj4+CQkJcmV0dmFsID0gLUVBR0FJTjsKPj4gLS0gCj4+IDIuNDcuMwoKUmVnYXJk
cywKVMO8cmtlcgo=
