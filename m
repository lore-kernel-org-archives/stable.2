Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796157998;
	b=q/i59bY3IGw9zXl4GKCgMzBJYJyRqTPB54SQ00khDNyTEJuuhaWCssbFDl+t1rjKHg09
	 hKrvOA659bezSssKtnUZdOse6vPRNegLubQFI4hxANKGr3XGczHbiIcH+oCkYVcDpxW8F
	 2KwCMDylipmyq2OIQlpYiJQvxoE2tOyMtAzVznBJ0YBsKbllGWYCOzvJFL/gd5CSOm/9/
	 2ud5eqG/mbDlBZo6hOjBNuHlticGBi2z/+YUO749981rc1mQEc4iIS186w258YvI8bEQE
	 KziDRhD1LP57BkujRDByXDihRQA47Kkq+lINpt2HaiJet/xL9mBg20V+aoq977vAfrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157998;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=9zrF6hzMPspUqc3x2/EeiKVNiPrkSGKFyc2LvlcS58o=;
	b=GHBMZLc1rQuFneVFt3w3xRgAjZyJhbU81gOppkfmMnFt4FTE6huZ3Gi9vtHT90tk2Ktv
	 l0s/2jQ7r6nUhfsNLvbHkY7/y0Nj0LdHqe3waIxXY/hAGFGHSU8sEVqE+yVe4jrMNLax0
	 g3bcOMZeaWJzLyE7L3wsmGGbKdu8QRor5ApiPLEkxr2IkKWNPirytBzUOi10TLOIBKgJb
	 6W+GEA0cPGRQwmQh7OSnuXwgrSz4JYlYXqUaDMvDOTzXDNck2rQQgBv9oxUwMFfZgSVpr
	 LSVkHRvvkGKxEL58WUjioCfIzf9KJ9Ggn1gIw8nTdX3+VhqPCNoGvmhoYCMnHsg5qgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=SuUNIFSi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.4
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011004.outbound.protection.outlook.com [52.101.70.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05477606A31A;
	Tue,  1 Dec 2026 20:46:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05477606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=SuUNIFSi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rC8kL8XE+jtVfvpTCLHU17YmzrUY8w3jdK0SOCZdeeZEIEhz1l2WWjWcTQ41DGvhSR7/q3Yq5Xm/ZT/s5E4bNg2xDVqRAUeAKWRGC1S+2AF/AYBdWi84yyVoCB2nlA+6vuO81BiMMpQZIg7uwuijtNi6xFOslcAOCZgZA16eCDnfshRupa2vPfpXIdLH/FMq1zRv0HP99NC7LZmfGsKsboOubzltUec0eaoKqPeQyx6pV8UhRy/8pl0hLx4R0/es2NMTTbnDVNi2HZ/Uu4IsSclWo2Ifib3AO6VhxIy+qY9zwJDqKddxY0nLdmpfgF952n9/KELq0A5D3RRTsVmohQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9zrF6hzMPspUqc3x2/EeiKVNiPrkSGKFyc2LvlcS58o=;
 b=BLxs0L9IpI3EDpBHfdHgDOiQwIQpgirLAEUOmNTEY9Lme1H7vuch+xsVwn0kMXROuWp5l9YsTaLPCvDOOH9HgWtw01IAR4BbBp1CEsF23kjQz3pz7mh9LXEhJE3pdV690w+M8Rj3LlWfIJs2hD/NztoHkpG3M/I7y/Ka+QD0tri9pYxlURln/6v7nr5vTllKiCuF67oeU6H+MLGx/JgXoDQuT+MGek5VWHXoBtBOaI/Z5DH0Rdg0lJhYHNK1QBgtkrHK1rcOxbiKA/Zlnzi4golRVmA+k6RKOU2cDnFSkucrShz5K8gu3WgxpvFIua4Xm9l30a5umJbGni9N1afcQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9zrF6hzMPspUqc3x2/EeiKVNiPrkSGKFyc2LvlcS58o=;
 b=SuUNIFSiAz5Wp/c4nkqpWuLC/mhFQ1Iibp7vO86XQztTx7e6fq/9YjJLiolPKqWGqNws5oMYwrfExRukyCYZLlFtrGV4RHSdr4V3TtkukAEKAvEO6/DVO3Pfb8v+m41DEGNN085mL8iQr3YexJewDhRB2AZbqH3nR6pRfoE5FARKDig7mlHZYmRonHJ79LJLFSNkYBjsg+GdeAdJHKbR1dprR/NJUSRbjN2qc7q433XSmnhi/ZsaOgffQHN6dPFpd8MvUV4vpcFW7yQbTAbp86ICeCtUJ0gqrI24lm5+QV5+QKsQxEEzGrzHAAo+X3a9HuZDhUxNb+ME3xP3z7Enqw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DBBPR04MB7788.eurprd04.prod.outlook.com (2603:10a6:10:1e4::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 20:46:31 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 20:46:31 +0000
Date: Tue, 1 Dec 2026 15:46:26 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Billy Tsai <billy_tsai@aspeedtech.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Frank Li <Frank.Li@nxp.com>, Peter Yin <peteryin.openbmc@gmail.com>,
	linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] i3c: master: mark OF bus child nodes OF_POPULATED to
 avoid legacy I2C rescan
Message-ID: <aw8yIrduK65Atcj4@lizhi-Precision-Tower-5810>
References: <20261127-i3c-master-of-populated-v2-1-c52095d00218@aspeedtech.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-i3c-master-of-populated-v2-1-c52095d00218@aspeedtech.com>
X-ClientProxiedBy: CPBP307CA0021.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:2::14) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DBBPR04MB7788:EE_
X-MS-Office365-Filtering-Correlation-Id: fa55da8e-f935-4c24-dc2f-08df4fec2e02
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|19092799006|376014|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261022075727099003|261021121427099003|261022113327099003|261021123027099003|261022105027099003|261009223027099003|261009221227099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	RxeGNcRHWcB7SRy+vZ+x/SMKxXIXrnalLCPRDTnK8Kxw9AB4kMa57JS0KIraac/9I1y4A7GkDgwSKVVhLQ/YF8k1neNPnv8ZaEy93zvPzSL3AmUofwRrOkWpiLDcZI3iNAhGbcZWLadyXBgCyxwyKzcprXHAhZid5tr6/fMm7Lso5e5sNMYjeVyLGWR98/MgfjRuICiO5Djv3JpboSREfyvkBaJezU3m/IpEoSI6RM/3MTqgamDDgZAX+P6WTqK9w+NolZFqk9ihnMQsULQ66tAWJrPJ0HyqRqNEcsytiYJ7t7JIR5HHmqhAS/V0B08OfesdQCzK1Qw/jVr4wK1PVsEhFcBMkxJmKkJF9gWldOSXTqmscflceBwyIJMUtJeWrPUlJ+Ub/P9Atrfk2dDjdGiaB0trpBSHM5JHRDBAQwig7cnTIJvxyuTw3zWIEcgyq4XBQ5fAuDE5iYvqiVzDv+GussW4Oz0StKQRlispFkJQh79+xVB3tmRUQwQqx6ayrEUK05d0t/9MNStJvGHH7vM5evEuDIZA8t6x0mh6AwxoXZKA1dTYGqUKg2sUMfD/pChO1JhbRlaGF1itJICR6neihXV8BiPjpvmDIz1n3hlxApXHpRRWMStfzTyoNEFD
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(19092799006)(376014)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261022075727099003)(261021121427099003)(261022113327099003)(261021123027099003)(261022105027099003)(261009223027099003)(261009221227099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?W+6ptIxmB4QHTda1Ns+8cn5P6K+yCxHYm8toYFaMyXYmJFzJc3xOzfwVyMdO?=
 =?us-ascii?Q?KTSL/la0Y0pHYQ8VJevoo+SqQqTqvv39mCBr2pRzAW/sGiNck2glY2sEV4rL?=
 =?us-ascii?Q?1n2KBradXsJU7RDyLEM8MO11HDNEAfE6TOlYYnYxnyzKS0eylHdIs82FPROe?=
 =?us-ascii?Q?QlJl1wwkR06t9reiAVmYQ7ITwWGYM2Z4hmcT1aRPn82vTLC8/bqyKalFKpyo?=
 =?us-ascii?Q?TNLpO8CmzcnkUzCsje7rpY9MRSbAJOV9tXfjzZ+jYJJOJc5+ASdk/WJb+Y8W?=
 =?us-ascii?Q?G9HhtH9CMpTPIKCcL0ynAS5h83lJgFjDA/qp7QBgq4binjyrBxkKPzy6xmc+?=
 =?us-ascii?Q?8ICXtlJZQPBSwWNeYUQr021F3ZS7i0qNnlj2bXYNltsJg72vvNmNGB7L/CoX?=
 =?us-ascii?Q?5w8s/Xy7eTYMH9ZYSwB2bFXJ6zcUtOm3GiRYZO03tsHPU6rKA5bvmTipdBh9?=
 =?us-ascii?Q?XQO9Ri0yNUNNf5Jl9DwtYGW194biXdPqHQ3qhla0fLJ1lJ3qOUPw+5S9LM1i?=
 =?us-ascii?Q?BPTAT6pm9ruGwBCZg3Ltjgae/fNfzuVGDqQlw7f3HSRX7ABeKxblyzPMXHXW?=
 =?us-ascii?Q?OREfy4+OtOVSGF8ZknFermy+i2X6uS7NFL2P8R7en7jKjVT3u2NIfYQK3n6h?=
 =?us-ascii?Q?c4IoqcVsoYaHcUSao1lgIxCIEmeWToU8kZkzfOqKmX3Rs0qtfw+dViBtZ445?=
 =?us-ascii?Q?f3YzQ6gEg4Qrw3N40/b4OM6lWtJLKARTSdlzQunVBXdI8TsBxxvTquPsJGOf?=
 =?us-ascii?Q?rN/cYGqvVn8vRKcGspKNjF/cWEK7IC1D6zWI9FuVhk9FYuiCcupZO0nXLXzH?=
 =?us-ascii?Q?DvLAVfpU95pvOOpcX0A0ItlxsrWF6+YrrZytX0kSUdiUtIf1BWMc4MOW7NU9?=
 =?us-ascii?Q?ukUgS1hLRxtfAgrbkVAfkvRfcIof0SQz9JHENYLUvyNeoHcJhUmQBL5lH0Td?=
 =?us-ascii?Q?cD6m5uIkggWdDA6d+Arn1M+Jb8ovoFluHGzf4WZqUSWItNoITZCk1dOHxLAc?=
 =?us-ascii?Q?f4p+UwmsNqAKPUgW3EqU5VNplJwwBoLRZZdJf6+skFlF0vP9yn3qYuNtDdaO?=
 =?us-ascii?Q?iOwQDpkRKF6U/BUsLQu8CiXYGzZ9yvmNxVfJ8ATpnWSVL+MNVSfNexU31RqM?=
 =?us-ascii?Q?4KiiHyXBUvBxnHhbVR20PcOQFOnepLpZV7GTGv/beYuP3/0imkwJC/Twc+Df?=
 =?us-ascii?Q?ODpL0t2DeaABe25CE89K4DgGKmGSgFqlhvZT0BKFRbz4/a6YcXeCtm7SHZz8?=
 =?us-ascii?Q?DCazhCx0GE0czDiw/+GivajhydsB+9xDRdLzz4C0oKdvbgAGwtTIWBdAbArC?=
 =?us-ascii?Q?iFvlx3qhhVZTVPJJajankanmriP2UcMfFicTTL/SO69n4IFD9oEl8/T2i3AF?=
 =?us-ascii?Q?r7tYU0BhiLd3IVBCnWzmnvXTcjqFxgYwCM6sGUpO1KjeXE4fIkSp+SW2uKNl?=
 =?us-ascii?Q?aZKd8tER40IwNzlP4ViQuKPYbmLi+hiQZsOIXwxGsK8FNHDxUZXk/4lm+sLB?=
 =?us-ascii?Q?Tedounu59FBXJuYtH/OaKMNzyWVdf3UPXwmDA7Tq0+8j7k6bAXkJaaueCrDQ?=
 =?us-ascii?Q?cT+ihmAC9SPyDlM8T1FqbaaTOs1YMyp88nKRyTlXUgH10bWxANNdcuJVlloU?=
 =?us-ascii?Q?3rVWUxijZzHCSdQMnA2/fJgwBPsLGA8nCOvwaG60vbeTVrPyzXl/QUiqYZxU?=
 =?us-ascii?Q?2aFW4WCcmAMRmxzm+HmMhiY2N5tJo4pgj3xiGCzGe1AdZ2C6F1EVMtc0FjNL?=
 =?us-ascii?Q?Xd2U7wt09jwjARP+rNOWMREItCjH8h9kgtf1f7jd/PB/EHbkR6hj?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fa55da8e-f935-4c24-dc2f-08df4fec2e02
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:46:31.4163
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OxCIgpllUbDUKFv2X9Px5YPd34IVTaTbyhYJRemaao7D9GqroaVKMWhp397GX8XixP3YJovXLh/NXsc37u37Zv19Byf7NWp2GhYlv0qX5rAxe1X8WCE8p3vq8KdChwJa
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR04MB7788

On Fri, Nov 27, 2026 at 02:58:15PM +0800, Billy Tsai wrote:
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
> OF_POPULATED is a property of the device_node itself, which outlives
> this master's registration. fwnode_depopulate_i3c_bus() is the
> counterpart that clears the flag again, called from
> i3c_master_bus_cleanup() (shared by the registration error path and
> i3c_master_unregister()) and from fwnode_populate_i3c_bus()'s own
> error path. Without it, the nodes stay claimed after this master is
> unbound or fails to register, and a later re-probe or rebind finds
> them already marked and silently skips creating their devices.
>
> Fixes: f26ecaa0f0ab ("i3c: master: dw-i3c: Fix missing of_node for virtual I2C adapter")
> Cc: stable@vger.kernel.org
> Signed-off-by: Billy Tsai <billy_tsai@aspeedtech.com>
> ---
> Changes in v2:
> - Also clear OF_POPULATED again on teardown and on a mid-loop probe
>   failure (fwnode_depopulate_i3c_bus(), called from
>   i3c_master_bus_cleanup() and from fwnode_populate_i3c_bus()'s own
>   error path), so unregister/rebind and a failed probe do not leave OF
>   bus children permanently marked.
> - Link to v1: https://lore.kernel.org/r/20261127-i3c-master-of-populated-v1-1-29d2a6a5509c@aspeedtech.com
> ---
>  drivers/i3c/master.c | 51 ++++++++++++++++++++++++++++++++++++++++++++-------
>  1 file changed, 44 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
> index 01e05bad8661..e85307678fdc 100644
> --- a/drivers/i3c/master.c
> +++ b/drivers/i3c/master.c
> @@ -2667,6 +2667,8 @@ static int i3c_master_bus_init(struct i3c_master_controller *master)
>  	return ret;
>  }
>
> +static void fwnode_depopulate_i3c_bus(struct i3c_master_controller *master);
> +

Can you move function implement to here to avoid forward declear?

Frank
>  static void i3c_master_bus_cleanup(struct i3c_master_controller *master)
>  {
>  	if (master->ops->bus_cleanup) {
> @@ -2681,6 +2683,7 @@ static void i3c_master_bus_cleanup(struct i3c_master_controller *master)
>  		}
>  	}
>
> +	fwnode_depopulate_i3c_bus(master);
>  	i3c_master_detach_free_devs(master);
>  }
>
> @@ -3353,15 +3356,29 @@ static int fwnode_populate_i3c_bus(struct i3c_master_controller *master)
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
> +			if (ret) {
> +				fwnode_depopulate_i3c_bus(master);
> +				return ret;
> +			}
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
> +			if (ret) {
> +				fwnode_depopulate_i3c_bus(master);
> +				return ret;
> +			}
> +		}
>  	}
>
>  	/*
> @@ -3378,6 +3395,26 @@ static int fwnode_populate_i3c_bus(struct i3c_master_controller *master)
>  	return 0;
>  }
>
> +/*
> + * Counterpart to fwnode_populate_i3c_bus(): drop the OF_POPULATED claim on
> + * every OF bus child so a later re-probe of this master, or the legacy I2C
> + * adapter's of_i2c_register_devices() walk on a different master sharing
> + * the same of_node, does not find these nodes permanently locked out.
> + * ACPI-described children were never marked, so they are skipped here too.
> + */
> +static void fwnode_depopulate_i3c_bus(struct i3c_master_controller *master)
> +{
> +	struct fwnode_handle *fwnode = dev_fwnode(&master->dev);
> +
> +	if (!fwnode)
> +		return;
> +
> +	fwnode_for_each_available_child_node_scoped(fwnode, child) {
> +		if (is_of_node(child))
> +			of_node_clear_flag(to_of_node(child), OF_POPULATED);
> +	}
> +}
> +
>  static int i3c_master_i2c_adapter_xfer(struct i2c_adapter *adap,
>  				       struct i2c_msg *xfers, int nxfers)
>  {
>
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20261127-i3c-master-of-populated-2ef07c2bb743
>
> Best regards,
> --
> Billy Tsai <billy_tsai@aspeedtech.com>
>
