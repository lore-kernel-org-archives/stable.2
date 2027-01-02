Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798874942;
	b=ji+JqO31h0goKXZ4jsM4EHl7mAUaSDo2YloOq5ex7kYk3eGhl7IpbduFWbWcaMFiGp4S
	 z8EQoe0MNZOcTaDbuQp7JCfNjXVPB8Av13Uuf3sDlMjYHKrjE5khLeIkXw5xjOUAY1fN6
	 TeeWEP6tujz2wSedEuXhmiixGjA1sp+5gh4BLiidrCQ1mDi3rOYqR8FJ/qJ18pT1YP2bE
	 h3XSmhQlvXOeHIfb3tMj6iWzYsKSUtz18E8/MDrQV9P1M2Of/H17JkW/lj97dQCLC7H7h
	 DRBMdFCnyas2rN+TTqHgAmhNkC2ERvKFHZDRJ+aF6RjMhLRk3ChCCb5KgN79Rsn1i5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798874942;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=QCCRzbtWo4j3iRf1UtlfkypbgvJQnDFRgx/OEhfNvu8=;
	b=NigO09dTr1cFJtbzvshWpaQuxmWAa4UmlVgf/wE8VKcYE6aCmax59kZwFAZ+CRdwAWFQ
	 ONEKpds7nCUwsXYIkqsrRVzDrPpqw/aRin8FCEDFUlbQb4M/Qkpi39QaIwLbhFznYcMAX
	 E6jHHiBw+E/wfHXX2Ge0AvvXleZTqy5IOtRpuRBrUcPpTHRIOLr6D+84vP7G8VmJY+vFI
	 xBhWRjpZLhkmvV7kmldlrbn0rqfU/uRD0QB4QCI99RH4M2lRlJzIYfehzwChe0ot6g6Ls
	 Lb0MPNOhjcrlTnApmSRohSBOyp6DdTsqrb6PM6hDYuTZyqmUKS81s+Se7Tj7f5BpmOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arescorporation.com;
	spf=pass smtp.mailfrom=arescorporation.com;
	dkim=pass header.d=arescorporation.com header.i=@arescorporation.com header.a=rsa-sha256 header.s=selector1 header.b=caYvx5sJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.62
Received: from USG02-BN3-obe.outbound.protection.office365.us (mail-bn3usg02on0062.outbound.protection.office365.us [23.103.208.62])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D68606A31F;
	Sat,  2 Jan 2027 07:29:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41D68606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arescorporation.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arescorporation.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arescorporation.com header.i=@arescorporation.com header.a=rsa-sha256 header.s=selector1 header.b=caYvx5sJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=rddZdMCIsq70e9LXKl/zs036e29f9tiUM239IIqMGy1XM0pjv8PAPJ+zV7ZL6g2bJmdA6+5uHgUEDY1M3tQ3X+A7FjKRg1BhqYFSwxDmKRnWmTsv5Ft4OH4RtiXPJcEAIf7VZ/nG6ojkdV9zzMxytYnYa5EUagyfgQA3+7UB8zLVfnaJ+0uUqh1nTtsNY818CyAFLRo7HeZZfY2fyJYIL8dLoBcmFwcZRBXsOSoB1yNPQdTeYzgqEda7Ff4ZASYX+gsz7ASQhiO9fqRTmjaFrNVHVqitAJaeXleVmKVlgQVo1AoWr8lKvh8w9zmbnChW0PO/uPSE/y0Y5tlyDloT2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QCCRzbtWo4j3iRf1UtlfkypbgvJQnDFRgx/OEhfNvu8=;
 b=kPN/l1ngs/3LCwhvksfxuzH33bVV6AGlia+1YCI4cuaIv5YDBScycuDA76UUwN6z+h4N7fGErVBLUQybw2/GrvSyrEGiuz0nq6DGY0dMIKQZ2bjCcP2KqKc1lUuraZ+a75zCaJVjDuKyywoUZmJrguTik2QDb6MNp/9RPToe+2nc1o1bWbYtHdJu/vG1XJa/gI481FaXlINopBlzxdwfOykp18wznF3oHfpFvTI36/zM3VW4+AY9CuMQ3chUgZL0ge5XmwULhas+abIoelUG4C1/lgvqaLECnGwtAlZNXMdR4sqkcqYnI99dv5VVLLcFXhknT23apOOgqBKDWWQYvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arescorporation.com; dmarc=pass action=none
 header.from=arescorporation.com; dkim=pass header.d=arescorporation.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arescorporation.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QCCRzbtWo4j3iRf1UtlfkypbgvJQnDFRgx/OEhfNvu8=;
 b=caYvx5sJtS6+Rk0o2cw1bqDtviGCHLugKM3t6Jic+GScq3t/pExA01dTQYK6ITloMGeJT1T0qxeaQmrNk6OdvEC80o2lSPp/+4AEWZ9ABUzuu6jbX8P+t+9dCB7IB1VqSsVF7fzot4BOAet4j9sQtLS9HNkyZbsgw4JPcD42afkGvSwTQCFfR76z1kdwazBuicCxCoqeaVitZFJbyVRWwf3UDMDhqdOxZsPQHL4uMqdRTHEZS80iEejVTCakxsJqPHJDSEQeCfozefzhL7e9oiIHkHfsIrSYS9XnprahdmvAoSodwK1V3GEtR4z9oCwMJW+GXg29llFZu3g/kzIZdA==
Received: from PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:18f::12)
 by BNAP110MB1983.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:1a1::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Sat, 2 Jan 2027
 07:28:50 +0000
Received: from PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
 ([fe80::b13:b5ad:6cef:718f]) by PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
 ([fe80::b13:b5ad:6cef:718f%4]) with mapi id 15.21.0709.020; Sat, 2 Jan 2027
 07:28:50 +0000
From: Daniel Owens <dowens@arescorporation.com>
To: "stable@vger.kernel.org" <stable@vger.kernel.org>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "davem@davemloft.net"
	<davem@davemloft.net>, "edumazet@google.com" <edumazet@google.com>,
	"kuba@kernel.org" <kuba@kernel.org>
Subject: [PATCH 6.1-6.18] caif: fix stack buffer overflow in
 cfctrl_link_setup()
Thread-Topic: [PATCH 6.1-6.18] caif: fix stack buffer overflow in
 cfctrl_link_setup()
Thread-Index: Ad2ailzXRF7/gPNsQt28ibd0EmJzCQ==
Date: Sat, 2 Jan 2027 07:28:50 +0000
Message-ID:
 <PH1P110MB1363BC312A6C12075DF219C6DA2DA@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=arescorporation.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH1P110MB1363:EE_|BNAP110MB1983:EE_
x-ms-office365-filtering-correlation-id: 198bd2f7-d262-45c0-232d-08df68a20bd4
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|366016|41320700013|261223233116899003|18002099003|38070700021|10067099003|261102123227099003|261021121427099003|261022105027099003|261028144727099003|261026140227099003|56012099006|3023799007;
x-microsoft-antispam-message-info:
 wCmdzPX+CLlqZ4OK4PbWmvNnnyNA72dP0apu6XiZwW7FRVDFtc/EH4/isQBzhMlh38uPZH5hXo5l7FJmhylK+wPNUldXRdGZLHvmxwNCNG7QJTJw+t7ltrMU1UsnvbQyPmkEeiFIy81zvGglfFkOYRkn5KDG8MvktC+Zq/Ov9sX1YBig0TClTxPKJ0aCTtjY+u+WSSN6kSn9T3OKeOACw02uu4T98nVCYn4xnqZ6Y+UE/Sg9hJD3pFiitcs0OffhnxPxwceyW5D4MkVR1TYHvV2e4t8MvQDsCudiH+Rm2FtHi284Qqralw+JdVcEmBTNkW2pizf6/MQ0NQ88jargNytwmU1jk20fCf93WbG4bpUYQwB4umIhpfbzr6Ya/cdZOoNnthAO6UNPL4j3W7tptlTWgRhTTYhMwkJNnYiZ2FZsFDmbPabl3ngk6ZZqjx1dkkjv37u66zGhF4KzY5GKNE4oyzgkrJppxKY3x7NUHNe8ba+gL2ovuSYWKdKIKuN1GHzEG1g0bhRh+Ioy2w/rBoiRf2c1IICKDBDiJS7irC3M4zuezICf6XD1lXfDpJVf3tFYhcNL93u1W4cQmoDgoPT2bID1Bm5VyhzAcf4PTkJT/W4+GusIiIcdnGtHCHz0i0laBiogJZQ4+h7LMhf6AOKeHeE2AASGnuOUEG+iU2BQp7AcgZBDOPFnyMyvKDafzimQRjObas0uKD3eyIfpHxhyavN9LhkoRhJMgA4li7g=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(41320700013)(261223233116899003)(18002099003)(38070700021)(10067099003)(261102123227099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026140227099003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?811SfJMsJgqPWuyBm6t0dwZmezvbPjrLkAyzmPhIYZ0tCgBnWYq6IZWHqyvU?=
 =?us-ascii?Q?QJ1DbSmcVwZbxhQ42v3puqMsLyTQ7vc/rANzqvuwHLZoLxKyESbrM8RjrKzd?=
 =?us-ascii?Q?KyByRo7jJ0l4txK/GjdqdhuZ+3RNKKtSnPhP8pI93s8Dv9QjOjjhCb3/7SHy?=
 =?us-ascii?Q?Sdi5GsJJOEUxMA+QxfhW/+UUdGtBISyrqJhnx3El6UDf1DX1mOl+LwoXyd4I?=
 =?us-ascii?Q?m2asnFLpsSgaz1/jrcvYR3YXHPo+5+J63C0z+zIdX6HfKc6g5ofdID90xlVs?=
 =?us-ascii?Q?LfjbP3n5MJv1EajBOeyc3AavjSr7F/TqhZSAjLbof/jFUr0NJV51ffSRzHWx?=
 =?us-ascii?Q?aRsLHst/oGwDi8fVmFU6LoC1Kknf1SSEIoDMdCrN8Sl5znJIr+cQL+ysrXgk?=
 =?us-ascii?Q?0gb1hn5sowuKJ5+xaL3aWbfgOZhs0aL97k/088oXm36MoCTzzxIp2NntdyWP?=
 =?us-ascii?Q?873QfHH8nY0ywhI25fscEDZC0yP426RFN+Aedg7OTmo7gT3QCnUma0VHdMrW?=
 =?us-ascii?Q?VP7jNjtwpdbu23xCEknJcsrmI4rTGL3z9NrPiSwyTwFIfMZrLGnLOMPCSkpb?=
 =?us-ascii?Q?+uNLOViIBJexcxCBi4oK7tZiNk8bXfW/dAscU2qeVpElNE/oUQC3Mak41EyS?=
 =?us-ascii?Q?dAPLht+zHAuRpW8chaN7R+ce3bhGdnQ9jYGFPOPyyPVwtM0fpn9lbTepGW2D?=
 =?us-ascii?Q?4ETkEurhCm6yyEI6dfoo7DgsrLrh+PvRNkCyuTwDBKX/nJ5MV38ei7tQ0vIM?=
 =?us-ascii?Q?jJVl05MVS5zltfoOMx0tktCE1uDwLy8I3A68ihipGLQTplLMmh+B8nhffepB?=
 =?us-ascii?Q?XDFL7wXYcEomoUQjgKXw4+8KwhOHAX/X+YE9OynSBPJXraO6SsfLuBLge7kP?=
 =?us-ascii?Q?LP+/jq24VNB8+Z9P61zBstZUIwqvpRn9zLpdbC68dMkc3mdizrvN+rdtUe4o?=
 =?us-ascii?Q?slDEkMmslaqkf0Ts3KGm7P6fc3LCzwrFOoKxYZojj7k4zlXoJOnQPEQsEBzx?=
 =?us-ascii?Q?TUEKeSVFK9SG37eBTnFcG5zbD0XT6aopz/Zu5kI7dcPER/FoelHGlPdJ6koH?=
 =?us-ascii?Q?3YyCWEe6cwu2eEZduxAvAjpxopvAf6TLbRMOJLtGDEcyQBqSEKW8j9rAMmMc?=
 =?us-ascii?Q?0QfqJy6PyfznxKQLMaTrM2+i9/pBhGHV3dumVSMYgEdgsm1c4FavDZKpLyoR?=
 =?us-ascii?Q?UyLomJ73LCAwJJeMgap4I7Ro3DclTk0I6H8rLAgK6WZO+xt76xKlTPhqkWxN?=
 =?us-ascii?Q?1X95PJJcy5CXabD/YgM3b/oOcAWPjpyMLOjRfFKzyMTEIdd22v6D265W3OiH?=
 =?us-ascii?Q?xnoQ21Tr9K1lnrDo5EieMBrpckafDvReQ2yzI1IGK5C513yVNGGpgsORQke0?=
 =?us-ascii?Q?0zjvWXW3PKfGm6QrlsojiWV9XaSdwwlYP/GF/AlTxGom6bYCrfKz7HTKWeh+?=
 =?us-ascii?Q?5OUXkZSW9MFXW36PxuuUm3+JNu6Tuhtowwua61Ha4cGn/SrqaewcyQqAah+D?=
 =?us-ascii?Q?a9w0WlTZirYd8LezMEGmN6jKEhGiHEF4BPkTH4W1ZAcTUGmRvNbZeol9Biwi?=
 =?us-ascii?Q?ndY122EYnj8buyBEVEmDLz9TsO7dAD0LC+k/uOP+3M20f+LGySoA0n03R2tn?=
 =?us-ascii?Q?2wt9JSxIiMm5F8UZhTTrpP9tP4hytEviSggrIpFxp8lAjOmo1Gc40B7s5xyV?=
 =?us-ascii?Q?madvtw=3D=3D?=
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
X-OriginatorOrg: arescorporation.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 198bd2f7-d262-45c0-232d-08df68a20bd4
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Jan 2027 07:28:50.1926
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb73d9b-8318-4520-b9be-149aab393ed5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BNAP110MB1983

Subject: [PATCH 6.1-6.18] caif: fix stack buffer overflow in cfctrl_link_se=
tup()

cfctrl_link_setup() copies the remote modem's variable-length RFM
volume string into the 20-byte linkparam.u.rfm.volume stack field
with a loop that stops only on a NUL byte or packet exhaustion, with
no comparison against the destination's own size anywhere in the
loop.  A malicious or malfunctioning modem can send a LINK_SETUP
request of service type CFCTRL_SRV_RFM with a long, unterminated
volume field, making the loop write past the end of linkparam and
into the rest of cfctrl_link_setup()'s own stack frame.

The adjacent CFCTRL_SRV_UTIL case copies its own analogous name[16]
field with an explicit bound against UTILITY_NAME_LENGTH and a
caif_assert() tying that bound to the field's real size, so the
missing bound in the RFM case is a specific gap in that branch, not
a general limitation of how this function copies variable-length
fields.

Bound the RFM copy the same way.  Precompute cp_end as a pointer to
the last writable byte of volume and add 'cp < cp_end' to the loop
condition, so at most 19 bytes are stored and the existing
unconditional '*cp =3D \0' terminator always lands inside the array.
This leaves the behaviour for any volume of up to 19 characters
unchanged, and bounds what an oversized, unterminated field from the
peer can write at the field's own real capacity.

Fixes: b482cd2053e3 ("net-caif: add CAIF core protocol stack")
Cc: stable@vger.kernel.org # 6.1+
Signed-off-by: Daniel Owens <dowens@arescorporation.com>
---
diff --git a/net/caif/cfctrl.c b/net/caif/cfctrl.c
--- a/net/caif/cfctrl.c
+++ b/net/caif/cfctrl.c
@@ -360,6 +360,7 @@
 	u8 prio;
 	u8 tmp;
 	u8 *cp;
+	u8 *cp_end;
 	int i;
 	struct cfctrl_link_param linkparam;
 	struct cfctrl_request_info rsp, *req;
@@ -414,8 +415,12 @@
 		 */
 		linkparam.u.rfm.connid =3D cfpkt_extr_head_u32(pkt);
 		cp =3D (u8 *) linkparam.u.rfm.volume;
+		/* Bound the copy by the size of the destination buffer,
+		 * reserving the last byte for the zero termination below.
+		 */
+		cp_end =3D cp + sizeof(linkparam.u.rfm.volume) - 1;
 		for (tmp =3D cfpkt_extr_head_u8(pkt);
-		     cfpkt_more(pkt) && tmp !=3D '\0';
+		     cp < cp_end && cfpkt_more(pkt) && tmp !=3D '\0';
 		     tmp =3D cfpkt_extr_head_u8(pkt))
 			*cp++ =3D tmp;
 		*cp =3D '\0';
