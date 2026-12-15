Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797313560;
	b=HX9HPMAfarfLR1kkNAaZE+7BiL808Pe0WgB4F0HTZoZRhispvBbkMZgcKBVCmtljCtGB
	 L2bxYFC+5S/zN0J8yU8v3FZEU/zoJ6UbyR/vt2id+YM+S2xlsjW06QdSfIki6Al+7NF2C
	 /QXtHD8ZMdXCa/1HBMb5YB4vxZWjZRPqfIR8AE8Hjs3yk6cc4ywLZVYOroN0O01Uxi7dR
	 KDcIU4A7RBkjnMUhPkvJdSxTZOxTHTOOMpNOIbw98V+YpR/DVwXFPNeq7d/36ey51/oTy
	 BiXoMK+ETzjHGh+R+b/3R8CrTVM8Hviu7utrhNsqnO8fABYhmWuGO3xvxYY2TpfytRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313560;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=tDXmJp/WGmHZqcujbX/r4uhK3FL8Vo9Au2IXyl/dUuo=;
	b=BDB+xbMdy4mctk4ecvv9XuXhf+RGWJ62KhJwx1nHgC4JHk24xbAGps4CpJZTai+T0uOy
	 87aotPvL8n1slWzYFG8/mHpFd+9byqmKSRwnET33n1/d7kQ7Ey5wVYsRCeOM4wCoR+978
	 6fEM2Ctt61jFmYRpZnZln3aR/m1koMgTpX76X8OtzIibSpkNaieUny+Y31h9h2zPiF1zk
	 /LDWeKfNYKhmxpn1tNVj5rAFp98XinuiPPQ3NqwYsQ+jhe6Ro0Sk/b/0ETe3ORcZoqL0m
	 IIaYQOHEkVveZOeXNhznaDhkeA+7aQKmHsFFt6Th198/eM43eBQpSYfeXojyQlVMnDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=JWjzGHb2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25C1A606A31D;
	Tue, 15 Dec 2026 05:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25C1A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=JWjzGHb2
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::ac])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id C5FE820295A;
	Tue, 15 Dec 2026 06:45:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797313556;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tDXmJp/WGmHZqcujbX/r4uhK3FL8Vo9Au2IXyl/dUuo=;
	b=JWjzGHb2IY+24Q2aqQvV9QXfrW8yYA2vw5/OCi1JfIN/euyXUYJ63UGGkek7CQ7/uWE5ib
	3SQ7fN5EeJ4ObmR28zosn0LjUb5nFSDwi6A5dL7Xh53zzT513NKv2nRNwBmYFVUlVud67t
	XEwFV+tXAJqV78Vl1AmG7K4PxIpLPmyHwGITpHflT/iEWFk1Aawgv/tZqdS3UAtQSqcLbv
	YyaqPGNWUO58Pcc7Mo9NGmEu2kNnUP8spK7EGYS+1RvTg2y2gIahnXTbLuIhmLCkFqemmm
	+mL0zjLyTr999bSsB8V9LqaPjyh085Rp7aLvACuka5LsNdf9c5en34X0YbBQaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797313556;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tDXmJp/WGmHZqcujbX/r4uhK3FL8Vo9Au2IXyl/dUuo=;
	b=dQSpZN5r2l0bEpn4bflmGh1z0Q6dDA+sWMdbdHhXviOApcnohM+VYHm3IAtsdTIpO6kPhG
	L5r6xImsEpm5zJEPBwIPlxO+WkGFWXmhg0kYjiNnukeZ1xtQ+McIO+/RYl+GqT1iOa/CcK
	y7jwAHV5b9Fy3zfh4nFwoFJpdGksL1rfePYqMy8YPuckdHL4BRrXdEe4jj2K4eu9UKqlqp
	dpYkM93NRvcBDAn67DDgnER4aP97q3H8rln6VCWgXSf613hy/4oYH5Lqg6Mi11Cr7Tsz0G
	zhHilfCLi81t5qXmYonHEhaP3DRw36+A515MDSYJGaZ9v2dE1OdrhGeiROrjVA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797313556; a=rsa-sha256;
	cv=none;
	b=CepWZRnVNqAC9X+GhSddG49MkW3wkiVs0zgba586yAVvQTiD7rhpRtip0eXUnGypKQ5YkS
	Sib4s+uyG5/uGKnZ0GWwhNZyN+ET+XKjvDYLZ2EX1Tri+Qy7aKgu1ZktUR4JbnC/P3fh+X
	TYGnihrN35IT0/jROtVc0kR2NYwg0/Mfo60AgmeduiNCiP69eBBjIuDtZHFM8snibqY00h
	4XBxCJ7kWXKHKmlENOmZFtEalkNPBHhgcEjfxOcdnI9HgTonTujH34GS8rMGzvY9g8DL0Q
	GKTXhLYzH6Gc+S8hmZ9NX5hEQAbrEEb2p1UmerVLe7DCkzFUzPNmNlSzABPr+w==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1058)
	id A9D19381C76; Tue, 15 Dec 2026 06:45:56 +0100 (CET)
From: Oleksij Rempel <o.rempel@pengutronix.de>
Date: Tue, 15 Dec 2026 06:45:54 +0100
Subject: [PATCH can 2/4] can: j1939: transport: ignore frames for an
 aborted session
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
Message-Id: <20261215-ore-j1939-rx-fixes-2026-12-13-v1-2-aff464566204@pengutronix.de>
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

Ignore CTS, DPO, EOMA and DT frames for a session that the kernel has
aborted. Its abort timer ends the session.

The handlers kept processing such frames while the session waited for
the abort timer. When the peer sent the rest of the message after the
abort, the kernel acknowledged it with an EOMA and delivered it to the
socket.

A second bad frame during that wait was worse. The handlers stop both
session timers, the abort timer among them, and then call
j1939_session_cancel(). That function arms the abort timer only on a
session that is not aborted yet. If no other frame came, the session
stayed on the active list. A new RTS for the same PGN on that
connection then removed it from the list and got no CTS.

Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Cc: stable@vger.kernel.org
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
 net/can/j1939/transport.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
index fc9316a16f98c3d547bcc2eddb5ba65cd47767df..d97124bc7879661729dedc4bc0d3d78cdc0c94de 100644
--- a/net/can/j1939/transport.c
+++ b/net/can/j1939/transport.c
@@ -319,6 +319,12 @@ void j1939_session_timers_cancel(struct j1939_session *session)
 	j1939_session_rxtimer_cancel(session);
 }
 
+/* True while the session waits for its abort timer to expire. */
+static bool j1939_session_aborted(const struct j1939_session *session)
+{
+	return session->state == J1939_SESSION_WAITING_ABORT;
+}
+
 static inline bool j1939_cb_is_broadcast(const struct j1939_sk_buff_cb *skcb)
 {
 	return (!skcb->addr.dst_name && (skcb->addr.da == 0xff));
@@ -1407,6 +1413,9 @@ j1939_xtp_rx_eoma_one(struct j1939_session *session, struct sk_buff *skb)
 	const u8 *dat;
 	int len;
 
+	if (j1939_session_aborted(session))
+		return;
+
 	if (j1939_xtp_rx_cmd_bad_pgn(session, skb))
 		return;
 
@@ -1469,6 +1478,9 @@ j1939_xtp_rx_cts_one(struct j1939_session *session, struct sk_buff *skb)
 
 	dat = skb->data;
 
+	if (j1939_session_aborted(session))
+		return;
+
 	if (j1939_xtp_rx_cmd_bad_pgn(session, skb))
 		return;
 
@@ -1844,6 +1856,9 @@ static void j1939_xtp_rx_dpo_one(struct j1939_session *session,
 {
 	const u8 *dat = skb->data;
 
+	if (j1939_session_aborted(session))
+		return;
+
 	if (j1939_xtp_rx_cmd_bad_pgn(session, skb))
 		return;
 
@@ -1892,6 +1907,11 @@ static void j1939_xtp_rx_dat_one(struct j1939_session *session,
 	bool do_cts_eoma = false;
 	int packet;
 
+	if (j1939_session_aborted(session)) {
+		j1939_session_put(session);
+		return;
+	}
+
 	skcb = j1939_skb_to_cb(skb);
 	dat = skb->data;
 	if (skb->len != 8) {

-- 
2.47.3

