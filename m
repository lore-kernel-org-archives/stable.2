Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423807;
	b=qtVZVrCEMcFEo5ZC9MrWiv36YWTiDrOF7TIWQ9ox/uK33gooS2s3VSDWjFxPqBd4+Ssm
	 ecMJ4aoaU3qeNxWJw51tzEUxwcbfE7U2piLV8q7oxJD54KSRcXNC/iHufDiGdguZwoOuk
	 bgIo49vcFDU/Y6PDsnizy+izQKaKD3V0FGj0sBIzf19sNl7qO/S4zf3tPt1pYZQseXXZ4
	 Qso84aSe/6y9u+sgdpO1/VUuZ41qpNLuYbDBIgfvhDJPS/+P/CaiUZ+Tcw30nJogGvEPW
	 XePslhMUIqk+5v7xk7GcOrBLeaI6kvrpSBxW1MQ+E9i+p/w2nzrespXOSHlzXXu/cNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=P2rjq/Mx/z3JeWNB5OjPyk4f9Hv+B6glMhRUuQDJR5Q=;
	b=SPDMuymopoXvislW49fUGDkE+56PWdOP+kd5icV90dzM1zGouSCvng7U/QD3MeqHrWXd
	 ylT8hnXTRuc+UeeM0BHlzRIZXQ+EAKuMK7z9GdqegKHTRG4kaSRVFP6DM9rjfgAGLZqrn
	 m+hRr1iZ8pvAvDu8eG9CoU15MgRWWX2Fd0HLICdIf4hhdLD9nUjmFOJihFz/jp9ZY4fzY
	 kDKdLhT9rBDgbyDMf/xZsovsCtkSoFFZAkblarUq0aPLRzfalBxACiDYcubXWg/Ja7LI+
	 hOdJwA15J6X70z/sQrZgCcDynQcJ+icBqBVt9Bgi2EYbVLKj3xMIZm1lOFu8miD7k7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WXphF7iZ;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60159606A324
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60159606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WXphF7iZ
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so977360a12.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 04:23:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797423807; x=1798028607; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P2rjq/Mx/z3JeWNB5OjPyk4f9Hv+B6glMhRUuQDJR5Q=;
        b=WXphF7iZ49j0eGshl3YJCiH1Ru2pXApmFlKQhvxOY1ep+QVwyHdOAUje1uS6k8RcOx
         pQ7/XLYuWr0BjW3uVaQOjjLTf8gBHuhc0H1737zFTiZpFL+7NInldtAVpjqUU2nWKT+s
         7PArSGn74kX0Sb95QiVPrqOkrawqD2KqObUGmM5lgVjYrYiz1+XNMCvp+t7uQ82Suvce
         UyqnOnWj1oyHG7x4qHcmlc69TwreuPlOhIDY3uyLbcqDZNtlRIjM4EFjz1AL1iAiLzp+
         5vCurFWE04gjZefMW0aUE9dxNAolGzlV5PxZn2RyN/2FtYhfC3WIBpjGjtZQU98UJdoV
         Ko2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423807; x=1798028607;
        h=content-transfer-encoding:content-type:cc:to:subject:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P2rjq/Mx/z3JeWNB5OjPyk4f9Hv+B6glMhRUuQDJR5Q=;
        b=zMWXIriz528ByaAbYJBEmCDwTGA21nEl4CcIUmmIVcsy8Hhti6wxuzGztFrtAzp7kx
         p2Ljvt6djkJvK28KMPE9FDgEPAuoXKYF8KK6yn9EFcN1I5uc97+I2Lpj88FYG+19BM96
         jwp+jcuShiLlaIkze4AOSjvdgMcS24N2h8Ihqb1KaaHqVnNwT3Ct7+Cwh2j28JZKAyBb
         JqCjuPfO6OUOUSnBx9qfLUjfFVJEVepc9f65TqlotTCrSOZmNphGjWSX5rIuIzYm6FWX
         Pd1PYmpQsRVvqfP+abm9qI+8Qmy/1sTawrhxlNetEiwLjJ57gPAdrMskF0T33mseM/Ll
         Q/Ig==
X-Forwarded-Encrypted: i=1; AL+hErHVXaXJ6/T+E9bEjb8SjDsN4rHadzNSekRp+ZF3mwaAZ013vBkcjqvXi8NGoE5jtQIl353u7BA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhT7txeeFzT/DItNKl5W9T82K7YKkzpCYkptCjSS9yfoDEuKdN
	iCnBpDgsb9kH+k9NXM5HeXkyF8N7h12IuQN/7iqQ3DxdBsvmEH24f/Lr
X-Gm-Gg: AZFdTZdETTzmGNox0secsDetzH88Cj8GQ5vCukEJJL3J0NqaNH7kJQOVwPxhoW6gZ44
	zPlU+PLAGBbeCIFjVv8rHjtekCUEinExxJ336fX3dOszLkccz0qXcfhBdENYfLpg7vGF4iPDdB4
	rZB3hgfkskQK+nTel9qYx1o50fcjLb+Vv0/+QwrvVeejJpR9izkfqQqyXu//p6qVjZ2PEt92N33
	MGevoKxx9ReQgBghlIUMuAr74j0ov6g4KfI6u8MUMtcy2fI/7YMxA9rFbl+RpKHRg78NpzYrADv
	CSRGWphxWnBTtsmXJYTJAQZo/fGoVH2/Fy9C5omA8j77z0CveBOjPnSvsDMwnWGKBDhhTuBbIbq
	cO1cxPNdOCjJH5zlmocloPON2vKhYhS63SpKBK9j8okMVJKFV2wsY5SXqjvG1tDS+QpVF+zmL8H
	OU9Rb7KRAmhsmgAAERySBRq5xTeEdHkZjD2YRYmhKbO9tf/1B/hZWbidN9YdVd/EQMciKTCekV5
	Na1D3V6cthjrX1fJTDS8aNFyzrLhmqV1SErQJge0mP6lpe2wH13q4FZp46JL/7/zpVVjXTTIVZh
	v/v8G2oYutmoyyN7pzMlt2WKolvx1UDAeGEzhN2/ar7OyC4pUjt0
X-Received: by 2002:a05:6a21:8b0c:b0:3e2:86b6:9bf4 with SMTP id adf61e73a8af0-4285efcca5fmr2085172637.14.1797423806501;
        Wed, 16 Dec 2026 04:23:26 -0800 (PST)
Received: from [198.18.0.1] ([2407:cdc0:8001:0:185:220:239:110])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae6372esm2526867a12.7.2026.12.16.04.23.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:23:26 -0800 (PST)
Message-ID: <57fbe990-2291-4680-8434-0aa6900062da@gmail.com>
Date: Wed, 16 Dec 2026 21:23:21 +0900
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
Subject: [PATCH net v2] vxlan: fix NULL deref when joining a group without a
 socket
To: netdev@vger.kernel.org, Jiri Benc <jbenc@redhat.com>,
 Fernando Fernandez Mancera <fmancera@suse.de>
Cc: Wen Gu <guwen@linux.alibaba.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Kuniyuki Iwashima <kuniyu@google.com>,
 Antonio Quartulli <antonio@openvpn.net>, ecree.xilinx@gmail.com,
 stable@vger.kernel.org, linux-kernel@vger.kernel.org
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

Return -EAFNOSUPPORT from vxlan_igmp_join() when the socket for the
address family is NULL, and return 0 from vxlan_igmp_leave() since
there is no membership to drop.

Note that vxlan_igmp_leave() can still be reached with vn6_sock NULL
after a failed join: vxlan_multicast_join_vnigrp() runs its rollback
loop when the first join fails (vgood is NULL), and
vxlan_vni_update_group() stores vninode->remote_ip before joining so a
subsequent stop, delete, or group update calls vxlan_igmp_leave().
Returning 0 lets those callers continue instead of aborting on a missing
socket.

Fixes: d074bf960044 ("vxlan: correctly handle ipv6.disable module parameter")
Cc: stable@vger.kernel.org
Signed-off-by: Wentao Luo <luowentao077@gmail.com>
---
Changes:
v2:
  - Return 0 instead of -EAFNOSUPPORT from vxlan_igmp_leave() when the
    socket is missing so callers do not abort when there is no membership
    to drop.
  - Document the rollback and failed-update paths that reach
    vxlan_igmp_leave() with vn6_sock NULL. (Fernando Fernandez Mancera.)
  - Rewrite the commit message around the vxlan_open() bring-up path to
    clarify why d074bf960044 is the introducing commit. (Jiri Benc.)

v1: https://lore.kernel.org/all/b397156b-c184-4061-a9d5-52cce5c4f07e@gmail.com/

Simplest reproducer. Build with CONFIG_IPV6=y and boot with
ipv6.disable=1:

  ip link add vxlan0 type vxlan external group ff05::1 dev lo dstport 4789
  ip link set vxlan0 up

The NULL pointer dereference is then reproduced.

 drivers/net/vxlan/vxlan_multicast.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/net/vxlan/vxlan_multicast.c b/drivers/net/vxlan/vxlan_multicast.c
index a5ef6f66f00d..6341cf3da44d 100644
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
