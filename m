Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796832329;
	b=pE+kfn0Qu27HP17pKP+Cz6/aHc645Oh167G7l/u7wmaATciZkOiXwKRk9ZLwFGoVfXRz
	 4HoxgJhw5EhYQUvHWjOvPwZHzTSXekSeUdYi27b1GfGS60qw+JUCT4c8Q2yxZp/b0JKyu
	 ZeegJXd6NdDsKnpOnpuVCMWXSgRaaKt975dYJP1hnnKn8UEV+GVG77BhD1JZ2c7I+xaER
	 kDI1QhrsweGiWodIn5OOy9IUfT7t/NGEUdzsI09AdoCC9EMdRLzEf/eAuDfUs+u/iJAL/
	 J5X1ouuMqD/U+U33Wmj2/BopWFcUe8Qcgglp2u6PeGhJ0mw4LTMlk132xqMSmWaGC1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832329;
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
	bh=/BjFXJ9VdPcOhgT7gdlP3100buDBzFK6hTpVdE60bkM=;
	b=MI1V1MRsTX39Ss9ynCyB+wiMyIpwIyNIvjH8S/H1bY8LvmfgLeZYLuSwrfA0t4VOxyWd
	 LjkD2Xzivw9SfpDgTBdW9xqT/vxRuN9Dnc/0ViV+N/LRQypL2okthK1hHHS6WaQjnVXLA
	 ktMDF0L4VZK6tmGSi9nnbP8ynr39Omi+O4+++DrgKRAxGd8s5ylYlVRySpAu5GUEI2SYh
	 g/dgkBTDfZ0BOubMivLK3GYLKewfe7cVZrRRoF1dld1hkJlRUPw8H5mvOb+05bFxL0t1k
	 v20Wy8fUQDmjdYrGPYUnCUJFk/LJhHdBp9je4Tl1Da+gex1Vrmoa+57PYSTjFqYq2Jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=PmKR8Ftg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.36
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010036.outbound.protection.outlook.com [52.101.84.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F5B1606A33F;
	Wed,  9 Dec 2026 16:05:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F5B1606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=PmKR8Ftg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=w1yu9Ice0AbvuqTf9Xq4hUCwns7AtkQ8o+2J/amQYPFT/tTxw4Ay23DOWoeXz9hyj/OUQZcl7JjZue2oHQw4A2ASuSlt6pNsTaMI2SpoTvubAEn7uWkbjA7jjrDGyS4g7DDuyZvyMm1/Lq5IWcXvO2cQ3V5Ko3jOzvJX+LRSEl4cpLcYkcTIq5yh+A13A9i0nLlgR6keI+/QNHA6sSfjRDFmQuMCgk6bcc6WEdoeMhS8uRgQOFnBOkBDdL/84REtUhk2LVDor0Vw/WeqV5hmu7PoovLY5Ua7iY2AQpozZkUkBCcg1wCspxUO4B242ZnLfuETBAOaOtQasdtiL+osyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/BjFXJ9VdPcOhgT7gdlP3100buDBzFK6hTpVdE60bkM=;
 b=NxM0ByD/dN4g5PD8Qco85JLwl5GJjezLO59vp1buXXQ2OuQjJIou76NAOTx0aPymU2fgpbflz567AXOGHOFB1AdJtD8PbeKm3RwIAWzwplKKb7d6Cpla2EzrkMLV8T1E1oNMC5R63vEmtfk2ex8Lxg1InJum73K3PaD/dXg+xSurl2dbnyzxwy09DpZ0dFR19FMHgQWQnWq+WtKUg3cFs0JJZL1pXOVXffiFUpx32HaSw1p4MaNvu809UArabzL+vFk553CHfcoPmJJ4UKJVp/a09xcI2K8fyN/VS/mCpu4sXD4bbMSX1mm5nF5qh88XViZcBURkE3lciUFip19cIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/BjFXJ9VdPcOhgT7gdlP3100buDBzFK6hTpVdE60bkM=;
 b=PmKR8FtgfHdtYlYUFDntDIWARIOJc/Bfey4fx+jYgJjw3EjlFYEx7gTj7IK2blWh7m2xiqmFYeMHW9FbJS8nOqsH9qPuq3cDjIs3YPffVXmJbN5oHqrHNcx1hpl8ROGaYhjeendAQiVKGW5ljhselq3Sz+iryE+asNgJAE0a5DDRSHTxLWc6c03K6XwPttCTH7sFfYgzH57Vt9HskFjHnyLZ6cyhr5A87FjKPjp/ycBJnmcMMQ7I34NT6x4wTUo6r5T5/504zBGREeuNqh+3XCF7rXdt9WfejOdcWfLRHLRETNsmPn/iXW0YoS7RgkiHx3UnLzgn/0LgoaPyF9XA1w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DBBPR04MB7532.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 16:05:21 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 16:05:21 +0000
Date: Wed, 9 Dec 2026 10:05:09 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
	"Miquel Raynal (Schneider Electric)" <miquel.raynal@bootlin.com>,
	Kieran Bingham <kieran.bingham@ideasonboard.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney@redhat.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>,
	Herve Codina <herve.codina@bootlin.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Frieder Schrempf <frieder.schrempf@kontron.de>,
	devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-gpio@vger.kernel.org, linux-pwm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v4 7/8] of: property: fw_devlink: Follow clock nexus maps
Message-ID: <axl8NRewnrk3Ulek@SMW015318>
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
 <20261209-fw-devlink-nexus-ready-v4-7-f3b591e01f1e@toradex.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209-fw-devlink-nexus-ready-v4-7-f3b591e01f1e@toradex.com>
X-ClientProxiedBy: CPBP307CA0014.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:2::8)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DBBPR04MB7532:EE_
X-MS-PublicTrafficType: Email
client-request-id: c5de46dd-f48c-440c-b01a-367b7703a16a
request-id: 4f5ec3c1-4365-45b2-b512-08df560e3a0d
X-MS-Office365-Filtering-Correlation-Id: 4f5ec3c1-4365-45b2-b512-08df560e3a0d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|366016|1800799024|7416014|376014|11063799006|56012099006|4143699003|18002099003|22082099003|261021121427099003|10067099003|261028144727099003|261022105027099003|261026140227099003|261009223027099003|261021123027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	bNTcrpmOVE1nrwQTcRzf+uzHJtWOAk+Zp8vRFkfg9iJDmpi1QwG6K6RRFft67YlOJY7zpb6g9UZbuPC+sQru46lD6q+ZLOPDAZoGsuVLhKa5FemdQoaNfv51bWoPsoTnc1PH4pDcaBsP89KOXwwdT7VWh33Gn492OgpBpDfFxVyF2DIg/Ee5SrNuXe4X/5dITU9osj7tPQiQHTEUdOmUHK2j6videHqu+SDvPsixY5KEVTCqKRkDZkzN/mSTfmBDZS8//T1NbU4tBnoyru/wb1sV4l9vwjzyMwSiUZXCoQf4enOs7YdeahfLeOnoMuWJ5e7j9vICuPI1IVcn5H/OTcIkRJZwvgytl+rv4uJcYVDDRCBI8VHkH+0yRwnKnmpkpkWtC1jfQ9CRvVTlcBX1VJ4/ql9kWYcr3jQHITluN2HfxgIMFrkoPCpOOgAqS92gYZtNBsFlC+Ma4oEg+kKuqsXr4+4UkwlNhzcj6KwWlSah3iz4QzpV+o562Por+o5O5e3iwUFJbHXyWdzBfNPfTGfsBQtldtHnAggWB+qWdAibJ9TiFlEM1AfFjHTup6P0XUiG7vmMcgVykKSgEOB+OEcTSrpZe5iEGqDKNrhDmlm6Vlhywqcar926aCC8m+ba
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(7416014)(376014)(11063799006)(56012099006)(4143699003)(18002099003)(22082099003)(261021121427099003)(10067099003)(261028144727099003)(261022105027099003)(261026140227099003)(261009223027099003)(261021123027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?NRxQFkAJ7c3FHpzmd/f0orau4wCricNCJ0E/OT5bMQidkuBcbmyV7MHv+0iH?=
 =?us-ascii?Q?CnUTjwmw8Khdp8qiQt8CFcfHjzRIt/fUr8AULd7K2FiiUoqq4mnW/mS4bXOF?=
 =?us-ascii?Q?kXySgK8b2ylPtWVJ5/gt1/04gQqZzNwcQ8v9Ic4EohMMBpKfq5ptPkKcNSeA?=
 =?us-ascii?Q?PHMUJpBsj8csMCqIeQ/1QRPMNgyiUnt0t3QIX398GpaUGh2pmo9+y+7Ohan/?=
 =?us-ascii?Q?aoDhCzkhnCfkBWDVD+FP2zmqF9tmhKqTYgzCs6kSw1r4vvdtabYDuQDmHyyA?=
 =?us-ascii?Q?LT7VOFBcnXrGoUdceXr6gCrkAja9eh19jzqYAJXATJKqRoSDFLc9y++9gpm4?=
 =?us-ascii?Q?EYH9zPhAJWCm32isGfxxuzFmbIoz/18lTRGOrPeqVsom0tOfi6MoCX6QMod7?=
 =?us-ascii?Q?YuU6i46ekO90eb+WmewvR5h4Lhe1PiIvwmkrkZf09bSRkh2vh7Kq+b4atjLr?=
 =?us-ascii?Q?CII4adYjmZAtsIVHPfW4WEjNWRCZ25mTlpMMObOkQakrrT1NjV0yqE4LQQeE?=
 =?us-ascii?Q?dJRkxc6NL4cXRBJJPK5FffsvVaW2F0vZ9dq+1wDZ6XqH9g6+kO9eIIQa5Knc?=
 =?us-ascii?Q?TdE3l7eQzTiEWwGkmX0b/UgMmAKxSH/fl9oz00zQcK/BDJX7yEf1FXravx9S?=
 =?us-ascii?Q?KgZEaJSd0ahMD3zGY/XywvUhMTSd6w0VqRP78rq0T4+TF+GDxwVGTOP8AVtS?=
 =?us-ascii?Q?qapXyQjyQBQFYo0BfeZPbreVYq59kminre6trgysaHVw3p3z4jQa8LxC23u2?=
 =?us-ascii?Q?aJi0ZkItoUtIcYr28xUQ4megtkXesfATMtRAZte4Y820+bXZIv/rsYXq8Km3?=
 =?us-ascii?Q?S3zcsRuUnraBNlRDT/arNuMiLUY/S0MVWruMKUwfZvYQY0NBX0XkGOCENx8o?=
 =?us-ascii?Q?5Z4/OZ14fKp9yaFaZnZcWHu6IgCDIDoGWgw9if0RXZyYkpVtAXuUYTsShQ/n?=
 =?us-ascii?Q?YQv1XtE+khRwUcOx5Q/tUAeLD09Txh7t4YPlByxWtBwCIcfzy5sKohKCaB6k?=
 =?us-ascii?Q?VNlfRiQiHEz7eCvYMUqmPoQLazNixtBWMRF9t02x6kaw/OGiJ3euqfdAwpco?=
 =?us-ascii?Q?yLxM/cJzb03scJDAibhQSioiKgw6ID9T3iEfwojogufesHvJEGRmt6whWpj2?=
 =?us-ascii?Q?YbepEnJByhqaIcNX/ZudpOK7fDEIUQJng/WbMRQzcFpQ4Y1U10thp0gTKA/3?=
 =?us-ascii?Q?CocmkSee2PjAN6vOCGaRBQvu0WAkl1QClA6GbY5nyRBt0HzB/V4LXAoHd3dA?=
 =?us-ascii?Q?IIMyIYF/k2ky+cKFluVso+tOBibj8Q3kwe3GNPONWHhQtQ9JJKRAcOQdkVH6?=
 =?us-ascii?Q?GJ3DCo8oUfhkgi7T+s9pMUUT+xl86iLZSxoC3Zcr0Wx8EH6XkaGh+sj13Qlc?=
 =?us-ascii?Q?/QfIFMlZZ8oetMFoDKNhWuVvXyIJFHWLshcYQNTKDw/uMFncwt/GG6nIRYj2?=
 =?us-ascii?Q?0vQbWvqpNEy3TOPVl2alQlP/z8F2SXNaCeY7H3gUrqyg5zmtG7eozbL8Y3Gg?=
 =?us-ascii?Q?atlo+I/owQ0WzFYOa71LymHrprh0lHTlOlKNHBEPDvIlUtXBB9OUF9TlJUUt?=
 =?us-ascii?Q?yUxLyGX+ArV0c8H3/886ueNTOyNYoNecemC0+D8zVQ6mrNgSzFpvWlmP3xvC?=
 =?us-ascii?Q?dCkIy2aFXEeoiUEJXQLDW4L9JRlqK2X26i7VYAOUBkfFFYhYucuzd1lLKnt9?=
 =?us-ascii?Q?AYKXX+ZNh0KGmDlkZgTk4uiWCiMcbhyZRl4sjPzZMsxzO22v68Yi1O98uno/?=
 =?us-ascii?Q?mcsVnoHGyiMzBYr00QLH6lH3BEBaJ5DOSpyvu067WVrDjqFmyhal?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f5ec3c1-4365-45b2-b512-08df560e3a0d
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:05:21.6258
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: C2y3mOExkLtRexKuJ9qUBYKIeJ1cw9lHHFdIgeJ4cXLW7x9nLyEHTqoRRCcQDFVXvcYb7+sNPQTU6UoCHMfpMXBbHWr9oMk29xhSp45CFsWjS+UMrG4m4wMPE4W44uHn
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR04MB7532

On Wed, Dec 09, 2026 at 11:24:22AM +0100, Ernest Van Hoecke wrote:
> From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
>
> Clock consumers use of_parse_phandle_with_args_map() to resolve
> specifiers through clock-map properties. fw_devlink instead parses the
> clocks property as a direct phandle reference, so it records the nexus
> node as the supplier rather than the mapped clock provider.
>
> A nexus is a translation node, not the clock provider, and need not be
> populated as a device. The resulting fwnode link can therefore remain
> unresolved and indefinitely defer the consumer while
> device_links_check_suppliers() waits for the nexus.
>
> Use the map-aware parser for clocks so fw_devlink resolves the same
> provider as the clock consumer API. Direct clock references continue to
> work because the map-aware parser returns the original provider when no
> clock-map property is present.
>
> Fixes: aacc54c67869 ("clk: Add support for clock nexus dt bindings")
> Link: https://lore.kernel.org/all/20260807-schneider-v7-2-rc1-eip201-upstream-v5-0-8785f9531cf0@bootlin.com/
> Cc: stable@vger.kernel.org
> Reviewed-by: Herve Codina <herve.codina@bootlin.com>
> Reviewed-by: Saravana Kannan <saravanak@kernel.org>
> Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> v4: Use DEFINE_SIMPLE_MAP_PROP() (Saravana)
> ---
>  drivers/of/property.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/of/property.c b/drivers/of/property.c
> index 7b1bbc04ec1c..ce7c914a8344 100644
> --- a/drivers/of/property.c
> +++ b/drivers/of/property.c
> @@ -1422,7 +1422,7 @@ struct supplier_bindings {
>  	u8 fwlink_flags;
>  };
>
> -DEFINE_SIMPLE_PROP(clocks, "clocks", "#clock-cells")
> +DEFINE_SIMPLE_MAP_PROP(clocks, "clocks", "clock")
>  DEFINE_SIMPLE_PROP(interconnects, "interconnects", "#interconnect-cells")
>  DEFINE_SIMPLE_PROP(iommus, "iommus", "#iommu-cells")
>  DEFINE_SIMPLE_PROP(mboxes, "mboxes", "#mbox-cells")
>
> --
> 2.43.0
>
