Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.209.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798873689;
	b=SD64MPCecPJcEffNTBtJ2nJRtkaatf8OiFYk+2e6BRYcwDz4U1dhD8oc6ab7QW0Gz1fB
	 ARHXEa2qlF+isRCDJDPzW4OzebNpb200JSO54OXM8drBstwCb9PpIOvtCJ92Dh5xF38qi
	 v1Y2OxHDHuuH7S1H7S/q/2edx14sYckdeYVp5iWurTBNsZzULX3adWtIOerQBLRPjtepN
	 G12hxOb/+YhZKXIcaMo9NTn6yEQ8fH1I2+zmK8EmpicbZJg+YbKPA8EXilG6wPZ+wy7oM
	 xLoOH1hV2mYoOiZEcxZR5N45U/5px5Rm5RvCfphXdVDfkziM0b5lfErbMtjldVbLXpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798873689;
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
	bh=Z81cIXTNNkKVCp3xyCNzOEqlCqJWDZxrur9tD5c7dig=;
	b=uA/3W4gn9q8JW6f/9sYW/LBev/5+a+ybGPXGXHf2bxCi7n6Hbd3WCNNffyafSQC98wIM
	 Bz+Pyd1woGuqdAO7+Q95Ys+kOny5EwkE+n9752yeoHNvvyjnUGH2R0be+7PSYWYoUBtnf
	 oU1YATjlXHIkVzux9SFEfgH3fDcwCvGcmjroqLLcPtb1WiblxpIbspjQJLdww0PHesAOn
	 21xLdzTfcZSVi2Jj7zrhARhb9v3BQxGOUGs1wTr1ssQW9Ep76MYtMxJ24B7eFa4spq5VF
	 LEgkoAyO9BNUm4tiFS8x13U97wZu+46YgZbvXHmbd7wWHdgEIc9yo4/ztGpOvaqqzmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arescorporation.com;
	spf=pass smtp.mailfrom=arescorporation.com;
	dkim=pass header.d=arescorporation.com header.i=@arescorporation.com header.a=rsa-sha256 header.s=selector1 header.b=Xr2nNvLc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.209.59
Received: from USG02-CY1-obe.outbound.protection.office365.us (mail-cy1usg02on0059.outbound.protection.office365.us [23.103.209.59])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A2AD606A31F;
	Sat,  2 Jan 2027 07:08:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A2AD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arescorporation.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arescorporation.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arescorporation.com header.i=@arescorporation.com header.a=rsa-sha256 header.s=selector1 header.b=Xr2nNvLc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=oj34cRJXQiKmT5T7meiFE7yuMZU5bfOpZ91Os5kybAmt9JPw6t2nChc/IoSNhJvSWlcGgexVZWhBpLqnOOkhQ7kbnbPqYGBrOGGxuAOIOcWdq42c17NrXCs3i+4FMi3hHXYnn0bHOr4AjkNt3nj5S0khtnZdscyAv9b649fhX7ajIr2YYCBFY09oCkTvxcPrc8rrcbTQBXZHxcGYS5TEpu4Da1RmrcBN4qguQ7UjjNyc+DeGE+adBLPbsNiTPV6Lh7UqiIMoQAtg/9KdF/d6c3tyjXW3FRIIBtbuv6sJntwHRGLhPCOsSoiIIMVz85TQ3UiXfT49hBrgv1Mr4jaeLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z81cIXTNNkKVCp3xyCNzOEqlCqJWDZxrur9tD5c7dig=;
 b=FwF08ujOMeU/ITMWOhu/y8Sw1dHx6hB7nTm+9IeUlTSwuAmVx7+uxuJ/hLPwP1UX2teiUh7+oGb9FDvei4/RL+QeIiTgQKxNUoA2O+I61fYXdD21y9UL5cJoJOj1vCcvUiw5e398cEI82dppjOLGKlwVTDDnQ/Lm2VnrqKpPYVIB8vriKVTvjsxV+DiITWiC+vhlDxgADfMXoXWHZnywTIZWL8QxaNgG73qFqPAPIZ+7C+fGDf1tEYaScPeiXnoq4XbVhN5Kl/PoPgZc6tlEEu3TWaQj9FqCOmLAwTZs2Ibk9QLB0N4pR2Qt/YnnjNoaDzupqOf2BWj1++7oF8V9YQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arescorporation.com; dmarc=pass action=none
 header.from=arescorporation.com; dkim=pass header.d=arescorporation.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arescorporation.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z81cIXTNNkKVCp3xyCNzOEqlCqJWDZxrur9tD5c7dig=;
 b=Xr2nNvLcX3kXvKu9pxSH+J0fAoD7EnQkBhsbSV3I1l9E+SN7rSuAaAsDpvZQjsnZReeJgpMb7LEJxcEzItXIFnoELHuxRjpstf2LV1sQ3DDSYWjTL24CrN4yj56j18hBo5q6qsSou5vhU5ETvMF9dtHlUIstboUwA8BSJ2XOuj4r0W6YdxfxwWkFvE0nHQD6NGaDqsuRxAWDT7CnPEMLDI1jy667aLlrd9VrccWgVUwJKtX7AkWBpGRSg2EEU81BDLBxAjglSqFGsrFZYL9e/Wlhfo4qV4JCFqjcUf1t6Ox5CkfGtIUqIBlK1KuW1clBBH8gZZJVG1FRWO++cSBroA==
Received: from PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:18f::12)
 by BN4P110MB2924.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:1ed::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Sat, 2 Jan 2027
 07:07:54 +0000
Received: from PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
 ([fe80::b13:b5ad:6cef:718f]) by PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
 ([fe80::b13:b5ad:6cef:718f%4]) with mapi id 15.21.0709.020; Sat, 2 Jan 2027
 07:07:54 +0000
From: Daniel Owens <dowens@arescorporation.com>
To: "stable@vger.kernel.org" <stable@vger.kernel.org>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "davem@davemloft.net"
	<davem@davemloft.net>, "edumazet@google.com" <edumazet@google.com>,
	"kuba@kernel.org" <kuba@kernel.org>
Subject: [PATCH 6.1-6.18] caif_virtio: unregister netdev before tearing down
 virtqueues in cfv_remove()
Thread-Topic: [PATCH 6.1-6.18] caif_virtio: unregister netdev before tearing
 down virtqueues in cfv_remove()
Thread-Index: Ad2ahpHaQZNS1AH2RWey5Oqn3h3bpQ==
Date: Sat, 2 Jan 2027 07:07:54 +0000
Message-ID:
 <PH1P110MB13639FF8D4362E921FA4032BDA2DA@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=arescorporation.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH1P110MB1363:EE_|BN4P110MB2924:EE_
x-ms-office365-filtering-correlation-id: f7c39ccf-f817-4a7c-cc34-08df689f1f80
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|366016|41320700013|261223233116899003|18002099003|38070700021|10067099003|261009223027099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|6133799003|5023799004|56012099006;
x-microsoft-antispam-message-info:
 iMYuuMV2JpAzMY0jO1J+mchTjx3884oTIZBh32+Ih6RvIg85XtNLT2o4I8KSC22uHTtHt1QitfUTeCilh4iwlpPyn+lq3nu9CZmG0yr7/hX3AumVuXuuhMHQ+aszoCYnpNeDfnhgFTQ8DQUZq92uj2DHYjg7MS0UDrSg2S0aoZ9WPSqylzu8TQt9/Zqqhf+D2IxIJPJarAGvchp7RQoxVjudVgD6yP9fIJX+opXqlJtOOjAGTBXpKMOt/63Al6cHiwP8kEq/K+UtgQIlezmOVhW3872bTeQ65wfJuD7NQQzfmV1Bo3z3JJmJ9YqqDLoDkjEPCRlgkrKdGbf7zZ579QkxuJLxFpK08A8qpArmNr34QdT+kZkmV2A1nHM/TDl4rpK5mPstY+Ts1N6tWGweveW+epvais0Q917S5bLE3529yJwL9sSP/9RGPBeB61uuuxeI4o7Y0JjP9CUZAs449D3q3yGEwY8blno7dM5vNiYju0oNjBp3w9IPWzLiUDi8e3PyfbUiqyyH4MNFe5fQqytKY1gddNcRO7VQvjyb8EMVEnj33QaZWBBwQH+8PAK4ELyMg7/05KOjNNdWM8w/MYvtOKHJ38UxV8LH8nmRpiJDD8HVjRBVCmjCC7JllW/7nRQVu35eQy/YTZ4l3G6wvV2wmmy7BwfaqW5fW3Hg4vS+T8FltNcGApwZJSLofG3YLv0LFA3K9R0wwqqInvIgR9XD+w6Qi55/RYTBoZTVl+Q=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(41320700013)(261223233116899003)(18002099003)(38070700021)(10067099003)(261009223027099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(6133799003)(5023799004)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?z7nzdesj6QA0UKRLomwNTuIdUyGcLQde7ObEQM6JZYIWjCd4CKzU7fOB5zVk?=
 =?us-ascii?Q?7BY/PRD3lLb9i63RINZqfJhUThQN8NkyFj33nHI3nv37LnbOuHTAHL2Qchmz?=
 =?us-ascii?Q?pDfPR9QrJHH7PpTz8QGXIxgo8zubexaC5e76Stmp+yYz7hDLRsBkR9qC2Aqh?=
 =?us-ascii?Q?bbCESEwzVDCBxW3QavZKAQY7YDAqQVo+jVyHdr2QSADsizEjI9BaP++toS05?=
 =?us-ascii?Q?2wtv8Inj0CcqeKEZF6gRDSyyh7E+IndtSF0RxmRP/kX3hlMPCvigJHln7RuY?=
 =?us-ascii?Q?2fM7XA6QPwEhQ6TVDREqCT5kMsxmtIZsDTOkIxmNrbZAdLqng4DUnqDKX3Q9?=
 =?us-ascii?Q?0maNAOw+L5lJR4s8iqfm17Vhsg43Y7si18PdnoF5wRJjj68+xfEuc+9B6nV2?=
 =?us-ascii?Q?zq1clu3L5cnj8lvcGGm59umAauqvZNd6CxqV4jgvOV9vj/moF6W7pz81xpfP?=
 =?us-ascii?Q?IlnSYs4wJbgoc9esMpwn/TwqxI7ZuyVF+HKGd9ZIfWdOxUmJVXSubbAnIw24?=
 =?us-ascii?Q?CzfDgs2kqU1YUeJrme61ERFoGZsqbazGX+K4azdK8NFQdrLE1S/xSp1KCUWT?=
 =?us-ascii?Q?iJkoZ4pKACWNc1g+iRf1IoA3ZEbbSAjxRnW95vZtCGl8HrTI0051Z67E+xky?=
 =?us-ascii?Q?N49WeOepB+StMmC9bsa1LOUi3zYU1JwUuuaqjgcTyG0w2a4GUX/N0kuWqwqz?=
 =?us-ascii?Q?dFv+8j5557O3v0VusNBKPTrQrQbzVF9hPUFGSCXQJLiV8qgSQm6Jcd2ZKgb+?=
 =?us-ascii?Q?pMdEHmo2jQ+9ip2HFUdkh6WkLOdHKcHAu2Bte7qIA3g96MSnKcKvMv7Sl83x?=
 =?us-ascii?Q?7D60HRds/aMV7hw5PUek5aZSbB+covl4yAdrzUmbgkIru/zJ74TvMRQkLJcH?=
 =?us-ascii?Q?E3p+cAbcAoV2Dw35pDqBsBOArqqmzaLi6CBr/ND7wKl9g2GDZ2f9q4q/UX5a?=
 =?us-ascii?Q?1myJPo2QcwxEUfipA652QMdjWvn5lnkHUUjLIswonbXzpcDDgh5PyyfgPeaY?=
 =?us-ascii?Q?5NnPuXMUrEucJ1au2Oad6Q+GLv4FvUF073vPz8V5Pop9iQ8+xbUp7HAG2C0I?=
 =?us-ascii?Q?q0QHEEoOcGRBYGqvvNTM8MFjpGnekfHf1BsGDd3ZfgzsY6FiIRtMELtEMNEg?=
 =?us-ascii?Q?A2Q151eHC8nLRzslFWXMDBwEa6jxU0skiOJhQxPB7+D/RLtJ97dCejyBWzEG?=
 =?us-ascii?Q?W0uKek2MurDhsgspD/2QJJ2mT+elGP9kHN/8lqMqNRpaYbSqlJFKIU4yHHVm?=
 =?us-ascii?Q?mRiWSdotnW6YgF2CppipJWCvntxf7pf11GXRW0BT+k9gQywnc7QVcbqxNEIW?=
 =?us-ascii?Q?4jWmF8mpln8lPw9cTO/UPjkbkFO57Si1vy/MKX46MPqVu3IylK/MkQIrYsWm?=
 =?us-ascii?Q?lxTKx0JQJmpzOYBotYF4At/v6odQHInonoMkG9A47sri9JOTkeRugBA/1aLs?=
 =?us-ascii?Q?Xx+HtxYBsGMwB3J0kyUYqrPNez3CpZ4e9Not7RPr2sNZyg+tTeoJZc8ODGSS?=
 =?us-ascii?Q?kpX4nLiUESrviUriArqKu3daoLxfN036KUsmKRsA8xmXPtprNEf+sIAXdhso?=
 =?us-ascii?Q?kJiRWJ4hi9GJlCP4LTFt1aJetPdB8JQnesThhMowfh4V+Ts2Y4tcvfWUIwqS?=
 =?us-ascii?Q?3G+HEfq5Pp2dHHfhcy0kx534ZZjtl3KP9gpc+7Wkq7fsEMkagoO+AqKaE9U3?=
 =?us-ascii?Q?Hr5twA=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: f7c39ccf-f817-4a7c-cc34-08df689f1f80
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Jan 2027 07:07:54.7092
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb73d9b-8318-4520-b9be-149aab393ed5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN4P110MB2924

cfv_remove() calls virtio_reset_device() and then deletes the host
vring and the transmit virtqueue (del_vrhs()/del_vqs()) before it
calls unregister_netdev(), so the netdev stays registered, and
reachable from the network stack, while the rings backing its
receive path are already gone.  A packet already queued against the
virtqueue when the device is removed can be dispatched into a
receive path whose backing vringh or virtqueue state has already
been released.

cfv is the netdev's private area (alloc_netdev()), and
cfv_netdev_setup() sets netdev->needs_free_netdev =3D true, so simply
moving unregister_netdev() earlier would free cfv -- and the
tx_release_tasklet, napi and stats it embeds -- out from under a
transmit virtqueue whose cfv_release_cb() callback is still
installed and can still be invoked.

Move unregister_netdev() ahead of virtio_reset_device(),
del_vrhs()/del_vqs() and vringh_kiov_cleanup(), so the netdev leaves
the network stack, and can no longer dispatch a received packet,
before the rings feeding it are released.  Drop
netdev->needs_free_netdev and call free_netdev(cfv->ndev) explicitly
as the last statement of cfv_remove(), exactly as virtnet_remove()
does, so cfv stays valid for the whole of the teardown it is no
longer implicitly freed by.  Also move tasklet_kill() to immediately
after virtio_reset_device(), the first point at which
cfv_release_cb() can no longer requeue it, so the tasklet cannot run
after the virtqueues and the netdev itself are gone.

Fixes: 0d2e1a2926b1 ("caif_virtio: Introduce caif over virtio")
Cc: stable@vger.kernel.org # 6.1+
Signed-off-by: Daniel Owens <dowens@arescorporation.com>
---
diff --git a/drivers/net/caif/caif_virtio.c b/drivers/net/caif/caif_virtio.=
c
--- a/drivers/net/caif/caif_virtio.c
+++ b/drivers/net/caif/caif_virtio.c
@@ -617,7 +617,6 @@
 	netdev->tx_queue_len =3D 100;
 	netdev->flags =3D IFF_POINTOPOINT | IFF_NOARP;
 	netdev->mtu =3D CFV_DEF_MTU_SIZE;
-	netdev->needs_free_netdev =3D true;
 }
=20
 /* Create debugfs counters for the device */
@@ -759,15 +758,26 @@
 	dev_close(cfv->ndev);
 	rtnl_unlock();
=20
+	debugfs_remove_recursive(cfv->debugfs);
+
+	/* Take the netdev out of the network stack before releasing the rings
+	 * its receive path feeds from. cfv is the netdev private area, so the
+	 * netdev must outlive the teardown below and is freed explicitly.
+	 */
+	unregister_netdev(cfv->ndev);
+
+	/* Once the device is reset neither cfv_recv() nor cfv_release_cb() can
+	 * be invoked any more, so the tasklet cannot be requeued behind our
+	 * back and the rings are safe to release.
+	 */
+	virtio_reset_device(vdev);
 	tasklet_kill(&cfv->tx_release_tasklet);
-	debugfs_remove_recursive(cfv->debugfs);
=20
 	vringh_kiov_cleanup(&cfv->ctx.riov);
-	virtio_reset_device(vdev);
 	vdev->vringh_config->del_vrhs(cfv->vdev);
 	cfv->vr_rx =3D NULL;
 	vdev->config->del_vqs(cfv->vdev);
-	unregister_netdev(cfv->ndev);
+	free_netdev(cfv->ndev);
 }
=20
 static struct virtio_device_id id_table[] =3D {
