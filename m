Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.215
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798692535;
	b=yapppvIoLAacZc3MWtgRzD9LihtbXpnvHDFbj6s4p7Nysy0f2vE5xJFH1v8pFt5rGL79
	 zwEfiCvYMNqdtJy2kn+Wtsj8JsfgKFv86YE20lnC9WNQlxrVURWWCtEmTfuykg6pf5p9O
	 nVprluwZS1tZM0WXIEXkEFIJKNt7Abgi6ngmSGEJ7/iOj2taAlUPPhMNDHyC449xwD4JO
	 7SlbXuAi8kbOXQQU8LGzbf56ulouSjoeUY5k9In91fyWDPcAuJ0JqvdS2/I3k0M2kxWF+
	 XNLqT9npPI4fNSwp0oCyp36zith1/bh8exApAyUj/3I0kmQ2A3hZCa2GIXBkfvyWKtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798692535;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RFfKN1l3D6cn8vJ+BLSkaas2WdZE8p/aJ39ZdXttQfc=;
	b=iixGBtW89QDI8T8AZUWTY29BbcfKxLkzoxRUzYgXWSq9DYcY1+ql2wBTbxrUmQD7xzTf
	 +v558YZPvCiJ/Ni1SJ9h2rhZjqH2cPlazhXOopFbKtP9EKeMQEsjuZnCOK2GIFQmJRXNv
	 klzFm6qLLB5xNM8Q+LoQ+nqHWJiZK45O9EAKIh3Ow8YbdgPGpZeqHbz1/p2Ffu9fUPTpE
	 rjehgdQWELLGQ79TmD3SQ9W9BNheEpTKCM15v+JGiY1K9iVXCvdD3xaJanDZLYZk1oW9f
	 UzKb7NOwZpGq+5wIcHExgp4GqBdu1rSbOsgwYpXb6/Q1CFSuItU9fQ38XqbezZ91+dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="hC34o/ta";
	arc=none smtp.remote-ip=91.218.175.215
Received: from out-215.mta0.migadu.com (out-215.mta0.migadu.com [91.218.175.215])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B45E1606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 04:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B45E1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hC34o/ta
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=kyka8Z+5FBhjLid73WTAbTYi7qixQ25KRmLOZ4gU2TY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798692531; v=1; x=1799297331;
 b=hC34o/taMBHQU8Rh/xfsejP5YvHpEkLQ4XEL7n/smY7lHaPHvr99HhHpUj2aERzj4iGmMraV
 77IJnVHW0Ei1s87rDPiUksQQvNhUdxk7Gkmgl0TADiPVde7KgdP4kWa33ChOVxOn36K7eqT6+IV
 72iZhvHcyOYRcwlSTqsr0k6U=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id bd32daec3fa02e6f;
	Thu, 31 Dec 2026 04:48:51 +0000
X-Mizu-Trace-ID: bd32daec3fa02e6f
X-Migadu-Flow: FLOW_OUT
Message-ID: <e7da0c26-9ec7-4e8f-aecd-27b08766059e@linux.dev>
Date: Thu, 31 Dec 2026 12:48:42 +0800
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
Subject: Re: [PATCH net v2] ppp: pptp: fix out-of-bounds read on short
 payload_len in pptp_rcv_core()
To: "R. A. Yin" <ryingp@gmail.com>
Cc: Paolo Abeni <pabeni@redhat.com>, Jakub Kicinski <kuba@kernel.org>,
 Eric Dumazet <edumazet@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Andrew Lunn <andrew+netdev@lunn.ch>, Hui Peng <benquike@gmail.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, linux-ppp@vger.kernel.org
References: <20261230-pptp-short-payload-v2-1-ryingp@gmail.com>
From: Qingfang Deng <qingfang.deng@linux.dev>
In-Reply-To: <20261230-pptp-short-payload-v2-1-ryingp@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi,

On 2026/12/31 10:31, R. A. Yin wrote:
> From: Hui Peng <benquike@gmail.com>
>
> payload_len is the payload size that the sender wrote in the packet.
> pptp_rcv_core() pulls headersize + payload_len bytes into the linear
> data, and then looks at the payload without checking that it is long
> enough:
>
>   - If the sequence number is old, it reads payload[0] to payload[4], to
>     let LCP echo packets through.
>   - If the packet is accepted, it reads payload[0] and payload[1], and
>     removes them if they are the PPP address and control fields.
>
> If payload_len is smaller than that, the bytes were never pulled.  The
> code then reads whatever is in the buffer after the linear data.
>
> The second case can also panic.  If the stale bytes look like the address
> and control fields, the code calls skb_pull(skb, 2).  The skb->len < 3
> check before it does not help: skb->len also counts data in fragments,
> while skb_pull() can only remove linear data and otherwise hits the BUG()
> in __skb_pull().  This can be triggered from another machine:
>
>    kernel BUG at ./include/linux/skbuff.h:2840!
>    RIP: 0010:skb_pull+0x32/0x40
>    Call Trace:
>     pptp_rcv_core
>     __sk_receive_skb
>     gre_rcv
>     ip_protocol_deliver_rcu
>
> Do the first test only if payload_len is at least 5, and the second only
> if it is at least 2.  The bytes are then known to be linear, both for
> reading and for skb_pull().  A shorter payload cannot contain what the
> tests look for.  Do not drop it, because a single byte can be a valid
> frame with a compressed protocol field.
>
> Check payload_len and not skb->len, because only payload_len bytes of the
> payload are known to be linear.
>
> The panic was found by an AI code review (Claude), which also prepared
> this version of the patch.  It was triggered on an unmodified v7.4
> kernel, in User Mode Linux with a tap device and between QEMU machines
> (e1000, e1000e, virtio-net and pcnet32; not on real hardware).  With the
> patch the reproducers no longer have any effect (checked with the tap
> device, e1000 and e1000e), and 24 test packets (IP and LCP, with and
> without ack, compressed protocol field, fragments, old sequence numbers)
> are delivered to PPP exactly as before.  pptp.c is the same in v7.4 and in
> current mainline (f69035c81d74).  The selftests were not run; none of
> them covers PPTP.
>
> Fixes: 00959ade36ac ("PPTP: PPP over IPv4 (Point-to-Point Tunneling Protocol)")
> Cc: stable@vger.kernel.org
> Assisted-by: LLM
> Signed-off-by: Hui Peng <benquike@gmail.com>
> [R. A. Yin: keep one-byte payloads, rewrite the changelog, test]
> Signed-off-by: R. A. Yin <ryingp@gmail.com>
> ---
> v2:
>    - do not drop one-byte payloads, a compressed protocol field alone is a
>      valid frame (Sashiko review of v1)

This may be a pre-existing issue, not caused by your patch: Is PFC 
(Protocol Field Compression) or ACFC (Address-and-Control Field 
Compression) on PPTP tested on architectures with strict memory 
alignment requirements?

Enabling either PFC or ACFC misaligns the outer IPv4 header on 
transmission. If MPPE is not enabled, it also misaligns the inner IPv4 
header on reception. Will it cause performance regressions or kernel 
panics on those architectures?

Please rerun your tests on QEMU MIPS32r2, with 
/sys/kernel/debug/mips/unaligned_action set to 2.

Best regards,

Qingfang

