Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796694926;
	b=fBJh5GdkmFxAFNahTcJZhpB/PpSx26293LxojgAY+xz+ZAsGwQw1zMGNpYYw8vScCik1
	 UEFlQ78V+cYjKDYV4VJrcVnBpozrCNBoVgjo/sn3zBJtdo8IBKsCvAtTCyEQk/ytjDPfb
	 FmNd8a6akiwVrUlDHdgmATIWD6DiBpNn4wb8DIVxtwzMb0bxHB9EsBPl8HH9Z2Co1KJ5K
	 4pccIowifwfDL0SXsROaIqh+LILdu0tVaeEVSfTtKoIf5QDD2bmm7Cm0JFbgAXTsvctY9
	 hrUsx++B8J/Qc1Zr6iKjzJRlFpWm0hTWxn6TU+abF+sm17MisCL8MYSE6ZULuGnBwiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694926;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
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
	bh=okKHKLf26mU/NU6ZyjwJZEoFxcSYK3Da81GhhM/FcBc=;
	b=Oc2ROAgrFzwjggg0r58UgM127yqba4XKOnFZDlDOvf7yMSJG3ChN7kQRyQp6Oe29XpGX
	 PqZXdTYgNUq+Z4c2eDjoNBWSrricW3jK9RnrYjSL9JPVVxxBxIJO1eQDj/WwX41g6B0oW
	 3D4+ycoAXn42W5jbEjxsIILNCoe9SMP6tN77A0emfZR9sTOYepMTdkSO9ZRIu+nxXWBnE
	 iRFiCkvk7/s5DWfgaG0jF3xwddh+JPheD98AzYGRMMQJivhKO9K5gwF8u+6iKuanBTDbr
	 trZk2Cb3NuXtG7kwkeVVWIK30kVwRBiWDPCVKVk/FHouN3gseuhcJ1AOchTMxRi2dew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jBa28WpE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.2
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012002.outbound.protection.outlook.com [52.101.48.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FA65606A31D;
	Tue,  8 Dec 2026 01:55:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FA65606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jBa28WpE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VJmN5Uih4aHgTViJSGHkxKNfh0uzikZO9m/Dx8/awJ0mH+0bZ/7O6UN5AuUlwv0xcHYxz/7eEVEsmq2zUqjfR1iW1JnWYu/JU0yfpHSjVVGOJ4YgVl1qcGoPQD3Ap82cj7ENkeNxIX39KU5mRt39yyWmVeXsVA1+qjcscBvWGDhS36TFmtCJa6/qibtYvKDUvHhOWN8zWPCKmsN6WB7oN758SZA57C5EnSWADANRweZLvmWGGszgfS2Z9bpp8F9QhLsiWYbR9mXLljjDmts+k/ljXuNnnWG6hqFcWJOD2VJo3jLGiI6wkHuhCg4QERZcgSzCR0awSKi1ASFz0keJZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=okKHKLf26mU/NU6ZyjwJZEoFxcSYK3Da81GhhM/FcBc=;
 b=xKL7k3+4KN5ebpRGX8kX1c9+PC37pIT/ZqPtqKIvHl4IRGZsJB2De3O3+oVA9bFvL3RCv9Ani/vrlz2WIVfEU4KZHq/tZj2/JdJbF9GmCQ0N5irL/peN2/Tg1Yi2B4jKBJrSR6AFu1DJ/aqamkIkTy1LgasQnYQqZuZqX7pWz0tjfUKNV3vI61aXrpzmWaXLhDrAciZ/h1wc2A1LPtrITpE7bkUoMFLeIsaOwr+QUYwSUBYxUOmMEsW5x4jqYBL6t+oeEcKsSaxC0IbY7VTjcSYA5ci0T1dC7n3CTySoJm6uO/o4oQW5cxaNapaeo8ddkLsuki9NlM0YcNMm4SbAKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=okKHKLf26mU/NU6ZyjwJZEoFxcSYK3Da81GhhM/FcBc=;
 b=jBa28WpE/iTScbUWcWS58BTRGFbgOjlYN1AgkfVT4tQCc8zn/cnhGxDiK8yBsXpsoroBzK9ByxanuAhNb2rjaB7tMtsUtDXvWEKtu+BW3d5To+XhmVPvY/0f9qJU9vcoGHGLrQUbR7cqu9CSJYNcu8pea45Q0NmQ8hwqYxlTsM2ryWXyYJPHPJ8XTHvZBPbrB1QheoAyD6JVUlSg7OL+TGgedLroW/e4zo6gt3Lz6IcvHpskdZnIZZmfD+yKbaG6+YRnAWMLA27+8QuSnTlQzwTbYIC9ZpWfLj3OgdBaW6SQGKh2G+k74MlTGW5wmBCzX+RLlhkP0slKlTRBRVj7ug==
Received: from CY8PR12MB7290.namprd12.prod.outlook.com (2603:10b6:930:55::13)
 by MW4PR12MB7335.namprd12.prod.outlook.com (2603:10b6:303:22b::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 01:55:18 +0000
Received: from CY8PR12MB7290.namprd12.prod.outlook.com
 ([fe80::a8ce:7b9b:3e72:d1cc]) by CY8PR12MB7290.namprd12.prod.outlook.com
 ([fe80::a8ce:7b9b:3e72:d1cc%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 01:55:18 +0000
From: "Qiuxu (Leo) Zhuo" <qzhuo@nvidia.com>
To: Lee Jones <lee@kernel.org>, Borislav Petkov <bp@alien8.de>, Tony Luck
	<tony.luck@intel.com>, Doug Thompson <norsk5@xmission.com>,
	"linux-edac@vger.kernel.org" <linux-edac@vger.kernel.org>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH 03/14] EDAC/pci: Free pci->pvt_info on instance release
Thread-Topic: [PATCH 03/14] EDAC/pci: Free pci->pvt_info on instance release
Thread-Index: AQHdhn/oyAkq+2LPNkKPchpkS6yvkLdSYSLQ
Date: Tue, 8 Dec 2026 01:55:17 +0000
Message-ID:
 <CY8PR12MB729086C5B8F002B415C1E9A1D1562@CY8PR12MB7290.namprd12.prod.outlook.com>
References: <20261207191843.1919506-1-lee@kernel.org>
 <20261207191843.1919506-4-lee@kernel.org>
In-Reply-To: <20261207191843.1919506-4-lee@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CY8PR12MB7290:EE_|MW4PR12MB7335:EE_
x-ms-office365-filtering-correlation-id: 648c1547-65b7-419c-ac7e-08df54ce4f45
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|38070700021|10067099003|261102123227099003|56012099006|261026121527099003|261021121427099003|261009223027099003|4143699003|11063799006;
x-microsoft-antispam-message-info:
 HrmKQHWZ6jxEnL3MrIM7cgiB34k+4bGf9pbYc62rdAd+5+g6OukKiyZt3zWsu/qGzaUVX/VLYfCrqTP5ZMosLGmhA4BQI19eqzkDaKHBP8HbAg1nKStJeqj+ohCRIO3k557wob3n+rLin6rOILjvsVTliTI0giZ4ZLbFH35OEHP0tLKrwkEEGPohoOSUjEuTc1x08UPl3nLzTQil99T6gmGx9J6k3HmCwWtflfw+6JKVrShxOQE1yXPNIG6urmlUfIjKbwpKGKw0ekNcQlX7qU/B023XPA1PeOGA5u47MDWQlaBno+QhVGMAHCknIb9xsUalY7GQhc3bcevVqSMH85ByYi1bSUSx4RbIRs+K7+FUhs9fJDBQx0GcOEFpgQf1Jg4WTgyksMAPT6BzJLWctEtHnSwNoLUiWBIVv4pM5Evf3AI8C5o3XaO6UOCtxcqsyMEK6FTctWJW13XHyQZuFwuEWw4rluVmO3BilFlveAiWEpJhEL5fbd5DFqrUPTX0Km58ae8Hndc2ebXNsSdigZrHxh0S8rN0wOHqJ1PDQwv/27FmKuNkRouQj6WVbcFik+v3y+F45Kq3IbvcYJBXG8t+aaQC3lf1Df7cEr3crSnNR0RPrfMgikoiywWuz67atSPtzcmdPJK/cCMtCROg8msu+omJusgOyIiqNpTPfNaD7jG0lsryzjkSUeBCA2dW92RUBvQqdqX1xrr6imurkS7c0OMMXhgR3jtmVaqVYSs=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY8PR12MB7290.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(38070700021)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261021121427099003)(261009223027099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?4Wyi4R9SzljOFeLw71OLI/qtBWuAylQAvB0yjoQ3hz42c4c3gcRxXaPTmlge?=
 =?us-ascii?Q?LWzPMUlK8ivcpW/gngb1zOL7sx5k+phpN0x1mYq6rNOMo63Z2E2NXWnstxwt?=
 =?us-ascii?Q?HVShvbrdZDFCfJm/6EtIx3f1+7yjVAx1nvWJ/Tgond0zHzKjdlcY8NYobPmi?=
 =?us-ascii?Q?xsWlRz7hEgkBeyezQ6Uw80cj/r6oHQSMMrrfIqM8PiWvdQOn2xInt+GJoECL?=
 =?us-ascii?Q?RxKFtAUi8zROfiMrKJd+EhkF7m41rmIkpjpeH63hLJaeR/lxy4qmVcNeDHAo?=
 =?us-ascii?Q?r0Y+O550h/JRL734VB5k9ebc3SeM+Zukfekr+PthnkoUcLWFwvFcC4TO/BcP?=
 =?us-ascii?Q?nClbswa28CUjb18iPBTBZrKsQLTJ/Q9U6jLCbjXBav36kX/9aGQh1ENf6xkf?=
 =?us-ascii?Q?2z7KbCSDqUkNmUGEkzM1tQDiVjmtHireXmR4fZdESDO+ozmVIH1SK7LhGZxR?=
 =?us-ascii?Q?0BnjfZgSnxqe01QXa9r9KNtImdow4zvWD8OGzpdbu06mRiCz+r17hznndMOe?=
 =?us-ascii?Q?zfaQfnm67KMh+pUZ2f1c/41RwAbxOsVa6LIkVPaSCi90NXKEeltlG/I1//10?=
 =?us-ascii?Q?/veeLGg4Fbaw1kZdGMH/nhGOzB6g9cPjscNfzafqc64iZwgRAvBI4Hi+wd8r?=
 =?us-ascii?Q?YLhfbx4fECWmur7cWYBAwMcn8k4BX6bfpHWe51+yHYUn6NA7jaaggTQiDzd9?=
 =?us-ascii?Q?bD9KiLnjPCfxyzBlIuQq61zckl/Q1wKLLvFjV7n1qdwT+6ngc1WOK7y432Ci?=
 =?us-ascii?Q?Dbj28noOnEn85otFYRBXdyVRvmp3y5g28SgUfdrgvMWVi0hV6gIBwlCIwY8s?=
 =?us-ascii?Q?fYSxhtzBn6x6sfz3eREHVCxbFH3ruqy5LrFYg4Gq1ERJq5ttn5Qdd9T9J1o3?=
 =?us-ascii?Q?wV2AZEY4d/KUGyhpXpOGnjHrX/ZaIXm/O2TIc0oIPAO8biKse/JZTCKQ4Gy2?=
 =?us-ascii?Q?+8SMSMo+eBPDKADyD4opKETNsH6EX+eC02kJtNATqNEh7ohmGnEaZ/zmvqmn?=
 =?us-ascii?Q?qscpqBJKp6KNeT64Q+GMfcp3COebAVDMEZxg/fkDDGzSWC00/x69p4EoHlH5?=
 =?us-ascii?Q?I8hkb9DYEGYf3wJ4YdleEE5cmszRL9yh4HtXaIbhjWeF9MUi94mGPlc0Y4rs?=
 =?us-ascii?Q?z4t+Jqj42GnKxUWzQrc+VDgiVRUfkcJ3Pxt94C6GqHn56OvKOQXjiuva2qXf?=
 =?us-ascii?Q?d70nDrJO0YF5c8f39vrN+VUQdZGsW541zHqGe9VxWcr3Xf5ZKWKTs1Acl2R9?=
 =?us-ascii?Q?yMw56uzkfUFee4rFE1+M4sL8Yb4HRvSNaTwh9gfbT01tXySX2El04H7bewGS?=
 =?us-ascii?Q?Euodyz/Uh/wov5SeJbBzTC6D3HQjfaotcV9UPs4nIDRUdS4gH0RqI3tZHFgD?=
 =?us-ascii?Q?/SK0/M9js5PesPmHD4Uu8BqGhJAyGcCfWxkkQ/AzddEnemlk9ZNsLn3bt05c?=
 =?us-ascii?Q?up01N5TQ2xRDkVrSIUsh48tON5Ps5cOzxbr3a6aUDsajGDOqPABYKhLzmCtk?=
 =?us-ascii?Q?2hP0XaG8h3rziBWsspiwdXDTd06EHFAQwxfhxKBUpU7ZiaAGWa8zKkl/bPvF?=
 =?us-ascii?Q?MvxL00p6lR9okEEKV7yrfxTixtiNPqaq8oeXvfx1gxZ7tcpzwM93ZP/Vkl3J?=
 =?us-ascii?Q?GjFm0p9hpDp8JbaRa7of4wS9ZEDGr9MiNyYt2P/QBp9RuStPnKWo5RHbvG91?=
 =?us-ascii?Q?Cjrmz9PxY3yHJcnPompUMOUcPjVR9FkZRlHyat4B76LaIWB2?=
Content-Type: text/plain; charset="us-ascii"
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
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CY8PR12MB7290.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 648c1547-65b7-419c-ac7e-08df54ce4f45
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 01:55:17.8829
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 2nvhsg/BIoBXYdyawvl6Dag6hAGxyBF2vGGTbrdzzzA0fLL8pXavYbM8AAR7rmoAg+A+LGEgS2zcbvrO2BZfBw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7335

> From: Lee Jones <lee@kernel.org>
> Sent: Tuesday, December 8, 2026 3:17 AM
> To: lee@kernel.org; Borislav Petkov <bp@alien8.de>; Tony Luck
> <tony.luck@intel.com>; Doug Thompson <norsk5@xmission.com>; linux-
> edac@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org; stable@vger.kernel.org
> Subject: [PATCH 03/14] EDAC/pci: Free pci->pvt_info on instance release
>=20
>=20
> edac_pci_alloc_ctl_info() allocates pci->pvt_info separately from pci whe=
n sz_pvt is
> non-zero, but edac_pci_instance_release() only frees pci, leaking pci->pv=
t_info on
> every PCI EDAC control teardown.
>=20
> Free pci->pvt_info in edac_pci_instance_release() before freeing pci.
>=20
> Fixes: fb8cd45ca39b ("EDAC/pci: Get rid of the silly one-shot memory allo=
cation in
> edac_pci_alloc_ctl_info()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Reviewed-by: Qiuxu Zhuo <qzhuo@nvidia.com>
