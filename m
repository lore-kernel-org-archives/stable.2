Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796694192;
	b=uO2IcamMRkVWlQ5spvOkQsJ5LPrjtSaMajZcx4TPG5gOPlfZVIrqZx0oHaSfCl48tjuH
	 Fcdv+9yW5QPbj1cX9cloqUVsGrxmvMX2m51hLcPalnIlCP/mS+dbAwxrqZWKcvIpZwS3s
	 R9DSsz4K2Pn+Afs1XBQhdEjuAP3TcKxodBOnbrBtUfRA0BkAvK5PM6BFAARBTwLBpDU9M
	 IpGWMxwkmcafmXrR1x99j29mu+YottSLTZ2qvaWA+U2OKyW+ac35CENXXxlWVwIJzsrtb
	 GTkyTsw2p8jer9967Gy2Du8rLQ/z4Sk7R0JEwNo/eSNJMs7ihw0/sNUt4p4UvjSGxnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694192;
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
	bh=lcQ1OoAEsBYOXd0eiL4EwL5BPcD0t0EBAQVLsdzCAzQ=;
	b=lH7Xef9f6LwqQezEoUgGyMqVvRqqKwUx3tg2Ea4WpBKX3YUcOi1BNiKpgKPKom/NQBDz
	 jQmiiYP1wFaPb5HErc3Z+glOXz0k0NPRCX5EKWcAA0qJ9FBNlRJ/Jro1NXo8YW569iXrg
	 FwGNMs/aAHwt2Wl7VX3YZiwcTCxpDbJzgUDTNoSQsyGVRPcQXnAQnDeKQBBeS+ZBBvJLX
	 PLSmqRNfZGbpEMYQGV1zrJgj7oIEBNcEPqrV9O/ZKkS7VvlWuaRl6DWfHUiXcG4NGf9iJ
	 yw8+vGj01WVTERy5uBQmtqJnK6It5W1bGeFNOyMn/AV6SW7GnyGutEPy5GThAtM050A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZQMdZjH2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.45
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013045.outbound.protection.outlook.com [40.93.196.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED587606A31D;
	Tue,  8 Dec 2026 01:43:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED587606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZQMdZjH2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eCs+Vixl8iXJPw0pnNyy/1yD0JFu3bCiRf7ByC0NIma9EpGXfbBzCQWiem7uCAYIhPH4MZbl1XqC+HxhZSSXIhKjnnUscOf6qBvINWDwVc+A5W5ITc9N1RkYSrdIHzInAa8NcawYdIQw7dG8gVkqoVmBxb0+ApGxSAqJ3nWm4M75alkooTquSIVLml1NZTLO+ZcwQlyRRRS/q7ArEI9dZyYb+PGl2BpmqVxi4L+ctqFI2MwVGleehI+dcLjMs+2PY8j9d2+nergRykQtdufJob27FUHJSFQ4hGb9X4dF+gZM86RprVSA3uwFD15i5LafHPvqyETSDmlkSU0zgltKWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lcQ1OoAEsBYOXd0eiL4EwL5BPcD0t0EBAQVLsdzCAzQ=;
 b=M8+M2U5ZJbG4kyna2fDdXXkNc533NGNh01PD/Or9q9CFhs/sOkRKbsNBrOzpRP2096VsNgHqFzYks86+3cbbv4ncywt4atHAgoz3KzF6jtg2t2UFCjLlpUXQ44GfrHCVYiyUA2duBJ/Kixl2R7M0GMiIZQS01KVLy7AcMwBS9GMcCEIhKP7d44h/MvfGsVTdKPOILCIvZHwZvCEJ4/O2KWHIb0CGf8TR5J8SGwn09kCbPxiKWtfLD4WmTF27e61JtUXqznu9vm9lKL5sJu0dOLVHJTHbjIx3WQRox7VtTGZdtW+gcChLSYz2wZ8nTXWmVxloaWKn7iHvtSIJ16QQhw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lcQ1OoAEsBYOXd0eiL4EwL5BPcD0t0EBAQVLsdzCAzQ=;
 b=ZQMdZjH2hvTmngm9zphyEfIf9EgBx6GTuRuLdPUEs9FJ+eSS3DIhKcPITA5BTNXoXrvStVs7bb8Iu1dMaHKLReaB2FfQ6MBdXjt7Ht//oKCOBBaZEZ7E1T9LEhV7j4k7UOm7sfGk9KMR/2DTw5+CTPqTqk3eyEdzYQ9XR1bdvWJif0E7idZCuVQ5JL0zGPrT0xTvqLVvfRlev3arm/Nss2gpbc75Vp5vC3omCEF4Djx6ZZjlAyiSN7DlQROPCf6U0Wv2cggxUf70WNpTx1kLHFWRonfa45l0Z8A15PUrYfTtPJ6vABH36BNSNctXHKrVxHBHiNGw7U52XzSvwPcPHA==
Received: from CY8PR12MB7290.namprd12.prod.outlook.com (2603:10b6:930:55::13)
 by CH2PR12MB4168.namprd12.prod.outlook.com (2603:10b6:610:a8::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 8 Dec
 2026 01:43:03 +0000
Received: from CY8PR12MB7290.namprd12.prod.outlook.com
 ([fe80::a8ce:7b9b:3e72:d1cc]) by CY8PR12MB7290.namprd12.prod.outlook.com
 ([fe80::a8ce:7b9b:3e72:d1cc%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 01:43:03 +0000
From: "Qiuxu (Leo) Zhuo" <qzhuo@nvidia.com>
To: Lee Jones <lee@kernel.org>, Tony Luck <tony.luck@intel.com>, Borislav
 Petkov <bp@alien8.de>, Qiuxu Zhuo <qiuxu.zhuo@intel.com>,
	"linux-edac@vger.kernel.org" <linux-edac@vger.kernel.org>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH 13/14] EDAC/i10nm: Acquire common PCI munits before DDR
 and HBM discovery
Thread-Topic: [PATCH 13/14] EDAC/i10nm: Acquire common PCI munits before DDR
 and HBM discovery
Thread-Index: AQHdhoAcLxL6bz02WkmN/xhCPrYs+LdSXa6g
Date: Tue, 8 Dec 2026 01:43:03 +0000
Message-ID:
 <CY8PR12MB7290A800ABA6BDE72EF5A744D1562@CY8PR12MB7290.namprd12.prod.outlook.com>
References: <20261207191843.1919506-1-lee@kernel.org>
 <20261207191843.1919506-14-lee@kernel.org>
In-Reply-To: <20261207191843.1919506-14-lee@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CY8PR12MB7290:EE_|CH2PR12MB4168:EE_
x-ms-office365-filtering-correlation-id: 335da309-c0be-41da-b4ff-08df54cc9957
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|22082099003|38070700021|56012099006|261028144727099003|10067099003|261022105027099003|261026140227099003|261021121427099003|261102123227099003|261009223027099003|18002099003|4143699003|11063799006;
x-microsoft-antispam-message-info:
 xN+oUV9YgUpL4Q6IHuNbXT5EoZpnniAUBQlL0Mlyh2iwiMHAn90dVrJ+5I//WxG+Z3gnj7uO4WxZdz//xfeBbsaPf3mInb9t2TyCAQBz/ZSGW73WR9CYANjXclO9gCyhiSjqXqaT/0aKOwKLf2AzCBuS6zxrlvtDYDoGivE5fKUZP/SdeNifoKK7NfxSt2Zxb1YKLH+6NqhFI8Vu6Phr1wJPjUUBugKGR6rz+JFUuqAwWlvGZZrK8aICdVrzjNkaPzyqhb/Qu5R6ApcEd84z+KVHjJ4VvjLFwXd1o6jZaplQKvYYcJMdIvB0IDxjdlxgL2jz+N5+KQcNJ53K+EAhwMTZMeaNWERtgY0WYK5WiUhEGchESVkOaJoCou+bopzJxNLkpyjEn27zvEUttoIqQ+EkId0ZLdeLgcAPi39I9IzazBggId592l43R7QAk9FHADBJGjJfrGk8/SxohyA92Bp+30t/AValH1x5Y4BmnsMGiyqwuJjOQiVou8TvGGNmQ5kEAuYWYqLodhpn2lSk9TKvHvSasu4fbWHOkf5DVEg7XsAmzop0DJuJuel1IyXxO5rtwYSB5w1SOIrKO+l2ZfBuaWduWkEqfx8kYNbJm6Mt9+2OGLxmjvf1tJZxaj/MmzwX8z63B6s8J1nCoPuVyN4eN7fhvZg+jRydziBKXn6WIS0rAFmxSehI4uH2b5tUPSVTCEE1m9TZoVGzdy30d5ZDT6iXUQvs4G5GVRGXMRA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY8PR12MB7290.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(38070700021)(56012099006)(261028144727099003)(10067099003)(261022105027099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?p8q+B2Gan1q4m0mjcAC02trsGREuIiTxf5UD1lLWg6qex+2GNwvg96zXAbKi?=
 =?us-ascii?Q?dOc8ge/avNuTwFVe//zdiByKRxshq6EmnpWIJ4QnCfy/6i+XOW8sIgKGfytU?=
 =?us-ascii?Q?dq4jFW7Vom8nmLuDa77+YFA0LHb0GGJP/UgfVlIXv6is+CgR0j89zk2H+eBi?=
 =?us-ascii?Q?sYJnQ68+n93QEZDR898SihWUTNTAg5loiGQBF+gz7gM2PJCfFKdqKWRzALZo?=
 =?us-ascii?Q?m2yC3EP5w5QD3OQQ/4QDL4Dt85E4iX9yrXpsF0pwf8ihRiXTHV4JmMpWWpSj?=
 =?us-ascii?Q?nDiCL9dTpUIgnC4Fs5jLEra8ZW71l7udrtyhMbI3V+EpoyeBFJC4XWbxLqrd?=
 =?us-ascii?Q?Pi9I3YvzAwLw8govLUX4noYgl77MQfxQGBoDhrPy+XPa78rCjnKygh30Or+m?=
 =?us-ascii?Q?sJ1yrkjxXE7Q4n3vMvrIBzOPMhTRjfjHwj6/+ntHd2Yj4CVI5gf6j7WnX2fr?=
 =?us-ascii?Q?+nUANm8Nuppc95ssPJ4iUnLeAyFqgD+oRCMxNRsVaVGb+LOj7qpMy9GSrB5A?=
 =?us-ascii?Q?/5Q2VBUXHfSEgiLm/lC2ZF2VPcMjd+DA0FDuKYRUnMRjxiwb0vjsspEOqtLa?=
 =?us-ascii?Q?qymS9BDgD0DaB3T1EuonXxR4tsyk/S7uZ6zWZ3mS0s5hFLsivpgiMlK9JwUe?=
 =?us-ascii?Q?FQ4cm7Cl/sXa5hMj6xmyGDjwfwFdjO+lVu6BTfTcw8gEued88nRPP7Fo/UQw?=
 =?us-ascii?Q?2Znq1lRVcFbvwMopkNU1ccbHEN3rzPp4akTD/rjA+gI6H7bdpYwbaYkSa35R?=
 =?us-ascii?Q?+bnkLDmU6YUbe2MPIE4CdxL5FpctRrHFR/txPIevCdKqb0Ty9UBoU7IpNqoy?=
 =?us-ascii?Q?0Au7ASJ7hBYBJi4FeXmBDQrGs5qs1WSF3pKWpfoYCEauh/mWKvSpKO7sIm7r?=
 =?us-ascii?Q?v/EoU/vksQpANQfBvrAirznA5t+ZC/DwMdqvJydD+6Yo73GcqJoNi3FOYxGP?=
 =?us-ascii?Q?1i88eYi5glVBL1ihQOKE+MkNGEzknc5lmoQvJVZE5bNlVtG1U6Kth6IVzxbK?=
 =?us-ascii?Q?o2g8ma4l9FB2+M5UvE5WtS8o9BotUQqryrG9tcZ77JMoiAFSWpfLl25JIdjI?=
 =?us-ascii?Q?/VD82QToORlvSSH+uR4FOItLEj+LawC8ksPi/mBYgMmWW8U04ljZc/jBA4YE?=
 =?us-ascii?Q?aKEYlRwwXcjVBt3YJs44mIDoVjJx43czdxR0lwxWlMfIg7e7cZWb1yIM9thM?=
 =?us-ascii?Q?FQrozgxxARIn6xrSDKlGzWhEvX+4cqQzMwT/kkELZdW6CBV2l5ru6/uX+V4b?=
 =?us-ascii?Q?Eet2g7aHuZWLM2dJRp1wx8O5I/4wpgo/mN+50tFa9scDP15qij9DKyoCuP5k?=
 =?us-ascii?Q?+O7ooQuR9AOAMJe8Cdf6aKYABEDfOx4aM0b5hsN+Pz3rCYUIWfAmXO3rEc4/?=
 =?us-ascii?Q?ezHis0eMyXJAQncnv7md7ExYqdGSCkeKTTSCx1A2q4FFJh4wlAKJ1Qw8awAU?=
 =?us-ascii?Q?ZF+fmcZ/ckauL2i1j46dpEqPKPHjiPMtcTphXnHWE5cTeUffkPVSwhUpWsKl?=
 =?us-ascii?Q?8FVzIpA+3UdQSfbGf7HOJVWamiKx983v4cYRlWy95M1/DABVmpaTZY8Y9wAJ?=
 =?us-ascii?Q?mRoGsQQyH7YKpP2AsNO664ICiCEFB9uxtvZuQx4eZcO7Tanw4c5O3/HA38fQ?=
 =?us-ascii?Q?R/hsEXpjFc4Z0g+7OvGaJX+BezuBjRO/QjA+ZURSQf22+ji6Hxr9akghlPPQ?=
 =?us-ascii?Q?oGXausrt/BPMsdZquby/QAR2FQWkWmP0/o2Q7g4O2i2D6dHx?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 335da309-c0be-41da-b4ff-08df54cc9957
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 01:43:03.2537
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: +deb6onm41sv0V4K05nf5XO/61JRdYTEzy01gFL8ihkanhQI+ttQyWdBZkSOjim7hJ+8mydtXvYgBzCHNp9oww==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4168

> From: Lee Jones <lee@kernel.org>
> Sent: Tuesday, December 8, 2026 3:17 AM
> To: lee@kernel.org; Tony Luck <tony.luck@intel.com>; Borislav Petkov
> <bp@alien8.de>; Qiuxu Zhuo <qiuxu.zhuo@intel.com>; linux-edac@vger.kernel=
.org
> Cc: linux-kernel@vger.kernel.org; stable@vger.kernel.org
> Subject: [PATCH 13/14] EDAC/i10nm: Acquire common PCI munits before DDR a=
nd
> HBM discovery
>=20
>=20
> i10nm_get_ddr_munits() acquires d->util_all and d->uracu inside the per-s=
ocket
> DDR discovery loop.  On multi-socket HBM-only systems where no DDR IMC is
> found on socket 0, i10nm_get_ddr_munits() returns early before populating=
 d-
> >util_all and d->uracu for remaining sockets, causing a NULL pointer dere=
ference in
> i10nm_get_hbm_munits().
>=20
> Extract d->util_all and d->uracu acquisition into
> i10nm_get_common_munits() and run it for all sockets before DDR and HBM
> discovery.
>=20
> Fixes: c945088384d0 ("EDAC/i10nm: Add support for high bandwidth memory")
> Closes: https://sashiko.dev/#/bug/linux-533d6f06-1399-4901-929a-fecdd282b=
253
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

LGTM. Thanks.

Reviewed-by: Qiuxu Zhuo <qzhuo@nvidia.com>
