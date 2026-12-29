Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509083;
	b=tEF1dUNyDhx1DZ3WVSLFrmniAKyWuDf17GvO7ZYwy5xhhC3Ckerjjgug7JQ6JFNNpgWD
	 /mI7J3ZtBh9QjgFEhzDtznjY0KIjCsJiQ6/m9NNavb+lJ0uPHoEMsO67ZkFexPCGPMlaT
	 7dQVIj66Sx6KdIyDrmQjJNN3hSS/GqO1ume80mI+pJUuYkNHsT+6Y4MmOJvTs1vnAfzUV
	 na/gLl15kDwu/c003Pvj0xdTMyGrv4NN355PuHq1jwdsQQwVDYClMevPZVFn3Vqbcy2Tl
	 772K1Tm2ypvmJjSvynOfTkAsfdWb+fOTvFwseVylMDJDJsnS/MmlPWGbOoh0vBjmzzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=THDCbdLYQCbF+6gTSKFga+OTld6CydU16f5VPjGbXsw=;
	b=Bp0GPDddFHmlzWShgQ0ssQ2HiyINGFmD+vKTGe1fjrod5+L2i0e+ytYPNo92brsIM33d
	 hBbn6G1urCIGcSU1lLP/OSSFhwzw6N7NtwS5l03sEMg7m5kyuy6z5D5XlNMD8Gv33vnHx
	 i965lUMIMHZ2K5mxXTRWhpxylI5dVstZjQGGAkK3SSic726dqAiMyamB0QQbRANWvrpnS
	 cJUsq2Fe8qIIbPTbjp+hkP5Hj1EU1FIPMNl88qqDjeKyckN8WJqfHeRSBk500ZzEGEB2y
	 zUC+T+ngfZxDOkVY3/DzB2xmCVNypHYPMm3uGIEFXLZEF2rQ9FPbmW4eCE/bu67KVUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jz1PpuVA;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75153606A335
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 01:51:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75153606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jz1PpuVA
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f8418cf993so4301375ad.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 17:51:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798509082; x=1799113882; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=THDCbdLYQCbF+6gTSKFga+OTld6CydU16f5VPjGbXsw=;
        b=jz1PpuVALrfYRAm0dHbbkRqDRGQV1VXAF6ROBZyEcXUKTGEAOAj+MWo8wgrPQ2S0Cg
         cgVq+gwRgU8xPWRGpIbZWkjHyvcVYnbASLCD67svzmscaLf09AvbXTvvi9nlhd0SIcx8
         yy/AOCNkht+OQ5grikWXnowoONuHhIJpw1v9dmThOh5yankdYHgvKGDmpIwose5DLsKU
         f6f0nJYcO2o7z8s60xyNINuvaRetfmDtpmVZdIYbZ9yWqbsMGLr4Gp0fb4l47iKQP3t2
         1HYmiwleRpAYm3dzztC0ad8TVoLES9sL1+y2puVyAFYmpEdx59a20VJ9UKNY1sx+dST3
         GqEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798509082; x=1799113882;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=THDCbdLYQCbF+6gTSKFga+OTld6CydU16f5VPjGbXsw=;
        b=LP8JNPpOvzMg+hWK+yDbhSFoOSNKEBG3TgUHYQJj+cy1Mi+IlOAkYfWpOlGHk/2w/g
         5l/fTEZcCtNL4HC7tOdcrQhO3yxMiUrzAP6ZhXAIlCv1xj0Duk669sZg9xfSOdcoNPwW
         /NjMGsdGlmtXfM82FtMwbnuyqqcliUfpac3OhjA3hTVXrnxnBkm1xb/B9nxYAI7I46Au
         0WndOSo8q8KWzrfNvow4Ei8fas/414rH8sBs6t4UG6s3zCyJDp+SpPughF10mPMdzK5o
         9gCMh+zEE91TubhCKNiXbe3ga4kxMGM0vMkdVH7ddX0JFyQQqAinB/TrpCibPMfHLQMV
         SqMg==
X-Forwarded-Encrypted: i=1; AL+hErEl83V9DkTUDalpWD7GqXbkJLaVzIJzGnuQ+zgmSz788hFfiZwXSNfyS30g8xXQ+eap06QLeO8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEAibZkuJui/0+7qnPJ4d5/g8ZytgfFt84W1tZ3iPXzHtvKGlp
	eCNw3/lxCfWrggrL0g8SH+gpKNvuUyaNIQiTlJVJKmeMp9jiv7j/IF6y
X-Gm-Gg: AZFdTZcXG/p45A2TvbOCGmKaoAxSMImb0HDp+wajpssBZhuKdNj56ffgSQeHYyEHJbv
	wBONJN3jWemHPsGsFTJRp8xOmt36Y+paLGqYuLYsGib1UFNOAuj8I3OqB1Q5ZVw9QQlZRvqofJe
	Wzr160lKmUhFIi2BD1ILOgeba1MaAPXJOUdG5SmH5lf5tMX6O+WBct7fc3QCSkrGT5yy6+XrZfZ
	fdzW+wqytgr9F9iYrcZupqXUKDDR+b9NKTk/17KeG1NNO9rdRVgLaYTwAsJtqqAITXa1A/LFsl6
	vddECiqjTEQ+LIFumtGbU//52pIknuleM1ky8TvFHNwGz7RezyUC+gwtmAaM3UMy2nUxlXw834k
	jvzH6UnFzbFVm026K/ySJAxlT+8C4ROG7+XRzlk+9UIZXYihH7XbmovpuHpIkVNieL9LtXmz14h
	eKjZQygdIAt/BmtRzUQVqixJNR+VcWe8Mfgbt7jDu/RJ+IswEJ066YnMfBtTTTyMQ54WiqjT5ff
	8lCBjG2y7sJK7vHvhyTJuvhR750Q4hOU/8vyrHO2ZakXUJ16m8cYkpBLSiEDRzwBnT3MXbzXZoG
	57zF2KhZ9NKLmr70TkCCNUJYZ7isecLv4uoiB1Qkd4EvLKXhCJW1KM/AhkJWsphT6g==
X-Received: by 2002:a17:903:3d07:b0:2f5:2098:999c with SMTP id d9443c01a7336-2f7722f8b43mr177993235ad.10.1798509081741;
        Mon, 28 Dec 2026 17:51:21 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7779d1692sm136934285ad.24.2026.12.28.17.51.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:51:21 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH ipsec] xfrm: espintcp: fix use-after-free of pages in espintcp_sendmsg()
Date: Tue, 29 Dec 2026 10:51:14 +0900
Message-ID: <20261229015114.84-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

espintcp_sendmsg() builds the message in ctx->partial. If sk_msg_alloc()
fails, it waits in sk_stream_wait_memory(), which drops the socket lock.
emsg->len is still 0 at that point, so another sendmsg() on the same
socket does not see that ctx->partial is in use. It builds and sends its
own message there.

If the first sendmsg() then fails, its error path frees the pages of the
second message. The second one can still be in tcp_sendmsg_locked(), which
also drops the lock while it waits, and continues with the freed pages:

  WARNING: net/core/skbuff.c:8123 at skb_splice_from_iter+0x38a/0x7c0
  CPU: 0 UID: 1000 PID: 65 Comm: espintcp-uaf Not tainted 7.4.0+
  Call Trace:
   tcp_sendmsg_locked+0x1af9/0x3830
   espintcp_sendskmsg_locked+0x1ef/0x2c0
   espintcp_push_msgs+0x242/0x330
   espintcp_sendmsg+0x4f4/0x610
   __sys_sendto+0x23c/0x3c0

The two senders can also mix up their data. By reading, a packet from
espintcp_push_skb() can get into the same conflict.

An unprivileged user can reach this without a namespace.

Set ctx->tx_running while the message is built, and check it in
espintcp_sendmsg() and espintcp_push_skb(). A second sender then gets
-ENOBUFS, as it already does when a message is partially sent.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, on mainline
and 6.18.71.

Fixes: e27cca96cd68 ("xfrm: add espintcp (RFC 8229)")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
The reproducer is not posted here, I send it to the maintainers separately.

 net/xfrm/espintcp.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/net/xfrm/espintcp.c b/net/xfrm/espintcp.c
index 8412dc8eeed..85c4e7f908a 100644
--- a/net/xfrm/espintcp.c
+++ b/net/xfrm/espintcp.c
@@ -294,7 +294,7 @@ int espintcp_push_skb(struct sock *sk, struct sk_buff *skb)
 
 	espintcp_push_msgs(sk, 0);
 
-	if (emsg->len) {
+	if (emsg->len || ctx->tx_running) {
 		kfree_skb(skb);
 		return -ENOBUFS;
 	}
@@ -339,11 +339,16 @@ static int espintcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t size)
 			err = -ENOBUFS;
 		goto unlock;
 	}
-	if (emsg->len) {
+	if (emsg->len || ctx->tx_running) {
 		err = -ENOBUFS;
 		goto unlock;
 	}
 
+	/* sk_stream_wait_memory() drops the socket lock, and emsg->len is not
+	 * set yet: keep other senders away from ctx->partial.
+	 */
+	ctx->tx_running = 1;
+
 	sk_msg_init(&emsg->skmsg);
 	while (1) {
 		/* only -ENOMEM is possible since we don't coalesce */
@@ -377,6 +382,7 @@ static int espintcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t size)
 
 	tcp_rate_check_app_limited(sk);
 
+	ctx->tx_running = 0;
 	err = espintcp_push_msgs(sk, msg->msg_flags & MSG_DONTWAIT);
 	/* this message could be partially sent, keep it */
 
@@ -387,6 +393,7 @@ static int espintcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t size)
 fail:
 	sk_msg_free(sk, &emsg->skmsg);
 	memset(emsg, 0, sizeof(*emsg));
+	ctx->tx_running = 0;
 unlock:
 	release_sock(sk);
 	return err;
-- 
2.43.0

