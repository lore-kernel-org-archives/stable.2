Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798042110;
	b=ucX3BT4esMD/ERl3WVaRjXTrqalXKMsFzSDL4gWWnpMq+Mwrw5K63z9+ixCAcrt+G7W+
	 MatyzIcDE/SSl0PxmZIIj9rCcPXyzv8RaLvM9CgAOqi+fpishMQ+il3qaYygrfnPhyVBJ
	 orH84OgspN5ekaOU/PxeEXENtXf7WMJ41OPZkjYovcJqJo8j94GU+5BiQlaxMD8LJ4U3r
	 MMAH1jM0MOHAkglcGajuGG05+0mRWPU8/7hcl46NLXNz8YoJZ6i2zQCq5Boe1WISYI92g
	 7/NeUx8UC90AFPF98+IEFb5QzYVb0M0qgJl9A/l/Ba2GXvpp2LnB9rS65m3P3f1Sokw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042110;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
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
	bh=CPGmuFvgxVHG7QHh9vIi/7Qkcdaz3Rbwk6mSEMVj1GY=;
	b=2y+wrmUHm+PwaTX3DClHyRGlxG/rKUmtoKqFxWC/k5fpLMLEDHSMfHVe02HPi0FmUg7b
	 +TCkApi/BCxLBPyFhIdA0jYjmN74XSlaP+4597yYYLYS0cOwxvkhYPPS3bTgaELahaLi8
	 3k/wC/Ec0fpF8FEf0AVKlPpa5KrVJMJBL1HU3H+Q5SNPEVKS5sG/L3ff1FnsRZk/dX7BS
	 ZB3HfMv/lRmtoWOqSXazl7rfYEeMGp6IJwgxF5fhWNBuadxZNdQn/cCtKkRRPgc4mESH/
	 sUUCDvW8R9fMU3CkWPtds9ZSxmy05m+TACuNG9Qn/DM3+HqHi8xdit5lgsnSELNdKAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=jBbgWXaY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.58
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011058.outbound.protection.outlook.com [52.101.125.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FBD3606A33E;
	Wed, 23 Dec 2026 16:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FBD3606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=jBbgWXaY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BFVjCOl9/+MDrQFzJLNc/Myh5gOINDrj1BV9VC5c0UcaoFRsqPE/UCPz9CDoLeDwXS1hGrU33GHPzN/uOkTJinHfX0Gr47OeaHJJADV/rLLMR1P0l/fu40mnKUhD8OZQNUBPl2D8cdLtnQRowDrNDenQsfQ5QL1ZH4Jz84rT9XTIdDeiQOH1AZBlv4BheY8GK0L7ddX+i69TdzTqRgLXr1ysg/ZR6zX7HR+ZSLMhj+tOJxeADrym4vGt1svGURn/NolmjbbFjOMXyiHOGOTi8slNF2+Z4LUIZNhSYViMhAT9Y+ZmdAmdqnt+NUNw1X/bY2/mRv3oASN/Ay/ol2ZRmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CPGmuFvgxVHG7QHh9vIi/7Qkcdaz3Rbwk6mSEMVj1GY=;
 b=GnRUhTCRz/NKwnda3Lg5F99N6AjaH7VsusMNeX5mU8Hnp9LkrNOAw1S8ROlaRKppQbpNxVdFBcD+yat9dK+Of8Fn0Dbg1nw7RoHgd296lREMrNifHDwY5wsokdDCM1pcxTohjzKgGpLCQ8Y0Fa0LURA+Ud6byRhvCJQwCJO1pHzAQe/fx1XbPXSdZBwwxybAUK8+QKyr7K8Y2HweWReB8agQbUROfJm++Bq2CMACabVNlIfRx+twwuKzgsy/6WfliUwDhX91Ix2Ja8JMdkBlFqZF81lrVPTnI2AmXi4SYs9tqSfQJk3m39uTGcW5PyPc0aQnaKLRY3vRnBRtwBs63A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CPGmuFvgxVHG7QHh9vIi/7Qkcdaz3Rbwk6mSEMVj1GY=;
 b=jBbgWXaYhFmZi8TBTWZCc862g/ZOT/hgmBsiyqJyTrzpDz3SKy3NIWP/wFvA2Ifh3JNO/MH8cpYGS2pIHQfZ23N25KFGqDXi9D4lF35Nu6vW1JQeFS2a/ycUm8g3mh3OCLHHITZIlV56nu0zR5j8tPCaBL8+NUuIruTlOEZF6Eo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYRPR01MB13134.jpnprd01.prod.outlook.com
 (2603:1096:405:119::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 16:08:26 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 16:08:26 +0000
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
Date: Wed, 23 Dec 2026 17:08:08 +0100
Subject: [PATCH] dmaengine: sh: rz-dmac: calculate residue using CRSA/CRDA
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-tm-ssgrlpcsrc-3223-overrun-audio-v1-1-66a05e245434@bp.renesas.com>
X-B4-Tracking: v=1; b=H4sIAOfxK2sC/yXNQQqDMBCF4avIrDtgIoh4ldJFmkzsFJvIjBFBv
 Htju/ze4n8HKAmTwtgcILSxck4V5taAf7k0EXKoBtva3ljb4fpB1Unmxat47K4pbyRSEroSOON
 ggh+si72JLdTMIhR5/13cH39reb7Jr1cXzvMLzwreLIQAAAA=
X-Change-ID: 20261223-tm-ssgrlpcsrc-3223-overrun-audio-81dc82af61f0
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Long Luu <long.luu.ur@renesas.com>, 
 Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>, 
 Biju Das <biju.das.jz@bp.renesas.com>
Cc: dmaengine@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 tomm.merciai@gmail.com, 
 Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>, 
 stable@vger.kernel.org, Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798042102; l=5060;
 i=tommaso.merciai.xr@bp.renesas.com; s=20251006; h=from:subject:message-id;
 bh=RiaNw+dRNGWqX1HSS333uVr2WIXjnA4OgscDBqYTGiU=;
 b=r6p2wd4RAeUdYRYmEuXPmzqJ1OuM4P2jjVIrVEbZwLcf58hB3oH5/50Rgr1lEnGnde72PnKvy
 tWCqNWmlP9OAW0v2qwQjCnucALMim3avdN2tB8jyF4LjsRlbup1mmrM
X-Developer-Key: i=tommaso.merciai.xr@bp.renesas.com; a=ed25519;
 pk=J15CiW2gJfhl906eXCszPfqo+ddBW7v9wVMkAFyVDys=
X-ClientProxiedBy: ZR2P278CA0069.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:52::15) To OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15)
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|TYRPR01MB13134:EE_
X-MS-Office365-Filtering-Correlation-Id: 127f1a61-af5b-4eb6-0ec5-08df610efa68
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|52116014|376014|11063799006|56012099006|38350700014|18002099003|261026140227099003|261021123027099003|261021121427099003|261009223027099003|261022075727099003|261028144727099003|261102123227099003|261022105027099003|10067099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	ybBO5ZAuF887GcT133Aw8BtHQmOFE6zs6eohZOkVk3cNpe+Lp9XeebJly4PnUol3oqZMiYfNds9WtZpWGfgdtNETupMLkeAFVK+XZtRI8Nmr+w9a6l7rBunxenesuIIyGMIUtvg8CqwLmI65DLbqRjR5MG2mcgrE+gpz+RFOGxCJZV8kX/6CbXtKfw8CsAcUa8/jSZhuu4irJXevr1UxiZGfE2X4fPSUoq3lvtB5GLAxXg9FB01tcXmJ65iuyf77Jn/yLv2YvesSimcJAQa6aiYYy1hAwN4kSC2gTh0eAY1lrnuYyobNgUNKPJ+jcoZw3eJCd18BCbPEqrF+vAc90ondHyrqDj1jyES86STH5zpyHyDkb3yBBcsbfOeX07OpDid+06tue4ZMRuNSjF+3m5xUrDVv93wK/Kln6nL6BTIKUsXaJsAPMpdr2rXxBctFraOD+iBvuO93K9dG4rhJxlUxZm6YuODZ0uqFVaz59nhz/Y7iH/c7R2rQME1zS0dE5NHBjGz+VquBAEIqIMZB5qlzdMtdHYVhLrvc2OFo7Y/IxZp4ByZWNCtJw0bkWOrHWQ/IODWU0mjsf8CQD4Ilq/GnGQqcXf+PCNdf205eDT42JCrc9UWJhTRhkS5DPbd6s/23xS352TT7U2IdvwQug/38FzFNVdrmcd3nsj4BA8tk8GhIsaTwG8j/43cMllyD3fFkylXjg1gbYs//5Yi0gXDP7deayPQ94agYK6/U0zM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(11063799006)(56012099006)(38350700014)(18002099003)(261026140227099003)(261021123027099003)(261021121427099003)(261009223027099003)(261022075727099003)(261028144727099003)(261102123227099003)(261022105027099003)(10067099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RDlRUUZRWWJCcENuTWVEeGRSVXdvT2lnMnhjRWNvZnRrRTZDT2o2S08zRThj?=
 =?utf-8?B?a1pwdkUxMU5Kekg3NVBGVjN2QzZ3OFNLNnRWUERaaERySUNKU2FnSWYzNjNp?=
 =?utf-8?B?Y3k0NklicGhFd25EQjd3VUVyVkFlTytYcXcyYkVzMlo3SnJqViswZGJVRWx1?=
 =?utf-8?B?b29HejU3ZnpJK2pPN1V4VW1QeDBlR285S01DMUxqV1JSU1VqY2dRNC9YUUxm?=
 =?utf-8?B?WXJqTGc3NVVIZis5NFlJU2RjRGVNemtDZ3A2dWg2bGw1K1dkMkQ1cXNXRUJP?=
 =?utf-8?B?T0Rrc0w4MUtOTEtrQ0RPa1pZOFZpemxaSEt0MTZtYTRpNFIrTy9HT0NzUVBm?=
 =?utf-8?B?ZTUvTnpDTWNhM2hMUmxGd01xQ253Y0VrRU9xNW9KTUNrQks4WnlMbTFOUVpx?=
 =?utf-8?B?bUhhaFR2WXRmKzlDZXg2VEIwU3hyZ1pzSis0M1h5c0xxOWwrR1pJckcxOVNM?=
 =?utf-8?B?bnBUY1piTUdwQTFwTEdvNUNwZUNpbS9INm1EVnRmMytzUGsrV3N4VXdDRmpw?=
 =?utf-8?B?b1NKNTkxeE5paWQ3aWswRjhHQUVGNzVydVlScng3bFViWDVYZ2NiMnJkMUtT?=
 =?utf-8?B?MjRxNS9BK3hLM3Q0MDkvQXU5ZHFPZFFVRlJKMFNWRWlxcjl0TGQyYWlnby9U?=
 =?utf-8?B?ZFZ5YTJSUmVhS1l5S2t4Y2pjemtRd0J6dzlVNWFEekhkenN0OU9sUGNpUlpV?=
 =?utf-8?B?Yy80RHpXeUdwS0JQblc0K3dTQVZBcThLcFFuem9HN1pXWmg3R0Vnb2Nrakgy?=
 =?utf-8?B?dC9vcTRYMzArbjV0RDlhcDNmYk5wbDJ3RFdUNm5hODhDVWpHWU1NVXZPQVlt?=
 =?utf-8?B?MjZ4eUpHeFZSbFVjdUNDSkRhbWtBT3hLS1JYcytvaFFRbk0zeUJrQncxNXE2?=
 =?utf-8?B?WlptTzlxVWY0dndDdkRWZm50UUlFMUtuMnVBSm1nZHY4SWhCbXhCUjJHRldL?=
 =?utf-8?B?TldObnF5UkR1SHhSR1F4eWl6clJhOU9iYnRIdDgzVkw2Ym4rWWZORWV6NVpZ?=
 =?utf-8?B?ZExNSzhGZmR1MTVhTXFmTk5ZRjNSQXpuVUJPbUl0a1Jtems2d0JzaCtvM0JV?=
 =?utf-8?B?RVRid2xhb2FLYmdiaGI0M0FRTVNYWXl4UjZBNmV0b1VsZEtCUEJ5NDZ2M3lj?=
 =?utf-8?B?SHlUazZ6Z1hpenp3VUJFeFBEVEhINjc4NjM3SURxQ0hwSHhaWWFnYlFGTHZ1?=
 =?utf-8?B?b0JpaU1LbWdsNzNsQnl4RjNVbzJKL2JPVFpoRFNoVnRZT1FzTnpad1JQMmRv?=
 =?utf-8?B?WVFGWjhFVTBhdDA4c0tvWlQwdzlUT2tSdjRuUXdnb1pKN1RvM3lweUtMK0Iv?=
 =?utf-8?B?SDlrMmtRNTRYb0c4MTk0UDVJaGwyVmkvTDR6K21lYXNrZDZDYjNBQUZUa2ta?=
 =?utf-8?B?emRkVUE1RHYzR3VkamcwbGFsSEdIbDIvemFHcEN3VmFhZmc4eEtyNkhhOTM2?=
 =?utf-8?B?aW0vNllmN2ZKd3NEeE4vNnlWUFZXVXByNHA0Mm9GaDg3djMzdmg0U1pMZkMv?=
 =?utf-8?B?czBDeWJkczdvY29PenptWXVGUHNmdmt6WjhWYlUwbTRqdVdIdUxRKzQ1SkZJ?=
 =?utf-8?B?bDJXbU94STNJVnV2TElNVEhJTUUxWktzL1FpQTFYRkM5aldzZE82S1dGQm53?=
 =?utf-8?B?blZ5UEtWdnlpQmFTbFpHcDFKSUdlV21aV1lXZmlnbUc3ZVlHd0dNQVJ1cTA5?=
 =?utf-8?B?MS9pK0Rnd1AzSkRYUzhEK3NlU3hqQTZ4Sk5adklJck5vcUNveUYvNTdCeENQ?=
 =?utf-8?B?VVVhR20zVFZUNlFZb28xMWZTdC9UUElwWUVZM3ZjSnprWXVYRUtpSVFYWDY3?=
 =?utf-8?B?WmU5WmVvR1N4QlZyREtsRTBrRXhHcTNQSHZ1TUFWV1A5VGFBT21wRjFZMHNL?=
 =?utf-8?B?Sm9NdVBaeGxYZVRyV1ZNYTBUcE9BOXUzWFIyb2NQbUpocUtBbVF1TlNlR3VO?=
 =?utf-8?B?WFFieHI2OGlVYWY1NC90ck5WSUg4aFQzTDFac0E2WFpaS2JHM2x3V1Y1aUo5?=
 =?utf-8?B?ejMvelNHNXgzc3lua0RPY1hRMVhmUVhNQVRDY1ZBMHkwUUR4THhUWnFIaFhp?=
 =?utf-8?B?QWNJallQeTU4QWh0SDluaTdDek9YRkxEL2VMY2VaTkpFbUVUSFZkQldPSC9w?=
 =?utf-8?B?b2JDRUM1MmlrWEI0VHlsS0NENUZ2a2dQUUV6aFJ3QVkzbWhzTUw0SVk5S2M5?=
 =?utf-8?B?NldyNC95K2ZjUVg0bXZUcVRNb2srTFQzcm5oRTBMSFpLOU44cVQwVDBrZ0xP?=
 =?utf-8?B?b2VXS2hxR2tZb1lYcDR3UjBjaGVxN0h2aUJ0WjcxOWJSY3NSakJwVTBDUGY4?=
 =?utf-8?B?ZXhzeHFBR2Y1WmhwL2drSGtVVTRWQ0V2alBTaitLMWVFVWM0SnFSS3dwUlAv?=
 =?utf-8?Q?zEuZahlvx9lmtuKzhMHDymD6fqqY+5S4sWL55?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 127f1a61-af5b-4eb6-0ec5-08df610efa68
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 16:08:26.9101
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 43Rp1CrUc942qdSsCJQ+Xkhg7c8Jo7sURH8U+BRHLtLB4NCKW6393rvFpbwSaOB/+WZVKIWrn15iCUbS1aJCR8XFiO9eqKsxvQg5X2azyF1eYE/erUYuRD6ga2Vew61D
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB13134

From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>

The residue of a transfer is the remaining byte count of the current
LM descriptor plus the byte count of every LM descriptor after it.
rz_dmac_chan_get_residue() reads the first part from CRTB and
rz_dmac_calculate_residue_bytes_in_vd() sums up the second part.

CRTB is cleared when a transfer completes and is not loaded from the
next LM descriptor until that transfer starts. During this interval,
CRLA may already identify the next LM descriptor while CRTB still reads
as zero, causing the residue to appear like it advanced past.

Calculate the remaining byte count of the current LM descriptor from
the current address register. Subtract the programmed address of the
LM descriptor from it to get the transferred byte count, then subtract
that from the transaction byte count. Use CRSA when the destination
address is fixed and CRDA otherwise.

Do this in rz_dmac_calculate_residue_bytes_in_vd(), which already
looks up the current LM descriptor, and read CRSA or CRDA where
rz_dmac_chan_get_residue() read CRTB. Remove the unused CRTB
definition.

Ignore the address when it lies outside the buffer of the LM descriptor
in CRLA and count that LM descriptor as untouched, so that a late load
of CRSA or CRDA does not corrupt the residue.

This only works when the previous LM descriptor used a different
buffer. With the same buffer, the old CRSA and CRDA values are still
in range and it is impossible to distinguish stale values from
intended behavior.

Cc: stable@vger.kernel.org
Fixes: 21323b118c16 ("dmaengine: sh: rz-dmac: Add device_tx_status() callback")
Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
 drivers/dma/sh/rz-dmac.c | 35 +++++++++++++++++++++++++++++------
 1 file changed, 29 insertions(+), 6 deletions(-)

diff --git a/drivers/dma/sh/rz-dmac.c b/drivers/dma/sh/rz-dmac.c
index adad6e34d16b..576b0d5e7ee7 100644
--- a/drivers/dma/sh/rz-dmac.c
+++ b/drivers/dma/sh/rz-dmac.c
@@ -147,7 +147,8 @@ struct rz_dmac {
  * Registers
  */
 
-#define CRTB				0x0020
+#define CRSA				0x0018
+#define CRDA				0x001c
 #define CHSTAT				0x0024
 #define CHCTRL				0x0028
 #define CHCFG				0x002c
@@ -930,12 +931,13 @@ rz_dmac_get_next_lmdesc(struct rz_lmdesc *base, struct rz_lmdesc *lmdesc)
 }
 
 static u32 rz_dmac_calculate_residue_bytes_in_vd(struct rz_dmac_chan *channel,
-						 struct rz_dmac_desc *desc, u32 crla)
+						 struct rz_dmac_desc *desc, u32 crla,
+						 u32 craddr)
 {
 	struct rz_lmdesc *lmdesc = desc->start_lmdesc;
 	struct dma_chan *chan = &channel->vc.chan;
 	struct rz_dmac *dmac = to_rz_dmac(chan->device);
-	u32 residue = 0, i = 0;
+	u32 residue, start, i = 0;
 
 	while (rz_dmac_lmdesc_addr(channel, lmdesc) != crla) {
 		lmdesc = rz_dmac_get_next_lmdesc(channel->lmdesc.base, lmdesc);
@@ -943,6 +945,24 @@ static u32 rz_dmac_calculate_residue_bytes_in_vd(struct rz_dmac_chan *channel,
 			return 0;
 	}
 
+	/*
+	 * Calculate the bytes remaining in the current LM descriptor from the
+	 * address that advances during the transfer.
+	 */
+	if (lmdesc->chcfg & CHCFG_DAD)
+		start = lmdesc->sa;
+	else
+		start = lmdesc->da;
+
+	residue = lmdesc->tb;
+
+	/*
+	 * Only take progress into account if CRSA and CRDA are in range based
+	 * on CRLA.
+	 */
+	if (craddr >= start && craddr - start <= lmdesc->tb)
+		residue -= craddr - start;
+
 	/* Calculate residue from next lmdesc to end of virtual desc */
 	if (channel->status & BIT(RZ_DMAC_CHAN_STATUS_CYCLIC)) {
 		u32 start_lmdesc_addr = rz_dmac_lmdesc_addr(channel, desc->start_lmdesc);
@@ -968,7 +988,7 @@ static int rz_dmac_chan_get_residue(struct device *dev, struct rz_dmac_chan *cha
 {
 	struct rz_dmac_desc *desc = NULL;
 	struct virt_dma_desc *vd;
-	u32 crla, crtb, i;
+	u32 crla, craddr, i;
 	int ret;
 
 	vd = vchan_find_desc(&channel->vc, cookie);
@@ -1000,7 +1020,10 @@ static int rz_dmac_chan_get_residue(struct device *dev, struct rz_dmac_chan *cha
 	 */
 	for (i = 0; i < 3; i++) {
 		crla = rz_dmac_ch_readl(channel, CRLA, 1);
-		crtb = rz_dmac_ch_readl(channel, CRTB, 1);
+		if (desc->start_lmdesc->chcfg & CHCFG_DAD)
+			craddr = rz_dmac_ch_readl(channel, CRSA, 1);
+		else
+			craddr = rz_dmac_ch_readl(channel, CRDA, 1);
 		/* Still the same? */
 		if (crla == rz_dmac_ch_readl(channel, CRLA, 1))
 			break;
@@ -1012,7 +1035,7 @@ static int rz_dmac_chan_get_residue(struct device *dev, struct rz_dmac_chan *cha
 	 * Calculate number of bytes transferred in processing virtual descriptor.
 	 * One virtual descriptor can have many lmdesc.
 	 */
-	*residue = crtb + rz_dmac_calculate_residue_bytes_in_vd(channel, desc, crla);
+	*residue = rz_dmac_calculate_residue_bytes_in_vd(channel, desc, crla, craddr);
 
 	return 0;
 }

---
base-commit: f601267f05a579b7623de3e6d12884861b6c95e3
change-id: 20261223-tm-ssgrlpcsrc-3223-overrun-audio-81dc82af61f0

Best regards,
--  
Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

