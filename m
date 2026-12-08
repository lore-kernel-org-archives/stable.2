Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796742748;
	b=fcjifHaumTC5m2fzr02gTzTlpZybcmWDY3VyIs37YrF8XLN5V7Ip2HVDm3zqXOBvSGdI
	 KycnrLnVyQs4V4m/ZK9QJLYV1C+CtARQcvZcwv7Ae6xCw4RZlWqE5Ryc+Og6KqKi+vAX+
	 AeGq/y18GNRHB9QnZT92WDt7AlrwASBWeH9ExSYA8BeF8njUmKYoX4c3Y72Do26hLmWYh
	 79Rjn8Kw4Oh9rnb5tCItkZoUi1zvItxsGZioX6Rxjh/27UmEfenCHT5IjrIqE2QE2WeHE
	 oaC85LBcaXButZq+eVZDMlftfJaLCqTL7gDlti1VPlnhuJiDI7Bd1H2jn57Uv6+ErSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742748;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=uX3H4J78I3Q5xyLXHCZ5Eesr81DzJDcF4IjT2UZ1qLY=;
	b=JvUSBQdmSXMRADhtqYyUUmOaJywsTiJqsYhCnbsG0eq7icoN71nJnYzhRTd6R+28q4wd
	 nuUne4oIr3+rtq49F7WvrhOAGbuwzcU2xVat8ZXlhPWFqTpkJsDD49a/ZinhHPU6N7Vae
	 SvWPoN8N2FIKC9Bj50Zv9JW4hU6JMqoOdkOVWS/goRREFV0Eq3PIHvf9BWJVAlTKELlnj
	 FzWEtwH/AUTIBPzy3zXZxF8iSZSCzYw+C1RWVb27pL6bLbi8R99Mue0uWOFwCZxH10fNA
	 hKaSr7+dtf0AAZt/cvK7PIRMiwQLNQaxGrDClzPJPi4RnQ/YGRXjBxYM5vFZoGhF7/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=JaPlVRJv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.37
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013037.outbound.protection.outlook.com [40.107.162.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67366606A32D;
	Tue,  8 Dec 2026 15:12:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67366606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=JaPlVRJv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Qjr97eHMY4sTMgzWg7N6zpa22s/+hAM3WCm1mz3rohvb0A8WMtEe4L3ivDXcKUeyB47/ef9PbT7kp7C6pPs3kG/R+iSSbIB3TnsotYx1mIc17EYRWP3Vx9IE9Hd7y2w7lPUfD+H52zCAyzOJRoRH1C56k95TtdjR8xdTvccAuaG/2R+m/E1apF3BRD8iP1uPXvwaIMyjFZ3Pn7g72wvwPvt46e+AzPm+cK8DdKPGMJ/nB+EHWf2g+R5jVF5sEZfo3ZGEqETL1XbITzhXM/yWaORI8ru2qmvQW9o/TZf6Mhc10s1is8x8Iilk1CMd8Ln5md1JTL9KSS5z5qwumGw8kQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uX3H4J78I3Q5xyLXHCZ5Eesr81DzJDcF4IjT2UZ1qLY=;
 b=QgiCqdVsZ8sfqBYHm7MVLJ0v83hKhrfLAARI5el1R3wATCMEAghlHG2qkOojPWbEEcfGP/1u1+L4so+SePsTlTq1MpX7YFtr3CW3VUuICiB/7yPgimfDBMgabPQA+PvoFvthLpkAix6tnExuwuXsPc6TuusVBHuQw9ryTbHE7NCslavQebSm/WOr0sEZfnEI2sSofy+tYZY/cndFW6qWgMHQp8pZXaj2iDaPDoGnSIPkwSuUpbWG1egme1KRonB9J9nieYuZNj0sFmNDuHu3Gsq6JvWKMjsNxUgJNQpdL75ZDCQqu3BTpdFsz5B8unI7L002bAaWV/aqoVAUpd/U1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uX3H4J78I3Q5xyLXHCZ5Eesr81DzJDcF4IjT2UZ1qLY=;
 b=JaPlVRJvkDh0dwODVWgUUpC4bAH6dsJFl6uH4Bw4zn3EqvZ59yTZMTpQoFuictfRP42EcJDXlJidHsBPqFkgzNZxEodTxphrnXEx5ynq/YVheB3ogpitc3BTD+az8qnd6NqHm26PKVrZull7VQ2ku8Vfqkh2ekjaMW4FdtAum+H353isOlSfbDvFAqtztemRwsGPzFBWu/vhg5HbL9vmrsQut6TnF1Prsa28Wm9eQqlKW2WqxvEiGvSRDkoJSd25iv7oZaWyztZaOMomoewm3ApsVGs8PGm+J/Kv5G4KO2Vy0u3Es4kcNnCgmMgrhDCq0mjCJt6CNfKgzC/oZo1eoQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM7PR04MB6902.eurprd04.prod.outlook.com (2603:10a6:20b:107::20)
 by VI0PR04MB11746.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec
 2026 15:12:24 +0000
Received: from AM7PR04MB6902.eurprd04.prod.outlook.com
 ([fe80::6d09:9d2a:f8c2:25e6]) by AM7PR04MB6902.eurprd04.prod.outlook.com
 ([fe80::6d09:9d2a:f8c2:25e6%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 15:12:23 +0000
Date: Tue, 8 Dec 2026 17:12:20 +0200
From: Vladimir Oltean <vladimir.oltean@nxp.com>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Anthony Pighin <anthony.pighin@nokia.com>, 
	Madalin Bucur <madalin.bucur@nxp.com>, Claudiu Manoil <claudiu.manoil@nxp.com>, 
	Camelia Alexandra Groza <camelia.groza@nxp.com>, "linuxppc-dev@lists.ozlabs.org" <linuxppc-dev@lists.ozlabs.org>, 
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "stable@vger.kernel.org" <stable@vger.kernel.org>, 
	lkml <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] soc: fsl: qbman: flush the private memory before
 enabling QMan and BMan
Message-ID: <axgbZ89BgK-8HrC5@lxl00025.wbi.nxp.com>
References: <20261203160158.766599-1-anthony.pighin@nokia.com>
 <AM0PR04MB119140B526AAAD4A5DC387C19EC4B2@AM0PR04MB11914.eurprd04.prod.outlook.com>
 <axGb8nky2QhSX8xx@lxl00025.wbi.nxp.com>
 <1e16caf1-c4ee-4af5-bcf6-5faacd987703@kernel.org>
 <axfUutZFkegEAACs@lxl00025.wbi.nxp.com>
 <abb8117d-a482-41f5-83a4-a2b54f1fd771@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <abb8117d-a482-41f5-83a4-a2b54f1fd771@kernel.org>
X-ClientProxiedBy: AS4P251CA0001.EURP251.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d2::19) To AM7PR04MB6902.eurprd04.prod.outlook.com
 (2603:10a6:20b:107::20)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM7PR04MB6902:EE_|VI0PR04MB11746:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4ab28937-2f36-4ef3-a5c6-d50f69d92c4d
request-id: b668feb1-d633-4e3d-d104-08df553da99a
X-MS-Office365-Filtering-Correlation-Id: b668feb1-d633-4e3d-d104-08df553da99a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|19092799006|23010399003|366016|22082099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261021121427099003|261022113327099003|261026121527099003|261022075727099003|261022105027099003|261026140227099003|5023799004|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	MhZI0nFKJ4XSYGX/zQ19T4j7IC/58NKGqRGgK4K6YVB4jldWBEyOLBPJg/flA43yG1uz0uudXkRoc+03S3LM5lXHGSjeOK1FsqnICPdZGgVRV9Uo0ytm3/FM9o2p07117YGf/Ec13i4YU0rc8ikko9qykVOuSTOgnDix3Ac+57EbDIZo7II/7b9ydPmzG+ziytA5kWEz28QcDUmXm2IDzw+djWBai0+P0/py3UtzSORqEy6NgOlu7Z4CZbTIb8ogVafk7h6BBSwCIKUf1sKTb99ptBADQIiA4Jjx0dKotmHgCuhDiM++/Re+fnjlIVd+YKJoFubfsxvgGfzevdvvkZFdM5nSGA7nvDlndM2nNA44sXR+fMxZonxLx3X56DerZKPmjJGlf9vkK0beC3mS4bqlOoI1jBLfTBL/BfWcuRYGDkoOhOo60xCqYPCISn2CQtMXvBz/Fg3xzzRws1wsOaQtCAW6HEF/4xTu7ONOSmMeQYGSZAOfuQGS2fUtGkG9Qwj/7eQq5c8uJNRBrURaoYJNe+AuoVlxHIMmSfUo+ikdX6yMOGekoWKdskEEsU0Ey9bEfG5gbH0yC5mltzjzu2nW0kxU2h1LAff/iYDBUIIa/PHPUUlk0i6IHeLVynjslgGHn3WZ0TnG7zXSZbKFNjqK6diHWI4Sz9c8JvKcBA8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(19092799006)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261021121427099003)(261022113327099003)(261026121527099003)(261022075727099003)(261022105027099003)(261026140227099003)(5023799004)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?yaDm9YfvbssTx/rxH9aWfVgmVUtcusuDRVNzdXartLIXMGl/KxW9mAEO7dyT?=
 =?us-ascii?Q?H+4FVNWV1OjrOmYdC4+RZEImwjP4CVoYfSJkHKSmR9uyIJxtDHTbVAk+PPdM?=
 =?us-ascii?Q?gsst2r8OX4NpnNLGgKIVNsn25ZTCHQwz+KGalFBvctjylZLpCjGAqMPYC5Lk?=
 =?us-ascii?Q?KAkOyHZqtKv7KteHdSGsr0PgF168fcy0qhQot6vGWtWGB4B46Bys5fMbQGz3?=
 =?us-ascii?Q?5KMq3QRDjMbgkmzw3dJSb8nlH2Z3uC6j4WdYDAXOpAfdlGfLLv+kQc/FLvYR?=
 =?us-ascii?Q?MvzJihmprZH9wHiGSZc1aOnzCngZHMOZnZKK/c7TB2e5aSTB1fsuVvPcx0g2?=
 =?us-ascii?Q?Z4T76rGPs/CTshE9xsBYH37Ju/QCAIV/IRAZG8spTKizV58wowEAus8aQL4k?=
 =?us-ascii?Q?jr4Zt7mY6UDYcTgVyXxh5fi954MjwoVUsi5DJCdiOSCSDZ3x1dAhlxSTKRr0?=
 =?us-ascii?Q?E3sO9BqCkb2PN//l+iuQHBObJKwKWLQE+jXg1wi7liSrM0CvvONEROIFCAyY?=
 =?us-ascii?Q?Yo5gNSjbk2vREF3BxVO/9HQmomAh+8ZoWflKkPSARiCm1oG+qGEyww4EBAR5?=
 =?us-ascii?Q?jzrAOY0NI8SrUQUvRDTScx0id9ban+SuQ+Co2WP1ZzMpBjJHiKnqZXF9LhjS?=
 =?us-ascii?Q?Dp1ADQrr38mwXjQ2dDXnK+BhW1z3bU08o8YaFj6J7cstmdg0G7ksjThx2iUy?=
 =?us-ascii?Q?Ac5uEPnw9ITedXIun9LhIiyutheKuunjkJRik3+PbqYmkYOsDbnfeRMGlEWB?=
 =?us-ascii?Q?DZm5FwzYzjAEpWLT9Cg2PMH51WVf5VCKXV9s0SMP3lrQALIpF4gOUfp5L92z?=
 =?us-ascii?Q?zQZHKpCXB1ySKkZ3hXw3+vzvPJqaqGeoTQLeuv1tQoGlPeCbsnOFkQK9l/xO?=
 =?us-ascii?Q?/ot3lrn+IwvnJjF7Z4Z5zdVDlZkyTaXj4PFAikgqlQvQGyGyUM8pOvsTIy/I?=
 =?us-ascii?Q?PrurmstjOd7FgLBCq8usGvdk1Bmm2vqvQlcgtGIvCuZcQIAEPJYy1TkPmGrl?=
 =?us-ascii?Q?A7cSB9ZEb7VSGEncQqlwJId0/lmazlsNgReNZbo0acfddhAK6rCQ+LJOyA0E?=
 =?us-ascii?Q?z6W7OmoTf30KjsqEqrH260D7QJwBTMCCsAodzaemBfotGa5iL7St+jvLxWwS?=
 =?us-ascii?Q?VpNyzJJ72BmT+t3e9lJSnulFFh3JKESN6lieg40aWEPjgyV7evnQxXejkr9E?=
 =?us-ascii?Q?lQmjbcpeqt//ehZXx+oA70z8RsKM/9OPUkQfe886ODiQ/8FkOgEsg+ysGuAS?=
 =?us-ascii?Q?4ZX/g9tzEbLjiXGdPTYtNQtRCtqG/RyE2cU8N4PG6tQpA+a4IwkC2AbJxxM5?=
 =?us-ascii?Q?WmsTQFKfjzsc7zQFL0B1ofGX5KH0nbc/rY5Ub6H9K9mGy8iH+ijDiP9Wgo3N?=
 =?us-ascii?Q?yhdTRGV6cRaKtwqsqRWDBullYUbnrV1FYchPmnBeSZ9vbqwfk5eCWErmTwPg?=
 =?us-ascii?Q?WXpBGBLs6dYRMCAWM1OQtBUMFhIPlmMhOo2Ehp9f298fJHcmoV1dnLVKk7K7?=
 =?us-ascii?Q?q73ubIamZd2nV8hbTOyNrwT2O9pn7pnu81a7mxaJTOLsE4UjTOp8n8VPbDXD?=
 =?us-ascii?Q?UETfsTzMbZGSHpb91F4lDdIhhDeBznC0N46ayLxHypv1zUgv5KnhkvqXR1rH?=
 =?us-ascii?Q?YMkH/XLvG8TlWdNCyCmOTYX+XjFfN0yJ8OsUXnXs1/h6myy6KXWpwj7e8gyq?=
 =?us-ascii?Q?pHBB9u8hkdKs2APrTarfKrpJl5qzGc2+a5YBl52iUSAbDzUozn1hs+owrqO3?=
 =?us-ascii?Q?ZZyoNhHarw=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b668feb1-d633-4e3d-d104-08df553da99a
X-MS-Exchange-CrossTenant-AuthSource: AM7PR04MB6902.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:12:23.9032
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BB1Lufuvl7ygS5IuftbpPpQpMy0jXBfybJWAnwgLspaE4FJ54QwsMtpgCS04KTTbFOWa3wI1MJKNvPyWXA6IpA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB11746

On Tue, Dec 08, 2026 at 03:59:08PM +0100, Christophe Leroy (CS GROUP) wrote:
> By the way, looking at all the discussion around this patch I understand
> that it shall not be applied as is to soc/fsl tree, right ?

Yeah, the patch is wrong and should not be applied.

> Summary I get from b4 adds a Signed-off-by yourself which I think is
> unrelated,

Yeah, this is because I pasted my own patch inline and b4 picked it up.
I've been told not to do that before and attach them instead, but here I
did it anyway because I was sure you wouldn't need to run 'b4' on it :)

> and I also noted you rejected the Tested-by: from Anthony, which
> is also weird.

Yeah. In context, Anthony's Tested-by could have been understood as
"I have a bug, and your patch fixes it", which is not proven to be true
and will take a long time to tell.

Given the time frame given by Anthony to reproduce the original problem,
what I can do is resubmit the bug fix anyway, without any claims that it
fixes his original problem (just the problem that's written on the tin)
and time will tell whether the two problems are one and the same.
Anthony can resend his Tested-by tag on the change for what it is. OK?

Then there's the other issue I was working on due to which Madalin CCed
me - QMan PFDR corruption - which is in the same state: I found a bug
which fits the symptoms, but testing hasn't fully confirmed that with it
applied, QMan PFDR corruption stops. I'll also bundle that up and wait
for time to tell, OK?
