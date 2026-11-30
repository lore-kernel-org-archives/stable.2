Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051516;
	b=eLQy7iMhfTeosTWj/LYOc5dmiLeRa+e+RX85+MYqp9pkKYKq+Nxpp25NNPZA68uvxrAC
	 EokbDi5vlaX7Ttqd9HSmY9tb59SNdYWjXmMoDcD3BJYq61bFOl59M3hps/VDgl8zSJQL1
	 0yHlWmA5M4g6//JOewUXb122OXwo3bDqHJBxiepPHkQYcGqhs3CUnBnLTQEv/HU3dPu6g
	 ts6+zbUWJFL8Tp/mgveCp17YdWQXxosxmeQJTM3aBMoxCiHgMpvWbX2GX58UbgLtlqv6w
	 FSzS1LOshrS60uJJloIk0CAHvokEV74ftyYIMHM5pXprPUeba4fCODp65UPWSoBhGTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=VbZfvor+lAvm/ngwI8Pzg8wAHhJs1BpNu2+XFHFARL0=;
	b=q7zApoT2dVdFiJcQRFoGAFGDOJXCJI6QE4e3P9hqegRQvp8WRxTw0F2fII7/4xP7X7BX
	 Q+uDbEp0MXwDKfWNLTT7O/zVP3K4/8+zEFS9Qd4lzJr/p6gGgslkZZ10QrGhUrUh8u8Tt
	 3DOshuj8b6Rj7TONFS609qsXH7Oua21HIONzQZHzb0auqrSxoUjjuCFDctfSJIyRm21Yy
	 7FuFi7lniCVBE/dAnlIfcPabm9/RWKeaILsdb4vd1y1f64uFBcOoFVzy4sOqYpwXI9Ox9
	 Htb7N++SkVZUhLTdcyBUj91isXqHYzhoqclocrzoEjqNNuQEEOynf5DtznStAxGe1EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=JQhw3ILr;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49CEE606A31C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 15:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49CEE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=JQhw3ILr
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a3ac4ac65bso784151f8f.2
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 07:11:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1796051514; x=1796656314; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VbZfvor+lAvm/ngwI8Pzg8wAHhJs1BpNu2+XFHFARL0=;
        b=JQhw3ILrRtlpPQSrJelecyVPlzx/D2gHlPmqRRKzhEdHODwhqJlmF/t5UDJwL1y+WQ
         feym1lynUhf7N+Zc3oTuwNdhoQAmmULLAsNQQSgeOjjfCWDbSMr0E/bT5gUa1Mk4AXBG
         Ho63ZWiaU4UeUCa6F2iGVeq9/q9nx/WDsooT0A8yXMZ4WgvHXYM5Zuy8db8P9tA7d8Ac
         XiMOdSTs+Ilz5IWLX0MBoiFtnnBednjz7laSj9TaPN5V/aGWgbr/GFNcDu+wvtkt75zq
         uqaazJjSeDIIe7qlKB9bfg0oFSukQmFhfhExq4Jr20SG+dFyEYaxJ3+iiujBVexcmEZR
         DoMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796051514; x=1796656314;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VbZfvor+lAvm/ngwI8Pzg8wAHhJs1BpNu2+XFHFARL0=;
        b=PwZHkcLoNdlkc15OFmuMiVKkCzT/91a0MxJ3x/pbh7viPKIHManc+Z1ikfsOi1e3TR
         VDyNTN7ArbGyL55as0sb/AI2tqXpvBGEWumQVC4gcHZIJnBLpBdjoxfL3PIdR+enFFyw
         ULv14dSubBiUKSqV187yv7/kWVxNZvA6IBhuJZtRbgrkrTl5Sp3S/zw3GrVW7Y7TmAJI
         lW/ZnGIbN3dGj5ApWQblBrIBO99vVsBVEVNsnVxD6WjhJwTRX24F2mLcbqGg4G1jJRGD
         oSnC6nBvUFyWSbrIw7vrMMf65jSMoWXA4wFedcgZTz/ETrABcSaINZWjY3prK0udc8o0
         Crgg==
X-Forwarded-Encrypted: i=1; AL+hErFcrZUYipPANJA6WFdb9vZvUmrF8K+XCa+5OCIKZ2/im5awuHJDl/ghYoWEBA1McFmJ+4/I8ew=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Pa4RKyvOA5ybfSklvmcOaGn5+xPvLwMDs58C4/R5FS6KRA1Yo
	dlfBS6Qd7DR4bu+7f0EU1DaAElA6QTPoG8UF+DfQ0prDRSCw7YlPmdSsoVGnO1xPxlo=
X-Gm-Gg: AZFdTZdSlIkrQDQs1uhwxX/64PguOHnHxzr+qHYCs8VfP7oRrLSMDGl4D7znF5qUhUo
	1jclHXWcyfPhTrBvNJaGuBZAEURIvVKx6t5NLisiDta8lgXWahqOOAe5CJuYX5EXCJ8cW0lYDMr
	Hv7xkbb1jY3yc3P8u9kV4yfbSCgV9ERZImiq5dO1SivibIi+58Rv9pF5kaFznHP/ZD9PdtpFwAx
	EhEIKafEukGcvXSwnUz0H5AB4FIcNbOwmu45FYlt88XFqegEa6yWh2aSwF80OlRbfpW5Fs9t5wz
	m+9trt3Nd3/ywfkpUN1NTMue4mXCS8HcajAc/H3ouAsGoVOwXEXqSjtyRyaKqgfewUQCYs7ynpq
	FrCc9xEU9qudblyZsuyWpVJiepXvhT+Fp9ETyoXb3WC23lrtWKO+lKjb1DTaDNb44NvHw7sxSQq
	TLoPFSdNF9KylgiHk5pAH+8/mp8e5z82bNzYxrce9up6cUGIS+6y+u2DGglA4/isZV2GZ7pbL5s
	sKwU8LUrryt/Q7s1nr4+wq/lA3D0vyELHvnnYDHG578FRsKh8ONTLQYckopjA4X/5CSi5WZnK1d
	VugbaYCKTOSzRhR47MJztPpBJvg0MBvLMuf2eKxnTib7Tzy6rhpWnlE0/6yIcFI7bt7q5Hhc3gy
	+vpEB8w==
X-Received: by 2002:a05:600c:154c:b0:4ad:5ec2:d3b3 with SMTP id 5b1f17b1804b1-4bb887f43d8mr654577105e9.1.1796051513701;
        Mon, 30 Nov 2026 07:11:53 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf685asm67217317f8f.20.2026.11.30.07.11.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 07:11:53 -0800 (PST)
Message-ID: <32381389-f6ae-4a1e-b3ed-bcc445430a5a@6wind.com>
Date: Mon, 30 Nov 2026 16:11:52 +0100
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
Reply-To: nicolas.dichtel@6wind.com
Subject: Re: [PATCH net] vrf: pull the full IPv4 header on xmit
To: Xiang Mei <xmei5@asu.edu>, David Ahern <dsahern@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, co+bfd69dd4e073f1e9@bugs.sh
References: <20261129013404.3192386-1-xmei5@asu.edu>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <20261129013404.3192386-1-xmei5@asu.edu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 29/11/2026 à 02:34, Xiang Mei a écrit :> A frame sent on a VRF device with
AF_PACKET carries an IPv4 header
> written by the user.  vrf_process_v4_outbound() makes sure the first 20
> bytes are there, but never checks that the packet is as long as the
> header says it is (ihl * 4).
> 
> With a transport-mode ESP SA, xfrm4_transport_output() strips ihl * 4
> bytes from the front of the packet.  If the packet is shorter than that,
> skb->len wraps around to ~4G and ESP walks off the end of the
> scatterlist.  An unprivileged user can do this inside a user + net
> namespace:
> 
>   Oops: general protection fault, probably for non-canonical address ...
>   KASAN: null-ptr-deref in range [0x0000000000000008-0x000000000000000f]
>   RIP: 0010:scatterwalk_ffwd (crypto/scatterwalk.c:191)
>   Call Trace:
>    crypto_authenc_encrypt (crypto/authenc.c:201)
>    crypto_aead_encrypt (crypto/aead.c:91)
>    esp_output_tail (net/ipv4/esp4.c:600)
>    esp_output (net/ipv4/esp4.c:675)
>    xfrm_output_resume (net/xfrm/xfrm_output.c:562 net/xfrm/xfrm_output.c:597)
>    xfrm_output (net/xfrm/xfrm_output.c:656 net/xfrm/xfrm_output.c:837)
>    __xfrm4_output (net/ipv4/xfrm4_output.c:28)
>    xfrm4_output (./include/linux/netfilter.h:314 net/ipv4/xfrm4_output.c:33)
>    vrf_ip_local_out (./include/net/dst.h:471 drivers/net/vrf.c:485)
>    vrf_xmit (drivers/net/vrf.c:537 ... drivers/net/vrf.c:568)
>    dev_hard_start_xmit (net/core/dev.c:4084)
>    __dev_queue_xmit (net/core/dev.c:5101)
>    packet_xmit (net/packet/af_packet.c:274)
>    packet_sendmsg (net/packet/af_packet.c:3209)
>    __sock_sendmsg (net/socket.c:818)
>    __sys_sendto (net/socket.c:2283)
>    __x64_sys_sendto (net/socket.c:2286)
>    do_syscall_64 (arch/x86/entry/syscall_64.c:89)
>    entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:130)
>   Kernel panic - not syncing: Fatal exception in interrupt
> 
> Drop the frame unless all ihl * 4 header bytes are present, the same
> check ip_rcv_core() does for received packets.
ip_rcv_core() also rejects a header with ihl < 5. It would be nice to add the
same check here to ensure the IP header validity.

> 
> Cc: stable@vger.kernel.org
> Fixes: 193125dbd8eb ("net: Introduce VRF device driver")
> Reported-by: co+bfd69dd4e073f1e9@bugs.sh
> Signed-off-by: Xiang Mei <xmei5@asu.edu>
> ---
>  drivers/net/vrf.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/vrf.c b/drivers/net/vrf.c
> index 79d433f49f80..9453c26aca97 100644
> --- a/drivers/net/vrf.c
> +++ b/drivers/net/vrf.c
> @@ -496,7 +496,8 @@ static netdev_tx_t vrf_process_v4_outbound(struct sk_buff *skb,
>  	struct net *net = dev_net(vrf_dev);
>  	struct rtable *rt;
>  
> -	if (!pskb_may_pull(skb, ETH_HLEN + sizeof(struct iphdr)))
> +	if (!pskb_may_pull(skb, ETH_HLEN + sizeof(struct iphdr)) ||
> +	    !pskb_may_pull(skb, ETH_HLEN + ip_hdr(skb)->ihl * 4))
>  		goto err;
>  
>  	ip4h = ip_hdr(skb);

