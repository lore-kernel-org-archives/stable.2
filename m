Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796144092;
	b=xM51ltOm5Y/NJWb8dsuSiQAxOBsjykgxTLztc0WfgVmoEPqByzsiuKlWIhSxaScUwZ0p
	 Vuc6mkyZSCo1Bjtf4OGdhCQiGCRIDQgf8DBgMZpEgwMU0pFRtijS8PLwfZGxF473itHSf
	 mn9y0hpr86A7uju5ERbpglqfhRKk8AZYlHwkXclA7oSm6O9iAOrOsVKWkhxXK4eCgSlI4
	 /d5qpi5vQ+8M1dYyNkjRYWCuIWXcIrAf0c22XbKGAF08rW3gSSSq5UidvaaNRm/zbrtJy
	 wf7jtqDbwSD4PIayywG9U9CO6gtnz3fGOcpUpsC+a9aoX74t6otiRB1RHTaai+/G01g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144092;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=QMPoxrLGukayxwFDxJPTeEKooPZdhwGRZ/FSaCYitpc=;
	b=WfDphedJA8au4fqyQLJRFgIMpr/p/CG7tMLRbebYP0SZ1Y4p5cYOf4Bn28Innix0Mu2t
	 kYdQNseUs/12bG2iu9h63cZuusCC+CTqowFuyDsjF5pGrJfeDztw5CFUPpSYjTrFvNw/l
	 qgf0pAwuqkRHdN4LPxsQwmuUh0kYHffSwrjZMaHRQyUIlT+XNehOw+UObGQ95tn0MbOFZ
	 4PtdyKxc1AprOKfYs4bxVrjyhXWAb0I+hb5RsN7nP9JxbxmqWTWSjF/5m9Yb3wiLZvF2Y
	 sC+fFSiJejq+6yaBWrXaXwiD9nKYLgNZgP2ly2wv3zJEQawycA4C03oKNzq6KKmd8kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="dOZ/vXgH";
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F519606A681;
	Tue,  1 Dec 2026 16:54:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F519606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dOZ/vXgH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796144092; x=1827680092;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=QMPoxrLGukayxwFDxJPTeEKooPZdhwGRZ/FSaCYitpc=;
  b=dOZ/vXgHZbCmMMFi7ZC4/nfHQJYNZixVT23p7Nddu/MDt7dgvxhjs+/B
   MaDjiWtzAUTOUUmEDa051eORIF41ZVRyx4StgOuxiAXxCr6J4/tBWFapk
   kqLnrA8EJwWpRm4YgOKLlERDfciChsw1nfRjSfn4dlc6WvKl4fOPVBd6y
   l3rvpSl52ncNbETrHr/20el/Nxyh3Zc+TsBLqvoJKngcGvAC09msayiQV
   eUWAVm92ptdz+q8HvHfy4XJ+45fh3kSUphWGq9MvxKDW1P4gO17ysp1Rr
   QhuUx4QlK+5XWhkqU5vdEuAUzxYSvpzpO4tZW3oBGXnUwGSrp46V5P15M
   g==;
X-CSE-ConnectionGUID: sZdxGh6MTmmiIKNdu1iF3A==
X-CSE-MsgGUID: JxuaOpD4Toya27ELmrl+1g==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4943627"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4943627"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 08:54:49 -0800
X-CSE-ConnectionGUID: pLCpUvQDR++Nl1LPBrcFVg==
X-CSE-MsgGUID: mmiHgCV4Qd64640uhqvsAA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="14908572"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 08:54:49 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 08:54:48 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 08:54:48 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.13) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 08:54:48 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BIYgQgNoA+2T8FzXNn1eQdEUJsU32sMfxrr8Xvinr0XDBYBGduy9xeBhy1FgyYKw0hYhnG8MccAnnPjnaDheY13G258DS6BFC1igpnEY193fyWDY2e8yBk+2MufOpYtztYTUcYfvNfKNrKjwm4USg2GY7NkbNBE1FqOJBtqliFqLH6Fq8k6eKuDFqRNr/dlVM9bYJyKtElYkJIsyUg0IqD+1k/F5nJ4EvwvQxQApGPvcmdohxJM9oEns0e5Jan2omHsoNtue0qRxWvuHof5MCbmmMO8yQiU6fJucVELvu0DPq/NIvSiOxetDuoEHEx26vqaf2V+70axWXjodUzGxBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QMPoxrLGukayxwFDxJPTeEKooPZdhwGRZ/FSaCYitpc=;
 b=aaniMEUKlD4iSeFXurWJ4xPcW3dbDlodjg9NsQDUCe6xR2hen0Yk5L9ZJiQc1IRWiwmRh27ZAevaR2x4zm3FO8mUEFIjWVmDAinfK8XnrVBCADwDbF3Dy38wLyiqojUn/S1aThpelEGTBsBKZ7+rFxIxyslE/nyrHJkuMn7DYL04jwY8KeynqggZpehKjLZI7IqwFhWtQlDtkNnRVnoq6xVEyxLU6RClY1T0U0GBUcV2ojTnu/PPtRz0IhgMMZeFFeoeDPTOWoPl7XCP91vNYrrvp7t0pN34JfugLsaROJWMR5llxOq27zn0HsWNAJneIDmTzcVtq6BGHIGSORUOwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from PH0PR11MB5902.namprd11.prod.outlook.com (2603:10b6:510:14d::19)
 by CYXPR11MB8729.namprd11.prod.outlook.com (2603:10b6:930:dc::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 16:54:39 +0000
Received: from PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37]) by PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37%6]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 16:54:39 +0000
From: "Jagielski, Jedrzej" <jedrzej.jagielski@intel.com>
To: "Hadi Salim, Jamal" <jhs@mojatatu.com>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "Nguyen, Anthony L"
	<anthony.l.nguyen@intel.com>, "kuba@kernel.org" <kuba@kernel.org>,
	"jiri@resnulli.us" <jiri@resnulli.us>, "edumazet@google.com"
	<edumazet@google.com>, "stable@vger.kernel.org" <stable@vger.kernel.org>,
	Sashiko <sashiko-bot@kernel.org>
Subject: RE: [PATCH net v3 3/5] net/sched: cls_u32: don't remove old HW rule
 on failed knode replace
Thread-Topic: [PATCH net v3 3/5] net/sched: cls_u32: don't remove old HW rule
 on failed knode replace
Thread-Index: AQHdgMnBqBFedy389ECAFnL76JN2z7dG/XcAgAAAfACAAWk5IA==
Date: Tue, 1 Dec 2026 16:54:39 +0000
Message-ID: <PH0PR11MB5902E81E1188711761CB69BBF04D2@PH0PR11MB5902.namprd11.prod.outlook.com>
References: <20261130123028.516696-1-jedrzej.jagielski@intel.com>
 <20261130123028.516696-4-jedrzej.jagielski@intel.com>
 <CAM0EoM=yfzeWGjRKwJ9DYd4zxn8j0660dMSwRs73G_EPJo_hmA@mail.gmail.com>
 <CAM0EoMnZDuvDm7yi_nwykWsQpfdCiba58=CACqwaMBsfxYg_pw@mail.gmail.com>
In-Reply-To: <CAM0EoMnZDuvDm7yi_nwykWsQpfdCiba58=CACqwaMBsfxYg_pw@mail.gmail.com>
Accept-Language: pl-PL, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR11MB5902:EE_|CYXPR11MB8729:EE_
x-ms-office365-filtering-correlation-id: 6c752954-1d41-40ee-dc7c-08df4fcbc9b2
x-ld-processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|38070700021|10067099003|261028144727099003|56012099006|261026140227099003|261026121527099003|261022105027099003|261102123227099003|261021121427099003|22082099003|18002099003|5023799004|4143699003|11063799006;
x-microsoft-antispam-message-info: mJ2dU5M7CVDsPsrZDqU/pqv5RuQ/vVUqPDiCM5XZ01HBfvU72cJqVXCP3AbKL1jNtRg1X4tnLwmuGl6CAjvAVJb+pEP5Bduet6eR3kiHYj4lY6YRF+nCOqgw+qBXxZ2xqxJZ1WPTS+6XFfLnrQ7vfKwz7hh9HapOeBg+TpgCzuJTIjfYJBaB/cn1UX0Gtfa8cz1CgSV+9viDgqO1LZSP0UeGHdzxLX59r2FJJy9/le3j/ms9HV/KovdotCum3+AHD8gM5V5M90bG4o/NNESQPh5BGpkcQUY0OkXLqwTobiFAVMBwQ0Zbvt22wPZ0wcxH7u6olJEOiPWzfYJXmVDta0Hk+2j7BweNtqN0hCLEPYSPdQ+SfPpQPZiUYPSOZ6L4ia61o69JLlsNOu5bju/tkuStGkp5lu5YxpK23ZSbiJR4wcHY4GSHHvAu6xoE2mILBE46GeVGiajjgXPe+DHdkBIELeWmf+Y2tywAg6XYz5PChIDOQNwkEQMRq6vuYu5ydIBCinMt8EyQ7wFkB8ua+NwyRwE6AfkgWY6elkoa11P277tqgcFmdMBz8HFzQsahLkZ3nuNlaQVk49FRVyylQ1Mu9PsDg1fxvL99pzIzFxUf3I6vkYIp0TcYXF4++2CEH11O93vZwDrZWWGMN/xOdNuxJCE22GjzbFYPojVvtfvW/QCoNl1VXgd9H78hG2Tn2QdOfWRQ1QEzy0d9Vpwpbrl/h4y7J0G05nbn/Uth8NM=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB5902.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(38070700021)(10067099003)(261028144727099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(261102123227099003)(261021121427099003)(22082099003)(18002099003)(5023799004)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?K0V6ZndLb29pZnVCeXdCSkc0REFKTEczY1R4dXM0Q0RFU04yeE5NQ3A0Q2hO?=
 =?utf-8?B?dVJSLzJyU2JFYnhYeUFEeDBFbTdCaVI3WExJNGg2dFpMRDRBdDI4OS9oMFU4?=
 =?utf-8?B?WENyOTlpYXR2K1pqYWFkWjY4aVRBYk9VL2RQZzFTZmFBZTdoVzNHU3BzRGhU?=
 =?utf-8?B?dmNkOEoyd0dFalVueHJTNTZyc1l5akNYS1NnK213ekFWNWNsYzMrTm0vR3U0?=
 =?utf-8?B?K004cHJSOUNiOStxdlFyQkZnMjQwSU40YnMwdW11c3NPU1ZvNlJIMFZSYjUy?=
 =?utf-8?B?MThDVXZDR2x4QThsRm1zbHo0djZpUVRvOXduSXo1b3FJSTMwS0lJemM0R2RO?=
 =?utf-8?B?VUs3S0dXSjVhbXdZRmluMjVIcFNZUTNMSndXelpiTitpS05odjJkdDdXQTYx?=
 =?utf-8?B?Kzk5Tk1VOXJKREp5c2kzSkFvMVU5SlVReXI5eEJuQ091M0YvQ2piK3ZseHpF?=
 =?utf-8?B?RlhTQmpKNFVqRmsyc2FNV2xYek1GVElWbkdMTW1odVZNVUVDTDVtWEdSOVFl?=
 =?utf-8?B?d1NDaTVoT054RmN1eVIwN016bVU1bFgza2ltcXI0TXhtN0Jtd0tXWUEyUU41?=
 =?utf-8?B?aldrTlZrbnpRaW40b2lMSHRWejQwRUdsSDAwL1doUktwN3dsM01BK2lkV3dk?=
 =?utf-8?B?QmozOFFPMFA3MkNTTGpmVktKcnJIMEswcCtNSDNwSS91OTNMcXlrV0loOS9Y?=
 =?utf-8?B?c2ZyNUU5SGRYS0hyek5MMlZHcm1MejlpQ2xYaHBpdW01SWg5UmZPQ0pIVDNT?=
 =?utf-8?B?Nm9neGhqQlVNeEFpeHd4cm1HNFVLdmNGL2Frc0xqdWJQbTJVdUlBd3RXbG9r?=
 =?utf-8?B?eTJWdXBjNHN1OXRzTEVsTVhvU3hOa0grTTg0UWNCUDRPbm15Y1NrK3BReVVW?=
 =?utf-8?B?a2haOFVqMHJmNUxOVzZYLzZVcmpKTmdicno2U3Q0ZWYwZkNsT0NvaVZvYk1s?=
 =?utf-8?B?RkJuTzBRYVdaZHJNVXV0SU5ncjNxZjNpUGtDbW90aUJmQ280MzBiaWIrYnJZ?=
 =?utf-8?B?emV5NE9RbjdReE1SSXU4UVJNR3V5UmJWa1dPY1JjYVRKM2E0b3I2OHAwZ3dq?=
 =?utf-8?B?a0Y5OWVXa21lZkZVclAwUzUwVEh4alQyQldmdjlpcUtBQ0RtMGkxQjBiVGhU?=
 =?utf-8?B?eGs2SkN0UXQ4N0xpU0oycHVmQ3ZMYWJuOUtkZ2xUUThBT0tFaU40Zk9yeVB5?=
 =?utf-8?B?WHFmdDFhQkdmUzVLd2VyNExucUhtdk8zSlU4VGx0WW8xbzBTd3VHSlRNZElM?=
 =?utf-8?B?dTBvenhxRHhZeDUzMnZ0ZW50TVcyM3A5b2ZtSmJoWUR6clgyZ3VyU2ZsMytG?=
 =?utf-8?B?N3BGWnErQnR5YkdKd0lIT2NNTU9YR0hERUNobXJKWGFuNEVOajVIbWdTa2wz?=
 =?utf-8?B?MEhGU1I2OFo3UDlLV21KYjlNMmNiR2gyMlJUUS92UzRZR0xRcm5DbVdRcUx0?=
 =?utf-8?B?NElod2FoeUhpbXlTTmtWb3JaaWNVUEFDcU5nNjd2dS9jWDdyWjNWb3c2U0oy?=
 =?utf-8?B?bWJyWmU3b3ZhYUh1MnNBYzFnRDlVaWYydWNDc3NpdXV3Wk95QXF3VUZFdFZ6?=
 =?utf-8?B?cmpkWHNVVEZkd3FrM2lPZU8yN1E4SEw1OHphUHFDMk00N0VzWXBqWXBSVCs3?=
 =?utf-8?B?TEJORktxVDFHL29KMFc2dlJGL25JYVNHR0xaVVVsZnlSdiswTXBheUlBMGV0?=
 =?utf-8?B?T3kvQ3lPcjhEN0hKWXZHSkJ3b3NzMFAwTHhTbjRrbTBqeXZXSkYvb3JsSS93?=
 =?utf-8?B?QlErT0VsV0JkUXZDdy81U1gzMUZKYjhTRXYycEQzWTk1MFdXZ1U4N1dIRFdq?=
 =?utf-8?B?dnJ4cFAvY1M1M29YbXk1MHIrK3g2djlTc0RFbG1LUmUxNWU4ZlRqQTk4Mm1N?=
 =?utf-8?B?bnp3N0pVQzJ6cmM0b1RZK0hjSTFWSWhtUUhxM0Z4Q3ZMUW10K2xqemdYa1JD?=
 =?utf-8?B?MEpXTk5iWEYydG1EMnptMXFwcnlKbzl5REd3b0oxNHVDeUlUSUFLdTJiSnp5?=
 =?utf-8?B?OG1VdXBkTEFRTldoUHBsQmdFMmFqL2lkcHNPL3QrU2ZsSjNYQ1UwNkRUV1BQ?=
 =?utf-8?B?Uk9HSkwyb2xqdklSeEFOMWwvcTNMd1hrNGFpcTFLTTcxcU5YWCsra3c5am95?=
 =?utf-8?B?eHZwZzNyWGFVbXZtTllIdHhYZng2RStWcUFoQmpnYVc1TzZ6c3AzVFpkNW5X?=
 =?utf-8?B?aUE1NXRwQzRabU5LdG5Kd3d5dGVrVzVtWjFjMEgrd1VxNGtaWndaOTVYNzFE?=
 =?utf-8?B?d2RqZDFJdm5jeWVYRGtHVms0YUtZSXlyZDhXNjdlVlZPVldVeHFkY05ycEJI?=
 =?utf-8?B?TnUwNnU4ZTlkNWFMQmhlbmFmcEpBdWZmWmVBZFdmQkdWWW8zZGorQT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: e79xkwhG6Kkrx+zrb9E7gyDJnU4AxrO/HXjWv2Yyhs45vlvdMbnZkYpBeRzU4NTG/kxPCDBquy4ogyp1c3U0kdStqqp2y71EHe/V0G+RT6YtmJoL7P/X00tFqah3JRq4j8crgYfGKFxUg02Og002oSCfEyon7kf4G/kNQzvnXl9/OrXhhpXyBRkHNkDIHX/ZugUM+4BaOpO4HO8piqbOPmreMPXRcPPag/Fscz/XpDiaf2gySmFz1ZHWwnLkvl6ux9IYHdNeAyKCUrQEZIGEfAxOQecV2s42vUqd4CoSktOZC57WRWwx6t8U4xI7QOZGxMkc7peaueNICqG3C7GkLw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB5902.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c752954-1d41-40ee-dc7c-08df4fcbc9b2
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 16:54:39.0754
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: DLZ/hln95qi8j3KUmw6fR/0pVGOP0jpY3m0/NVzPIpCigr/sB0tz1O1rI+aGukb7LsC1y1HtgRd/pg/RUS1p/yS0sggUIx0fQn3RB9RwNUQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYXPR11MB8729
X-OriginatorOrg: intel.com

RnJvbTogSmFtYWwgSGFkaSBTYWxpbSA8amhzQG1vamF0YXR1LmNvbT4gDQpTZW50OiBNb25kYXks
IE5vdmVtYmVyIDMwLCAyMDI2IDg6MjAgUE0NCg0KPk9uIE1vbiwgTm92IDMwLCAyMDI2IGF0IDI6
MTjigK9QTSBKYW1hbCBIYWRpIFNhbGltIDxqaHNAbW9qYXRhdHUuY29tPiB3cm90ZToNCj4+DQo+
PiBPbiBNb24sIE5vdiAzMCwgMjAyNiBhdCA3OjUz4oCvQU0gSmVkcnplaiBKYWdpZWxza2kgDQo+
PiA8amVkcnplai5qYWdpZWxza2lAaW50ZWwuY29tPiB3cm90ZToNCj4+ID4NCg0KLi4uDQoNCj4+
ID4gICAgICAgICBpZiAoZXJyKSB7DQo+PiA+IC0gICAgICAgICAgICAgICB1MzJfcmVtb3ZlX2h3
X2tub2RlKHRwLCBuLCBOVUxMKTsNCj4+ID4gKyAgICAgICAgICAgICAgIGlmIChuZXdfaGFuZGxl
KQ0KPj4gPiArICAgICAgICAgICAgICAgICAgICAgICB1MzJfcmVtb3ZlX2h3X2tub2RlKHRwLCBu
LCBOVUxMKTsNCj4+ID4gKyAgICAgICAgICAgICAgIGVsc2UNCj4+ID4gKyAgICAgICAgICAgICAg
ICAgICAgICAgTkxfU0VUX0VSUl9NU0dfV0VBS19NT0QoZXh0YWNrLA0KPj4gPiArICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAiUmVwbGFjZSBmYWlsZWQsIA0K
Pj4gPiArIGhhcmR3YXJlIG1heSBiZSBwYXJ0aWFsbHkgdXBkYXRlZCIpOw0KPj4NCj4+IE5pdHBp
Y2s6DQo+PiBUaGUgZXh0YWNrIG1zZyBpcyBhIGJpdCBtaXNsZWFkaW5nIHNheWluZyBoYXJkd2Fy
ZSBtYXkgYmUgcGFydGlhbGx5IA0KPj4gdXBkYXRlZCBldmVuIHdoZW4gdGhlIGJsb2NrIGhhcyBu
byBvZmZsb2FkIGRldmljZSBhbmQgbm8gY2FsbGJhY2sgcmFuLg0KPj4gVGhpcyBjYW4gb25seSBi
ZSB0cnVlIGlmIHRoZSBibG9jayBoYXMgbW9yZSB0aGFuIG9uZSBjYWxsYmFjayBhbmQgYW4gDQo+
PiBlYXJsaWVyIG9uZSBhY2NlcHRlZCBiZWZvcmUgYSBsYXRlciBvbmUgcmVqZWN0ZWQuDQo+PiBP
biBhIGJsb2NrIHdpdGggYSBub24tb2ZmbG9hZCBkZXZpY2UsIHRjX3NldHVwX2NiX2FkZCgpIHJl
dHVybnMgDQo+PiAtRU9QTk9UU1VQUCBiZWZvcmUgaW52b2tpbmcgYW55dGhpbmcsIGFuZCB3aXRo
IGEgc2luZ2xlIHJlamVjdGluZyANCj4+IGRyaXZlciBub3RoaW5nIGNoYW5nZXMgZWl0aGVyIHRo
ZSBjb21tb24gY2FzZXMgZ2V0IGEgZmFsc2Ugd2FybmluZy4NCj4+IFRoZSBjYWxsZXIgY2FuJ3Qg
dGVsbCB0aG9zZSBhcGFydDsgaSBkb250IGhhdmUgYSBnb29kIGFuc3dlciBidXQgbWF5YmUgDQo+
PiBhZGQgIWJsb2NrLT5ub29mZmxvYWRkZXZjbnQgYW5kIHdvcmQgaXQgYXMgImhhcmR3YXJlIHJv
bGxiYWNrIHdhcyANCj4+IHNraXBwZWQiDQo+DQo+QWxvbmc6DQo+fSBlbHNlIGlmICghYmxvY2st
Pm5vb2ZmbG9hZGRldmNudCkgew0KPiAgICAgICBOTF9TRVRfRVJSX01TR19XRUFLX01PRChleHRh
Y2ssICAiUmVwbGFjZSBmYWlsZWQsIGhhcmR3YXJlIHJvbGxiYWNrIHdhcyBza2lwcGVkIik7IH0N
Cj4NCg0KQWdyZWUsIHRoaXMgd291bGQgYmUgY2xlYXJlcg0KDQoNCj5jaGVlcnMsDQo+amFtYWwN
Cj4NCj4+DQo+PiBjaGVlcnMsDQo+PiBqYW1hbA0KPj4NCj4+ID4gICAgICAgICAgICAgICAgIHJl
dHVybiBlcnI7DQo+PiA+ICAgICAgICAgfQ0KPj4gPg0KPj4gPiBAQCAtOTUxLDcgKzk1Niw3IEBA
IHN0YXRpYyBpbnQgdTMyX2NoYW5nZShzdHJ1Y3QgbmV0ICpuZXQsIHN0cnVjdCANCj4+ID4gc2tf
YnVmZiAqaW5fc2tiLA0KPj4gPg0KPj4gPiAgICAgICAgICAgICAgICAgdTMyX2JpbmRfZmlsdGVy
KHRwLCBuZXcsIGJhc2UsIHRiKTsNCj4+ID4NCj4+ID4gLSAgICAgICAgICAgICAgIGVyciA9IHUz
Ml9yZXBsYWNlX2h3X2tub2RlKHRwLCBuZXcsIGZsYWdzLCBleHRhY2spOw0KPj4gPiArICAgICAg
ICAgICAgICAgZXJyID0gdTMyX3JlcGxhY2VfaHdfa25vZGUodHAsIG5ldywgZmxhZ3MsIGZhbHNl
LCANCj4+ID4gKyBleHRhY2spOw0KPj4gPiAgICAgICAgICAgICAgICAgaWYgKGVycikgew0KPj4g
PiAgICAgICAgICAgICAgICAgICAgICAgICB1MzJfdW5iaW5kX2ZpbHRlcih0cCwgbmV3LCB0Yik7
DQo+PiA+ICAgICAgICAgICAgICAgICAgICAgICAgIF9fdTMyX2Rlc3Ryb3lfa2V5KG5ldyk7IEBA
IC0xMTg5LDcgKzExOTQsNyANCj4+ID4gQEAgc3RhdGljIGludCB1MzJfY2hhbmdlKHN0cnVjdCBu
ZXQgKm5ldCwgc3RydWN0IHNrX2J1ZmYgKmluX3NrYiwNCj4+ID4gICAgICAgICAgICAgICAgIHN0
cnVjdCB0Y191X2tub2RlIF9fcmN1ICoqaW5zOw0KPj4gPiAgICAgICAgICAgICAgICAgc3RydWN0
IHRjX3Vfa25vZGUgKnBpbnM7DQo+PiA+DQo+PiA+IC0gICAgICAgICAgICAgICBlcnIgPSB1MzJf
cmVwbGFjZV9od19rbm9kZSh0cCwgbiwgZmxhZ3MsIGV4dGFjayk7DQo+PiA+ICsgICAgICAgICAg
ICAgICBlcnIgPSB1MzJfcmVwbGFjZV9od19rbm9kZSh0cCwgbiwgZmxhZ3MsIHRydWUsIA0KPj4g
PiArIGV4dGFjayk7DQo+PiA+ICAgICAgICAgICAgICAgICBpZiAoZXJyKQ0KPj4gPiAgICAgICAg
ICAgICAgICAgICAgICAgICBnb3RvIGVycnVuYmluZDsNCj4+ID4NCj4+DQo+Pg0KPj4gPiAtLQ0K
Pj4gPiAyLjMxLjENCj4+ID4NCg==
