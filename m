Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917178;
	b=I4AIovHL8eR0P8dTrxXasHgxHaV6OADwe4DCL1TXklPg5DXnvuRw59P1dx1oKDgQOt0C
	 QGI4tVMRHy3SKLipSU6aWBZG8kJ4ItuQ/f13bwJo8OdyvYHD4fFE4vBtq2FdspUc6ZrvN
	 tnYB66jqDhtjbnTZNkCvJopXGVMOd1G5wcGiCmaoCLTM9RUMeo1Ow3prU6H0N7Mxip7EJ
	 8mH1EdSaVY2fhBXz5zatGXU0IhP9DVQlO7pXU0I9uDKOBBv23c4BXuWJy4ue6VFbp6bgs
	 gq0MZb0SFCVOdBzQ1Cxe8CyDkMTrvTw8ewACzfJy9vhTBNMZeVlEz/nrtgMHPtGpTpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=G25si8qPGwQjEWNo2OQdhtVyAPBcY3QC/doM7ngFgzc=;
	b=HTODEC8AlCx2PUwRCHAZQ0n+JlftTuHLQAT0WzwqXZs4xhHkq56UYU4Igbn5wzrD51Ig
	 JLtwjOBBhixK7dBKi4Je5SmkjbFDQhspvnT2zluOYHSS9STZY2F3rSj0BQNSgP9WTcRvW
	 W9JuQEjUWg4uXg0FE6kjBr7n9xAx4nIbBLVmXixxCazQlGg7qTZehHBmPYTYLU5aRvaQj
	 t0AottQvn4gog/bCivh0JFkSQTxs1m73mkA1hsG54URBoU+/P2myNtV4p9TLclYZ3IcrJ
	 fTVaeO75iY0qhUNLuGApUeX8nokQcUfspgnWtBoe9IIM3Xu9Ie809i1zhjuVvkhPh7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=WLQalt2g;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E0D606A68A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:39:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5E0D606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=WLQalt2g
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso1320606f8f.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 07:39:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796917176; x=1797521976; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=G25si8qPGwQjEWNo2OQdhtVyAPBcY3QC/doM7ngFgzc=;
        b=WLQalt2gfDPbyKxhW2AMs+eZ/Z0zP1TuIhlIxSflBemFnEoCkMi2yaSQiN93buH4L5
         TNbNYy+BRwz7Ok92L0mn+IrzpacSnKH6hHAaiCvjTOKLneqsqk1HQfJE/Zy0YPmOY4Xu
         PCnM+7aWl7JCcSCsoNpWsTwhJtfZYKV2QRePaTZzAFhyNGhu8ecNpY0kp7djHC9oQIyr
         MfXw4Zr4fZukHlWNe8cOcUQb7fBEXoPy8iPEGdeZP0yoqrux01RYjQ9kU9OgxsqVzkVd
         +LvHBMxPRjVF+GxyNZg0viB2dSjszPpeINUXQTUIsd9qa97k0YRpNyEOzewxI7T+tBaf
         ldQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917176; x=1797521976;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G25si8qPGwQjEWNo2OQdhtVyAPBcY3QC/doM7ngFgzc=;
        b=AxN94zIJ+2AQF1PUl/tIq2GwGGm4AtIHiJob8y4IjrJS66izeWSo5AdqCuBoQLcLlT
         xr/zNmiNDL2Sur6LDYe2cQt/ohkwnHYu1ElSvCoMzVfxi2cMxQIBCXJ1BF/b8Ut9gv1T
         Gme6TlBumMFMeUync+l/8kCAMqadYnxxZ1PuxYE6tbj5aNWdpWYx3Nn8HFuqmijoD6MJ
         NjpjZBfMwp8fZhdQ650xg2A59Jh8Rwuf9Fcx3lkuG9A/oHUgsep3Ffx9VSEVn2nkXE4u
         QgU2gmw4h7B/wdBXd1wG7KtWwcGeiJ4eewOTjUjl3b6kzl1+SGz8IcyDc8yvqhXZD81S
         +wmg==
X-Forwarded-Encrypted: i=1; AL+hErFQdr7B2r3Rd6kclYA5utwFvudIuKwbCWmXBVbQjZ3vhMKTfPEDfLJRQ6rTbVJboHyKmQvLn0I=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+6kygsG7Ylp2ktUUy90MezyyEh3EqqHo85rEcrFd9DFfrride
	IsNrzMmMzm+2e5Je7lXPrn7ptJB5TjQgrv+GZsZmZRn6bycQVLxzBGMJN5nmOI7GfVg=
X-Gm-Gg: AZFdTZfw2caGw0C00nyrhPPur7Js1u09zXLoMZWqIqGMX72KdlFq+JrSNNT46wS5m2L
	XChGvt7kGCWzNNbPGzzEc4nheufjRPsdCqK81X/qGYz44Y5mNQmbVYYymQ6cUo28di7Ce70dK1N
	BgcqhvL9MMvVZcNE2huRmFEHIxeE4NjFJzOdHBdRkniLdXclUEqoygazze87xO4xnQg4nq60lNt
	1V2vdOrYVjWqfP/++L4yHkYd2tsxxYk/PSVchLza0cwNxA5Jrz0ZEEUipvSqsAc3h6zpNFPPWlX
	i2jSsg8iM+x9LIfxCJwcbpX5s3bUti7kJq3xTd7XYFqKoE9+2dm5IQiRpkBxL5+Fqg4on9j+IZ9
	C/qcs2K6Viki5gIXB0o7wdAdqypsar12L+vpjfcp/SVJbaxXx91Rn50oFxCi3wXwm1qacUc/RIl
	b4rICbv2+Xht51z9E3DlEYEyjg2oJkQgzrfsmWobePSuWh7Sx1DQQe/xMkxkAwkepbbzsCsE9UD
	pHDhFUNoKI6283LpcgfN7V2aX8qre8mKde6EgMS+5IK2eVWtVirICZQN3yLQeF0E0gi21neiMa8
	Fuhp2xOMipRqwsNbqZ609PIL1E8wpPl0277h3jnnfeTDEfh+yLf0wIqqrA==
X-Received: by 2002:a05:6000:4556:b0:4ae:c8ff:2302 with SMTP id ffacd0b85a97d-4e04d62501amr7466804f8f.49.1796917175769;
        Thu, 10 Dec 2026 07:39:35 -0800 (PST)
Received: from localhost (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298adfc2sm13449665f8f.48.2026.12.10.07.39.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:39:35 -0800 (PST)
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
Date: Thu, 10 Dec 2026 16:39:34 +0100
Message-Id: <DNH5Z5YAAJI4.1N1SI4K0NKDHR@linbit.com>
Cc: <drbd-dev@lists.linbit.com>, <linux-block@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <co+4618907cccdeffa@bugs.sh>, "Xiang Mei"
 <xmei5@asu.edu>, <stable@vger.kernel.org>
Subject: Re: [PATCH] drbd: keep discarded packet size unsigned
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?=
 <christoph.boehmwalder@linbit.com>
To: "Jens Axboe" <axboe@kernel.dk>, =?utf-8?q?Christoph_B=C3=B6hmwalder?=
 <christoph.boehmwalder@linbit.com>, "Weiming Shi" <bestswngs@gmail.com>,
 "Philipp Reisner" <philipp.reisner@linbit.com>, "Lars Ellenberg"
 <lars.ellenberg@linbit.com>
X-Mailer: aerc 0.22.0
References: <20260927142033.297349-2-bestswngs@gmail.com>
 <DNH56771HJG4.YXR5FS827LTF@linbit.com>
 <a662917a-e566-46b8-bb5b-33a6ceab3d43@kernel.dk>
In-Reply-To: <a662917a-e566-46b8-bb5b-33a6ceab3d43@kernel.dk>

On Thu Dec 10, 2026 at 4:36 PM CET, Jens Axboe wrote:
> On 12/10/26 8:01 AM, Christoph B=C3=B6hmwalder wrote:
>> On Sun Sep 27, 2026 at 4:20 PM CEST, Weiming Shi wrote:
>>> Packet lengths are decoded into an unsigned int, but
>>> ignore_remaining_packet() stores pi->size in an int.  Values above
>>> INT_MAX therefore become negative; min_t(int, ...) preserves the negati=
ve
>>> value and drbd_recv() converts it to size_t, allowing the receive to
>>> overrun the 4 KiB rbuf.
>>>
>>> Keep the remaining size unsigned and clamp it as an unsigned value so t=
hat
>>> each receive is bounded by DRBD_SOCKET_BUFFER_SIZE.
>>>
>>> A KASAN reproducer reported:
>>>
>>>   BUG: KASAN: slab-out-of-bounds in _copy_to_iter
>>>   Write of size 32672 at addr ffff888027129000 by task drbd_r_r0/5002
>>>   Call Trace:
>>>    _copy_to_iter lib/iov_iter.c:197
>>>    simple_copy_to_iter net/core/datagram.c:521
>>>    __skb_datagram_iter net/core/datagram.c:435
>>>    skb_copy_datagram_iter net/core/datagram.c:537
>>>    tcp_recvmsg_locked net/ipv4/tcp.c:2846
>>>    tcp_recvmsg net/ipv4/tcp.c:2949
>>>    inet_recvmsg net/ipv4/af_inet.c:896
>>>    sock_recvmsg net/socket.c:1159
>>>    drbd_recv_short drivers/block/drbd/drbd_receiver.c:322
>>>    drbd_recv drivers/block/drbd/drbd_receiver.c:331
>>>    config_unknown_volume drivers/block/drbd/drbd_receiver.c:3624
>>>    receive_SyncParam drivers/block/drbd/drbd_receiver.c:3671
>>>    drbd_receiver drivers/block/drbd/drbd_receiver.c:5366
>>>
>>> Fixes: 4a76b1612f35 ("drbd: Map from (connection, volume number) to dev=
ice in the receive handlers")
>>> Cc: stable@vger.kernel.org
>>> Reported-by: <co+4618907cccdeffa@bugs.sh>
>>> Assisted-by: LLM
>>> Signed-off-by: Weiming Shi <bestswngs@gmail.com>
>>> ---
>>=20
>> Looks correct, thanks.
>>=20
>> Reviewed-by: Christoph B=C3=B6hmwalder <christoph.boehmwalder@linbit.com=
>
>
> For this and others, I suggest you just pick them up and send them
> to me. As it stands, we're throwing conflicts with changes headed
> to 7.5 and the for-7.5/drbd branch.

Sure, we can also do that. Just following up on some old patches that
slipped through the cracks here, so some conflicts are expected.

I'll send them all to you in a single batch.

Thanks,
Christoph
