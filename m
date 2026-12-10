Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796895141;
	b=3ItCDVkVT93DM2m96pzAgVM/kQYlPVE7VDrGkRKVVxvfpo7DrTFLrPDkkFueSzyh6M+0
	 0rfDjMutSiSXIlWK+VwnyCtE4DhPu1GQfBKzcE7sezR8UrixtMnzsEJXv0mmR6TW1NqZk
	 issP+kBl6Zddsz+zMIXHMeXPbEA2eTTGFMisCm27+5QC6g2W9y3hg0y7YZXIW3sROOFww
	 3TQ+KptRPa9EbJYcVBUTfTUPI/5bRVBXub6CVfXT6KcNlXfvqeGiFW/QefAoXWux0vmY/
	 F4nCH7s7A2Z1Mbkl0DMEDfwUOzxFYfFjheFlBsTjLDROUdyXnWZd2zrVdGGCdQF/Oyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895141;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FswIV104r3mKdWHrTmOc2NAINEs48BRkqpwwc/XhW34=;
	b=NCAPfRxfajN26Ou9XFqblUuyyl+0e3kM610/8h/TmykBoBHNuL+R5XzYEk31lL2EpesH
	 5HUDChwbmt+B/VcuSMFA5u9luUmeE+zLAyH0n2BT3r+t5g8Mq5dzYT8jbw3T4Zq+4pstT
	 g8/Q26yH1Bs1Nrg4i26v1N4//RL9IE3GAIX6QInCN3m5BUSbuNU2cJegpeQuki+yBXCl0
	 b5X0xIxDz7w476x6nhCwUGTqSOQhgVKmfIg9wCbwZ8Osqws67Bgai/Ip+rf6ybel/E9wu
	 t7ORwDOHCbTuXMm/nRqi3HeE8AHDTgcFDyc0Rn6bhb2IaLqqReo7gRG1274+ErGAxcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="KkAS0Ma/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A0E606A6B5;
	Thu, 10 Dec 2026 09:32:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3A0E606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=KkAS0Ma/
Received: from pengutronix.de (p20030102af17cb009256b99205af552d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9256:b992:5af:552d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 14589205C73;
	Thu, 10 Dec 2026 10:32:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895136;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FswIV104r3mKdWHrTmOc2NAINEs48BRkqpwwc/XhW34=;
	b=KkAS0Ma/yWDmsQLMFMMdb+b8fbDr9Th8sSk4vqd9ALy1x++App5BCx0h6MBf6avzwWJs5i
	JJ6LCcdwesmsQFeSB8c//zouEoZdpbwtMdZelRVMyCQzxb2VmVmmjasUeJyv0+uvyLW46Q
	urD7ji5PhCjbsDgGmskBdYzYaIt/zG5RonwzefudX3e5aPTzaZd2S6ZGf85jxt6vUWok/Z
	WfI/OI6ofG4UjvqJcmMmzb1/zRXRqkATMRUDG0r7dXGEnWxytHcxq7gmUgCIK1Vp/yV3jS
	Tz8hUf9FWkM2877kOLAbCR3SN65iNagVuvriDUpL3Lp08acwv1K7Ui+cWN81gA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895136;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FswIV104r3mKdWHrTmOc2NAINEs48BRkqpwwc/XhW34=;
	b=U5b3gMlnjjMB2bhk14sd/cBB4WvZ+SW1+29+jnre0h70ax3YlyZXW2xXGZbVMY1tzCNpse
	IKwOIyZByYg6D16rsowskQ5D336OsfXcBiLdpDdRjK7Ase1sPR7gmorfNghe/EMl4yJMFO
	G5n2hYSBHVvi8oYJkMmDYRlIAQMw8bCERoqdwEwkUqkoeVLnzCP/XQwlzSiDqlvheQYRR/
	UsFW7XOEnLNKYPubseD6HpGZ/BLRpJQ2kQhyC3HOJveojD2pWVpzUBGW+NZWexFT9UzY+g
	XnMtl+G9EGQ2hLvFBxA3VZasntgFaZ3rcwQEpwUsrpCC2HIg+6oD0pdM/35IGg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796895136; a=rsa-sha256;
	cv=none;
	b=VIQHNGNNXswKbn3iq31e9LNK2X4r7q1zhp/j3t8cy1NNmg2xyd7UQ26iPDsJfmxLdZ3Gkw
	Yi7jTyoPConoSLdrnbO4V5a2GBDXuX9enIOJCdY4HeL5UAXvgoR/GGqHOwS1vklkVQny12
	Dn97MMz5xRaDLgxR+xFBDeq9ASDtG3uEMKyX+S8QfS5PdRrjIuTinS0s4Arm2q/YvPDP4w
	vFtgoFGLJWFNhzBCYsId5nPB7RoHHnLl/2P+0q789Uz2Bucf5WbgzVFLqvJZUSPP1I1FaZ
	otA9VtJBAeiTS+bvWM6bRexbXiSeQkOKv/j836+PeLzBbMG5XHH3im8dSEzZTg==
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
Date: Thu, 10 Dec 2026 10:27:45 +0100
Message-ID: <20261210093211.3771009-14-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210093211.3771009-1-mkl@pengutronix.de>
References: <20261210093211.3771009-1-mkl@pengutronix.de>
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

