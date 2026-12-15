Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797313560;
	b=U1mhUfMoW324RUq+BYtjumWzC4GOf2LpaeFveJS7xRHXUf5ERHLXvYE3UUb1XfIahnPP
	 +sV5dSWHm0Fmf/T1ciOiO4spbjB8Gf8tC9ikL5/agTUTllFh35C08EJ47tez1cWywgTGf
	 T4lxuIb0cw5pVabS3yAWrnONU9sY578ruXn55x4A7Vbia0epgebqWCOMK7kdlC4CqfdEC
	 S2LUsWKuv4JvVzT2n7N2zg85KE3EOn8eqMxnV+UQGmXM6x1gqvPthfsTAaWbSVKumLOb6
	 +sco0U2FWnbT6N5JSPKwVdyWunbDzkH8vvqJe9rw5Kk2IUGTCHCEcFh1U4cbXur8qSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313560;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=yEMB63x5rV9aAwJu0OIZfo89myxBwLKL7IBthmChyAE=;
	b=C7b0COnZWWCKlujtBM7JVGhZb/yrr+8NX6yTHpzrhbZE8uAQu2vDV6FYTwcni+xoY3LF
	 GvrpKAeFtYKHppPhaEO3MO/XHotOx9gqgKtvquyLnuQnuduG0QXfO3pdD31jyah9EFzOU
	 4P2DT18DtjwaQiOsex5FQPspA/SG9jPW9mYLnvahV1wyW8aEv5+1NS62PAuUDRt2fv2/+
	 ACgvucLiz/iEVddCK3GsqEOAif4KPKJEJdJ+Rus5xByHGk0gGsha+wXaT04PBzGAj6iHT
	 nwy2Il9x4WchNeMDWMD32ojGc3FY/Ovs3Iw3KQ9ysSmKkNxw+ueju87GHly4PX8g2jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=C4g8tCLd;
	arc=fail smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E03606A324;
	Tue, 15 Dec 2026 05:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25E03606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=C4g8tCLd
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.4.pengutronix.de [10.17.1.12])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id C4C9A201F44;
	Tue, 15 Dec 2026 06:45:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797313556;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yEMB63x5rV9aAwJu0OIZfo89myxBwLKL7IBthmChyAE=;
	b=C4g8tCLd+qpLvrTVtD2ogk6JwOlYrplsugg7WwEJ+Z5DaxZ4Vn2WKJVulZxeT7maGsA3Pl
	FDMQEkONIQ1koc0M/01bEU+8xb4gyZHgGVDqA0BdOaShsGOqvVvHFpjYNaGq0MKpO9K2kV
	myU3tFLN7IS9outtX8vqJ43+nQcDAkbyNEon9MMJjCQslOAGzRhszy9P5SPuCmelueeo4Z
	3I1lK5Cv5kEmkxVbVE9lo1Z6XsZJjtPvHJGeJcCsglwmN2/38wwpilv8F/RGqi7jK4T3Ef
	8vbkMWoBZ93Zr0bDPrtNviCnkJ9E6FMGvVpTBUX/e9mra4u1NyEp1QHuldPBdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797313556;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yEMB63x5rV9aAwJu0OIZfo89myxBwLKL7IBthmChyAE=;
	b=Qd2oq8o+gVlPQ64zE63vp7XvZ50z3twVkVbAul9K1sSfkesYw8sUgGB/1I2Cs0rUwznYxM
	GKH04O+aN8wbdDFJN8LXS4+73M3sJuNGIsRskbro1E0ZhdBuqGWoivEnmImJlFGxWo3/B7
	mKj/xMPjqf1W5pb0d/1/H2jG3gCio/yMJ6ZZf6OP/z6pbOPon9hltSoT7/qxEyD3d/Lxwb
	g5NhhdcuM8jW3Ababgim0RrJLt70S33Av5xYkIFLJ5Yy9QJ9Qw9dHrhWz7tAxlitLGBquQ
	3J+YLd5PBUOWL6/mZmr/XM9d5rMXA8oiZKVW8Q6wr4eRBJcBy0XKwxD7d/xEww==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797313556; a=rsa-sha256;
	cv=none;
	b=A6mZPME+OOV8VTYMT8tz++vawZbpp01H11yD7MW2a9CD964BbiCvC8R5rbHHN8HfdUBkBv
	Xivucw1tl4jX6XJlVo2GA2X2CQLANnuaLpNHfY0leOTh9ISGV0M01bV01NbGMdxO6n/mTp
	xUdIM9VjrgWLQzOPIOxjvx9gIFyS3nhz6RGNAvdALfh2JqRsrRLy2dM2dCrVDxCFAxG/ie
	cYaF9uGFwDYrhFID77eYCoVuT48sTdI/txFXC71fZ5dKfbCUUyHNKq898zOhS25Qf8kyg5
	cddYMFmlqBjHNeRWYxj8FXjwkpRkM+aPQcaLwa1LwL/QA0sVUUTaLFwqa5CjGg==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1058)
	id A88E83809ED; Tue, 15 Dec 2026 06:45:56 +0100 (CET)
From: Oleksij Rempel <o.rempel@pengutronix.de>
Date: Tue, 15 Dec 2026 06:45:53 +0100
Subject: [PATCH can 1/4] can: j1939: transport: do not complete a receive
 session before the data
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-ore-j1939-rx-fixes-2026-12-13-v1-1-aff464566204@pengutronix.de>
References: <20261215-ore-j1939-rx-fixes-2026-12-13-v1-0-aff464566204@pengutronix.de>
In-Reply-To: <20261215-ore-j1939-rx-fixes-2026-12-13-v1-0-aff464566204@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Robin van der Gracht <robin@protonic.nl>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
Cc: Bastian Stender <bst@pengutronix.de>, 
 Elenita Hinds <ecathinds@gmail.com>, 
 Kurt Van Dijck <dev.kurt@vandijck-laurijssen.be>, 
 Maxime Jayat <maxime.jayat@mobile-devices.fr>, 
 kbuild test robot <lkp@intel.com>, linux-can@vger.kernel.org, 
 kernel@pengutronix.de, stable@vger.kernel.org, 
 Oleksij Rempel <o.rempel@pengutronix.de>
X-Mailer: b4 0.14.2

Ignore an EOMA while a receiving session has fewer packets than
announced.

j1939_xtp_rx_eoma_one() completes a receiving session on any EOMA, even
when no data packet has arrived. The kernel sends its EOMA only after
all packets have arrived (j1939_xtp_txnext_receiver()), and it receives
that EOMA back as a loopback frame. A bus frame with a local source
address takes the same path, because j1939_can_recv() sets
J1939_ECU_LOCAL_SRC for it.

A peer can send an ETP.CM_RTS and then an EOMA with a local source
address. A socket then receives a message of the announced size that no
node sent. The data is zeros, because commit eb96c5890792 ("can: j1939:
transport: j1939_session_fresh_new(): initialize receive buffer")
initializes the receive buffer.

Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Cc: stable@vger.kernel.org
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
 net/can/j1939/transport.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
index fa30273df326389c05c0c8684190b22f39f18064..fc9316a16f98c3d547bcc2eddb5ba65cd47767df 100644
--- a/net/can/j1939/transport.c
+++ b/net/can/j1939/transport.c
@@ -1426,6 +1426,18 @@ j1939_xtp_rx_eoma_one(struct j1939_session *session, struct sk_buff *skb)
 
 	netdev_dbg(session->priv->ndev, "%s: 0x%p\n", __func__, session);
 
+	/* The kernel sends its own EOMA only after every packet has
+	 * arrived (j1939_xtp_txnext_receiver()). A receiving session
+	 * completes on the loopback copy of it, but a bus frame with a
+	 * local source address also reaches this code.
+	 */
+	if (!session->transmission && session->pkt.rx < session->pkt.total) {
+		netdev_warn_once(session->priv->ndev, "%s: 0x%p: EOMA after %u of %u packets, ignored\n",
+				 __func__, session, session->pkt.rx,
+				 session->pkt.total);
+		return;
+	}
+
 	session->pkt.tx_acked = session->pkt.total;
 	j1939_session_timers_cancel(session);
 	/* transmitted without problems */

-- 
2.47.3

