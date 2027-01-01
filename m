Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798806414;
	b=UqiywKYAUApi2S7mivcEy8PGjTH1z6/7LA4SI1j5e7N+/njTLOrhImGECmhiTAEIum9b
	 5MInv9oElHwKMJ2rY0fK/cs+D1fyv/RdW26LP9r76aAxmQJvTOYT4MZ9RoC3MviI8APoP
	 YUFXiEAaFzdLcqn12B3oJ3Qgh8bqDVYTwcZgCn4sgqxuCHN6JP7ZU6EPBmyomJ06I1NcA
	 Vgt3Iz3GIRk7XUO1f9Fn/2WIh7sb9xwy48j5vtdXXDBCGFC+EtAMMikOAkZgTgRuC9pci
	 ZZ5JfULy6cG/dEe1mqZOwSbUz9MjiO+iwUmIsVSOpWJffw3MKiN1kR0P+8C/n0ogTzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798806414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4jKxidwh/VFiayYj019MAOHX0gQbagU/Zwx+JhajPsw=;
	b=jYD0Gerx+iKUvXtvcuOqthgjcTyAhts3RQwTA7DHYmHCPAUGxLF80ZzM0uH44QJDmErM
	 RNxy98ycVfZK1wroi+ri66zjF20Utw5RvNFqGgN/VqNJof0F7wz7RFzOCmd4HvrdrJlWg
	 ItvP/0wpirDBgFGR9FvB6m4dTskxK2YfMF6Kw2WWZNzvZdHC8WJbYxBZBvekOfiWbmpxU
	 xFawEw/hjxIfU/z6VWpOJCtfijCpntrMsllBj9W3jvnp+uVA/wmrhKjv+UrR5VR9W4HF7
	 JJuEbqrGdk+U41Pyg5l+VKOgBWw4IQ3+bM3KFRroki2LQ1Zle2DbVhde4/3AMLl/Z4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kYXlPh0N;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3430606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 12:26:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3430606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kYXlPh0N
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3bbada0ffb8so3107880a91.2
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 04:26:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798806413; x=1799411213; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4jKxidwh/VFiayYj019MAOHX0gQbagU/Zwx+JhajPsw=;
        b=kYXlPh0NSu7OI0IB/Rso6vqfCScg34CmMBsevNOV8B1WOMlVV6seE9bVfxUGYIGiIP
         TDSqwPjQ9xNQl76WAWAajjL/lODjl9C64qaIImiWuiNZhbcDGMMWykml5oSDtseJy2fE
         zWGKqm4v0l5gQYDi4gT5dAL7hgjRxwwj6A/vAE7ijSWzQIGjOJxY8/gyX3esJlJTVOSx
         GoFzm7yumRg7ojK8M/NGo0r0+J1hELCMUULZ6BzHb93HBm3J/TijZapK93h4tV0ahndx
         kgF8o/AX7lc8px76CnG+Jwt8nhiH0xBRwqnWwG06c+Ms1e6JKvA5T+90oIooYmE0XKKh
         dZkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798806413; x=1799411213;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4jKxidwh/VFiayYj019MAOHX0gQbagU/Zwx+JhajPsw=;
        b=eAEW0rRr0p46R+h+QSaM5n3RXU216cu6TP18F8vPgQ50D4ib9I+3iQS98h+ADj3XPG
         UUKhj7j3Agc9hAWKI63hNjIS6dOBR74L4hsENXj+IJ11/hZEg8pun4/p2Fvc3ye9MG0+
         rKDNJT4ni0/8SD4flTCb0R5UFdD+oTXHY8Wl2tdTY+5PcaVkP4yjTERfMkHx4KbgAI8l
         BxzxWMyLgOTS4cejHaRgXVLkDYtJkOc81xv7x3Njylz1XDPhXvr63vr9A6XkKOlRsRgK
         EmSB2W7CABfvh1Il8KOQlrzJGoPocz2QyS8acgDVzjRT+Hr4evN3pUtjUUUSDUuYRSjQ
         cPNA==
X-Forwarded-Encrypted: i=1; AL+hErG62CSzGAcWmeJ+dK5RJEK2Km5flmqVduCRZnplQd+szRfCq7gudRNRcjlIW8bGGQ5+DFm/Ut4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIuFTLYkIvP8G4zb7xEf25jFE+0CnIqJFrjSW6p764K/mrLxlF
	87vxMzTDEfXfNeSBdcjRa55BSzbvjdje5/M/bcx3HLCyzB2++RMB6ym+
X-Gm-Gg: AZFdTZdKuKgXC/Znftul0Nux3w806eAsRirikorPd2VHzDQGh/iMBsqCpfonIwHrTwv
	s9MnROvUToeH1mO6uk09FEUhGPU93UnVwPUWhpdhWJT/M0F4/WYRbW5PkjWQYr7TGp+o7si12Qc
	cqq0vjjv7u2YsacCzJKEwvULxWHYdgADicBCCy0PU4V/64cXGRC13PIfVXPCvroNOYmKwI1SVvV
	l5Joqbp066jVz8elCgFBEX8rC60l7N3pcWht9h1kH63ig/QO/+iDAy+7G+rzsxzFkKUBhMykpUu
	7qX2NKDFl+L2+wgyRhZfAtvAIK9WhcZU5oWETJYVHRXJTluTEqhdnO1XMRL8sJUkp1YLSIB3dTi
	TMwG/rBw32pUAA90bt2JE/7AoFzn3DS7f5sn1eESi5ytS5wTwQh99l7zqI0Dz3nt7MGZUp6VSG9
	ncvL52OysAc5clWhexU9+l6E3xZtZUYQARfc2sTz5MYWNnLVJw+i6y4/SDwjbbPb7wbmKy33zlF
	1bZd1qpYZ/B1+Ed0djyQFBUR1SF/oJ29FyDrJVACIYbixd4cglDQ9qppDj7xUoMiRJgmVE/41aJ
	LIYgBIEFuc6chYqIA2pYaBj5l3qIYqugJ/PErCr5E9fWJrIh12YTEB9JLuzE+oJmKm8RoAXmger
	PPnVYsb4wfi4=
X-Received: by 2002:a17:90a:10c2:b0:3bb:f047:8ad9 with SMTP id 98e67ed59e1d1-3bbf0479fb7mr16355727a91.0.1798806412859;
        Fri, 01 Jan 2027 04:26:52 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba3ab9bf0sm34625947a91.2.2027.01.01.04.26.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 04:26:52 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>
Cc: Yotam Gigi <yotam.gi@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2] net/sched: act_ife: update the network header when encoding
Date: Fri,  1 Jan 2027 21:26:46 +0900
Message-ID: <20270101122646.833-1-sbfmt06@gmail.com>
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

tcf_ife_encode() puts an outer Ethernet header and the IFE header in front
of the packet, but skb->protocol and the network header are still those of
the original packet. At ingress, skb->data points to the IFE header
afterwards. An IPv4 packet is then passed to ip_rcv() with an ip_hdr() that
is 24 bytes or more behind skb->data.

pskb_may_pull() counts from skb->data, so the IP code can access more than
it has checked. With a nonlinear skb, ip_rcv_core() reads the end of the IP
header from struct skb_shared_info, and ip_options_compile() writes the
address for a record route option there. The user can choose the address,
and this makes it frag_list:

  Oops: general protection fault, probably for non-canonical address 0xdffffc0008282828: 0000 [#1] SMP KASAN
  KASAN: probably user-memory-access in range [0x0000000041414140-0x0000000041414147]
  RIP: 0010:kfree_skb_list_reason (net/core/skbuff.c:1302)
   skb_release_data (net/core/skbuff.c:1144)
   sk_skb_reason_drop (net/core/skbuff.c:1210 net/core/skbuff.c:1224 net/core/skbuff.c:1263)
   icmp_rcv (include/linux/skbuff.h:1352 net/ipv4/icmp.c:1569)
  Kernel panic - not syncing: Fatal exception in interrupt

Also, raw_rcv() calls skb_push() with a negative length, which panics. An
unprivileged user can do both in a user and network namespace.

It is the same at egress: vrf_xmit() takes the packet for an IPv4 packet,
and the IP output reads a header that may not be in the linear part.

Set the network header and the protocol to those of the new packet, in both
directions. act_mirred needs this as well: it compares the network header
with skb->data to see if it has to push the Ethernet header. Until now,
"ife encode" at ingress followed by a redirect to the egress of another
device sent packets without the outer Ethernet header.

GSO packets need a handler for the new protocol. Until now, they were
segmented as IPv4 or IPv6 packets with a long mac header. Add one like
nsh_gso_segment(), and set SKB_GSO_DODGY so that they are segmented in
software, as devices do not know where the headers are now. The handler is
only found by ETH_P_IFE, so use that as skb->protocol even if the user has
set another EtherType for the outer header.

Fixes: ef6980b6becb ("introduce IFE action")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
v2, for the Sashiko review of v1:
 - Do this at egress too: a VRF device reads the stale header there
 - Add ife_gso_segment(). With v1, GSO packets were dropped if the device
   could not segment them itself
 - Use ETH_P_IFE as skb->protocol even if the user has set another EtherType
 - Decode the stack trace
 - Move the note about the AI assistant below the ---
v1: https://lore.kernel.org/netdev/20261228125539.1483-1-sbfmt06@gmail.com/

I sent the reproducer for v1 to the maintainers separately.

The bug was found, and this fix and changelog were written, with the help of an
AI assistant (Claude). It was tested in QEMU on x86-64: the reproducers run to
the end without a warning, also on PREEMPT_RT. Pings and TCP, with and without
TSO, pass through "ife encode" at egress, at ingress of a bridge port, and at
ingress with a redirect, and "ife decode" at the receiver.

 net/ife/ife.c       | 76 +++++++++++++++++++++++++++++++++++++++++++++
 net/sched/act_ife.c |  9 ++++++
 2 files changed, 85 insertions(+)

diff --git a/net/ife/ife.c b/net/ife/ife.c
index 2ddf725d338..f359e595c48 100644
--- a/net/ife/ife.c
+++ b/net/ife/ife.c
@@ -24,6 +24,8 @@
 #include <net/netlink.h>
 #include <net/pkt_sched.h>
 #include <linux/etherdevice.h>
+#include <net/gso.h>
+#include <net/ip_tunnels.h>
 #include <net/ife.h>
 
 struct ifeheadr {
@@ -171,6 +173,80 @@ int ife_tlv_meta_encode(void *skbdata, u16 attrtype, u16 dlen, const void *dval)
 }
 EXPORT_SYMBOL_GPL(ife_tlv_meta_encode);
 
+static struct sk_buff *ife_gso_segment(struct sk_buff *skb,
+				       netdev_features_t features)
+{
+	unsigned int outer_hlen, mac_len, ife_len;
+	struct sk_buff *segs = ERR_PTR(-EINVAL);
+	u16 mac_offset = skb->mac_header;
+	struct ifeheadr *ifehdr;
+
+	skb_reset_network_header(skb);
+
+	/* IFE can carry IFE in its inner Ethernet frame: limit the recursion,
+	 * as IPv4 and IPv6 do.
+	 */
+	if (unlikely(gso_recursion_inc_test(skb, IP_TUNNEL_RECURSION_LIMIT)))
+		goto out;
+
+	outer_hlen = skb_mac_header_len(skb);
+	mac_len = skb->mac_len;
+
+	if (unlikely(!pskb_may_pull(skb, IFE_METAHDRLEN)))
+		goto out;
+	ifehdr = (struct ifeheadr *)skb->data;
+	ife_len = ntohs(ifehdr->metalen);
+	if (unlikely(ife_len < IFE_METAHDRLEN ||
+		     !pskb_may_pull(skb, ife_len + ETH_HLEN)))
+		goto out;
+
+	__skb_pull(skb, ife_len);
+	skb_reset_mac_header(skb);
+	skb->mac_len = ETH_HLEN;
+	skb->protocol = htons(ETH_P_TEB);
+
+	features &= NETIF_F_SG;
+	segs = skb_mac_gso_segment(skb, features);
+	if (IS_ERR_OR_NULL(segs)) {
+		skb_gso_error_unwind(skb, htons(ETH_P_IFE), ife_len,
+				     mac_offset, mac_len);
+		goto out;
+	}
+
+	for (skb = segs; skb; skb = skb->next) {
+		skb->protocol = htons(ETH_P_IFE);
+		__skb_push(skb, ife_len + outer_hlen);
+		skb_reset_mac_header(skb);
+		skb_set_network_header(skb, outer_hlen);
+		skb->mac_len = mac_len;
+	}
+
+out:
+	return segs;
+}
+
+static struct packet_offload ife_packet_offload __read_mostly = {
+	.type = htons(ETH_P_IFE),
+	.priority = 15,
+	.callbacks = {
+		.gso_segment = ife_gso_segment,
+	},
+};
+
+static int __init ife_init_module(void)
+{
+	dev_add_offload(&ife_packet_offload);
+	return 0;
+}
+
+static void __exit ife_cleanup_module(void)
+{
+	dev_remove_offload(&ife_packet_offload);
+}
+
+module_init(ife_init_module);
+module_exit(ife_cleanup_module);
+
 MODULE_AUTHOR("Jamal Hadi Salim <jhs@mojatatu.com>");
 MODULE_AUTHOR("Yotam Gigi <yotam.gi@gmail.com>");
 MODULE_DESCRIPTION("Inter-FE LFB action");
diff --git a/net/sched/act_ife.c b/net/sched/act_ife.c
index e04c59291b3..074bc03375f 100644
--- a/net/sched/act_ife.c
+++ b/net/sched/act_ife.c
@@ -872,6 +872,15 @@ static int tcf_ife_encode(struct sk_buff *skb, const struct tc_action *a,
 	if (skb_at_tc_ingress(skb))
 		skb_pull(skb, ETH_HLEN);
 
+	/* This is an IFE packet now, the old headers are only payload. Use
+	 * ETH_P_IFE for every p->eth_type, ife_gso_segment() needs that.
+	 */
+	skb_set_network_header(skb, skb_mac_offset(skb) + ETH_HLEN);
+	skb->protocol = htons(ETH_P_IFE);
+	/* Devices can't find the TCP header behind IFE: segment in software */
+	if (skb_is_gso(skb))
+		skb_shinfo(skb)->gso_type |= SKB_GSO_DODGY;
+
 	return action;
 }
 
-- 
2.43.0

