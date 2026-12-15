Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340954;
	b=JPM2XObx2+xwSLmuBDpOsLQw3L5mXQ8mITDTT3XfgJVdzGGJE0dKT6eBFksuNywgNZLJ
	 FBfsA52VXpiVL8Jkq4SxNMIq5qg2VqQanaux+7WY4z8VINVlwwyZqxwx71EtztRoHB3a1
	 x1IETD1E0oJoDjudXfb7hDf1EVnx3jQMRwxGx397WotdTrOamdArNiesd4FBW1+eWR/hO
	 FC99Ps1XGC4ivLUYqAnq0Ui3UJSQeGwT+7qkAOj4f4lak8HZt2tCD+ZpZW2P9mi1B+5Xd
	 nyBHFoiKTbAORtbd5YRY0ERoLCxVSEgLZJyTpebEootaE1JIFcVi8KWXig1rqTpjMaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340954;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=nA/3artiVfMIklmfqFGh9lFnwrFbHkZ4T5ZUduVIJ8w=;
	b=ntb8PqkufgNkJ1m3oIxPGoixr//hyIGBfYyIwNgSbzMMQ24WqhHzHp2Cn5hFlAFu6rEx
	 IYk82ESdv4648lzQX6cUgRNsRyppqU0LD9qDlB55d7HE262bITMhRsQJ9BBDnmQAaBjBu
	 xdwZu4BEK+uJbOzWi+ySOAcHi084Tq7npgrxgI57ETfyXdbvNX+6qLMLrk6SUqC6mATlg
	 7YDLHlXPuKkmtdy7ccQsB8hMRjJwSEY4DtSkcgilz1z+GoH63BSw8KUObatg1jMLoWuMs
	 tCpjsSXLV5G7ia4ObaWHlnzwnldi67uSf5psXVQUg088ZC4zNEJBVHubPMnESRC14rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H4uduXQ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8ABE606A332
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:22:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H4uduXQ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2984D1F00936;
	Tue, 15 Dec 2026 13:22:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340954;
	bh=nA/3artiVfMIklmfqFGh9lFnwrFbHkZ4T5ZUduVIJ8w=;
	h=Subject:To:Cc:From:Date;
	b=H4uduXQ5v9ok8lr5ox3XnLRNNbQNHJjh29WZ2RfczbgSafcyYMU381uygur/XiuUY
	 uVOsowZdzT8PQRlpushn/jt/TR5Pri+v8+sZ+cNMcxd9ANihgkW7P8HcEiJCzbMTfO
	 KEB/tgt7BvOOi2qcvl5TItswxi+ddb13m+i/2szY=
Subject: FAILED: patch "[PATCH] can: isotp: reject socket options while a transfer is active" failed to apply to 6.1-stable tree
To: socketcan@hartkopp.net,mkl@pengutronix.de,sashiko-bot@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:15:52 +0100
Message-ID: <2026121552-unpledged-fang-a975@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x da0eaf6fd9bba61000508a4f84127e7c63b92861
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121552-unpledged-fang-a975@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From da0eaf6fd9bba61000508a4f84127e7c63b92861 Mon Sep 17 00:00:00 2001
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Fri, 20 Nov 2026 12:29:01 +0100
Subject: [PATCH] can: isotp: reject socket options while a transfer is active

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

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 0b7db1ead7a9..642fec500af9 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -1128,8 +1128,8 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 	struct can_skb_ext *csx;
 	struct net_device *dev;
 	struct canfd_frame *cf;
-	int ae = (so->opt.flags & CAN_ISOTP_EXTEND_ADDR) ? 1 : 0;
-	int wait_tx_done = (so->opt.flags & CAN_ISOTP_WAIT_TX_DONE) ? 1 : 0;
+	int ae;
+	int wait_tx_done;
 	s64 hrtimer_sec = ISOTP_ECHO_TIMEOUT;
 	struct hrtimer *tx_hrt = &so->echotimer;
 	u32 new_state = ISOTP_SENDING;
@@ -1188,6 +1188,10 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 		goto err_out_drop;
 	}
 
+	/* read the options after the claim of the transfer */
+	ae = (so->opt.flags & CAN_ISOTP_EXTEND_ADDR) ? 1 : 0;
+	wait_tx_done = (so->opt.flags & CAN_ISOTP_WAIT_TX_DONE) ? 1 : 0;
+
 	/* PDU size > default => try max_pdu_size */
 	if (size > so->tx.buflen && so->tx.buflen < max_pdu_size) {
 		u8 *newbuf = kmalloc(max_pdu_size, GFP_KERNEL);
@@ -1726,6 +1730,14 @@ static int isotp_setsockopt_locked(struct socket *sock, int optname,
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

