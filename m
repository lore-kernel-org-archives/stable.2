Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797313560;
	b=Dzz375tilsgqIDvKXbjLs1BSqCmOBRhgc9mTqMyHeVDIRAF8qyuYTYvksur63n/Di1l6
	 G8+a9784HjVpREDhqsBPVKKBhfrUS/EisXwsxEBEsOWFf6ro0BAtxUPTdzYNTNyv4i643
	 W1ubEA2gZocArsw9VX22SWehS02o7/oIVvx4D57oir+TVhgURK3+Xx4kThTrde7SPg9Jn
	 hUKVoUbrbiMnvPBWsbMwHhsYj03UPLoN9Rjqll66yitM20YDzjkf8PDABYcW+UUTKMREN
	 EjP74G7D0QfUt5PIeCL/gQ8rpLD8XNIBGrbRdeO6B6Xt8i+ou9AOCKncD+PbRSs/xKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313560;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=Z3M4UXfgB54wN2QAHSyXpg0FpPEvU5icYs6EDHJ/6lY=;
	b=ybUkevPSCI8PBnmTUn2aDySB0++xId1idRT/X/YLSG6jtBoh0impqt1izEkrojSFerXv
	 z29mW9ywqhpIdqrrk3NGU2nIcgsZeA/F4srEb1VGQvNsUlslGf4EfifXj5qTgasqx7d7w
	 6BlyLkB1SLxrzfcFmEu6XDu9vf8eeL5hrnVrxcoz/acG4Gy/VPUPPySCEsRpgGOSwm49+
	 kI2+Yz5gObUFEeLXAPKnPq0Qu4ot1aygVGVBZM6LtBD0JAloO4dP8owOL5ox6r0P9Y+t8
	 JHZztyXTfkhrLMym0/LkIcZUjU6YjZArJRfnBs/2VB2XWmjqEjo2dJCzZnXFQ9k+QzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=OPiL4wYo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25CDA606A321;
	Tue, 15 Dec 2026 05:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25CDA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=OPiL4wYo
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::ac])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id D6E0F205A77;
	Tue, 15 Dec 2026 06:45:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797313556;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Z3M4UXfgB54wN2QAHSyXpg0FpPEvU5icYs6EDHJ/6lY=;
	b=OPiL4wYoib49dssTN4RSn/eP4qGiXcAqxuzNyCYgKdPEDFGZ4OTI1q9vr3v3OQeGH/Zxtv
	nlfMZFW4KD/krmeReqIfcYTv0qVOHiiHChqT67XDMf0EqhKUekOghgdkI5Isw7I6kraR5+
	nDs+yED9Os4DEm8lxLuD2NYyGLzs6hhvGI3x2JwVqma9Xk5ipQliphKgldvOcQwSxoVJ6b
	T7QFmW4LdHZ8mOrqkJeWG/P8/PTqfs/mIWLhKoR+3NOUuQAXG2uWBr+8dWPQrpEYoUhhyo
	+hw1y2T1THfQ693mGK+fFEBzTDGte7A9KTuORD1yrS6E28u7mBAOYclfinhkgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797313556;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Z3M4UXfgB54wN2QAHSyXpg0FpPEvU5icYs6EDHJ/6lY=;
	b=FwXoBrctuI4rf88x11qviCxg2iqzZQjFHl7bQCgCTE674JfYS8N59WMKybKgNQCwQQ83Ch
	yJ3F49LXnrN2jj/oa/ThvJ2gvm2xGHRn/31dwgGktdWjGp43Obc7dZjVJl18mirFUZux+E
	WB5rdaH2uttxxF/DRjXLJ5u6r2vU8ELNBg62nZeSHIpb3J9GMLshEPThQpecA//eLXzhFC
	ZsGdAwit+skgHJERmHVFKE+XUiYMNeGDwWtLyp8aGZBsIqhwswNWSRMTl7zatO2k3jC6K5
	DZb2vbJhsELRzgPlbG5k7LUxfnHNHJt2w2EEx2u6K7xQNeCGoJ88YdT9ZuogVw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797313556; a=rsa-sha256;
	cv=none;
	b=F5BYkg7IEUQ95huk1AeGooJcwW1/w9+iifSHPpbVlV6sYm88lHsVnuRkxSgkWU6Xf7e7sa
	EsScan9APQ5GntH02H+/qjghOIAt1HlM51yhfnv07RI/J09HiffJi1VO32m+CmBwlDmjVp
	nfbCv6hB4Ywh+38sdFj5cOUI+okg2GYPhNus0beJELoCiquX9wVonKgHpMRXNYVFd4Qbye
	+tFPGhO3sS1hZbTNkgtKNQNnojBVpNI3O7aZHKw72ZDNOfDZl+skayoEelUWAsxPiF3O5O
	CeTxrHMV3MlbBp2DKLPb0GphztDAT2Tk6TR44JCvvLJBUB+X+C1bEcL/xk7Uvw==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1058)
	id AEDB9381D29; Tue, 15 Dec 2026 06:45:56 +0100 (CET)
From: Oleksij Rempel <o.rempel@pengutronix.de>
Date: Tue, 15 Dec 2026 06:45:56 +0100
Subject: [PATCH can 4/4] can: j1939: transport: honour the packet count of
 an ETP DPO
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
Message-Id: <20261215-ore-j1939-rx-fixes-2026-12-13-v1-4-aff464566204@pengutronix.de>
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

End the receive block after the packets that an ETP.CM_DPO announces,
when it announces fewer than the last ETP.CM_CTS allowed.

ISO 11783-3:2014, section 5.11.4.1, NOTE 4 allows such a DPO, and the
receiver has to accept the shorter block. j1939_xtp_rx_dpo_one() ignored
the count. The kernel then waited for the rest of the block while the
originator waited for the next CTS, and the session ended with an abort
after the T1 timeout.

Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Cc: stable@vger.kernel.org
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
 net/can/j1939/transport.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
index a3351e17dab5c7ebbbc1b5fb8c86015e307dd82b..400701dad2cfc62d4c7fde6334b1686280fa4035 100644
--- a/net/can/j1939/transport.c
+++ b/net/can/j1939/transport.c
@@ -1879,6 +1879,15 @@ static void j1939_xtp_rx_dpo_one(struct j1939_session *session,
 	/* transmitted without problems */
 	session->pkt.dpo = dpo;
 	session->last_cmd = dat[0];
+
+	/* The originator may send fewer packets than the CTS allowed. The
+	 * DPO announces how many follow; end the block there, so the next
+	 * CTS is sent after them instead of waiting for packets that will
+	 * not come (ISO 11783-3:2014, 5.11.4.1, NOTE 4).
+	 */
+	if (!session->transmission && dat[1] &&
+	    session->pkt.dpo + dat[1] < session->pkt.last)
+		session->pkt.last = session->pkt.dpo + dat[1];
 	j1939_tp_set_rxtimeout(session, 750);
 
 	if (!session->transmission)

-- 
2.47.3

