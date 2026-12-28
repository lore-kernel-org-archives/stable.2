Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798460168;
	b=zTOw9vX6yWrVz/R7jNalZnbFRIrf8ppg0h8JM0pEQlHHqzseyX3iJWXmiYlEvhFQ3/Lt
	 88FkrILStOjbhwbfxtSQ5WEx6MW4FoHo2N8Mva5/3P6rJMV+zG+J8chQJXziCjNTgdtY+
	 oBAkr2h9D3eql9SMQnp5iC3slaBS1C3HRj5o+bGzjw3OoII02Cl0yXsf/r7vxlZSkafIA
	 JfQQinNUxkjlbo/gtSzCjMFmnO51tY71N9QLoyt0ytVhAJyENwENX4GPevE76FvBZKN5/
	 fdOqA/fmSJMJmy3qxnq5SmkhZ/TKxLzoa5shqNOkCsnEEopEfE/IcLRu3ZxdfcZxuWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798460168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JMRbjZ4b2PRiN4XcOdYSvFZxLqF37NyxUp82/N4yHMQ=;
	b=s1eJksXxXMp/NhWmwQ//Rh6rOT3N2tllv88vAf+mHkjZSZ1mb4LbgPn9mEVgnGo5TMlB
	 uKdRx9QZ9wSQS9wzrtXpqh4k3ls4kWXJX5uV8OCgv4XYRXbOeMUO4riMV8d2zFhBiMVyA
	 /1aLpZu4I7LHeOBkCAihjRbrfhwRGCIgWd1aIdVqghQ4n6EOzyTpzGM+WzhzS8Bg5vg7D
	 h+CGHkKuKYw5hzkw6NuTbZWLho9vDk2j2szLqQvSdCj4QQ4SIuxwO9Xy8vrzPXi8vaXkA
	 sxnDGFKqYPhPLd0DPZ13LNo3zFrAfk+w/ufjcvv1L10DQ/HXp0t1B+49I4qBxe9MzFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wtdmpgZZ;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC6E606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 12:16:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEC6E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wtdmpgZZ
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f738ca2c22so31224395ad.2
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 04:16:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798460167; x=1799064967; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JMRbjZ4b2PRiN4XcOdYSvFZxLqF37NyxUp82/N4yHMQ=;
        b=wtdmpgZZXMGtYHHmurzetGPpP5YseFKcd+uTH0x0Lbu6N7wWJLYdAR0t6nrivGg2gm
         p1NL+yhAa1tkCDy5w6OA8bkIP4k/GkNhOinkUmsCVFNaov2rLo/iihpz3i8i/fvkjhEO
         Z73ZzceOM5xMODfoAaVK0QpW9527dFSH4b8XaIRd0lzHuHoGP6IIOmn0mdSToZcgeDCt
         5RKApRkMCshqmFGl63P+nGjEO4ymbXX9/ceRCrE1mDiRGxHvIbp0rn7Fygu2gWkLflnI
         Yh6xJvPA+kdsWmN7OfQH4c0lrBACofOBaeh9qJIYXDDp9AvM+T/6QQhKGTK+Byr+G8Jt
         1KQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798460167; x=1799064967;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JMRbjZ4b2PRiN4XcOdYSvFZxLqF37NyxUp82/N4yHMQ=;
        b=ZAMT+349xS6W08Y3ytN2aN9fvtsZFelGCr3NN/AN61oarGXAKa5JT+GXR+HvcSc4wY
         uO4RkdHnwtzddyaeySgcFsmoK6ZFXpOcukuTyVe9Q4+4FU2tJ8lFFgOgUi4DTn3emCaX
         Lodvkwdg7v6Wjr6dvBkPXOH5ily0YmDCykZ1wolarCjx+8HxiTh+bpXGxBkjmFbfAfcZ
         L7G9Phcc0WvcRJ3p91F9C0JtankUdcS4zUfAQeRhIMgGvJk5+XYNFGiIB+Qr08ssf4mw
         YITYR+cmv/kJUb8+rNIE2QWEliidw0azlRSi32aEokeAKQCRzrYAJ40a/x1nT9SgQTJu
         ztOg==
X-Forwarded-Encrypted: i=1; AL+hErEqnionOYqtMP7Ldw/MPRlISX5L4AZ19sm02Ce6Q38HNBTQHzgQYJmENrZHuO2ywFtyWZtoxBk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0tr2Hhltuxf0ldVv/rGFI+vz35gkEx/RN7m1UA1ZhHm3mgc7q
	sLpCCasexZsY1Woo6J5b4N3xLeLzBtdz8z2x4ZODORr36G6IRWRF8EAP
X-Gm-Gg: AZFdTZdwCy7hS+3H/Wyk/keY4/vTc0BLz7dT/pJdIIzQwrzeLyIU6IwwwB3cUEMeHIr
	/YYihCNNHRB5iv186SJ3cVchdkli1whw5SnBxKhu2hrj5N2ZrwTP2vsGm/Y6C/yJHQnslGj5CN7
	V4XrOPPw0usb6mWzMXH8orXaVn7vsztE4RCB5PzWe+ytSXTMsGPZBZA1HKM4dMcTNR9St/4dfVk
	0upWEOnEPv1re5lbonbEnZJOdYuqZl55pKPB9HVVdQ8W//MTX1M1NQix/2Ko1cHb/U1j07XAg4z
	uuSbwHLPKJ7Eh5hgAubqkZvZbQPkTtC1xngOlhV1EegQQlbQ0JomVinkYILGKUNnqmBkUN5XBgO
	luh3d5mdgfiecdx8merTgzdPM8Vxs/NSSZEE6JMxM/8Q6Pak+4rR475DRa85vTuY7s7nrR8xLNf
	drEpW/hNXGo3Hjf4nUw7ibl9SWoRAdzdBhKdowwhSegulMmDDjvdNtB3BKOnMnkKzycUOqdXUqC
	prZn9juF+NeCqqGIgtp5dNsEIICJwvxSnnO2OkZZ2N/Q3C0Vw/9pJRC/rxUc7eXZmh2pJt3y+zr
	DSN9/s88AXb2ZNZFtImkciA/NWMAfo5DbENNr0ag3qnSRisiD2BbgEElRmYPj0SRzw==
X-Received: by 2002:a17:903:1c3:b0:2f7:31f2:4816 with SMTP id d9443c01a7336-2f772325dd3mr175491845ad.38.1798460166999;
        Mon, 28 Dec 2026 04:16:06 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212449sm181495115ad.25.2026.12.28.04.16.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:16:06 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Subash Abhinov Kasiviswanathan <subash.a.kasiviswanathan@oss.qualcomm.com>,
	Sean Tranchetti <sean.tranchetti@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] net: qualcomm: rmnet: fix out-of-bounds write in uplink checksum offload
Date: Mon, 28 Dec 2026 21:15:30 +0900
Message-ID: <20261228121530.1107-1-sbfmt06@gmail.com>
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

With MAPv4 uplink checksum offload, rmnet inverts the transport checksum
field in the packet. It looks for the field behind the IP header, with the
header length from the packet, and does not check that the field is still
in the linear data. A packet from a tap device with a virtio_net_hdr can
have any header length, so rmnet can be made to invert two bytes in struct
skb_shared_info.

If that is nr_frags, it goes from 0 to 255, and skb_release_data() releases
whatever is in frags[], which is not initialized:

  BUG: kernel NULL pointer dereference, address: 0000000000000008
  RIP: 0010:skb_release_data+0xc8/0x200
   consume_skb
   dummy_xmit
   dev_hard_start_xmit
   __dev_queue_xmit
   rmnet_egress_handler
   rmnet_vnd_start_xmit
  Kernel panic - not syncing: Fatal exception in interrupt

An unprivileged user can do this in a user and network namespace, with
rmnet on top of a dummy device.

Use csum_start and csum_offset instead. They were checked when the checksum
was requested, and for packets from the stack they point to the same field.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, not with
Qualcomm hardware: the reproducer does not crash the kernel anymore, and
valid IPv4 and IPv6 packets with TCP and UDP are sent as before.

Fixes: 5eb5f8608ef1 ("net: qualcomm: rmnet: Add support for TX checksum offload")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
The reproducer is not posted here, I send it to the maintainers separately.
 .../ethernet/qualcomm/rmnet/rmnet_map_data.c  | 34 ++++++-------------
 1 file changed, 10 insertions(+), 24 deletions(-)

diff --git a/drivers/net/ethernet/qualcomm/rmnet/rmnet_map_data.c b/drivers/net/ethernet/qualcomm/rmnet/rmnet_map_data.c
index e4867e5829c..03ee595d6a1 100644
--- a/drivers/net/ethernet/qualcomm/rmnet/rmnet_map_data.c
+++ b/drivers/net/ethernet/qualcomm/rmnet/rmnet_map_data.c
@@ -164,16 +164,16 @@ rmnet_map_ipv6_dl_csum_trailer(struct sk_buff *skb,
 }
 #endif
 
-static void rmnet_map_complement_ipv4_txporthdr_csum_field(struct iphdr *ip4h)
+/* The hardware wants the pseudo header checksum inverted. Don't look for it
+ * with the header length in the packet, that can point past the data.
+ */
+static void rmnet_map_complement_csum_field(struct sk_buff *skb, u8 protocol)
 {
-	void *txphdr;
-	u16 *csum;
-
-	txphdr = (void *)ip4h + ip4h->ihl * 4;
+	__sum16 *csum;
 
-	if (ip4h->protocol == IPPROTO_TCP || ip4h->protocol == IPPROTO_UDP) {
-		csum = (u16 *)rmnet_map_get_csum_field(ip4h->protocol, txphdr);
-		*csum = ~(*csum);
+	if (protocol == IPPROTO_TCP || protocol == IPPROTO_UDP) {
+		csum = (__sum16 *)(skb_checksum_start(skb) + skb->csum_offset);
+		*csum = ~*csum;
 	}
 }
 
@@ -194,24 +194,10 @@ rmnet_map_ipv4_ul_csum_header(struct iphdr *iphdr,
 
 	skb->ip_summed = CHECKSUM_NONE;
 
-	rmnet_map_complement_ipv4_txporthdr_csum_field(iphdr);
+	rmnet_map_complement_csum_field(skb, iphdr->protocol);
 }
 
 #if IS_ENABLED(CONFIG_IPV6)
-static void
-rmnet_map_complement_ipv6_txporthdr_csum_field(struct ipv6hdr *ip6h)
-{
-	void *txphdr;
-	u16 *csum;
-
-	txphdr = ip6h + 1;
-
-	if (ip6h->nexthdr == IPPROTO_TCP || ip6h->nexthdr == IPPROTO_UDP) {
-		csum = (u16 *)rmnet_map_get_csum_field(ip6h->nexthdr, txphdr);
-		*csum = ~(*csum);
-	}
-}
-
 static void
 rmnet_map_ipv6_ul_csum_header(struct ipv6hdr *ipv6hdr,
 			      struct rmnet_map_ul_csum_header *ul_header,
@@ -229,7 +215,7 @@ rmnet_map_ipv6_ul_csum_header(struct ipv6hdr *ipv6hdr,
 
 	skb->ip_summed = CHECKSUM_NONE;
 
-	rmnet_map_complement_ipv6_txporthdr_csum_field(ipv6hdr);
+	rmnet_map_complement_csum_field(skb, ipv6hdr->nexthdr);
 }
 #else
 static void
-- 
2.43.0

