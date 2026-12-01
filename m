Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796166814;
	b=NW5kHr0tfKUxWpqYCjujEhswdZLWXFT2Jp763SnTh0+6UIzo8Q/0yCDf1PgQqJZOH4iI
	 xp2Usvk789w2HP2VIvTtu/Y9jsESqNdzdiaKnGUdyffC67KMsIebFtMzJZ9+Ka0Bz3OmI
	 RA+XLDm5dUuMBv7vkJpp2gMEmp2JTUG38FCtca2un6ClzpNfwDxXTXUsFkd2YILqfwXk4
	 FNoILHuW+PKJHAve1z9X4gGwEHEI0SeqpLFyjPqVYtrQKlRInzgEk3oSLYCy4bbua4ngh
	 UhiF3x5xQT0hJnwfTVjPleoEVO+moiET3nQxSnAEBXDJ+NaEZORd53GyccW1yvtmjRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796166814;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=AB8odSKjj8U9mxfyUZ5sU9w3eJvcbG4kn8dyIDNesZE=;
	b=nw3lKcMZRvqBM233njDmtokFySaXeAJ/mZVxWWd39FlaiwP2y5jGxKykk/F5z284w/P0
	 6tRrwhTr2OscqAsxAHRuyjhqyocJNyF1W5BsD9nD5zZOUbx7lLw2u9NtJ4Kl5lO3qoZb6
	 1SfLrqs8h05dIsk7U4fT3YFJvG0EcuBiZ2E6QRyXvbQGxF/Ibhx+Phh5o/BtcfA37i2jQ
	 CasxRL3JQPl+BfZc7T6YdFxYs5sYgbZVg4WBr6jZsIk7si9k9ra5aaj07G8LpGcFHU9ap
	 tl+eX9tt1IKatiMfcZnwQumb694wCBwKPcsBDGpy88/kPnIxQuWxpMaaickNPZlvL/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TDaoFxuo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97B9F606A31A;
	Tue,  1 Dec 2026 23:13:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97B9F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TDaoFxuo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796166814; x=1827702814;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=AB8odSKjj8U9mxfyUZ5sU9w3eJvcbG4kn8dyIDNesZE=;
  b=TDaoFxuo1iF7+f6OfLJpbiN2bCxRTVZMBAVlSZMIO0g0utVW/OBx8fTE
   AyMTSJXsS2i/TGqqRBu8TM0eb+brxR+uwsFm3dHMIb6FSCZJmwDq1K8GN
   17CpPxw2aBeFYi9v/PVTKlHTuaFt7GxdC/YWSvx1fLVDT6sTTuCvHsd+V
   UTvRuTM+QedTFuwPrBc7LFGcNBYhiaIsP809edEJO0fdty+jKdlK6ZSut
   8LkOkHamr/RfGCXlUrNbQt9nI5QaffZQxStZha6wFoWk16ib/B61CpGaJ
   QoNyt2XmKSpi3RwbkFNO1ilvTHzv7cQkVGRnHcN07oWikeg0MmDzAzW9s
   g==;
X-CSE-ConnectionGUID: D3znEjsqRD2l68nkpEEH1A==
X-CSE-MsgGUID: VjyKBJPFS7uCfRXL5UaeWA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4921165"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4921165"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 15:13:33 -0800
X-CSE-ConnectionGUID: zRtQ5OVWSGq5CcVqKxxwOA==
X-CSE-MsgGUID: 3XKqhoQJRqu6MsBvF1sNSg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="15337919"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 15:13:33 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 15:13:32 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 15:13:32 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.41) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 15:13:31 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=roeoWyLTo96etf5+2ejeb7YFjdWVv0pQTJtg1fgWdhpbz290Is6v7/rrKxbA+/Rljb0QXGnT4QOHvoGNzHXS2vHEwiIlWDa9qxGZzj5xU0P6SlSdlYwwg5YsB/QsqGUBKclK4vSIsVGiD8XZKzewuNKrCGuW6tgSJnic2aSRYeoUpNmTDq5mvRngdDLw1VhZPRno0RVmKGMNK/P1pJrZQGdp6oh/wBPalL00J55577a69eTUrmTH82BFOo/OUeW7sk1qYFkk90mB+jPTBfQVSDZyAvFWvoHZeaSQnJKo8BbJl/pcgqh+WpGgtznSjVtqKXZg/pVMXzLWsa0ca0abzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AB8odSKjj8U9mxfyUZ5sU9w3eJvcbG4kn8dyIDNesZE=;
 b=fvsAYv9lroo/2CYTuHs52OXqrYNxE6J6HDSk+vzETGBPc91vH1JvnaQHYkHuw8zkr1OKmUIpJNSYco86gNuGwzLo6jMmH5WS7rLZai+664DOlg6zLE0qVWAkf2bTFlA893oNKzoFOkJyLQrlXg41Kc01rMSFiZLFnuDSQQacrOwvXB1lDGwa7ct0HvKJjodkPSdoDw5Zpbw48HAwpHvkZzwsjMBe1TFzUG8MOpbQerEGD9qPGXYotrsvmUfai8a64tL1AEWXVOC4fXnvbvtODQzNpCGEkhJZkORD1RDlhw9tvuR4xMyEhXSZUQJ00/zflnRZ93pcTMWfSDyfEyZRTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by MN0PR11MB6302.namprd11.prod.outlook.com (2603:10b6:208:3c2::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 23:13:15 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 23:13:15 +0000
Message-ID: <40ad9bef-4816-4c1c-b030-22cd15360087@intel.com>
Date: Tue, 1 Dec 2026 15:13:12 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 5/6] idpf: fix use-after-free in the PTP auxiliary
 worker
To: <netdev-bot+sashiko@kernel.org>
CC: <davem@davemloft.net>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<edumazet@kernel.org>, <andrew+netdev@lunn.ch>, <willemb@google.com>,
	<netdev@vger.kernel.org>, <tianxun.ng@bytedance.com>,
	<oss.patchbox@gmail.com>, <emil.s.tantilov@intel.com>,
	<richardcochran@gmail.com>, <milena.olech@intel.com>,
	<konstantin.ilichev@intel.com>, <stable@vger.kernel.org>,
	<Samuel.salin@intel.com>
References: <20261125225145.4126333-6-anthony.l.nguyen@intel.com>
 <179573641527.3135.11397629327838341318@kernel.org>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <179573641527.3135.11397629327838341318@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4PR03CA0274.namprd03.prod.outlook.com
 (2603:10b6:303:b5::9) To PH0PR11MB7710.namprd11.prod.outlook.com
 (2603:10b6:510:298::9)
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
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|MN0PR11MB6302:EE_
X-MS-Office365-Filtering-Correlation-Id: 1cabcbd9-e617-4df6-3768-08df5000ad46
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|4143699003|18002099003|22082099003|10067099003|56012099006|11063799006|261028144727099003|261102123227099003|261009223027099003|261026140227099003|261021123027099003|261021121427099003|261026121527099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: UXRWytYhW43B93lXOD+Rc0yViHl3Hc1dSmURlJdt5frtDSJy6L82+v+tJ3JTinywgs/Igo/P1BpzpKNgo3CrMWcKxHbhi6Tkc4HudO3ykAnK7IqmMxRE+mqPqtkN0gJ04ND8YgaUoH/uuyDk59qDGxG34jLG4fm9JjeS+R/+e+U7ctdkVkUAoX3xwdHbDe5RLBlCE0IjaoRUWcKYlBRvZw91RqopZ3iQuTAjRU+eQHqGSaxrL6GV08Hu3XCjXFsBwX1oe/OlJkFepSs7bUsDYoZiPn87cuuGHTFsrkmR6mZtfjfWgXGcjIdGx/bjBKgpmHiACfiE1D+Iqtc2g/4oacLsI2ldGy4vo3m6MPN50aOs0vHbsdBerUAR7plMFLnzSwbICpuEdFHRxmOwy2T4Bu0isot3/spmYLjlKCSUhSgG57dWIbOCpn+8Z18lA7uGKDecphv71EtX4eRluGLgYS9hmpL2x/0MyyvJ6DpzStMgqZZUAf/Fx1IVlNjqz0wg+RhonCYMKWd1sEHK35IrUq79Ri8MG0jxYa0RFKVhgSO9Ps9/bJVq7Yu69lNPaREO4tHWsbQ4J3rHKwv/bA7V5untgwMbM91AgtEjtoyog7eNaORh83Q8VJrULogQok8zdNmy9ERaLv04nYAy+IYzIjq8d3h8DHjkkYKiEQ7d1c8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB7710.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(4143699003)(18002099003)(22082099003)(10067099003)(56012099006)(11063799006)(261028144727099003)(261102123227099003)(261009223027099003)(261026140227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MFJieWh2L291dWhaeUNXNjlqRVBpQ3M2TzdlcmxCWjNQKzM1eDlBdXIxak9t?=
 =?utf-8?B?allUVnRQLzNTWGtMSVh2WmhqUnBnNXFGTXNuWWZMRzZOTi9ZeUR4eFJidkVJ?=
 =?utf-8?B?MnF4YTVha0kzNzJnNEZ2MkdRbEozZkxSVWZvQ3FXYTkraWtkTDNxc09xVUR6?=
 =?utf-8?B?dnVLNmNZbHBpOGRWWFhxR28vTHFGM2ExZ2xyUUJtRUlNVzBIZVBsaDdvMWtN?=
 =?utf-8?B?VGhPT1l2aEVTVHplRWY1blZUZjdmT0o2Qmdvc1JIb2ZmZW1uemwzeld3aUxK?=
 =?utf-8?B?dENaaTdaVnFIdW05TWJyejI2dDFPSUJmWEZ2Qlk3UFlSUm5EajdGRUVDYUZx?=
 =?utf-8?B?T2xkNm5zb25HQzEwVmV5RDBnV1dBZVFkSlRqTnVZOFZOQlkveGVmd3hCNk84?=
 =?utf-8?B?bk10SGNRcW5MVklFbHZ5T09Cck13MFU1a2VIUGUrRTkyQU1ldVBVTUNiTDJj?=
 =?utf-8?B?YldlakNPMjhVek5VUUNON3ZiVStDZUlhclJIUGxxYU5nQndwNU9kbGRrWjN0?=
 =?utf-8?B?a3NTQW9ZVE9WVTNLT2UvZlAreUJhVUUvVWVlYUcwMm9pSklPb0thZUVQRm4x?=
 =?utf-8?B?OEptWmRuZmhtZ2prNmNpWmx4b1Q4NHRpVVNQeGtFVmtYV3c4Q3prNVpybGJX?=
 =?utf-8?B?SXdMVFRuRXhoZjVRM21TYW9hZzVpMXkwNXRBYnQzQ3VMQnJ3dVE1WmdDRDE3?=
 =?utf-8?B?KzhKanBQVnFRc1ZlRWQyMHcrUlp5UWxTbHlCSzNkYkMxdWU5Q052d1lmdHNS?=
 =?utf-8?B?US9yeFVDcTF6UVJaMVZBUkoySlNDdFlmYW83TWhpelpFcmdqd294blFwUUFj?=
 =?utf-8?B?Sm93S3BPSkFQSjhWblRtZFFjVDVkWVFsbVNGRGxiY29wdm1tN2xaOXBSSHBF?=
 =?utf-8?B?NFNUVlc3cytrYm8yMUdPNDJVTitjQjdLR1FuWWNjSlRMaGx0U3Z6SU1FNXkv?=
 =?utf-8?B?MWRjTFB1bXRsUEY4QTUvc1dqY3pCaDgva0IzQVcvVndRajVRaEp3NVVTVTZY?=
 =?utf-8?B?VldSYXBIMG9FSXplMzJvU1JpUzB3UUhoVTZEK0lRZkMwWWdXZFE5a1BaWFJn?=
 =?utf-8?B?NXhId3Vha2JMNjVEbWRXMVhQdVh3NHJ4QXpyUnQ5MEdDTUZpbjNaZ1hnV1B0?=
 =?utf-8?B?U3J2eVZyb2RrenoxWk5Nemw3YnpWZTJnVnZwUks3ZXB3aXZFYW5UYkxGMFVu?=
 =?utf-8?B?SjNXQUYzNGlxSjd2VmVZbmVzY3gyS3hCV0p6M2szZnZxajRxUEFSa0FkUXg3?=
 =?utf-8?B?dmhuOUxSWjdhbW9FWHcwazkvT3lHZFpLUTQ1K3VkUGZ6ZThacGlCL21Eai9V?=
 =?utf-8?B?ZlZmVlhUV1E4bENXMGdtcStoL05hS3JyZThpN1N5enhVWkhPRzVLVnM3RWRT?=
 =?utf-8?B?QXlOYXpQR2lTd21oTHB3L0d3My9Od01CTlJobVU2dEpRckcvV3MvajhaZDhG?=
 =?utf-8?B?MU5uYW9XTWlMWkZaVmY3M3A0R0xEaGlGTi9yM1BJK3hKbWVCRk5SRnp5V3ZU?=
 =?utf-8?B?V0VyMFB4MkVpVVJzcG9ITzlBQ2hsYWloazRST01kN0ZvdHdhNXlkRnJKY2cv?=
 =?utf-8?B?cnVTQzYvYTlkcTJYaGZ5NXk5eTEvbHBPRndRZmpVa2d3dml2NndHTzdjbXFt?=
 =?utf-8?B?MW90VjMycUhmbURVazFEUjJvSVB0K0xyVzE5UUNHK0ZEZTVHb2V1U29GNUQ5?=
 =?utf-8?B?cUhxanRUMXpsYVhyR3IrRHhhMnRia3g4YnJQdDFtd0pDSmJLb2ZDMzBkazRI?=
 =?utf-8?B?ejNPMXYrQ0xSQmpMYUQrdXN2U2h1KzRKRmw5d3dacXVvZnc2Y0RNMFlMcWFu?=
 =?utf-8?B?QmhmdmcxVXdLQkhOaXJySkJISjVPR1o0YnlxZ2xaQklJbzJ4VG5oS2ZwUGM2?=
 =?utf-8?B?cFkrQ01LaWU5cm5pVW5sVjBLQmR3dkRuWU5HOFE0N3ZJMG02dXp3VEExQStu?=
 =?utf-8?B?ZEtIbUk1VkpKL3JPVC9NSU9mS2dSZEpyMmp2R0wzZ2R0ZEFJNXQrRlJ1UUVl?=
 =?utf-8?B?MzJHcGtuWFR2aGNuNzhGcWlBNHFLV2I5Z3pDMVAyb2tMSmlJNkI3cGZBZXpV?=
 =?utf-8?B?ZkFTYU11cFd0ZXJFNUNPdnZMaG5XMjl6Z3BHbmIzaDYxMFVFTitaVUoyTWYw?=
 =?utf-8?B?bDB4aWl4VkFDRlkxRC94WkdWRzlvS0E1OCtFbXJJaTlmMXpLNG5sN2hKRXR3?=
 =?utf-8?B?SStQalIzNWpRTHlVSWxVT0RjcFJOZk1rbDU2NzVqWmlIeFhSTWVraHcwMlpV?=
 =?utf-8?B?aGdZN0lJMzlkcWhjbFFUTlZyaFhRY01EMFJtbUgyd0lYdVd1S2YxUTl1ZDk5?=
 =?utf-8?B?Ry9iS0dXS0lxdk93R054M3VWeE9WbjhRK0k1QXpHSjNmTjhjTFU2bjYzS3Q2?=
 =?utf-8?Q?tqIxM4doAPeazRW4=3D?=
X-Exchange-RoutingPolicyChecked: VhF5ybanu03PYu4Ol8Aa1D8jj0Jxpc1ya3X7T/MpFq1fvJkrWJ5E21WszSPB3fPNa0xaZMmyJVLh0UMPHh0CsOiUGvoTBgBdWXK9fDeV4hbsKPLUPcJWbSJQg5BhusqScgFKlJvU2dqz8Owoc7rHGpNbH80NC0+vHi/WAQUgOr6wuMxPczDfDlhF9D9eAHoE5zpvhYJeLZnrYQygKh0SlLFMZBSGnowio77MpWLcotIT1gbRAUtpBqSCdQSRHEm1i0SnWlQlgIHbe0yJglrP+lgpAAa9kKZJjnjmW6UfpW/zf3aBkUt6CuqO+eeDPefMCYkrKSmuD4mxiZrfi24oew==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1cabcbd9-e617-4df6-3768-08df5000ad46
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 23:13:15.0605
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: T3TErvc7ITWlYKZU6wsqXo3NkSbZpjrvM91FZipen9l7Z1deZ6CKGNdjmQHhU72FjnnsfJLlII+daIbG+Sh608RnPHL9gHXfmJZ4OuBTM2I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR11MB6302
X-OriginatorOrg: intel.com



On 11/26/2026 3:40 PM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 1 · Medium: 0 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] This patch makes idpf leak the top-level Rx queue group array
>    every time a vport is stopped, and also on the allocation error path.
> - [Low] idpf: inaccurate Fixes trailer citing 1a49cf814fe1 instead of
>    494565a74502
> 
> --
> 
> idpf: fix use-after-free in the PTP auxiliary worker
> 
> This patch adds a per-vport rxq_grps_lock that serializes changes to
> rsrc->rxq_grps against the PTP auxiliary worker. idpf_rxq_group_rel() now
> clears the pointer under the lock and passes the array to a new
> idpf_rxq_grps_free() helper. idpf_rxq_group_alloc() now builds the array
> privately and publishes it at the end. The patch also clears the stale
> pointer in the soft reset clone and fixes a NULL check in
> idpf_ptp_update_phctime_rxq_grp().
> 
>> diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
>> index 281b96daa5c1a..968b62f89d873 100644
>> --- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
>> +++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
>> @@ -1357,16 +1357,15 @@ static void idpf_rxq_sw_queue_rel(struct idpf_rxq_group *rx_qgrp)
>>   }
>>   
>>   /**
>> - * idpf_rxq_group_rel - Release all resources for rxq groups
>> + * idpf_rxq_grps_free - Free an Rx queue group array and everything in it
>>    * @rsrc: pointer to queue and vector resources
>> + * @rxq_grps: group array to free, not reachable through @rsrc any more
>>    */
>> -static void idpf_rxq_group_rel(struct idpf_q_vec_rsrc *rsrc)
>> +static void idpf_rxq_grps_free(struct idpf_q_vec_rsrc *rsrc,
>> +			       struct idpf_rxq_group *rxq_grps)
>>   {
>> -	if (!rsrc->rxq_grps)
>> -		return;
>> -
>>   	for (unsigned int i = 0; i < rsrc->num_rxq_grp; i++) {
>> -		struct idpf_rxq_group *rx_qgrp = &rsrc->rxq_grps[i];
>> +		struct idpf_rxq_group *rx_qgrp = &rxq_grps[i];
>>   		u16 num_rxq;
>>   
>>   		if (idpf_is_queue_model_split(rsrc->rxq_model)) {
>> @@ -1391,14 +1390,37 @@ static void idpf_rxq_group_rel(struct idpf_q_vec_rsrc *rsrc)
>>   	rsrc->rxq_grps = NULL;
>>   }
>>   
>> +/**
>> + * idpf_rxq_group_rel - Release all resources for rxq groups
>> + * @vport: vport the queue groups belong to
>> + * @rsrc: pointer to queue and vector resources
>> + */
>> +static void idpf_rxq_group_rel(struct idpf_vport *vport,
>> +			       struct idpf_q_vec_rsrc *rsrc)
>> +{
>> +	struct idpf_rxq_group *rxq_grps;
>> +
>> +	if (!rsrc->rxq_grps)
>> +		return;
>> +
>> +	spin_lock(&vport->rxq_grps_lock);
>> +	rxq_grps = rsrc->rxq_grps;
>> +	rsrc->rxq_grps = NULL;
>> +	spin_unlock(&vport->rxq_grps_lock);
>> +
>> +	idpf_rxq_grps_free(rsrc, rxq_grps);
> 
> [Severity: High]
> Does this leak the rxq_grps array?
> 
> The last two lines of idpf_rxq_grps_free() are unchanged from the old
> idpf_rxq_group_rel(). They still free through rsrc, not through the new
> argument:
> 
> drivers/net/ethernet/intel/idpf/idpf_txrx.c:idpf_rxq_grps_free() {
>      ...
> 	kfree(rsrc->rxq_grps);
> 	rsrc->rxq_grps = NULL;
> }

I missed a hunk here when I was resolving a conflict so this correct and 
I'll need to bring it back.

> By the time the helper runs here, rsrc->rxq_grps has already been set to
> NULL under rxq_grps_lock, so this is kfree(NULL). The helper frees the
> contents of each group through rxq_grps[i], but the array allocated by
> kzalloc_objs() is never freed.
> 
> This path runs on every interface down, every soft reset (channel, ring,
> MTU or GRO_HW changes) and every vport dealloc:
> 
> idpf_vport_stop()
>    idpf_vport_queues_rel()
>      idpf_vport_queue_grp_rel_all()
>        idpf_rxq_group_rel()
>          idpf_rxq_grps_free()
> 
> The error path in idpf_rxq_group_alloc() seems to have the same problem:
> 
> err_alloc:
> 	idpf_rxq_grps_free(rsrc, rxq_grps);
> 
> Here rxq_grps was never published to rsrc->rxq_grps, so again only
> kfree(NULL) runs. The err_out path in idpf_vport_queue_grp_alloc_all()
> calls idpf_vport_queue_grp_rel_all(), but that does not free it either,
> because idpf_rxq_group_rel() returns early when rsrc->rxq_grps is NULL.
> 
> Also, the helper's rsrc->rxq_grps = NULL store writes the protected pointer
> without holding rxq_grps_lock. The new @rxq_grps_lock kernel-doc says the
> lock serializes every transition of that pointer.
> 
> The same code is still there at the end of the series (73aecc14293f).
> 
> Should idpf_rxq_grps_free() end with kfree(rxq_grps) and leave
> rsrc->rxq_grps alone?
> 
>> +}
>> +
> 
> [ ... ]
> 
>> diff --git a/drivers/net/ethernet/intel/idpf/idpf_ptp.c b/drivers/net/ethernet/intel/idpf/idpf_ptp.c
>> --- a/drivers/net/ethernet/intel/idpf/idpf_ptp.c
>> +++ b/drivers/net/ethernet/intel/idpf/idpf_ptp.c
>> @@ -348,9 +348,11 @@ idpf_ptp_update_phctime_rxq_grp(const struct idpf_rxq_group *grp, bool split,
>>   		}
>>   	} else {
>>   		for (i = 0; i < grp->splitq.num_rxq_sets; i++) {
>> +			if (!grp->splitq.rxq_sets[i])
>> +				continue;
>> +
>>   			rxq = &grp->splitq.rxq_sets[i]->rxq;
>> -			if (rxq)
>> -				WRITE_ONCE(rxq->cached_phc_time, systime);
>> +			WRITE_ONCE(rxq->cached_phc_time, systime);
>>   		}
>>   	}
>>   }
> 
> [Severity: Low]
> Is the Fixes tag pointing at the right commit?
> 
> As far as I can tell, in 1a49cf814fe1 ("idpf: add Tx timestamp flows")
> idpf_ptp_update_cached_phctime() only refreshed
> adapter->ptp->cached_phc_time and adapter->ptp->cached_phc_jiffies. It
> did not walk the vports and never touched rxq_grps.
> 
> The code this patch fixes seems to come from 494565a74502 ("idpf: add
> support for Rx timestamping"). That commit added the
> idpf_for_each_vport() loop that reads vport->dflt_qv_rsrc.rxq_grps.
> It also added idpf_ptp_update_phctime_rxq_grp(), including the
> always-true test on &grp->splitq.rxq_sets[i]->rxq.
> 
> This is going to net and will be picked up for stable. Should the
> trailer be the following instead?
> 
> Fixes: 494565a74502 ("idpf: add support for Rx timestamping")

Will update to this Fixes: as well.

pw-bot: cr

Thanks,
Tony

> 
> As it stands, stable trees that carry 1a49cf814fe1 but not the Rx
> timestamping commit would be told they need this fix. They do not
> contain the Rx queue walk at all, so the patch would not apply there.
> 

