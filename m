Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798724059;
	b=t2efOqT4JK9a1DRPUdKulVyo9YNslrngorCNygZAI68N5aglUBZngsCVznOlGT0DODTC
	 sR4bw8Qq6MDBCb3G36wbnH6n3jOQmQCjFsODNf6rMOK8lZA/DYPZSN4o/ri+eBcVLnTlj
	 47XXq5Szd6BHZ7YVplc3eOkM7X6vb985O/0LteQZ4bxRXVdvXvE8mHwZhtgGin9qn+IFG
	 YxgrftB3oTXZ08EwyeNI9vcv4R5o+4V918IU2357XU0cBnE939XkFSkTLBwBALwp6GTkx
	 Onwv5DdbsKHFGwBWheI63/qDCnkEpjaq4D6uRcq77srDnEYs2UooQ06cCtsbvCg9n/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798724059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=JqvHnVVYhT/nHFRdYOSnmWAXA3dzcLoDqViEmUeXQLY=;
	b=qs/Jp/uOwqHo8euWPCFFizI/J1o9pkvt+nzSL1+o7t6C6rrhKzrRqUoWGOVYb0qLyCX8
	 Vsxw42E1IYvcpWHoh0UbYn0cYNXe5YUEAJaX5N3djIuhkL070f3H+b/yzrV4f0dTSylbD
	 habKerZAvgRxmjuqJfRvZfAzFMFmtMyGbzxL57rkpi0yDRcxoqiMUo6TLif8KW6GD7ABl
	 8OPkCf4KGv1N+BIQr3ayoSUrUSxlLDeAHDALeHIUBZjGOVWW2HAQolLQ19Lt6RNARXjPR
	 3n19AB3I9mmU5xFWzGQP14g3D9cxHkekVZho/cOOFzMBaPKvt0iYhvd7eVJFAGk0ISw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=TihYZSsg;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C68606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 13:34:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86C68606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=TihYZSsg
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so70742035e9.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 05:34:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1798724058; x=1799328858; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JqvHnVVYhT/nHFRdYOSnmWAXA3dzcLoDqViEmUeXQLY=;
        b=TihYZSsgEuejITKddAwcm1a2pLgdsqyrQWsOD02pEglKXQzWPNqwJY2nNDm948VbL4
         DTsWhZn7K8KelMimJAMMwSvZS5+/3CYx7t7EdmGXlnrLNlsOANCJdevmcLllEhFxcXIc
         X0qALblJHJNfajnhccMjaT6jck7QEd22PCafZ6iBeJSqU9zV5TJBn+Y0b6XNOEWpRF6R
         WvVel78m5g+LClbdRinxNfp5jSvSurPKUI+mfLnORxGhQ30SDFSwPWxrkHzqaLDfdzID
         iwhosk9Af7dM5p8gt6PaGT6/rbG8jY9evY1cSv5vOjrxBaplsmayQFCG5KucayYux7KW
         SjCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798724058; x=1799328858;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JqvHnVVYhT/nHFRdYOSnmWAXA3dzcLoDqViEmUeXQLY=;
        b=U7cH7AHlF/t2NpJ8Nwr3EAzTKv1gfU92gEW23CdmyggmzeffMMU+uugbQ+NvVmLcnD
         wO5pDKTG8ua1tk/djw7Abn6wKuqeZ4gJHobyaKphrIGik0eabB97NLORke4CH0dXDm5t
         7shArBe4TL4NeoUVOAATTSr4hLKu9MbMR6FB93pLAmAimpfsOQDF6uqi3uucQe1AgOZH
         9oTvcp//IKm9ErFezqNxp9QtgQwxYT7pnjDLOXwWkxy/9kvoann4IRWrr4aujasWMdrO
         2E21ykSpSMDvYilnZ/irbVQLmZZI+9p4Fp8MB21b9AXsrSwiXw8HD6Q73F2txV2qLWEg
         Gn4w==
X-Forwarded-Encrypted: i=1; AL+hErG8RA93Q4cxZ/bov0FZROFNRCEdti9fyLRYcWoMfyinOWpS1R0uyDLhBEqDaJrCCjEJi2xfS8Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBqnlIkl41H4+j9NzKjkwGFzEuojamwkkAp85JSX48PNNjfUVX
	SKA00L3H9pfphqtgUb5z0JM+OWXhJHWAqdRZJT+iA02L7kn1Qq15Kp2FBJMidR37Rbo=
X-Gm-Gg: AZFdTZcTKMT8ONlvHHVzgV5gRxTiWwsmho0IEL48kLPJYR+KEpsuROAgdqJufu7PTY5
	bXXUaSq4jNKzytEzrr79TRs7BDt+3zkOpEYCzgLl0948xLQvTcFH44+pCHNakG9hCnvpbx4tipJ
	QNLb/N4IWoSANGko1LFLV1H/pDdtHV8CmEm/w9ht0r9DS9nM4raoXUQV9/3S3Iuca4Q7NgqAZQ8
	eWdsl/+/JWLpAvj4piHYvz1M8aogbNMiK1HVsD3guL2ES1JrjT0wGPl/DIXgj4gUoV9CHtEw9UR
	DNh0SgFWTWTOSrXeixcUOe10mWp1eQdiedthxJuh/+kklgvphnv33cobEYS2GExH7qIEbhlHepT
	7YuGmfJ8W4zUDh46KwauwSuHbYA0MnjT9dDillPIgTdauY5d3/B2NmDffFnPewf8V3y9E3AmRXX
	Ct0xPj1BvEI9/GiaPQ0wKf6hhgZV0zlrIUOzoszBISwFeF9m4KYkfo6q+kr0NpPk/gXl1L2YogQ
	+CEoxkgcO2FCYxo/mPMvqR5/8QtJkRczRiX2o0jSo2ic8eZQarALep1B40rOEHhFDdeOeKZiMYT
	LGLUhnMGsfcbp9sgCA9xc3pZP/8/npYNoQW3fCS2hCmUW/W2uzuKaGQDiyvCmLROAaB4v2Pa879
	q
X-Received: by 2002:a05:600c:46c9:b0:4bb:5f43:23bb with SMTP id 5b1f17b1804b1-4bdcf8c5864mr448666335e9.33.1798724057938;
        Thu, 31 Dec 2026 05:34:17 -0800 (PST)
Received: from [192.168.0.102] ([109.160.72.185])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm962583125e9.6.2026.12.31.05.34.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 05:34:17 -0800 (PST)
Message-ID: <86f1df0d-9e46-49cd-8d0a-dcbc04e9afa2@blackwall.org>
Date: Thu, 31 Dec 2026 15:34:16 +0200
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
Subject: Re: [PATCH net v2] net: limit the headroom that bridges take from
 their ports
To: Minjun Choi <sbfmt06@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 Paolo Abeni <pabeni@redhat.com>
Cc: "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>,
 Sabrina Dubroca <sd@queasysnail.net>, Ido Schimmel <idosch@nvidia.com>,
 Daniel Borkmann <daniel@iogearbox.net>, Xiang Mei <xmei5@asu.edu>,
 netdev@vger.kernel.org, stable@vger.kernel.org
References: <20261230225000.966-1-sbfmt06@gmail.com>
Content-Language: en-US
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261230225000.966-1-sbfmt06@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/31/26 00:50, Minjun Choi wrote:
> An unprivileged user can raise needed_headroom of a network device to about
> 64 KiB in a user and network namespace:
> 
>  - VLAN, macsec and batman-adv devices add their own header to the
>    needed_headroom of the device below.
>  - A bridge takes the largest needed_headroom of its ports for itself, and
>    passes it to netdev_set_rx_headroom() for all ports.
>  - veth copies this value to needed_headroom of the peer.
> 
> If a VLAN device is on top of the peer v1 of a bridge port v0, and is
> itself a port of that bridge, v1 gets the headroom of the VLAN device. A
> second VLAN device on v1 starts from there, and the first one can be
> deleted. The nesting limit does not stop this, because the two ends of a
> veth pair are not upper and lower devices of each other.
> 
> This also works without veth. A bridge keeps the headroom of a port that
> has lowered its own value before it leaves. The bridge can then be the
> slave of a bond, a VLAN device on this bond the port of a second bridge,
> and so on.
> 
> When needed_headroom reaches 65520, LL_RESERVED_SPACE() is 65536. The 16 bit
> header offsets of an skb with this headroom wrap around to 0. The neighbour
> code then calls __skb_pull() with a negative skb_network_offset(), which
> moves skb->data forward by almost 4 GiB, and eth_header() writes there:
> 
>   BUG: unable to handle page fault for address: ...
>   #PF: supervisor write access in kernel mode
>   RIP: 0010:eth_header+0x3c/0xb0
>    neigh_resolve_output
>    ip_finish_output2
> 
> This takes 1260 rounds with batman-adv, about 4100 with macsec, and 16380
> with VLAN.
> 
> Commit d41c79e10ccb ("vxlan: cap the headroom inherited from the lower
> device") has fixed this for VXLAN, and IP tunnels were limited before, see
> commit 5ae1e9922bbd ("net: ip_tunnel: prevent perpetual headroom growth").
> For the other devices, use the same limit in netdev_get_fwd_headroom(),
> where bridges and Open vSwitch read the headroom of their ports. This limits
> the headroom that they keep and the one that they pass on. It is only a
> hint: a packet that needs more headroom is reallocated.
> 
> The bug was found, and this fix and changelog were written, with the help
> of an AI assistant (Claude). It was tested in QEMU on x86-64, also with
> KASAN: with the loops above needed_headroom now stops at 512, and pings and
> TCP transfers over veth, bridge, VLAN and VXLAN work as before.
> 
> Fixes: 163e529200af ("veth: implement ndo_set_rx_headroom")
> Cc: stable@vger.kernel.org
> Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
> ---
> v2:
>  - Limit the value where it is read from the ports, instead of in
>    netdev_set_rx_headroom(). With v1 a bridge still kept the full value for
>    itself, and the loop worked without veth (Sashiko)
>  - Describe VLAN, macsec and batman-adv. The loops with VXLAN, also the one with
>    xfrm interfaces from the review of v1, are fixed by d41c79e10ccb meanwhile
> v1: https://lore.kernel.org/netdev/20261228135936.1576-1-sbfmt06@gmail.com/
> 
> The reproducers are not posted, I can send them to the maintainers.
> 
>  include/linux/netdevice.h | 12 +++++++++++-
>  1 file changed, 11 insertions(+), 1 deletion(-)
> 
> diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
> index fa95ce92fab..f412add01c3 100644
> --- a/include/linux/netdevice.h
> +++ b/include/linux/netdevice.h
> @@ -2788,12 +2788,22 @@ struct netdev_queue *netdev_core_pick_tx(struct net_device *dev,
>  					 struct sk_buff *skb,
>  					 struct net_device *sb_dev);
>  
> +/* The headroom is only a hint that saves reallocations. A master device passes
> + * it on to its other ports, and devices on top of these add to it. Limit it, so
> + * that it does not grow every time it is passed on, until the 16 bit header
> + * offsets in struct sk_buff overflow.
> + */
> +#define NETDEV_MAX_FWD_HEADROOM	512
> +

Netkit recently capped configurable headroom at 1024 bytes. It would be nice to match
that limit here for consistency. I’m fine with 512 as well though.
 
Cheers,
 Nik

>  /* returns the headroom that the master device needs to take in account
>   * when forwarding to this dev
>   */
>  static inline unsigned netdev_get_fwd_headroom(struct net_device *dev)
>  {
> -	return dev->priv_flags & IFF_PHONY_HEADROOM ? 0 : dev->needed_headroom;
> +	if (dev->priv_flags & IFF_PHONY_HEADROOM)
> +		return 0;
> +
> +	return min(dev->needed_headroom, NETDEV_MAX_FWD_HEADROOM);
>  }
>  
>  static inline void netdev_set_rx_headroom(struct net_device *dev, int new_hr)

