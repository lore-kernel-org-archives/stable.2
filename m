Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467956;
	b=S7R7nL/213DINFZ2yn7ANF7x/TqMpfwu13sOgeCflsDxciJQyhx4ZLISogQXlJHkF7ej
	 dSZv6ejbTQd79Mg6IGpOMs0pgjAliQe6FbwN1pLXZ7oImw2OT5PNSB7qqg8BuXFgA2vSg
	 vWOuImGDs0WQSb+r2zEqbc55k3pcgfxG2cq7LQ3ftd3IOC26SjDK1rAQM1WPuMmzLcwK4
	 WQ+KjpHRR/eln/VMw4JKrwdrLVMBItoR7uOe/ZztTRBlSLG0UudB3/kPjj0L5e4oa0svb
	 BWea24hzxSupYNkc4aTjoSsp9f2MP/GoEI5cujjtPNKNwkKYORWAdRWuTRG7DAyPqPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RE/85VV7dViDFDGfYaOgMeZA0It/alVfCxlfmfmI4Wk=;
	b=HfCbB26/v1hM4KT4SgcjoTDLvdvQFyY6xhHH9mXEhSJJMpqk4KV7H7yQidddGOAuXMz2
	 fISUvDVDRnBr2eE6XLJP3S/Pac6SbGPZDvMrdv6efdR8nEO9gvin6oKclEuKljylRuWPL
	 dzb2CE0HdHRCmNDpk4PLKvbCT88NDx+DtLn/vQxkNv6LM59VaUsfS7CCUApZaFJJe6EIF
	 p1QyvD30tuQTxK8b3Ak5puhjukbbaY+eaedTvmwW34WyOF4ion6izvJfnVj16CSYDK7CV
	 9BQZ4IjRGjfr7xtVsUE+tpfyIpSuY1kAznsAi+Vgi3F5E/lXjJljqsXp8ZqTW0KBmng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b="j5T+Gcd/";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 446D9606A6AC
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 14:25:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 446D9606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=j5T+Gcd/
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so3325214f8f.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 06:25:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1798467951; x=1799072751; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RE/85VV7dViDFDGfYaOgMeZA0It/alVfCxlfmfmI4Wk=;
        b=j5T+Gcd/KChT8F9JOaeRd/JmEvqTeyyQD0etlikMbuGPXHa65RSoso3wJGsrJJ0M3e
         BeTWF0C1n8ld+iQIvmXg1QHhasscO0KHnzlEqK+IXIQqT74UJ/1yj1G7L8j2uAH9c6ew
         DR+MTSsFfKBjn63Xv+iGNYY8n1xB63t2ujHWe42mTf2KOYi3A5SWHg0S3J7tMif8QrDe
         xTL/DNEYqdNJWwRg7uKRXLWQj3ZAr+Y6bnIiM8a1zU+q1cggh8xjSRAQ+8bmgUQRXsJ+
         vDjklbATsC9mwmeRNHsOwtXDI9QNrff/S0KN359qij/463yHTOU6hPqr01VhtVoTbaDK
         OoSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798467951; x=1799072751;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RE/85VV7dViDFDGfYaOgMeZA0It/alVfCxlfmfmI4Wk=;
        b=TITwPneJnhuU21cmOW1iGv1wOsEv6vQnqHcS6+FOBvF8gzzBbGjkKtl7WE0NPxTJjM
         z+wAXlyL+Ym+LNH1qmXEYyMVIHOi2RPqnZBENrrSxndVj3bPLJgcB8PbExw2Vd8rUy1d
         3EkEY2H7FaE75OIsR90FptRQZ9P7QSkAJ9DkfjR95xt3zWF3Ep4xClQzY66qRYWSTxqD
         CGnhN0pd4TiopAtAZLqvRhdDz/OYQFsX1fj0tyJl/nrfJuc3XZ4XMw6hJQ4Xpy/s0rRo
         ReDZmEqK7Tm73weru43ubEtg2UVYkYMMoEihHePIjx97NlOz5nntP297bHrCtvKG5LAR
         B3KA==
X-Forwarded-Encrypted: i=1; AL+hErEnUhj0k/1uU9Y2eTzTkZFsHq6R9YQExNntK/zBUye2/Cie6VRcAyKt5AqU90ck3ucP+xSX9Ak=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5733gdgietnKYtTUU8pWfZsU6gKHhV4spObtComHcESkgpUsY
	xvYexL1nIjEc3wDn0/8fulSenBe+RzZ4dCaH4wd6Ec2sKAxutszLeojlr80/RvI8cow=
X-Gm-Gg: AZFdTZe4iJRlAO9qoGSED3VhD2YWH9xn0kiYk2tQMasdrJcpfGdLAA0Bohw4oM5J+68
	xx7xl5JxYr4o6i2Diue3Mn7zdZ6NpUd0Btfrw6W035szNrxCcAKGjIXYIDsULxTog21scWTOWBm
	o2n0t3/L+bjf+wYQd8fzI8pbxQ8jT+jHGNAz39mBRejlTOrDJXB/GKmwvsHTz8b155jXSVpsTAb
	s0Pfu0O9j6K8scy/oKHtaeDRwwStQKBOTnW/LRHw/SaTi1S4uPKBAnB9b+B3KTq2ZzuEPLC/uNx
	/leKwj4PAJgZOEUOAdxrVRKsIabmdsXhwsBrxkamWeYLmjCZpDmcOhzMCgdygKxIWdBgZ2l61sN
	DPI/Vbi4Rui5VfEUf/AsvSZ3ERsUkmkrlNxhEJVvMWe1pgUNOpcwTOselAMRSGFDDIwa0j4cCtW
	1t0hhqmJD8pxr7RtU3mvYmI0I9Uzwy+llwfI/0j81/jRyCmeVF/8YCmnfgrDlEuYIqvxKXtO8kh
	jT7kTsI0VdWuJ4aDKFDPiLeNjUr8KfEIW/RvpZ4seZ/y4T2yUFBi8ms9EVxYbjkbMCKQLCA0p0l
	Q/NIpYZ4cjE02xJ3xyfkspJUhEgOaZidGBp74qxyykYe1fVexvJ45wvdShYnJk78oTqCIaKlzLG
	iKA==
X-Received: by 2002:a05:600c:3b0e:b0:4bb:e561:dda3 with SMTP id 5b1f17b1804b1-4bdd4b23460mr311279355e9.23.1798467951103;
        Mon, 28 Dec 2026 06:25:51 -0800 (PST)
Received: from [192.168.0.102] ([109.160.72.185])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bddfe1fc2fsm254313705e9.0.2026.12.28.06.25.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 06:25:50 -0800 (PST)
Message-ID: <cca066df-e365-4dae-adfa-33bc3d06cb82@blackwall.org>
Date: Mon, 28 Dec 2026 16:25:42 +0200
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
Subject: Re: [PATCH net] net: bridge: drop packets without an Ethernet header
To: Minjun Choi <sbfmt06@gmail.com>, Ido Schimmel <idosch@nvidia.com>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Shmulik Ladkani
 <shmulik.ladkani@gmail.com>, bridge@lists.linux.dev, netdev@vger.kernel.org,
 bpf@vger.kernel.org, stable@vger.kernel.org
References: <20261228115219.875-1-sbfmt06@gmail.com>
Content-Language: en-US
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261228115219.875-1-sbfmt06@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/28/26 13:52, Minjun Choi wrote:
> act_mirred can redirect packets from a device without link layer header,
> for example an ip6gre tunnel, to the ingress of an Ethernet device. The
> MAC header offset is then the start of the payload. If the Ethernet device
> is a bridge port, the bridge takes the payload for the Ethernet header,
> and doesn't check that it is long enough.
> 
> The ebtables targets snat, dnat and redirect write to that header. With a
> payload of 8 bytes that ends at skb->end, ebt_snat_tg() writes the last
> four bytes of the new address to struct skb_shared_info. One of them is
> nr_frags, and skb_release_data() then releases whatever is in frags[],
> which is not initialized:
> 
>   BUG: kernel NULL pointer dereference, address: 0000000000000008
>   RIP: 0010:skb_release_data+0xc8/0x200
>    consume_skb
>    dummy_xmit
>    dev_hard_start_xmit
>    __dev_queue_xmit
>    br_dev_queue_push_xmit
>    br_forward_finish
>    __br_forward
>    br_flood
>    br_handle_frame_finish
>    br_handle_frame
>    __netif_receive_skb_core
>    netif_receive_skb
>    tcf_mirred_to_dev
>   Kernel panic - not syncing: Fatal exception in interrupt
> 
> An unprivileged user can do this in a user and network namespace.
> 
> Drop packets with less than ETH_HLEN bytes between the MAC header and
> skb->data. There can be more, a VLAN device with reorder_hdr off leaves
> the tag there. bpf_redirect() and generic XDP also check for the header.
> 
> The bug was found, and this fix and changelog were written, with the help
> of an AI assistant (Claude). It was tested in QEMU on x86-64: the
> reproducer does not crash the kernel anymore, and ping still works between
> bridge ports, with snat and dnat rules, and with a VLAN device as port
> that has reorder_hdr off.
> 
> Fixes: 53592b364001 ("net/sched: act_mirred: Implement ingress actions")
> Cc: stable@vger.kernel.org
> Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
> ---
> The reproducer is not posted here, I send it to the maintainers separately.
> 
> act_mirred itself can't refuse these packets: redirecting packets without a
> link layer header to an Ethernet device is a normal setup, for example from
> ppp to ifb.
> 
>  net/bridge/br_input.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/net/bridge/br_input.c b/net/bridge/br_input.c
> index 74f8436dd90..4ec5b150ad0 100644
> --- a/net/bridge/br_input.c
> +++ b/net/bridge/br_input.c
> @@ -361,6 +361,12 @@ static rx_handler_result_t br_handle_frame(struct sk_buff **pskb)
>  	if (unlikely(skb->pkt_type == PACKET_LOOPBACK))
>  		return RX_HANDLER_PASS;
>  
> +	/* act_mirred can redirect packets here from devices without an
> +	 * Ethernet header.
> +	 */
> +	if (unlikely(skb->data - skb_mac_header(skb) < ETH_HLEN))
> +		goto drop;
> +
>  	if (!is_valid_ether_addr(eth_hdr(skb)->h_source)) {
>  		reason = SKB_DROP_REASON_MAC_INVALID_SOURCE;
>  		goto drop;

Ugh.. so we have to sprinkle this check in multiple places because of broken ways of redirecting.
Very ugly, at least drop the unnecessary comment.

I'd fix this in a more central place for everyone instead of sprinkling these checks all over.

Cheers,
 Nik
