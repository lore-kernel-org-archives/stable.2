Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795884546;
	b=s3+ng2VvVDlKmsa0olswQqKIc+0oCmptm8DRSitYNYivbeJmGEYOiA0d7wUTlUjsO14X
	 MJQxjOAtuzA2wmikjyyG+G8pW9SkgO8+twG8WNsvD50FI6p5FJl5J4RTnQhSWSgsfSgSZ
	 7Gyyy/D4QxehoGP38YL/1tFDOedBhBQyTMEe4eZUwXvYVAjdl1ximLYPLqV5v4gTK32oF
	 blkIYALllDuVbJqZtXjYJaZFY4rcAmHCgKz341LcrqpQuk43FPbqjk97yMYifG6yPgs/h
	 3fQg/1UwC3ERRL0yGwkkpoGXfoY2QnyHOZwK2whiM7o42qICi9CWqozXqcCofL3xB+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795884546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8OqGmw2SGfVamCZPfshvrjdEmwowQ0IvqMg1UoSlGds=;
	b=Fh+QANWyd1+sT6JZgvBqNYHWVsCnOrqD4qpylO5Ij0GibRsgbJojRHW980XTXS+SiHlG
	 KuSrXZaIdL2hXqdtefSVGOF4ibvUWalOegxwMDip3lgj6qEErZDuEUGf6Pk2jqwdhAmxv
	 cjD2r+29StViXG79trRMw6huScBlyBUaxIbAeWv/66qaz/dwY7K1nB8kTjMTZ+uGU8tf0
	 onBUJ8QlqlvBkz+kL9/UL2B0/L57rC4bZQbdm6QLk9Qo4+V+BEgqu+aQgsLXgDq1kdvZG
	 pXXI1nGM5OviZafSvuaeB85/Irkgg3F0xqPbAvhgH8fRsuW03fDzXkscw8NImw04m3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NNPOuEnl;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90CAD606A31C
	for <stable@vger.kernel.org>; Sat, 28 Nov 2026 16:49:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90CAD606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NNPOuEnl
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so10317442a12.0
        for <stable@vger.kernel.org>; Sat, 28 Nov 2026 08:49:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795884545; x=1796489345; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8OqGmw2SGfVamCZPfshvrjdEmwowQ0IvqMg1UoSlGds=;
        b=NNPOuEnla4149HTj55clLGPcI2MmPBNdbmLkQra7cL3fe/pwivLkttNmE12cxMJ9va
         sxn8mwbFu9x7luw3fPrZIti1I6ZFNRNuKOp3ZM2u8ujdMTc7QPHJmwZ/6DcbZNyCZ9mF
         Wq9Cwcwq4IdMXlJ9/DcB5wYWU5RzLsLZX1wugI6lW2rTM/B6k6jrrf9sX+uGg4bryhAX
         z2aSyNUU6ucIcqymmsw9lVtI3+cQgOecAzwME7sJFaVZl/q3E/zzxp7kkLH0zn9QzXb6
         E5pKV30LtkUeqHDPFLxywGcDNFH5WPuG9d7M+yC7Of5DVxNJuhH6KnVldlLUIqgxma9x
         t8hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795884545; x=1796489345;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8OqGmw2SGfVamCZPfshvrjdEmwowQ0IvqMg1UoSlGds=;
        b=CzG3S1eL31XpPJSb8QDXoJhg1gR3dkFd9YymCgdPdvLmLpuDofN+l5Qr5+HzESKSHf
         2k+jCn+t/6S3kLZhpifnYluvQGXsvl7VHMiQ/Lena/HEWPdYPvw+p9L40m3+JS5nYdEN
         YuhCGfllTCMZkqd02ekxOvz7lPzIuklUYq0i0bcv1gWi2lSfl0d2cyDZ5ppRKlGUFW8Q
         Kk5gqLuG0j21qiUwCvtr/gC+gzFEh8V9YOn6tfhb7ubhoG5lpILJHEFn8UTg+ceHLUgk
         q9uqYkg94AbAR4blqNPubE0VAdOn3UYgIiQ+4BHCPUTY5tPhVOihq7SvmeVbIaGCIshU
         Yg3g==
X-Forwarded-Encrypted: i=1; AL+hErGWj6DlYJglX+qSBNf33Cp5p1IlmPTjv/avRZdOM65IMBbNWEl393UjpdpOq2Tby9uvWzIQRFM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/w4TV++WwJWdYTc/GTqP8PJ+R0Q0JdIueLdzHnN/KcE2Z3tZIf
	+QK1VQe9nwjMXisIxBPWnlRH4cqeVvIT5hkGUR+lL/lk4L95PzvdJ6qAYUmOYdSOGqOO7jM0RvQ
	FN7ZcIfnx
X-Gm-Gg: AZFdTZdN9K9200kVXkUakfrhzxgRFe6HpHMA8I0EoBnL6EAM83z0Aih943MEbvHkmRU
	//Uvv2HYYdpItH8ykgu2DgHxJnOsFNmw6qGMsoqGLYtS4wf4b7SpnPfZy6mwpp8rUnffZisGv71
	XSmUY3uHkirQuCngoXiEAh0+xJRtHXzaAftCf7u0d/OI9l9h4DfRCWOygSipub3toCs5qCIZBh2
	F23qjFKlQ+tpiD2NwN7ZhDGbC+RQIsq7EOoVALHy0gqiDZIZuFH4Tb0Zt4M0ne45g4MleWJF79J
	b8WzQyDmZ/xZT7YijGD1VmGrezAlYTk5CM3WlsJjsCrqM5CQ3xgzQDJK4Ua7OeJ4puo/hGqtdHb
	UuRsII+c3kj8XQN2NjiO3Y/osWo1qo4wFlMMa5zhNbeAsPxv2u2IeXXnkTf48VS9D6NoyPY7WBX
	CWDhvMl/COqEdkXHIPzzu2JrbS0B4JO6DPaak0HKUQ5igLOJ6pqRzrcyyVe657zeokc1aTIlUCP
	/Bk1jUkNCy/xnz33c/f+99S2ilevsfzZer4DHRsZmcV2Ll+5BUADALq73uObBWb8lWXY0jw0R0g
	eQmU9SftA3mPBYmeZJYpw9+/Jmx7EqWTiGF+BF/Pn1Ys7G9WvqLIS9VNGCH0VW/iTqo6RvXEgs8
	3EJyzzXQn6OcXxj/QBomKlysfqiVp2NqxPGeB/6uVvyLSBrnbYi54mKVcd95hiHB1efjqDObx2A
	SsgZtc8RANefNQgRak2qnl/1eR9CEfn7EKGr/PP5UYM68SP9W1RPZI1V7v4RFCczKGyoQtaHANz
	L+0peK5mrQyPpu8Ih9YIRj7hzg1NidCBISgQ+B2ffPxFrZR44XIeygtlDqcB/ksBEfZGkY8J1zp
	rR7aDbqrbqZHGk08CtTRuQrTaEgipaASXLQ=
X-Received: by 2002:a05:6402:400d:b0:6b8:7803:30ad with SMTP id 4fb4d7f45d1cf-6ba37e648b8mr20120651a12.16.1795884543964;
        Sat, 28 Nov 2026 08:49:03 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370e78a7sm11806825a12.16.2026.11.28.08.49.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 08:49:03 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: willemdebruijn.kernel@gmail.com
Cc: netdev@vger.kernel.org,
	davem@davemloft.net,
	kuba@kernel.org,
	edumazet@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	stable@vger.kernel.org,
	hassansultan@google.com
Subject: Re: [PATCH net v2 2/2] net: gso: fall back to skb_segment when fraglist cannot satisfy checksum
Date: Sat, 28 Nov 2026 17:49:07 +0100
Message-ID: <20261128164907.3052292-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <willemdebruijn.kernel.609ac1383a60@gmail.com>
References: <20261120044733.222627-1-willemdebruijn.kernel@gmail.com> <20261120044733.222627-3-willemdebruijn.kernel@gmail.com> <20261122164204.4058652-1-julius@bairaktaris.de> <willemdebruijn.kernel.609ac1383a60@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Willem de Bruijn wrote:
> How about splitting into two series.
>
> One that is not ipmr specific: patches 1 and 3.

Agreed. They are "net: gso: segment length of encapsulated GSO
packets", with a third patch that counts the SCTP header of
encapsulated SCTP GSO packets:
https://lore.kernel.org/netdev/cover.1795884313.git.julius@bairaktaris.de/

>     Checking only !(gso_type & SKB_GSO_IPXIP4) lets compound tunnels with
>     SKB_GSO_IPXIP4 set slip through: FOU/GUE over IPIP/SIT

Agreed. The filter is gone in v7, and FOU/GUE aggregates carrying IPIP
or SIT are segmented before ip_encap() like every other encapsulated
GSO packet.

>   2. Full fix (matching ipip netdev semantics): Segment already-encapsulated GSO skbs (skb_gso_segment(skb, 0) / software GSO) before calling
>   ip_encap() in ipmr_queue_{fwd,output}_xmit()

Agreed. v7 1/2 does this in both ipmr_queue_fwd_xmit() and
ipmr_queue_output_xmit():
https://lore.kernel.org/netdev/cover.1795882892.git.julius@bairaktaris.de/

>     Use skb_csum_hwoffload_help(skb, 0) instead, matching
>     validate_xmit_skb() on an ipip device.

Agreed. v7 1/2 completes the checksum with skb_csum_hwoffload_help(skb, 0).

Julius
