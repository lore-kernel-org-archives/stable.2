Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709725;
	b=KeE/Cvr043L48l4cfwINsWdo1xn2vem6eXlODg85xGcVLhrmg73q3fjy5CwS4HPPE4JD
	 raqfMP3AmH1gT70beIj+2H61B9lDzBOqq/MT4REZQqaRmZY05z57li5HP97ahOKtJiJeQ
	 PVj5o79SG9tE1wJbok+pjAk8Fn09Kxl8SJsWlsoWdtmjUy6KA5bYhxDtVhyhFughL87CT
	 dv4ew09jQnguFdJrF3S51qojX1SBUo9mOJmidyJvr2XqkD79oG7004AjhRjq/yrkWibQc
	 Fwo5uGa+bQNPietIEKV9yBBBQKA8di0wlxFYYyfZnp9TL/+xnYhisSQ1Tuwtbuk+fuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mRgw9WY0jGTdGBpqe0aS3dn7EcTB+znoJgiartiyi9c=;
	b=CZ2BFTxivdTFwgmaopkPgRfGZurUxiqGfdCwbPu+PxfbkZXJAG8wwmdv85Oe+U8XQNjS
	 jC5ufdIbv+h79u26W4toVMvTejLFhsekP4FlWjO1tJ86lMfcpfgtbfo5JCEBQmtEsGcfZ
	 vwu4su6rboRSApatIrDz2D8TmbnupRK5wQ4gownezU3Hcu61befAWc8/PHNpG/9AuXRT+
	 qkKqeNHv6c5gkI3vBWJMBRmGzWrfwHb55Y14mFQkeFcLfYjQo2bkasjM4m13q0/Y72s2U
	 +itWwDq08CKx3pvC7uowy/uLx26rOeJsXZWkJ7++tWtw00BDQEt+T7eHyMW7jkchWZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iC66KttD;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78D92606A683
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 09:35:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78D92606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iC66KttD
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a3a7cb097so14846113eec.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 01:35:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798709724; x=1799314524; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mRgw9WY0jGTdGBpqe0aS3dn7EcTB+znoJgiartiyi9c=;
        b=iC66KttDfY3BFoWgpadwMZqDrzZrZQJfd4CTiGK/eMBa+jPoHviI99H4ba2E9LkpOL
         cmtkj5AvEua2oxZ85YrWlgJokYFCDbkIpCZzbr0XV4vDjrNCZvYtk8u5jgPhA9hsqcR+
         AO9YYH4JtRq1T92w4B5TrbC1dKyouTlT2QYkkME6TTjTR2XGeUwGKXoABJJ7/GpURKn8
         Z5IRiy/lhRLMzDiWClj1PDzDKBuaZGDYbWW05BJI4RsIYFz2x+HZi8h0F0iNXVsm/vJA
         PO1kkQ6mUanZbeNV/xR6W19VO7kuUk4uw/YOTMakBBt4GQOpLwA67TCjTD/hu7OOGL2Z
         49Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709724; x=1799314524;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mRgw9WY0jGTdGBpqe0aS3dn7EcTB+znoJgiartiyi9c=;
        b=y1am+84oWjuyxUhQNN6O2rlcA9fsqM11asnXt2vQgjvznjGdUC1grEI9GIRFq3tEJp
         flxgxSLmTHj5ZTigGceri8GC0BrytUgVcna2EzhnVomt98fzW0aVybCqyyLu6dlPZqzg
         SmE4aAfFkvD2M7Ya0yiQGms64RUPL3yYqatHZhojKbwQpn2S9kdGTDEHffyhWuOVkkdD
         iwrCm5zI8IRUxcAGiNU7BCC3xy8rf0SCvaXYPamrp4nEd3A3kCsRvaTLz5WPjMlC0Uiy
         oYdya30XSIhtFz4hb/L58Q1eOIhLxNDpK0RfkZR0ksuC8Xv1UwKKz4uh4N5N6knij4FI
         rlTw==
X-Forwarded-Encrypted: i=1; AL+hErG5x78nB/4JrCcOBncvjLJHtkBXCJoDevYd+s6xOf93bBZLeSv3Z9IGR5Z5MVODsOisEc8pwLg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEutjcs+wGD7ew2nGpM7cx7DL0EbOKku0yrF12Ws+1pIN6BuRID
	rr5XMQDdoVYH3sQnBhI4f67W0eZj3rvjXprt5mZB2KVcFS3KD4ys94BE
X-Gm-Gg: AZFdTZdiyC9tTeSoXaW/7YZsiofvSNQTj7N0KKDPSNJ2r5QHNjvVWxFjueRPTfK5Sdg
	qXIJEv3HPFKRAP0eKceCirdZsodjAuAmIDU7Ho6UNvZOIinSR5dVFY/f4BwkGzifih35YAdy4X+
	i6QXjOV53bbWXTcv6NU1F243xBNLeTAfcP+VgbD7THEoBdtC+9iB8QBEWcXXEg+BYlvYiN9IKpD
	EP/C25TlcgJZrZ215FwQrTwmBGqS+ZRqgsAj8atAv4JsNfficoqEw/rpuuOONXMN59HynUCqTXj
	qFFIxMepUqyC89eYKDZlYEDUhz6/mLT6kbqcPagk0pVVmFmF+49hLr9GOR681jCjxCpSggb9aaD
	phcORby71MgQq6Rmq6zod78XV05jSgwLJcouA4NVmh6I/ZHvdzuZvfHN55dtxTukh+sqRuk0wwI
	J1pHl1V1kbN6eA0namjib2nEGZiYisqBLDD5VkiVHh6WyqKqltXJi/u/mP7imNleMEBBCW0MtCj
	YWMF+1OzZ6nH6v7mvSgZVv2oC8v6qcjKThP+LnSzTK06pKo3jTWESq8WKr3CC7fBg1uZNmZGMf1
	+UwqbNmmLpaCXNh2WPuyV720YDXvgTLuQR+EBEqnbA9bqOhfZQq8uBshz9TK6aii
X-Received: by 2002:a05:7301:685:b0:387:4ec4:82ab with SMTP id 5a478bee46e88-38b181e792emr43311298eec.3.1798709724387;
        Thu, 31 Dec 2026 01:35:24 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm95539801eec.15.2026.12.31.01.35.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:35:24 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: sbfmt06@gmail.com
Cc: Vineet Thakran <vineet789thakran@gmail.com>,
	edumazet@kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	fw@strlen.de,
	magnus.karlsson@intel.com,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net 1/2] inet: frags: fix use-after-free of sockets in reassembly
Date: Thu, 31 Dec 2026 09:35:14 +0000
Message-ID: <20261231093514.198437-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229015145.221-2-sbfmt06@gmail.com>
References: <20261229015145.221-1-sbfmt06@gmail.com> <20261229015145.221-2-sbfmt06@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Minjun,

Tested on net (32e1a4804), arm64 under QEMU with KASAN and
PROVE_LOCKING, three scenarios:

a) AF_XDP copy mode on veth, two IPv4 fragments with the first one sent
   last, act_ct on the peer's ingress:
     before:  "refcount_t: underflow; use-after-free" from
              sock_wfree() <- xsk_destruct_skb()
     after:   5 pairs reassembled, no warnings

b) A raw IPv4 packet socket sending two fragments directly (no netem)
   through a vrf with act_ct on its egress, closing the socket right
   after:
     before:  BUG: KASAN: slab-use-after-free in __ip_finish_output,
              freed via sock_efree() <- skb_release_head_state() <-
              skb_morph() <- inet_frag_reasm_prepare() <- ip_defrag()
              <- ipv4_conntrack_defrag(), almost exactly your quoted
              trace
     after:   clean

c) The same as (a), over IPv6:
     before:  refcount underflow, same call path
     after:   clean

On the bot's medium concern about refcount_add() bypassing
inet_frag_wmem_reserve()'s bound: reading the code, the new charge is
indeed unconditional, unlike the normal is_skb_wmem() path a few lines
below it, which is bounded. I was not able to test this dynamically: a
tun socket needs close to 2 GiB of in-flight truesize to approach
INT_MAX, more than my test VM's 1.5 GB of RAM.

Not covered: openvswitch (not attempted), and the refcount-saturation
case above.

Reviewed-by: Vineet Thakran <vineet789thakran@gmail.com>
Tested-by: Vineet Thakran <vineet789thakran@gmail.com>

Thanks,
Vineet
