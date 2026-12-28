Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498047;
	b=3RgDNIuXQjh62sUAqg5ZJADIY13BmmGci+EyNZ3Md94oBlTOHtES8shL/S0AgwegYaeu
	 TiQkE85+38IOLuXoanmwuLul7Pl9pJQof6cfEcAskX+LJ0RhDN/F1kIEinVmn7UO0bsn7
	 s55wYPdVtdjIKd2wTtjI3z6wruvZ7Vth7VSTPhYWVFHHmMuW8zNYVWYq0PAKgah8bcZdZ
	 bn4qlD2UTO8CxJAUH5GQvP7wxy68sLVYp0X3dxNamZBOYPuX9uSj7R6lLxvzOFOXNZeYy
	 yhfA47qFoKLGiV3JbzZ+GeV4Uj4tbaU3OxGTdvlv/HkUvmD612iMm2flB7/vE5g8ZpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=wlYYb8TgTAWOvUL0O0Nffre6SPp1ce1bSas93S6XJYM=;
	b=Ri7MnG+18KEaqe1WXfj6M92GHaZe19AbFh7a3hytgIKjeyX8BjHFKpsqni0n51Z6eqxd
	 LKDilZLWhTiLLyk+H7K9ESqv1KgA0EoX+ODY9cK55zhe/iVlFOM0DbsNYSNmKoid6ffl6
	 OGvygv05VQfLxSVoygM2rCuUhOUa0oqD0vjW7xVDK32Vu4WAFbvB23Yw3FeKFT3mNKz7t
	 faZ2Q53GEdzCz1XelM+SXRfgYNAyjypNZB8KD6VtOH/feGszibY/PAQKqVSqwJHjAuadU
	 JDOpf9nfq+lA0uAiFbgaynMkhYycAo1y3C800qgWA5nLf0UZN0WTLKOrj7+ig2wGwiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0KVeU53u;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F70606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 22:47:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8F70606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0KVeU53u
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38ac0bf9bbfso4494868eec.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 14:47:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798498046; x=1799102846; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wlYYb8TgTAWOvUL0O0Nffre6SPp1ce1bSas93S6XJYM=;
        b=0KVeU53uOEx74tBT/UpCBtNSjkmN237u2eFIStRbVHKTt9kK9W540HSlny3/tcBw5M
         03rTjFfXAFV7i4AHGz0D+cLFG1+CGk5VRGrNbDp3q1qU5LX+SJPjf3Ztu3dEcWB4BigR
         N+v7WhyDCJQrD/OP6QEaRyq2gal8/k4+2prYfo5DPft9rk5dBp3S7ZHSPFejiBR4DCPP
         0/Q5nYBO0PZQQarEgMSzYiBnsBxYYMmrBUhf8EdPevYQMLX+rwH5xG1vhR8Wd2wMxX16
         GbyWnR9ls6FEhuKXvglcxHJ18jGpqMh3qpCj2K6wIz74QYU39CKxHtzCffQY44Xo+M7C
         dEKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498046; x=1799102846;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wlYYb8TgTAWOvUL0O0Nffre6SPp1ce1bSas93S6XJYM=;
        b=lF5WeEQUGUIKxydoJSA6rd2cU20JVY64zZ7vieNtvu1bCJRCK8f/4W/ShsWzFcApfT
         EYmW5iZOk9t5Tdbv6bVzQa/cj7lYtDZjyIJeG09I6odUm70h8T1M5Z047oVA3h+U7PwB
         5Suw5ssqNPrPNDD9CIB0LAcRy35QqlG9fqy9sOu+/u79rV2SopT6bD4n5ih/32AeJg5q
         a0Ct1+d7u95zGcwg3LB7VOw3J0jONU5zI3lu6m6hhMSTNlVdIgnkKEyAJgj7W1ruNchC
         P98F9iPyzmTmk3/F6RFvjuNDIAUBKTR3AVa8S4F7Ww5eaqL+un9CPWQr4QdIoNxb17zw
         o58A==
X-Forwarded-Encrypted: i=1; AL+hErGFURly0ltzQhaMC3CZz4OffdPJM+yN769sWpSbPcRav7iMtMvWy3u2pD5qzLwAiGlqyu4VgOM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCaOsBQhcYc24PwKo35hVhc574h4RNxOne+PN1Gm5WQ1CSXRRS
	XG0Y8fy1z1q7JhgA1+HNsyplZgtWaIDjJjAbg0/AsA0WD0oY3Gv5c4Py
X-Gm-Gg: AZFdTZcoUrDt/TZHFh0ZF/B00HReWjkKT1uoSr6CbjipqmqecvZD5jKNRogJXciVQFi
	7ABC/AtgBRc0Kau/Ff+CADYGGGQjofEdkYAdVVXr5rv6phjB6QeRB4GDn0KAlu0xtChzqTyEWtE
	1TCaBpiRfgSMGDbkTR2LYGl4e2Km6TizPH80fTzsLoHLfroHp0PCwOOO3JX9C5+JvdWkY24oLz0
	X2hLy+YOa55zteQgXTaYbkJaNbLfCrybcXiNjcTRbobJD4dg7LXjoyWRrD9yAMogc87WWaUIA2U
	xZb9jJGP/xdUA3Z98PfSYRtmT0y8rIpXyYszDukbZU2EeYBqNRDOs1Nin+W3r4bg1P+lqzh6wkc
	rmsttb2tSUT+RD8UA55A0JgOom2STmbtQAkmNdcPAgChpeXbVXbUstl1jrJJkqjTpDk90llVz5z
	4MCteIFjFTCELYUsSg7/MTDGrdOPOH07DHnnKzaYk6yrWEKmP+WGwzTO2XzZef81ASLZTP4olZT
	2xbp298osOVi2xdflBDgpMzMIKt3IOlj2GIxvmQODwWtp3JMVlpOT0VM9H+/XGGpSoGodpYh+OL
	xIBJlrlyb9/+Uk8OJabdwezdexgTdz4wjtsT1xWa/V2FBiI9Rde61z3iyjcAMnJPzQ==
X-Received: by 2002:a05:7300:e686:b0:382:61d0:f375 with SMTP id 5a478bee46e88-38b18205cbfmr34414766eec.7.1798498045709;
        Mon, 28 Dec 2026 14:47:25 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:6a::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm56455776eec.29.2026.12.28.14.47.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:47:25 -0800 (PST)
Date: Mon, 28 Dec 2026 14:42:31 -0800
From: Stanislav Fomichev <sdf.kernel@gmail.com>
To: Minjun Choi <sbfmt06@gmail.com>
Cc: Magnus Karlsson <magnus.karlsson@intel.com>, 
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	=?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Willem de Bruijn <willemb@google.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, netdev@vger.kernel.org, bpf@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH net] xsk: don't expose the TX metadata address as a
 hardware timestamp
Message-ID: <azLlQXoOtGk_nHxS@devvm16445.scu0.facebook.com>
References: <20261228121924.1200-1-sbfmt06@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261228121924.1200-1-sbfmt06@gmail.com>

On 12/28, Minjun Choi wrote:
> xsk_skb_metadata() stores the kernel address of the completion timestamp
> field in skb_shinfo(skb)->xsk_meta, which is in a union with hwtstamps.
> That is fine while the skb belongs to the sender. But a packet sent over a
> virtual device such as veth is received with the same shared info, and
> clones for packet sockets share it as well. A socket with
> SOF_TIMESTAMPING_RAW_HARDWARE then gets the address as the hardware
> timestamp of the packet:
> 
>   hardware timestamp -47801047.176400072 is address 0xff562d33803000c8
> 
> An unprivileged user can do this in a user and network namespace. It tells
> them where the kernel maps the umem, that is memory whose content they
> control.
> 
> Keep the pointer in struct xsk_addrs, which the skb destructor already
> uses, and allocate that struct if a timestamp was requested. The hwtstamps
> field then stays zero.
> 
> The bug was found, and this fix and changelog were written, with the help
> of an AI assistant (Claude). It was tested in QEMU on x86-64 with single
> and multi-buffer packets, with and without KASAN.

This approach works but it does require extra memory. I wonder whether
we can solve it without it? Maybe for this sw tx path we can
calculate the tx_tstamp offset in the destructor? Then we'd only
need a single bit somewhere in the flag to mark the packet. The
destructor then will look at the bit and do something like xsk_buff_raw_get_data
- tx_tstamp_offset. I think that should be doable?
