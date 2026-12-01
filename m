Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796157651;
	b=1oZ+cJdBAEH4rAot++vixACbwZebeff3yotpnoM9rKksRUGUViWj+PNrlgj/pi8EXjkY
	 4706vKd0H3RLJKKUInDEgrUKFn5bCmDLwZGQttLh8upywi+avkMiDHeK/LrYd/1K932LN
	 L1IyKBsSsCjzxfSxCCMnUAdiezHMKfRZonUkl4tEMmj11e4dX+TAWIjL0INzKvw4a04Uq
	 pzTPShTD7RkKv3fAyPccqBkKOKJ3xy8z/MQkecLbgexKtZTvKNhoCO4fUiwL2AHsMmWbN
	 9csj2q3Sq6FZrXtYdn4rKJNp1fZb0cWkrxhAvnoJLrR6eL1szYlTw3Be4LE/6ZVNPKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157651;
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
	bh=L28M+ylvVUuLn5HCO+RKk4QvHd3oqjnc9WmzegKCpoQ=;
	b=3ff9SqYR1z2sVUDXxRCtfSWuaTZRm8330RjBkewj3C0rw9TTaSk4Ey3BERQoPDVrYemb
	 /bTt7m7NZbbuK45RejPzc3hxLU0ml+NzeoWyC2J4Qw4Y3tVITDB1d64c1QDh00gHR6m7z
	 +bA3P36gwVuuDjed4HvmEZ4ac/36aIsF3dcRd/Xo8RXWA7dAAWtAgGs/tHn14Ztll+92S
	 gy2H4HRXzr3yiTCLIvRl6GLVbpK+Bsyrm3xbKRSkp0ewMWcR4Ol8gpyCj0d7N7s4aqT3P
	 YIIHl8Aer4vPMqXTUV8etsU9emm6OIJVXqfjsYVDtY2X7ZixxQrl+7Z7tY5RCaIHrnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=fCj6Znmc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.54
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013054.outbound.protection.outlook.com [52.101.72.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 622B0606A31A;
	Tue,  1 Dec 2026 20:40:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 622B0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=fCj6Znmc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aYyAVeQzb5BX1z53GpVWG3HVznwFNTjvOzKt7lT1KAZKTsqaXmNs0jgP6Z7wWJ623RUaDsAVJ8uJPF1a3pLE5ucET/+2Xi8Dp66jRM4ibpuCZduHFQLgfXvFUy4gEk486EHUO/yzMiusLGIOKIeBAny95FakoTQD7xSWhSU+CXv9YKcmFeK1ChEaD8EAPmXZjVZtyaytEptJGftLEKujMY2tNFDYlB8IAuiADt2W0+5FNrHlc9vSreWjfGBKePH0gRhVSetijNdRf/G8GSJSLs3MVN5Ids3ohEsQ2VSi8PU0PvigrOgYVvMShYMdvnDVBoCxVlPR2jeXjppSiPcnOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L28M+ylvVUuLn5HCO+RKk4QvHd3oqjnc9WmzegKCpoQ=;
 b=ovbYlIFkNCU1vBfXybVgtazc0bo3lpMB3BhRJMQjLE8O4JZ19H25ucnGSA+INpAOz6zPLNLdgeezmRv4/xvFu0RuIOVIHlqwI78WxGPTvb0MHnmXn3fKMxdP4UjvVSdMPChJe+sslTOJQXc56KAJF8h+xYb0McfwKZD9KqKtRMIj2d7AMGP1eTwvuKeID2cB02sxvixPgLG3IzoM/A8lh10ljGWKlmwCxQkJSzH6XaOEP6YTouO8MxpZm9kcsI7y74xvZGnv6cOJAERF9N8Eo94k9j2G5G9wRyXCimw/KSdO2ufrZKtkE2ttg5NmuIINhEgiDqrGgWb76UeNpxSSGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L28M+ylvVUuLn5HCO+RKk4QvHd3oqjnc9WmzegKCpoQ=;
 b=fCj6ZnmcA0bOsxKz0ZjYTWlgS1FUJRYqzLPLa2ALCnjlNGYufPIQ+JAob1brTtbb743/OrFYCgDG7ITEbR9UK1jDdvNAdyjI1ZgZVTlL3IV5Rlax6CFr7ak/j4WBhv34SH7GuFA6sxuGBqXOEkjHVWkvJG5LRV/3GURtcK/O8j+kd6Ri/6f+79yOWMr/JDwU3y9Ck9hupEEEOswLXq/c/yA9Y7Yf/BCOLPOJ+JkayKIAdP3XSvMZr1ME0ZONqjWuvKzjC/U7rAoLezjUpLZ9Xny24PmgxHrV5Ge4qF/1WuN+3rrP7XNKYFnu6yccDcQ7qOi1oGz7RTxRcGSJKaDXLA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA1PR04MB11381.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 1 Dec
 2026 20:40:47 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 20:40:46 +0000
Date: Tue, 1 Dec 2026 15:40:41 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Billy Tsai <billy_tsai@aspeedtech.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Frank Li <Frank.Li@nxp.com>, Peter Yin <peteryin.openbmc@gmail.com>,
	linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] i3c: master: mark OF bus child nodes OF_POPULATED to
 avoid legacy I2C rescan
Message-ID: <aw8wyQt2FTZ1MDJk@lizhi-Precision-Tower-5810>
References: <20261127-i3c-master-of-populated-v1-1-29d2a6a5509c@aspeedtech.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-i3c-master-of-populated-v1-1-29d2a6a5509c@aspeedtech.com>
X-ClientProxiedBy: CPBP307CA0008.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:1::17) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA1PR04MB11381:EE_
X-MS-PublicTrafficType: Email
client-request-id: e83c73e6-f20e-4005-ba92-8e133223a20b
request-id: 4cf9724b-cf29-4094-fc9b-08df4feb60af
X-MS-Office365-Filtering-Correlation-Id: 4cf9724b-cf29-4094-fc9b-08df4feb60af
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|19092799006|10067099003|11063799006|56012099006|261102123227099003|261021121427099003|261009223027099003|261021123027099003|261009221227099003|261028144727099003|261022105027099003|261022075727099003|261022113327099003|261026121527099003|261026140227099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	Tl5pguNss/yJH6Qe7M1kAjbcYd5ErAz7dn41Aqg4NGxWVLktomeAamp+aGJp6XoNuh7biJWUrJB3ZXd4QlKIfhhdOjXHBnbb7r3PdL7iz6j29FA8j1wrAISAE7xckN5JeyrC/gmqDvaqLpainUpSc429H/ZKJJYHBbjSddmprW55R3JfmbvBQKkyyVBEktTWSFFsineqHy6sf3sa/IIg//Jr77uoS1aajHEhyS/HfcW9IWB3MMK28LrOrb+VapBqvBeSnyp7UNw4FhExzhTI+IU/KWeIQoNLIAMQUreuxgn+e1rtUalpojcvvu7PHP9oUJgkZIa02dhWH6BC0SLoysIL87QQtJgUy1vj9AbcIjZou3LFe7okkX46nUGT0e2t9Nj73AdYYZYyQjGydqveq8utmPWMzx56WgXtUmwK6f43y8d7XG9SeB6LR0m0bGrB4g7lf78dBfTiHkUqkTz86NaNmV68BMrCmG03ULxfEonya+CfOA01FfcFTtdx8NePDzerTUD2IvqAYYfQMbjz5JO7nB2hFLMPUoOTYdYLsjHFRSZpj2hbI4fXrdgYwV/jeSdoH301Eh/D5avbsz9CI8lG6/sOTnoHwYHpLraDD3IFI/gpBf/zLwaX3uR2k+ScT6nwUk9WZUCFm3G8DL1W5/8vfvYy+7y3cM8Gu76+pyU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(19092799006)(10067099003)(11063799006)(56012099006)(261102123227099003)(261021121427099003)(261009223027099003)(261021123027099003)(261009221227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261022113327099003)(261026121527099003)(261026140227099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?BFGl9dxyGI+/XnpWOA7OPsTc5NrQ0xScYnBjsi6katNxBchKVideJu3h0SZK?=
 =?us-ascii?Q?2+lVr3bKDro7gewDDAOW+glvOLlwiFADdO7tLE50lkfcBS2EgLNq438wIH1K?=
 =?us-ascii?Q?Co0ZwtSG1R1Ym0HDwfVA4StgdC7wFXYrDA78QIRW1hy45KoKGVFT3DoeOycf?=
 =?us-ascii?Q?HJvq2a0tjBzrQgXOsd0t7+lfW/TSRY+1Sf918c1f31VXb/pZjmWw5CUsRaQ+?=
 =?us-ascii?Q?rU97U0TriPaugaQtObDywZ5k59iepbH/GJ1+izhInJhR3jp0WweCPG117o6t?=
 =?us-ascii?Q?mJrS7orfx7FECE8ELxvftEoGnja1dsTvWwJJDZdrVDKM6318xagaROcPsJmK?=
 =?us-ascii?Q?PT9MlS53FtDxT1OuIuItkmBjOvvMlW5+laRkCTunkSZP8/z/obyDZxDroSbM?=
 =?us-ascii?Q?1XOeb0xzOuvXWJ2aZvdOMG38XCdZL6fmAKFSpSQ7G4QqeapKSdBAS6Gg++za?=
 =?us-ascii?Q?29YjDCvniHuQf4Aeh9vKoRrixwrpbte/SsSIfwoHDZIfsepZFMYMq+iKS25p?=
 =?us-ascii?Q?FQ6u7aaNXhojGMfoaghxpLAG3axgX4XnL6I+59b3dv1bUjqLLlrFz3NdLvCZ?=
 =?us-ascii?Q?SCBJ4El5IpboSh/at3nISBFrt02LSkVrG1ffays271OUY/+2XxZX5cK+1bR9?=
 =?us-ascii?Q?ZZAufPIJBLNVh9L1lHbjvmKi6esVRj8kk9eGNtmCPUzlFwebMVX89+WXq39Z?=
 =?us-ascii?Q?/gA3o2bMSu7lwgZFFaJEAQmLlgj9PIvYybTVSOiBq8JZa2D8rEkUn/3/G9mi?=
 =?us-ascii?Q?kg61tudVmff4FAv8H8yyTOKvMKmNJr/x4a8M47ADdh/kWdL7ZDksYwOAulqW?=
 =?us-ascii?Q?zHKpwAZBe3e0SWV4wXI8SMx6/IHjoswsNsvw2UV4hioX4njLGi+VdamVM0sf?=
 =?us-ascii?Q?W1y45Hduo7RuOa3Vgb/018FILOWp7QqJKiU5rZVU5OvsHNclSKMU+I9bUE9r?=
 =?us-ascii?Q?Hjnpn44XZOGqVwU3RH+1RRwvTxHCiC83IYHEIlZf8DUbHM/cRPNt4mEeBmDP?=
 =?us-ascii?Q?ex5qLIGimZSLrughtJXjfsXlfKJf/wKTLnAYtq7l4uh7VRb5aplbqmL0/5qo?=
 =?us-ascii?Q?rsa5D6jAWdtv2VyHiMkwpU1RSmmw6LNfmv6a97jEZZwT1SSaMsuGPKUzB3MC?=
 =?us-ascii?Q?zoqzifZc+/tZjgMS+tl4zjiS3hP8iOA9I/gl5zC1SrE5rcfwYP7jPb72v6L5?=
 =?us-ascii?Q?QzA2DZwGY2V54LlXrLj013VIZPpV9sHuxWeyfI2NSn1s2H0pM3O1h24mtOuK?=
 =?us-ascii?Q?4VtB9kAukozrHXCFZkeM/3vyDw2vjp1hU7H8VF6nuVBYW99gfufXbaRP6hU1?=
 =?us-ascii?Q?r3agzSYjPVeRG5jP/PuqSBeUw+/A9qKAiF/NX6TzpZQA1sE0fPl2JUmivJ6F?=
 =?us-ascii?Q?Qg3Kn70I26O9hjJjvkBtJmUG0zX7HG8KWlN+YD0r1c7stmOwflLP8yvBMGbw?=
 =?us-ascii?Q?morSfuBLJAGesPi7Lz7gkFV7JibmucP5nRnUWSKtV/8iGm0zUE//7XthSwj4?=
 =?us-ascii?Q?F8wlUCSqw0lFg+dP1Oe9qboXSjjpFIiQC1fIybIEJYfSTRshjhxtgCpJmQdA?=
 =?us-ascii?Q?GfL5/kQ2ApKzNbUWUO3CGwWK7qwWTO46V9A3s4EIiakFVXYXkZnN8ttMC5yJ?=
 =?us-ascii?Q?9+q2tSRmfZQu3xa11ld3EMLE6Ja4ugR7t/xrl2XYo+IcoMJQiX3uPnoMufvd?=
 =?us-ascii?Q?A13u6VUtBqoHunXeZZSRnhdL5HMW6CylD2abpdtGGbW+j+Y0VCaLzDVWdb4v?=
 =?us-ascii?Q?tMYU4yoJ/uUk7CMZQ3X/4Xyu3h8aKPJWHblKElK20iCqvWF9tuTV?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4cf9724b-cf29-4094-fc9b-08df4feb60af
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:40:46.8773
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zUOafE8f4AocAHxPXOuBcSOuhM0222GrAdWj0iDwt/G86DrilptfjMcB27mL6WJDKh/ZWuBs9yShfR9+nOznFl/qgM7Zrl3D/PGnZAPBvWH1d/ORmL2vGovTv7/auyuT
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB11381

On Fri, Nov 27, 2026 at 02:20:02PM +0800, Billy Tsai wrote:
> Commit f26ecaa0f0ab ("i3c: master: dw-i3c: Fix missing of_node for
> virtual I2C adapter") made the DesignWare I3C master's virtual legacy
> I2C adapter reuse the I3C bus platform device's of_node, so consumers
> can resolve the adapter by phandle. i2c_register_adapter() reacts to
> any adapter with a non-NULL of_node by unconditionally calling
> of_i2c_register_devices(), which walks every child of that node and
> requires a "compatible" property to build a modalias.
>
> The I3C core already owns and fully parses every child of the bus node
> via fwnode_populate_i3c_bus()/i3c_master_add_of_dev(), for both native
> I3C devices (no "compatible" needed per the i3c.yaml binding) and
> legacy-I2C-under-I3C devices (registered explicitly through
> master->boardinfo.i2c in i3c_master_i2c_adapter_init()). Since neither
> path marks the node OF_POPULATED, the generic of_i2c_register_devices()
> walk that now runs afterwards treats every child as unclaimed:
>
>  - native I3C-only nodes have no "compatible", so of_i2c_get_board_info()
>    fails the modalias lookup and logs "of_i2c: modalias failure" /
>    "Failed to create I2C device" noise for a device that is already
>    correctly registered on the I3C bus.
>
>  - legacy-I2C nodes do have "compatible", so of_i2c_register_devices()
>    silently creates a duplicate i2c_client for the same address that
>    i3c_master_i2c_adapter_init() also registers from boardinfo.i2c.
>
> Mark each OF bus child OF_POPULATED once i3c_master_add_of_dev() has
> accounted for it. ACPI-described children are left untouched, since
> OF_POPULATED and of_i2c_register_devices() only apply to the
> devicetree case. fwnode_populate_i3c_bus() always runs before the I2C
> adapter is registered, so of_i2c_register_devices() sees the flag
> already set and skips these nodes entirely, without disturbing the
> of_node propagation from f26ecaa0f0ab.
>
> Fixes: f26ecaa0f0ab ("i3c: master: dw-i3c: Fix missing of_node for virtual I2C adapter")
> Cc: stable@vger.kernel.org
> Signed-off-by: Billy Tsai <billy_tsai@aspeedtech.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/i3c/master.c | 24 +++++++++++++++++-------
>  1 file changed, 17 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
> index 01e05bad8661..f025c9e9a046 100644
> --- a/drivers/i3c/master.c
> +++ b/drivers/i3c/master.c
> @@ -3353,15 +3353,25 @@ static int fwnode_populate_i3c_bus(struct i3c_master_controller *master)
>  		return 0;
>
>  	fwnode_for_each_available_child_node_scoped(fwnode, child) {
> -		if (is_of_node(child))
> +		if (is_of_node(child)) {
>  			ret = i3c_master_add_of_dev(master, child);
> -		else if (is_acpi_device_node(child))
> -			ret = i3c_master_add_acpi_dev(master, child);
> -		else
> -			continue;
> +			if (ret)
> +				return ret;
>
> -		if (ret)
> -			return ret;
> +			/*
> +			 * Claim the node so that i2c_register_adapter(),
> +			 * called later for the legacy I2C adapter sharing
> +			 * this same of_node, does not also run
> +			 * of_i2c_register_devices() on it: every child here
> +			 * is already fully accounted for, whether it ends up
> +			 * I3C or legacy-I2C boardinfo.
> +			 */
> +			of_node_set_flag(to_of_node(child), OF_POPULATED);
> +		} else if (is_acpi_device_node(child)) {
> +			ret = i3c_master_add_acpi_dev(master, child);
> +			if (ret)
> +				return ret;
> +		}
>  	}
>
>  	/*
>
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20261127-i3c-master-of-populated-2ef07c2bb743
>
> Best regards,
> --
> Billy Tsai <billy_tsai@aspeedtech.com>
>
