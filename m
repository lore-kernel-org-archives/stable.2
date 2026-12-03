Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.191.81
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796316088;
	b=yR2I9NO/SqPF0Jq4AUM9//OLY7DHZUp/uSfCeViLaEXh5xLn0iX6eSFY4734oPh0U/1E
	 uIUgYiqxnRqmxX09cMvCCpGbOWMuAF5HUAM/H0jotb/YTNnohUstPscY4o0CmhmQmukoq
	 L9BlulHnG+u3kL12VzPQvIpzASnSd0xDXi+h4aiKZlnYLuBUj4ZRWsmrh5TU3vDpkV65f
	 2hKT4KWex03TxuxC23aQr2ul+XNXjC6xP/thr3yqWzT0E8s/GREVvi+GlnIX/UILUkixa
	 mmid+pq8YRRxFzpl0X4DPwuJDGpDFnQxtEyGueBEV2svU4LQhHgzbYue3Ddl2TBslvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316088;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=vYgfFwJl0cCMLRQ2S2FTwWVRSRY+IzsmoxKd+dibjlQ=;
	b=P3GhwHFMkdXAlxVVGp0x8QXUOy36gR4X++pLtR959GRiFvjlrvQtzhcTC9N/38DJLQor
	 XomUMUvG+XwVUg5Ah4C4zqXAyBc+Bc7SAeiBvCQVrtPwkGaOZcCIw+6yZWus5eLEbKOKe
	 mEzVeY7+zsU33OT5x8CgFpZuY/MbzBRoETSjKmUKK+Lo9phIsQPuIpw0L2TS3O0QK1ZUZ
	 cxkKY6zZ9hKrAslgzdVUsw5cPE9UCwCyk1QDbe4qY0p+tnGNakV4mp20SduiIzypfzMmC
	 eVGVZsF23c2BF/Nv3ECjew5AqVlongU2WCteCO9TJpcOdd6KpeAdzVE5uwk6JIVbtnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=ukZLonbJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.191.81
Received: from YQZPR01CU011.outbound.protection.outlook.com (mail-canadaeastazon11020081.outbound.protection.outlook.com [52.101.191.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04DD3606A32C;
	Thu,  3 Dec 2026 16:41:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04DD3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=ukZLonbJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GnsmInMKapQE1WJG2YiYcCeAXCkIJLoJ9yV2ScS7rhYfF6Qv1dzlIbFv2/tCqImyOmXjXN0RlbaYVDnJN4o4LhV/4DdelMDHnQGt5nWdsKMDlxngobmSeuIMDHYfc6aiXt4BU+z/uds29gOeTzpMAwscEFUGT/dBiG/4jEHxaVPRfuIVW7Ob8Y3FP8SjmuPSQuPZffmJy2yRQ4kedQpJ5xtEVJy7UaLst7I8NNSbla87L8TnQMyYMllxrqkpNph+aHFyn/BWepFEfPZ0uQlbEKYWa5HaFlFw7TNLeA0h/uMlkE0SnjDfemc7ljaKkeViCRPmA6pVBHqGK+3w9ft9Bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vYgfFwJl0cCMLRQ2S2FTwWVRSRY+IzsmoxKd+dibjlQ=;
 b=qSu5Mllwnzvrg3aa43FrUxbgUMsgRCyHIqj29CP21AZYAqvN/Rp97ydtAhX1E/DDAE8dLirlCdBlIJVrfJTFejtEt3jXXr9QXtRft/vC6SNekgd58YFwU2kehIJBHYdtqaxulAhA0i+a42pJ8mlCx+UU//8zLj6bqJdhDKMAjMJatEQ4W+Yt8T065s0znHUaAvb7fziJ6ELfxkExYBiFWwPU5e8PDVRd1+vLfY5YZgFsUXR0xH462hqZGy9xDkON+HQO4bSoBwb8zHuGL1i28SuwdqsVTPxPd6GWuiunh78lu+N3Tu+5XPWuIPVteuFFhRi78gj8duch1Kkfhz/KXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vYgfFwJl0cCMLRQ2S2FTwWVRSRY+IzsmoxKd+dibjlQ=;
 b=ukZLonbJ8QOt9nsBXIpn4wlZxMYMuYOtAQVkjtG2EK5t++oOUxNEIrBzEN49ECF+eb6nZuVlCnhR7YHCk7FXM0DMKY9WsuCD51gQODzuvx0yL9jHRl5q0XPIpl649lf/mS1sRNtW6hcWjlzhDVbrWwTE81i4DTKzvZ22F+7xv0Eb+tFjj35OjKfHIzXyZvqd55/uojnQuMPGnZt77un3SIz0NPLIPaSShDs8YcRIkYLr9Jni87FagGdl4T+u3Apn9Dm1tlJcazxl5Ti9hIRfp7r0sS5W1J8Twyil9iMysQW1nnEw3dobmRMFjC7lAUWaiymekpd87cnYC2b65Ugdrw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YT4PR01MB11625.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:152::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Thu, 3 Dec
 2026 16:41:23 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 16:41:23 +0000
Message-ID: <ee333f31-f0c4-40a1-9a85-f58db3263818@efficios.com>
Date: Thu, 3 Dec 2026 11:41:21 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 08/16] LoongArch: membarrier: Add full memory barrier
 in switch_mm()
To: Huacai Chen <chenhuacai@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 WANG Xuerui <kernel@xen0n.name>, "Paul E. McKenney" <paulmck@kernel.org>,
 loongarch@lists.linux.dev, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261127185822.158216-1-mathieu.desnoyers@efficios.com>
 <20261127185822.158216-9-mathieu.desnoyers@efficios.com>
 <CAAhV-H7b5trXwZX6tUMz3DbMAS+vz9xKr0M5Hz0PQc1VsN9vLw@mail.gmail.com>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <CAAhV-H7b5trXwZX6tUMz3DbMAS+vz9xKr0M5Hz0PQc1VsN9vLw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YQZPR01CA0109.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:83::15) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10)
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
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YT4PR01MB11625:EE_
X-MS-Office365-Filtering-Correlation-Id: 9b44f11a-a613-4f65-791d-08df515c43f2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|23010399003|1800799024|366016|376014|4143699003|5023799004|261009223027099003|3023799007|22082099003|18002099003|10067099003|56012099006|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261102123227099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	CiLrhWIf2TjjlfU5pDqUFeK1OXoMjWutN9FqVj+xazC15z4dSLnfOVQ8HZp9Grln6Ztg8Y70cF7ILlkqXign37YsaBDKTSW7kaz2fn3EENUqlZu5PVjRzImKi3TDOjWpMZpdz/4fUlg5KQUDoTL1tVL1BHDz1fkODCLT2w4bKkLJzCabZmmimqltSZD1x1FoXNS8Fp5H85vWEFexRjoxZbTwEM5gy9AT2uXDVHam8h+mIXAnZ8wxI2C15+f19MrKJdk5Q+X3AFC3obkVOYm/0PWaHvYTT21SMp3whCLlBcgisB9bCO50htujPz8iYynWnbH9vi2FO7qseTNFrIsmVMUWtobFFYVFXEATsdkGJni2SZGKcyGdmgSkjz4HS9f5GcP/zFh7rMINW7RyN3pWQM4bMFHmZB2LJ102EXEg8tj66cbYUa8o612bk41PmMC1jN68kwdFBLKVpYokEjd0i7pOf0ut7jBEriT3sWJUHhwb+2BpVVonufOtLWEKOAq9sgQwNQJK/1sqTyZBXLCI+cuaGlI8wAFbpd8fhIHGjBR4rFjMeaMQBh+hSIp0r/QbfYM02SJx+z5kQC2EXy8tau51Sauf6UoBFgnHrl9Sz/k=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(1800799024)(366016)(376014)(4143699003)(5023799004)(261009223027099003)(3023799007)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261102123227099003)(261021121427099003)(261026121527099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NUY1WWhSZXVWUWhvTjdBbnNMOU1HbS9BMUZLbHBQTU9vZkkyS01CM3NoZ0Z0?=
 =?utf-8?B?bGhaSDlPVmlFU0RXL0E2OEZJNW44VmNPVkxCNHRtUFNFdDFWUlVsaXZqZ3Z3?=
 =?utf-8?B?RlZRS0RxU2I1MUdFN05qWHFIV2VVMFZObENCUW50YVc0bTJaTCtZdTZvSGRo?=
 =?utf-8?B?M0pKU0lvUGtWb1ZYcWNIN00zQVZ0Z0ZNdUVBSXlqazNLeklEb3JpWGYybHpK?=
 =?utf-8?B?NXhyaG5qa1BDdEFOQXRHbWUrWUFCeWdJVWFwWVJNNHdQVE1EYzkva1lTaHB1?=
 =?utf-8?B?cE1DY3NWVzlWR0huZFYxNHh6a0VsODF2aFJHZUJFTkZTWDBGSTAvb0RPYlBV?=
 =?utf-8?B?UmtBd3g2QW1nOXRFZVBMNFJsS1RzRjR4ZlZOMFdzS2kxVDlhS0R1WHJSTXlG?=
 =?utf-8?B?WFNQUnNmSEJaSlBidjNoQlNkV0FrdVMyWnQ4cDZ4cTgyckt4K0ZHeXB1dUZY?=
 =?utf-8?B?SzVjdnd5TmEwWTJoQW56cjU4WTVlMnZNbElWY0tVYUh4RUdhYmxKOWRjRWxB?=
 =?utf-8?B?TTdsdEUzTzEzT3RaZWhJNFpUMWcrbndycE1IQW9NUXpiNU1adUtvanVXbDJ3?=
 =?utf-8?B?YWYxZVd0RENMeExCYVRFRnhOQjYwaytSZ056dGJDbm9yMHRacWcyRDcwUDR5?=
 =?utf-8?B?TWljK2dKalBOSHU4TzhmNW4zd3VkemF1dERCaUc0RlZwYmNlbHRBU1FEbk1n?=
 =?utf-8?B?Z3B3dTlpbGZQTUJNVng3T2VGQVNEbmFkVG9hZTIrSDNqMnQ4WEI0Ukloai8v?=
 =?utf-8?B?LzR0T1J6dHVtSkxNWWhhUW9LaFRRUllGNVdEME1hNCtRR0JSR1BkTlhZMmkx?=
 =?utf-8?B?VWR5dTB5eDF1WnhWRUpoVHJ3a0Jxa1YxVVhUV1lUVkVERkNoSG8vVXZzc2ND?=
 =?utf-8?B?SUExN2s0dm5welJtYVFXRmdGMUZVUjRYY1NzQ0dGT1lUNGwvZ0dYVWdCT3ox?=
 =?utf-8?B?Wk5nb0dOUkVuaTdXNXF5L1g2emcvMnZMZG9LTG1rUUE2bUcwWlBEQ0hKT3hT?=
 =?utf-8?B?M3pCOFhhR0pQZXl0b2hTQnNvS1E0UXd5cjJrL0l2N0dRUE5KRlBOYXo4M1FH?=
 =?utf-8?B?bUxEZE9nbjRFSVUwK2lBdWhydGdXVXZuS0lqc3N2cVdqalJmcERraDhVQVJC?=
 =?utf-8?B?M2VQTGNNdSs5Zmlkd0JRY0IyZi91TDJMWVVaYXEyQXgzcTZLaEtxS0xSMWtM?=
 =?utf-8?B?N2tja0VvQnRaMTZ2UFVDaXZ2aCthQWU0SHRjb2l4cnpQWXdBVFF2N25oRVY2?=
 =?utf-8?B?OTIxTnlkcGhWMXFIak1NdFZXc2lLUXJ4WVpQSEF6dmprcE9qM2hEbURPSHY3?=
 =?utf-8?B?QVNjZG50emltMWVhUkhock1IenpuUU9IVVQ0WWJSVUhWMW43REhuNHBYNXJm?=
 =?utf-8?B?NER0RlZFMUk2bS9xODFmVUwybG93cmJHUWdpOGlpZGtUb1BERjZpMkF2YXhN?=
 =?utf-8?B?Q1MrcWRhNkZUUm9iRU4vQWJCOW5yWTIyTlRCLzhCeXU1M2VKeVlNNzFjMjRt?=
 =?utf-8?B?dUg1YnJocElhNUxCcjJMQkdVNXhnTnlndDczcE5ocVFkY2RwSWRyWGFZd01Q?=
 =?utf-8?B?VmlUSVQwNkl0cUZXVWwyVXR3VVJSbEZ3RlozMUtLdVlvWDN0bGdFK0JjRkVX?=
 =?utf-8?B?UVdBeHBiWnl3a2FVQWt1Mkl1NXVEMklEMEJKNE1XbWs5eGFQNUZiMzhlM1Zr?=
 =?utf-8?B?RFl1ZXh5d0ZnR3RKOVZCQ0NiYXVic0VLVnVyWXVQRlN2R1FZUVExZ3dRRzRY?=
 =?utf-8?B?VDB5YS9lSG5CYlhVKzVBaHJvTitvWDkrU3RXbDMwMmlONmVXWE8zVzdNN0Er?=
 =?utf-8?B?eGQ3Q1dxdjFEL1BJK09lNUpOYnRjWGovSE1id01icGpqQ3JqbE4xODF0R0p0?=
 =?utf-8?B?U1Yyak5UcmtGb2xZZDFnc2FMV1VqV2wxOFEzZWxaeW1neVpwOUV2YTYxdEpr?=
 =?utf-8?B?TnlDOUI3YTQ2MlRuRGxYY1NWdnhIaVdSOU5pWERIc3lLZG04NWJQTGZ3R014?=
 =?utf-8?B?Q0o0OUxKWkF1eDlpTUNxcUUrUjBHRDZ2LzlvQnMvNXNyZ05jWFp5QVVLdUFH?=
 =?utf-8?B?enhwWXk2SFY4NWdpeFR5WktlZzNFSnFLeWJZK29wK2loYzhLaUdHTnp0YTdB?=
 =?utf-8?B?QnFHNnRIaDhLbDhRNHd5SmNlZkVmZVFNRVRlb09ZR1BNSnF5SHFNL01vRVdz?=
 =?utf-8?B?bHVqek5UWk9aWklVL0YrVll0QW8rSGQ3T2x0VWFtR0FMWWpyS3VLQ3Q4Y2Vz?=
 =?utf-8?B?eDBIMlNmVi92Z3EreDJpOWZ0c2FNRDB5UzBwZ0kwa3JVZEl3Zk9DUTAxZmJr?=
 =?utf-8?B?OWM4UVBOdlhmNlhnYXoyUG52Y2xWS1lkb0IwQ2lqUzhSTDlnRnZZVkJXUDcr?=
 =?utf-8?Q?HwSDQ5sfV7JOuEO0NNGLWPDTl9xN53Pe9jw+G5cL7jhT5?=
X-MS-Exchange-AntiSpam-MessageData-1: liV7JY7w3lp6IjykM9NXeLW4B8G9rVApm7A=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b44f11a-a613-4f65-791d-08df515c43f2
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 16:41:23.0108
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KFPEge7PWnhuK8ofoHd7s/9UJtY2Syl/qJfGzCamsooUY3b3KtdzhK4nxtPvrWZglv7YWyvR3dVSyt3ge2F8FtFjjA1RN1i7NsbQXGg/PbA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YT4PR01MB11625

Hi Huacai,

On 2026-11-28 23:00, Huacai Chen wrote:
> First of all, thank you for your patch. But after consulting with the
> chip designer, I found this patch is unnecessary.
>
> LoongArch doesn't ensure every CSR write imply a full memory barrier,
> but it protects all hazards by hardware. This means part of CSR write
> imply a "dbar 0", and CRMD, EUEN, EBASE, ASID, PGDH, PGDL are all
> included.

Thank you for asking the chip designer.

If the write to PGDL or ASID implies a "dbar 0", this patch is not
needed. switch_mm_irqs_off() writes both with atomic_update_pgd_asid()
on every switch to a user task. This happens after the store to
rq->curr and before the return to user-space.

I could not find this barrier in the manual. Section 7.3 of Volume 1
says that the hardware handles CSR conflicts. I read this as: later
instructions see the new CSR value. It says nothing about memory
ordering.

membarrier needs the store to rq->curr to be visible to other CPUs
before the next user-space load on this CPU. A few questions:

1. Is it written down anywhere that a write to PGDL or ASID implies
   "dbar 0"? If not, could it be added to the manual?

2. Is it part of the architecture, so that it holds for all future
   LoongArch processors, not only for the current Loongson cores?
   A future core without it would break membarrier with no warning.

3. Is it a full "dbar 0"? Protection against hazards may only stall
   the pipeline. Does the write also order an earlier store before a
   later load, as seen by other CPUs?

4. Does it also hold in a KVM guest, when the guest writes PGDL and
   ASID?

If all four answers are yes, the planned next version drops this patch.
It adds a comment in atomic_update_pgd_asid() instead. The comment says
that membarrier relies on these CSR writes as a full barrier. Then a
later change will not remove or skip them by accident. Patch 10
("Documentation/membarrier: Update the per-architecture barrier list")
would name these CSR writes as the LoongArch barrier. Would you ack
such a comment?

Otherwise, I would rather keep the smp_mb(). It runs only when the
next mm is registered for an expedited membarrier command, so other
processes do not pay for it.

> Another question:
> You said smp_store_release() is not enough, but smp_store_release() is
> the same as smp_mb(), and this patch uses smp_mb(). Why?

On older cores they are the same. Those cores run every dbar hint as
"dbar 0". Loongson-3A6000 and newer cores implement the hints (commit
e031a5f3f1ed). arch/loongarch/include/asm/barrier.h gives the two
different hints:

  smp_mb()             -> o_sync()   -> dbar 0b10000
  smp_store_release()  -> strel_mb() -> dbar 0b10010

The comment at the top of that file says: "Bit1: barrier for
succeeding read (0: true, 1: false)". Bit 1 is set for
smp_store_release(). So smp_store_release() does not order a store
before a later load. membarrier needs that order. Does Loongson-3A6000
run 0b10010 as a full barrier anyway?

My commit message and the comment in asm/membarrier.h called
smp_store_release() an "ordering barrier". This was confusing:
smp_mb() is an ordering barrier too (bit 4 is set in both). The
difference is bit 1. If the patch stays, the planned next version says
that smp_store_release() does not order a store before a later load.

Thanks,

Mathieu

-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
