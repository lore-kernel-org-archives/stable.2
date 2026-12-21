Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843671;
	b=TytrGXTVksGKieheyaCGpBY2VJbIOcBgzGOSLQ8s/ZHFJQrxv+veAPoA53vFveTPEtxa
	 GJATKaVgHN13kZhHOjTYLSvEclac84RB9TEAu0cZSXB0IG9123TV/7ykUS+nsBJDSK4ti
	 LvHOv0ouvABuCdHZomImt7p1e7Ey99ARibilpMepIbo9pZYsMZZoUZKY0bl/AIO1tkVsu
	 D754QMCNQfvOrnd08h/iY9MEh53kk57ioeYqDIMqJN6eh0Qo74K74nRGanLnJjwyIfIZ6
	 U+Kf0bdAFNDQLtFG4p3pcyEctMS/7t26UZQnEEfh0Pbb5gsJjJ3o7Z/bXWTRa75bWDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=az9pqhglR6p2Wiqlj5bpFV3h8zmvwFtAKbuXiGI9uVs=;
	b=YrJ94Re13W8eC9W2wxGb8NH6W3qdlZ5L8z3TzZ6Pq85nY7Dx6P735lKdQkRBcE1dCpne
	 SgP+UrG4AN3d3E78Ro9w45nJBrZRfGQZ8tfP9O5GpaIUezlwZnDiFrXqMBhMaOtEH7+rb
	 5s5cGxlZJGo33fc9ksVQKfELOLswg9uhECppGCGfUNM82P3uS+X8SsxM2Ggtpyc+YbfVr
	 gQLkPDJXuacuuJ97dBeH8HyaBhL+73VVl8KUFNWtevQa43mM0WESlXsq4ZKdgE+YHNQ0u
	 ftOZSQW1RK+R86u0b12tsc3BzM+/pYMNv34ynUju/Uho3G9IhiMCyyO+KWEp4LVoaeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Q/4L4r/B";
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F52E606A334
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:01:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F52E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q/4L4r/B
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f715bcb8fcso6438195ad.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 01:01:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797843671; x=1798448471; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :subject:from:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=az9pqhglR6p2Wiqlj5bpFV3h8zmvwFtAKbuXiGI9uVs=;
        b=Q/4L4r/BYOjlY4Ds6n0OXwDEnIY+TLhsB/QWfpUQ0iAGvrA7L41EmoS6Kypmr/xtaM
         wT653SUCjErth5nxe5xXN5CKf2cUcLE1SFA6gdxYPRDAP93l+zoPEOEzMQrWCB8hYo0o
         roZWIKqISp6HRMNB5gt42MmLBU6lTiLK/SWG/rmf9rNRks0P0lnt4CmidXnDuh90Hiiz
         Vm+lMVyIcNeVQRHt11QMnQljs9YLQ0L0jZ/shXg/qcLV3W5RJ39hv7nz4qzhSrliihxP
         CLRlOECHpzsjyALTc9PTSSS71NI3Q1/4UmjCuUaJPNKi/AWuRtC+EqQwEcdrdxB58/OV
         5bmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843671; x=1798448471;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=az9pqhglR6p2Wiqlj5bpFV3h8zmvwFtAKbuXiGI9uVs=;
        b=ly7m7nYhEgDeo2OAEwqFEXQgtJBc8lBdRDO/KPQoVR6LquNOyR+WpPv0z41LY5uj+X
         SueBqy4Z5lFPeGpl6o8QqYqPZZsiEh+AWRTDsk7aYzE2mB141/dqHKjLXQWRHGNfOvYP
         XcomWRf57hq934i0Eiw9UtMmkbR2JF2Y221pF8bRqf+BAXO8xyC5Ca2njMliPOde2m3d
         gKFSkJMbkZABr5SRhwdAzH0x9kh0uVJte4mPg38TKHZfxYaCH4v8fYUNw/hMLju8r6hm
         Ue1WZnv240gw9q8yrpW5wD/mhG+CRroFSE6+epJVBrg8GdOJfDRvcQrRyYryc5wNxs6P
         veDg==
X-Forwarded-Encrypted: i=1; AL+hErETRLf6/U6tX7GrkV0s6mfDyIg8F0H8iCFBnoO6Oq/vIK8dFjmPxs5a+VeRr7g8Or8kvQt/5EY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHreSfhsi1r3w+2TiemA5LGvuy0ysaTt4oFZBS6rNOU5AWukI5m
	0VG1HyjsSuNDr5rG/AVP6cUWEg9yPCHN8xzEhtQbyfwByd7IVhLoIPTe
X-Gm-Gg: AZFdTZdXpPouBO24gZJArR/8Oy489Bww5uLjCa8oupw5PEBhAs6JBAzJH5v8aVktjit
	rrY5mRQINrhR8UBUaT3JOWfQWkLFSNwNGC/irLLy6LNDzyWcW+C223RLHUewBuvkklTV6iJ9RI9
	sVM/UZmBY8mU366K96v3M+/DVOmKTZgGqT7zwLhZQWgPMY4A+mx8c1KlwPUmnMcbD3/6yM3fIBH
	Z0V8tEMwiC8zaN3VarFGDb4h+CH2rcWc+i4P1OqCbMI+pjClbk7sdnuHVjOD4keK2aETj+uxIsw
	uGc5QV3P6U08ya4t4nLX/aBjkm8g/I4JtNHWMNQ/Ybfq6s6/gr3jvmYm9m1+ydx0DFzmgXcKGiy
	wLvU4Tx0F7kCbEoJPlX8V1vembGZju0nVdck0kC6oGAlrQQTi+OwaoCLQ6CFENBQIkpvMT4wf69
	PIpVN5NEC94qIN/uJb2OhtWCoJ+kuaiq0xLWeenoEuarzpaI2qJmrKMqqbsnVa2xCSHBsuP194w
	vLiB56L6iLcwOvsCrRlQJqiGj+p2yFthQ7u1LQJaeVazNHDsteGzsRgqFUoG8MqCpoJHrP7MzVq
	2kt7hOIdaV+nWFjpD06BrSe38ZL4gsv9AkuFVldtJaEd7phf/TE=
X-Received: by 2002:a17:902:d505:b0:2f7:294a:5ee with SMTP id d9443c01a7336-2f7294a0e64mr24572845ad.58.1797843670460;
        Mon, 21 Dec 2026 01:01:10 -0800 (PST)
Received: from [198.18.0.1] ([2407:cdc0:8001:0:185:220:239:110])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097ed7sm4898764b3a.7.2026.12.21.01.01.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:01:10 -0800 (PST)
Message-ID: <06cdc54d-9c78-4f3b-b53b-da5c8582cc1e@gmail.com>
Date: Mon, 21 Dec 2026 18:01:01 +0900
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Wentao Luo <luowentao077@gmail.com>
Subject: [PATCH net v3 2/4] vxlan: fix NULL deref when joining a group without
 a socket
To: netdev@vger.kernel.org, Jiri Benc <jbenc@redhat.com>,
 Fernando Fernandez Mancera <fmancera@suse.de>
Cc: Wen Gu <guwen@linux.alibaba.com>, Dust Li <dust.li@linux.alibaba.com>,
 Hangbin Liu <hangbin.liu@linux.dev>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Kuniyuki Iwashima
 <kuniyu@google.com>, Ido Schimmel <idosch@nvidia.com>,
 Nikolay Aleksandrov <razor@blackwall.org>, Roopa Prabhu <roopa@nvidia.com>,
 Andy Roulin <aroulin@nvidia.com>, Petr Machata <petrm@nvidia.com>,
 Antonio Quartulli <antonio@openvpn.net>, Edward Cree
 <ecree.xilinx@gmail.com>, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <7818c9ae-07d8-4156-b2d1-98e220c3b11c@gmail.com>
In-Reply-To: <7818c9ae-07d8-4156-b2d1-98e220c3b11c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

vxlan_nl2conf() and vxlan_dev_configure() allow combining
IFLA_VXLAN_COLLECT_METADATA with an IPv6 multicast group (e.g.
"external group ff05::1"), even without vnifilter. Before commit
d074bf960044 ("vxlan: correctly handle ipv6.disable module parameter"),
vxlan_sock_add() failed with -EAFNOSUPPORT under ipv6.disable=1 before
vxlan_open() could join the group. Since then, vxlan_sock_add() ignores
-EAFNOSUPPORT on the IPv6 socket, creates the IPv4 socket, and returns 0
with vn6_sock NULL; vxlan_open() then proceeds to vxlan_multicast_join()
-> vxlan_igmp_join() and dereferences vn6_sock.

The same crash is also reached on an external vnifilter device when
adding an IPv6 multicast group while the device is up:

  BUG: KASAN: null-ptr-deref in vxlan_igmp_join+0xb8/0x18c
  Read of size 8 at addr 0000000000000010 by task bridge/729
  Call trace:
   show_stack+0x18/0x24 (C)
   dump_stack_lvl+0x78/0x90
   print_report+0x468/0x5cc
   kasan_report+0xa4/0xf0
   __asan_load8+0x7c/0xd0
   vxlan_igmp_join+0xb8/0x18c
   vxlan_vni_update_group+0x2b4/0x390
   vxlan_process_vni_filter+0xfe0/0x1750
   vxlan_vnifilter_process+0x218/0x270
   rtnetlink_rcv_msg+0x1ec/0x514
   netlink_rcv_skb+0xc0/0x1f0
   rtnetlink_rcv+0x18/0x24
   netlink_unicast+0x4b8/0x558
   netlink_sendmsg+0x2b8/0x584
   ...

Return -EAFNOSUPPORT from vxlan_igmp_join() and 0 from
vxlan_igmp_leave() when the family socket is NULL, since no membership
can exist without a socket.

Also reject IPv6 multicast groups upfront in vxlan_config_validate()
when IPv6 is disabled or an up device has no vn6_sock, so
vxlan_newlink() and vxlan_changelink() fail before committing device
config or default FDB state.

Fixes: d074bf960044 ("vxlan: correctly handle ipv6.disable module parameter")
Cc: stable@vger.kernel.org
Signed-off-by: Wentao Luo <luowentao077@gmail.com>
---
 drivers/net/vxlan/vxlan_core.c      | 11 +++++++++++
 drivers/net/vxlan/vxlan_multicast.c | 12 ++++++++++++
 2 files changed, 23 insertions(+)

diff --git a/drivers/net/vxlan/vxlan_core.c b/drivers/net/vxlan/vxlan_core.c
index d11028b37472..0ee8e5c3773c 100644
--- a/drivers/net/vxlan/vxlan_core.c
+++ b/drivers/net/vxlan/vxlan_core.c
@@ -3905,6 +3905,17 @@ static int vxlan_config_validate(struct net *src_net, struct vxlan_config *conf,
 		use_ipv6 = true;
 		conf->flags |= VXLAN_F_IPV6;

+#if IS_ENABLED(CONFIG_IPV6)
+		if (vxlan_addr_multicast(&conf->remote_ip) &&
+		    (!ipv6_mod_enabled() ||
+		     (old && (old->dev->flags & IFF_UP) &&
+		      !rtnl_dereference(old->vn6_sock)))) {
+			NL_SET_ERR_MSG(extack,
+				       "IPv6 multicast group requires IPv6 support");
+			return -EAFNOSUPPORT;
+		}
+#endif
+
 		if (!(conf->flags & VXLAN_F_COLLECT_METADATA)) {
 			int local_type =
 				ipv6_addr_type(&conf->saddr.sin6.sin6_addr);
diff --git a/drivers/net/vxlan/vxlan_multicast.c b/drivers/net/vxlan/vxlan_multicast.c
index fc43f14afd97..3e9bdaa88226 100644
--- a/drivers/net/vxlan/vxlan_multicast.c
+++ b/drivers/net/vxlan/vxlan_multicast.c
@@ -30,6 +30,9 @@ int vxlan_igmp_join(struct vxlan_dev *vxlan, const union vxlan_addr *rip,
 			.imr_ifindex		= ifindex,
 		};

+		if (!sock4)
+			return -EAFNOSUPPORT;
+
 		sk = sock4->sk;
 		lock_sock(sk);
 		ret = ip_mc_join_group(sk, &mreq);
@@ -38,6 +41,9 @@ int vxlan_igmp_join(struct vxlan_dev *vxlan, const union vxlan_addr *rip,
 	} else {
 		struct vxlan_sock *sock6 = rtnl_dereference(vxlan->vn6_sock);

+		if (!sock6)
+			return -EAFNOSUPPORT;
+
 		sk = sock6->sk;
 		lock_sock(sk);
 		ret = ipv6_sock_mc_join(sk, ifindex, &ip->sin6.sin6_addr);
@@ -64,6 +70,9 @@ int vxlan_igmp_leave(struct vxlan_dev *vxlan, const union vxlan_addr *rip,
 			.imr_ifindex		= ifindex,
 		};

+		if (!sock4)
+			return 0;
+
 		sk = sock4->sk;
 		lock_sock(sk);
 		ret = ip_mc_leave_group(sk, &mreq);
@@ -72,6 +81,9 @@ int vxlan_igmp_leave(struct vxlan_dev *vxlan, const union vxlan_addr *rip,
 	} else {
 		struct vxlan_sock *sock6 = rtnl_dereference(vxlan->vn6_sock);

+		if (!sock6)
+			return 0;
+
 		sk = sock6->sk;
 		lock_sock(sk);
 		ret = ipv6_sock_mc_drop(sk, ifindex, &ip->sin6.sin6_addr);
