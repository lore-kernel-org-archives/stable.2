Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844374;
	b=n7LjHdomu7S42SK03v8hP52aUZTZDPSyHsaXbwkfU2Xttx5n1QKhBG8tE+aBAS9Ym79S
	 eQTKb/ISA8U++dl55YxLSArPZ/f+rYB2r0de2UIQbkxWObEJfF9yV5gDk53qQ0BZCmyaO
	 gULOD+Zz7s3l5bSuzfxc9Jv9gI+xIkzcv/sfdPm8Kt7qLIUj+2wnEHNeQEmcp6sd2UGcJ
	 lnQPQly7zuEsDYT/u524RBLiDvxvlUZ7DJmyg24FlAZzRvhM/27Ky5JurZWwC+0bzz346
	 g80E1s9DwqHmonQLc88ibG2LmeYW2nJgRT566+wRw7HTH8DiOGExoRz2tPGrtEVGA+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X5tYDQMaxl8sBSQubeUs3LTbyzij11pxN/r9kGjAnyc=;
	b=ZDVGakplWEZZjzUyo3Od+SlXeo0/EzE7fyp4ebuTotntCpvLFyr72XpmXk4HXeDfz8u0
	 UwkSwielOPaDtiOd+pjObbfNE87VxAbwGd4R11lrB1Hh9fIwLLJutj21k0Cd9/CDr9Q+T
	 2kSsDUK5V9/m2TH3C2TQ4GMlx4MAMWpP3oIUaoB+4KeyOAV27VJIkl+LKVdR6XYwj1E9W
	 ne/zn4iqYNEOtE2MCKbPld1Qtt/9PHUuGmv42wlNwijEFMiRb0KrADgUfZIC2rUe2ZJeR
	 QB4C2vZ+9GZ48ptXtmHG1ESgFjn/oW0ov6DUT2+56hbdtZs+Ijux0lNs5V7LuwY24hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YTGE/xy8";
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A43606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 22:59:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85A43606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YTGE/xy8
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bcb3cd4095so2579380a91.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 14:59:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798844374; x=1799449174; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X5tYDQMaxl8sBSQubeUs3LTbyzij11pxN/r9kGjAnyc=;
        b=YTGE/xy8T9MYHZDdI9/rCJOgFre35p3LhcPhxsT277nYVDGkFrH1WVoWG5yDnZr0EK
         ybUKZApSXGQd9vc0SSwudJIOrc89D/4odoeoiYw2pcZWGiOJ10rvtfENs5EQoOQNVGOK
         ZGbzdRqpM9+skYSoM11q8R86Z9TkpOfloqYY6t5siqsefGVu2jXmy/o/YVssf48pRpHI
         ds8nqZD1vtVCWMWQxRI4kEsAJx1XQyhtHbCr/ck7jHvv08n+HyeHP2zBcBSxxll4/xKN
         NfT4e94j3B/p5tF7J0/fC1XFdzetdi2TdIiw4U+4M8RxsjP4LBM9+5EusZmZyfoe0mzl
         wlBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798844374; x=1799449174;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X5tYDQMaxl8sBSQubeUs3LTbyzij11pxN/r9kGjAnyc=;
        b=rfnmj14rz5Anty/WSJGEYg4p4QqAH6wCygjGztkZ6JAFSbTbGn2r67qKXje8QaK5Lf
         fE6nET0MnlX+l/C8l0yMqYzq7TbLuuZhNo1J+K1CsLbPyB4AWOvihZGnPYrruAGV9wH4
         7szd/GXFjPdcsRR/pqneHO3hcw2kiJX3AJtudI7IBXRgeZoYZN38YyaIrEGYAizpXhsB
         PHl205gcF0N1zk2cboHxL2CBgX7fPjrd8y9+TJo1/9YaUYn4bodGjqzE3VPSjLxuNpJK
         XcUwcT47bDxCDhYe5LT8s2e7+ISD8TojnJGzRA3iIqTc8JQbDfrK39uddWlKEqr8yTca
         Ec5Q==
X-Forwarded-Encrypted: i=1; AL+hErHwZ/Ae+NeV9E2031r+xjnVFe+KEE/XR497Amr6oiysrcS6vx5Ys8MTurdDlYAec8nrn1gjemU=@vger.kernel.org
X-Gm-Message-State: AB4q+uELrkSW0Kl3ePnVBXErq2PMY7U2ALinIlUnvgJrkdo2EX1q+vK8
	hC1hLOEaZI40/BDj3y6T+BKm3lxxnMIFDHwHjdqNdJEd2XYoR6wIbKw8
X-Gm-Gg: AZFdTZeoBxMUyFDxqSz/WP/e3o24+nYlYYFiD10kbRQV2JStPO/BI/XZcTw4d0jFOt2
	mfprymFRc4iIiW5ecNJW58OLKT3XnjOYN+ZWR7iUQNsWTdsRLHNQyKvOgkeeSddsjKymXEUuY59
	WMBOfrklVuk09wedV2a8EThX2wbhr9WaFk81Lqat7XXMxP40f5Ro6RNBmStOpCxxMLZ3W7nbjSV
	6ASH11CG3T9XTvD5WwuvdthOWRpeFhiCwlxcGYd5ItCfSuGxBbNvmsNS/5D7oRtV5gIw2ImCEVP
	7UWhJv8dpxbutFMGE/aArMC5Fx07SWkbvxZ3/hlc0pmILCtd6OMYSPU6nNgaH54Ufbmuk7BE5T4
	TVN3hHsZnTTZXBvX9gOwKXI1XfQs5SS8Eoly2knPzpxxXkoQ8jvDa/TVMrKlnkuP3g8o5NAr7sF
	StpmY1dw064dvmmcXZQLake/lQjm3i9mgHCFlIzZhzkca075v3XoDFT4AP/WMOJPTCS/PuL9jk+
	3VdZgqopsiYWgNXS1mRd1HjGKxAjW1zDvWC/Auer3OIVicDG4A0sTlw2CL5jSyJHnRt1WvF4NPs
	+4R4/hGwgWhsPwsGM2RdC7AG+yGm8W4NxvnCWsWgC018dLhwd+8V5BcmFoU0MqXIze8=
X-Received: by 2002:a17:90b:442c:b0:3bb:96e5:4cc5 with SMTP id 98e67ed59e1d1-3bbbb7d8c67mr25975281a91.45.1798844373912;
        Fri, 01 Jan 2027 14:59:33 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm65150905a91.1.2027.01.01.14.59.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 14:59:33 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Eric Dumazet <edumazet@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Florian Westphal <fw@strlen.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	toke@toke.dk,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2 1/4] vxlan: drop the conntrack entry when the encapsulation is bypassed
Date: Sat,  2 Jan 2027 07:59:19 +0900
Message-ID: <20270101225922.1546-2-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20270101225922.1546-1-sbfmt06@gmail.com>
References: <20270101225922.1546-1-sbfmt06@gmail.com>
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

If the remote of a VXLAN device is a local address, the packet skips the
tunnel and vxlan_encap_bypass() hands it straight to the receiving VXLAN
device. With route short circuit, it goes back to the same device that way.
Unlike a packet that goes through the tunnel, it keeps its conntrack entry.
This has two effects:

If a packet has several such remotes, each of them gets a clone with the
same entry, which is unconfirmed if tc act_ct attached it on egress.
netfilter treats an unconfirmed entry as owned by a single packet:
nf_ct_ext_add() moves ct->ext with krealloc() and takes no lock. If RPS
moves the clones to different CPUs, the old area can be freed twice, or one
CPU overwrites what the other has set up. Here the helper pointer is bad:

  BUG: unable to handle page fault for address: ffe21c04828f0bd3
  RIP: 0010:nf_ct_helper (net/netfilter/nf_conntrack_ovs.c:34)
  Call Trace:
   tcf_ct_act (net/sched/act_ct.c:1118)
   tcf_action_exec (include/net/tc_wrapper.h:254 net/sched/act_api.c:1164)
   mall_classify (include/net/pkt_cls.h:360 net/sched/cls_matchall.c:42)
   tc_run (net/core/dev.c:4647)
   __dev_queue_xmit (net/core/dev.c:4781 net/core/dev.c:5046)

An unprivileged user can do this in a user and network namespace.

If the two devices are in different network namespaces, the conntrack state
of the sending side is used on the receiving side. A "ct state established
accept" rule there accepts a packet that is only part of a connection on
the sending side.

Drop the entry, so that the receiving side looks it up again.

Fixes: 9dcc71e1fdbb ("vxlan: Bypass encapsulation if the destination is local")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
v2:
 - Drop the entry in vxlan_encap_bypass(), which covers all its callers. v1
   missed the route short circuit (Sashiko)
 - Only drop the conntrack entry. v1 scrubbed the whole packet, which also
   cleared the group policy mark if the devices are in different network
   namespaces (Sashiko)
 - Decode the stack trace, which is a new one from the short circuit, and
   move the note about the AI assistant below the ---
v1: https://lore.kernel.org/netdev/20261229072014.143-2-sbfmt06@gmail.com/

The mark still crosses the network namespace, as it does without this
patch. The group policy extension needs a part of it on the receiving side,
so it is not as simple to clear, and it does not corrupt memory.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, with KASAN, on
net main and 6.18.71.

 drivers/net/vxlan/vxlan_core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/vxlan/vxlan_core.c b/drivers/net/vxlan/vxlan_core.c
index cb8c8e1fcc0..c998d424300 100644
--- a/drivers/net/vxlan/vxlan_core.c
+++ b/drivers/net/vxlan/vxlan_core.c
@@ -2302,6 +2302,7 @@ static void vxlan_encap_bypass(struct sk_buff *skb, struct vxlan_dev *src_vxlan,
 	unsigned int len = skb->len;
 	struct net_device *dev = dst_vxlan->dev;
 
+	nf_reset_ct(skb);
 	skb->pkt_type = PACKET_HOST;
 	skb->encapsulation = 0;
 	skb->dev = dev;
-- 
2.43.0

