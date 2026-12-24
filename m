Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091775;
	b=tu8QRKngnll0Fkolpo+2mxvA5OlXrOkapnHOEiaW5FYlP8apwKdn/UNu+bX3Dswjf7c4
	 EeTLv78SpJJGYSfqpOBPJg6lXaaZ2jbev96o9cOZJ0SaDvAQKLI6hv1qNJPc0vKOp22qN
	 aIsWdXEROkFEv1+7WTq9mrVgQjlDXP35DypM9DCuPQF4X4Q4qlrsWdVfdA7ePoG4TdyFL
	 3W2akuAmqfNS0smzzUeMYABXk1chq5PYs/A21KGsJlz84kUWtVjyYCl0UybyWZF3A1h6E
	 tIliuj9j0CQ6zb8yAC1yF3rsmMkQqpkJXIFN6KDqoioG2LDgi4J+5c2G6Y4J/jNoXWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091775;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FK5xMlEaUDnyj0/j6HlDiRa6EjK0LlG/m28hY5B+T5g=;
	b=UlNcJUkAKGM+ybepp5fAWU157f4UukQEVkpWldt0pk2B2/MrBSpeW/roI/pdJxk5dbJb
	 uBDMoEtmj/MSu7riknpEPNMwsmmoXRr55gM/ntycFfRQ2X1NpDbTTRUJf6Qg43iLwwdo6
	 FVDvTK/tb6R71bf/iU1/bm674Ekxhm9I25IBFnHeCgJUry5TybDHcxGPnP9LUCV7bhm9F
	 Ra8c4i3zGj/CbVvdT/vgSsmjvIZ5ktjCPHGB66XToVEbxaBZ2r8QhSKXQ07iPKVE00Unb
	 d1L0i7LN9fp3JNht98DiZsq3nCqqPieS0wpgbINy1pG070p8aHZuz0mzSpZJ5P8+oFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YRQNUzGO;
	arc=none smtp.remote-ip=95.215.58.111
Received: from out-111.mta1.migadu.com (out-111.mta1.migadu.com [95.215.58.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5DF0606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 05:56:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5DF0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YRQNUzGO
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=kKtkw6XIrpAYtdaUFpXAMgoIndZ64LhXbWx3gaG3Omk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798091772; v=1; x=1798696572;
 b=YRQNUzGOhoJebUBE6FvqKmpOW9nKLmzYReemaTkKaeI12cl64qt6KzWX80mZ1eYdMolSAwcE
 pHGN5B1JyM+b7JV9dPzjWuzAU/8LeLhqawGkyjCRAYxHgdzOg5ZEDv+BnDBHt5HFUobEOBQrvwx
 JQT2gHJP2E580bMcwQrAyDwQ=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ebe2bbafaaa4de89;
	Thu, 24 Dec 2026 05:56:12 +0000
X-Mizu-Trace-ID: ebe2bbafaaa4de89
X-Migadu-Flow: FLOW_OUT
Message-ID: <b85bed9c-51f9-4494-9ebe-91d4c9870ada@linux.dev>
Date: Thu, 24 Dec 2026 14:56:01 +0900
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
Subject: Re: [PATCH net] net: do not parse a link layer header that is not in
 the skb
To: Xiang Mei <xmei5@asu.edu>
Cc: netdev@vger.kernel.org, co+13e83f91cbf498cb@bugs.sh,
 stable@vger.kernel.org, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, Simon Horman <horms@kernel.org>
References: <20261224003554.3267917-1-xmei5@asu.edu>
From: Xuanqiang Luo <xuanqiang.luo@linux.dev>
In-Reply-To: <20261224003554.3267917-1-xmei5@asu.edu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026/12/24 at 9:35 Xiang Mei wrote:
> dev_parse_header() calls header_ops->parse() without checking that a MAC
> header is present.  eth_header_parse(), installed on every ether_setup()
> device, copies six bytes from offset 6 of skb_mac_header(skb)
> unconditionally, so on an skb with an empty MAC header it reads past the
> frame into the neighbouring slab bytes.  packet_rcv() and tpacket_rcv()
> put that in sockaddr_ll.sll_addr and packet_recvmsg() copies it to
> userspace.
> 
> Callers used to be safe because dev->hard_header_len bytes sit in front
> of skb->data, but that is only checked when a header enters the stack,
> not where ->parse() reads it.  tc act_mirred pulls the MAC header off
> when it redirects to a device that expects the network header, and
> __dev_queue_xmit() on the target then does skb_reset_mac_header(),
> leaving a tap with skb_mac_header_len(skb) == 0.
> 
> Only call ->parse() when the MAC header spans dev->hard_header_len;
> callers already treat a 0 return as "no address".  hard_header_len is the
> bound rather than min_header_len because ->parse() reads fixed offsets
> sized for the whole header: ipgre leaves min_header_len at 0 but
> ipgre_header_parse() reads offset 12..15.

skb_mac_header_len(skb) can legitimately be smaller than dev->hard_header_len.

Several Ethernet drivers add TX overhead to dev->hard_header_len (e.g.
rndis_host, smsc95xx, thunderbolt) and upper devices inherit it, while
skb_mac_header_len(skb) stays ETH_HLEN (14) on valid frames, so they would
all lose sll_addr. Even ipgre sizes dev->hard_header_len from TX
o_flags/encap_hlen, which can exceed the incoming GRE header length on RX.

> A reproducer taps a gretap device fed by two mirred hops and reads
> sockaddr_ll.sll_addr back out of recvfrom(2).  With a 96-byte frame
> carrying frame[i] = i the disclosed bytes name their own offset, which
> pins the read to skb_mac_header(skb) + 6 with mac_header == skb->data:
> 
>   step 1: geometry check with a 96-byte frame (frame[i]=i)
>       g16 : sll_halen=6 sll_addr= 14 15 16 17 18 19
>       g15 : sll_halen=6 sll_addr= 14 15 16 17 18 19
> 
> On a 16-byte frame the same six bytes land past the end of the frame, in
> the slab object holding the skb head.  Freeing sprayed 700-byte AF_UNIX
> skb heads into that slot returns their contents, including a struct page
> pointer:
> 
>       round  38: sll_addr= ff ff c0 5b 45 00
>                  == struct page * 0xffffea0000455bc0, a vmemmap address
>                     for a page the reproducer owns
> 
> With the patch sll_halen is 0 and sll_addr stays zero on every device.
> 
> Cc: stable@vger.kernel.org
> Fixes: 70cf3dc73132 ("net/sched: act_mirred: Pull mac prior redir to non mac_header_xmit device")

I don't think this started with 70cf3dc73132. Redirecting from tun ingress
to an Ethernet device leaves an empty MAC header too, even with the original
mirred code. I'd use:

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")

> Reported-by: co+13e83f91cbf498cb@bugs.sh
> Signed-off-by: Xiang Mei <xmei5@asu.edu>
> ---
> A PoC triggers the leak on a stock latest upstream kernel.
> 
> The missing check is much older, but before 70cf3dc73132 act_mirred only
> pulled the MAC header when m_mac_header_xmit was set, so a redirect to an
> ARPHRD_TUNNEL device could not empty it.  That is why Fixes: names the
> mirred commit and not 1da177e4c3f4.  Happy to switch if you disagree.
> 
>  include/linux/netdevice.h | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
> index e7a91d3febc0..4c4e36d86d0f 100644
> --- a/include/linux/netdevice.h
> +++ b/include/linux/netdevice.h
> @@ -3585,6 +3585,10 @@ static inline int dev_parse_header(const struct sk_buff *skb,
>  
>  	if (!dev->header_ops || !dev->header_ops->parse)
>  		return 0;
> +
> +	if (skb_mac_header_len(skb) < dev->hard_header_len)
> +		return 0;
> +
>  	return dev->header_ops->parse(skb, dev, haddr);
>  }

Calling skb_mac_header_len(skb) without checking skb_mac_header_was_set(skb)
can trigger DEBUG_NET_WARN_ON_ONCE() and wrap u32, bypassing the check.
dev->hard_header_len would also need READ_ONCE().

Hmm, since there are only a few ->parse() callbacks in the tree, I think
validating the actual length each one reads (ETH_HLEN in eth_header_parse(),
sizeof(struct iphdr) in ipgre_header_parse(), etc.) would be cleaner and
safer.

Thanks,
Xuanqiang
