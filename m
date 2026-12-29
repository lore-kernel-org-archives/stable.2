Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509150;
	b=DqATgIa5YdI4Z9a/tYvgeCbPjjLy34bUaLBSQe8PBH6iYFb+fQfjlPBZ5q+1LSsFH9Tx
	 I0J9mSNpZAaXwqCCi9V6UhD5cSJq4Imz+4F676ICsknhqntFncEhggCB4+JK3SVwh+OuQ
	 1uGe3Bem+pwAe9PvM6aerbfrKwSeLgzA60dB3asENTNKrmqc7OIB4PkhgtwV0f1tDV9DK
	 1ifgcqDzYUAmvD4s2tAFBi0j3x5YkljwE7IA77mxs02270ezKDAzfq9BOzf6Aalbsor2+
	 6aWV1jFfCprYEHjy8e192Y/Iivooui3dCVvt598W4umdlXCxQBQ0+P+BOrPcyyU9Z9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AwFVH30PESufwCidKh1QAdVCmIeGFD3sUKJGsHi96Hg=;
	b=V28FpsYEwFWbZsPKI/Er/P4dsWFEqXhCq+/IvibxToPym1qWimipQ1Qhu+rr0HPs/Zwg
	 DBTbWqmxTf4QWh2pi57FgfXOHmfsuKDBOeGnJE4ioXldRu5pdqLfxz73GIj23/+cXS2kd
	 KmhKdFXZldK4FSnfe7ebnYnd020YuQ6lpyrxoHBy46EeO45cMcHv+WGBdK7pf7AsEkg5w
	 9/Gi5ai4RMQ/0L8DIEZNYsq9STagXQGgJBVJbFQnfh+C1tu3gr08Xgnidhpop7imNHs8z
	 CcRJGdB6oxFIRwaFbhPbLF+hKesiYBCsMPxjWAq8JlbaHS4A2ChdBAuedG+8SMJr6eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Evk8SMFb;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59919606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 01:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59919606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Evk8SMFb
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso3911220b3a.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 17:52:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798509150; x=1799113950; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AwFVH30PESufwCidKh1QAdVCmIeGFD3sUKJGsHi96Hg=;
        b=Evk8SMFbY2Cax29u/YdH3GXEJSEN5SAKnhr1d3ZQWTQgCU+4yFsdBxGGySSvOLH9V2
         8k/abUJqRwdOQQY+h7ybiLNUGUC7YYENW41CPiab1RRC8+mvJcZ4yUsBmGF61GX3Xrkg
         TmWnVrB7zuFbzt+vYXUxaqd/wFJguXWjZogb7A8MOEEVFmWZ9fRFnuQqotDLsxe2gNpC
         50AnqjJ0TjVkIFp+qLyUxG0ae1terFy8MH8T673MmrQJpNF9trOZrxBQ0va3VdASvePt
         znTeEbiJh04xVmC1cguOi7nf/w30oQnAvSnaAZw5i0h4U7GdSvkndjP3x5VGxMYWfnmf
         2NHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798509150; x=1799113950;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AwFVH30PESufwCidKh1QAdVCmIeGFD3sUKJGsHi96Hg=;
        b=aIBRoOzpb9oZN//MuvFmAo4Cbv5cp2o+OeJYgJ+fKUMSCGkSRkau/ZO1wjZz2BknoA
         cQZvhbMmam3BJ//xN1Wgs9svwh9yx0B9ZYu2fMHtiHZyTu2PDZVxQMAYIeHCZVZQpjKF
         BDFiWS4a5o+KSnt0gjb05Tok9gI6VaF9IJp9tUJFCea3P79fqy4ifLmCaK83GDR+DodA
         LZB+y0Z7KNQdy3qyktO9lgozg6TD93mLF1BHwV3QIqHs4vrPXjpy7DciaPb8WRrH+HyB
         Y6M1QukkYyb71/qBAW2HE1u1rgaSc3SoNoUhgDX0q8KOh7glWgq/o4l4dbBlKqNUg+P4
         z0dQ==
X-Forwarded-Encrypted: i=1; AL+hErHZJzT91cGM+vOkuyM5OJnhLqPfD4gggAUZA4QvhSZA7yi/16UJvdtltHZ+4StwOse+KnROh+U=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2FC7VnxOe6Pg50CeCxduz8cTGJ/OiCkAdbkl5ngjfiEDrSmIg
	5tcf3x1kwZ0dD74PBOVeujCey3ieW6s+1QTJ/W8AYK3QKmf96YDCjYIr
X-Gm-Gg: AZFdTZdFMPkHyr3OpRWal8EItHca5SX2sWFPQsB05yJusuYz79z1NgWeP+7eA0468XU
	6mKbN2ttJaokUhO/jo/euTeiJXPCIUId7jiAkBQccj6qlkJTKB8TRAbtrhef390dLsUtL92dZBt
	6ZUCxr35vreYYoi9nPS5zYoYjOGuzf5ymVUp9ZqoAZMZ1Is1GXorO6Z/zZgJLC9scRkWyUdBWo9
	GIoGFNULf3jDW14NmAo/PPj5ZvbENoBLZOrhjB7rvly9NceLAjcFCqHpbn3eh8XmGxCsxjXyJ16
	I9iC/uw0Upwh6DxCGeRNdlzCWHBUgq699QZTobWw1Mo0mwFli2Re7f23AthnMQrXDQNjNwYVOkR
	+mzBpHhvLau5gGtA5nUMHbYSDRsJ1F0FS8h2VXuSFU8gwP1v4D3/Ds6z/vAHrJZl+Ccq7yWquDn
	TIKJqyfaDomqCGAzoOUZH+/hyZDR7JEcURTM2WoItXoZERiSDsrqffVN5nZ/O9axrKZ9KJuHcH8
	T41igm5VMRuu6CEh5Ldii2bHJYMpWLFGdQleOuJbx01R4ovBHebbVWBao1ofzZzfQRW9KxPUcHH
	3YMIVSEe+4b+IDw9Y9qejh9xNGPWahlpOvKysr30FfDykOPQi4iDQ92LbjqYTGN8kQ==
X-Received: by 2002:a17:90b:380c:b0:3bc:3119:10f9 with SMTP id 98e67ed59e1d1-3bc311914d4mr9114532a91.0.1798509149655;
        Mon, 28 Dec 2026 17:52:29 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b5c49esm50038407a91.16.2026.12.28.17.52.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:52:29 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Jon Maloy <jmaloy@redhat.com>,
	Tung Quang Nguyen <tung.quang.nguyen@est.tech>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	tipc-discussion@lists.sourceforge.net,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] tipc: orphan packets that arrive from a device
Date: Tue, 29 Dec 2026 10:52:23 +0900
Message-ID: <20261229015223.359-1-sbfmt06@gmail.com>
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

A packet from veth can still be charged to the socket that sent it, for
example an AF_PACKET socket, when it reaches TIPC. TIPC keeps the reference
and tipc_buf_append() then breaks the accounting of that socket. It adds
the truesize of each fragment to the first one, but the fragments in the
frag list stay charged to the socket as well.

When the message is put in the receive queue of a TIPC socket, the first
fragment is orphaned and uncharges the whole message. If the sending socket
is closed after that, it is freed. The other fragments still point to it.
When the message is read, sock_wfree() calls sk->sk_write_space() from the
freed socket and writes to its sk_wmem_alloc:

  BUG: KASAN: slab-use-after-free in sock_wfree+0x15b/0x580
  Write of size 4 at addr ff1100000895c294 by task tipc-frag-uaf/61
   sock_wfree+0x15b/0x580
   skb_release_head_state+0x72/0x2a0
   kfree_skb_list_reason+0x1c4/0x700
   skb_release_data+0x44f/0x5f0
   sk_skb_reason_drop+0x105/0x430
   tipc_recvmsg+0x571/0xde0

If the tipc module is loaded, an unprivileged user can do this in a user
and network namespace.

Drop the reference to the sending socket when TIPC gets the packet, as
ip_rcv() does.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, on mainline
and 6.18.71.

Fixes: 9c4c325252c5 ("skbuff: preserve sock reference when scrubbing the skb.")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
The reproducer is not posted here, I send it to the maintainers separately.
 net/tipc/bearer.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/tipc/bearer.c b/net/tipc/bearer.c
index bad8a513d91..faedbe6a82f 100644
--- a/net/tipc/bearer.c
+++ b/net/tipc/bearer.c
@@ -716,6 +716,10 @@ static int tipc_l2_rcv_msg(struct sk_buff *skb, struct net_device *dev,
 		rcu_dereference(orig_dev->tipc_ptr);
 	if (likely(b && test_bit(0, &b->up) &&
 		   (skb->pkt_type <= PACKET_MULTICAST))) {
+		/* A packet from veth can still be charged to the sender.
+		 * Reassembly changes the truesize and would break that.
+		 */
+		skb_orphan(skb);
 		skb_mark_not_on_list(skb);
 		TIPC_SKB_CB(skb)->flags = 0;
 		tipc_rcv(dev_net(b->pt.dev), skb, b);
-- 
2.43.0

