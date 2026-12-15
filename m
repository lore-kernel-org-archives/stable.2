Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797313560;
	b=ehAFII/PCoNYstBTGv5IpSAlCh8oNYdEv4cv6LrjmacgUdSHF3065DVl5sPg6xv6R4KN
	 VPdzjDPgnzxOUouWE9DJpCMzkeXHRIsPwJCDoW4va5lJs63gz7uDcpvdURngNvrBIDB0Z
	 DZDKzHnVG1HHw+5waniJZazAlfCG9kMu93SKGaYDesWvLc/g3KEFBPahbWtqoX0456rbg
	 O6c6u8Fs5bo2iBnPlXd9SPWfxspKCkRPOpWvRzrdaXvBmGRAq5LDpAfX7AYBumIvgd9gs
	 1RmQrQeTdvkeFni8dyiUAGXshmkQQ2K+o5eiBZE6FqXNRWTMRCMhF1uWxWLJdqYfzYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313560;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=7Gof9TlAGJQCmbHAIVsHhYgyDsKuNaSWmZnFhpBL384=;
	b=0hnhddo0wNUs/2xLtL4WWe7n+L50Im52ohHtE+BKzdDf+ffQGmrILt2N82ZAnS+nT9Gi
	 xXgTjFJhrd8h3fI0eRQjCtlDZmV8fNyU/IWkD14qgBGSQ+JcoRYtVAtEKi6PE3ge4fIJE
	 jK2y0Xwp+wj0yCIHcNYBJQOSnrnseV2zB7wHWGxr3oPmSwEVfYhFB2xSbPwVSHyqQDUUs
	 GuaVwfeaKMZchqd5bDDWiQjUgCyM8s+xHdI/aBmo2qSlorw9Mrzb8+pdD9O3a894YHK9q
	 nMmEW76oVx9Apqe+8qNWi1yhN/CQHIDDoiV5ixRstupy03hYyFCFkg5e3yA1OMb1g/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=USqM8AOS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D13606A322;
	Tue, 15 Dec 2026 05:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25D13606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=USqM8AOS
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.4.pengutronix.de [10.17.1.12])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id CB427202ADE;
	Tue, 15 Dec 2026 06:45:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797313556;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7Gof9TlAGJQCmbHAIVsHhYgyDsKuNaSWmZnFhpBL384=;
	b=USqM8AOS3AnMWi7jRSskosAUuraSRmLkoU284CaH/e1Po12ruCF7ZDO100c62n2dJeeanb
	1YE6k8+DHTm8wz3ok/IVKWSnSzFlOUFdW1wmd+CctCnaw6daa7tGE2LDT2xNhDvRHww0c/
	VpR1PUhk3hGJKkSuPC1MTpXcM1ZcgAX3F6k87O9kp+YIn31mpbtINlFysRKNPucjibSeS2
	NS61p6GNUc0/N7a6Bbm4H9TsB9RojxzLZ9qle1lZAT+GQaO37nbwN7sWB4RiKqD/Yoqycx
	3zqHa3VK/J6FzHrCS66S8KNb/uSkoGkB6ribnzmqkVLnNp0OgrG7IRFjrKvq7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797313556;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7Gof9TlAGJQCmbHAIVsHhYgyDsKuNaSWmZnFhpBL384=;
	b=If9YQoSwFGKrU66srVlSZ/vplRHeaesQDj4uEX/V/SCgjpi/zjZl8JeOBAW5kngefvw8eA
	YrARZzqJiZCuHDISf1ztF67c8rRV3xAHBgYM0Z98KQQGZtgJcod5aUF0O0HZ3SiHSegFiN
	utxs9xn4US4zyc7mpWHO1WbLh8NQI1jqdKzdWRdHhZrcP+y4Xj0FhGfQ8SEzYEmBHe51qn
	N+PXCWfNqhbDjkfgDdYEHe3lSKBzFPh/XrGZy2jucDi51iPCXsWmieI/HmiAviuYDGgLhf
	OrUXf1qO9oiJWoDnCmp9sUC3I42ADtfmZPmEG4Aywddg1ULL+78UKmvtvAg0gQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797313556; a=rsa-sha256;
	cv=none;
	b=IdTr3kor47vZyIsHpiT9WQrBQZ3GZZAjTVkPiehN5IyFVceNrhnZLWvf1ng1QKByWHqTwH
	l+2A7/jpKz6qYRhHbwjNSnzIe8YhrVwzAWxWOx24W5u2IiMWJokb3JuiKzLMy0cp54fOvO
	9elGO/3YzTiXMvXPnYzQGi2CCtUKbc7yMG+IiQHj1PQ1evbmjFk4Ww173YkMdwnWL5BuaP
	6TzeAv9XID8URVMFWYiZrGQD83HY5E6Qf4EtUQ94GTesNom/JUX90qaIImu7JZgd29oljE
	Hd+70sgqLc5TYBxceBGdDA5sDK2hH9VGsJK7xQT7qM783e2XU8gY5+HgCdkhBA==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1058)
	id ACC2D381CD9; Tue, 15 Dec 2026 06:45:56 +0100 (CET)
From: Oleksij Rempel <o.rempel@pengutronix.de>
Date: Tue, 15 Dec 2026 06:45:55 +0100
Subject: [PATCH can 3/4] can: j1939: transport: abort a receive session on
 a DPO past the message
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
Message-Id: <20261215-ore-j1939-rx-fixes-2026-12-13-v1-3-aff464566204@pengutronix.de>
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

Abort a receiving session with reason 12, "Bad EDPO offset" (ISO
11783-3:2014 Table 9), when an ETP.CM_DPO carries a packet offset past
the last packet of the message.

j1939_xtp_rx_dpo_one() stores that offset without checking it. Commit
0495e9b28d47 ("can: j1939: do not pass a NULL skb to the socket layer")
prevents the NULL skb crash, but the session still does not end with
reason 12.

Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Cc: stable@vger.kernel.org
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
 net/can/j1939/transport.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
index d97124bc7879661729dedc4bc0d3d78cdc0c94de..a3351e17dab5c7ebbbc1b5fb8c86015e307dd82b 100644
--- a/net/can/j1939/transport.c
+++ b/net/can/j1939/transport.c
@@ -1855,6 +1855,7 @@ static void j1939_xtp_rx_dpo_one(struct j1939_session *session,
 				 struct sk_buff *skb)
 {
 	const u8 *dat = skb->data;
+	unsigned int dpo;
 
 	if (j1939_session_aborted(session))
 		return;
@@ -1864,8 +1865,19 @@ static void j1939_xtp_rx_dpo_one(struct j1939_session *session,
 
 	netdev_dbg(session->priv->ndev, "%s: 0x%p\n", __func__, session);
 
+	dpo = j1939_etp_ctl_to_packet(dat);
+
+	/* a receiving session holds no data past its last packet */
+	if (!session->transmission && dpo >= session->pkt.total) {
+		netdev_warn_once(session->priv->ndev, "%s: 0x%p: DPO offset %u beyond %u packets\n",
+				 __func__, session, dpo, session->pkt.total);
+		j1939_session_timers_cancel(session);
+		j1939_session_cancel(session, J1939_XTP_ABORT_BAD_EDPO_OFFSET);
+		return;
+	}
+
 	/* transmitted without problems */
-	session->pkt.dpo = j1939_etp_ctl_to_packet(skb->data);
+	session->pkt.dpo = dpo;
 	session->last_cmd = dat[0];
 	j1939_tp_set_rxtimeout(session, 750);
 

-- 
2.47.3

