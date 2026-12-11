Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797013946;
	b=X01WCnAWO4kioEySpdd8l5k4lKWf+g28+A5C7FuP0fRMqe+HH5XGHE5K3XHmZdH/iiJP
	 2iRBeqihP4waJWkAJQd8+Pwu8I3x/vAR5cYeo8T7/jFu7CP8cbkUMNxWgjncLZ5IeXYYp
	 V6KnOZaEvBpj9fdUYubJnMYqkC3/7rZhrFvRGKWR7Vf2LFL0PQNfW5nMgSVqTpi78TTYB
	 lAihjNN5np9Ar7RHJVqAfK91JS2/IOlOAIz0iWJFSw0PmppTmm0Hnw5Cub81/bs5GqIDD
	 /0chUJe1/IHLkfk9cDivHLtWP0FxW00ZuSh1Wyi/To+XaB+O50u8/6Qyeut3XdSqs/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013946;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S8QZuO3eYvirCWTvqvqoVQ7Jbnu3A03QRifIqCx5b+I=;
	b=Qgd3CJW1F5DfPxwxqsoG4uLCN/SgOSl0PNelNrcX/cUFeCdHnlyI5whed81wKN8bcUc3
	 Hy+sYyPeHydFU+qXRULNJOKuvzsRmmcMjGjZFxBvBkljpfyJSe09WvB+RtrpDq+LhhGWH
	 TEUeaam9K3f3G9t3o6H0zzXH/vn/BZ6iRfuUCaMN81v73HNryi8UMi4n5Y9zlGKmnfOQE
	 Zfw5rCg31TUNDyj/LuPDy/xi5n/tXh2RksnQkS56yWwGsmxbktCOX3yqHFdmMZXKLiCML
	 IJqH2SJr7JTdrTO0al9hvq1eYszsHfBeWwj0iXnmBEv2iIGUSzfYPOOBj5rEvxXABBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Ex4E85Ah;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02687606A325;
	Fri, 11 Dec 2026 18:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02687606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Ex4E85Ah
Received: from pengutronix.de (p20030102af17cb000705791b5e148598.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:705:791b:5e14:8598])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 0E30B20065B;
	Fri, 11 Dec 2026 19:32:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797013940;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=S8QZuO3eYvirCWTvqvqoVQ7Jbnu3A03QRifIqCx5b+I=;
	b=Ex4E85AhabV8PIDbMiP+BTFZLDiq/7JXn6RuP5sHljCzOjH5OtvZxxUUo2W7Kv+POnQl4P
	vpavL5ruDApa2eaK+q8Rh7zEzls2YWYsB0QN8HgUQezpW1ay069FxR1QM0CY01AumFD7B4
	bkWligS6pxIwyrCIvDMXru61FkewttzqGb3P9ZUNhxDcmuciWbYrLqNgxicF1tsuNMx9ga
	wMQGUTheio8c17qxMgPynp9FTxg3JsOzr87w1G0pdZTe3LhO6kfP9ip/j40r98vQ7hOOhW
	oq2l564sZVCmq2y95fnmoAGch4/Ume6C0nNiRozniNfkbaYvzgI+J8qPAwMtRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797013940;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=S8QZuO3eYvirCWTvqvqoVQ7Jbnu3A03QRifIqCx5b+I=;
	b=U94lbnsMukZT1tdwrDqW3L/EYquKdfzwdDAF15ABtxnOe1FgNUmv/dRCqAqlOCpSz1hM0a
	pU/CgmJUPg/cu2gVlrTGGyYzQ9n9yk/YpgDN2cTIiupqI+WPRKdWD+Clnupo/malQAtD7+
	Rqt7lJ3aEL7OYWPBk2Na3pW2ugi6JJWPF8XC9XIKBPoCb7ttymd+Iie7oKEZIXtIxkrSxb
	bmt8tsO8Iji9REeXM6smPu8plqrpcashseVOlsLxeQFkYxC9ghGodHAeuoGPNw1WXVNeYP
	xDvli3yL4BUhROim5Jttd4L15uOdb0CT97gY9cgtHtZ4P38xYKlG3EtJgMqCIQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797013940; a=rsa-sha256;
	cv=none;
	b=gnq4b9k9pU2NCu04BsZzZsckYScQRXQT/JilkmGPb/5/oe4FmVK6xMkBZNkp95+HPXNGwA
	sr0w/rljLxzXCd8+S+xSGtQkFl0CZO9bC3ni+nF4a+QldxUl/OLYdddkcg0BcRR731xxda
	rbTLwhh59iYG8WUvjK4ScYzpLljIcueVtlJP7Pffrhw3JFrtfLqK5Fcls4uW5WDo2GSiie
	RXqg3MlG7islizuSe4i6aasI1xT2v7fr9h207V3Rh22rGvXvS/gY/qqzdvYZN2/dWvxACP
	Vb1MAAZU8LuPIDtvhC9a+BG/v5u7XZGM0Eof0P8H2YvbluC6ylKBcTZkTUxd3g==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>,
	syzbot+e2af46126e0644cbebdd@syzkaller.appspotmail.com,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	stable@vger.kernel.org,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net 2/2] can: j1939: fix "struct j1939_ecu" refcount leak
Date: Fri, 11 Dec 2026 19:28:35 +0100
Message-ID: <20261211183209.55813-3-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211183209.55813-1-mkl@pengutronix.de>
References: <20261211183209.55813-1-mkl@pengutronix.de>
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

From: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>

syzbot is reporting "struct j1939_ecu" refcount leak, for

  j1939_ecu_get(ecu);
  priv->ents[ecu->addr] = ecu;

in j1939_ecu_map_locked() from j1939_ecu_timer_handler() can succeed
even after

  priv->ents[ecu->addr] = NULL;
  j1939_ecu_put(ecu);

in j1939_ecu_unmap_locked() from j1939_ecu_unmap_all() from
__j1939_rx_release() from j1939_netdev_stop() has completed.

Fix this problem by making j1939_ecu_map_locked() no-op
when __j1939_rx_release() was already called (indicated by
ecu->priv->rx_kref == 0).

This hung up problem was reproduced using a reproducer [1]. Oleksij Rempel
has confirmed using this reproducer that making j1939_ecu_map_locked()
no-op can cause UAF on "struct j1939_priv" at write_unlock(&priv->lock)
which follows j1939_ecu_put(ecu) in j1939_ecu_timer_handler(), for
kfree(priv) is synchronously called from __j1939_priv_release() from
j1939_priv_put() from __j1939_ecu_release() from j1939_ecu_put(ecu) from
j1939_ecu_timer_handler(). Fix this UAF problem by holding a temporary ref
on this priv.

Link: https://lore.kernel.org/all/ffdcdd9a-408b-40a0-bbb6-652900766b26@I-love.SAKURA.ne.jp/2-repro.c [1]
Reported-by: syzbot+e2af46126e0644cbebdd@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=e2af46126e0644cbebdd
Reported-by: Oleksij Rempel <o.rempel@pengutronix.de>
Closes: https://lkml.kernel.org/r/axE0Dt6YtYYgDsUx@pengutronix.de
Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Cc: stable@vger.kernel.org
Signed-off-by: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
Link: https://patch.msgid.link/96026392-ab88-4dd2-9623-f3e3bef35cec@I-love.SAKURA.ne.jp
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 net/can/j1939/bus.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/can/j1939/bus.c b/net/can/j1939/bus.c
index eb9a3fd847f4..b045d5c177e3 100644
--- a/net/can/j1939/bus.c
+++ b/net/can/j1939/bus.c
@@ -61,6 +61,8 @@ static void j1939_ecu_map_locked(struct j1939_ecu *ecu)
 	struct j1939_addr_ent *ent;
 
 	lockdep_assert_held(&priv->lock);
+	if (!kref_read(&priv->rx_kref))
+		return;
 
 	if (!j1939_address_is_unicast(ecu->addr))
 		return;
@@ -167,11 +169,13 @@ static enum hrtimer_restart j1939_ecu_timer_handler(struct hrtimer *hrtimer)
 	 */
 	j1939_ecu_map_locked(ecu);
 
+	j1939_priv_get(priv);
 	/* The corresponding j1939_ecu_get() is in
 	 * j1939_ecu_timer_start().
 	 */
 	j1939_ecu_put(ecu);
 	write_unlock(&priv->lock);
+	j1939_priv_put(priv);
 
 	return HRTIMER_NORESTART;
 }
-- 
2.53.0

