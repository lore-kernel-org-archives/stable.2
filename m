Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552882;
	b=i4Fig4XNWDH/ver1fvkPNBpz2jxTIp8CZN+HYGFvUWBIol/7Z6nsjsSTgr4zPBi0EO/i
	 QAXCKURaZO7/o1LtmAHui0RNvoXWUV3OnHQ/A+i3YPt+BuzN4hz8tikaennq0sPKX2+Q+
	 k9f4kiAkQBisJI4CbGI3+rb0jyBsMkKro93MW36ZdJOSWzYN5gcH+sgbOaLpSnFXCGwci
	 CRbujQlHFe3B1U00TJXK+ltxwyfmVBWpJ1yDuLVFv6NNTTef9o1kdJ+YqXwDrPyY1nvJ4
	 XxZOs2+0dPy7sLD5LDGmr4N8Cn79mgAXeiReZLH9YfKaG+kChqJEZ+eEme/ZL3hI78w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=W0i8Ugv4VSM+mOanPUYDpCwruAp0liZcZqEu2fVnoNQ=;
	b=ykCyFgW3bzRUqTiVRgYm2ZIyhqZag8MPmxnQ1/ab5SYcU+rwynR8ktYpLpifpOFgBBJD
	 Kzdf1jTh0GZMtV0h7ZezhBsnQkPYs/pohyTrEX//32kbtgf5d3lY/aGEH3fMQdw1tQ73g
	 4WM4TG5CsI0x8hZm1EOS6EHAHPMu52BcjKruTmdqX7bMSBfJdmBqCIW6r6LZSVwT3Ow1A
	 UWiwiPG4/FRpCvWWC9Vj+2S4jSBKxsgxIi0zy1M6YO5krGh5Rn2WXzPs4rI+LSU7d02NC
	 bEsiYs8pllD06ene5aByEIafvR118WPYwIGbjwbA5cccfHnjTX7Jsc+XpD8R2wMkxZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GoDZa8oS;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74497606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 14:01:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74497606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GoDZa8oS
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f7a4fad4a4so32979155ad.1
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 06:01:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798552882; x=1799157682; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W0i8Ugv4VSM+mOanPUYDpCwruAp0liZcZqEu2fVnoNQ=;
        b=GoDZa8oS1XvcoSgPwfh9/R3H/cw1ZT+38VqmlsM0gFyls+yWh2N1VzQZ4JiK5z+xiE
         mEueVZ/G2gf+ZNXyecNjg/eB2sUnb5qhV1wDy1kwg77aed0XWozRvgA3WU5uRdRnIBLq
         pMZWZzqElGkHrcInL9vZfPtmEc4T8kc59heiX6uMIsepEIGsfHpBqjJ/bFufG1uxv5I9
         /pjCIM/KMJV5zxtGelbhBRwuixGedE/ql/UoZtTpWAnGfTMfaLvw11hQIG4S1nXwexIY
         gbPg/vy2HfAl+7I2uMNY04Fyh8w4IhFcffpQuZ4vW0fbA75o7ZWyJGjyf2i5dXxNs7Tf
         DzZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552882; x=1799157682;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W0i8Ugv4VSM+mOanPUYDpCwruAp0liZcZqEu2fVnoNQ=;
        b=nXuk79M7PqQpnKc3Rfz74h4pxF/dVD2lVrYArjOc7OdW9XXiEmMQu5SbLsOuZD4DhT
         U+eRUP2iEpEzU+n+JFrAY8rQUD/9VUu37p/WQ7eU/8+Os4zH+yAfjiL91ddSf7lxj/l7
         Qf9qrC2lG1v3wMxvJx5KH9rf2mZWqPz+iqSJBkd8UvqY/egkJQocmdpjirgJEuF90rET
         H0WR79Xa1xUB2cqoCg1UQiNFLgFj042AXSye4wihmeaNMPUuoMw4zYkFVsZBJ0KfT69f
         08vy8WD7lblnjgUOe7IMN0iFbdPEh2ezTjZDpkhwt+vjmXWKZnsWMDLOJ38fBX2jq2xE
         A6jw==
X-Forwarded-Encrypted: i=1; AL+hErHCqCghYtu5LNejB3dZIKS3DdBvTN/bBlYv0jeJG1gvohmHowXm+qyYIVmUJ45Xfd4X/d9M3t4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwQmWYUQeyUes/NTdbgniTSYm8/+MM3ZFFk+f+HyidRD4tQndn
	2q506LhVpQPNgXTU0EGCpSG6UifYCrV5LB03l9Mq2g5mXlAu4vwr9mDP
X-Gm-Gg: AZFdTZfsKM1uGsV5seXDLnvG7/Z1rjikOVz7B7CxMNQOViYGflb2V3+N0mRmllKB0Ft
	bUOariwqIFYn9Nx4tR2aJOy8gV/fWUbMt12JVskAOG2CRYYb+rxek3+KItxdcTVxg4R14daoOs8
	uDAkBR58W4fxNB1WFEpqdSyl51yjbD15Fu7+YRwEFjljVwSKgHLst+peDKHja0pvgL+UUq+ww9x
	Ne0lD+JuFumIQj5LBPF6cfoBSH346o5jrWhl+YmcELarnBtlsgXjEr+yFJ1753EIkOWDBi46js8
	3/tQu1J6MuK5kIUkglx/wonJ4xxFDk4tI5WYd8+sCw2nKIOF4gO0IGu1MjaJoFWWbBuIuoEWF9X
	LHlSUsuqieWpcy07b5thNdKd/npKfEECTfXOoMoJodlkIli6UReDXK1/h8BPzjray5j6hf9CQq2
	ZlQOOETTqG3iNCFffyKxWuUWVJ7z/RftGN0GXQY33zs8i4MXZYS2cnx3w0jjRa3dr4HkXtbkkjH
	NpNs10XWpIVeUxLRQlJS9IV0WV/+SmncDy0XItSLWy0fbT1BaNqRlX7Noh04Z7IM6jYCSmlbe8J
	sKdtiVL9ElpVivGAgj6daQB1rJsFqivyTFTzf+G2yJT+W20212X74LLPtp5PY0TM
X-Received: by 2002:a17:902:d4c4:b0:2ef:da34:7573 with SMTP id d9443c01a7336-2f765888986mr160486925ad.13.1798552881767;
        Tue, 29 Dec 2026 06:01:21 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59abee659sm203511345ad.46.2026.12.29.06.01.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:01:21 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Jay Vosburgh <jv@jvosburgh.net>
Cc: Hangbin Liu <hangbin.liu@linux.dev>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2] bonding: don't write to a missing Ethernet header
Date: Tue, 29 Dec 2026 23:01:15 +0900
Message-ID: <20261229140115.682-1-sbfmt06@gmail.com>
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

In balance-tlb and balance-alb mode, bond_do_alb_xmit() writes the address
of the slave to the source address in the packet, but nothing checks that
the packet has an Ethernet header.

act_mirred can redirect packets from a device without link layer header,
for example an ip6gre tunnel, to a bond. If the linear part of such a
packet has only a few bytes left before skb->end, the address is written to
struct skb_shared_info. It can overwrite nr_frags, and skb_release_data()
then releases whatever is in frags[], which is not initialized:

  BUG: kernel NULL pointer dereference, address: 0000000000000008
  RIP: 0010:skb_release_data+0xc8/0x200
   consume_skb
   dummy_xmit
   dev_hard_start_xmit
   __dev_queue_xmit
   bond_dev_queue_xmit
   bond_do_alb_xmit
   bond_tlb_xmit
   __bond_start_xmit
   bond_start_xmit
   dev_hard_start_xmit
   __dev_queue_xmit
   tcf_mirred_to_dev
  Kernel panic - not syncing: Fatal exception in interrupt

An unprivileged user can do this in a user and network namespace.

Drop packets that are too short for an Ethernet header, like other Ethernet
devices do. Check this before the slave is chosen, and not only before the
write: bond_xmit_tlb_slave_get() and bond_xmit_alb_slave_get() already read
the destination address from the Ethernet header.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, with KASAN
and with PREEMPT_RT: the reproducer does not crash the kernel anymore, and
ping still works over bonds in both modes, also as a bridge port.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
v2:
 - Explain why the check is before the slave is chosen (Hangbin Liu)
 - Remove the change to bond_handle_frame(). The receive side is fixed in
   act_mirred instead, for the bridge and for bonding: "net/sched:
   act_mirred: add an Ethernet header for Ethernet devices"
v1: https://lore.kernel.org/netdev/20261228115754.1007-1-sbfmt06@gmail.com/

 drivers/net/bonding/bond_alb.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/bonding/bond_alb.c b/drivers/net/bonding/bond_alb.c
index a5a0f19a2..6cec7148f 100644
--- a/drivers/net/bonding/bond_alb.c
+++ b/drivers/net/bonding/bond_alb.c
@@ -1437,6 +1437,9 @@ netdev_tx_t bond_tlb_xmit(struct sk_buff *skb, struct net_device *bond_dev)
 	struct bonding *bond = netdev_priv(bond_dev);
 	struct slave *tx_slave;
 
+	if (unlikely(!pskb_may_pull(skb, ETH_HLEN)))
+		return bond_tx_drop(bond_dev, skb);
+
 	tx_slave = bond_xmit_tlb_slave_get(bond, skb);
 	return bond_do_alb_xmit(skb, bond, tx_slave);
 }
@@ -1550,6 +1553,9 @@ netdev_tx_t bond_alb_xmit(struct sk_buff *skb, struct net_device *bond_dev)
 	struct bonding *bond = netdev_priv(bond_dev);
 	struct slave *tx_slave = NULL;
 
+	if (unlikely(!pskb_may_pull(skb, ETH_HLEN)))
+		return bond_tx_drop(bond_dev, skb);
+
 	tx_slave = bond_xmit_alb_slave_get(bond, skb);
 	return bond_do_alb_xmit(skb, bond, tx_slave);
 }
-- 
2.43.0

