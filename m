Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796113144;
	b=udvE4Nm5rpUX5qJLDk13BLP2ZUV/cm5tfVVDTiDbYCwOcbiTrn6sABXVnsNNuGDyuO2c
	 xIchbrHRG56VPqHhxl0FntGO1CZ/UcR0qymjzQpbBnNWWfgIl64vWH3F4l0WgT3MURIrE
	 dFJ8XgRXtgdTMn3jGH127mLTPlZ1D3vLrJGgN2VoacOE4mVZvWScjFjG3s741qfqR4tTz
	 rrfmxerFS+ZnwDHnzQesBgAfa3Ux1f/GQxt4ZQOG5M9idOEMbXGm9ubHn31mw3gs8yDDa
	 tbiVQ4xz1jniEJ1xXTPxxMRH8JvjXLbcU/Alrj5fYElMLxdyw9ZcyNZfBPbeoTu+Nsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113144;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=HkUxp93LK1ALylRRW9g+Ka65lBqeNrtSl9je0ZQRXXw=;
	b=cOuR4z4leXdjiRSDcprlQwp0sMF9Rsxw15cfeOma2qe6dTzIj3o65NPFy4J/ywxwSTYA
	 9qfdbMuC/8r0jVRXLvkigbINvc1SmsV/x68b6xAu/LcV/weCUEce+9IWeEMYArB/cBAOw
	 7cPY2TSikX6ARtHMFHsop6Kz4SPewzmCvFLBBipkL0y2GArdyvf/GsCbJrNDLtvUuxvp6
	 n2PoQOd2zn4y5Q2CyXk3R30cXPL6i5vRveJ97vRExQqDXkKvErUibs//RhwLJU73526qp
	 PRFpxC7jGzeitj2UVllkAHIxyrzYnUKzMtdKweYdWk3qlioC3q17cOMryNYtSjah0mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=f0YxxB85;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05C0B606A685;
	Tue,  1 Dec 2026 08:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05C0B606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=f0YxxB85
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.4.pengutronix.de [10.17.1.12])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id AC76E202804;
	Tue, 01 Dec 2026 09:18:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796113139;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HkUxp93LK1ALylRRW9g+Ka65lBqeNrtSl9je0ZQRXXw=;
	b=f0YxxB85jGbQX1wgVGcq38+oJy56mIWACHqyIKQl2Y5TccJWiduoAGvgwISzUaAFlLhK49
	r6hdnMG0psyzObmiwB38cF1IZPfP8SRerxHaU9MrxUMWsO/8h36bkfWZJ89u7hObfTUjaF
	O5uqsU4vy9GJGmSoDf7UUyB5ngnnEVQpi9aYznvOWVMZwWR0yrMYRf28a87xRwX/ItuwUf
	p3/ZHSH+rUQLiDwHPxXSAnc1WgUB5nz7okYxJrmML5X8B6msg9A60cGYvbBLWrf7PRtHsd
	jthKQu4GglOv/v6LSYYOtK9FB1NpCgTCspxlCQt8kes2+LnyrtAGjR/eKlZF2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796113139;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HkUxp93LK1ALylRRW9g+Ka65lBqeNrtSl9je0ZQRXXw=;
	b=WdGQyQc+jHGyeRKdRcZrjoIc5QQzdbGUu4jFr1TPuE98+SwPecSEssFrm4kjsgD0zlUGvo
	Ry7ZpEmlca7Z+VmnfYSvxTd9gD52booH4PzHIcoWsIxCwYqhpoMoBp1X0UHO/VcZ1oezj6
	LOTlOsakzKGPByM6stWhGsl125Q5FYu1J8Ew0lcBSQ+cZ3QJOa6tp81EJo/SJveiax7RHi
	5W4YifkVb9wjKrQ/i4gA9D91piAKI4duBVk3d+C4QFqJCwOUnZ+s86kEgz0/flbn+tQ0IB
	A9M5IdMfa/vrEu2knnaWLJSbE2rBC/NDjF/p/JFmKnebUHaMQe4HyJRDGhcCnA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796113139; a=rsa-sha256;
	cv=none;
	b=bapkmuyclRdwtPuzosuKgoVo0oc77iS969EAoZhVljBeCShGugitkPpS8t86mflT9LOWKz
	J+GYLAwKDdjS7QElV1fYK62eir+fmjtt9wCHpl3ffgnUzIhr/g1RGwhQdc38dkSg/5fOus
	NGFXL/eI0jhvBZVaiDX+v4faW23IvzYKHkkdegXZOW1jT8AMyvIoMe1GNb48bjhL/J/T3Z
	ipckmZR6AkhJyRKZUPCxdiGLmnMFTHKemQfedxVUU5JhxQRTQ9dsB0i6TN+j5/Qa/H/VmH
	Fa4gsJm2rf1AeMNlgSGx32xyQXmj6YefuzRa4B/8NSsxifvFim4EhM5FXk2PoA==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1058)
	id 93DDB38038A; Tue, 01 Dec 2026 09:18:59 +0100 (CET)
From: Oleksij Rempel <o.rempel@pengutronix.de>
Date: Tue, 01 Dec 2026 09:18:58 +0100
Subject: [PATCH can 1/2] can: j1939: do not pass a NULL skb to the socket
 layer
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
Message-Id: <20261201-ore-j1939-fixes-2026-11-30-v1-1-a40cb7bf9569@pengutronix.de>
References: <20261201-ore-j1939-fixes-2026-11-30-v1-0-a40cb7bf9569@pengutronix.de>
In-Reply-To: <20261201-ore-j1939-fixes-2026-11-30-v1-0-a40cb7bf9569@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 Robin van der Gracht <robin@protonic.nl>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Piyus Kedia <piyus@iiitd.ac.in>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, stable@vger.kernel.org, 
 Kapil Vaswani <kapil@presceralabs.ai>
X-Mailer: b4 0.14.2

From: Piyus Kedia <piyus@iiitd.ac.in>

Check for a NULL skb in j1939_session_completed() and end the session
with EPROTO, so that sockets reading the error queue get an RX abort.
Print a rate-limited warning, because a peer can cause the missing skb.

A peer can send an ETP DPO at or beyond the end of the message.  When
the session completes after that, j1939_session_completed() finds no
skb and passes NULL to j1939_sk_recv(), which dereferences it.  The
dereference happens in the receive softirq, so it is fatal:

  BUG: KASAN: null-ptr-deref in j1939_sk_recv+0xd4/0x3c0
  Read of size 8 at addr 0000000000000018 by task repro/9528
   <IRQ>
   j1939_sk_recv+0xd4/0x3c0
   j1939_xtp_rx_eoma+0x207/0x300
   j1939_tp_recv+0x64c/0xa10
   j1939_can_recv+0x51a/0x640
   can_receive+0x19e/0x2a0
   __netif_receive_skb+0x120/0x270
   process_backlog+0x427/0xd50
   net_rx_action+0x3f7/0x870
   handle_softirqs+0x1e5/0x6a0
   </IRQ>
   netif_rx+0x89/0xa0
   can_send+0x71f/0x7e0
   raw_sendmsg+0x9ed/0xab0
  Kernel panic - not syncing: Fatal exception in interrupt

This is only a mitigation, and it leaves the transport protocol alone
on purpose.  The DPO is still not checked when it arrives, and no abort
frame is sent to the peer.  Those checks need further changes in the
session code, so they follow as their own patch once this one is in.

Found by AI-driven fuzzing built on top of syzkaller; the analysis was
then checked by hand against the code.  Measured on current net.git main
with KASAN and kasan_multi_shot=1, over one vcan pair, with the same
reproducer each time: without this patch the report above and the panic;
with it no report and no panic, and the new warning fires once per round
of the reproducer, so the path is still being reached and is now handled.

Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Suggested-by: Oleksij Rempel <o.rempel@pengutronix.de>
Cc: stable@vger.kernel.org
Co-developed-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
 net/can/j1939/transport.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
index 8fcfd13e5e6f823ae97a2a9606c98d88ed07c389..fa30273df326389c05c0c8684190b22f39f18064 100644
--- a/net/can/j1939/transport.c
+++ b/net/can/j1939/transport.c
@@ -1243,9 +1243,17 @@ static void j1939_session_completed(struct j1939_session *session)
 
 	if (!session->transmission) {
 		se_skb = j1939_session_skb_get(session);
-		/* distribute among j1939 receivers */
-		j1939_sk_recv(session->priv, se_skb);
-		consume_skb(se_skb);
+		if (!se_skb) {
+			if (net_ratelimit())
+				netdev_warn(session->priv->ndev,
+					    "%s: 0x%p: no skb found for completed session\n",
+					    __func__, session);
+			session->err = EPROTO;
+		} else {
+			/* distribute among j1939 receivers */
+			j1939_sk_recv(session->priv, se_skb);
+			consume_skb(se_skb);
+		}
 	}
 
 	j1939_session_deactivate_activate_next(session);

-- 
2.47.3

