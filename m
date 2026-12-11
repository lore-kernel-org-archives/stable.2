Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797022083;
	b=vsDyLRdwACx1KuEf56oLwATfto2YXNjK41/GGTuNu1Gf9cCnOPh5dZR9inINcvRolyG8
	 vVOSZaKWMUrn89ClNFc1EXGdVxYNWPhtV2Qt9NGJZD9TBWPfDyCo50BULm514o52k7bcu
	 dY7CsQW/Sg2iO9luKQXgh/0Ap9lX1SFO4iHJ8sBUCdn/KxrN77UJXXJ5sBtcHs0o2hoQn
	 3v/XsR6re7D16vbpgv4iMnbAK5hRGDFM7uqr7J6Tazdk+RSAcBREQPGQU7WXIvpuMie3M
	 n1bv66bs03/kEwYtKcY30Bf3ss87zQnuSZq0RRrzMMvjK+So0b+3xI6F7ow5AV2lK9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022083;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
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
	bh=JGPRwRe6l4t9M8KilpZ9A0nU9TEk2/VD1HHzLsGVAGc=;
	b=DLTeCGWtI7LpZJYzbTZeBXOp+Fkv7Xrq4i+h6h+/pomTWA9YRzqpP1GxtkTuxIXiFZ9X
	 AUKv4rxYyx5t6cqKbki0NpCdFSt9eCUQWUrPH5addBgsCOOdfUDJ9m1KQvwgYqCO6siJp
	 FJOAXKEPmOOcI5jUoaOTwYgdvmycGjLXHxBZ960WYzqmbCvXGjEoM7FK4Q6tsBbSTbvjg
	 ppT0ub1+2/JNRs8q9jd/gnkPJU6L4WB1/eFXFuxu3cupvUWiyoviqyPQPZHD+RHJWsigi
	 3qf3kQm/jrfpC0rLg7DW7/1/M06zjfL+MePzis3aEpKRibxXBOqLkZv879twT8fEvgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ZNoRcUuy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.65
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011065.outbound.protection.outlook.com [40.107.208.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C798606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 20:48:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C798606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ZNoRcUuy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zOlNkihDR21KWuh8s9iS7u0pCJlnMC8FM/JziqBp0MBn9FqM3vnLx2vY/h3a565959drcFY/Gp7qG5lAVzTTPRffEtlD0qmjj03g+vY3nUhWx9qZeIMRN6Y+7t06TgXr9+ISyF0Mp1RoSD4kznShvM+Og7oM48B0NYUCBkSvhmaLIrZ1WIT/ZPFwQuII1CI06eOXaitLMJJu1Dcl58LTNGy2yY+r9j8TD8KX6LGYqsohWmDjFDWy6/+y3GIAqbv0zXBZUiRHQiIaHmQJU5zIsbCKbdHx/76wYAhOjMm+RztQZC6W/NTy3UtEAmUNaPLinQjEebS0oQ3xIsibW4obcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JGPRwRe6l4t9M8KilpZ9A0nU9TEk2/VD1HHzLsGVAGc=;
 b=RVt6eDzbGlts+Awf4+LqfcItgusizi6EGOBxo/HAWU0AjXopFgi3LB5G1Id1Q5N1PHvD7TLsdPfw/hlOYlltxWtTQlfJkFq01sVknIAV6aj8xv9QA+E/66VULYGwVkt9rBCVeXRqIPhqDq3FOQncoTKx9BXJTTdxf9r8Py0ZTfhM6h4vKvU/pZjlzVZp0PNhatwAUPXR8CynmSijrqbiAYtx0Wk8kJj1Sl/y60Kek6XSQeQLjh67eZp6GkemrtH3iX4YOHi53l9mHVN5Ajm7Smf02m1H2lV3JMJsWqM/TX/+0oxvVF4uC6vMQqYfcwD0rgELYv0ZmRQm3NjVzDR93Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JGPRwRe6l4t9M8KilpZ9A0nU9TEk2/VD1HHzLsGVAGc=;
 b=ZNoRcUuyCnnlbQZuhJAi49WuE8wkQKOXPjOYhMaSpfGjkM9oQim7XW2w5pbsKHz1gwmtSkfaoGeylI/sjg5l4ZyAkXgm+G+8l5C1Xfh5ntNp6mkKloHpNgHeoNCABc+neNfAB3O7iRAXxENxi0ce6O6rp/6qa59fY3bT9euNYv4=
Received: from MN0PR12MB6223.namprd12.prod.outlook.com (2603:10b6:208:3c1::12)
 by IA4PR12MB9761.namprd12.prod.outlook.com (2603:10b6:208:550::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 20:47:59 +0000
Received: from MN0PR12MB6223.namprd12.prod.outlook.com
 ([fe80::41aa:7cea:4d15:17a2]) by MN0PR12MB6223.namprd12.prod.outlook.com
 ([fe80::41aa:7cea:4d15:17a2%6]) with mapi id 15.21.0688.009; Fri, 11 Dec 2026
 20:47:59 +0000
From: "Smith, James" <James.Smith2@amd.com>
To: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
CC: "Kuehling, Felix" <Felix.Kuehling@amd.com>, "Deucher, Alexander"
	<Alexander.Deucher@amd.com>, "Koenig, Christian" <Christian.Koenig@amd.com>,
	"airlied@gmail.com" <airlied@gmail.com>, "simona@ffwll.ch" <simona@ffwll.ch>,
	"Yat Sin, David" <David.YatSin@amd.com>, "Bhardwaj, Rajneesh"
	<Rajneesh.Bhardwaj@amd.com>, "Kasiviswanathan, Harish"
	<Harish.Kasiviswanathan@amd.com>, "Francis, David" <David.Francis@amd.com>,
	"dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>, "Smith,
 James" <James.Smith2@amd.com>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: [PATCH] drm/amdkfd: preserve doorbell control bits on MQD restore
Thread-Topic: [PATCH] drm/amdkfd: preserve doorbell control bits on MQD
 restore
Thread-Index: AQHdiaujxUcUh5s47E+ib9LAvk2IRw==
Date: Fri, 11 Dec 2026 20:47:58 +0000
Message-ID:
 <MN0PR12MB62230AB6A88DC2474869F265DA532@MN0PR12MB6223.namprd12.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-11T20:47:58.596Z;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD
 General;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=1;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN0PR12MB6223:EE_|IA4PR12MB9761:EE_
x-ms-office365-filtering-correlation-id: ec997dc6-9542-4296-9d0f-08df57c80a5d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|5023799004|11063799006|261009223027099003|18002099003|261021121427099003|261021133027099003|56012099006|261102123227099003|261026121527099003|261021135927099003|261022113327099003|261028144727099003|261021130227099003|261022105027099003|261022115727099003|261022075727099003|261026130827099003|261021123027099003|261026135527099003|38070700021|261026140227099003|10067099003;
x-microsoft-antispam-message-info:
 3sY3JiigZ7jffe3jpoqcPR5S6MoqNiGxHgmwRgXBV9JNnoj0T5VulItbxG5LaaV7sIgz1Wsu+/QlOaXTJoiQJh8T+DC5W0R0Gf7aeg2fqMGEeTMyyuEW8hj5fFc7bMUJ2VlxDByHJe9DE6kOKvyhCaIrTwA9prNz81abELEsXDczL1g81Dfhc0D4o2G9H2hprqcbfbNeCBPagUBkJzMdGDX900vHPkp2rXU3W58Lz0P/JxMCE+rSQyaIjTJlO1W5lBtvVp+J+0ywq5mDaG/A3gEqBP2X153s6OMNk6klKeaJ9mNqBiJGxY+pz2mV94gql/Ltb5fn2jHdgeFfC5lfA/2f0TFv5XV9tqV/2TRlamsdXUj0vMsMV7VK8BCq1cm2nizaizfKhoKNSC+Xz4Rja71POUszOhs92zqwwgzbK8QwW31Q1nHgOkUteMsil+EAtSUVDGDQCMmRgG28om5OIAdiTsOv+QzJvIF+L0BlZ91NBn3etTzq4CSNYJb+VE7li6fqUKrYFWUDdzPu31NmElP9Li6oyAbl4X22snb4cv0uXJOw4mmAQbqQyWq1kby3ItpYuC/LQ3IIqVk/cS0/Exlq5+BSBe1jy0DBGsTw7/qIkkK8XlIIvKCXa6shr4oboF5bXtuS5HyoKfr7gmEJSyecJ5PD34QYbHPDSMDHKgb00IA7cFsKaVuBMyusEYgN54g5sYTS6zahiv6LgQG1+S+vFWFCZHYqRNTRgAjloHk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN0PR12MB6223.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(5023799004)(11063799006)(261009223027099003)(18002099003)(261021121427099003)(261021133027099003)(56012099006)(261102123227099003)(261026121527099003)(261021135927099003)(261022113327099003)(261028144727099003)(261021130227099003)(261022105027099003)(261022115727099003)(261022075727099003)(261026130827099003)(261021123027099003)(261026135527099003)(38070700021)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?jcqHREzFTpxHWBjBykAGduFSR9kmt+OsSDlWA6wGC60WvJHXjwGy8fWPXE?=
 =?iso-8859-1?Q?wlyPTo2XRN6Ac8lIQPNizVo0SeN0lx+9ugfYV/fO77ZzrQUlPlNMK1dZ39?=
 =?iso-8859-1?Q?68C9R6Qkl0CrhJTlAf70UdEYTVLowneiw3Jzz3/4JJaG00v567L63wkxJ5?=
 =?iso-8859-1?Q?oKybGitzpKDEYYBeeENeXqceLQ8NjdtkzzNlHI7HjQITmPIbEeumh68a7O?=
 =?iso-8859-1?Q?2p8froTdc/dJto91idlJKLJviTR4GDl+HbPRzb9ArtoTZUqiMZYh8mbmjC?=
 =?iso-8859-1?Q?x6NAZr+JyDI4+gAlSnRZaBZM3/xUlNPiOnlVcFci1tbG20knUSAAJf24Lj?=
 =?iso-8859-1?Q?d1EHbaQSYbP6MKpZiqQMfuIZCK3vy/9XP925qZy9riGjeni76JMln+PXFQ?=
 =?iso-8859-1?Q?5foNmyaV9tMVqR7SNS0BFpCxkHmwKxJdODpy/BLHX+1EqocJOLum0epNeB?=
 =?iso-8859-1?Q?fril29U7yLiIvdySsUaAqwzhU+EQ8U86tSRSNhJkpfeUaYB8bZxRVMrynH?=
 =?iso-8859-1?Q?hj/NePZjrYwGZFkdzdNFONctOLZ/4Whps+UouBpshQaSKwZG1h8IQD8fgL?=
 =?iso-8859-1?Q?wW13pr8IGB0dikc2OuxWCw/nym3EP2ju0ZjykM+oSGnbbGSvnKDHbZ/2l/?=
 =?iso-8859-1?Q?StOpdT0GBA7BW4INFPq60RUE1UPpp3EwmwL72gQDaZdVk/7m4qSTTbRdFO?=
 =?iso-8859-1?Q?vlTnTVlKi5dUWHZkVt9QJkTtxpEsQs90luAaedfAnV+DhelMJKrH9DfasH?=
 =?iso-8859-1?Q?vZWK1UnSPsvmQ/1hGMZauWfNGEylhSDeDOxOFoOmMkmfScR5wpZajpS+u6?=
 =?iso-8859-1?Q?2F+c3vhyy9w+6uoAo28pJETdbXBziqzXM+vZvHdSJ2gyzvjkw0NjpB6coV?=
 =?iso-8859-1?Q?FOhcbjuP+3VLxjTFPSPEVdcjUE5+C9mxsePnFptLwnd/bX845C0+KNI1H8?=
 =?iso-8859-1?Q?2uFxrdKL55En1mfUzHi4La+vvAGDeD6/SBVp4KwmUMzxuFyA+iJ7pn34xa?=
 =?iso-8859-1?Q?YlFVelZHjFtqdFEspGNIXOPOhOryC79oodilTBTQttIjKFPdOeh/T8YKBV?=
 =?iso-8859-1?Q?ydi9CxelvbXU693y+TWymw5RCvCaSNuTr+X4fU1VSnWGKBpVr+rY9Bva7u?=
 =?iso-8859-1?Q?oXkfsqcPU8NTQwvQ/jVf6mhKXodbWvo7Zgg5K9tGM6/5IVio1dGEgixiT/?=
 =?iso-8859-1?Q?fbM4Z4PFzUPYMS5+0A9CL6hTElfIyHWibLP0ZnkGH6AgKarCDjYISQgZjL?=
 =?iso-8859-1?Q?RAU5Kwo06mk6qPASGEOEgcrOKYeH1jXMbJgaN8aaaJd7QMZai0uPSKdirD?=
 =?iso-8859-1?Q?/SbwSCv7I1fH9C2fvPIsLrLbglAq0en/XsuKyVnFLNlAHZBZ9PptfSTY4g?=
 =?iso-8859-1?Q?NCs/QWjL2Wmq0LHF+WOR6HUHGDV8JQdNjHtwwWMnUmnDLGXMxwQYXUvazU?=
 =?iso-8859-1?Q?Hih8ozzBeHRnOGuH9Ma6dTKL41F1KxJ+33jz3isDbCCg2znvM/oPSkKbc6?=
 =?iso-8859-1?Q?pozu2mTwQdThut7ru5UOKvaLN/FCBIIw6rWgRCrCZf0XFjYXYYxabsxWX+?=
 =?iso-8859-1?Q?NO/EVr/Fvkw3KeGnORwC+Gq/KVaVM2nXEfWVq21hgWN3aYF2IB8XAhN+uj?=
 =?iso-8859-1?Q?tiuaZo9kzBwz7MN7Pzt35CI+40+wmZUraoPZMh2MOJZH9Ghz0JmHwixHC+?=
 =?iso-8859-1?Q?ZKpHOH0mpeaWXFsvG/itPLJzxVJn9qRQ3+WQBjE8J+LWJz094xfv/5ysfn?=
 =?iso-8859-1?Q?UfLP7tDUxUBjhhROh0Vp4klxs=3D?=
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
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN0PR12MB6223.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ec997dc6-9542-4296-9d0f-08df57c80a5d
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 20:47:58.8862
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 2vUbTqBHI2y5ijM3SJSBeV7x8qIxJs16yLBq2oZ6uKwkOjdk1HFAZIbZKYOB+0Bq5/M2JT65s7BNQZsDXXz/Qg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB9761

restore_mqd() replaces the complete doorbell control value when it=0A=
updates a restored queue's doorbell offset on GFX9, GFX10 and GFX11.=0A=
This clears unrelated control bits already present in the MQD, including=0A=
DOORBELL_BIF_DROP.=0A=
=0A=
A restored AQL queue can consequently stop launching newly submitted=0A=
packets even though its write index continues to advance. Preserve the=0A=
non-offset fields and update only DOORBELL_OFFSET, matching GFX12.=0A=
=0A=
Fixes: 42c6c48214b7 ("drm/amdkfd: CRIU checkpoint and restore queue mqds")=
=0A=
Fixes: 9296da8c4090 ("drm/amdkfd: Checkpoint and restore queues on GFX11")=
=0A=
Cc: stable@vger.kernel.org=0A=
Signed-off-by: James Smith <james.smith2@amd.com>=0A=
---=0A=
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v10.c | 4 +++-=0A=
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c | 4 +++-=0A=
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c  | 4 +++-=0A=
 3 files changed, 9 insertions(+), 3 deletions(-)=0A=
=0A=
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v10.c b/drivers/gpu=
/drm/amd/amdkfd/kfd_mqd_manager_v10.c=0A=
index 6c9bafa3962e..cff0f93aabf1 100644=0A=
--- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v10.c=0A=
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v10.c=0A=
@@ -312,7 +312,9 @@ static void restore_mqd(struct mqd_manager *mm, void **=
mqd,=0A=
 	if (gart_addr)=0A=
 		*gart_addr =3D addr;=0A=
 =0A=
-	m->cp_hqd_pq_doorbell_control =3D=0A=
+	m->cp_hqd_pq_doorbell_control &=3D=0A=
+		~CP_HQD_PQ_DOORBELL_CONTROL__DOORBELL_OFFSET_MASK;=0A=
+	m->cp_hqd_pq_doorbell_control |=3D=0A=
 		qp->doorbell_off <<=0A=
 			CP_HQD_PQ_DOORBELL_CONTROL__DOORBELL_OFFSET__SHIFT;=0A=
 	pr_debug("cp_hqd_pq_doorbell_control 0x%x\n",=0A=
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c b/drivers/gpu=
/drm/amd/amdkfd/kfd_mqd_manager_v11.c=0A=
index 5709949de2eb..33b9b1b8d22c 100644=0A=
--- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c=0A=
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c=0A=
@@ -347,7 +347,9 @@ static void restore_mqd(struct mqd_manager *mm, void **=
mqd,=0A=
 	if (gart_addr)=0A=
 		*gart_addr =3D addr;=0A=
 =0A=
-	m->cp_hqd_pq_doorbell_control =3D=0A=
+	m->cp_hqd_pq_doorbell_control &=3D=0A=
+		~CP_HQD_PQ_DOORBELL_CONTROL__DOORBELL_OFFSET_MASK;=0A=
+	m->cp_hqd_pq_doorbell_control |=3D=0A=
 		qp->doorbell_off << CP_HQD_PQ_DOORBELL_CONTROL__DOORBELL_OFFSET__SHIFT;=
=0A=
 	pr_debug("cp_hqd_pq_doorbell_control 0x%x\n", m->cp_hqd_pq_doorbell_contr=
ol);=0A=
 =0A=
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c b/drivers/gpu/=
drm/amd/amdkfd/kfd_mqd_manager_v9.c=0A=
index fca43017ee7e..592ae8adfab1 100644=0A=
--- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c=0A=
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c=0A=
@@ -473,7 +473,9 @@ static void restore_mqd(struct mqd_manager *mm, void **=
mqd,=0A=
 	ctl_stack =3D (void *)((uintptr_t)*mqd + AMDGPU_GPU_PAGE_SIZE);=0A=
 	memcpy(ctl_stack, ctl_stack_src, ctl_stack_size);=0A=
 =0A=
-	m->cp_hqd_pq_doorbell_control =3D=0A=
+	m->cp_hqd_pq_doorbell_control &=3D=0A=
+		~CP_HQD_PQ_DOORBELL_CONTROL__DOORBELL_OFFSET_MASK;=0A=
+	m->cp_hqd_pq_doorbell_control |=3D=0A=
 		qp->doorbell_off <<=0A=
 			CP_HQD_PQ_DOORBELL_CONTROL__DOORBELL_OFFSET__SHIFT;=0A=
 	pr_debug("cp_hqd_pq_doorbell_control 0x%x\n",=0A=
=0A=
base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808=0A=
-- =0A=
2.43.0=0A=
