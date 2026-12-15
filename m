Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341576;
	b=a0nxmhFR191FYDhY3TKtf0x5OYS1p1G3F406TI7L1M2oitq9TSODjq+wZav3lDqnhb2l
	 +7WxQgfOWM9yw++bIgA5BLXTFtAi9FVW8puza4Bhb2ycmfvuRM8VGy2tM0K2Bf2ctAaTo
	 Kn8zTaMdRnilzumQUIxEx2+hC9XPIqn4g6sRXZ7lfYbsj0Jx4FdJ3ef89ARSPZDDRwyXf
	 AFY07iZaId3/xLw+JxUprloJBMu4+BOLd8pPGdhjq8Wx39Cht//o/Dbr34cRpqU5KegU1
	 p536iasQmwgkbitPrrDd3LhTMJSbz/xRIPfzJCo33ddvAh9X/PD42z+avBXVqpsUlXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341576;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JsoPV2SQ8lXxNA5yzsY48xrzHuqnUEgu8L2yFOrt/Eo=;
	b=RlDe5sAW/4xrx2j/LopkijvSCvFnPMg/X6HgDQ/hFqtNbEOup9zrR5KR816LUrO+5/Uz
	 DTuKYKO8U6y0sS2NHhv/ToJyeUykJryj2aoiKFk7GXC+xY4OMBUhr7ayQcm4jRDt+0JP+
	 KPvkLO2aCG5cfDF5Y/aKl17oZ5bwKe9zMQfMa9+9vPSiBR0Kif3wdmqodx89BGAicGSGZ
	 iXxoGMM3IP75xvXAEwcNqjGNxcKp08MQsTzwzbIQ40LXUHXGCkpmUIYUVnGPYOhsaXuvB
	 QfmL2UyNPkK9AExr6rqve1fwDSVHChLPeY8cN9UEkTGXBvrmrlTMtC4PzWfQ9VSkecg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FA9QBQrf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66DAF606A322
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:32:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FA9QBQrf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD5EF1F01567;
	Tue, 15 Dec 2026 13:32:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797341576;
	bh=JsoPV2SQ8lXxNA5yzsY48xrzHuqnUEgu8L2yFOrt/Eo=;
	h=Subject:To:Cc:From:Date;
	b=FA9QBQrfC7X1JxSuCAJZLn0oEIm8FX6qgSwoHYNS1QxeKCvO1kjSg4Z6VALYn14nv
	 cbU1uS9JB+gPySD2peIXroelcya1rDWBSuYIbzyn2pVRRzQ/3txSuqx9zmACSmTdKS
	 K392PUpffYLyP5huNmHxKXrkfoWKLYpGhzaCDcz0=
Subject: FAILED: patch "[PATCH] can: netlink: fix static FD-NON-ISO mode validation" failed to apply to 6.18-stable tree
To: zhuling0805@qq.com,mkl@pengutronix.de,socketcan@hartkopp.net
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:25:22 +0100
Message-ID: <2026121522-chunk-flavored-2037@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 36da93199869c9a04091f2000efa24d5fa18aff8
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121522-chunk-flavored-2037@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 36da93199869c9a04091f2000efa24d5fa18aff8 Mon Sep 17 00:00:00 2001
From: Zhu Ling <zhuling0805@qq.com>
Date: Fri, 20 Nov 2026 12:29:02 +0100
Subject: [PATCH] can: netlink: fix static FD-NON-ISO mode validation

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

diff --git a/drivers/net/can/dev/netlink.c b/drivers/net/can/dev/netlink.c
index 081dfddda000..521e2496e2cc 100644
--- a/drivers/net/can/dev/netlink.c
+++ b/drivers/net/can/dev/netlink.c
@@ -330,9 +330,17 @@ static int can_ctrlmode_changelink(struct net_device *dev,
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

