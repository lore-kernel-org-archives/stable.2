Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796762048;
	b=Mb8fvahuytV0DWamUi/TyzTcxGT9ICXDysMHXUc9x4WSrj8CcDAXse0cZ5n0kE5XVruG
	 0LdHOnT22KbctupZTN3zyHrOpzF73JzrY21KShjuT2qZOOotULCGyKSd8XCYy02OzW9It
	 O64JjeGSNarLy5ZDzserfV5D4FwEuaj9ePlFU6dPhDiivkyN5mhyWPLXbTxG4rfyHj/+s
	 PFZ/h8SgzFKb/ZAl11O8hkOPoSXRLjKYtH1tXSlzWz7BD5I6m2cZFcU4szY6UsOnjK0//
	 8MH1RXWz/adFSEThdTIpBOkd2zyZs90i2sAQSJamDXH6ydixOeH9bzMXdB1IKD/PahQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762048;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FswIV104r3mKdWHrTmOc2NAINEs48BRkqpwwc/XhW34=;
	b=voHZrK9Vieqn1r44TnmNxJf97UprWuJ2dRrverSITCjwaD9S5A5o0lY81hS8HiQSeFeq
	 5At0GHTZ4Y1t4caC9brfbjXNeGWvwKrkr2WzYW1G674gbb7s4tn4UM3sHCGkMXhTcIQEL
	 Le99UyuV00GSsfqLgkBHQlhq+LGWdxud+oimTWfpHmljnlRucQsAgSTN6OkIEOFYOwL1x
	 c1s1jvMmDN010i2Wknu+22NGurpTGXHD3DHmCCZ6AQugdXyQWBMiXnPryMN0omNW65pMV
	 LP2A+EnG5Hn3RzLsmISe1164zfEKUlGPjON3DJmPaX8AUk/52kxsDtZc/rcxrnFZOgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="Fe/Kn7qT";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79953606A31D;
	Tue,  8 Dec 2026 20:34:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79953606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Fe/Kn7qT
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 8BF9F201ACE;
	Tue, 08 Dec 2026 21:34:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762041;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FswIV104r3mKdWHrTmOc2NAINEs48BRkqpwwc/XhW34=;
	b=Fe/Kn7qT4UohdcQ5GN8fo4NLCiX5PLtAesscLAJP1jTKiAMExfXo8BwR937SOTRDy3bQsW
	+NHZW4h63T5G1OMey8Xi3pBeYQ+MwI/yr9n5gZr/nyqHZ9U0aH/6e2pL4OpVBkzGnANlzu
	gajwfCjk/emkjnRsjTAju6ZYTJtAdySSwMAYBXM+ZALoKwgmz6hXuBTi3dARc5Qhjv0777
	R4Zi/mwy/tYO0EzhZXaukeS7O6SR0hOvmLHbhZxcqpC65RWj74HBKRPOo2Kh0rulzI5PxI
	tZvzDYnWifLiSt6rwV6LoffMkfdNfVYsxyxz/iY7+tejCUSlgAGvLdKVrbTBZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762041;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FswIV104r3mKdWHrTmOc2NAINEs48BRkqpwwc/XhW34=;
	b=SzqS297Jl6wKG8aS6vMkat4yIGjjIrYNlo5koZkVJXGvpoeaMaYZNRO18HJMwk9yM358eX
	TOKs3Gr1vO2LitEFL1rNb86Y7H8Y2oqx/8YMXMwAOcU4qJoHrKy/Mbo8kUxNJki1ek/9tp
	4Mcx4x8Tgab/tt/Gjdn15De7ZQfnN4oBlktTlHCh/eDZvlLAOgyWlD3jZ7mPs1IruYOLsS
	Gw8214EuOvz5+Jj9WmZeoxg/HOYIDB9h8VzrTU9CvONGaHM8CUy2Fr/MWvggyPEWCdYMoh
	N3A/9Wbfprcrsm1cuN08NXWIQP1nmvsbwiz4lIzF7rAkP3G3ih/8S5O0I1y0Pg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796762041; a=rsa-sha256;
	cv=none;
	b=ZSB2spGOGc1LafHtQq460kDYz/qK5je06cfK7S+4YkAnFbMAv/+2LsMEcbI+538qQMPAVP
	jCV6z+DY91IPDRrzh3YAdKAiPFGwjjveg+r2VIpSiKlkV+YQNC214d4ypdbStNGbPU7Wmr
	ugL7VlSgbAbHmDhe4NuPCKMT2vN2gPmUDmvFC51vtC9XdOJW1mAgfKBX7WsO/CWLpISV8s
	/BMkXxCrmPtGtnbtzzQZSJ4IlpYjluPfKtiBdayMy7BXk7PVEokh+9Si95NO/wPnWe75Ha
	eoYoQslyFRr30g87kKXh11vLRcK/X6bs2GFC590p5zj852sXB3K0jVvcMiGNEA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	stable@vger.kernel.org,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 13/33] can: isotp: do not send FC.OVFLW in listen mode
Date: Tue,  8 Dec 2026 21:30:20 +0100
Message-ID: <20261208203310.3507667-14-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208203310.3507667-1-mkl@pengutronix.de>
References: <20261208203310.3507667-1-mkl@pengutronix.de>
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

From: Oliver Hartkopp <socketcan@hartkopp.net>

isotp_rcv_ff() sends a FC with overflow status when the FF_DL exceeds
the receive buffer before CAN_ISOTP_LISTEN_MODE is checked. So a socket
in listen mode, which is intended to monitor the ISO-TP traffic
passively, sends a FC.OVFLW on the bus when a received FF exceeds its
receive buffer (max_pdu_size). This aborts the transfer between other
nodes using the same CAN IDs.

Move the listen mode check from the callers into isotp_send_fc() before
any state changes to cover all FC frames.

Fixes: e057dd3fc20f ("can: add ISO 15765-2:2016 transport protocol")
Cc: stable@vger.kernel.org
Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-4-9048c0f3919d@hartkopp.net
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 net/can/isotp.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index f8bf62ca1eb1..b4cbf56253bf 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -294,6 +294,10 @@ static int isotp_send_fc(struct sock *sk, int ae, u8 flowstatus)
 	struct isotp_sock *so = isotp_sk(sk);
 	int can_send_ret;
 
+	/* no creation of flow control frames in listen mode */
+	if (so->opt.flags & CAN_ISOTP_LISTEN_MODE)
+		return 0;
+
 	nskb = alloc_skb(so->ll.mtu, gfp_any());
 	if (!nskb)
 		return 1;
@@ -643,10 +647,6 @@ static int isotp_rcv_ff(struct sock *sk, struct canfd_frame *cf, int ae)
 	hrtimer_start(&so->rxtimer, ktime_set(ISOTP_FC_TIMEOUT, 0),
 		      HRTIMER_MODE_REL_SOFT);
 
-	/* no creation of flow control frames */
-	if (so->opt.flags & CAN_ISOTP_LISTEN_MODE)
-		return 0;
-
 	/* send our first FC frame */
 	isotp_send_fc(sk, ae, ISOTP_FC_CTS);
 	return 0;
@@ -744,10 +744,6 @@ static int isotp_rcv_cf(struct sock *sk, struct canfd_frame *cf, int ae,
 	if (!so->rxfc.bs || ++so->rx.bs < so->rxfc.bs)
 		return 0;
 
-	/* no creation of flow control frames */
-	if (so->opt.flags & CAN_ISOTP_LISTEN_MODE)
-		return 0;
-
 	/* we reached the specified blocksize so->rxfc.bs */
 	isotp_send_fc(sk, ae, ISOTP_FC_CTS);
 	return 0;
-- 
2.53.0

