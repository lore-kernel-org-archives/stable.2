Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796639488;
	b=NCC49cN95FfY8daoAYxJqMtITTPTQ/gLORpu/93BEhlHS+4v0NVkhM+8dRGe7gFDfwZc
	 yjUZ9AkfjF7Y1J+6kjYZRi/5m2K440+otm7MxMhBS3QJowF+AfXkMNAvgOaBgp7JihO5L
	 FqsbI6NP9QMPFToOanTYpmCFkV2Fqx7jRIL+CFlNvov278c+4Nt5re2NWK975eJ0SZSUn
	 FX1SYooyPApo6hhN9ZHX7JFeAs4ZGssPX1Oyxe6BEQgwqJnZaIsX+NOu4o/HlVkb8yRsr
	 fVGNpKHVkG4WorzVokxvgTUpncaLjogHOzU5hmPRFga8P7FMbfMPPHwMlEH8gHwqkMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/Aapv/2kxgmopiUXzE3F/3mwV4pLGtoIFtnDfisrK0Y=;
	b=V4N92cUAO1yQvSu9g4VlKtezRk1BYUazmT81/bUL5BExHifZA7qoMAtDFLx0zL+aHit9
	 vZ7wCrLkw1ZVvSY8DXH4p+QRChMoZKaPs7BffVUjlxo63QTw1eYaj+jxpdj3qJsHkcOjh
	 Vh2BUtDBSUjzX24bEU7EXkkKI1v8GxChEJwpqQi+PariSfrIfBwh1rHkLksLmgDBb9QFQ
	 LN7Tz4/GGPty+MiCirYIMc3XBPp9ld+N9XxSD05ACMFe0mjV9Oj/gc+dhz1XfEpQcRSM+
	 gr2ws5MFkjUDFjYHaHOUzPA95nkkp1QMVU0oJth7C3xDlhJVH4q6a3XtKXYHWcx7yPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=py7DijVi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B00D606A324
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 10:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B00D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=py7DijVi
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso1861724a91.3
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 02:31:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796639487; cv=none;
        d=google.com; s=arc-20260327;
        b=q8w4cXlenIhl0RXoBmoY0hxHykqAx+Gf+VlBCQDkAxgO3hJsW1mTsyn9bdHQXsy6ly
         XMyYHKgZHrrMuFPpKWE4fcxKlKAAasY4u9ajav/TeRKligktf9X88EoNwA+H0d/pvLF2
         4VxtiROYUmm7uVAVT8ULyTn0OcfoIfK6IVT87zB9UViHoSlunX2SAo4jNji4XzrVTco5
         gQkcpF7ZzlM0Kr2ioYUHw+J4hyhZvW4MGHgb+Px7t2yHCA2+qQGPpKQIZE7DmpEURu5U
         U50kBjcWhkrMI+xxBtYYqKRBWu5MZ2CY6AZkH+pzKbulNHvWOitFB63cCif66nXnY8D3
         3oxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/Aapv/2kxgmopiUXzE3F/3mwV4pLGtoIFtnDfisrK0Y=;
        fh=POsqd3eEHsnWR9vGUhLZfynWp5Qoq3mTCDg/MGF6gI0=;
        b=UYKbZM6jMS8xiYZvZmhAccoyWO4ywNlHxVgPfDHqC8BerR9Yi0Fcc0xpjz7MHe+7RY
         k/DwAelBY2zzpolO30bKI2fPSdtX3PiAH9PK1r5zR52RN9otLKJxe8FAzIU9ORtUx9wH
         LzoBXcz/52MGuRWLEZLk1MwycwGI9rrlvkhAw/u3U6beuQspW3fenEKDxyfyGTYNeIE4
         nOUb+OTyPpdWEErpiiLTAJgyoA7aojArVjC96m0m9KZMgN/g/Qz/89ilfDFfrm6pqtDn
         uVXCu+GGWHMlvDaRVkCeTRHwgewqc/ebOzso+uIoGeiC+xM3OEQy6KaSKhdHXFahLVYv
         XJEg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639487; x=1797244287; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Aapv/2kxgmopiUXzE3F/3mwV4pLGtoIFtnDfisrK0Y=;
        b=py7DijViUz9bvVogi/ib/uDQX4iPTJr6Pr00vOCh+1tOyakiS8NvTzr4WfzuCNOnJ5
         JZqvvj0LzImjn7eMgGtyAJIM4eJmvqULEb+bSpNj+z6M1X/QkCxIizcgo/WwV4665Jyr
         eA7MT+zWy0nHfYgMXYRuP5LPH2LVDs/brI1RCO/JBmiUzLkGBwaM0R9fCcsL0GqcclQm
         Q4NDWuF8qyKYKSaj5Wb1mVK6L6vwHOW1BAtxgig3qceLgEcNL8KydCzYLP7VSjvShOm/
         8jLIB7Ttymx0IuVT0GoeQgSSiwf2ZJ1l/sf3i2kkUnhUdz8yQ2pFlCNtMcpP8PnepSzG
         Da8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639487; x=1797244287;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/Aapv/2kxgmopiUXzE3F/3mwV4pLGtoIFtnDfisrK0Y=;
        b=yOYQMDmS4tTTjR3wViQsZYGKHR0B9mEsbtw1TpTUXwabm4ATbe3TV91SDNktN08dMF
         RtFtFO6ZIRJbBOoAvp8K6q6kHenzwa4Cyk5OoeYP3QvBeUHWvWmZ+CdlJcT8vbKdVcFY
         9wnMkx+zjloppyaZk09N2M+JabR6cuvD+i5snx8gPQ+1XSCXWAeqqzNsl8oP+WtdjCiD
         hmkmcorWHT+5UtJR5IRRK/O249vcdqm793dvXkTPnoeM1Ed87l0aUG3yY/QRqi2lOzVX
         bvx/YTHE78ozmu+V4+f5Qr4Wmr1Vqy4dSwfuR+1qRkccqV/9FoqvF4b9By27ClEvslNO
         nQ/w==
X-Forwarded-Encrypted: i=1; AL+hErHSPHx/OpqZEfr11QW3QPzgiTE/5FTey/aeVhUJYVZKuiV4tvYymWo+So3Rbva6D4STDsOmkDM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCac1eA6Zj4vnRHDzpLKcD2EKpW28/sb081Vt1kfxElXmk/WXX
	PWNGc9OVElyd7dsgSlPtNR6mEy14o1H7yYmirJtD/yvhtJ38xP3qNir2TCH2IcIRfbaKvZuUIwp
	ZNpBt3DL2CAFHQBd58aQ750HlPtfiZ+M=
X-Gm-Gg: AZFdTZdaVhYOT7c0Eo08gM1QHDNX5gCWkTFolMzEX03XwdHKZPuwJ/nL/CCLMgjBKGr
	8kooiDcaVfcdz5KwlYpTj2At0XDUDdEh9HH52fJ4Zzihc7T0HjWZatDeAo0P29XZLNWNOkZRZRv
	1Iaqdu/av0XwCzpcKlbT4CH69aO5sd5w+5pMvaD/k17QRj0Y+oknNaka5rhpp2GmUtjPo+sVYd+
	PHZH7JRlJV4GZN+3R9zTmus34dK1RJCdp2jPWZalMjR0bj/B1GW9LQYUEv7rSbDsKeF72OQ6w8P
	D9IbmCVEL8i6sAzsGgw0KOW52MijzMEoWnwHYDVrimQ4AENSzAAU3X2kp8wwcKlAHlMD/DVpitI
	UPhp1rCa6oLyqwqk+yDnyfOjokvYuoBLuwHK91oNuhIWJkgv9XP4G9dl4Puyux0XNrnQ=
X-Received: by 2002:a17:90b:5808:b0:3a7:9e3d:b3 with SMTP id
 98e67ed59e1d1-3b5e06c5e5bmr9117421a91.66.1796639487240; Mon, 07 Dec 2026
 02:31:27 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-veth-napi-rt-v1-1-02b900f75067@gmail.com>
 <20261204092007.CKM9zFQP@linutronix.de> <CAJuRqcAyCDyxi3ijhPvpJQth85BnEzD7PWRcnOtV5FRcxp3L1A@mail.gmail.com>
 <20261207093623.1JEfL_Wn@linutronix.de>
In-Reply-To: <20261207093623.1JEfL_Wn@linutronix.de>
From: Florent Carli <fcarli@gmail.com>
Date: Mon, 7 Dec 2026 11:31:15 +0100
X-Gm-Features: Aa3M54qtXYLm6rr6Xcn4FFQp20qA649E5sXEG3tBBE3GzDc3nMW-GFzh__74AHY
Message-ID: <CAJuRqcBR=HpZ+ExWe485JFzuXMU=XzY2raPZEO6hS-HC8J9aDQ@mail.gmail.com>
Subject: Re: [PATCH net] veth: disable preemption between the NAPI mark and
 its wake-up
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, netdev@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
	bpf@vger.kernel.org, Toshiaki Makita <toshiaki.makita1@gmail.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> While this reduces the window, you can still have "low prio
> sender" sends a lot of data and "high prio sender" gets at the back of
> the queue.

Yes, but that wait is bounded: the ring has 256 entries and the NAPI
thread drains it at its own RT priority, in about 100 us for a full
ring in the reproducer. When the sender that owns the wake-up is
preempted, the wait lasts as long as the preemption.

> veth is not real hardware. Why not have two interfaces, one for low and
> one for high priority.
[...]
> This part I don't follow.

I agree that the two should be separated, and two interfaces help. They
leave a case open, which I explained badly. I also got one thing wrong
in my previous mail: on PREEMPT_RT, the backlog runs in the
backlog_napi threads only for packets queued from another CPU. For a
packet queued locally, ____napi_schedule() goes to use_local_napi, and
the task that runs NET_RX on that CPU handles it.

With two interfaces, one of them for RT traffic only:

1. An ordinary task B, which only sends on the other interface, is in
   process_backlog(). The RT sender A preempts it, on the same CPU.
2. A sends. Its packet first crosses a veth without NAPI, so it goes
   to the backlog of this CPU. B already owns that backlog
   (NAPI_STATE_SCHED), so A only queues the packet.
3. A sleeps. B continues, finds A's packet in the backlog, forwards it
   and calls veth_xmit() on the RT interface.
4. B is preempted again, between napi_schedule_prep() and
   __napi_schedule(). The RT packets that other CPUs send to the RT
   interface now wait for B.

I checked steps 1 to 3 in a PREEMPT_RT guest of the net tree, with A
(SCHED_FIFO) sending 1000 packets/s and B (nice 19) sending constantly
on the other interface. Of the 20000 transmits on the RT interface,
6226 were done by B.

The patch does not help A's own packet, which waits for B in step 3.
It helps all the other RT senders, whose packets no longer wait for B
in step 4.

> Conceptually it looks wrong if the two classes (RT and non-RT) of
> traffic can affect each other. On the other hand it just affects veth
> and is not a class-problem for all drivers. So if this closes the small
> hole, why not.

Thanks. I will send v2 with preempt_disable_nested() and the commit
message limited to threaded NAPI.

> If it is contained with the nested version then it wouldn't even affect
> !RT traffic. It might yell if there is a preemptible path, I think
> ndo_start_xmit could be preeptible. I'm not entirely sure.

I went through the callers and found no preemptible path. netdevices.rst
documents ndo_start_xmit as called with BH disabled (interrupts
disabled for netconsole), and veth already relies on it: without NAPI,
veth_xmit() calls __netif_rx(), which has a lockdep assert for it.

I also ran v2 on !RT with PROVE_LOCKING through dev_queue_xmit() with
and without a qdisc, dev_direct_xmit(), pktgen, a tc redirect, generic
and native XDP redirect, and XDP_TX: no splat.

Florent
