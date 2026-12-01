Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143818;
	b=Sb6xqI7Oz8UDwKj0dzCt1b73vEBoS+vYaqw1QVuzFfxRdMylTXXIXWYjcpiPh0ar46BQ
	 575XVKYACbSSivN/PsLwMQ4ifp60volvbdDHEmGCQRTmErnSjq3nzaAOnZOVnaG/gR9mL
	 YAKgumzTsdqVCnhVvcRd1uMIhWeEJTvwIf+sG0gY5EpDIfccTKLXXKZBQbHDjnutYMb4J
	 DMmsyRJNa0aWFVf2vUrh8w7JH1kZPs8dRe977SN2FGz+nPxcBEexclYy1kxi7w/MYvavM
	 XSC9fLwpWiyyjaKT5RIWK5sQF546lwQzeY2124p2esffW+U8Mg1EJAAfNeYdbONrduA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143818;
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
	bh=CFeeUqbwGUrgc3hjsX0PLUVyOBABu8+paXDm/p9bIBE=;
	b=jAXE9aEOFGQujvAIQDTufJiRNxpIzawmOIDyvbyCZsPQdLsY8mXlacVvtwlFNsXIECDm
	 nMzEbOnOek07hHyYLQnPNnu7XpHD9p67XU9mvomsJlZ5RDIU960UU+8BLny+pGHymn/ub
	 cXlYzjZ1ST3MtKCYTwDKCt8pYCPZYWouMbIa3EiFUdLHQyn1j0LjYP+CbhReK5ObWVn5X
	 3kCwbdgQElzdQ6zZAWVBbrEA4uXOqkvy5zzJ0dNUoeDy02GXFVrrwk6q7gXP0Qkh+DzA6
	 I1opgzS/u13zF5f31m1ownvrjuPuu3KDVqbj9AOif2CpByGDLNM5V5ti/2aHlI6q5HA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S8Vn6woJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C246E606A31A;
	Tue,  1 Dec 2026 16:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C246E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S8Vn6woJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796143818; x=1827679818;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=CFeeUqbwGUrgc3hjsX0PLUVyOBABu8+paXDm/p9bIBE=;
  b=S8Vn6woJ5tBYWo//o3b8D3ttk4MkjKm93KWVe5xomLqbcNfMrG0Vfutj
   77pT3aZQ7aRF1nAapDeZ2tpsnKvhsuycnjaJ/TJ3IXUFkWDiF/M7fNttW
   YaC5LYxUTTyQIH2KgdgZ1pGyb2++6xbtVmQjDwmNvEJkiDAEUX5QsYMfk
   5qilY64dM8Be/XGQPjjC8S3idcn9Pf62pBFRWSKdL/EcAZPd33QKpF7cS
   J7TGH+Q1RaGtaTZzdY5CW0vDVuSnwSCX6m/m+uWJtOB5WJprSnHsAwOl5
   WPlvDd59iwooNHGii7K0kLckRtUrR7ZW5a5T1w+GsaTv3bvutklKFX3v+
   w==;
X-CSE-ConnectionGUID: MEnzXY3JTVyDymFQSllQiw==
X-CSE-MsgGUID: d6mRqY0BQDatzyXtzHzmvA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5073957"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5073957"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 08:50:17 -0800
X-CSE-ConnectionGUID: PAJogLLRQW+s7q7AHd3jTQ==
X-CSE-MsgGUID: dfQUCcAoT/Ow9vzG3VCX5w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13067224"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 08:50:17 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 08:50:17 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 08:50:17 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.23) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 08:50:16 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JVgVjCBstsbpoyZSnS8q9DC1+I6BvprUMyqk7+slAshC3ZO37LUQgj5jaISoYwsJRvlEO3m/QLKAB56OoGa8fgMX/ReASd8AXfGO3MPb5/+T5uP6fwuobQmWJ+Sr1Qj4wXMid5x+71W4rBmAL0bf9v2cNfkYGpjiCV+Pr/kdzX0NjElsflCqOJ1h8K4ESpCuYcmCwj3QTyXD8ra+hQmCet1LW6PvSOUkWwbuTo+xnNQN8kiq5biq+VkPbOs8gVAlPoP49VaGLxKEx7dyDx/yfCblZfvUi0l+qp6RAZziKSiV9c6WcnYLXCJH+EulxWkmeEJshKBEjeKqmBOwOVpt+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CFeeUqbwGUrgc3hjsX0PLUVyOBABu8+paXDm/p9bIBE=;
 b=NzKLnzkG6WVtiWaKBUAWe2s3ggA0afxoZ6RdnAplWSdSCh+W7rykuIjWly5Fl0aNd07gMRj2xhwVDo6JtZQdK154k8L7UleDxlhwpf9j6IYCQTZCBfbgDfBGtc2IQP2PnDNgTY3LXipXn0pgG88o6yeU/Ru/jJleVGSocLGMSdiVh+S/QDoOzLJBVN3Mh2WTRouNt8cEKxpxIv3lkoLL7ETAq7eqtHeWEFvbpvpxsO7yi4c4lB5e0OgN6nDBiHMISj2Ny2/VaalBeTx6D4kUSh+jMxOnUrNx+YHWiExEY+gScg4RqwRuxhN/dsx7r7z9nnfsETtUICVtX/n54hEgiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from PH0PR11MB5902.namprd11.prod.outlook.com (2603:10b6:510:14d::19)
 by BN9PR11MB5322.namprd11.prod.outlook.com (2603:10b6:408:137::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 16:50:13 +0000
Received: from PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37]) by PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37%6]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 16:50:12 +0000
From: "Jagielski, Jedrzej" <jedrzej.jagielski@intel.com>
To: "Hadi Salim, Jamal" <jhs@mojatatu.com>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "Nguyen, Anthony L"
	<anthony.l.nguyen@intel.com>, "kuba@kernel.org" <kuba@kernel.org>,
	"jiri@resnulli.us" <jiri@resnulli.us>, "edumazet@google.com"
	<edumazet@google.com>, "stable@vger.kernel.org" <stable@vger.kernel.org>,
	Marcin Szycik <marcin.szycik@linux.intel.com>, "Kitszel, Przemyslaw"
	<przemyslaw.kitszel@intel.com>
Subject: RE: [PATCH net v3 4/5] net/sched: cls_u32: feed
 u32_replace_hw_knode() with correct set of flags
Thread-Topic: [PATCH net v3 4/5] net/sched: cls_u32: feed
 u32_replace_hw_knode() with correct set of flags
Thread-Index: AQHdgMnD4CdVIxpeDEiJ8bccBHBGKLdG/2cAgAFlXBA=
Date: Tue, 1 Dec 2026 16:50:12 +0000
Message-ID: <PH0PR11MB59029B019FB1B63F22A90183F04D2@PH0PR11MB5902.namprd11.prod.outlook.com>
References: <20261130123028.516696-1-jedrzej.jagielski@intel.com>
 <20261130123028.516696-5-jedrzej.jagielski@intel.com>
 <CAM0EoMn0ypGEWHv0M9bMFxnZE30-qXNJ2fpo0SFwF9=ORb5kSg@mail.gmail.com>
In-Reply-To: <CAM0EoMn0ypGEWHv0M9bMFxnZE30-qXNJ2fpo0SFwF9=ORb5kSg@mail.gmail.com>
Accept-Language: pl-PL, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR11MB5902:EE_|BN9PR11MB5322:EE_
x-ms-office365-filtering-correlation-id: 8a0996c7-c356-4eea-65b6-08df4fcb2b06
x-ld-processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|4143699003|22082099003|18002099003|3023799007|10067099003|56012099006|261028144727099003|11063799006|261102123227099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info: PwLC9aiEgaU6epQ0QjhLafjjtDZgOZSDDWOoolE+1DItbo98v2fvQXblq3as5sp5H08tRppqJF0BqtiuBFs/XKZQQX2f0YduRLnggNpirV3Fq171uObUwn4o/m2xz0exFdssLcdImOUfT9NVFwePySWheXqGSJc+wWX1DILl21yD8ApJdOuL4uP96pQ3psoV6sT1h/EuOVairOcYIctScg7j15nFFaZums+bvDAfdS6pO3aOZeCNhro1IRjysrwilPAJlgQO0/hQ+JQrmUN6XKuJ73orywSz+q54btLdDuV2qSs5ObAVSAci6u/L7HEVeeSEv1GIO2PGfyjlxzsLAM1LkmTkoYqX9fMGrwYfpwwT3FrWTyE6HbcfYbM8SNXyDQ4VEXPtOJposxk+mrdGJW8ra9bZD+GakexrLs5w0P7qCeAWap/7WsDYPuqWyOoctWE/uuL/fNISChnFeKid08UqqZi+az6/AnxeagnME9BRUru7MVl0AvOtrQu8txugApOJdQuzbDmuKr2dLzL4vreMrLEw1C5pqzNlTWtO70XjuAMI+1CFzMenFDHX8XWb0EZ2PuQqGc9VnPk6NvE82LFNHqu1/cdT1qOTLmf0HCEfOT2biVt/dF4V6kW/amJSSodV9i38WZfCLdGpYpwdqQ/iY+Gl7576RooQkogFSxJa6NapHwWbHen9dvpDYErFtUGzossHIlWOXwlAOzFZmMy+IT0i1zJcXNyf8rtZDkA=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB5902.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(4143699003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261028144727099003)(11063799006)(261102123227099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Y3RENjhTQU83ZnZ4Z3F4Q3NxRE5xN291NUZrVUdsTzBEVVVpVXdDL25qc1Q1?=
 =?utf-8?B?TzVsMzM2YlFVZ1BRMzlYRThueldWQnprcGhkYW80NE5tLzY3dzh4R3dvWThS?=
 =?utf-8?B?Y3BnOFlYUUVkbnc4MW5RbDNwWDFaWmZONGNPemwrSnoyTkZNVzBrMC9sbFFU?=
 =?utf-8?B?eFNlRkEvOVY5UjBJVXNhTkpocjZ6QXo1TENIbWhTOHp1VnY2YXU2UWF2RHRs?=
 =?utf-8?B?elNMUzFFQ2hXQU00VFl0djRrbE4wVmROcG85aXBrRktSTk5Cdlk3RjRoa0Vp?=
 =?utf-8?B?RE1RNWYraWtqdUMyYnlzcGRVN29HL2dFaUhiQklMM0NtdlMxcmtKdFlwSktZ?=
 =?utf-8?B?VzZnZzFHalA3dk83NGZFZWZzc3Q1WnhSOXZBUEgvWjRSYWRWbmM2ZlFWRmZn?=
 =?utf-8?B?R3lOL2lpeXBqWVZZNlBZRDBkRFprRWUrcDdESitJSW9EQXVWWm93NEkzcVNH?=
 =?utf-8?B?Z2pWUTcvNEJ3MDh5WFZycDNXQm5ycXcyOTBoQjBhWE0vc0FENkY0b3dxZmpr?=
 =?utf-8?B?YmlnRVZwR1RWaFJuN3FkZFA0eWRDK08xaHVFZDVCZi9JK0ZQVjdjRllrbUE0?=
 =?utf-8?B?UVo4STJEV2NlZG52MTRsK256VE1RekMwWHVFb0d5b3l4czVnajMwZ2ozUDlP?=
 =?utf-8?B?SmpLY1VWM3pNUlBQRHRaclQ2ODRnZTc5QTZkVThmemZiWG9KbHZleFdQMU5o?=
 =?utf-8?B?ODhBRW5tT3Z2YitxcFZKYlRJQWNDOGM3SGltSUh4NnBEVDdTU1NGOEdBTnlj?=
 =?utf-8?B?K1hlNmtVdG85TmxPdHZQTTU5K0ptR1NwbklBU3duOGZDTlVlVE95RlpUL3RE?=
 =?utf-8?B?Q0d4RVNySmFFU1BSbWx0a3F0UWlBam53aTJTZmxaSGh6Q0NvNHJkNzIyNVM1?=
 =?utf-8?B?bjhHSHpPNjFtZWUwS25hZXE4elowSmh3b1J2UzMzeE9CTWtNeDhrY1RJS1Ev?=
 =?utf-8?B?Q0ZrUDNmVE9DNE5xeHR5OHBYWjNLYVNGSHpjWFJlV3VxOU5zRkhscktTMTVz?=
 =?utf-8?B?UzlGRDBEQnRYa1p4cmtldGFlUkdrOVBzam5MUDJmUjJpUXlROXExNFFiRW5C?=
 =?utf-8?B?UjRWU2QxVk9lQjhFT3NPYUc4K042Z0E2NFVmUE5HTUVQYW55TzRWYlFjT1F5?=
 =?utf-8?B?a1l0eFl3aWV2TWNudEJ5L2w3ZCs4VHh3dzVMejkwZFRrTFdvSEcveHcxQW5x?=
 =?utf-8?B?NUl4UVpiZVlNQTYyako5OVRMeEwxUzY2Ry9CYmdzaUloQ3EvSE1XbzMrUnF2?=
 =?utf-8?B?RTFZYm91VnJmbGJaWXpGWkhPZ0RLR1IwYVpwdlRGZzV4K05FL1krZGxrZFdO?=
 =?utf-8?B?VmQ2WHFyWnMwU0QwSk9oemFUWElxQkU5Zjh4NGdOMy9iTlE4UnNsOWRqQU4y?=
 =?utf-8?B?S0VtaVZYLzVFTWlVa0dmWTNGSzd0cENOOEJSL3lWc3VPcFk1NUwzK1g3OUZT?=
 =?utf-8?B?MytFUllOdE9samNjbDR5anNwSExSRTY4bWJFYWdNVzIxKzlxcVh5WGJkOEFP?=
 =?utf-8?B?dVdJbHVTUzZ5ZzF5WkNwdUgzRTJFRENrdGM4SGQ0bXJiSXdnR25WdUNuNGU1?=
 =?utf-8?B?MEw0TGtKVG4rU2JaRzFPNHV0MmovRFBxaDlleDN6cVd5cm1SU005WUFOR0xL?=
 =?utf-8?B?bkFQS1JGd3oyWmcrem5UbVJDRG9sRnowR3BOaG5kTmFPUEZZSTE2MGdocEZk?=
 =?utf-8?B?UzdCcGdPR21MaExUNVlCK1ZVL1pzUnN5cTRsWHlhWHBqUXFEUGxkUTZuWUhq?=
 =?utf-8?B?QXZRV3AyUklaa0dGT3lpbmtFV1ZlNkMzclpHNlkrQVZCNDM5VC82Ly9yNGk5?=
 =?utf-8?B?ektQcnZUWHpaQ2g4TVAyNWdDQm1DSlE5WnFhbVJDaWRxSkE1WGpscWVuQWd0?=
 =?utf-8?B?S0htdUJTWkZLR1psbFJRVXFSOHlIY3JYbG5IQTBRNjgzNVBhS0tOdnUrWE1w?=
 =?utf-8?B?eE40Tkd0WkpDM1NOaVIrUHdZUGthdDRmK1lVRUZwMjltMkcwU0JkMkJ2cTZv?=
 =?utf-8?B?SjRsQWpmQ2QyWk9DODN2REtwczRCRTZacFJONlJaRWEySkdNaDJRL0lIV2xl?=
 =?utf-8?B?QzNSNDA3RFpNMTdUQmlEMGVPZWFsVFA5bVRhOEJqcVkxdGJWb1hLTU5FMDNt?=
 =?utf-8?B?WUVwb0R4OVUxZW54VEdsUWljdHVUUlRBL0R6Z1lNbjAxWG91STZiN01HblZ4?=
 =?utf-8?B?Q0dRZGRhc2pyUzl6bUhIZ1kyMThmcmV3VUR6TjJEcWc4bnRFREJHVkp5ZHJ5?=
 =?utf-8?B?TUE5akE5WkN0WG1BaW1VRFZ1UEdZSVdlY0RTdGhUVlhHdUczcWhRZXoyTlps?=
 =?utf-8?B?T3dnRlBYT3hDbU0yTS9jdGpVdGlTZm5LQUpBbW9nSUc2VDdTc01CUT09?=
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
X-Exchange-RoutingPolicyChecked: aik/XiGC9f3dyROwkHgvfHdAcomb4d4UcF4KAG8iYmMJzDJTU/Ef9m9oPfpsH0YrMkNYHBivTnG3hlRQT+PLCjqaDuItxF7N3X+ImT+cWB+A4Fvm8JmRggsJJnkQezkroRd+NU2fmheB378n2QRhTkrip+t92AzFEN5KL394mHNoyx27XSUYJC2qP0CepDMTcD2VNtk3fOs3Xmqzv8f1RYU+o1uEBsvmeCGiub5AGPvIxa4g+vxJgivcJUkxPcYENezhA9QkpypxL8fMRdCs+ZT7bdDiHGCOiTtHZ3aIv6lRWsFc6EHMqy55VUNCIonzyfl/xWlPGlfer7yDNFmgBw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB5902.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a0996c7-c356-4eea-65b6-08df4fcb2b06
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 16:50:12.8344
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 2Kjxo8ZDanqvo4KgmRycTiDbHIJGxL2guqvo94eqgaE51eShlvtZwwXlx7u0W46NyrG7h7yiB8JafzcMeOtUWRIa2VmAxEdf/x+jjJOiSpQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN9PR11MB5322
X-OriginatorOrg: intel.com

RnJvbTogSmFtYWwgSGFkaSBTYWxpbSA8amhzQG1vamF0YXR1LmNvbT4gDQpTZW50OiBNb25kYXks
IE5vdmVtYmVyIDMwLCAyMDI2IDg6MjUgUE0NCg0KPk9uIE1vbiwgTm92IDMwLCAyMDI2IGF0IDc6
NTPigK9BTSBKZWRyemVqIEphZ2llbHNraQ0KPjxqZWRyemVqLmphZ2llbHNraUBpbnRlbC5jb20+
IHdyb3RlOg0KPj4NCj4+IFdoZW4gdHJ5aW5nIHRvIG9mZmxvYWQgdTMyIGNtZCBieSBhZGRpbmcg
c2tpcF9zdyBhdHRyaWJ1dGVzIGl0IGdldHMNCj4+IGlnbm9yZWQgYW5kIGl0IGNhbm5vdCBiZSBj
b3JyZWN0bHkgcHJvY2Vzc2VkIGJ5IEhXIGFuZCB0Y19jbHNfdTMyX29mZmxvYWQNCj4+IHN0cnVj
dCB3aGljaCBpcyB0aGVuIHBhc3NlZCB0byBkcml2ZXIgbGFja3Mgc2tpcF9zdyB2YXIgZW5hYmxl
ZC4NCj4+DQo+PiBFbmNvdW50ZXJlZCB0aGUgaXNzdWUgd2hpbGUgZGV2ZWxvcGluZyBpeGdiZS4N
Cj4+DQo+PiB1MzJfcmVwbGFjZV9od19rbm9kZSBpcyBmZWQgd2l0aCB0aGUgVENBX0FDVF8qIGZs
YWdzIChiaXRzIDE2KykNCj4+IGluc3RlYWQgb2YgVENBX0NMU18qIGZsYWdzIChiaXRzIDAtNCkg
d2hpY2ggYWN0dWFsbHkgc3RvcmVzIHRoZSBmbGFncw0KPj4gcGFyc2VkIGJ5IHRjLCBzbyB0Y19z
a2lwX3N3KCkgYWx3YXlzIHJldHVybnMgZmFsc2UuIFRoaXMgbGVhZHMgdG8NCj4+IGlnbm9yaW5n
IHNvbWUgb2YgdGhlIGF0dHJpYnV0ZXMgd2hpY2ggbWVhbnQgdG8gYmUgY29uZmlndXJlZCBvbiBm
aWx0ZXINCj4+IHNldHVwLg0KPj4NCj4+IE5vbmUgb2YgdGhlIFRDQV9BQ1RfRkxBR1NfKiBpcyBh
Y3R1YWxseSB1c2VkIHdpdGhpbg0KPj4gdTMyX3JlcGxhY2VfaHdfa25vZGUoKSwgc28gdGhlcmUn
cyBubyBwb2ludCBpbiBwYXNzaW5nIHRoZW0uDQo+Pg0KPj4gT3RoZXIgY2xhc3NpZmllcnMgZG8g
bm90IHB1dCBUQ0FfQUNUX0ZMQUdTXyogZHVyaW5nIGZpbHRlciBzZXR1cC4NCj4+DQo+PiBMb29r
cyBsaWtlIGNvbW1pdCA2OTUxNzZiZmU1ZGUgKCJuZXRfc2NoZWQ6IHJlZmFjdG9yIFRDIGFjdGlv
biBpbml0IEFQSSIpDQo+PiBzaGFkb3dlZCB0aGUgbG9jYWwgZmxhZ3MgdmFyaWFibGUgd2hpY2gg
dXNlZCB0byBiZSBzZXQgd2l0aA0KPj4gbmxhX2dldF91MzIodGJbVENBX1UzMl9GTEFHU10pIHdp
dGggdGhlIGZsYWdzIGFzIHRoZSBuZXcgZnVuY3Rpb24gcGFyYW0NCj4+IHdoaWxlIG5vdCByZXBs
YWNpbmcgZm9yIG5vbmUgb2YgdGhlIHUzMl9yZXBsYWNlX2h3X2tub2RlKCkgY2FsbHMuDQo+Pg0K
Pj4gQmVjYXVzZSBza2lwX3N3IGlzIG5vdyBob25vcmVkLCAidGMgLi4uIHUzMiAuLi4gc2tpcF9z
dyIgYWRkL3JlcGxhY2UNCj4+IGNvbW1hbmRzIHRoYXQgcHJldmlvdXNseSBzdWNjZWVkZWQgKGFu
ZCB3ZXJlIHNpbGVudGx5IHNraXBwZWQgYnkgdGhlDQo+PiBzb2Z0d2FyZSBwYXRoKSB3aWxsIG5v
dyByZXR1cm4gLUVPUE5PVFNVUFAvLUVJTlZBTCB3aGVuIHRoZSBibG9jayBvcg0KPj4gZHJpdmVy
IGNhbm5vdCBvZmZsb2FkIHRoZSBmaWx0ZXIuDQo+Pg0KPj4gRml4ZXM6IDY5NTE3NmJmZTVkZSAo
Im5ldF9zY2hlZDogcmVmYWN0b3IgVEMgYWN0aW9uIGluaXQgQVBJIikNCj4+IENjOiBzdGFibGVA
dmdlci5rZXJuZWwub3JnDQo+PiBSZXZpZXdlZC1ieTogTWFyY2luIFN6eWNpayA8bWFyY2luLnN6
eWNpa0BsaW51eC5pbnRlbC5jb20+DQo+PiBSZXZpZXdlZC1ieTogUHJ6ZW1layBLaXRzemVsIDxw
cnplbXlzbGF3LmtpdHN6ZWxAaW50ZWwuY29tPg0KPj4gU2lnbmVkLW9mZi1ieTogSmVkcnplaiBK
YWdpZWxza2kgPGplZHJ6ZWouamFnaWVsc2tpQGludGVsLmNvbT4NCj4+IC0tLQ0KPj4gIG5ldC9z
Y2hlZC9jbHNfdTMyLmMgfCA0ICsrLS0NCj4+ICAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25z
KCspLCAyIGRlbGV0aW9ucygtKQ0KPj4NCj4+IGRpZmYgLS1naXQgYS9uZXQvc2NoZWQvY2xzX3Uz
Mi5jIGIvbmV0L3NjaGVkL2Nsc191MzIuYw0KPj4gaW5kZXggYmY0ZGM0MjQ0Yjg0Li40OGM1ODFk
NjgzMGMgMTAwNjQ0DQo+PiAtLS0gYS9uZXQvc2NoZWQvY2xzX3UzMi5jDQo+PiArKysgYi9uZXQv
c2NoZWQvY2xzX3UzMi5jDQo+PiBAQCAtOTU2LDcgKzk1Niw3IEBAIHN0YXRpYyBpbnQgdTMyX2No
YW5nZShzdHJ1Y3QgbmV0ICpuZXQsIHN0cnVjdCBza19idWZmICppbl9za2IsDQo+Pg0KPj4gICAg
ICAgICAgICAgICAgIHUzMl9iaW5kX2ZpbHRlcih0cCwgbmV3LCBiYXNlLCB0Yik7DQo+Pg0KPj4g
LSAgICAgICAgICAgICAgIGVyciA9IHUzMl9yZXBsYWNlX2h3X2tub2RlKHRwLCBuZXcsIGZsYWdz
LCBmYWxzZSwgZXh0YWNrKTsNCj4+ICsgICAgICAgICAgICAgICBlcnIgPSB1MzJfcmVwbGFjZV9o
d19rbm9kZSh0cCwgbmV3LCB1c2VyZmxhZ3MsIGZhbHNlLCBleHRhY2spOw0KPj4gICAgICAgICAg
ICAgICAgIGlmIChlcnIpIHsNCj4+ICAgICAgICAgICAgICAgICAgICAgICAgIHUzMl91bmJpbmRf
ZmlsdGVyKHRwLCBuZXcsIHRiKTsNCj4+ICAgICAgICAgICAgICAgICAgICAgICAgIF9fdTMyX2Rl
c3Ryb3lfa2V5KG5ldyk7DQo+PiBAQCAtMTE5NCw3ICsxMTk0LDcgQEAgc3RhdGljIGludCB1MzJf
Y2hhbmdlKHN0cnVjdCBuZXQgKm5ldCwgc3RydWN0IHNrX2J1ZmYgKmluX3NrYiwNCj4+ICAgICAg
ICAgICAgICAgICBzdHJ1Y3QgdGNfdV9rbm9kZSBfX3JjdSAqKmluczsNCj4+ICAgICAgICAgICAg
ICAgICBzdHJ1Y3QgdGNfdV9rbm9kZSAqcGluczsNCj4+DQo+PiAtICAgICAgICAgICAgICAgZXJy
ID0gdTMyX3JlcGxhY2VfaHdfa25vZGUodHAsIG4sIGZsYWdzLCB0cnVlLCBleHRhY2spOw0KPj4g
KyAgICAgICAgICAgICAgIGVyciA9IHUzMl9yZXBsYWNlX2h3X2tub2RlKHRwLCBuLCB1c2VyZmxh
Z3MsIHRydWUsIGV4dGFjayk7DQo+PiAgICAgICAgICAgICAgICAgaWYgKGVycikNCj4+ICAgICAg
ICAgICAgICAgICAgICAgICAgIGdvdG8gZXJydW5iaW5kOw0KPg0KPnNraXBfaHcgaXMgc3RpbGwg
bm90IGhvbm91cmVkLg0KPnUzMl9yZXBsYWNlX2h3X2tub2RlKCkgYW5kIHUzMl9yZXBsYWNlX2h3
X2hub2RlKCkgb25seSB0ZXN0DQo+dGNfc2tpcF9zdygpOyBhIHNraXBfaHcgZmlsdGVyIGlzIHN0
aWxsIGhhbmRlZCB0byB0aGUgZHJpdmVyLCBjYW4gcGljaw0KPnVwIElOX0hXL29mZmxvYWRjbnQs
IGFuZCB1MzJfcmVvZmZsb2FkKCkgdGhlbiBza2lwcyBpdHMgcmVtb3ZhbCBvbg0KPnVuYmluZCBz
byB0aGUgYmxvY2sgc3RheXMgb2ZmbG9hZC1pbi11c2UuIFBsZWFzZSBjaGVjayBib3RoIG9uDQo+
IXRjX3NraXBfaHcoZmxhZ3MpIChjbHNfZmxvd2VyL2Nsc19tYXRjaGFsbCBkbyBpdCB0aGVtc2Vs
dmVzKSwgb3Igc2F5DQo+b24tbGlzdCB0aGF0IGl0J3MgZGVmZXJyZWQgdG8gdGhlIGV4aXN0aW5n
IGZvbGxvdy11cCkNCg0KSGkgSmFtYWwsDQoNCm5vIGRvdWJ0IHdvdWxkIGJlIGdvb2QgdG8gaGF2
ZSBpdCBmaXhlZCBidXQgSSdtIG5vdCBzdXJlIGl0IHNob3VsZCBiZSBkb25lDQp3aXRoaW4gdGhh
dCBzZXJpZXMgd2hpY2ggaXMgZGVkaWNhdGVkIGZvciBwdXR0aW5nIHByb3BlciBmbGFncyArIGZp
eGluZw0KdW5jb3ZlcmVkIGlzc3Vlcy4NCkhlcmUgc2l0dWF0aW9uIGlzIGRpZmZlcmVudCBhcyBp
dCBkb2Vzbid0IGdldCB1bmNvdmVyZWQsIGhhbmRsaW5nIGlzIGp1c3QNCm1pc3NpbmcuDQpTbyBm
b3IgbWUgaXQgc2hvdWxkIGJlIGRlZmVycmVkLCB1bnRpbCB5b3Ugb3IgYW55Ym9keSBlbHNlIGhh
dmUgYW55IHN0cm9uZw0Kb2JqZWN0aW9ucy4NCg0KDQo+DQo+Y2hlZXJzLA0KPmphbWFsDQo+DQo+
PiAtLQ0KPj4gMi4zMS4xDQo+Pg0KDQo=
