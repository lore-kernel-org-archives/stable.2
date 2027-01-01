Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.127
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798794745;
	b=FnkZtklepVKY+6OAO/FAYZkVfJsap9qTZo1GkV5xPt3ElVmxwW4HWCirDIN3daqPou9W
	 Ck5EShPNZK/yj0RK5EHboAzg8c3+29SMd2wjrCbnAVtvcIFAErPfhhB/iDgmWSxucCDbB
	 YYOyVJ7R9hJnbTnpLoeYREu//qMpWryPrLmj0zm6PGVrGDYnI/aPc+yKok1NwLkmsnFCL
	 ELQl6u3++oanmzZlc9aDbmiTt1Dw2Ys2d3lvJamKLWk6mAOZ2Y8awwWhiA+O9VIta007T
	 vatxaHVlHS2BgggJ7UdJ0p1w700P7T9xEkzpUy2+7nMm7HUmJFvNZcG40bBaCIF9usQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798794745;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Xx4jrKzgLSy+ZQ//xz0Er6ISm6lTUP3cuBwTkQ5Wl/A=;
	b=zzUnoURC5gU7K2HrFi6Pmlm6mJ8oIUSO3ndvhaIx+E00nLeg2op7D6walCgMkA9zyfm5
	 QFovvnjh1Dlr7LEejEBxvwAbCvjICH3uA7a5ubrOOHdZZJD1VicjXb1xLocufL6U1Bm23
	 vzP6Fpom3LrkNtXl4BkPpoGypIazzRrDnmTNdjTqiodQ5XlcyYODt9Rvho4W20QcLQspV
	 LH8VI4Jlk+Os6QBJ5MzE5qQ8b+X6kAREZwbdOCVKVLCfwO+6v2hFo25iRLkrOOlLJTwaz
	 Ec6bSiwVrqLftFiFtnJj0K+YgQFeOnJJbK6fBhHD/xUXjnGL9kWSUhsGZFn+zFf+uTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DPk4fjNw;
	arc=none smtp.remote-ip=95.215.58.127
Received: from out-127.mta1.migadu.com (out-127.mta1.migadu.com [95.215.58.127])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05C6E606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 09:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05C6E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DPk4fjNw
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=DrTy5IE5jLBdEltOOjD9rNmuYFpSTTt3WBrAQoA55Xo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798794741; v=1; x=1799399541;
 b=DPk4fjNw2JvPp0HgRSP2rPCKkUVS3Qx3fDqWuzDcFFQEc4PcW4GEePW9hv4F6bP6/+zRZmsL
 f2pZxxbzz+wyb5MrsESzlta2u8EVsCadr+DjXJhqjOXbd+M0OfF2nCyBQF1b+INnhj2XcLed1CX
 575AvQH7/Z1j/Ho/c4mYOWik=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b90deb4df51d8c45;
	Fri, 01 Jan 2027 09:12:20 +0000
X-Mizu-Trace-ID: b90deb4df51d8c45
X-Migadu-Flow: FLOW_OUT
Message-ID: <60aa1c3f-97e1-4fc9-8146-888531689793@linux.dev>
Date: Fri, 1 Jan 2027 17:12:13 +0800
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
 <e7da0c26-9ec7-4e8f-aecd-27b08766059e@linux.dev>
 <CAJZZNz2e=b=BzGUS=XFs5+2ZNJfM0K_CNZRiXzMN86zLfd=tsA@mail.gmail.com>
Content-Language: en-US
From: Qingfang Deng <qingfang.deng@linux.dev>
In-Reply-To: <CAJZZNz2e=b=BzGUS=XFs5+2ZNJfM0K_CNZRiXzMN86zLfd=tsA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 1/1/2027 1:46 AM, R. A. Yin wrote:
> On Wed, Dec 30, 2026 at 8:48 PM Qingfang Deng <qingfang.deng@linux.dev> wrote:
>
> Hi Qingfang,
> 
> Thanks for looking. Yes, you are right, and it is a pre-existing issue. I
> had not tested PFC and ACFC with alignment in mind.
> 
> I tested v7.4 with and without this patch on QEMU Malta (24Kf, MIPS32r2,
> big endian). For each case, 10 UDP packets go out through ppp0 without
> MPPE and are fed back in through a tap device. These are the unaligned
> accesses per packet, from unaligned_instructions in debugfs:
> 
>    PFC  ACFC   send   receive
>     0    0       0       0
>     1    0      24      26
>     0    1      15      17
>     1    1      24      26
> 
> The numbers are the same with and without the patch. With
> unaligned_action set to 2, the register dumps are mostly from
> ip_send_check() on send, and from ip_rcv_core(), ip_rcv_finish_core() and
> udp_rcv() on receive. None are from pptp_rcv() or pptp_rcv_core().
> 
> There is no panic: MIPS emulates the accesses, and all packets arrive. So
> on MIPS it costs performance. I did not measure how much, and I did not
> test other architectures.
> 
> I also reran the tests for this patch on MIPS with unaligned_action set
> to 2. The reproducer panics the unpatched kernel and has no effect on the
> patched one, and the 24 test packets are delivered the same by both.
> 
> This patch only adds length checks in front of byte reads, so I would
> keep it as it is and fix the alignment separately. Would you like to do
> that, or should I?
You can keep it as-is, and post the alignment fix separately.

Best regards,
Qingfang
