Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796626392;
	b=0eJNHQiHde+TmhGi6CGMrfEpPk1CMfqrlQnNQ6nXAU4zGQuq+YnfzDyDA9LAWRUnnU4j
	 tLj7J8enm1H0CuAog837ZzAzWq+OC1OjSmbU/lF7Jy4cSuK2UHkJ9jfkNeaUCtL9tF5PI
	 ZWVHRAO2fsQ7e3Db5Rl2E67AaXTqp+f1DwjTWWA3+UDUt+IUsuNYpe5A18cNHiORNHNLs
	 GP6HEY/N94Vwmav3Ujz1wepAaPKmAtEBYQ+1CrsBXk8TipkJByIpnbPRWFazMkuSg5pfS
	 CtBXLom1tSeAc0rXdwiXH4w8hb7bW685FcHsirNDWrzJ3EwTnejBIOKIqV/SoCYz0vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626392;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=cRvFa1nsTnqKwve3cRrp9coHOpO58+WeTpu9arGRs/Y=;
	b=focKtRJ+CFmkWLjvlENjtP/gxtrAjAZ9BkfN5/qLlGzuMjNntgRIYDTbmW6l6jJ78F3r
	 0fKhLLrWVi06QqSCKanBGRBiqgARbSd6011cowm43+D/POhnTv6Ixh7M07uchPOv5Hefe
	 FNcLE2pkLPJlrnSNB+vgxVl/LMyiwHmL8oYCXlhmDnvWQUY6GSe4Cm9Xgl471b4B1atPI
	 NN0zArCk0hx+3FAIvPixz8SQslDiV6U/rlD8hQP/GFYeiT+0ljfVsa8wbaxYQoVhCPA1n
	 OpUpdnfZiLfNFujKB5ZOCp5D+kPcokExy7xEES8a9bwPxWJMZXjRyzRj66/gzYb3YRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PCVdGYlD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B213606A680;
	Mon,  7 Dec 2026 06:53:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PCVdGYlD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796626391;
	b=tQ+SFM18XspEwCFerl8ToZ3ODy7G8gMzUUNHYPjNSpe+GZsj97req2aT5Ky5kKuQFiOT
	 I5PrugIvBuAFEj6GxvxQRPQAOlSDLOXJSGHOm+OfZrtkfcIda07nr75d+vUEWZcPPT6JA
	 VNbG/EUNOMpJWhV21gMKh6CQ1uBPrMx1OqlVMUFpDAj6FVouxCjNMdtAhiYszPE7b9nrq
	 27McWURCh2tmht/fn7vOJgiQtwir981Rd+64NmUmoKfRZaHiAgGgsOVxjzIcih6eZzN/l
	 ylgSRyawJutlFslbqPn4z2hs/P51zvaHHSZveN0QajEyA9636tMwyqo+dxQarOL8vMA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796626391;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=cRvFa1nsTnqKwve3cRrp9coHOpO58+WeTpu9arGRs/Y=;
	b=YHIZmCXLioITbKDk62AzJ1qv3mmjhICqV1cmks8H3FAy1d4c7elX85A3LdOXeI/DLBiB
	 SLV2hdbyAn43i9rsWgd2uoeW9R4Wpe6hoQR1QY6jaWXYJGOMKB2gxobo42Rb3JzfEwizA
	 Jw+t7a94BU2PtilkHgoAWGEVGQq5/8uWePW/Syh2WBtXvqe2BJ1QMDU3La7GnMU3m31eL
	 ob6A67GSiMIsc7LyawBFNYpmHTHswhQGxfeEOa7bnIzYs/0vHLwZIR4z2wpZ2tmjyIxsV
	 zNXuN00zMUTJmGrH6RifLYaWKJ1WBu0KcnoGyWsBLT+rR+i5IxLpgjtBQkKcNYDUQ0A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DF12D1F00A12;
	Mon,  7 Dec 2026 06:53:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796626391;
	bh=cRvFa1nsTnqKwve3cRrp9coHOpO58+WeTpu9arGRs/Y=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=PCVdGYlDCIXqsvsBYLIqydUZfnLxqAvb+AiR/b1li4adrM2VbXhFwytK2lhFCS/I8
	 Ch6Ce0YXqxfx8xGggbUeOTsX8XgRUAV6Wzo5uFEzkFmUJBXnxZGtHhUDRWALmmeDa5
	 RVrXi7mcOoazzcBAmQ8iolZ/n00mgKOMKc7blf6o9GfryL6dlJpjARZeQWYggcm3b1
	 4U62p5iYya5vvuG+nJW96Obnezlh7jVPp8gtQBwhdh7ouJbF/YNk7ELkqQm86V4bas
	 KYW2xopRQvSuTPtTY2HiMocFaHX1cXy/OtmfnhQfavcIAt5FcQjbprmIc0SQ17MRxz
	 7CPbEX7uOcdtw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6F2E250B0B;
	Mon,  7 Dec 2026 06:53:10 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: David Heidelberg <david@ixit.cz>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>
Cc: oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH net v2] nfc: rawsock: serialize sock->state and dev read in
 rawsock_sendmsg()
Date: Mon, 07 Dec 2026 14:53:08 +0800
Message-ID: <20261207065308.498-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796626388; l=2632;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=oYsN1r82hq0QwgecMCvj/nd+YaQdLB9u2EC8R/gHOtA=;
 b=DB/FRTFRpck6IRyrQKWLlNqCU0u6Fs1Flgk1+bjmjh57IFbh3Gn7nhLxiydXg3uPZTxpovR6l
 D2rr4O5Y2n4Asi0Dd/cbYAf8YIg9chdYrntBtukxvLIUH+er45jzoO+
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

rawsock_sendmsg() currently loads dev = nfc_rawsock(sk)->dev before
checking sock->state != SS_CONNECTED, without holding lock_sock(sk) or
using acquire/release ordering.

Meanwhile, rawsock_connect() sets nfc_rawsock(sk)->dev and transitions
sock->state to SS_CONNECTED under lock_sock(sk).  If an unprivileged
SOCK_SEQPACKET socket invokes connect() and sendmsg() concurrently on
two threads, rawsock_sendmsg() can read dev == NULL, then observe
sock->state == SS_CONNECTED and pass NULL into nfc_alloc_send_skb(),
dereferencing dev->tx_headroom and crashing the kernel.

Discovered during Sashiko AI review of a related rawsock patch series
and reproduced live in QEMU KVM on an unmodified kernel using
/dev/virtual_nci without delay injection:

  KASAN: null-ptr-deref in range [0x0000000000000590-0x0000000000000597]
  RIP: 0010:nfc_alloc_send_skb+0x35/0x1b0
  Call Trace:
   rawsock_sendmsg+0x15b/0x4d0
   __sys_sendto+0x36f/0x3c0

Acquire lock_sock(sk) around the sock->state check and dev load in
rawsock_sendmsg() (matching llcp_sock_sendmsg()), releasing the socket
lock before calling nfc_alloc_send_skb().

Verified fixed in QEMU KVM (KASAN, LOCKDEP, DEBUG_OBJECTS) across 400
concurrent connect()/sendmsg() race iterations (0 Oops, 0 warnings) and
tools/testing/selftests/nci/nci_dev (8/8 passed).

Fixes: 23b7869c0fd0 ("NFC: add the NFC socket raw protocol")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
Changes in v2:
- Resend with 8bit transfer encoding; v1 failed to apply because
  quoted-printable mangled 'if (skb == NULL)' into 'if (skb = NULL)'.
  No code changes from v1.

 net/nfc/rawsock.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/net/nfc/rawsock.c b/net/nfc/rawsock.c
index f7d7a59..61c08c6 100644
--- a/net/nfc/rawsock.c
+++ b/net/nfc/rawsock.c
@@ -216,7 +216,7 @@ static void rawsock_tx_work(struct work_struct *work)
 static int rawsock_sendmsg(struct socket *sock, struct msghdr *msg, size_t len)
 {
 	struct sock *sk = sock->sk;
-	struct nfc_dev *dev = nfc_rawsock(sk)->dev;
+	struct nfc_dev *dev;
 	struct sk_buff *skb;
 	int rc;
 
@@ -225,8 +225,13 @@ static int rawsock_sendmsg(struct socket *sock, struct msghdr *msg, size_t len)
 	if (msg->msg_namelen)
 		return -EOPNOTSUPP;
 
-	if (sock->state != SS_CONNECTED)
+	lock_sock(sk);
+	if (sock->state != SS_CONNECTED) {
+		release_sock(sk);
 		return -ENOTCONN;
+	}
+	dev = nfc_rawsock(sk)->dev;
+	release_sock(sk);
 
 	skb = nfc_alloc_send_skb(dev, sk, msg->msg_flags, len, &rc);
 	if (skb == NULL)
-- 
2.43.0



