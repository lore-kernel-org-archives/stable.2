Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.104.111.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229286;
	b=1iqL4O24t3LZ1kK0jex48oVH+rX8pxZfyK92BGZ3LUWCJPtlNLDZZjRkRem4UmeCsYix
	 dLYiYW76en2UlAqZql6aqsaLRaWi2zAUzjduFHcLj/5Bv1cTZETeayu0A9gcXRLt8sVq1
	 zoDP7R2/uDywuMNx03IVeyKGysqLsojeDXsQTjQeVRzFVkz5D1kuSiCBiM5SC+uqkvRvl
	 8SL1y7OJuoNGhLyHCPEQc43aOe9GLJYY9aqKU/4Z+nL9UjLTO9QLatTkJshFSZZiUGnBg
	 fXsPcU8PBTUVzwjLKpCAu67R1vMh3N0+oZCuuyhu8z6wKydENUPpvhOK1KtRu6JiA6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229286;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:DKIM-Signature:X-MC-Rep:
	 Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:Received:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:msip_labels:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Language:Content-Type:Content-Transfer-Encoding:
	 X-SM-outgoing;
	bh=YbSbo2gSPsRb3Io3hnQotRaqJC7BIrdwVhFwltuBcPs=;
	b=u35yElAR8/75MC/hjEiilq3EUmYleEoSM5COn99povn1cUZHVzG6idgu6fWkL1eUUpYd
	 rmbnPv6IjK+hpgZJKdeBthvKdd56xIXVQMsPW/fUvK7ylNAriDVSsVERBaJYV3p0ykFx7
	 /JL0q5PMCy/e7VwZ+1GqNzVXR4esTqrQoUMpC+HztgOzOxLzDBHbwU2pbvHD13s1w2GOb
	 Z0sBlGFnIxzP6iXlBjLZZpJAHH/KADmpcNDnulLqjmSghW8//VBxiDm7pVAHb+q3FmlGU
	 u1uqvKF1N1jGXB7YEb8Q+mnKtyOsLHE5aSlvz8o86gShJ+cSlwXaaX2vYCVueavFh5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rosenberger.com;
	spf=pass smtp.mailfrom=rosenberger.com;
	dkim=pass header.d=rosenberger.com header.i=@rosenberger.com header.a=rsa-sha256 header.s=mimecast20250212 header.b="P/bGRsZ/";
	dkim=pass header.d=rosenberger.com header.i=@rosenberger.com header.a=rsa-sha256 header.s=mimecast20250212 header.b=AT2JVHpA;
	arc=none smtp.remote-ip=194.104.111.116
Received: from de-smtp-delivery-116.mimecast.com (de-smtp-delivery-116.mimecast.com [194.104.111.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24EE8606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 16:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24EE8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rosenberger.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rosenberger.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rosenberger.com header.i=@rosenberger.com header.a=rsa-sha256 header.s=mimecast20250212 header.b=P/bGRsZ/;
	dkim=pass (1024-bit key) header.d=rosenberger.com header.i=@rosenberger.com header.a=rsa-sha256 header.s=mimecast20250212 header.b=AT2JVHpA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rosenberger.com;
	s=mimecast20250212; t=1796229275;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YbSbo2gSPsRb3Io3hnQotRaqJC7BIrdwVhFwltuBcPs=;
	b=P/bGRsZ/hQYcabscLqkDFDw13lXg0ypc4OWJ1Ew+YoB/Rnt4o/Qfthatp2Fn8KeyP9vPLK
	KJEYf8kD07DbDhyW98M8HBytbd9FTblfJUQnckBoWnvnJOxlOxT/d9+xjUq1eXZ2YvIZUP
	4iWBfd1V6N34MuTbEoaNK/RjyZQxF6o=
Received: from rt21-61v.rosenberger.com
 (ltea-178-013-127-133.pools.arcor-ip.net [178.13.127.133]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id de-mta-6-fk8XFqavMeuQM7dYvG_QjQ-1; Wed, 2
 Dec 2026 16:34:32 +0000
X-MC-Unique: fk8XFqavMeuQM7dYvG_QjQ-1
X-Mimecast-MFC-AGG-ID: fk8XFqavMeuQM7dYvG_QjQ_1796229272
Received: from rt21-61v (localhost [127.0.0.1])
	by rt21-61v.rosenberger.com (Postfix) with SMTP id 4jfjyc2X8Kz4g8h
	for <stable@vger.kernel.org>; Wed, 02 Dec 2026 16:34:32 +0000 (UTC)
Received: from de-smtp-inbound-delivery-1.mimecast.com (de-smtp-inbound-delivery-1.mimecast.com [194.104.110.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by rt21-61v.rosenberger.com (Postfix) with ESMTPS
	for <stable@vger.kernel.org>; Wed, 02 Dec 2026 16:34:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rosenberger.com;
	s=mimecast20250212; t=1796229271;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YbSbo2gSPsRb3Io3hnQotRaqJC7BIrdwVhFwltuBcPs=;
	b=AT2JVHpAfOK/WLTMIkvv20U93i0h+/sSqSHJb/R7fXurqdrVYeI4gQrtzYqchKI86tmL8F
	0vSs02MpvOVvU34zXIzm+AP4lKyU1DA/4aU7UGHFK9nTxrPdoJ8gX/J4wmztwicy5xvmVN
	Hdpmh4I1Pli0BY/XbVy92xOANpWMg+E=
X-MC-Rep: binary re single
Received: from RT21-11P.rosenberger.local
 (ltea-178-013-127-130.pools.arcor-ip.net [178.13.127.130]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 de-mta-82-nBr7iEpwPdOxcQHGwGXIMA-1; Wed, 2 Dec 2026 16:34:28 +0000
X-MC-Unique: nBr7iEpwPdOxcQHGwGXIMA-1
X-Mimecast-MFC-AGG-ID: nBr7iEpwPdOxcQHGwGXIMA_1796229268
Received: from RT21-32V.rosenberger.local (10.206.32.32) by
 RT21-11P.rosenberger.local (10.206.32.11) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 17:34:27 +0100
Received: from BEUP281CU002.outbound.protection.outlook.com (40.93.77.4) by
 RT21-32V.rosenberger.local (10.206.32.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 17:34:27 +0100
Received: from FR4P281MB4840.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:146::7)
 by FR7P281MB438148.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:40e::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 16:34:26 +0000
Received: from FR4P281MB4840.DEUP281.PROD.OUTLOOK.COM
 ([fe80::880b:63e1:7649:f879]) by FR4P281MB4840.DEUP281.PROD.OUTLOOK.COM
 ([fe80::880b:63e1:7649:f879%7]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 16:34:26 +0000
From: "Haberlander, Markus" <Markus.Haberlander@rosenberger.com>
To: "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
CC: Lee Jones <lee@kernel.org>, "mfd@lists.linux.dev" <mfd@lists.linux.dev>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: AW: [EXTERNAL] Re: [PATCH v3] mfd: cgbc-core: Add support for
 conga-PA7
Thread-Topic: [EXTERNAL] Re: [PATCH v3] mfd: cgbc-core: Add support for
 conga-PA7
Thread-Index: AQHdgnhFrB1l5+OqBkmMVkpCybaaNbdJ71fU
Date: Wed, 2 Dec 2026 16:34:26 +0000
Message-ID: <FR4P281MB48400B9051225C2673E952A9844C2@FR4P281MB4840.DEUP281.PROD.OUTLOOK.COM>
References: <20261202-cgbc-conga-pa7-v3-1-5964985b95c3@rosenberger.com>
 <179622805945.1166865.10523662665356196774.b4-review@b4>
In-Reply-To: <179622805945.1166865.10523662665356196774.b4-review@b4>
Accept-Language: de-DE, en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_a64ecf95-734b-4f3c-986c-b6305e51247a_Enabled=True;MSIP_Label_a64ecf95-734b-4f3c-986c-b6305e51247a_SiteId=e57e7749-9b21-4cf2-a972-bb95d4afd826;MSIP_Label_a64ecf95-734b-4f3c-986c-b6305e51247a_SetDate=2026-12-02T16:34:25.927Z;MSIP_Label_a64ecf95-734b-4f3c-986c-b6305e51247a_Name=intern;MSIP_Label_a64ecf95-734b-4f3c-986c-b6305e51247a_ContentBits=1;MSIP_Label_a64ecf95-734b-4f3c-986c-b6305e51247a_Method=Standard
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: FR4P281MB4840:EE_|FR7P281MB438148:EE_
x-ms-office365-filtering-correlation-id: ddf0ed71-6ed1-4daf-fe7d-08df50922142
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261026121527099003|38070700021
x-microsoft-antispam-message-info: 3ZYXouxHuSfO16qmA70SmRKaw2Z+rpSgXw9Jvh1QGiIfXF76w1R/tPcYC+gmVKQHUT0arn/EQHFsA6cEW2ceMdry+N6ec2hbQ7BvPHRvf6Nwh04vrwHhGjST7cjZGS3vKxWGDi40MbFBNb8uksSKDLqsuRX34hpyRX0U3lJtk+16uJC58MSulKDzOqTdmXKTJIvq0S0EOfsR2yQneIadepzpbSQMVOwzaoNY6UvMkaUuEHrsPd0Oq3r62jUWIU1SdSJL3u7E/v/z4C/frKCdj9W1JMXBDmp+8WSs9tus9NB59TbyOQA9FNK+pAw/sS346q63LtOPfM9SPoI6F3FnnydbvHnllIzaUP3tpfvHw1YzBvd1TLqSVZUAFYKGFqWNm9Uwa/5ncvn7Tcojp1aM6cswBkXRknW2W8AWCUYttqWR4jJLu7CUfe1EocjUz4D76QOgipUj/Kfg43rBlldxhaXHvAe/nKZWy8y/yDk6QrHKmLAL3jA0i0MsVx6btnIin3lHMrtHzZEdz7/gG/yqzRRoYQJxHRnakBWfK1c9N3L8VC6WwXV3D2YFRq6BHEjoMAnDJuqW4X3H+jumYuB2isEL+G0XrUkNulVEWqR40ZfBbOZATKA2CWUbvinqAxvET/F1mopR68Q78XG216bE826M0L9o1mgG+UeXNdIl2su4hDuFE1Gm4ockSO2IRBaKzRmZuApmJKad9zbLjLGdqvNTgnTr2FhvMuW29VBqV2o=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:FR4P281MB4840.DEUP281.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003)(38070700021);DIR:OUT;SFP:1102
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?3p/P1aBH3rT5Dyem/PkE4ygvcu6770LNoDgEAQOK5Srljekz70fb5z5Idb?=
 =?iso-8859-1?Q?0+w9UikBPpG1FdLeQSX/hbD4SBNAb9lanL6cHSv3tQsRnHVvAFF2BVwXDB?=
 =?iso-8859-1?Q?FnCd5/LD3ctuTiJxFGvK+Yc6e4QvO8zt+p52MG8LKFzZnx5xxdaGUIwf8I?=
 =?iso-8859-1?Q?afOWNvJ1uaaEaXZTOuKgKmw+BuwUnPoZ9SkBpxVaE11NpgS4OLAOnT5GsB?=
 =?iso-8859-1?Q?3QWYjMTWiQsaZcDgf1bNZ6TOJ6tmktN5Y7Q6H5W87ZM1U6IOm3yiUrjG2P?=
 =?iso-8859-1?Q?m7mFpjZ7tIK9HR5Ej6VzEa2QAu6pXKJkgI8AbapDFk5/GZOUQjvsovGQtt?=
 =?iso-8859-1?Q?le8srJUhTzcSS24/tWWY6EPTHY3LjqqCjnNaHkLKrgYPthYIqmFHJZvihX?=
 =?iso-8859-1?Q?eGzXbRSZoMLCTof3+ZN6Ln8KaGvcYISE4KetAszsX3k+IGDIqIZ0e2jELl?=
 =?iso-8859-1?Q?3fC1c98zlM0Ev4eY1bNSkYhQjRkRvfo4OOI8zEQQjUPouYSjM5pdZMC4Nf?=
 =?iso-8859-1?Q?ql4mgS6UFNSG4/PoUvgujN5wAR9QmAHb2aW4Se6wFZR6Z5eCUfpUctY1OM?=
 =?iso-8859-1?Q?Z68GE9UBviUOph8tZz/XeQ1gpw+GTGadP+Q+p8GGd/PTAbIukXq5/tYZ4z?=
 =?iso-8859-1?Q?QMoUUbp09nVb2M+qWZWIE3GJToFMVesg3DanTXoEyW+Ljx6fbwboTyjuue?=
 =?iso-8859-1?Q?iRNTJiUSX4+tvNP5wD7rDQQYc57jEwVmKjEbD9XBwzECLPgQsvja1sky5J?=
 =?iso-8859-1?Q?vpem9JILt1jb36CGhQV+MtgHNhOtdf8BUGTkgRXoNi9Iuarm2AZC531ANn?=
 =?iso-8859-1?Q?EGJYNTxTchFMMXJStcgzS119RCekfU/GNSVgubhV+c1GfggR/yyi3v8Q78?=
 =?iso-8859-1?Q?beuq98yJcmysVtNf04CS2g3bsLKRnk/oNOxFz9ghcQHgZMVJFdb/TRwNOY?=
 =?iso-8859-1?Q?JHDfPlSua5QlPLWZGbrKViT9ptkNBQc04hrLEJq4TCJuIpiJE1LR9zKNZF?=
 =?iso-8859-1?Q?u4pfFOzlho23JhkddCLb62JYiQNk34cdEjvOdsGtiHbIHdnHkQB4/I0wZ2?=
 =?iso-8859-1?Q?t6PSfIiyOiS2lvqpbwo1R7RSCJCJzFcTYiKEZKMlpr1TF63Q1rpj8UDaaI?=
 =?iso-8859-1?Q?trkBYbul0eL6tZtl6gqsaefbL8gwXKNnDj9sxAxH7PLJet40FxmgLCn25Y?=
 =?iso-8859-1?Q?6gpOMn36WF3SUxTKMyb4rBiBlluka9H086DG2Sh2/F9Y698ycd4YGXf/CT?=
 =?iso-8859-1?Q?ZellrLaMHh8/DxkW+77XEExrMIsHIYrP1iBKqj+4H+yIfFFEYCWk63+jtA?=
 =?iso-8859-1?Q?ILJm4otGThRIBJa4r9+8kKkmT+aItotQa4OEhQxRp91iV3Ur+8qPKmxkHQ?=
 =?iso-8859-1?Q?bsU2RRbYzfFuTFZjgXNNiMRUEprxtMasNAEAvxkZRk1v+peLisE6HTxH9z?=
 =?iso-8859-1?Q?BXxf8MrRQlSiUjUpjF0T24Jm/UGwuAqAdWFP3ESDyWxi12irAdQRH9A9J/?=
 =?iso-8859-1?Q?pMTTblNxQ7y5sM7sCHaMx/TOKoqlXC7KCR63BBv+nV2vJr6iagnzdDkD/7?=
 =?iso-8859-1?Q?4gO5tpC29hbDohw4rg1h7LP4w+/Vi95zThsVfRsV7+kRMegam2Wj2sdr4m?=
 =?iso-8859-1?Q?YNU3aYwNFw4E29Nh/3ketj47cra8xQvFyQ0Omr0zTLJytRjPdGzxNV+Kv4?=
 =?iso-8859-1?Q?SrNhK4PLWN4F/GO1fFPpKmFZ6zblYjohE6OzHvFITVe9p7OhUmi9FvOBpG?=
 =?iso-8859-1?Q?b/uVlKHgF6OdCTLLDySsmIg7eaIlbDS/uDRjTBdjb8qqVEqFbCK5fpmiu/?=
 =?iso-8859-1?Q?PTlyI/qe5ReRR0T3sAEu9xoI3r5UoTY=3D?=
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: f4oHxHijX4EJEOEDyjdkTcWSpJSO+w20XQWQ6alLmWblavj+PJu3mn92Axm0I/3YIiv0X02ahfsLJ76FrutK4HmeQEDUEA6JpMS46DMth0D8STHgbSIgca9+TTRtlTob7EtJ1ZldhjMjKqLmhD/PT/6Iglfk94J3Ie3KS6hnw1C58TFXp6CEeJAPkXERYlm0THV5yjyH7SL8emegvLJks3gy7ViRyOkmk2JrpAi9zkTCZpwTeqGPheskFGXAwzalZg6H40Mj2Au9g9rD3jylweytDsZJhwhgJf1e0ORNJzT38mHwzFU0OxigqTtvOvIdS8hpeoN+ZFeqHRSxojoQ1Q==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: FR4P281MB4840.DEUP281.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: ddf0ed71-6ed1-4daf-fe7d-08df50922142
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 16:34:26.3107
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e57e7749-9b21-4cf2-a972-bb95d4afd826
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 44NXOebLWsLc+aR29dmRvaHtMUbAXhOW60xhH5MQxiIsZ1E912Fn9ZSluU/UjTTzq8MbDA7HQdbEGdIDPp765chrI3w7Dwx8yxMU5hTqfUQqZxtP9ycreCPfDNBkko+W
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FR7P281MB438148
X-OriginatorOrg: rosenberger.com
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: djn0gqWz8Jpm47P2s91bjvtYrKebwW9SnHYdNmK7ODA_1796229268
X-Mimecast-Originator: rosenberger.com
Content-Language: de-DE
Content-Type: text/plain; charset=WINDOWS-1252
Content-Transfer-Encoding: quoted-printable
X-SM-outgoing: yes

Hi Thomas,

On 12/2/26 5:14 PM, Thomas Richard (congatec GmbH) wrote:
> I don't see the RB tag I sent for your v2.

Sorry, I missed it when preparing v3. As far as I know, I cannot add
your tag on your behalf in a reply, and I would rather not send a v4
just for that. Could you please send it again for v3, so that it does not
get lost?

Thanks,
Markus
--
The information contained in this message is confidential or protected by l=
aw. If you are not the intended recipient, please contact the sender and de=
lete this message. Any unauthorised copying of this message or unauthorised=
 distribution of the information contained herein is prohibited.
Diese E-Mail enth=E4lt vertrauliche oder rechtlich gesch=FCtzte Information=
en. Wenn Sie nicht der beabsichtigte Empf=E4nger sind, informieren Sie bitt=
e sofort den Absender und l=F6schen Sie diese E-Mail. Das unbefugte Kopiere=
n dieser E-Mail oder die unbefugte Weitergabe der enthaltenen Informationen=
 ist nicht gestattet.

Data security advice: Please be aware, that data exchange via Internet or E=
-Mail is not 100% safe. Therefore, please handle sensitive or confidential =
(bank) data with care. Please take note, that Rosenberger is not asking you=
 for bank data or providing you such data via E-Mail, in principle. In case=
 of deviations or questions please contact us immediately.

Rosenberger Hochfrequenztechnik GmbH & Co. KG, Registergericht: Amtsgericht=
 Traunstein, HRA 5566
Pers=F6nlich haftender Gesellschafter: Rosenberger Hochfrequenztechnik GmbH=
, Registergericht: Amtsgericht Traunstein, HRB 4405
Gesch=E4ftsf=FChrer: Josef Rottenaicher, Jochen Ehrenberg, Hauke Sch=FCtt

Please consider our data policy: https://www.rosenberger.com/data-policy

