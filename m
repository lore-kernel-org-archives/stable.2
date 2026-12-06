Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796555343;
	b=0KOeAqVt6Pq6v6QDFgpiDM56Legp+XAOHHqSScGDaZi5q+W1Sk0Yf2Uxzsx3LpHfEhNe
	 Fj7hR7QJ0O8EoMgONhbxP18IFkmAm4q4TfFtBNfltFHfNateoGi86jAZDUmg67Y47scqm
	 7NUkqq2oHrrrdahH/r353WFXcz351bw1ZoehGWdOCYov9zLDY9NNp2zX3ihoBW1oQxMk1
	 w+QoQGL57663BIeLo3ucHO0Nhir1QsruQBH1jn9YYYfRsBxVqQs6sd4gKm7nlNFTQu7d5
	 CGcWVOT6P5IEJkuWtVH89w7e4H7xWBYd2uFrpJrIGr903KKmcfA5e+cBJJnZv70X87g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555343;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=+hQ6M0dkxcp+ZKWy+pU7bl/UQM8OQWv9v0pLuB0VR8w=;
	b=5Vwy7XWJLS+Fw/EX/KIBwEaXpLBqOGvSMnRJGCaxvUImcIgfLBoe8MHN0u/tvLdY75k1
	 sqlAtlHT44MmAuAT5WxK1Jntp241i4BZVuEPRxX4ya3AkFePe+JsaHFCuHDBjXLzkloPa
	 x3IlzPyRuiPBpaVwY/idL0yO2VXgnVu4P9SavZdgumSpb/mnyIWSp6I6YvSkE/Awzqis0
	 9ryOqWd7vxn3WlsI6dsR4L3EQRa4+xDObgO3CJORY94yfSd5tsSk2s7kWVjcprxZqsG/N
	 5FdvvNQMFS29MbSzszpsrKN90MZwGlesezOe4gbgg9bdh+1XTLVanm3iZmuo7+oi87g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=isLFxWXT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64054606A322;
	Sun,  6 Dec 2026 11:09:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=isLFxWXT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796555342;
	b=TA4ENYfLmgbbHa6QQmUEG0714DgQO67ISOlTkLr2Frt/vJfYRixEueDpRUu8x/eb7Obo
	 SQqeBj5REIMlYeur1pv9lubMY0QYzehtbGazLp95V4mN9MDZT3whRkUuGVL1/vk1UDKTc
	 z4ysmgDz61HleO0Hxxc7NY8XbJWATt8ZQCC3EIUgYWhm+ZW4SmHe7ZsQeH4NgX9BIME7y
	 mdKsH6dsOfx9ZWbdMtv8d/zhDkggUtv9ynMsn+2wNn7TVTkW3iyyoYXVKhZStHrwIAT+v
	 kN4v5Hrk1mlF8/rv3cqIdcHu//YUlS573C3fRGmrd1UhrCs5DVLrIWFv4sjkvSxCuxg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796555342;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=+hQ6M0dkxcp+ZKWy+pU7bl/UQM8OQWv9v0pLuB0VR8w=;
	b=qDGFJdCvhkhKRkUeUsONTLhU6v9dJAD7/gBin+t0wK7/kIuopn2v0ooB7Gx2NMy/6s54
	 mz7yDGroK6X/K/bQmNXTzDrrVUJAHb4tIagWIKZmEDPTjgSwTkUMYf3E23Lmx4wJ7DciY
	 xQEihd7XCNeSq3TJ7NF8Ua73YzhNIqCevNsVqkd2k992rTq/7zItU/yQ+XhszgqyCzN2k
	 9D/oqjdqjslzgt3+JyOHe6/iXzX4aqa6qo1Yz1esuurD31+Pnxs80d32p4qF1yRBbNVpY
	 Lthv/RBf6zsVNHfMcbf05EBXxnJhPK3UCFsApcGO8qo+uUUXyo1rK5eDO8hcx52jg/g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6D8041F0093B;
	Sun,  6 Dec 2026 11:09:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796555342;
	bh=+hQ6M0dkxcp+ZKWy+pU7bl/UQM8OQWv9v0pLuB0VR8w=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=isLFxWXT1euQCQe3YBLdrDYYgMJCeY92dfb+cfzXw3PCoMfRD4jKszpZYHJ0wjEw3
	 D4uUexLzgb6xK+WIkhi5ZwQ/UpVgIb9FkFj+O7s0l9hc8Cr7q/U1UjrS15mlk42GZM
	 PuDAIxBpFvfLM0BHXtXazP1Swto67nOXhaoeOHnN/AX3IjHXh3Gb0OdaAqaXLy3j/C
	 59XDVSjNFDk3yxxYUf4wYN+4VZ9D14EOH5PrhV/NoCnv6l9g6rJQsQh4oiisso5kZ1
	 ETNDGwNCa76zoarDo93PPuGMz6+e0Dk3vKCmwr7aFf7HW78hWHzKfWH3AxMYnzaWLl
	 4bkA02HI4Nj4A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BF61150724;
	Sun,  6 Dec 2026 11:09:01 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: David Heidelberg <david@ixit.cz>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>
Cc: oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH net] nfc: rawsock: serialize sock->state and dev read in
 rawsock_sendmsg()
Date: Sun, 06 Dec 2026 11:08:59 -0000
Message-ID: <20261206110859.377-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796555339; l=2449;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=Lbqqm8X+IeH/qSHkLFyirG4DGwqjETjjZwtF4GKrEmE=;
 b=IjSyhc83n6D4jdvheqJhS7yO98uHx2SdQRV6c3Mv0UF4QRHW456t/XMHmMDEcTHM+KO1M14si
 Nwxyz5NYn/nABIz+wbmkgjmjYYuNysMk7ogLZS9lNTgbZWOsfXokgLw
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
two threads, rawsock_sendmsg() can read dev = NULL, then observe
sock->state = SS_CONNECTED and pass NULL into nfc_alloc_send_skb(),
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
 	if (skb = NULL)
-- 
2.43.0



