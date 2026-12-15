Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360890;
	b=prfEBwLnR0Zr2bpSYuDktpJ1NV3v9lc1uqhaMynVzo3qfNsNRxyff3puF/f/eIkHsAwI
	 JW9LokGgyo2sRDnp8+17vhno94S0Gx/LxlNRQpjVB2bh4rRuOsWnvgpuWGQrDe//7J4HL
	 CrIEd2weZMvbNwIipNj+6tSUwlSp+pLkckQmX3OgireXQ+FxGeOAlBN4A3uD0WA0jhABV
	 rKI7UdSEII4nIKN7IRCw9OyneI2uk3PmtUhQFVOmkDCcIZ7cSay/OONaS7E7Dkp02zvnY
	 ot2kvAOXgyU1S6u4WJrAPyj9oqxohgZ6NCjPsLTUK6yBbUkDetxRUZx0C5vOs5eQw9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360890;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bu8yUf1ssvaO4H3YurynPnXdiRwbOIXT6nP+IMFgtE8=;
	b=ArXlcPinqpyYWSA2oBB2O+Bwu/7rmrRj/4409Z9s9TkLe5K9EAOH9d+xYpSEXRWuE8a/
	 xz7KHp0qi4To9KM8HeBq2EDIB/cIFlNzAV3tfBT554FDZ3aVCUqxmAox6PVrF6N2CA42N
	 kTkxQTKeOv/DGKzFtxhcNP2XDgTRBPajD7sSkVihcadjb6CdbljB34FLu9CBK+M3CA+Gi
	 eAa+k+/dYJO396hqfgQ5TqeTBEqgmwjypzGt2G9IT2O3kAKanR2bJkH0Me0klYNr+KHyW
	 g5bB9aRMaNDG6UWfwCh4SGODoBDUPZjujaJuyn/VX9I8oD51kG3wioCa9hu04wD94dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FoMqp4Dx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99417606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:54:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FoMqp4Dx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC1D61F00936;
	Tue, 15 Dec 2026 18:54:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360890;
	bh=bu8yUf1ssvaO4H3YurynPnXdiRwbOIXT6nP+IMFgtE8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FoMqp4DxeH9+q4wHsyZ1xqF1VXc4lk8yw4FhNZpwR2tYozeF6wL4WCJrFV+SvxV5q
	 7SedFaSXx0fycPE3Du1cf9Xf6o13n91oeDg0KMEPS8F8CTJT5nNm/Q4ggSOME6/27m
	 OC29XBSup6fAfLpEN8TiEZ2fRqlc8h6L6hb6Hw8UM6Mg4xoYTfiL9o6aU9yf2c3Pna
	 S747e9/ujccXlktCPP5mgLO4wfnziBYoXIf/x07VVK+7mcl5wfUp2qpt3sALetH5Pq
	 a+X36rawrnxibBGZLi9e+1gJHnTyHk3lxLQ9JHyEzlr9iQxQZriy5cOIga6GPztkBh
	 b8uABlMJVs/ug==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Oliver Hartkopp <socketcan@hartkopp.net>,
	Sashiko <sashiko-bot@kernel.org>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] can: isotp: reject socket options while a transfer is active
Date: Tue, 15 Dec 2026 13:54:48 -0500
Message-ID: <20261215185409.1484480-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121552-unpledged-fang-a975@gregkh>
References: <2026121552-unpledged-fang-a975@gregkh>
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

[ Upstream commit da0eaf6fd9bba61000508a4f84127e7c63b92861 ]

isotp_setsockopt_locked() only checks so->bound before it changes the
CAN_ISOTP socket options. When the bound CAN device is unregistered,
isotp_notify() clears so->bound, but a transmission or reception that
is already in progress is not stopped and may still be draining.

isotp_sendmsg() claims so->tx.state and rechecks so->bound. After that
it can block in sock_alloc_send_skb(), while the device is unregistered
and so->bound is cleared. A concurrent setsockopt() can then change
so->opt, so->ll and so->tx.ll_dl, before isotp_sendmsg() reads so->ll.mtu
and so->tx.ll_dl again to build the CAN frame for the skb that has been
allocated with the former so->ll.mtu.

isotp_bind() already rejects a new binding while so->tx.state or
so->rx.state are not ISOTP_IDLE for the same reason. Add this check to
isotp_setsockopt_locked() and return -EAGAIN, so the socket options can
only be changed when no transfer is active. As the transmission and
the reception always end by their timeouts at the latest, this state
is only temporary.

isotp_sendmsg() reads the CAN_ISOTP_EXTEND_ADDR and
CAN_ISOTP_WAIT_TX_DONE flags at its beginning, before the transfer is
claimed. Read them after the claim and the so->bound recheck instead,
so that all socket options used by isotp_sendmsg() are covered by this
check.

Fixes: e057dd3fc20f ("can: add ISO 15765-2:2016 transport protocol")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-d1d3ef49-c24e-4f3a-91ce-20f8fb222684
Cc: stable@vger.kernel.org
Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
Link: https://patch.msgid.link/20261120-can-bcmlock-memcg-v7-7-f6b84f5257b1@hartkopp.net
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
[ sashal: Placed the socket option reads before the MAX_MSG_LENGTH check instead of dynamic buffer allocation. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/can/isotp.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 36c3445e6fdd3..f8387b28536c9 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -1083,8 +1083,8 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 	struct sk_buff *skb;
 	struct net_device *dev;
 	struct canfd_frame *cf;
-	int ae = (so->opt.flags & CAN_ISOTP_EXTEND_ADDR) ? 1 : 0;
-	int wait_tx_done = (so->opt.flags & CAN_ISOTP_WAIT_TX_DONE) ? 1 : 0;
+	int ae;
+	int wait_tx_done;
 	s64 hrtimer_sec = ISOTP_ECHO_TIMEOUT;
 	struct hrtimer *tx_hrt = &so->echotimer;
 	u32 new_state = ISOTP_SENDING;
@@ -1143,6 +1143,10 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 		goto err_out_drop;
 	}
 
+	/* read the options after the claim of the transfer */
+	ae = (so->opt.flags & CAN_ISOTP_EXTEND_ADDR) ? 1 : 0;
+	wait_tx_done = (so->opt.flags & CAN_ISOTP_WAIT_TX_DONE) ? 1 : 0;
+
 	if (!size || size > MAX_MSG_LENGTH) {
 		err = -EINVAL;
 		goto err_out_drop;
@@ -1663,6 +1667,14 @@ static int isotp_setsockopt_locked(struct socket *sock, int optname,
 	if (so->bound)
 		return -EISCONN;
 
+	/* A transmission or reception that outlived a previous binding
+	 * (unbound by NETDEV_UNREGISTER) may still be draining and uses the
+	 * socket options, see isotp_bind().
+	 */
+	if (READ_ONCE(so->tx.state) != ISOTP_IDLE ||
+	    READ_ONCE(so->rx.state) != ISOTP_IDLE)
+		return -EAGAIN;
+
 	switch (optname) {
 	case CAN_ISOTP_OPTS:
 		memcpy(&so->opt, val, sizeof(so->opt));
-- 
2.53.0

