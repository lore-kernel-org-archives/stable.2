Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509098;
	b=3MUe9VxmUCWIltyVUw1Rkj/9ZxI/9V8Q7bdJ4XvMEq8cWyINWmER0ILwBhZ3yPEQFNNJ
	 7tCx3gzds57CxTY8i8uhYmMWIQSi9gDFFMJaj7neeK7TPGpTyKZ5KHt2fX89L4HvS2Vej
	 E+nC6voCYhwlbxH2XiAvwDOn9I/QZIr6ueKs6bXxtb7LF/Ck9NwFPnM2v9MzdZHtH5ipO
	 0sM9CpeEsJ+60dsoID1U9/qQqjubrNbu+0q2f/kN2O7+efFv9HSw0DUIAftsZROYuNpo1
	 awB0p4Xs26cW9aHE1nfnLFSrIfcl4EDbxX5s8JgwEYpAaEbPNMS3RQ5q8YbJ0R6RXyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nU1BWyjaJlqG62asIj0Gr2KMYMeuMMC3YrrUQkaJc/4=;
	b=IQyDbL+83B1WnZpCSDQo64imw287QYjhk0epspvsO0cEFNSUdoAUfr+/Guv+zVg2GMvs
	 Y4vooGy7KBi3A66wEI8wTy69lhMW1+2XMEKrxihSpUIWGE6u65u4YgCpyJz7zeb2HwLg7
	 ++98kVojxrIUpB7HtZDT5emXBcjGew4ZKyNwZoOCQkxTDG65YOzfxC6wz3AyNf7xKN9yH
	 1c6U66eNabRMK/EbtRlAOByh1a+rILYgqyIAmbkWVdwWZsMbNOHfJGMUiCz4X83xduW4P
	 wgvzYr4UmBC1XlsQHSjDfeebo85yh2kBMeQLTXgfeU+MEz/3/RXYMnKP3CRVufNbBbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="V/QAWlTN";
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7098606A335
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 01:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7098606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V/QAWlTN
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f720af013eso37303235ad.2
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 17:51:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798509097; x=1799113897; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nU1BWyjaJlqG62asIj0Gr2KMYMeuMMC3YrrUQkaJc/4=;
        b=V/QAWlTNpgPIOrErmikq6WQUW4BcouMIgNN7BicioG39PjnLv8IXnpAa/6awcJH7A5
         wF8g5oUhcNa+REENLoU5QEQikU/rplbKC1HTkbuukkfTEzcfn3ZLslKK95Dt753hQSCd
         J/QO5wYN569IdMMrCN+PTu6QSn8WqXKHDhbkGyGe1jpQkYANmMF5LNtzK6lh20zmjZ6n
         9lJ/DqyKAai7vPtFiDimXCcV9f3s2yv5XXe/z38VaopabprERFlBUXthuIS4QOxY2kym
         810W55husAGVpShEfDPYYa6nSnAjvHFvsdjP2M7PXOC7kHJZOzk0jlXkwflKQtmnV2Sc
         Icqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798509097; x=1799113897;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nU1BWyjaJlqG62asIj0Gr2KMYMeuMMC3YrrUQkaJc/4=;
        b=hJKFPMYqCO28wlhU68vaTJ6dY/GcOgdMhOTCV6J3U21VXpEHXgD7Kz8A/d+FbFjH0g
         HS/E/uuNIn1SWr8qUY4e7qkihNhObekNo023tqESEhGoesFYJMKu7sH+eydzrMWMmBGX
         zyFOwp3tdqmBeXF1wIjZ0ep0lappJfwagg1diUGdo47LeoEB8j74V1NIIKJoTzlM7k9y
         pQvcekLRrTrSnCccMzN4sQ37Fgnle16MNTyN4z+5NzD7bhaY+zRElkVWJn5A9VngIT2p
         xtHkJR94KBydvymD7E/jM9aR4t1nTMeGK+wY6K36yUy5tXs5AE3pTf3cgvjYFQM2NYyn
         jtBg==
X-Forwarded-Encrypted: i=1; AL+hErGkVuITJC24yIbL5nrdTLeBrDhjyNmh2ZFa1ptxW4xBA9GqmeDCDmJ7IY+fHEPdOvH18uNXr10=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDY9GvIPeoku5U441CtNan+TFCI6SbDEgGN0nmMTKVAbAPriad
	6HWw/b7Vcu9FhokdBjbUYdk2Y2BarFY6h7bvlKu3Ad27BCZ5W0I8+bICbwOIbQ==
X-Gm-Gg: AZFdTZcXvlkOcE+8tq82L7/Hwo/1kSIRO9lww/uKe5bgaERuvAzCafZPT0tMrNcddQH
	WQKcDP1c9jAlLx7EIMXjkI7SeVvzo2pFO+6QMC3tpV2XVbjLnUZRVAz/jqxcN97E1kYaohYbD0U
	wUbRD9E3yZ7a+oysSYObuyquqRGl9CSrrtjR0UfEsK/E3Lo+qkTbilve6DlDasc6MfBzaCtAZO8
	QsG+dbYz728oIeiytGDzl4ejBW+TI5z77e+Lpt6VUxAIBIiq6UVHZ5E5E2YSUoNoy8Xqn0hy3xH
	rPl9DJImh6PJ8ua7ebtaAcHYyTRIXglG9Kx3b/ZdTp9a3j8eQY9QmCfc21TcRlstIeAND4u2bp2
	JAZq57mpCiKQBCrkHZ2NjNZgQjhKuRLn4EvItRoRmYJ9DkUKcGLR6mYvacMH1rj5bbpRAAljPvv
	hty9IkHf/425cHlmlO0j9Sjcon7JlHIgpx7t7HASVl518bRm8Y2OM5dHQv56fbrh6dK7g3ccPmk
	kwd5n14vdnfCuXC1TscpBVSfvnuP3+cKfBGCe7g/6VBApeOgicmAmu6v7H3HxAt8CMcouksvmvX
	GJgee/wpCYzlJvUsXz6/6lb5374KFux9IG4DWoFJWHf+6ZX3yeO5W+MtOTyOlv2+IQ==
X-Received: by 2002:a17:902:e805:b0:2f7:3e9b:c634 with SMTP id d9443c01a7336-2f7721290ccmr149599685ad.36.1798509096979;
        Mon, 28 Dec 2026 17:51:36 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cbb5sm21660029b3a.38.2026.12.28.17.51.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:51:36 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] l2tp: fix use-after-free of the route and device in the reorder queue
Date: Tue, 29 Dec 2026 10:51:31 +0900
Message-ID: <20261229015131.152-1-sbfmt06@gmail.com>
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

The route of a received skb is usually not refcounted. It is only valid in
the RCU read-side section in which the skb is received. But an skb that
arrives too early stays in session->reorder_q until the missing one
arrives. The route can be freed in the meantime.

If the session socket is not bound to a PPP channel, pppol2tp_recv() then
calls sock_queue_rcv_skb(), and skb_dst_force() writes to the refcount of
the freed route:

  BUG: KASAN: slab-use-after-free in __sock_queue_rcv_skb+0x7d4/0xd90
  Write of size 4 at addr ff11000007d26a40 by task l2tp-reorder-ua/55
   __sock_queue_rcv_skb+0x7d4/0xd90
   sock_queue_rcv_skb_reason+0x2c/0x50
   pppol2tp_recv+0x15e/0x450
   l2tp_recv_common+0xa59/0x2200
   l2tp_udp_encap_recv+0x427/0xc00
   udp_queue_rcv_one_skb+0x6db/0xbc0

skb->dev is not refcounted either. A socket filter can read it after the
device is freed, and dev_forward_skb() uses it for l2tp_eth.

An unprivileged user can do this without any capability or namespace, if
another host sends the packets and the routes change in the meantime. A
new address on another interface is enough for that. In a user and network
namespace, the user can do all of this alone.

Drop the outer route, nothing needs it any more. Replace skb->dev with the
loopback device of the same netns, which stays until the tunnel is gone.
dev_forward_skb() still sees the right netns.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, on mainline
and 6.18.71.

Fixes: 9e9cb6221aa7 ("l2tp: fix userspace reception on plain L2TP sockets")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
The reproducer is not posted here, I send it to the maintainers separately.
 net/l2tp/l2tp_core.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/l2tp/l2tp_core.c b/net/l2tp/l2tp_core.c
index aec84c8893b..f70ff6a9afe 100644
--- a/net/l2tp/l2tp_core.c
+++ b/net/l2tp/l2tp_core.c
@@ -983,6 +983,12 @@ void l2tp_recv_common(struct l2tp_session *session, struct sk_buff *skb,
 	L2TP_SKB_CB(skb)->expires = jiffies +
 		(session->reorder_timeout ? session->reorder_timeout : HZ);
 
+	/* The outer route and the receiving device are not refcounted, and
+	 * can go away while skb waits in reorder_q.
+	 */
+	skb_dst_drop(skb);
+	skb->dev = tunnel->l2tp_net->loopback_dev;
+
 	/* Add packet to the session's receive queue. Reordering is done here, if
 	 * enabled. Saved L2TP protocol info is stored in skb->sb[].
 	 */
-- 
2.43.0

