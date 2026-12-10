Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914909;
	b=Vc9B13ei2SIqSzRUrxgKpcIOFdaNhvqAo5xPBXtd2zFM5r0MNWVCG64hXzRDIAaCmCiE
	 ouUK54HeL7iTrDOSuFCAOyCP3NwTRG7parvNw0W6FashMuAzd1WVnN+qCfDennI2xSH8a
	 To+6FNr0EJAlIpMKHRhCXHQfH8UB/ZK+dwBraIyJBvztRZGZVZpdroUDhqqLFA2uroB1s
	 O+Kkuz9CQn7GhIOi0D9B1+0KWdAzqFUcg9OgwJqCmCGOkxS6ZURZq6Tl/Sivcz5RIgofj
	 Nq7VaYq3fIbZkwIyisPdUe0ezOQ2s8PBI6E494mrqpQqAifQdNfTvcrBqpSy83cNGfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=Z88tT/e7KHAxRtPjYfl6k30rUF1iHOWW9xww2lwz6Bw=;
	b=Ges8NPqmLKXHxtsgUGmAWUSFOFqwr2z7WVXOxRd66mvw3VDOwM4Ow2FLjlxeTtqrk5PE
	 nZNSjEU3BxWIUJw9lVP8SMGC/OcM2ygBHZdC9eUF3V2+3UKHNbEjA2dNMiGXHggaJArnu
	 yBhh2xp/tPeHiCg9H3Yj8oo/UKs/fBmB8qecTMWqXVMztNxht8+EZhP+456QcrAw+mcBE
	 3qsmqcJHj4S7Askm1yDupH4pumptK0JoXrCxirt5yzusHcik0+c5I4t7ukn5Tq9iUp2nv
	 ppV02ugQD0I6B6FMgwScFGN5wfmj8HReuGOxgAFU5jVhV9Swpr4ZH7VZPPY+vsAUmkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b="o3/6E0ll";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B6260A260B
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:01:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6B6260A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=o3/6E0ll
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a358881793so1512462f8f.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 07:01:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796914907; x=1797519707; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z88tT/e7KHAxRtPjYfl6k30rUF1iHOWW9xww2lwz6Bw=;
        b=o3/6E0llIYaN4ObJHKPj/lJ8ERgof19H6t9tizCem6X+SmIBvmrtl61hhin2RFEyZA
         WH7XxoIj3tK/eu+J17rI3ypcEXFYMG7OYyIyOC6uUeCxDgqfll0KVMSVHqbQ94YHx2WL
         WAGeOwhp7UzGaeOOj3vnjlHnWtU4ujE1Myrt2yul98FifLgIr/uCchBROdJaUSXUUh/Q
         QAe8Pw6Zni7f7xrvMLgHpiqB9DFlVoZwIOMpT8xAMBffjn4T1Q51Af1VLLgNIc9ftx6E
         l9YdBfKbJjSsJBaF9wWA4xCTMUwWzQBXPaoIOs8yoRLjJmV5q//tcC6ov4qkdMfi7qpl
         gbbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914907; x=1797519707;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z88tT/e7KHAxRtPjYfl6k30rUF1iHOWW9xww2lwz6Bw=;
        b=vie6CJljKWa0z4EiNN8JsNL9Xf3fWEg1fUr2RAwdaPDX4qI9rcGL87WDIUVAtbZd75
         6rGd278Cmppp46DBes0lp+saqUMxeeV5+89HjtJDi0zgQokQ7uPTP+w17oSldizpHiEV
         jK4Ea4e2QtNM4fx455B3gBcgcWghEVnIj1oStAJ5Zv5xLHMSC11HXbXYlpdeiSPIE5YZ
         lkrU1tkmcO2ZaBqcehsecwUt51kEBUOqe32GhxnjwKSqKtrZlCd8qSvXjcAxlVVY8qjx
         8HRLGTnjY6f7Hx73/9FJFsrykblzViqB7K8Om2vJGMZEFVl3xbmbRAmkgcCAJkEJr+O1
         dyFg==
X-Forwarded-Encrypted: i=1; AL+hErE3Fqcw4O/OIxVWT0KGzPma/MejC3KcDem3StX4eWEKWhhfUy/zffxYV6Ydc4ZSgq+drPEi2ig=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoLe/oohOFClp8KUJPU+xekuPioCsBYS8qgyV/o6Qcp3/ECuL9
	Levvy77CxUd7YyGMkJZI7qkpr2tqtH8TCRbHGPoZPYCiFkFnbgxnD7llY2gQUV6eVJc=
X-Gm-Gg: AZFdTZcWWPKqc4NRxANBfEKyNc3mN/8rtPoYgK4rAMS0WMv1zJL+2L6g3ksbWsA44N/
	cxTzG67IYOiTl1rPfwJ1Pqr8OzwQQyizAjVjVrXJRnLPBSvaohICr0E94ndpZqedMcGDKry6eYZ
	g0V2DsTxhyvfL0t9ApYBjdx8PIaqW4YqziMDeJStTnOjLoqQn20C4a+ci7RzU3SocKS6ZqiiObg
	dOOU7qIKR1vfD1fvaA6k/wnUpqTSSoSYrKER0UkuKYyZJRy3Mnu8F9NhvIoU0GHwk/Nj47tWcRY
	LHTFKOHf91pKLLTrBqRcWQdCvzNQ57RST9+R5y8vrVjEOpGmZ1X8U9HHfryokmYpxWI9KkDU7m+
	xYareJiKKKs3RynAKfFOX+HpFaGfDjjmh+H847J9C71fNGxRP+a0YAIyAAK13Vy2wo2WXn0700W
	8T+VC7mHGpofxOZlcXVT41GTUvSykrP5qo1UQFLx789l711I72uSFXP4H3Vap1LhF14xjVUsHwh
	0UpAwK+rS1j57LNbXWTyeF+qfMzzkMLxy6KENlWumY3J9jghcz2mob/9F+DwuXOvlCBtgIdgmF6
	wMuNf2z2qihQJFWWfi21MFHdKZHqbg8tA2bbUqN4as4Z3L3sH97YYLhPGMIIKLv8DqJBm+Vl
X-Received: by 2002:a05:6000:4517:b0:4a6:ad0e:6cd4 with SMTP id ffacd0b85a97d-4e04d625286mr8453060f8f.48.1796914907056;
        Thu, 10 Dec 2026 07:01:47 -0800 (PST)
Received: from localhost (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5d60sm14620656f8f.16.2026.12.10.07.01.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:01:46 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 16:01:44 +0100
Message-Id: <DNH56771HJG4.YXR5FS827LTF@linbit.com>
To: "Weiming Shi" <bestswngs@gmail.com>, "Philipp Reisner"
 <philipp.reisner@linbit.com>, "Lars Ellenberg" <lars.ellenberg@linbit.com>,
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
 "Jens Axboe" <axboe@kernel.dk>
Cc: <drbd-dev@lists.linbit.com>, <linux-block@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <co+4618907cccdeffa@bugs.sh>, "Xiang Mei"
 <xmei5@asu.edu>, <stable@vger.kernel.org>
Subject: Re: [PATCH] drbd: keep discarded packet size unsigned
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?=
 <christoph.boehmwalder@linbit.com>
X-Mailer: aerc 0.22.0
References: <20260927142033.297349-2-bestswngs@gmail.com>
In-Reply-To: <20260927142033.297349-2-bestswngs@gmail.com>

On Sun Sep 27, 2026 at 4:20 PM CEST, Weiming Shi wrote:
> Packet lengths are decoded into an unsigned int, but
> ignore_remaining_packet() stores pi->size in an int.  Values above
> INT_MAX therefore become negative; min_t(int, ...) preserves the negative
> value and drbd_recv() converts it to size_t, allowing the receive to
> overrun the 4 KiB rbuf.
>
> Keep the remaining size unsigned and clamp it as an unsigned value so tha=
t
> each receive is bounded by DRBD_SOCKET_BUFFER_SIZE.
>
> A KASAN reproducer reported:
>
>   BUG: KASAN: slab-out-of-bounds in _copy_to_iter
>   Write of size 32672 at addr ffff888027129000 by task drbd_r_r0/5002
>   Call Trace:
>    _copy_to_iter lib/iov_iter.c:197
>    simple_copy_to_iter net/core/datagram.c:521
>    __skb_datagram_iter net/core/datagram.c:435
>    skb_copy_datagram_iter net/core/datagram.c:537
>    tcp_recvmsg_locked net/ipv4/tcp.c:2846
>    tcp_recvmsg net/ipv4/tcp.c:2949
>    inet_recvmsg net/ipv4/af_inet.c:896
>    sock_recvmsg net/socket.c:1159
>    drbd_recv_short drivers/block/drbd/drbd_receiver.c:322
>    drbd_recv drivers/block/drbd/drbd_receiver.c:331
>    config_unknown_volume drivers/block/drbd/drbd_receiver.c:3624
>    receive_SyncParam drivers/block/drbd/drbd_receiver.c:3671
>    drbd_receiver drivers/block/drbd/drbd_receiver.c:5366
>
> Fixes: 4a76b1612f35 ("drbd: Map from (connection, volume number) to devic=
e in the receive handlers")
> Cc: stable@vger.kernel.org
> Reported-by: <co+4618907cccdeffa@bugs.sh>
> Assisted-by: LLM
> Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> ---

Looks correct, thanks.

Reviewed-by: Christoph B=C3=B6hmwalder <christoph.boehmwalder@linbit.com>

Thanks,
Christoph
