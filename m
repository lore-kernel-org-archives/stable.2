Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798288091;
	b=T0GzOb/E7BBMlDQjMkDB8M8N6k2UqOzJY8Ten+6O9Xj0Ri07o9n30fbfGMlaq6n4znVQ
	 +9HpBbbY2qaqv9zTuMX9WyAZxwKyE1wMqEI4FtW342bXWS9BLoG/llwohkwPIOFr5wrbO
	 ScpFWFBwZbCBcMMf/CNSf/PoZPKGqpxvUcPUd3Wdo6PGKjJgJs5Ob0OW6XOwrFyeEUTT3
	 fd563Y04r9qW68GrmoRb9aC+yfrVyBD/dDRfE/WrfSxKg66HCUrWrFijvTF8j4I7vryAk
	 Vp9zpkBX5cJkUbudRJGDild8oTf9po1aQVakHlOFoIv3xDLJNxwPJAqSmXox5fcRUsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798288091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CS3axZzdSxtl7/T0Hn+QJoB5voDKc0oHafkusq2xhq4=;
	b=2coB9Z8AfxdTeXPXanbdQwXB8czEqffv3nvXXWDR4ieda9P3cux3OfFuG0JJaMllBMMp
	 MetpZzMyCOz9ovJ4qhMxz+MAQIQP305yvlFiFqhxawWQ3J9PhIrokQU7uGD13cLkDzvZe
	 3BGIxztPa3wkAISnBenoChR+64djV6vAW7Awi4gosliNDsJH21cvgeSiXQ3W0AcsD48H3
	 VzMcH6s2Y+TytM0Ae8WWExKq9poJbRGCasK77IpNQztGYLK0w5MgidVJntzUz+36cmN1f
	 8SnRi0c8s0oGBbYnzQ8Pb+RBOeNppqq2tDHEf3GDn8oOFWrl3yDR9zdFt7oVk3olBQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DVpdXlkU;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0997B606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 12:28:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0997B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DVpdXlkU
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-387486ad5abso7396747eec.0
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 04:28:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798288090; x=1798892890; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CS3axZzdSxtl7/T0Hn+QJoB5voDKc0oHafkusq2xhq4=;
        b=DVpdXlkUpsy6xATzv18RTnW1oPCZ5wMEqAx7cUQDG9m5ZLzeylymqg6WTBzK+Qjp4+
         TWap3chdzMqaWYZbJrImHA0KBlh42cQKNey0VvzpHqiWPzCghwvJAvwcNz5I2xG32g9S
         YqYOZapImRucvcVgS4l9RTxA0Jp0txpiuaa+SRC3YJ2Iw4Jl/EMfsNVyZPFTlQwb7f4P
         tLWDiztOzPKKQltREANJqhVhSmfGyiFS4tUR62izNT+EC5Ri9U5reXB2M5ep87WCywjc
         IvmxAOZ8rqLvYGYu6aldBaPTy3efhjJQfOfZPJVyCfZFq0p+8CWZMfbRwzQveqL0xAKJ
         Qf9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798288090; x=1798892890;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CS3axZzdSxtl7/T0Hn+QJoB5voDKc0oHafkusq2xhq4=;
        b=TaamVwba4ADH4h6obMPShxrqcTwoYjT5046AmFMG5O5J7QHhQkFl4djpWvwr3r14Ou
         zb+ABR5imw1+Wrm+9GO9o+LDf15zHcsKJPZOqEDFTBWSAfC1abmGutizci12i/hOiuuP
         7zaxPCFGkal8wvjFyKZndiepNVSMWr7+IGWlP1BWob2jX0MPvdjqtSM44y3/AnB3MW/X
         yX0zny7SI3OwPq+Xnkv0RBNCI/2Dp4ofK+6cKcEfK1mfX+8rAnS1eeGeUpU7WdNvFyw2
         B/UXp4woZ0dLna2vJ4oRur/NXXviCMH9tuAF+78AfUxk6KJ/7cjxqlwExHzGNrY2Avhj
         XBjg==
X-Forwarded-Encrypted: i=1; AL+hErEWVvhnS+0riEqOzmtnNJPL/L20KD/V4BMHBPPWA8B6A9/EINDBDElZoYpWdsRl9FiBbFlSVlE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfYuE+hVSg1yrAOxAK7jTtswgWcGTdnCCncc0Ff4Hrag5T4A+c
	6dS4Aeg7H66F3Zbn1nLtqg3kuOrn5S9s3kLNkv0Y604hq1jdqW+WwE/X
X-Gm-Gg: AZFdTZcNUQg+bmh/GYnhHMFQ6bseeODYxrZ/OdzIW8IUD/TaNiUNAXclw1Zj9KsApHw
	M23yduU9HTd0ylAVS4fTGuqdokZX1CLINIc1E3QsktjOMGrhjowGv+cJnpHw0Rp6ZycHDn236bX
	MNe1pR2yG/UjdtYJLPZ4h8EE8xdWzQH8ziz/F2k3XKPzIDzGLm+bZRL5WGwx5rzaflBeUqHEKaS
	DN0qg6uM+GtE7UIToTPdydoyxp3c7RQ/Hh3DegwJ+G+fUPaL7+6Y6SG5ltQ5qAy+jD49AoegvoR
	lyNMwcC9NSqMgr3BBcBn0HRtdMQsJwmlKpklvDDtM5y0djgrjMPBO1GRiSqH3jcnlM/pz2+glF3
	XVIVTkhzPqw3Vb6aG6i8dAePRjopVEem4wwl0Fv+QMxlJc5uBXoGiIJiqHWPYsxEs2dwTNrn8iP
	OWqsbVRHb7Vv6FChyRlrlB8zUQrYHrlmXlsTKj60T+gQo8gulBHFqHOaycZ/PrQ4vfURF9QDkKF
	nFjc6mnTxmcoooO5YfvT9cPzEdeHpiTIMrUHH4gd4XyHTbdynoGJj8ipwmXulxjLV7LPwN8CFEZ
	JBLE2PjrQj/99i0MVo7ksMFE+DqcvPBV9MzbZpX3eU+d1m8bdG+f5BTbVekMWnkOsF77wKLBTzt
	GEEPxHkzc1dMoBH2KA93dUZQ=
X-Received: by 2002:a05:7300:80d6:b0:389:cbf4:eb31 with SMTP id 5a478bee46e88-38b18345007mr19560323eec.8.1798288089863;
        Sat, 26 Dec 2026 04:28:09 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d267a474csm21593197eec.22.2026.12.26.04.28.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 04:28:09 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org,
	co+48333d2905a05204@bugs.sh
Subject: [PATCH net] vlan: require skb->data at mac_header in __vlan_insert_inner_tag()
Date: Sat, 26 Dec 2026 03:40:40 -0800
Message-ID: <20261226114037.492521-4-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

__vlan_insert_inner_tag() checks headroom and shifts mac_len - ETH_TLEN
bytes relative to skb->data, but subtracts VLAN_HLEN from a set
skb->mac_header without requiring skb->data == skb_mac_header(skb). When
br_vlan's __allowed_ingress() VLAN protocol-mismatch path pushes a fixed
ETH_HLEN on an skb with mac_len > ETH_HLEN (e.g. after a
VLAN_FLAG_REORDER_HDR=0 receive and act_mirred ingress redirect),
skb->data stays past skb_mac_header(skb): shifting from skb->data
corrupts the MAC header, and if skb->mac_header < VLAN_HLEN while
headroom before skb->data is at least VLAN_HLEN, the 16-bit offset wraps
to 0xFFFC..0xFFFF (hitting the ~0U unset sentinel at 3) and eth_hdr(skb)
reads ~64 KiB past skb->head:

  BUG: KASAN: slab-use-after-free in fdb_find_rcu (net/bridge/br_fdb.c:214)
  Read of size 6 at addr ffff8881040089c4 by task selftest_vlan/130
  Call Trace:
   <IRQ>
   dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
   print_report (mm/kasan/report.c:378 mm/kasan/report.c:482)
   kasan_report (mm/kasan/report.c:595)
   kasan_check_range (mm/kasan/generic.c:186 mm/kasan/generic.c:200)
   __asan_memcpy (mm/kasan/shadow.c:105)
   fdb_find_rcu (net/bridge/br_fdb.c:214)
   br_fdb_update (net/bridge/br_fdb.c:1077)
   br_handle_frame_finish (net/bridge/br_input.c:146)
   br_handle_frame (net/bridge/br_input.c:320 net/bridge/br_input.c:461)
   __netif_receive_skb_core.constprop.0 (net/core/dev.c:6335)
   __netif_receive_skb_one_core (net/core/dev.c:6454)
   netif_receive_skb (net/core/dev.c:6569 net/core/dev.c:6655 net/core/dev.c:6714)
   tcf_mirred_to_dev (net/sched/act_mirred.c:248 net/sched/act_mirred.c:328)
   tcf_mirred_act (net/sched/act_mirred.c:489)
   tcf_action_exec (include/net/tc_wrapper.h:59 net/sched/act_api.c:1175)
   tcf_classify (include/net/tc_wrapper.h:178 net/sched/cls_api.c:1779)
   tc_run (net/core/dev.c:4636)
   __netif_receive_skb_core.constprop.0 (net/core/dev.c:4711 net/core/dev.c:6299)
   __netif_receive_skb_one_core (net/core/dev.c:6454)
   netif_receive_skb (net/core/dev.c:6569 net/core/dev.c:6655 net/core/dev.c:6714)
   br_pass_frame_up (net/bridge/br_input.c:30 include/linux/netfilter.h:325 net/bridge/br_input.c:70)
   br_handle_frame_finish (net/bridge/br_input.c:237)
   ...
   process_backlog (net/core/dev.c:6569 net/core/dev.c:6920)
   __napi_poll (net/core/dev.c:8021)
   net_rx_action (net/core/dev.c:8084 net/core/dev.c:8241)
   handle_softirqs (kernel/softirq.c:669)
   do_softirq.part.0 (kernel/softirq.c:569)
   </IRQ>
   <TASK>
   __local_bh_enable_ip (arch/x86/include/asm/paravirt.h:506 kernel/softirq.c:473)
   __dev_queue_xmit (include/linux/bottom_half.h:33 include/linux/rcupdate.h:923 net/core/dev.c:5138)
   packet_sendmsg (net/packet/af_packet.c:3176 net/packet/af_packet.c:3208)
   __sys_sendto (net/socket.c:798 net/socket.c:816 net/socket.c:2281)
   __x64_sys_sendto (net/socket.c:2288 net/socket.c:2284)
   do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
   </TASK>

Return -EINVAL when skb_mac_header_was_set(skb) and
skb_mac_header(skb) != skb->data, preserving unset-mac_header TX callers
(broader mac_len normalization across act_mirred and bridge ingress is
left to separate changes). Prepared with AI coding assistant support,
reproduced on an unmodified kernel in QEMU, and verified with KASAN.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Reported-by: <co+48333d2905a05204@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>（
---
 include/linux/if_vlan.h | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/include/linux/if_vlan.h b/include/linux/if_vlan.h
index c0cfb87d6682..5433c151ca13 100644
--- a/include/linux/if_vlan.h
+++ b/include/linux/if_vlan.h
@@ -367,6 +367,10 @@ static inline int __vlan_insert_inner_tag(struct sk_buff *skb,
 	const u8 meta_len = mac_len > ETH_TLEN ? skb_metadata_len(skb) : 0;
 	struct vlan_ethhdr *veth;
 
+	if (unlikely(skb_mac_header_was_set(skb) &&
+		     skb_mac_header(skb) != skb->data))
+		return -EINVAL;
+
 	if (unlikely(!pskb_may_pull(skb, mac_len)))
 		return -EINVAL;
 

base-commit: a970e67a3d506df5cde346100bfa6a81ff32ca72
-- 
2.56.1

