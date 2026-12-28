Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798425388;
	b=ysiB7uiBor+mi8DS6FVarWHtk460e5uY6BqZjtp0IhTCYE41V9dn1Kaoeqw/kol9YulX
	 t2hOmEV1jXK5MsRzuFNDeMl3TvmaXxGtZQqCGP/1t0yiS9zHYtcPWtcDPfUzGMyetpd0c
	 X3zlfb94JUIZn9S1CUuR7A8yJtbHphMTTcSbIhFUKxIFmZ6Lw9991awTU8qmOeJGVeOxT
	 r/mk8RsXwSxAHDS/eif+tGRRPGP5bKOSfh/yOUc0H+XKKxI/sR757yLkV7uMRdUEU/hAN
	 iWY4AsbCJqjnjlYiKgyOMd+59S5xxKtdZhm9LIVSqu/f+0dGmxETaVdDJ9f3rvEUrNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798425388;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg:
	 X-Proofpoint-Reinject:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-HPE-SCL:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=U/lnOiRyxFwTWDRBVKsxzfCK9dezDE4Sn2URJF+8Nm0=;
	b=y8Kc4De9i6oiiMkRSPZDcccCfteQuPP+CqKYOAGRTsViwXgi8wmjvRw0MbO0onkKpx0Y
	 cwIzGfDXEdTBRHZ8rhypZVWf5ZIR+4L1RT0xYk5Fy7NNFh/S2BMD1WpIzbTmrguLgG2Oa
	 TltRSAHz/EFBfUl0amjQe379QDA9QBnZ5NI2VuAsSp9yGU6LV92S1bBbeBCczC9kOlN1n
	 91yUYGEbo5KR9FCRcCnCfZCAzO3EoS8qdDOcapNYVlg/ykmgrd8P2w9lZK423zrzVFnic
	 qzDMJn97hzVx5ijR2Y857oddcPOLY2j1DiJy6wPFZNGjUfDRCusf027TCa1vM7nPmsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hpe.com;
	spf=pass smtp.mailfrom=hpe.com;
	dkim=pass header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=XeQ+TIcl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96F32606A31F;
	Mon, 28 Dec 2026 02:36:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96F32606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hpe.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hpe.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=XeQ+TIcl
Received: from pps.filterd (m0134421.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS0NDKX1464779;
	Mon, 28 Dec 2026 02:36:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hpe.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pps0720; bh=U/
	lnOiRyxFwTWDRBVKsxzfCK9dezDE4Sn2URJF+8Nm0=; b=XeQ+TIclcVLgnsoLCn
	KYDlAzdQRLcJ7Z4S51pkw5vIJiNx081njR9AJ7Th2Qt6tMuGNnuYRiIdlH1/jqW/
	arQ7Z7GOmesdGInWowD25BqysYYizWPo88Wgm2nUEzWjqg6y6Hq9t0q1TZT7m7ap
	g7vNMvFK5i2VB1A/BT1SYlOFiWa/NpodjPV3p3FRQFxpnGx6xwbsJ6ByVwlGHi3B
	xkDSKceGzansoXgWSu7yrKu1nNF+zQ02Y/lGf17ECCD6dERjeFcw5Km6uHwN22Iv
	/bz2ZAR7WVsCuQyiRLnpyUJdXARthphn43pY9maLA0JvfYRytg/LsBG/LFe6t367
	A/Tw==
Received: from p1lg14880.it.hpe.com (p1lg14880.it.hpe.com [16.230.97.201])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4jtuhsy9cj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 02:36:09 +0000 (GMT)
Received: from p1wg14925.americas.hpqcorp.net (unknown [10.119.18.114])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by p1lg14880.it.hpe.com (Postfix) with ESMTPS id 3575D800472;
	Mon, 28 Dec 2026 02:36:09 +0000 (UTC)
Received: from p1wg14926.americas.hpqcorp.net (10.119.18.115) by
 p1wg14925.americas.hpqcorp.net (10.119.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 27 Dec 2026 14:36:08 -1200
Received: from p1wg14919.americas.hpqcorp.net (16.230.19.122) by
 p1wg14926.americas.hpqcorp.net (10.119.18.115) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 27 Dec 2026 14:36:08 -1200
Received: from SJ0PR08CU001.outbound.protection.outlook.com (192.58.206.38) by
 edge.it.hpe.com (16.230.19.122) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 14:36:08 -1200
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y3TjckUbw6XsCFL9Mx8TSnEGS06IU1pCaB8wDHoZVZKeifYowSd1Kq+S1QA8QBU/np2685cgMm8n+CqIStxxjNBh42+JqKKeVjZqXYoLur7ZO6IXd9j0sHZBNc+XpFy+sP5+qBIzH68ropfxm9Imm/QaSirQ+UfEXlcQoF9c7/o0luWuL7A/9E3qcqsS0aSNrF0T2SkKAt7VF1UvORLy2tAmyGLL3tmaB7o63p39UDL3POx3x1nkZuuJbnQOvzgzl/6vttUjtvV2YviUCJ/sVS+29LsgKnmM499QIvmeh1EUMrzNCIitLguBOrbz2LubvV54U6/lcVtCmm5JJ2FDtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U/lnOiRyxFwTWDRBVKsxzfCK9dezDE4Sn2URJF+8Nm0=;
 b=sAPpXvZre4HmSuymMTEhRoKKddEL/SeWfSXuQOlWAKGg16uOU2e/V+XjyoB7Yst43QOTW7B0Y/e0wP2exO4v/+jvwhS6Zx0qJ/1sKz5/g23ZIeLUFXEJSUUFgEyEUeqyGLP6qyoB88lY6YWdkfcPei9oYdgSQ7Pjbd1QocbulCndFwzZv+YN0mdNdhKUy6ByGxKrDSTjWQdUowj7bIReGYivyq11H1VCHH1pGBrcKnjVX562mS1R+W8QCNkSJ7C3R3IZ/2PnapNBBMFFohrnIdABWYoZVhPb7geBMJWhCitN6vCnKX2sRm+8Owi8N9M7EDhq3CfaYfDxIX3IIi/YqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=hpe.com; dmarc=pass action=none header.from=hpe.com; dkim=pass
 header.d=hpe.com; arc=none
Received: from CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:610:1cc::7)
 by DM4PR84MB1398.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:8:49::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.14; Mon, 28 Dec 2026 02:36:06 +0000
Received: from CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::2c54:3534:122f:e74f]) by CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::2c54:3534:122f:e74f%4]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 02:36:06 +0000
From: "Pradhan, Sanman" <sanman.pradhan@hpe.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
CC: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
        Srinivas Kandagatla
	<srini@kernel.org>, Chia-I Wu <olvaffe@gmail.com>,
        "venkat.yadlapati@yahoo.com" <venkat.yadlapati@yahoo.com>,
        Sasha Levin
	<sashal@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Neil Armstrong
	<neil.armstrong@linaro.org>,
        "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>,
        "linux-arm-msm@vger.kernel.org"
	<linux-arm-msm@vger.kernel.org>,
        "kernel@collabora.com"
	<kernel@collabora.com>,
        "stable@vger.kernel.org" <stable@vger.kernel.org>,
        Sanman Pradhan <psanman@juniper.net>
Subject: Re: [PATCH] nvmem: core: allow reads and writes beyond the device
 size
Thread-Topic: [PATCH] nvmem: core: allow reads and writes beyond the device
 size
Thread-Index: AQHdkwe/JwtAz0SyZ0WYEmMpEwLCHrdr4yiAgAXfHwA=
Date: Mon, 28 Dec 2026 02:36:05 +0000
Message-ID: <20261228023558.1283886-1-sanman.pradhan@hpe.com>
References: <20261223-nvmem-size-revert-v1-1-09925cb1cbdd@collabora.com>
 <2026122413-flavored-hurt-ba39@gregkh>
In-Reply-To: <2026122413-flavored-hurt-ba39@gregkh>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=hpe.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR84MB3523:EE_|DM4PR84MB1398:EE_
x-ms-office365-filtering-correlation-id: 9aaec960-a07f-4471-9412-08df648b52a7
x-ld-processed: 105b2061-b669-4b31-92ac-24d304d195dc,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|7416014|376014|366016|261223233116899003|1800799024|4143699003|56012099006|6133799003|38070700021|22082099003|18002099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022113327099003|261009223027099003|261022075727099003|261022105027099003|261021135927099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info: MBvedZDLtlIAbA7CXz15FBhJ91iW84ZH4/WTxEaA/j525M05JxHsDq1WZZIbJS4hkzPu9+bJa+1Gf9+lXE8Dn+i0xihVVV8MOCqj9pjbAFMHXy2VCM26qa/izPjli/7fbFgSPDqkgM+l58hz5VYUsaU1A1Sb5NxEfnwMRDqqR95TgJLNW3wXAf0WYGtxzbiP+LwEGw8nfJ9lYd4Jg6u3K770v4kMt+hGsBKlYWmzVlK1920QToXmGRHz897N2rQIiJ786mczbvmBz38WRegZFMRwyd+WuIkmp+cjM/HydVwDXlBClQyDdrf5oBRRgcz4HE+mh9CEjxfA/ba2gi28Ps3gBzV0GaWC/B3rtP2clsHXeURx3C7CxTBZlHOFC2X6HxrQNoWEP6fEU7lFuCn9dCRNVbNlGMtlt4Nafdprv8+ISGi4ig8JJHtaesMTlip9FEw7Cgk4rjRBnqJ+eOHu+PBbrD2nmvgk4hZwVmJgZlb2jv/Si409p0c7SgFGgM9CHAVd9hfeoz7EHTO1tV1wrb3VtLgBl8n7NmizUOjQgN6FZeZcV4CUuvJnD8w7tjnyz/j9o9lSJCuQhqEXKPinN663kvcXFkGr+a1zYAtn+3geeDXVReZO5JTDzEir21VvuaqjdW1s4Xp3z0TwhL/1D17ZXjBjfAEE3mirFl/u2/c=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(376014)(366016)(261223233116899003)(1800799024)(4143699003)(56012099006)(6133799003)(38070700021)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022113327099003)(261009223027099003)(261022075727099003)(261022105027099003)(261021135927099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?hj4K6/xY4KnOY3lFMFrnF72lsB3s/LknWz4FteY7g69XGBTutGI7JKq0qE?=
 =?iso-8859-1?Q?/cIILZejwNEMp51/tInCN6z4mJlgEpt7XBwTj/S+XXzaEFWt62oIYbqyBs?=
 =?iso-8859-1?Q?dpex9re8b9EYjRtvFsOyZfzNVbjIwLt89e10w9Fr2lM1YlQiRcNWDItcpT?=
 =?iso-8859-1?Q?rt/5+s+FNOUaOjc7/NAP74kpemorwyyl7zSb1JQ9SBwnH5v9D4kzsAyNPt?=
 =?iso-8859-1?Q?/8jOdfiFFo59exg18IQmlg11YgxBCCyqUbGOapGQlDxvfT5XB06ouijDr2?=
 =?iso-8859-1?Q?oVpRZCvYD68vZidQA5+sZ2n+ay2WGx/luRmZtnZaiQoF9+NxQVgx4erB6b?=
 =?iso-8859-1?Q?ohLXlHDd11+cEJKNszTOXZboK6g7nDUXN5OGMloYgRr0ql8C6PYKpUb9Yk?=
 =?iso-8859-1?Q?qmSgT5ZreX4F6+rV14lDAIyLuezGT7g1UproV0H4XUSlyS1JcKHpmlXl9j?=
 =?iso-8859-1?Q?vO+7gNpEIXrfmeGFmQIEJp0DsR1r3lDhJN8dFIIi+BrRJd8VixYCJmplKk?=
 =?iso-8859-1?Q?LmuB/uHxhdbU+MOmvMK9VhYM19rhyhDV5PgQwQ6edKH503ZjDy8W+bJ5mH?=
 =?iso-8859-1?Q?Stm7kF0kI8tDqN5WyKZYOZzcC6rZY26mLqMbYm7BUknfcHSJ28vNlH5gmm?=
 =?iso-8859-1?Q?ea7MuzvBNNTiKRr3ptpd2pDWyQ43eiyNlFtywq3Nph3elm6Dhw1aunoJA+?=
 =?iso-8859-1?Q?+5HjgOiEiamxxJgb6R/0wYhwnKxlUyeyYOGHONfuICHLDcPhFAsdf4ErBc?=
 =?iso-8859-1?Q?vQcsD4wd9ydouN1QtPEEGmK8jZxz/7tG3wc20/pC7u49/VVroDySEOPQKp?=
 =?iso-8859-1?Q?n46B+R18qFP4Flwv39w6TmdxdGFyb8Nd7sbDEsDkWpGI5mIWwCBRuHXHso?=
 =?iso-8859-1?Q?GsLxTa/sapvP8+CNUiUdwHJJIv98rCM+p6r9HQK9RIYpCzTzqAg57+nDo+?=
 =?iso-8859-1?Q?7NiU1/1LZXI0qR1GUtnT3Zp6rRI3ib+YNatS0zKeypQqNljtZuVUOD0c2L?=
 =?iso-8859-1?Q?WGE1qVTkgeMU2B/ZZShYTqRXMCu3YuEAAHmWzgq+XofeXbwqCB3njz73mV?=
 =?iso-8859-1?Q?1Z+W62LDgQHcLtasFMs2UH4GZYkAERDmToKG4rLhlfUzmYm6ldDdHZhd4E?=
 =?iso-8859-1?Q?PKopaJaEe+Uv5R+feDK032pc+xZWAdVhVUBGlA8MUZK6XJCkqYtXsaCV2Y?=
 =?iso-8859-1?Q?L5yZ9j+f7RIvgiekDA1KBh6RLyN3sCSd+1WeQkYRtwuvuzqX8YTXiO0p+G?=
 =?iso-8859-1?Q?ADBGLInW/nGWBjRMLUvbJ0/UF4TdxVTEaBYmmJ3gfJRPteKCwthXAmfckx?=
 =?iso-8859-1?Q?bKR15f52635OggaN4YUya3PqmENdDncrTjqtLlFukqDzLFzyVqvtfSvKkN?=
 =?iso-8859-1?Q?4Q15e726fa012BzMGCEpLcAJmvn4Ri+8PiFZDlRAthLfPNFi1e0DNHl11r?=
 =?iso-8859-1?Q?HVcd+6zcoYHc8SV8+3GF3xBNfX8or5xE7TdzZLfeB/7MLbbccsF+Bj+XWd?=
 =?iso-8859-1?Q?UX1SYVtlsCHN1gbsuB7aha2ufGv4XXt6X3Gy2sVEvWGafLekJL1+0zTDqx?=
 =?iso-8859-1?Q?qlPXXMoScNOl7lmwRzyjb1BmIVR3/0WUg+5ih3NGl6f2RSbQT58v4ystfR?=
 =?iso-8859-1?Q?98x9q5Fn62emcLAfeXh9mw9CYYb/pnob8p/JGjkzrw5ywCR4ngPFYAK5EN?=
 =?iso-8859-1?Q?QU2avpUn/Mo/zuLEb+4FbsGScyj573QkN1jhLjBZkFBmgChcR6NPl0ESxA?=
 =?iso-8859-1?Q?sxRyEgEsrUdGOU6sP14wBOAsvMr/IB2BavYTGg66z5JjYg3QmKC72wQcFR?=
 =?iso-8859-1?Q?q1ZlYiGBsw=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: FrucM/HL0SK2a3DNY8KLGt+BZ0E8LwSHaQKBymgQyknucIxvvTQsnZNck8HTgRmntQVsyeS8+wlvIMuc/ZEP81XpsmJhTZGunYUDfSHlZ7YMq7o0y5856mpxnCbeCMr384PpEZlPwmZWSYn9aguGCy0fj2WJEOkj3t8LMoRL3/BgMZSBJOnmRU1W4FpwOKpLCttHCVDT2iE5di46Yqk1JiXnpSuZjsG3Q2uN5XrZWavFXlY99XSbEQn9bP4llwSHWt6DrJv1/1O/+/WYbpWCIVYdap03RYlPAFjIiZW9lAR58rF1U2BHjbRpbVVdu/jBcbuoaG3bzSAzknUrFeY+9Q==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 9aaec960-a07f-4471-9412-08df648b52a7
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 02:36:05.9805
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 105b2061-b669-4b31-92ac-24d304d195dc
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 9pabbuIymTOm705Up4eQGB1GtRbqd15MV4dbIC2aTDOkNVmFbP+FXalsAtUan//TI3II5V4sKsKEa8XDbnTJrQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR84MB1398
X-OriginatorOrg: hpe.com
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: 0uZIKzVyaaRWCv_z2mJFOqIO8jL7Lh5b
X-Proofpoint-ORIG-GUID: ivWDGGXTxffQzqhcq1T95kvSxRslyrO-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAxMCBTYWx0ZWRfX5uvYmhhFnkri
 fhaN4GAtmOObhGG4f9U3JNyu5L9386HGTEGuxBQC97Ovy7Ob2NG/rBtWxlm1d5MNlnsiLQ/t8rW
 2eNNibgJ75deQQqj590cyOETFrqZzwU=
X-Authority-Analysis: v=2.4 cv=M/PYuCws c=1 sm=1 tr=0 ts=6b31cb1a cx=c_pps
 a=A+SOMQ4XYIH4HgQ50p3F5Q==:117 a=A+SOMQ4XYIH4HgQ50p3F5Q==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22 a=ay80y3fxfMS_JZZz1qJy:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=MvuuwTCpAAAA:8 a=OUXY8nFuAAAA:8
 a=zRXV2N6JibdgeyrMa9QA:9 a=wPNLvfGTeEIA:10 a=cAcMbU7R10T-QSRYIcO_:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAxMCBTYWx0ZWRfX1rdqZqpSBMwr
 jS5mw0D9Q8UEEMcEhSJCEf1Fr2DAwGA5VW2z08OHyTgjogVbYM16ivlO8d1jxdJ3qQ7lwg5Uwty
 06I44pg74wJ9QmsenyJIBIFzCPRe/kYGt3vow9C22pI5coUNIl1/0gJrrDWrViPTJSvMbD01DVG
 2row9Y8w9PwUQlIgLBeJi+lJtFHb2P7gdKuT0GkZP0JH9zmfmkZP3ScusXD/yO1rr5sJp5FF3qU
 OjG1BrxDeiIVa0m0RCGlB1NShtQ4R9QJOuizN/azuHHRwbFM76ivUJUudFGRSk6gocpbRcFDUpw
 xOjWUWxebHZvjHGQWMOl2Jwkzoid/lf+VEossPdIFSqPVYwgrOhMpS46lbspWJ6mfwyJ41SPJ0I
 Av/sB06qpv2VNOIUlp6Od9Syg1r/q3DKzF5gPkeCTzEdWvEpFfNz+oCr7+0q8ruM0+Y7wC1LoDD
 SH2UH8SaW/iTZreO0zA==
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 clxscore=1011 bulkscore=0
 phishscore=0 malwarescore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280010

On Thu, Dec 24, 2026 at 09:56:05AM +0100, Greg Kroah-Hartman wrote:=0A=
> On Wed, Dec 23, 2026 at 07:01:30PM +0100, Nicolas Frattaroli wrote:=0A=
> > This reverts Commit ae35ac13e1a5 ("nvmem: core: reject reads=0A=
> > and writes beyond the device size")=0A=
> >=0A=
> > The device size is not equivalent to the size of the device's=0A=
> > address space. A 128 byte ROM with the 8th bit of the address=0A=
> > bus always needing to be high is still a 128 byte ROM, even=0A=
> > if it has 256 bytes of address space.=0A=
> >=0A=
> > By specifying that nvmem devices aren't allowed to have holes at the=0A=
> > start of their address space, drivers such as mtk-mfg-pmdomain.c are=0A=
> > broken.=0A=
=0A=
I am the author of ae35ac13e1a5. Thanks for tracking this down,=0A=
Nicolas. You are right, and I agree with the revert.=0A=
=0A=
mtk-mfg-pmdomain registers config.size =3D 4 and adds its cell at offset=0A=
0xd8 (GF_REG_SHADER_PRESENT), so the core check rejects the read with=0A=
-ERANGE. qcom-spmi-sdam is a second case: it registers the size of its=0A=
data area but takes register offsets (data from 0x40, PBS triggers at=0A=
0xe5 and 0xe6). Dmitry reported that one on 13 Dec:=0A=
=0A=
https://lore.kernel.org/all/20261213-qcom-sdam-v1-1-9ccdd9237454@oss.qualco=
mm.com/=0A=
=0A=
Both providers bound the access in their own callbacks, so neither had=0A=
a bug before my change. I assumed config.size was the size of the=0A=
address space a provider accepts. That does not hold for these two, and=0A=
I did not audit the providers for it. I am sorry for the breakage.=0A=
=0A=
> but without the check, can't you run past the size of the device as=0A=
> well?  Where should this be checked?=0A=
=0A=
Yes, a provider that does not bound the access itself can be run past=0A=
its end, as it could before ae35ac13e1a5. I think that is best fixed in=0A=
the provider, since only the provider knows its address space; the two=0A=
drivers above already check it there. The sysfs file is not affected;=0A=
it is limited by the size of the binary attribute, with or without this=0A=
check. A check in the core would first need every provider to register=0A=
the size of its address space. I did not do that audit, and it seems=0A=
more than a stable fix should carry.=0A=
=0A=
Some background on how the check got into the core, since it explains=0A=
the one provider I know of that depends on it.=0A=
=0A=
This started as a fix for sprd_efuse_read(), which read one four-byte=0A=
block into a stack variable and then copied the caller's full length=0A=
out of it. v1 fixed the read and also added an offset/length check in=0A=
the sprd driver:=0A=
=0A=
https://lore.kernel.org/all/20260904003815.462352-1-sanman.pradhan@hpe.com/=
=0A=
=0A=
Following review, v2 moved the range check to the core and split the=0A=
series in two. v3 is the rebase that was applied:=0A=
=0A=
https://lore.kernel.org/all/20261130162451.341453-1-sanman.pradhan@hpe.com/=
=0A=
=0A=
  1/2  ae35ac13e1a5 nvmem: core: reject reads and writes beyond the=0A=
       device size=0A=
  2/2  7d30099b8b78 nvmem: sprd: fix out-of-bounds read in=0A=
       sprd_efuse_read()=0A=
=0A=
Patch 2 kept only the read fix and dropped the driver's own check in=0A=
favour of patch 1.=0A=
=0A=
Patch 2 is not touched by the revert, and I think it should stay. It=0A=
fixes the stack over-read on its own, and it is in 7.4 and in the=0A=
current 7.3, 6.18, 6.12, 6.6 and 6.1 stable releases. What it loses=0A=
with the revert is its upper bound for in-kernel callers: a request=0A=
beyond the eFuse area would make the new loop read blocks past it. The=0A=
old code also read an out-of-range block in that case, so this is not=0A=
new, but I would like to close it. Once the revert is agreed I will=0A=
send a follow-up, with Cc: stable, that puts the range check back into=0A=
sprd_efuse_read(), as v1 had it.=0A=
=0A=
> No cc: stable?=0A=
=0A=
Yes, please. The check is in 7.4, and it was released in 7.3.11 and=0A=
6.18.71. 7.3 has both affected drivers; 6.18 has qcom-spmi-sdam with=0A=
the same size registration.=0A=
=0A=
Two notes for stable:=0A=
=0A=
- In 7.3.y and 6.18.y the check is in nvmem_reg_read() and=0A=
  nvmem_reg_write(), not in nvmem_access_locked(), so this revert will=0A=
  not apply there as is. The commits to revert are 90c6e1a2854d=0A=
  (7.3.y) and 938f9d89866c (6.18.y).=0A=
=0A=
- I think the 6.12.y, 6.6.y and 6.1.y backports of ae35ac13e1a5 are in=0A=
  the stable queue but not in a release yet (queue-6.12, queue-6.6 and=0A=
  queue-6.1,=0A=
  nvmem-core-reject-reads-and-writes-beyond-the-device.patch). Could=0A=
  they be dropped, please?=0A=
=0A=
Dmitry, thank you for the report and the fix. With the revert it should=0A=
no longer be needed for the regression; I will leave it to you and=0A=
Srini whether to still take it.=0A=
=0A=
Acked-by: Sanman Pradhan <psanman@juniper.net>=0A=
=0A=
Thank you.=0A=
=0A=
Regards,=0A=
Sanman Pradhan=0A=
