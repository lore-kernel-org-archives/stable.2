Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797488081;
	b=Bs4/3dvX1UyD5/jnpgsLp9r1mtiVJ+WKjNp1gliiYoXcBhQkdefgcfUJuMcVYN3k01BE
	 lInrTxQUNusuPlfROem6Gu/GXxjoPEP/jZ7kVY2o04L5VeZWK9ZOqs94UOeVrFe+tvZXo
	 VV6ifSXZ+693Hx4Y8HREka3yynPP3RkElWRjG7yCnP64kUHsytfueEXRk+qu43Wldu286
	 glmledZ70g9+ucz9R0UBYvAsndcWCTgIOu7GCplnXc3o/NS3Ufn+0gvBSpycRqzhNuDDC
	 vQChKaCONhxgBJGZ10C2r0L9COK1EDw9YPzn2w9ZsUlYMk/UwJG9VWa9OEs+9akLR6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488081;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ZL9E5xwl3rj3HLY/gb7LdsDlmaFlEREjlV4Zzpc8SEM=;
	b=PlelSoZUctyKrx56TD8DNg3Wl+JpJzXmdgUJlNAoYA4eOPgNPQGOQx4CDYcnYQHngpSP
	 odRCwm5X4LFTsfPY8oHM5J3YW78NbEXVkc87xFpkhjzwA84eu8/U/j9ByG//u8aonsTRq
	 9t9/f+Qtd357/l4+vgoWfNNYUPYBmOdjM/jyxhM/FPrEcqwU64LEpv6Qm6dMpNh4FEOxD
	 1YesuXFnjFvxaRChDTQ+JM/7z41sKqIOLbNsNAa2EYs4p4OFEwGBjAR6feC6Ht8UMiuXg
	 HSYgvEvETwH5HGftFly+LfLlovIY+SmOevHBwec3eAE8IBLlVF125nYE1Zs0tyqJTbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Q7qzzCS1;
	arc=none smtp.remote-ip=115.124.30.100
Received: from out30-100.freemail.mail.aliyun.com (out30-100.freemail.mail.aliyun.com [115.124.30.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E0A2606A31D;
	Thu, 17 Dec 2026 06:14:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E0A2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Q7qzzCS1
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797488075; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=ZL9E5xwl3rj3HLY/gb7LdsDlmaFlEREjlV4Zzpc8SEM=;
	b=Q7qzzCS1TfZHXuF8DHKC/bIWHyyyrdO3iPjoiGTeMzi+Td1w2lcaMkKv8l82ybClbMk8P/dC7PtEWUwkO+S0NkBm6wklfuEhJCbh/bIdS14O3CEH9tVHujGAABvv/nvonXUboRuWQSbyt6TTsVi/8pOq9eHs8yCiWqGzpUjqqcY=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R941e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=guwen@linux.alibaba.com;NM=1;PH=DS;RN=14;SR=0;TI=SMTPD_---0XHap-zI_1797488073;
Received: from 30.221.130.211(mailfrom:guwen@linux.alibaba.com fp:SMTPD_---0XHap-zI_1797488073 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 14:14:34 +0800
Message-ID: <1decc62c-c15f-4fb4-b951-23dedf432a9a@linux.alibaba.com>
Date: Thu, 17 Dec 2026 14:14:33 +0800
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
Subject: Re: [PATCH net v2] vxlan: fix NULL deref when joining a group without
 a socket
To: Wentao Luo <luowentao077@gmail.com>, netdev@vger.kernel.org,
 Jiri Benc <jbenc@redhat.com>, Fernando Fernandez Mancera <fmancera@suse.de>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Kuniyuki Iwashima <kuniyu@google.com>,
 Antonio Quartulli <antonio@openvpn.net>, ecree.xilinx@gmail.com,
 stable@vger.kernel.org, linux-kernel@vger.kernel.org
References: <57fbe990-2291-4680-8434-0aa6900062da@gmail.com>
From: Wen Gu <guwen@linux.alibaba.com>
In-Reply-To: <57fbe990-2291-4680-8434-0aa6900062da@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 2026/12/16 20:23, Wentao Luo wrote:
> vxlan_nl2conf() and vxlan_dev_configure() allow combining
> IFLA_VXLAN_COLLECT_METADATA with an IPv6 multicast group (e.g.
> "external group ff05::1"), even without vnifilter. Before commit
> d074bf960044 ("vxlan: correctly handle ipv6.disable module parameter"),
> vxlan_sock_add() failed with -EAFNOSUPPORT under ipv6.disable=1 before
> vxlan_open() could join the group. Since then, vxlan_sock_add() ignores
> -EAFNOSUPPORT on the IPv6 socket, creates the IPv4 socket, and returns 0
> with vn6_sock NULL; vxlan_open() then proceeds to vxlan_multicast_join()
> -> vxlan_igmp_join() and dereferences vn6_sock.
> 
> The same crash is also reached on an external vnifilter device when
> adding an IPv6 multicast group while the device is up:
> 
>    BUG: KASAN: null-ptr-deref in vxlan_igmp_join+0xb8/0x18c
>    Read of size 8 at addr 0000000000000010 by task bridge/729
>    Call trace:
>     show_stack+0x18/0x24 (C)
>     dump_stack_lvl+0x78/0x90
>     print_report+0x468/0x5cc
>     kasan_report+0xa4/0xf0
>     __asan_load8+0x7c/0xd0
>     vxlan_igmp_join+0xb8/0x18c
>     vxlan_vni_update_group+0x2b4/0x390
>     vxlan_process_vni_filter+0xfe0/0x1750
>     vxlan_vnifilter_process+0x218/0x270
>     rtnetlink_rcv_msg+0x1ec/0x514
>     netlink_rcv_skb+0xc0/0x1f0
>     rtnetlink_rcv+0x18/0x24
>     netlink_unicast+0x4b8/0x558
>     netlink_sendmsg+0x2b8/0x584
>     ...
> 
> Return -EAFNOSUPPORT from vxlan_igmp_join() when the socket for the
> address family is NULL, and return 0 from vxlan_igmp_leave() since
> there is no membership to drop.
> 
> Note that vxlan_igmp_leave() can still be reached with vn6_sock NULL
> after a failed join: vxlan_multicast_join_vnigrp() runs its rollback
> loop when the first join fails (vgood is NULL), and
> vxlan_vni_update_group() stores vninode->remote_ip before joining so a
> subsequent stop, delete, or group update calls vxlan_igmp_leave().
> Returning 0 lets those callers continue instead of aborting on a missing
> socket.
> 
> Fixes: d074bf960044 ("vxlan: correctly handle ipv6.disable module parameter")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wentao Luo <luowentao077@gmail.com>
> ---
Reviewed-by: Wen Gu <guwen@linux.alibaba.com>
