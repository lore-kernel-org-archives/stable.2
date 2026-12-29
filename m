Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552876;
	b=sgErMzpkV15yzEoSwlKUjR4WENO//JmU6PyTfHlnXNOFEGp6aCYHULZD//hu9BApAMQp
	 0kJ5Ug5/1kG8S4LUXEXRMF7msxWrjIG9cjBOXL6oMK/7RVGISqsv1ZwdnGFE0qkFZK5FZ
	 txJHuq6HBaU+NjjenYS1tUrZhjscQw1v5NvILhzUgVBZNVB0lIB9GrUsM40KiKy5lPT/L
	 vD7pkntEL0QUYCowkThu2bnVEvKoXptz5NHcqRdUh93VywEIzA9x8rZ7UKqFHfvcAqWVe
	 L4198f5N7z5CWb9ebgsTvWuUiEHR+w/ImuoA1iyy4qZCe5bK2RDKaw8OWjRCT2abKnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SWs5viHWiABjD1WWDi1A3AAdK9Im6ia9ZL6F1wUus0s=;
	b=a8MxGls+SVjKQTgWMzPZ9FbjM3FLtMuC99Rdv/QggQUXuBqociomhKfqzsm8bswClywJ
	 jD0f9VypXMCqr4R79Z55eW7cZoB5xiqIKDjpXGhJyIKq18VHFCTbBLagdOETbxanRYGxj
	 C2l8MWCK26TgDh6PL38L1pUtA7UmJcDcT+35EehjfqdB4BRRI41MaXimqdeX9ZiORQByo
	 OoabkrTHTkzgqILkUtY6fkomZJzCjOQyA7c3pZDqd8K50PrIMz3PHsFRcs0L1OuTj86Ib
	 8g6VfnYzOh3r0xIXJsZILR7XZ5gbv8fKx1uJkrVpP3J1K+JsSPSX7JXvhMhv3ugUJNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fxFaZUrl;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC226606A335
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 14:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC226606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fxFaZUrl
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce3f051738eso3703695a12.2
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 06:01:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798552874; x=1799157674; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SWs5viHWiABjD1WWDi1A3AAdK9Im6ia9ZL6F1wUus0s=;
        b=fxFaZUrl3nUpTyvyJShhKDyl/xG0jCetshZxgYo3VGEHW4e/GzuD4S0nvApXN30Wkw
         bSpXsxw7HHjQfDRwjYUFJaD7PCeDStEVFd1889atpyQfvwuYEEdWnX8mKT24cm3pDYHx
         YfItr3vtoZ8DGdiHcL4ax1sQUbeWfePUUWJy7ujrWiWjcGUP+Lbywf+dQWen8bkDUCRB
         ykS+7kV7mm+nW/p2u04EU/UXZ3gdlqk7ugVBPPQZW2UDZ6m3xpqJ9OS4bYpuHc+xIPRH
         vHUfJHvph6/CCTOFyCDvzCJCyeNkYRsnbL3spgtE9sddwn7evECn0HQOJ0E5gJPvkKBm
         mQjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552874; x=1799157674;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SWs5viHWiABjD1WWDi1A3AAdK9Im6ia9ZL6F1wUus0s=;
        b=UUOKaNGa4DLaaUK1UtzGRURUz3EOP+dWPFj6SwCXKqwfuq8voR9LsCDKCKJgpqWxE0
         wfTa2aJAxuHeQHuLkcfbyCMuIXnhk4IWtSbLT6y0suPkNF6Y5R3OIXRQ0N3SNWgAs0e9
         vi03JLtwFIXZTnhsQOtjRUPsRjvsxz9KjO019O/x/pvnL2d4zAn0V75nuyyZkE4fmL1g
         kfkarFEOB4ZRZqWYGKmZnYp3xAyOx2/yUNh5HDWF0Rjr+ffTZyHbuPmaMs8cHy+K0f6I
         v1SxB5rWSAYLiplTLAq3KUm4/NmrCXz4OAP3A43VeH5blo9ktGZIl3ZOJaq9+gJLu8UQ
         6xbA==
X-Forwarded-Encrypted: i=1; AL+hErHSDJisq6OgFGBcA1FQaUnbVLOcTxZrDiXtGMYzAWmDL99PgVmcFADhuEX9Ntrje8o1iDWNkf4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnnw5wlTRC3+e2S/Ag+dLD4mbmVfPBaWnlcFvXottpi8PT5Nmf
	i4Ep8U+xBBHJxFh5DnGSBbmU4RfKCx4ArIILx1CY0AL053uCNmO5MlYWmc/b6Q==
X-Gm-Gg: AZFdTZe0e1041F2Pb5k2CYUJ/KeEDnhUP4n7wuwlKhiavoVM5fUdhMkFMR3e4lfNG7b
	h/KyBW3FeMPUyUA0tnoU3a0WXxohjG1QSdtiL8J5fTXswaymairuWkOR7LHeOdw4VUnbOunV0QU
	tPhaj92WoaTWPmMcUCT+QGafcpou5ylGUSfLpQMLog/V2RsGE1VtJBNvz2uGt+JvR+lYCNBvBxj
	4bp8KV5f2eE4Wr0/5xA6h15E674FGLB1ueacODYqBfNWKCykzozFjabAFef70xoEz3dAeSIhKgu
	xBAfVxsyTQ/nJU6vXEL+xDwS9zqhf2CHghIAZFHVSUln7f+BgZpt3eVWHYXNsgi26fM6awedYWM
	28IryCiQJVOZ9D+vxTmTuFWkAX/YP5nKvpu9VIXj2GYi7+kkyPSB45Ts8HbogZ6V2wwQgJpKUgi
	R5MaMs5Kw4TIBJMc4pkQhwdsITw5aWuTqKYFk5OYTzd/U3gudXmcscWAaoJLA6U2dCS3I0UC+WD
	wov7Ml0/XpCgPGyjOjB3q/sTUR8nkLP0PYJ4bNCNNB6+mH2/3yfrYhfhDrzVbAEY78BpujcYgkC
	CdiIR4LNXOLeWSR2o0MpqGInhheBNXlxXL6h6vaSKnSkUdkyu/C561kIp3dnCBiW
X-Received: by 2002:a05:6a21:918f:b0:430:f67:f72b with SMTP id adf61e73a8af0-430dca37bd0mr21321942637.21.1798552874176;
        Tue, 29 Dec 2026 06:01:14 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce47a0ecf04sm5583962a12.28.2026.12.29.06.01.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:01:13 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Nikolay Aleksandrov <razor@blackwall.org>
Cc: Ido Schimmel <idosch@nvidia.com>,
	Jay Vosburgh <jv@jvosburgh.net>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	Shmulik Ladkani <shmulik.ladkani@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	bpf@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2] net/sched: act_mirred: add an Ethernet header for Ethernet devices
Date: Tue, 29 Dec 2026 23:01:06 +0900
Message-ID: <20261229140106.657-1-sbfmt06@gmail.com>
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

act_mirred can redirect packets from a device without link layer header,
for example an ip6gre tunnel, to the ingress of an Ethernet device. The
MAC header offset is then the start of the payload. The receive handlers
of the Ethernet device take the payload for the Ethernet header, and don't
check that it is long enough. Two of them write to it:

 - The ebtables targets snat, dnat and redirect, if the device is a bridge
   port.
 - bond_handle_frame(), if the device belongs to a balance-alb bond that is
   a bridge port.

With a payload of a few bytes that ends at skb->end, a part of the MAC
address is written to struct skb_shared_info. It can overwrite nr_frags,
and skb_release_data() then releases whatever is in frags[], which is not
initialized:

  BUG: kernel NULL pointer dereference, address: 0000000000000008
  RIP: 0010:skb_release_data+0xc8/0x200
   consume_skb
   dummy_xmit
   dev_hard_start_xmit
   __dev_queue_xmit
   br_dev_queue_push_xmit
   br_forward_finish
   __br_forward
   br_flood
   br_handle_frame_finish
   br_handle_frame
   __netif_receive_skb_core
   netif_receive_skb
   tcf_mirred_to_dev
  Kernel panic - not syncing: Fatal exception in interrupt

An unprivileged user can do this in a user and network namespace.

Add an Ethernet header with zero addresses and the protocol of the packet
in this case. The bridge then drops the packet, because zero is not a valid
source address.

Dropping these packets in act_mirred would break setups that work today:
if an L3 tunnel is redirected to the ingress of a dummy device, the packets
reach the IP stack.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, with KASAN
and with PREEMPT_RT: the reproducers for the bridge and for bonding do not
crash the kernel anymore. Ping still works between bridge ports with a
redirect to one of them, and from an L3 tunnel that is redirected to a
dummy device, with and without a macvlan on it.

Fixes: 53592b364001 ("net/sched: act_mirred: Implement ingress actions")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
v2:
 - Fix this in act_mirred instead of the bridge, so that all receive handlers
   are covered (Nikolay Aleksandrov)
v1: https://lore.kernel.org/netdev/20261228115219.875-1-sbfmt06@gmail.com/
    "net: bridge: drop packets without an Ethernet header"

Dropping these packets in the bridge or in bonding is not needed with this
patch. The transmit side of bonding has the same problem without act_mirred,
and gets its own patch: "bonding: don't write to a missing Ethernet header"

The reproducers are not posted here. The maintainers of the bridge and of
bonding have them, and I can send them on request.

 net/sched/act_mirred.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/net/sched/act_mirred.c b/net/sched/act_mirred.c
index 657dbc86c..01b8f0872 100644
--- a/net/sched/act_mirred.c
+++ b/net/sched/act_mirred.c
@@ -17,6 +17,7 @@
 #include <linux/init.h>
 #include <linux/gfp.h>
 #include <linux/if_arp.h>
+#include <linux/etherdevice.h>
 #include <net/net_namespace.h>
 #include <net/netlink.h>
 #include <net/dst.h>
@@ -251,6 +252,25 @@ tcf_mirred_forward(bool at_ingress, bool want_ingress, struct sk_buff *skb)
 	return err;
 }
 
+/* Give a packet from a device without link layer header an empty one */
+static int tcf_mirred_add_eth_header(struct sk_buff *skb)
+{
+	struct ethhdr *eth;
+	int err;
+
+	err = skb_cow_head(skb, ETH_HLEN);
+	if (err)
+		return err;
+
+	eth = __skb_push(skb, ETH_HLEN);
+	eth_zero_addr(eth->h_dest);
+	eth_zero_addr(eth->h_source);
+	eth->h_proto = skb->protocol;
+	skb_reset_mac_header(skb);
+	__skb_pull(skb, ETH_HLEN);
+	return 0;
+}
+
 static int tcf_mirred_to_dev(struct sk_buff *skb, struct tcf_mirred *m,
 			     struct net_device *dev,
 			     const bool m_mac_header_xmit, int m_eaction,
@@ -316,6 +336,15 @@ static int tcf_mirred_to_dev(struct sk_buff *skb, struct tcf_mirred *m,
 		}
 	}
 
+	/* Receive handlers of Ethernet devices rely on the Ethernet header */
+	if (want_ingress && dev->type == ARPHRD_ETHER &&
+	    skb_to_send->data - skb_mac_header(skb_to_send) < ETH_HLEN &&
+	    tcf_mirred_add_eth_header(skb_to_send)) {
+		if (skb_to_send != skb)
+			kfree_skb(skb_to_send);
+		goto err_cant_do;
+	}
+
 	skb_to_send->skb_iif = skb->dev->ifindex;
 	skb_to_send->dev = dev;
 
-- 
2.43.0

