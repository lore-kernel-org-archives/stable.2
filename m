Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797259788;
	b=MWirtGrGGO1cVsr4FXaEsNSSBVpq3WwzpNyCta+nFSZWm3kn0RHU9T19UO2kGI/GQlm9
	 glWDX/fQEZn9LT9gOstFLtPOv2Z1AHoihoLI9sgJ7aSFfL15QsD0AS9oPv9dZhlJmG59r
	 RVxxGWbJqF7h3xJMhHvWPnpA0vUfLzRVCsfJ8ghKFFZ7YvXZQudb+dzyPBeKzUhyDlYzE
	 Gr3ct2yU+lyuYtkeaC64WO6IYkGomYle0kFRnAH46kW8od5rEw4V3iIXBUkz76noVaQ8v
	 pKVCPTl/Espi4/FHI6UuQcSmPksy2mTqH1hveR0/QKZiV8GIZ/MaIQqZFZcifdIXvGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259788;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SharedMailbox-RoutingAgent-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=kmwbiZygY+aUXLxm312Z/BQf3heixCzyd6uHm+4a7lY=;
	b=BrDHkWzGHrd7aMFDgOlU8Ii12b5jNbHLNA5uVjRj8SbFBilfkTcmCDGcwNum9a+KHzAo
	 eiR/A98dv3t0fVWCVe7pRM5zehGzHhW61ALPvGxMESrTgzaCb1o4v3kVqrtPx276oYfBH
	 7v14jCEGF1QWUjBVwHmurbjoHNJh1ymooUleG5WhyikBUIEiSGZPAWWEnmaQmrogn/7KT
	 gyW1pfnNskTMS45y8565OAcAeZkaNhIP+B3pcO7He9eiC8SJP0dZulTFU3K/4B29ukwj8
	 067c7NQnXSXj8MlW7QVdJZE+mH0gpNjEut26CE9rX14SVBJHZS3OS5p1RGjHQ/6RKCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Ze77h5N9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.7
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010007.outbound.protection.outlook.com [52.101.84.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00AE96073C9C;
	Mon, 14 Dec 2026 14:49:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00AE96073C9C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Ze77h5N9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c2eWDKsKp23i3m4aHkXZd7C+aqk/0lKc6Zwf9Ys/evevOm5yt4/97DFGxdSvatWEL73Gq51X9JZHKUleYAcgnzmNt2qbjQrIHtn8cy2tXqXysVL7DDvLRtyy2ZHHIQYg3szjQNu+xVK/aTVFt90ESE6p5d7zZqLcLBfiI5BT0I0K7Pe4xyHkTKuyyUGxivS6aYZaf60Zs+BzEu8GkUJD+JKnax93/XfAxTq13GJ50FnfDWVjLlkCjddZDz08PNFdxN1kuvGB/HpeULkRoPG0PVBU2KtFMucM70ZPTSVBFLDJAYqNi4Lsv555STUOnIsShUNel+W1yXJGkU1+Nb8vbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kmwbiZygY+aUXLxm312Z/BQf3heixCzyd6uHm+4a7lY=;
 b=R4ogX0wl5ayc/+WuetojxEbi2e2LIlttOg1ULeA0O47rXL1DPc9yPKdlMz3mijND54iT/VAId4nVpKN41lr83S9+w1j8sJXztMJV1qDGXeAj0v2lXwoe3FmnZUFko3Qynz4HJH22gz5R2ztnnG0iSxlUgaqC6hNctQDNl5Iqh99N4NnVx8XG5T/OBH6SUfMEOWOX4qU048ofZxrhkg3oAyHDpyhOaxkh/2hLNX2kWcz5CRVWZ/1uZv8MOSTyFw2CJGdEIZJ736A4I7ZUVDd4QQD8V+pBd8MmSVYUzJYRde06dKMwSvXVt3Kd+8XBjmKqZ6FnhgG8eD5Tqk5uL+lX+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kmwbiZygY+aUXLxm312Z/BQf3heixCzyd6uHm+4a7lY=;
 b=Ze77h5N94sVqNDqN8N0gBWzw2ib+KxO3H5Zk2D9mmL33puUBxSLd8TevdDBUoK/i872F3fhXak+pUCD3N4aaS90q74uyuVZzSf0PiY0O+5w/G1YUkBGxdnWVkb0WAUc0Alv+E5P1Jv+dBZ+TYOjwNWQNhifByNx4OtoXR6HLihktqST89pg4MtMOwOW4KVPE2DL2GWuo4wNGAMJXLfdk0TDk9e9IGipN33EDXnG1AUGth2Lto0w1f6VBP+Szqnr1JoHdlNfZ9Xi5druHKi2MwksQenqmKpO2+pnqFk4ZZ/h3Uz+boDyNS15zjORFL2pTn3/gQPYrNHr3Byf1o/FdsQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12318.eurprd04.prod.outlook.com
 (2603:10a6:150:32b::19) by VI6PPF80FA4255F.eurprd04.prod.outlook.com with
 HTTP via P2P; Mon, 14 Dec 2026 14:49:45 +0000
Received: from GV2PR04MB12318.eurprd04.prod.outlook.com
 ([fe80::a498:2b5a:cbdb:d6fa]) by GV2PR04MB12318.eurprd04.prod.outlook.com
 ([fe80::a498:2b5a:cbdb:d6fa%3]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 14:49:44 +0000
From: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>
To: Abel Vesa <abelvesa@kernel.org>,
	Peng Fan <peng.fan@nxp.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>,
	stable@vger.kernel.org,
	linux-clk@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] clk: imx95-blk-ctl: Fix runtime PM and APB clock handling on probe errors
Date: Mon, 14 Dec 2026 14:49:26 +0000
Message-ID: <20261214-imx95-blk-ctl-fixes-v1-1-7470d3fd7879@oss.nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214-imx95-blk-ctl-fixes-v1-0-7470d3fd7879@oss.nxp.com>
References: <20261214-imx95-blk-ctl-fixes-v1-0-7470d3fd7879@oss.nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: AS4P195CA0002.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:20b:5e2::6) To GV2PR04MB12318.eurprd04.prod.outlook.com
 (2603:10a6:150:32b::19)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: GV2PR04MB12318:EE_|VI6PPF80FA4255F:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4b4dfe6b-5709-47f6-96cb-a003fa30f80a
request-id: 27354b03-8f5c-45d9-cab7-08df59f17dd0
X-MS-Office365-Filtering-Correlation-Id: 27354b03-8f5c-45d9-cab7-08df59f17dd0
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|19092799006|22082099003|18002099003|6133799003|56012099006|11063799006|10067099003|261028144727099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261026140227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	ZT06iiPQ3CVWktlDx1YhpnpuIPfpWdBJidR8wJTHu+I8AZ92IFf3FjaGYDT7yq2GUVDHKbrwrHy20kz7MHl6FzMksKuQK2NwFmQqdfNYG1JN4JA3xKpPKk8PY/qVWdHU+06aza0LjOhsw9kHKgLRlsRO9nM2Byi8AmYCopn++4g6KCeANve9xaxp2C358P95SyzApp8uNc98s+ALiJty6vw/+bvGJI6ArxTcZ4ieE3qZ7GJbAt76oD0nv5A4iP+JsWliSznkkHJMo2Xq6D11FGJKanJ2y4qGRxdZt+c9wRjbPoQ3jdCcXu2RqfqeUx++U3dKJxi8qZvVZQznrPZTiSaiidx9RpPwq090du66cQeS5oEKUjla5EsbdbjLy2TpnzYDtOiHltZRpODlVq3hI8/B1JnzlNPXqkSR6GXA8MmfObEijimZfHNTSBP2jmmh+r/m3/nJoD8W4AMrxWWedVfJO6nwUkuoDSSlpOJgJGUrOkZIPKSMVsceDpuPg3Suv9La3ZNZKV/RGvkNS8t03e2Mkf7vDdz3UI1cXgnmOGo9HoTg6081IqXI8ZAUNq6tu7F84ynu6RQFkv+rp1zGnoA/+p1MiCuN/xF0LKUIPMMUVab8RQb9Ri7JpSHgsV6T6u7xO7j1e4n944Shur+g5CFc23hHo/pQ8Z05jXIuQos=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(19092799006)(22082099003)(18002099003)(6133799003)(56012099006)(11063799006)(10067099003)(261028144727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026140227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QVN1R05jM2xhdFdZdUlsQ0ozK2x5OEdZaTV6WEVpZUtuNzJTS2VPQ01yRjc1?=
 =?utf-8?B?VGJGaWpXbWFqYjdHVjlvUzBSRytMVmZFNEpsSWkyMWJCaVlEYVhEYTVFWXJR?=
 =?utf-8?B?WW9xWkdRQlk3RVRWMTV6Q3dDakpGdjFOS29jKzVHVjY3RzB5MU40N1lMMDZJ?=
 =?utf-8?B?ZVg5d1dabjVMLzU5SlVoK3dqTzlJRGlBelZJV3FNS1F0dXdMdU14c3VaNmFC?=
 =?utf-8?B?RTB1ZFo1d3dydkdqR05nUCtFSHdzam9RVnd5bEEyWFVVM0ZlVVk0WWc5Vmpv?=
 =?utf-8?B?ejI0WmJNUHlLaFQ3QXlxcjdpQzgrSFNZOGZjb3ZOdyt0WFB4UTFDWmpoWHp5?=
 =?utf-8?B?eDhnekxRVHhOZmwva3ZNVWwvOFBGYnl0TnlYZDRCdkkzZEdtVzhJTzdKZUND?=
 =?utf-8?B?MXJhQys3bVlvNnl3R2hvSDcxT01TSVg3NUNGQWVjSU1ablhDczZsNldGdGZB?=
 =?utf-8?B?aHhocGI3YWFhOGNHNkdBQnVQb2pVbmx2Y0dXeld6OGRMSGRGQndzYlFBdURa?=
 =?utf-8?B?eXRrMWQ2SU9IVThIaFNDWmMrVlRpSkpydVNqdVhCcjhpVEpXaXowTzN5bEdN?=
 =?utf-8?B?Rkl4ZGsrVHpEbm92S0U4VDJHRDAzenk4UGZoSnI1bEZoUkV3ejBUYU9jK2Yy?=
 =?utf-8?B?SmYxNFo2dFdoSXB4UWk2bTlLOVl6YVF2OTZxakxvLytjdTVSNGlPMERMMXRv?=
 =?utf-8?B?ZlRYUzZkS0h6SkJtRWI5bVFScjZyaTFOdXA1bS9uTm0vM3FkNk9PdXJrVWZ6?=
 =?utf-8?B?bDd2emkwL3hjWTdZLzY2N1RnVk9tY3hacm9ESE9CcEpEaW5ydW9HcHd0RDZZ?=
 =?utf-8?B?bWJnbG54VmFtYkxVbzZ3bGlJT2NDbUJJRDQvR3Z3ZlVJSWIzZ0JqVDM4YmpB?=
 =?utf-8?B?a0o1MkxyVVRKb25Rb3ZuWkw3NzZJdDF5ZCtQVjZDQVJITXZ5TmYva1JZVStZ?=
 =?utf-8?B?ZjN2NDJtejJNK210cmhld2EyT283eDl5MnVuSFQ1aEJJTmxnWVc2VjhjSEVS?=
 =?utf-8?B?MHpGZGkzS1oxUkpPOUVlN0FQa2xybzhIMkVURThaZW9mZ1ZNdDBYRTBqZ1Qz?=
 =?utf-8?B?R3JGSm9NN0dXTWY0c1E3Zlk1dkJrdndicnVxYnUyS2o1RlMrN0s4Sm85Z25R?=
 =?utf-8?B?a0NOYU9NOEw5eUZJN2t5MzM2TkxnWlF6UHZoNHppbjhNRHpBQ0lVUm9KQkp6?=
 =?utf-8?B?RDRKWDRCeHhwQ2FTRmxSSnpDcGUwOWsvK0RuSiszZlhEMVFpZDNDUk44ZUdB?=
 =?utf-8?B?MXR5eEJlbzFvamcvQml4dm1pV0U4SzFHeFA5K2ZLYkhvNHJObk1UTWVIbjBv?=
 =?utf-8?B?ekExY0MzRU5RSklSUXNVbXNkWkRBekZJdXBkM291STdMc0dLdDFVZnpWSDhJ?=
 =?utf-8?B?blZuaGNQcmFzdWxSbmhLVE9uV0gwMmo5OFRDMFpyZHVKbHJjK21wWEpaVzdP?=
 =?utf-8?B?bGxUY0d6a04rdzhVamJlanpPU3hnUmI2ZUNaRUVoQ2EvY0JNVUF6Qm1WcnR6?=
 =?utf-8?B?ZTMyQXNQSkcwRUpNRC94WGpDRE9vOW8xcFNLZG92NFlPTHZPNUFGT2YyZjNH?=
 =?utf-8?B?L0tNZHVwSUhQUGFWR3FmSnY3MnRIQWxQOGJSRUtNbVpIb1l6eVEvYWRaVjNj?=
 =?utf-8?B?dnplYnRVTVFtU1VGMWc0RjFleFlJU0RFKy9STUNmdlR0UUsxVFdsaFF2bWhT?=
 =?utf-8?B?R1Y0c3Y3aVVhT1JYUzNXT1kxYWRpdE42RVlXd28yUDZPNTRkMEJNbjZteU9L?=
 =?utf-8?B?bVhrNWhNbDJ3emxpOHoxaWV4R000Q2dKMXZTZzRNRElURW0wRnRTR0IwLzRx?=
 =?utf-8?B?MjE3cVcrSkR2RzRUKzBPWHVLK3p0ZVBEYVN4N0hrbGdJNGpCbWJnN1BNQ0VJ?=
 =?utf-8?B?d0tYbmhKeGM0Q244bTJWQ2l3Q25WY1h6UUZ2clM2WjdNNVFBbTB5YVRLZ3Z4?=
 =?utf-8?B?ZWJaRzVkWTRwdEJnaC9QYkphZUpQYm5WNXRMSjB4emJMYmZkbHY1Mi9mS0tw?=
 =?utf-8?B?R2NCdFdkWjQvYnVBTWlSWDV2MTJZd0pnMXZIVE1Ua29RUWhxVEhOSDhoK1Rv?=
 =?utf-8?B?eDd3QVJUWjhmdEJMWm1ZRnpYbzBZcjJJZGF6SlU3SW5MUmFCcG9lRzYzRmxW?=
 =?utf-8?B?SFphcW9mMDV2anZNeG1yWlhTdk9oMkhHQmEwV2JNMkwrS1pmajNUbHR4SGcw?=
 =?utf-8?B?RnhtcG9wVUM5bVpXbjJLdkZmOVhwUDFaU05wZEQ0SU8ybi9MMkRZcDhyUU0r?=
 =?utf-8?B?TEsyU1VvdkJJbVQ0TmZNUEdXWTZxNUJISVMrajdOWjNGdDhyRFRCRVExMDdo?=
 =?utf-8?B?dGs4azA4V0dod0tnd1hQS0lMTlViSnMyc3pPL1pvMDBRNmM0b1V6Zz09?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 27354b03-8f5c-45d9-cab7-08df59f17dd0
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12318.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:49:44.8191
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mUFbB16RzjQWNGplvCLJILqN4I38yjzlsOoIqHHdMVN6i6i2TjQv1eGZM2tIuu9fkBGk5+DpBQZftwQH+1YW0w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI6PPF80FA4255F

imx95_bc_probe() prepares and enables the APB clock first, but none of
its error paths release it: a failed devm_kzalloc_flex(), a failed
devm_of_platform_populate() for instances without match data, and every
path to the cleanup label return with the clock still prepared and
enabled. The cleanup path also leaks the runtime PM usage count taken by
pm_runtime_resume_and_get().

The return values of devm_pm_runtime_enable() and
pm_runtime_resume_and_get() are ignored as well. If the latter fails, it
has already dropped the usage count, so the pm_runtime_put_sync() at the
end of probe triggers a "Runtime PM usage count underflow!" warning. If
devm_pm_runtime_enable() fails to add its devres action, runtime PM is
disabled again and the device silently probes without it.

Check both return values, drop the runtime PM reference in the cleanup
path and disable and unprepare the APB clock on all error paths.

Fixes: 5224b189462f ("clk: imx: add i.MX95 BLK CTL clk driver")
Fixes: b08217a25721 ("clk: imx95-blk-ctl: Fix synchronous abort")
Cc: stable@vger.kernel.org
Signed-off-by: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>
---
 drivers/clk/imx/clk-imx95-blk-ctl.c | 28 ++++++++++++++++++++++------
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/drivers/clk/imx/clk-imx95-blk-ctl.c b/drivers/clk/imx/clk-imx95-blk-ctl.c
index 84b6609343b15..d377273f2b6d2 100644
--- a/drivers/clk/imx/clk-imx95-blk-ctl.c
+++ b/drivers/clk/imx/clk-imx95-blk-ctl.c
@@ -394,17 +394,28 @@ static int imx95_bc_probe(struct platform_device *pdev)
 	}
 
 	bc->pdata = of_device_get_match_data(dev);
-	if (!bc->pdata)
-		return devm_of_platform_populate(dev);
+	if (!bc->pdata) {
+		ret = devm_of_platform_populate(dev);
+		if (ret)
+			clk_disable_unprepare(bc->clk_apb);
+		return ret;
+	}
 
 	clk_hw_data = devm_kzalloc_flex(dev, *clk_hw_data, hws,
 					bc->pdata->num_clks);
-	if (!clk_hw_data)
-		return -ENOMEM;
+	if (!clk_hw_data) {
+		ret = -ENOMEM;
+		goto disable_apb;
+	}
 
 	if (bc->pdata->rpm_enabled) {
-		devm_pm_runtime_enable(&pdev->dev);
-		pm_runtime_resume_and_get(&pdev->dev);
+		ret = devm_pm_runtime_enable(&pdev->dev);
+		if (ret)
+			goto disable_apb;
+
+		ret = pm_runtime_resume_and_get(&pdev->dev);
+		if (ret)
+			goto disable_apb;
 	}
 
 	clk_hw_data->num = bc->pdata->num_clks;
@@ -462,6 +473,11 @@ static int imx95_bc_probe(struct platform_device *pdev)
 		clk_hw_unregister(hws[i]);
 	}
 
+	if (pm_runtime_enabled(bc->dev))
+		pm_runtime_put_sync(&pdev->dev);
+disable_apb:
+	clk_disable_unprepare(bc->clk_apb);
+
 	return ret;
 }
 

-- 
2.53.0
