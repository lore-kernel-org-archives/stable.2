Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798458773;
	b=WtlDCBLtNuzw2Y2sORGrqVm+0Y3oia3nPXWP6atvXRFTHfK277nY9/b33iDCCOg4Z55M
	 3hEMeuEfcSnn9kAsFA3EUDKTsTfUpeYUU6nBknwGkwKeWKEP3WPJ4ZrElUA+CPBfy/cUd
	 tI1DFu716Ibry5k5NPbbji4yYM1EMsmujs8C8SZK3P8jMGFuU+twqMjrFUaSgrjD+/Xtd
	 mJR2N19z6BClLy49ZYp87dPRCLjLYULYUHO+gd6OaQJKIz6OOvxVfIXghd/3uk1UNTHki
	 +r1qlDProtsw5WtyfD3IVrut93Wpx0OCA5GKiioyAQCHwyO2IJLWr912fxpka9NxqFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LEpqvrXP+k2x0cEyiKobLSPsyg6lZbs2V0NmWWfbrWk=;
	b=ly2SafQBdUlJYNuoc91k1CrRao9gtrENAf3iy1q7qPnpTIW1JPJI9/uiZlZXwUWbK5FJ
	 h6UTkDRQTk1UwwjgTLdCaAGJuJEdhd1eAb3xrsSODXmocmseoM5jy2r4QCp9/Sgw5x4/w
	 6RlSilCx47NmF1HaepNkEKDGuEaTu09AheKtcb+hxe0wAdiWukwh6y99HVL1CFDwqBJMw
	 GMriEg6MCJpqKo7WclZ8O8iiTqwd8tHtX4KbJ48Q9EKxhEpdqKivPpZF7rKhqgIn0flcN
	 /cdJExvHbSdxZabgghdjqqosUFJEHCALpbfkpG+61vbgBryDRrUxdZo730WDo1g83yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c67yqfDO;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D05606A683
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 11:52:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2D05606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c67yqfDO
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3bb73499772so3332540a91.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 03:52:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798458772; x=1799063572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LEpqvrXP+k2x0cEyiKobLSPsyg6lZbs2V0NmWWfbrWk=;
        b=c67yqfDODhrt46UltLYxqKFaXMYsxGNrh6VTgIn8cmZsnfRc81GywpvExfWDhH2z3z
         8kZVva1jggHUiIelQ3ahtg5+qp/NQup3Em/Tn3QEc0C6Pn2rQh3kqMSZr4RVag54cpfW
         IE5nt0L7MaY598rbgOXhgH0xMHBwcKwkG3YG2jP6mnHbIsj8+vIJFgJyD63zISq/JuQI
         lO9ua86g15M5P52FV/XmqRRCnuf7IOJGRVqX84VJEsFAkaq/3bEyIabDWhNpN578yGiA
         2PgwYsGCzvcaPcXZJWbKdVCEXjXP7iVpFgx59X57mS8srPgGniYEfO78xeb/Lwasmhp4
         Iezg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798458772; x=1799063572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LEpqvrXP+k2x0cEyiKobLSPsyg6lZbs2V0NmWWfbrWk=;
        b=0OEbStKoH75CcOaFtO3SsJIlWZ0PnK2DRoILbmt7fc5/UFex/wGSjIRTb/JDkoKqqg
         MrgPUF8wKEQeOdhZavaOd+WqB8Tsex65QRsrOtHARuaVeucf9yj8JLdQiwEspzCAqp/C
         Ins8+645Mr1xiWs1ExdQTpyJLXco5U4GOe5VQpUKIe6SVMuvylgu6NrjCMQeMV9hFJbq
         zi8ai+hvFLGQScCD9EUcnEVIIZgFcUlUOZBSjtHXuPYEfxkGPT0ln6rsVYC3HrAY1D5k
         8GLdR5dOOjXOMNx1GgFuH9tdaAkKc93W0s/OwmmN9G80npwzBRbVG2G9+OutKYsRJK9n
         m+bA==
X-Forwarded-Encrypted: i=1; AL+hErGGGr0ky43j3ncs+RtyYg+s4dy1J82Xsgq3aQrYKxNfdyCK1uSCBpaPLuV8X9I8ZaVQ0stwbho=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBSdW0DBMydtoyFr0GG7ZQcmTK03e/uuC8MamXFHSlZePravlv
	xooVjfVip8oVCZCip889QUj57ENkNVYgUlWmusKmIP0P7QJMN23KVgQv
X-Gm-Gg: AZFdTZcfeCNfXHiR035ZmPEtCK6GfD6PC02fmZAXPBwBjreTCmIMwjMyLI7yYMJBg+7
	5yYqtsuQvfJ0upKG+4mqoEjtVh5pfxkAl0oxmoQoLHavb6bLofuc0FJ3YmWiktr/kDKhg3W1e2d
	M5KqOt8HG5Ealjux9TQkdSQ6dJnt3zFHOfTZvfFLnzrRsULfXQOQkjAv7MZSArY55QW8xt8Zgl5
	IsUhSCH+vPnymTCUrp58WVfJpS9QvH9NR702aoi4WoMK46ayLww2GULvIuYKZJHjeOqOAFL/RpP
	f2OPSH/jwYjOx0TAzm8VqF1H4cPvBNY+f5bEcRpLwhWEi8lXSwxDHMhd1HGxXHaXNDrUGUZ5mWU
	V0dSZZvNdPSAHS44/4mZhrcK6A+Pb4Pvlff4cRvVu1OejzEZCL2VYFZ6MGarfZzUUi0NXmd/0vz
	ql5e7jEIRLg7uZ2DQ9yiaVFD+ffhCYMfnXr0ZbofM8Bcdevlr0sUKxbV/YNfzfoXP7d3/BYKC3D
	yxc3NmhOAAGAvjX5EcDlvBAwJ9xCnkr4S2SaBMFKWAZeaJYVHSCtDk+ihBY6712SakSM+bh9X1M
	PBb5yycCkweHWfO30lzBHM2tr6CUFdmVi7USdtoybYTErtGoGbqYFT5bWEX/5ycm+GvEHkPca+p
	7EXhV+2udU+Q=
X-Received: by 2002:a17:90a:a115:b0:3b9:b6a7:5e93 with SMTP id 98e67ed59e1d1-3bbbb8e34a0mr11593281a91.59.1798458772078;
        Mon, 28 Dec 2026 03:52:52 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm19938280a91.15.2026.12.28.03.52.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:52:51 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shmulik Ladkani <shmulik.ladkani@gmail.com>,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] net: bridge: drop packets without an Ethernet header
Date: Mon, 28 Dec 2026 20:52:19 +0900
Message-ID: <20261228115219.875-1-sbfmt06@gmail.com>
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
MAC header offset is then the start of the payload. If the Ethernet device
is a bridge port, the bridge takes the payload for the Ethernet header,
and doesn't check that it is long enough.

The ebtables targets snat, dnat and redirect write to that header. With a
payload of 8 bytes that ends at skb->end, ebt_snat_tg() writes the last
four bytes of the new address to struct skb_shared_info. One of them is
nr_frags, and skb_release_data() then releases whatever is in frags[],
which is not initialized:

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

Drop packets with less than ETH_HLEN bytes between the MAC header and
skb->data. There can be more, a VLAN device with reorder_hdr off leaves
the tag there. bpf_redirect() and generic XDP also check for the header.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64: the
reproducer does not crash the kernel anymore, and ping still works between
bridge ports, with snat and dnat rules, and with a VLAN device as port
that has reorder_hdr off.

Fixes: 53592b364001 ("net/sched: act_mirred: Implement ingress actions")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
The reproducer is not posted here, I send it to the maintainers separately.

act_mirred itself can't refuse these packets: redirecting packets without a
link layer header to an Ethernet device is a normal setup, for example from
ppp to ifb.

 net/bridge/br_input.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/bridge/br_input.c b/net/bridge/br_input.c
index 74f8436dd90..4ec5b150ad0 100644
--- a/net/bridge/br_input.c
+++ b/net/bridge/br_input.c
@@ -361,6 +361,12 @@ static rx_handler_result_t br_handle_frame(struct sk_buff **pskb)
 	if (unlikely(skb->pkt_type == PACKET_LOOPBACK))
 		return RX_HANDLER_PASS;
 
+	/* act_mirred can redirect packets here from devices without an
+	 * Ethernet header.
+	 */
+	if (unlikely(skb->data - skb_mac_header(skb) < ETH_HLEN))
+		goto drop;
+
 	if (!is_valid_ether_addr(eth_hdr(skb)->h_source)) {
 		reason = SKB_DROP_REASON_MAC_INVALID_SOURCE;
 		goto drop;
-- 
2.43.0

