Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797260210;
	b=auXwPEHiXmsa1edeLtwYthh7uB9+M3US/VOQb54Y6f8VvVzDtuLYSMp2UC/a/wvd63if
	 lSXFaWW0teVd7LSjbzrJjcT6MRozHGCotGLJ0/K75ewKdYfKSjoDnW4r+Q0Rjd9CfxYs+
	 XIZMx2f6iSWkVW4jahOGV5AudJ93bWzMOlaVVP0u9NSPLoty8qYUePBn1kVXOqYGrY/Ks
	 eY3SOCH4idVHO2tD05og7V9PUCCKwC4cInA0mMXbz3mmcPEkjbhYraY8+B1N81/1s+4zi
	 B8aBdVneYxp00dQxC0RhU7c2MNK7/fYCqGdCAKsmXpTlp83l3tmRSh3seaFVGp7uvlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260210;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=MXsrU7VS+pt8VCz040+W8Kpj9nKvwNH88cakDY04q1k=;
	b=Y7XUwEvBPQLiDSwX1nCoC3eePA9MliZ5Y5QgdYwROgomvfGEmVDC6ztpCGEeBLo99pPE
	 4YZa6gTR84w6NlL76iaU14t+Jv5wYgE4ZrSVgn9nWk5dT7RaBu3SwQgFnbAhgk4PUYlRH
	 1VssmdhdmgYlBbqKtL1cvzwMG60oxKsWV5LEZKowkdAkJEIJiA6HIrhzJwvMx7V9y/VGY
	 V2Kyzgl8bm0nnTfNjr3Em0A2QItT1AaXrqaY51OX83D5H5ae+aIIoZZoAYePm1FWBzH2M
	 s820qpXnn4kq2ZUX1t9OUl16THLLJNzMqi8BQIGQoOuHYUQ1aOXkWpeuR2qzvFEN13w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gjSKvOeL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.63
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013063.outbound.protection.outlook.com [40.93.196.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79F79606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 14:56:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79F79606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gjSKvOeL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xsrJW44NSk3HcwZENfmQLWPLk0H3Ae/SMz0z6RixwRkdZr8PvUgaoA500rNmJd6o6LVVJoOiL8MCgf8kqJLaKSJ2s+y9QpzhIJPAXMcbngJBWhkIrwzR9jyr8c7VdXxwEZeUE2CMzJiiVQRAQP7LG/4HTKBBli5eHUync/nhKRp/ndypuAUnEITEs7RUO8doivbMzoVFBHF5s23980L7C+NHWL4px0QstU3CBKfaxswM8h6Tm1yzJjxvdPMvDD1fNUcPbT5lTnqqgKA4ny+M7iPB+WsKtM/piAS8iVppvCCWjErQgMr+Z1Q3YUNZF8F+tEtgSCw9A0VjfBSbRnX20Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MXsrU7VS+pt8VCz040+W8Kpj9nKvwNH88cakDY04q1k=;
 b=oz0G9Jzdl6kS/ykJ7O5SqH5oW/QQ7HjKsYIjVbfmD3GQ5GnsC6pCUb+7X/+rQa21PQZ/U36l6eYc1fFVJdv1Rd5HC//h43uZ5kIhvQ/zjTQ/xu9Zz6f+snYiDVadu6YNnmXvHLX9nkia7IkGyoBAOgm/5s/F0JgtnZU1jshkrxwBrbEXenQBZp2eO2douoof98NqvtYPGeW+vSb22ZjGZEw2iQzzmkqb1UYY9cWNZ6ngJ7aPG72RUJZ9gE+TI464XReTZKEmPkEWUVOFYnAnmZdzs6Ju7ZQ4ma33HkYFGI5r5blDofP3GwjRm/86Okx+9mC5TfHgDgv4nIkjEjdY0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MXsrU7VS+pt8VCz040+W8Kpj9nKvwNH88cakDY04q1k=;
 b=gjSKvOeLcugOZ84B9eXbVtzrIaT3slRFTf2no+FcPz6n6X+r0ISC6F8JnRnv9uYWSqgMd9G1Rm2A8i10tqnhcjGiGyeo1f8cv9OV9Y+tOjA9gobo1IDidvpKVsGxIvLsSFU1/Rcm6tSI/SClMKi5a4Z5WdmdVCA0Q5ZegPFFNC0=
Received: from CHAPR12MB999247.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::7) by LVUPR12MB999161.namprd12.prod.outlook.com
 (2603:10b6:408:3a2::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 14:56:45 +0000
Received: from CHAPR12MB999247.namprd12.prod.outlook.com
 ([fe80::d727:e84d:1883:b74]) by CHAPR12MB999247.namprd12.prod.outlook.com
 ([fe80::d727:e84d:1883:b74%4]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 14:56:45 +0000
From: "Francis, David" <David.Francis@amd.com>
To: "Smith, James" <James.Smith2@amd.com>, "amd-gfx@lists.freedesktop.org"
	<amd-gfx@lists.freedesktop.org>
CC: "Kuehling, Felix" <Felix.Kuehling@amd.com>, "Deucher, Alexander"
	<Alexander.Deucher@amd.com>, "Koenig, Christian" <Christian.Koenig@amd.com>,
	"airlied@gmail.com" <airlied@gmail.com>, "simona@ffwll.ch" <simona@ffwll.ch>,
	"Yat Sin, David" <David.YatSin@amd.com>, "Bhardwaj, Rajneesh"
	<Rajneesh.Bhardwaj@amd.com>, "Kasiviswanathan, Harish"
	<Harish.Kasiviswanathan@amd.com>, "dri-devel@lists.freedesktop.org"
	<dri-devel@lists.freedesktop.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: Re: [PATCH] drm/amdkfd: preserve doorbell control bits on MQD restore
Thread-Topic: [PATCH] drm/amdkfd: preserve doorbell control bits on MQD
 restore
Thread-Index: AQHdiaujxUcUh5s47E+ib9LAvk2IR7dcoz0w
Date: Mon, 14 Dec 2026 14:56:45 +0000
Message-ID:
 <CHAPR12MB9992472658D5BD8A0C4B5CBDF8EF502@CHAPR12MB999247.namprd12.prod.outlook.com>
References:
 <MN0PR12MB62230AB6A88DC2474869F265DA532@MN0PR12MB6223.namprd12.prod.outlook.com>
In-Reply-To:
 <MN0PR12MB62230AB6A88DC2474869F265DA532@MN0PR12MB6223.namprd12.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-14T14:56:44.695Z;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD
 General;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=1;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CHAPR12MB999247:EE_|LVUPR12MB999161:EE_
x-ms-office365-filtering-correlation-id: e2e148b8-ee94-4bd6-a00f-08df59f278c1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|18002099003|22082099003|38070700021|261102123227099003|10067099003|261026140227099003|261026135527099003|261022115727099003|261026121527099003|261026130827099003|261022113327099003|261022105027099003|261028144727099003|261021135927099003|261022075727099003|261021121427099003|261021130227099003|261021133027099003|261021123027099003|261009223027099003|11063799006|56012099006|5023799004;
x-microsoft-antispam-message-info:
 B3HwmR/WNjviLjz377/oLyuSTp0+SMikDt812G1/Nees4pDyopvJYIPC4pX2hHmGerkXe8V5zPR4pkzNUKNK0W1giXMoVkeVlg6C9ZVvgdajI3rgl1eZpUjo3lPV+mAXlXrWiNCHxHoqjNZwVwaCvNyitmY67Cb9j2sR3EEZSjf51F0cc9BSy/+uU4QfHZOwUZuCVZYoC58VGsIi758lT294S+OlxawxuogqOc9O8b+dvB8Hz/xTK0DcwZtq+fbQYz7nG43hCjXnBGTy5zo+qzOi8sBWcWXuHXMt9IPiimrI9Hfou+ZKRufsoSHbyM316iG0M7x1d/eQVSEJR4X94cIrsVg31Jk29N9K3nnAsccVXhNrBq1GkD2vPqSLG7rFMBtn9XBPanD09scwtPnUd1S/Y+0bjfQlXDwAguZOXfJDpo8fVpSRY/aLj3I5Rtr//7vzxSp5h7ODGT1s9hz1nxB8eX7xmeza7tkIgTX3dC7e+aJvE2oHuI34M3M4rSmNQ9iEbpL4FfotKAOd+fkDa8zHUgIB36VGFAvq0nMdGVh570S1ss/Raaeg/tNOomcQWuRQFoYb47lxW1z1VUZbbFADoeBonF89/oOgdpQzRJddAeoZa61fY0LH60TIfMkEMM057P4n4X5/u7VWUc5cQsdjDiKcAi6FbyTE4UCwc6EKXsGl6XQWOYljr6ENjuSEI6bGzF9SJ6Z1ABQb8cRx3zVfTjYd8U19tWOSt4zHCOY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999247.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(18002099003)(22082099003)(38070700021)(261102123227099003)(10067099003)(261026140227099003)(261026135527099003)(261022115727099003)(261026121527099003)(261026130827099003)(261022113327099003)(261022105027099003)(261028144727099003)(261021135927099003)(261022075727099003)(261021121427099003)(261021130227099003)(261021133027099003)(261021123027099003)(261009223027099003)(11063799006)(56012099006)(5023799004);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?yD+6kWWZHu9SN/vpMZCN3Nf8kmdqBqFrsDjmNuCbYZoxJ7dVXM+MYGAlqVoU?=
 =?us-ascii?Q?Wf4KwYgWSWc/okMGxvV3Dco2m6fr//1fKbF9YAqShi3Xmt+FAb/hwZULIPnK?=
 =?us-ascii?Q?Qb041WG6Sot4bCSr06LBFgyFhQgATY8htJo3Om3GdX8DvcBCV8lvrx2/dzXZ?=
 =?us-ascii?Q?/dsfX+pRgh0bvO+5nPYg6dbFbjN3XRCXRfilfKaESDaYK9kHAsKNwSQM76IR?=
 =?us-ascii?Q?A+vftfbJiWbekg6K/CiUA+jyz+l6vKenf4T6cWKyzGvWZGL7YNX+8EaL6pYf?=
 =?us-ascii?Q?x0ofQw4MWz7kP0iFezy5cgEXS8iI9HxwDNiu9K3/BIq2ZYaNk912+HKx09c9?=
 =?us-ascii?Q?VtRLtKDhVO1nbTnVsl60+2DYKxG27nCX2t3PmkOOHw+gXeFI00HDeieXISPi?=
 =?us-ascii?Q?6K8p9fcrXJ3gFPdFZ+xitf+pa93faJzldPAZ+4fVmqmgGtUSlJ6v5c2UEtA8?=
 =?us-ascii?Q?OtH6cC6NAHXx2khoDqx95YTikPY4USVMhw7YYyFE+EkrST8XWfG1PT1DIaZo?=
 =?us-ascii?Q?7Iak6JzeUAEu2MrI/WepICli7zIyBK2yTEj6yoRsMffq3n/XQCBDHa7WyvOP?=
 =?us-ascii?Q?d55MYERI6ouC6r/kX/4UfMU6lVQ4edsqWmo/BGI4PBosDNPF2o87nzjnV/YZ?=
 =?us-ascii?Q?UfANZ8Z+dHSzf1vTJt8UtTN2AgUebZScl8pKThTZqtfyxgdErr7FmEdT+Hyq?=
 =?us-ascii?Q?LknM1xqM0V+O6xxN+Mm1Rl6/m9GzJpe4OhKRP6NxAyFCCObsn5nQ32JUmOuC?=
 =?us-ascii?Q?kunUtcCg8dhx0ucQJYxgaCOl3YoV+9xyn5kxo5M136FZlGcZXJ4vpCq28RNN?=
 =?us-ascii?Q?31gJPRnXXDwDLs0BRwcbCHleojdSgmzq/lNsp71vid5LbcpQCGY3HsAaYJgr?=
 =?us-ascii?Q?lWLClhL0/DF2+1F3HWgbYpdqW6kumpgTDFxZxMTXUHEr9Y4T6mahphVJhYrt?=
 =?us-ascii?Q?76L4LpAGk1NLmvVwf63Ynd8Kcgkk59bV5XTHU9LdMVy7ftljBMuvMSooKhXl?=
 =?us-ascii?Q?8ockcEJ8OdNz9aF/lxXxH4ac2+zNPPJgXx5oALg2WmTAUuaF10QlMGvwpVzB?=
 =?us-ascii?Q?D1yX/CtrKvXthC8xGTROfTkmj/+6WSwP+jWIQ3cPciISjyIgb3h2Y8E2/da2?=
 =?us-ascii?Q?B05z4blpm70B3mU+qj3TD4VAxOex1iNf+wofzX6D3woHC19XCD2vc8h5fG8Q?=
 =?us-ascii?Q?TxP+tvjEHFAoVEsq9G5HlgR+0wm4u2d0Un9ybSXiiysL1vKA5U/F8p0v1N45?=
 =?us-ascii?Q?Mc+Nz6y6QK0b96P3AtphdHQerirTyCR7Zh+nGtUTwnxDeaT2gNNGLr2Y/vGh?=
 =?us-ascii?Q?xkb3NPLrAWNG19UWoCUge66r9knlVnPckDuQNGyLyncNWd0n+MVEbapt9MYI?=
 =?us-ascii?Q?xNPLwgSLijvp+odoV+Folshc93wxJpKGGE75oeE/EhLw5xoTB0XoHn+HAss8?=
 =?us-ascii?Q?zyVOM3IR9wE0dBNEty9YTV2p54a2DPsAt+Y7kSeM9oJ8R+ZgiFoxdyqPElQa?=
 =?us-ascii?Q?nIVVs9yFvXB5GRGWDXyXHB303FWfFTI+B7ycgl9OoFEEGfZHZ4qljBnTqsKN?=
 =?us-ascii?Q?1uFvz+gRtiZUBsGYqMDJwq/065f8tthAlgQL/pyuJ4AAZFd4A/USV5kRjB9D?=
 =?us-ascii?Q?aXY3yL6I68RW/24wNPbh8SwB4q6LP0xGo1Rg56MKbkKXH7/K6b2xdRwmqoW9?=
 =?us-ascii?Q?Owmhx395nPb1mFd8gswYiXTRmNSgexpVoTSbW7TgBE9Ct5CR?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999247.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e2e148b8-ee94-4bd6-a00f-08df59f278c1
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 14:56:45.2403
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: FuRpnAmBSlvBV1xgOTPak2OVHP1QvCMGxrj2FkdsL458ue/sMVsmb9DCYf0M2wbq
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVUPR12MB999161

Looks good to me

Patch is
Reviewed-by: David Francis <David.Francis@amd.com>

________________________________________
From: Smith, James <James.Smith2@amd.com>
Sent: Friday, December 11, 2026 3:47 PM
To: amd-gfx@lists.freedesktop.org
Cc: Kuehling, Felix; Deucher, Alexander; Koenig, Christian; airlied@gmail.c=
om; simona@ffwll.ch; Yat Sin, David; Bhardwaj, Rajneesh; Kasiviswanathan, H=
arish; Francis, David; dri-devel@lists.freedesktop.org; Smith, James; stabl=
e@vger.kernel.org
Subject: [PATCH] drm/amdkfd: preserve doorbell control bits on MQD restore

restore_mqd() replaces the complete doorbell control value when it
updates a restored queue's doorbell offset on GFX9, GFX10 and GFX11.
This clears unrelated control bits already present in the MQD, including
DOORBELL_BIF_DROP.

A restored AQL queue can consequently stop launching newly submitted
packets even though its write index continues to advance. Preserve the
non-offset fields and update only DOORBELL_OFFSET, matching GFX12.

Fixes: 42c6c48214b7 ("drm/amdkfd: CRIU checkpoint and restore queue mqds")
Fixes: 9296da8c4090 ("drm/amdkfd: Checkpoint and restore queues on GFX11")
Cc: stable@vger.kernel.org
Signed-off-by: James Smith <james.smith2@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v10.c | 4 +++-
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c | 4 +++-
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c  | 4 +++-
 3 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v10.c b/drivers/gpu=
/drm/amd/amdkfd/kfd_mqd_manager_v10.c
index 6c9bafa3962e..cff0f93aabf1 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v10.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v10.c
@@ -312,7 +312,9 @@ static void restore_mqd(struct mqd_manager *mm, void **=
mqd,
        if (gart_addr)
                *gart_addr =3D addr;

-       m->cp_hqd_pq_doorbell_control =3D
+       m->cp_hqd_pq_doorbell_control &=3D
+               ~CP_HQD_PQ_DOORBELL_CONTROL__DOORBELL_OFFSET_MASK;
+       m->cp_hqd_pq_doorbell_control |=3D
                qp->doorbell_off <<
                        CP_HQD_PQ_DOORBELL_CONTROL__DOORBELL_OFFSET__SHIFT;
        pr_debug("cp_hqd_pq_doorbell_control 0x%x\n",
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c b/drivers/gpu=
/drm/amd/amdkfd/kfd_mqd_manager_v11.c
index 5709949de2eb..33b9b1b8d22c 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c
@@ -347,7 +347,9 @@ static void restore_mqd(struct mqd_manager *mm, void **=
mqd,
        if (gart_addr)
                *gart_addr =3D addr;

-       m->cp_hqd_pq_doorbell_control =3D
+       m->cp_hqd_pq_doorbell_control &=3D
+               ~CP_HQD_PQ_DOORBELL_CONTROL__DOORBELL_OFFSET_MASK;
+       m->cp_hqd_pq_doorbell_control |=3D
                qp->doorbell_off << CP_HQD_PQ_DOORBELL_CONTROL__DOORBELL_OF=
FSET__SHIFT;
        pr_debug("cp_hqd_pq_doorbell_control 0x%x\n", m->cp_hqd_pq_doorbell=
_control);

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c b/drivers/gpu/=
drm/amd/amdkfd/kfd_mqd_manager_v9.c
index fca43017ee7e..592ae8adfab1 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c
@@ -473,7 +473,9 @@ static void restore_mqd(struct mqd_manager *mm, void **=
mqd,
        ctl_stack =3D (void *)((uintptr_t)*mqd + AMDGPU_GPU_PAGE_SIZE);
        memcpy(ctl_stack, ctl_stack_src, ctl_stack_size);

-       m->cp_hqd_pq_doorbell_control =3D
+       m->cp_hqd_pq_doorbell_control &=3D
+               ~CP_HQD_PQ_DOORBELL_CONTROL__DOORBELL_OFFSET_MASK;
+       m->cp_hqd_pq_doorbell_control |=3D
                qp->doorbell_off <<
                        CP_HQD_PQ_DOORBELL_CONTROL__DOORBELL_OFFSET__SHIFT;
        pr_debug("cp_hqd_pq_doorbell_control 0x%x\n",

base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
--
2.43.0
