Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364927;
	b=zynbb4rqsa9c0kh49tsUmBmW0a4H/tQDeEeKo77by+DDgPJijfPvhz9Z4rR8f7V0lNx0
	 3vUIe1cyL2XLCGJrxDlIvvlsOc42oygx0/PJ6Os+Wvbp7EoKAwmWXtTVQ3CT67eYJvsEJ
	 YYRR2p0fAq3NICELbm4BBPqEPK7ogOyJ+fQLY/y9JVnjXSx4OERfb0KvFVOwyuzTYsZR4
	 J8AYny62TOnJxgTQMVbXNSP+n8nWl0ThEOhgfQNOzxcVIqqWjEMBPdvrgzXCmostoaw5P
	 jXw8inXH16Uh5sdB1FnjzO2WBhW9zfWVNmsXXsHYUizGBO8EEhaoc5miHmjdXdCQdJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364927;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gLRW5bWXKvMhLFl9ezn7gcdNp3j6XsCY9Hspy3rDlmc=;
	b=QTmkE30UxpwR2VrznvKSh5P7M13wCM2iu2kHpA3Srpaso24J4zzQzB+l7K6RKiZ4aP8o
	 rwOIxne1sRqNSTpEQMx/XCZ9/zHOibLxxtJMIqmRVOW5t/s3oR9iTpHQOANFUyPbAaol/
	 KDqEqnI9ekHVThmdZNrQ1RhgaoOnt+mFVp8+MDS3rQeW9GDrK/ywUP+NL1PNehDZr6IuG
	 kBhci9f2ODtGtCHAvcg7DyCrzCGvLg8jDQ7l1THbuOJcbKS7EWeAFk7b+zVk+mPRSxkjv
	 Lb9qgFCFPwpwTaUpJRIbUukKTj0Nj17xW0SCdxwaRBgiLgPxI7jx4SyiJD5HUO3OMMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=At8u3cVt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32077606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 20:02:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=At8u3cVt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 396821F00936;
	Tue, 15 Dec 2026 20:02:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797364926;
	bh=gLRW5bWXKvMhLFl9ezn7gcdNp3j6XsCY9Hspy3rDlmc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=At8u3cVtCm4ysLv9X4hBov+Bj0K11dx4feG6gw7XJ8SbeByr4cPWbLYDEm9P1lsCq
	 mQXsHAIfyb47TXNMjCpCX95MAWFTLH9Zoy6b9ASiVOlHE/X2c5hGcpfQhbljlXBJEe
	 1oxH+w5SWxi3jdMvfsqWyK4FAg5V9kyDIR8AEien9MlfHiymS8lk7J/AmGYPagXIgR
	 Wg/w4Pn9aFE0u7cZOoAy5ZuNJLZG5GsiEQ8bBe7JyWZ6ux2TDBxaOcsx9X4tFF3eT0
	 9v/KCDr3xUlHRkkjoinf20+fXjp+l/8UUcY6xPkWjnM7ILIXKFm2ZyUbLIQqrYuxLg
	 HCr9E/gQbetBg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zhu Ling <zhuling0805@qq.com>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] can: netlink: fix static FD-NON-ISO mode validation
Date: Tue, 15 Dec 2026 15:02:05 -0500
Message-ID: <20261215200137.1680453-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121522-chunk-flavored-2037@gregkh>
References: <2026121522-chunk-flavored-2037@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Zhu Ling <zhuling0805@qq.com>

[ Upstream commit 36da93199869c9a04091f2000efa24d5fa18aff8 ]

Controllers with a static CAN_CTRLMODE_FD_NON_ISO mode (M_CAN v3.0.x and
v3.1.x, PEAK pcan_usb_fd with firmware < 2.x) do not require the
'fd-non-iso' option to be provided when CAN FD is not switched on by the
IFLA_CAN_CTRLMODE request.

Since commit 6742ca18cb41 ("can: netlink: add userland error messages")
ctrlstatic_missing is calculated before this exception is applied to
ctrlstatic, which is not evaluated afterwards. As a result every
IFLA_CAN_CTRLMODE request on such controllers that does not contain
'fd-non-iso on' is rejected with -EOPNOTSUPP and "missing required
FD-NON-ISO static control mode", e.g. 'fd off', 'loopback on' or
'one-shot on', regardless of the current CAN FD state.

Apply the exception to ctrlstatic_missing instead.

The exception must only relax the requirement to *provide* the static
FD-NON-ISO mode. It must not allow to *switch off* a static mode: before
the above mentioned commit a request like 'fd-non-iso off' passed the
check and removed the static CAN_CTRLMODE_FD_NON_ISO bit from
priv->ctrlmode. As can_get_static_ctrlmode() derives the static modes
from priv->ctrlmode, this information was lost permanently. Therefore
reject any request that explicitly switches off a static control mode
with a dedicated error message. With this check in place a static mode
can never be cleared by the 'priv->ctrlmode &= ~cm->mask' operation as
every static bit in cm->mask is also set in maskedflags.

The request is rejected independent of the resulting CAN FD state, as
accepting it while CAN FD is switched off would remove the static mode
from priv->ctrlmode as well.

Older kernels without the above mentioned commit do not need this fix.
They can lose the static FD-NON-ISO mode by an explicit 'fd-non-iso off'
too, but this only changes the reported control mode while the hardware
keeps using non-ISO CAN FD.

[Hartkopp: reject switching off static control modes instead of restoring
 them, extend the commit message (Sashiko review)]

Fixes: 6742ca18cb41 ("can: netlink: add userland error messages")
Cc: stable@vger.kernel.org
Signed-off-by: Zhu Ling <zhuling0805@qq.com>
Link: https://lore.kernel.org/all/tencent_3A964832542399A780E646D6A6246335C409@qq.com/
Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261115095746.709371-1-mkl%40pengutronix.de
Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
Link: https://patch.msgid.link/20261120-can-bcmlock-memcg-v7-8-f6b84f5257b1@hartkopp.net
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
[ sashal: Declared and initialized deactivated because the CAN XL changes that introduced it are absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/can/dev/netlink.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/net/can/dev/netlink.c b/drivers/net/can/dev/netlink.c
index e3ae700496d22..27158947a8e63 100644
--- a/drivers/net/can/dev/netlink.c
+++ b/drivers/net/can/dev/netlink.c
@@ -208,7 +208,7 @@ static int can_ctrlmode_changelink(struct net_device *dev,
 {
 	struct can_priv *priv = netdev_priv(dev);
 	struct can_ctrlmode *cm;
-	u32 ctrlstatic, maskedflags, notsupp, ctrlstatic_missing;
+	u32 ctrlstatic, maskedflags, deactivated, notsupp, ctrlstatic_missing;
 
 	if (!data[IFLA_CAN_CTRLMODE])
 		return 0;
@@ -220,6 +220,7 @@ static int can_ctrlmode_changelink(struct net_device *dev,
 	cm = nla_data(data[IFLA_CAN_CTRLMODE]);
 	ctrlstatic = can_get_static_ctrlmode(priv);
 	maskedflags = cm->flags & cm->mask;
+	deactivated = ~cm->flags & cm->mask;
 	notsupp = maskedflags & ~(priv->ctrlmode_supported | ctrlstatic);
 	ctrlstatic_missing = (maskedflags & ctrlstatic) ^ ctrlstatic;
 
@@ -230,9 +231,17 @@ static int can_ctrlmode_changelink(struct net_device *dev,
 		return -EOPNOTSUPP;
 	}
 
+	/* static control modes can not be switched off */
+	if (deactivated & ctrlstatic) {
+		NL_SET_ERR_MSG_FMT(extack,
+				   "static control mode %s can not be switched off",
+				   can_get_ctrlmode_str(deactivated & ctrlstatic));
+		return -EOPNOTSUPP;
+	}
+
 	/* do not check for static fd-non-iso if 'fd' is disabled */
 	if (!(maskedflags & CAN_CTRLMODE_FD))
-		ctrlstatic &= ~CAN_CTRLMODE_FD_NON_ISO;
+		ctrlstatic_missing &= ~CAN_CTRLMODE_FD_NON_ISO;
 
 	if (ctrlstatic_missing) {
 		NL_SET_ERR_MSG_FMT(extack,
-- 
2.53.0

