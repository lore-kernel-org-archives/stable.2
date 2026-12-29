Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798569489;
	b=j6zv9SDXIzpeAG3Gqc0yDiJhmzyhHWfNTBvt47YSBjtgIm7F1Iuh7d4obg9/2OmJgBiB
	 jPvitaUNG5a3EeEW21ZUDp6SKVLI3i21K7oeDQHKx6FGzxwvzjCQhI6DCYiL8Y8HuXrvm
	 hUEnCyvxH8k35byVXZCdK1RUi7y1BWGKWIzYp1upTVMAF4+hNGSkcLyyF6NuMdbTEf1ir
	 iHZThdu4ap2mAPXXKJfOkiOv1fYM1HddkhBIylHjTgbxULi0dfJGP+O9hCxPOylHIxHuM
	 cgUBf6L6ekfdr3vlA56N0c84RZPMM/jtTE2ZceKkc/V6Elc0UZ+rjBRchKmEguKfklA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798569489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=LUBTzG4V2kjVpf1/vQV+PMJJ6h2bKKY5d++Tzk/XKAw=;
	b=ggmRV/uLQb3XmZArZCBfSZWOVlm1JrEXdBi/wUHmVWY9jcWFRUNWpavMTDvwEQy6Nz4B
	 1RFGJHn1pH2hT2Mk7xXxkRhVTrT9n4msFQRR+qcNnkjhT8sy9sp7FFNsqJ5dXWAcwLbFB
	 aecHu8G2Az2EGdM3H8j4LCLeK27cBHvDui4KI6kqRgonWTzbTww92AGFR/ouydVeat3uh
	 g1hNzy9Aik9rpgfYP5knVDnlPtmKU62cV82dMe0i887p0KpAsjBK0efgrtmxcPFfnEMVb
	 9NI8usdsWmo9YyAZb5LzSpCHtC8ZhEjEBbU5jQl6T34yg7TSReyYjlw2oi3g6ReB8jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i1lFwiyI;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AEEE606A682
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 18:38:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AEEE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i1lFwiyI
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38ac0bf9bbfso5353198eec.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 10:38:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569487; x=1799174287; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LUBTzG4V2kjVpf1/vQV+PMJJ6h2bKKY5d++Tzk/XKAw=;
        b=i1lFwiyI0teEzYx6vIdkJop/TN4res7lhYCFJ9j56AdCBGUz0k7g58Y1bYbDEGPAw4
         gU76fLLLo1M8VKuWNhzV7SqKgu5hdu/Zrr67Bz8jquRib622Tlyb6pUSeZZPHKINXz7Y
         BuohIcWk8QzklXUuaRyhYgWrolkeCFPXblwzCBUJmzScSTrL9OAlRFHxReNOk6AODpKg
         M/kCrRJ39o3if0YPMYzbs/LqhoUK2WSxhcJZ160Cb2NGfIqHA81ZQvCkWIF3Kf3/iQqG
         wYV8K2foWqoMxTmG6VL5wBZqbKG2UhF8QpsGh5UMVmUtclQS4k9S8csYA6Fp59Bts7qn
         YldA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569487; x=1799174287;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LUBTzG4V2kjVpf1/vQV+PMJJ6h2bKKY5d++Tzk/XKAw=;
        b=s+G5o22Bo8mDgVT6Zk5RkLU32lbBf3SQeohBaroAWxa3l0NlaR1sFtOKBSH13roHeC
         rI4/e0eikFVc5IkIkprXXuEThKkloYzxtCHSCCiHZuO+KEZmDAVBUViQHg3wvJI5wJOx
         Yb8GFyleWjcpmrxzhbCFbIpQOKUFkSdGyU2UdzklVQOqFNGeSqck681gqswtSs2a0D9A
         FE0iKkrKMLO7Z+CawNG1k/gilPubcx5u3xC/FQ96Hqzt1r39X4SMsq86RerTO62OlQmn
         z1sa/KfMKbZjrVmsJTAfSI9nBm0wUNq/IQLxa8+rCj0homZCU+puesrQHcq1+qU3J34S
         +nKg==
X-Forwarded-Encrypted: i=1; AL+hErFKsLdcCmxeW3jTIkY1VMFolwE4c6WsjZ0E0RSJTonwIYN3RjBZNQMvs4hwphKlOZ3DzHcuuPI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvBT5hJGterH+wZnAPFUId5ZV4D93FKf7peEn0kmKuELUdoR1h
	7E/hevJKOjYslQ2BU4g6M276xjz4kbcpettLBu6jMb4z+tSSsk6lp7ZN
X-Gm-Gg: AZFdTZfE/R5Q/SOFYeWjqCCRP2PXK3qdx0SGC2/LrrrqFoRCH8fDU6aZbL+UdejmV5S
	XI6ck8JaM/D8JZheFqkOS0guPMfvGCNZhQpolx9sUaMboVtsiCIwCVMn7zsL+Itk6t6mTKephqn
	CuN2dvs+kTmJGdH2rjUfRg+eOumbTtAx2iC7i60rM6EMaYwGwMkq62otc7idddOxxniWfG2+Wf8
	XPK1x553CRpoU9GtxNWJkABRjfss4V3fzFMFeniD1fJLgl5b1pz35tmvrGwIYeF0MKWiCCl3TTo
	s6bMUf+U/jxfx9Fuhi5rje7+MO2snCaTw6Zsj8HZ3rfGlXT1UWbjtU1qaOtKHbwEfGYjOEzOksj
	0NfxJT2914JjUmRYg4qxWvbENCWYHrX3c838EPX1kZT9ZBfPopjXwrE/HCMxMyvc2TR3/wrmwJ2
	YvqGoDqrDx0RZphm/cHYQ2zjE/jq+RtaLQyZiwj/yBB2S4TtIiwNv8LCa0ffIIqfvvEMfuk/i+u
	SpAyPjDIm2V8i7loSVNpwgwKstEJHYojwBCWvs1WFRn2LFTA3KgNMA6xYhbOs802w/8sR+GKgD/
	JNnVc08tgfdx4tontfykDYhy/QxsfJmCBod1TPkMI+PJ
X-Received: by 2002:a05:7300:dc05:b0:38a:37a4:c403 with SMTP id 5a478bee46e88-38b18206227mr35378701eec.8.1798569487141;
        Tue, 29 Dec 2026 10:38:07 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:41::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d372e570esm40792086eec.21.2026.12.29.10.38.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:38:06 -0800 (PST)
Date: Tue, 29 Dec 2026 10:37:59 -0800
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
Subject: Re: [PATCH net v2] xsk: don't expose the TX metadata address as a
 hardware timestamp
Message-ID: <azP9GAn53MBOpQiR@devvm16445.scu0.facebook.com>
References: <20261229140122.707-1-sbfmt06@gmail.com>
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
In-Reply-To: <20261229140122.707-1-sbfmt06@gmail.com>

On 12/29, Minjun Choi wrote:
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
> The skb destructor already knows the umem address of the packet, and the
> metadata is at a fixed offset in front of it. So don't store the pointer,
> but calculate it in the destructor, and only remember that a timestamp was
> requested. On 64-bit, use a bit of destructor_arg for that, which needs no
> extra memory. The hwtstamps field then stays zero.
> 
> An address that itself has one of the two flag bits set is now stored in
> struct xsk_addrs, like all addresses on 32-bit. Without that, the timestamp
> of a packet at an odd address would be written to the wrong place. It also
> means that the completion ring returns such an address unchanged. So far
> its lowest bit was lost.
> 
> The bug was found, and this fix and changelog were written, with the help
> of an AI assistant (Claude). It was tested in QEMU on x86-64 over veth and
> virtio-net, with single and multi-buffer packets, in aligned and unaligned
> mode, with KASAN and with PREEMPT_RT.
> 
> Fixes: 48eb03dd2630 ("xsk: Add TX timestamp and TX checksum offload support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
> ---
> v2:
>  - Calculate the address in the destructor and only keep one bit, so that no
>    extra memory is needed (Stanislav Fomichev)
>  - Also handle addresses that use the flag bits themselves

This still looks a bit more complex that I had imagined :-[ The parts
in and around xsk_skb_init_misc are ok, the rest I hope can be simpler.
When I was talking about a bit, I meant a bit in shinfo, so you won't have
to have all this xsk_addr stuff. But thinking about it a bit more,
can we have a new destructor co cover that?

xsk_destruct_skb_tx_stamp() {
	xsk_skb_complete_tx_timestamp
	xsk_destruct_skb
}

And then conditionally set it in xsk_skb_init_misc and that's it, no?
