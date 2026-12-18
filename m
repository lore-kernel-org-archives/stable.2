Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589013;
	b=YuuzLKmsMN1MslbuZBpD2YVrS2RAkublYludM9brIklaPQyMLT1uqQNYyxvZdxpzjHBS
	 dUrBHkXZ+qpGOJ5EOQ52YVXp1sq5cr725Ryu9XznzGQIYlgIgzZoC9UjSNua9d3tjqiAh
	 WDOmzXohVQtJWXgQB1DEkVdnMHez4/HRFnj2pV1dMVXmQ8X8c00I2FGmYuCiQyBjkwuw7
	 RWHcqts3WsK9BgsHngGLAVn8dqKseJXKfuuhv8SrEp60Ghd+BjZU6Tfur5I9j1Tx2/A/G
	 FN0OCNdzv+yZwCr+vuMXNcROgSXZGbDdaRis9jHBScdfNffVU/Gc1shVqgqP3BdZjFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tFHsYiKukbIPvj+y+D9Uuit9C/8dI9/my9Dv7UsrJeU=;
	b=TLMaFcX30lyrfqBt+SlKQS2LhtYAhFBlabreFrWb+QCi8vLrGiU7djFrarujBV5YqXL+
	 g6Qyr3GMKwn2nVHr45FqPtSnCjiStBGJr/B7MgDomq3jWVUQV2PnQ7INuVCDiXVEnmJaf
	 cX9E4pLARlICHATyc0q+SIb+y7b9b/9wj63YPk2APdvC3wKc6PPfZdAggan+0oXdULvWF
	 P8/5/C4KQNrAYOx1DjuVH/jz3QWkzI7fUsBMDS8OpnYtubxYwKco1KXLBqFlk9n35NrpN
	 C5GXQ6FyW7TXiDCF9MA9YZAJ1cJxNv3dDNdYT9s5WIx1IvROLteDrSO48kbg49YXWNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OD8SdxnE;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0179B606A331
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 10:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0179B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OD8SdxnE
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so17446815e9.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 02:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797589011; x=1798193811; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tFHsYiKukbIPvj+y+D9Uuit9C/8dI9/my9Dv7UsrJeU=;
        b=OD8SdxnEoOPF0gjepnRAJHBMUyYX0P0/ra3qck15TEkOvaS+CYehFcO6hGNJGXJ95n
         29bkcxvYgvpiTF1zsh7lQcfvIcRYHskr1pfQcKcjPfgZjAoXmw7DJ3tI9v8neS/I7AJt
         4IoWMLhowlaT4L7aVAJtfk+w8LdHtpdQUuVEAlQhpLHfUxm0JSQg2io1RZWERmhrHHj+
         uf6ZAjHnbXq5kun817v2CuHvj4jgMOgL7qmfHtlE7Z6xWbQZei8iWEZX5+ViYgWjlQOd
         fuOqJNi43v1Ay28rqyULZAJvaPrVa7f+pbAwatjHS+VjtonRD2DvjUAA9ywoLtqfQ0JZ
         q6xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589011; x=1798193811;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tFHsYiKukbIPvj+y+D9Uuit9C/8dI9/my9Dv7UsrJeU=;
        b=ob+lhrCHWXCl8tGiXCRjCsFt9Kev8MJiZy68T0pIadJITtZ5T85XuCiXuSzBlNvqJh
         Vso4UPeiNkvgInn5m0kEjB9cjFgYrLrFEg/b4EypUfp+USCxNq5FIof5w03q+HLqM17A
         SjB9s/6uy0uuH3dOElV78b2tZXp6WkHyecEXvRgXH4UfZJkbiTBN3SGR7pHfBvdZX08u
         yKazsXAsQmWGQxlJ5ZHNYoMdvvKBr62p2AwqNnmSzsz+C9zkYglx6BS/JZAIxM5Yu/PI
         ZMLecbHKgU/3hzWVOHXx80OhtWfUt6UfYpLPkymxEqu5ybFaDQLinPrPYrrXUQOHytYO
         6WGA==
X-Forwarded-Encrypted: i=1; AL+hErEmkjsPzqIwuxmZzzi0oXboLN+msJSpTGQg1qGHoOSGmpKHG+lxXZA771G+FMERcb90WMTGjJ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIV0pQxEkhN4JJYlu606rvVEHJTSrF/oZolKSwmG+EKWgwL/WC
	I7rLj3urrJmDxXJFt+0uWYAp4onFzJKENGVcoDUi7EJtcnJ1WQttRtwP
X-Gm-Gg: AZFdTZfGWUutfBne6RtBI9r9o/M5Rjl9Hr2M3qXbFwOAPg8w0JH01qDqx+j1qudWU0+
	sVqSVR7ityrGPSLYvFAPPD/uDRFf1H//RcLRNYjnEsZ/ObrqX3o3mAG7falUZ1OXzTX5Xpo5Dwb
	cOKnhpprP/64w2beQ1v1AF/GEuZ6gmo4fwy5MKY9oY+lFcqe1BmfZIbB08hV0M/EX8QEPCQV4ua
	sqky2jFmccwpXiVWXEQJxrWkn+xKYi4SGWR7L1cqWn5326zslyBbxOW1j1HYEPgICl1sfMbuKSj
	4PEpFMPKFDf1cMMqKQUPOx5caUrBOkVyYwtXzMk4Oe5lwujaLnCobdqot0P3dhGT2ombAa5NPrf
	Do/g508mJIQZ/sk9UFMbcmLvdv4G90SIS1RQZ1ezLjI4Ihad3DJG7UFLp/Q1gmVegmAvH2KfTqp
	2I89ZKgl5OBLnHmruEZWXu4+eY8DT9thvEVgbJh4fBwaiumhci1xiPVlbmEJe1ad+EtFOa0jY56
	b4yK079CoGAJ5D0M6QvxdWpHCEzUC7x1ITp6Gzp3FFljFQY7G6wJCAgVgxm/j09WPw+fyX1IVgW
	ZlPnn/BzROu+b8nvByHd0oAnWRcW6SqV3gCDsPaDSY525eozUdGl8bo/0cz9iPSvgSdKQQgLmw6
	Jl63cwxCnVxI=
X-Received: by 2002:a05:600c:6216:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bd9e0ceafbmr81379915e9.26.1797589011341;
        Fri, 18 Dec 2026 02:16:51 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283edsm17366511f8f.42.2026.12.18.02.16.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:51 -0800 (PST)
Date: Fri, 18 Dec 2026 10:16:49 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Tristan Madani <tristmd@gmail.com>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 andrew+netdev@lunn.ch, maheshb@google.com, netdev@vger.kernel.org,
 stable@vger.kernel.org, Tristan Madani <tristan@talencesecurity.com>
Subject: Re: [PATCH] net: fix xmit recursion stack overflow on 32-bit
Message-ID: <20261218101649.6c67eb23@pumpkin>
In-Reply-To: <20261217152434.3619277-1-tristmd@gmail.com>
References: <20261217152434.3619277-1-tristmd@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 17 Dec 2026 15:24:34 +0000
Tristan Madani <tristmd@gmail.com> wrote:

> From: Tristan Madani <tristan@talencesecurity.com>
> 
> On 32-bit x86, THREAD_SIZE is 8K and VMAP_STACK is not supported.
> Virtual network devices (ipvlan, macvlan, bonding) combined with packet
> forwarding configurations such as IPVS NAT create a legitimate xmit
> recursion loop:
> 
>   __dev_queue_xmit -> dev_hard_start_xmit -> ipvlan_start_xmit
>   -> ipvlan_queue_xmit -> ipvlan_process_outbound -> ip_local_out
>   -> nf_hook (IPVS) -> ip_vs_in_hook -> ip_vs_nat_xmit -> ip_output
>   -> ip_finish_output2 -> neigh_resolve_output -> __dev_queue_xmit  
> 
> Each recursion level consumes ~1.4K of stack across the 17-function
> xmit path.  XMIT_RECURSION_LIMIT is 8, so the check fires after 9
> entries: 9 * 1.4K + ~2K initial chain = 14.6K, far exceeding the 8K
> thread stack.  Without VMAP_STACK there is no guard page, so the
> overflow silently corrupts adjacent memory.

I wonder if these recursion checks should be done differently.
The real questions is 'is there enough stack left' not 'how many
recursive calls have been made'.

You still need to 'wave a finger in the air' to get the amount.
But with an architecture dependant constant (possibly adjusted by
caller supplied values) you stand a much better chance of actually
avoiding overflow.
That would also let non-recursive paths defer processing when
called from deep call stacks.

David

> 
> An unprivileged user can trigger this from a user namespace with
> CAP_NET_ADMIN by creating an ipvlan L3 device, adding an IPVS NAT
> service, and sending a packet into the resulting routing loop.
> 
> Reduce XMIT_RECURSION_LIMIT to 4 when THREAD_SIZE is 8K or less.
> 
> Fixes: 2ad7bf363841 ("ipvlan: Initial check-in of the IPVLAN driver.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
> ---
>  include/linux/netdevice.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
> index 6c0c38d8884a4..a2a9722a1a583 100644
> --- a/include/linux/netdevice.h
> +++ b/include/linux/netdevice.h
> @@ -3693,7 +3693,7 @@ struct page_pool_bh {
>  };
>  DECLARE_PER_CPU(struct page_pool_bh, system_page_pool);
>  
> -#ifdef CONFIG_KASAN
> +#if defined(CONFIG_KASAN) || THREAD_SIZE <= 8192
>  #define XMIT_RECURSION_LIMIT	4
>  #else
>  #define XMIT_RECURSION_LIMIT	8

