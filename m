Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510088;
	b=Ln5DzJjMAW5NkKrLW9CbRIn0+odUS87S/PEl9pFuQWQksKSqbc+F6tbVb1M3uKfmGO8t
	 h3WnT8KeSR6bCUlABpJIYjvwVBnJTbIJps1CNWALMS4UfVzJrrIVak5lNJ2ctaJFzCuFq
	 St6qiQrc8T/AHa34Cw89giWqC482X6/BOlsItyEahoyW6Gw/3/RlWL1SKhDJnUt47GPHl
	 UjKSkUZJHSJ5Tc76qaLsrmMPXJdjKRtAeT8PPnm0CASRzS4Rc6BdPB2Y3YzGTwpDrHcrJ
	 im8Cf8e/ZoQAnX/wvuOMN+oo7BvZKCXA/r7pT3GeiQ1qSuKHIwBnI1Z6vGbGYIovLdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510088;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:
	 X-Spam-Flag:X-Spam-Level;
	bh=FnrD5gRn6uje4YLvTSgvgPpD2vKPlt/xIfSxjwFVpmc=;
	b=omYJCgCOSKik7Bksfjx1V7OB9D3nL3VFbvf4XEtI5f9SNRZZpw9BjIqbJGZ2rIFmYrEJ
	 q+bmDUGbgeUl5VQ8iFbhPlxGFyPdD8HyF/1sH9nSuY96FFRgB6S5RFPsDY+s0KTHeCxId
	 8518LdLmT0jWQ6OJcPypmhKRwzbb+bIFf0yQbSCad9BZilq1TkCDOTRu8ZBOpAkrVKASk
	 WiNBDmeUoE5ay1ZK4cXs7W+UqBTismLWzRAWYT3m6/jM1eRUUpgoHhHAt98M82hUq6fYQ
	 3ZWiOm2xrR+UKfl5d2HZMmJiFKZyzMBa+C6sXYxHvzC9uh4q3lSnvTiZ+s94rHTCUIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=I00V8zVX;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=h38Ot4QN;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=I00V8zVX;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=h38Ot4QN;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 441DA606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 12:21:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 441DA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=I00V8zVX;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=h38Ot4QN;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=I00V8zVX;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=h38Ot4QN
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 040F2221BA;
	Thu, 17 Dec 2026 12:21:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797510077; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FnrD5gRn6uje4YLvTSgvgPpD2vKPlt/xIfSxjwFVpmc=;
	b=I00V8zVXnjvLmkdzBHacS5Q/rsUt+B1do77rBdP5mPik12T3JFpcAsKIu8yTciHhIflaTa
	G64cAmWJPqraSOP4yislxGXUYDLyi3OH1xzFXhiseEa0iL5fxDTyXcTg1MoybbJ2iKdApO
	u4dEoYXm5tDY4RtXg1sw6yK8O3hPRfw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797510077;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FnrD5gRn6uje4YLvTSgvgPpD2vKPlt/xIfSxjwFVpmc=;
	b=h38Ot4QNTzz9Vt/69tHnDacyGpceYl1ZGbQ7BM8IQ+y/nDhyx3ZEtXh2mjjGShR7L1AbKq
	4jz4UZR14jwN7rBg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797510077; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FnrD5gRn6uje4YLvTSgvgPpD2vKPlt/xIfSxjwFVpmc=;
	b=I00V8zVXnjvLmkdzBHacS5Q/rsUt+B1do77rBdP5mPik12T3JFpcAsKIu8yTciHhIflaTa
	G64cAmWJPqraSOP4yislxGXUYDLyi3OH1xzFXhiseEa0iL5fxDTyXcTg1MoybbJ2iKdApO
	u4dEoYXm5tDY4RtXg1sw6yK8O3hPRfw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797510077;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FnrD5gRn6uje4YLvTSgvgPpD2vKPlt/xIfSxjwFVpmc=;
	b=h38Ot4QNTzz9Vt/69tHnDacyGpceYl1ZGbQ7BM8IQ+y/nDhyx3ZEtXh2mjjGShR7L1AbKq
	4jz4UZR14jwN7rBg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 230061348F;
	Thu, 17 Dec 2026 12:21:16 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id l2QbA7zTI2stFwAAD6G6ig
	(envelope-from <fmancera@suse.de>); Thu, 17 Dec 2026 12:21:16 +0000
Message-ID: <6c4cab49-321f-4166-8ef8-a33fba59e8e6@suse.de>
Date: Thu, 17 Dec 2026 13:19:39 +0100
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
 Jiri Benc <jbenc@redhat.com>
Cc: Wen Gu <guwen@linux.alibaba.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Kuniyuki Iwashima <kuniyu@google.com>,
 Antonio Quartulli <antonio@openvpn.net>, ecree.xilinx@gmail.com,
 stable@vger.kernel.org, linux-kernel@vger.kernel.org
References: <57fbe990-2291-4680-8434-0aa6900062da@gmail.com>
Content-Language: en-US
From: Fernando Fernandez Mancera <fmancera@suse.de>
In-Reply-To: <57fbe990-2291-4680-8434-0aa6900062da@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spamd-Result: default: False [-11.79 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	RCVD_TLS_ALL(0.00)[];
	URIBL_BLOCKED(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[14];
	TAGGED_RCPT(0.00)[netdev];
	MID_RHS_MATCH_FROM(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[linux.alibaba.com,lunn.ch,davemloft.net,kernel.org,redhat.com,google.com,openvpn.net,gmail.com,vger.kernel.org];
	FREEMAIL_TO(0.00)[gmail.com,vger.kernel.org,redhat.com];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email]
X-Spam-Score: -11.79
X-Spam-Flag: NO
X-Spam-Level: 

On 12/16/26 1:23 PM, Wentao Luo wrote:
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

Reviewed-by: Fernando Fernandez Mancera <fmancera@suse.de>

Thanks!
