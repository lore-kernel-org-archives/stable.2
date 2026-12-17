Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797522334;
	b=OSH0F01yAM6geTdhYksi//u1VXgVOV/Ia82vhqn0jiMoTVdFORv26v1fsHnfbeWsA9j9
	 WtQ1GxyuNXRWg2Xm3ob3f8D+yCzqhmjys7WznChRjzZvyzxVzGgQE21R9IOuVq0rivmlx
	 TAG/4AGXfQ2FPwCk/K+UDtsKyrYRHp/HwWjzLbLLd1jALKr6UsO1enmDWoGCBiWjAbOoB
	 bi5Pb5oa6R3N+7Wp0kUNaPgOZog/QQ6gZnQtmXvsQMqt60doc7s6M2DCvQQ2pttagZPk7
	 H2EVEtmCwCczs0p1LlQ13e2A/0p+Bn+lL6bVoIwPwPgm/xko8LAc3Wv0GGd9M2zbW8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522334;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=LXB/o0+FtoSz2oVuhdKuiO4BVJbUobDGExTVZeLSj98=;
	b=LGOeNLmlozPzNQnPlQ/q3YyW5BeO7p42aIoAa7H0KvGLKj4uFwIYNCJMxhM7biF8p78D
	 Ik/zPksjKfMFZJUYesiVAda7Wld1KYNuQSxROgInyJBumOvL/UKiGsFoe8K0WA1YpRFUQ
	 Ny8rjwMQilj+cXuW6Jp9QE+wnr1h2pXfnOKfmzsOvQ61OheMMCniBJOBvMx7TGunVY+mr
	 OTjyG22bbu8BZAoUHDPrnhloPk39y6UWdJDe4KcXWIb5iLWvtBjo1AUF8sx0VNc4NXg3g
	 xZZJKUDzpg30JTF30o4Q7ePwGAJAWnTIGCEd8PZWjjH8l+/tp23z6Mf09lFEnNJ74kA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="k9z/6gh7";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.69
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013069.outbound.protection.outlook.com [52.101.83.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95A1D606A32D;
	Thu, 17 Dec 2026 15:45:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95A1D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=k9z/6gh7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mLjbO2Nln4kOzAiXhIijYa1Jjbl2CjXsqoGIha6cZySHhEqZosTNKVfw4XNQeWtYpqPFcGMYtXeLUwRbvT+5zjzcWdRfVsxez1Xwe+bJoXUStzJAQqbhRfNYerOz8tcrzs95w79uR55RvoJhD17WOa9bx3rLfYwOK3d2mQkwwGwT3IGOrKCIRaNuvLBhXctvsXkw4OWC7XE3wjVTPFyNgvtXMGFJ5ooJGNOIxcIesjot3lvEaubRN7YbdoQUyOk7ugKUfC4M9cQ/UNbewbwTWk1YLcF1N4D6ojbbsRtoul/e/mWLHpHKfnGSPes3cPZdhe0eMH0TqwQ1NXSRmyH5VA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LXB/o0+FtoSz2oVuhdKuiO4BVJbUobDGExTVZeLSj98=;
 b=ou8Xhtv0tGoS6RySLRaFNMxTRgsNph56dafo6qW+smQihXh1XAWP0gJQe9ic23f4kGlfCg3dZjGhxbB0xUvDTYHYFRvebz6pfQCp2QndrQc5z7mre7Y7BdWLbXlmh0ledKxqYe3KLHFv1G6W/xQW8bEnEC4FUBzdQD5+Kl9aQSgWiIzqmFxkEjMQLrcSHEThdcN1dQPV+cW2fcMq9th3XMkvEU+TXyG5O/hz0lNUdm8kHJq243las/Psxu//BhJupZnxMTC+UJUgRM+5f2CZLShZwIO+u5f59C4/DNTztWrnXewoJymyjJ+1OPHT4i1rrKCVgWqAENcXBoWrBtsu8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LXB/o0+FtoSz2oVuhdKuiO4BVJbUobDGExTVZeLSj98=;
 b=k9z/6gh73BgCoNJiNyWzupFrv03GmYX7yZdxJ7T3/itcWX2B3/k28kYGSoUKhKerGAA+a3j8gNg4KxoUzRJV4Vgypxvisa/8LUi2CS2Vam+MDm6ALWn8TRY31WjYdDTs+QKt2WJ0UFWRRUGZzNcs5xgiI90GqMuFgC+A3dnCM5gftAnAQO8d6VbzDY9j+ARHHRWdEG4a6HeiYteQRdFPHkQRhm7W1CrpJAhdZCTrCvkBf5X5s//UHr8Zhq8ycQ+hYCxMA2YExbJr9QQC2SNrVQri4BuEWg/oYSkPyFHbGhVuSk4oTYz6gyjTEakXeHqKrH3TTyj/pep85yc7pqUTlA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12318.eurprd04.prod.outlook.com
 (2603:10a6:150:32b::19) by GVXPR04MB10519.eurprd04.prod.outlook.com with HTTP
 via P2P; Thu, 17 Dec 2026 15:45:24 +0000
Received: from GV2PR04MB12318.eurprd04.prod.outlook.com
 ([fe80::a498:2b5a:cbdb:d6fa]) by GV2PR04MB12318.eurprd04.prod.outlook.com
 ([fe80::a498:2b5a:cbdb:d6fa%3]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 15:45:20 +0000
Date: Thu, 17 Dec 2026 17:45:15 +0200
From: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Frank Li <Frank.li@oss.nxp.com>, Abel Vesa <abelvesa@kernel.org>, 
	Peng Fan <peng.fan@nxp.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, stable@vger.kernel.org, 
	linux-clk@vger.kernel.org, imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 1/3] clk: imx95-blk-ctl: Fix runtime PM and APB clock
 handling on probe errors
Message-ID: <ayP9IJjXyl4HzlFo@vm>
References: <20261216-imx95-blk-ctl-fixes-v2-0-18223aefa39f@oss.nxp.com>
 <20261216-imx95-blk-ctl-fixes-v2-1-18223aefa39f@oss.nxp.com>
 <ayLeYpNjaq0Qu3Zy@SMW015318>
 <ayPvw2ko3P6E4Ud5@vm>
 <87a4m4djnl.fsf@bootlin.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87a4m4djnl.fsf@bootlin.com>
X-ClientProxiedBy: AM9P250CA0019.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:20b:21c::24) To GV2PR04MB12318.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: GV2PR04MB12318:EE_|GVXPR04MB10519:EE_
X-MS-PublicTrafficType: Email
client-request-id: 82a0007a-1d02-49fd-ba09-35d15f77e832
request-id: 2f0695d1-3e90-4f54-0736-08df5c54c1b4
X-MS-Office365-Filtering-Correlation-Id: 2f0695d1-3e90-4f54-0736-08df5c54c1b4
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|7416014|23010399003|376014|1800799024|19092799006|56012099006|11063799006|4143699003|22082099003|18002099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	xYBC4BzrwbXZGNCBHFjJnbf8ozwl+p+T7/8GvKAKEJIzWgr6Xxj61N5f6veO56szkVnGkpiw4XVaElnNpy8pBAjgL3jYI1tezDRoMEtNMGBYRd4pXpgDxwGPLcmv1PeLciI19DZm81rRSW9BUQ6OlYYkw7GCDaiTR7vQl/uaPqGOzz5fSXY3/Cqv9Rb7X4zFqszI6lRIdvNGITtzGEMlOcm2N+28Kw9bEu77gq4Aexz8AByjHGrwNYrixQZrzia3yQHA+TjCdU67pX0mYB0GXBVmujopEzbM+JgbxgiWJ+039GtpdOae3cS7FkYZmIALy500XERMHu+7jHOrX3wl7sujLdHni37Dg9vlCHZc4TNIco0bD0USYYZk7lNWFZwgeG8ar5TJq+vDg62II7jOZCs7KBckY4RVnrBNhgkfzb5XEZl4QyWQAKbOpuXlqIiYBJ/m8S41xyneiJdLLbS3Ya/zNv+60Xz8cOtrD4CsoVptU5NAUSPKcijK7aAJEy8jkUCrPvDgnc44KEfc0qG4BJKh62aAnwzYxjjERifwknzNLDNmIA2Nblz2qigLr5IVqk7+nMbauj7yuSdH4D8X7IGAgRu9aKUoJxUyKqICvvCnT9KQjvnWokcWRXEL8bOVQUZ9yY78RQrtrY4II9B2Y4qH5gmcoWOAp3icHp6NZTk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(23010399003)(376014)(1800799024)(19092799006)(56012099006)(11063799006)(4143699003)(22082099003)(18002099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?4ZWfUJw5bdRetyfzrc45hUp+gkdvG27daZIr7O8xOgRUsPa7O7Wdx4bjgr8p?=
 =?us-ascii?Q?TL8mmwgK4/OpjcqEcKC/MbHCtkFkScRIyFZabz7uVrLQrh/YfIiGsWgrbyuj?=
 =?us-ascii?Q?8M6JRe1cPQnmWZ9vJV1EsATCyUs7eaH0HaleIpz5RnW4kzQ9VSVbYvupzv5d?=
 =?us-ascii?Q?KVT6mNFp5c3XmxL0WC03uYI1iunp9tgQu1Ta9Xl+gpyEZ7S3weGtkFD4+Xx2?=
 =?us-ascii?Q?Yuv/kXPkP3A/HmMJ/N9qB9FqsOVK7JnbAoAldtGNnq3bm42zIqtG351EZkUs?=
 =?us-ascii?Q?XskAF1WEaHqfFcUlcBlZktnLnHU5e9DACX2YUn8jtAQ2RPWLmWc2gP47uedL?=
 =?us-ascii?Q?xbb8/zBo0Q7PHOs0Y0R62ljHB5Rvawh77ENWv5vL/ZHHyz16aQoRCnxPK7Ka?=
 =?us-ascii?Q?WzFXFXJ3tyLoTkve7tKATQ7j0y/7teZLadaWhNTyOyBMvBQw+Y7ujciMeD/Y?=
 =?us-ascii?Q?Z9diqQ78dojePlYiA5JnN0bgn6whLCmz9bjeFGnzotRhcHwUHkOcexTYi853?=
 =?us-ascii?Q?1OUi2P2NDnJBzJqByYTc2rbzBSsjBMhtchGpfKuXkvmW+eTK2tu0Il7GgkKF?=
 =?us-ascii?Q?iDBTEfEU9Mv1WjFp/MN591enNdwjRT1AN1uxWH425A91YCIyn5CALDUctdbn?=
 =?us-ascii?Q?eSE8UaWU+wn+JztWD0+Cf2h+0Tx7IPBazkjgw3ySGy6mlzdRkenDC0BMBxVl?=
 =?us-ascii?Q?ojtfsNwzrj7q4du+7XI79t7w+58SQrDuddkcOPO1aMNLHEJeSRYqwNOMhFVz?=
 =?us-ascii?Q?m0CyPyKusq15rR+z/ZCO+S3jMtzJ2oLIE2wUsHzF75xQ7uIo2qhMqdYW+Kfl?=
 =?us-ascii?Q?eDRy1dF/wwdYnwQrJdv+KcjOgpynEUdRTzlLRpzWjeUlOE6pE5Gfv40uVMvi?=
 =?us-ascii?Q?Z7sOTjaELvv6n8ynDdI1StlyRTzKYkUtwH3g06iBbCBXTEIAhjwsJX8tVgT0?=
 =?us-ascii?Q?QljvXNqLXYJoSMFbGByGn94nQiX++m6hFvi8C0yFFJtWmSupiVxEDR/7RIGd?=
 =?us-ascii?Q?0gTeYMSxjvB2Zt4YKJV2twHGMvU16wlLIScsjuoA4h16x5sDVxtzXYJOah89?=
 =?us-ascii?Q?Ay09WKq8KZlyASjbGdBh2Qf35Xnuxu05vzNX+g9+WAG8mtNuiNvseGGC0Bay?=
 =?us-ascii?Q?MXN5T46O1hYEwZ5+RHzM0CFciWQUGiIIs+67ieg/tdWAgtlTVh9SL0ReXj/W?=
 =?us-ascii?Q?8dRgD4fPS/5XIE4lMFV/A+bqb5glD3TtaqiSzIU+M8odqeafoT7whs5hsjYR?=
 =?us-ascii?Q?XebmbMl5X9IQ/VBerECMzvk9WjzZejumHJb6FBSPeoXX0p2v5FDezpgw80V/?=
 =?us-ascii?Q?WnZHwANJHu5rb61CouE42k+YjS3UBrW7yGOnakbwcCDbTk+ZCTFMJdUuQ+Y0?=
 =?us-ascii?Q?3kelQ3UjfXEwHQIvV8A39eiuckkt3oHAoyJUr8MSer+gQ0tec705cKdRDsYK?=
 =?us-ascii?Q?Jz3Ty+yA6Mq+RuAoBCIfFtwU1iaGDFPG+Fm5Z8+YDbqpUw7ktNQMp/HZCcrS?=
 =?us-ascii?Q?MY0NarOE1jsipbUpqv2ACb4OHiHv8QsfPyq9t1XmtgBM2AZf6WA/V0Be6c2I?=
 =?us-ascii?Q?DWIsDJKW4+EDED0/4q6VI7/L5RLu/IypZ+LfhxLjTXWw4NEHF/uxFCzgnbqT?=
 =?us-ascii?Q?gAgXWfBm2/4MgxVcp/wxcxg1xtgZjSM1asLs8+TBVmbBeBO717dSeoitokyX?=
 =?us-ascii?Q?Ql6/q19AMR9+SeG+PaJdbOII784a55+SfRT49SLL2tDaFXjI02GywBymIeUk?=
 =?us-ascii?Q?2+QJs75VQUAHGcW+vIGXf7NN8IwkGdA=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2f0695d1-3e90-4f54-0736-08df5c54c1b4
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12318.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 15:45:20.8881
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jzeqENR2kwF61qq1cdgkhFoGZMj3GZmDdPuaTQbSwXCTR0t0dkVZmxJ/NuF1bWgnsK/9DeXozS/Zg71vvbmMVQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB10519

Hi Miquel,

On Thu, Dec 17, 2026 at 04:14:06PM +0100, Miquel Raynal wrote:
> Hello Laurentiu,
> 
> > But, provided Miguel's reply on v1 2/2, it appears the deadlock issue
> > will be fixed in the clock core.
> 
> Indeed, but not yet. I don't foresee this being fixed in the next weeks,
> it's gonna take months. So up to you & the clock maintainers to continue
> down this path.

Thanks for clarifying (and sorry for misspelling your name :/).

Then I'll keep 2/3 in v3, flagged as a workaround for the global
prepare_lock, in the commit message (and I could mention it in a comment
next to the runtime PM callbacks), to be reverted to
clk_prepare_enable() / clk_disable_unprepare() once the clk core locking
is reworked.

The core rework wouldn't be backported to stable anyway, while 2/3 fixes a
deadlock that can be hit on current kernels, so I guess it's still worth
having in the meantime.

-- 
Thanks,
Laurentiu
