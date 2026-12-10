Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916974;
	b=ONjhSSVOL0bAgLFUUtMX5vyBLknOWQmzmNp3l9jME0/Be5DgQHMD0GaLjj+Qyasyv6mj
	 XXKoJfMelfybsNS2YYy3+MJO0TWLAfVk5p2OENj2q4NPxYD/sJVncHJdlGz5Dy1E68NM4
	 fsUEGjs+wMsh3OLh9ABhxNLCpUzKMYKRyp1ZvkJhJomZ2EmYy+72GGs4tLbtZgtnOI81T
	 /C9CWjtIVtIbzMCCrbgZbwbgFG4UTbsaKVyC5+vzPlBl2bhXKD8ZlyKm1kF8cQTw0tT9Q
	 2NP/2BuySV5tczjthu49Cz5Ri/ETEcNSvqtcqNe56eC4P9wCXjcfQuufa0MX3+bHSDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1GtebHNPq02LxHVs1+pq+rrmtrK1pytrk1BTDdOxtHo=;
	b=ysOMgdB39GXXRxLsWcaU1AR7PXs86FYEc93fblr1boK16g2iS9+z5ZO3pUWArA60FXOn
	 8l8bpRCaMPTMS5pcIFs9HUxI3xlBHwZrxkGY+QIl//436IFAMkIG5MXaTmXcBtyj6ai3I
	 tW0HIyBYnrPI8zlpj2IA1Ra4hbllbK/GY3BOyLARR0U0XiQvE9186cTGVX4rfrvA+yh5m
	 ABL96gs9ydq4fJyQldfWVQ0y/n5cvVd732GXdP9HxR4j25uLgkVIC/ZKthAF9fDdIDQV4
	 97TyTPUCH6IUC16rlonyyi3i2ALEL3MbjDz9Wyaf6LUJ3JSSe9jTjds8YKtkdHJCyTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UnT53Nzp;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62DEB606A325
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:36:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62DEB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UnT53Nzp
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38692f62b22so4353002eec.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 07:36:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796916972; x=1797521772; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1GtebHNPq02LxHVs1+pq+rrmtrK1pytrk1BTDdOxtHo=;
        b=UnT53Nzp1pYqSTDfegv0VmXCSKy/kL9lzOXyDOu4Qs8NEV8GJxfI05c6QzfRPASI7T
         OdDzGj45f3AaSRZTuYPFUcruCU0CDWXWXcsFacJG38U/8eWQYIr1bd60yrm7ZTJdgNfz
         Y9eZ4IQdz1vzK+ZTQKByr1LhlUvC32RNwp0R6Px0E8Z3XSURw7g6Ym9m5jeH4CMKE5MG
         IFX3YP5JG7H0C6sGB4+Ezh29+ZRhZ9V2XIUyswr1YjUvXhtk8BB5b45kcLTbpdH5GqX4
         rjlx6WLRG1EznG6Plg+JkBzcHpyvKvO8klKnlEF/EMyNFzC3A3OVaFoNExQZiZpyE3Ir
         3low==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916972; x=1797521772;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1GtebHNPq02LxHVs1+pq+rrmtrK1pytrk1BTDdOxtHo=;
        b=OceN2iDwMk5mGEpkSmB9c6IkF23P4XjGC7VU0V6ucHtgj2yaJSCFPudhbvRQECK5cH
         lnAMpzy0bSzpphc96wfkYV0v7HVpt0hPOUkZ6ReeXVgIff1z3zgfyBt5tNjsvGcldUVm
         FlYfU+Nwaarw9wxSJl/XYfCufio0oQf8itQOuCHz193OCxKg1wtaWIx/pZGCycavW6Jx
         /oI6ofzjljtTFDQYBrIi7UxF+XBiZpLZsHZs2eAU+asiS80JMtWquiIlf0K8ZOqfZKvG
         45Z6xAHlyN43iH7KdMAvZ7QC/ouuIUg0yMeA7r2NuF9AJ14gplAqfJUEM5fCmJnOhoqN
         7IPw==
X-Forwarded-Encrypted: i=1; AL+hErHFKF5TN75neCKgeOEwzolwGrWYUUgOJ0lebZwBGZ0BFB6eL+so2DPQhX4LGt0tC2pQ+bTd3ek=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5LMCm7GpXhBm4oJ+1WZRJ0+YKx1uD/vRpUEiphxLX7hvyr/TI
	jHnllb/Ekl48/9SEP1tFmmYGCei+sWzfCy+IinMZVdRMyBvmoUoEDnZ3/JKS+ju+OqM=
X-Gm-Gg: AZFdTZdJi4IBRZtfEWNwBJfQ2mxOYcrELLn2YLs7sZQ0r2z73rutXBoF+kveFqBGB01
	8hOhT9QmzVWF5fnO2V/1accCAqYW7f2WgCMwWd8Sq4dSXYz1cAzudtkQMkFL0nZDTGz/cim1Gc5
	PtBaRKa0UrRLOKXZgcc7besqHlBFqmti0q7c0wi49lQnEhyk1QIZM27tNmLnTRfGqgPR/EA+JlH
	fa/iIognCelY3Sia423eYtKngAUrk6K9ObpLmDwnbrLe2hQFKJlQpEE3QWEzyvQl6JC8IgRmDF6
	bVdoY4/EB13hhT1TOhDgPK3fR7cENjap2HqDKTIaZsZdBehhtI+CD7nhh9NuPDubPBIzywkqPSg
	XG1yQxQBrcuTx5xaHOxu6SrVJIPzIrvjUeYAHyBQzHO3KIrdlBjplTHrb0CspVQVWnKNGp7koTA
	y9EcKrDGa0TLZO1+6PsJ/Qi2ZiL6HCYlfVbagho3Yvg6kv070emw7rodiqA3ju6xewCat+aAi3r
	XzSKLpJFFgBvRkEgij5r+hDzilX/TsDOPFTYXO5bk0hvBaS+g7Jasqa3mt6N8KzUHeFCpwgXfCM
	aT5aLWRvdUwOqdr9TMnRQ549RrMFCNSmOvfk2WpE6e99dVj/oGSzxU8CMaUfaz5pBKQZqdFFwLH
	KqMl0L1uL8atbQLkszOQPaDrB8DsGuEFso2xypwlbRGH0E94a
X-Received: by 2002:a05:7301:1b:b0:35d:4185:5395 with SMTP id 5a478bee46e88-389bc52324cmr6299447eec.16.1796916972412;
        Thu, 10 Dec 2026 07:36:12 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef98d97sm21491037eec.18.2026.12.10.07.36.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:36:11 -0800 (PST)
Message-ID: <a662917a-e566-46b8-bb5b-33a6ceab3d43@kernel.dk>
Date: Thu, 10 Dec 2026 08:36:11 -0700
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
Subject: Re: [PATCH] drbd: keep discarded packet size unsigned
To: =?UTF-8?Q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
 Weiming Shi <bestswngs@gmail.com>,
 Philipp Reisner <philipp.reisner@linbit.com>,
 Lars Ellenberg <lars.ellenberg@linbit.com>
Cc: drbd-dev@lists.linbit.com, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org, co+4618907cccdeffa@bugs.sh,
 Xiang Mei <xmei5@asu.edu>, stable@vger.kernel.org
References: <20260927142033.297349-2-bestswngs@gmail.com>
 <DNH56771HJG4.YXR5FS827LTF@linbit.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <DNH56771HJG4.YXR5FS827LTF@linbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/10/26 8:01 AM, Christoph Böhmwalder wrote:
> On Sun Sep 27, 2026 at 4:20 PM CEST, Weiming Shi wrote:
>> Packet lengths are decoded into an unsigned int, but
>> ignore_remaining_packet() stores pi->size in an int.  Values above
>> INT_MAX therefore become negative; min_t(int, ...) preserves the negative
>> value and drbd_recv() converts it to size_t, allowing the receive to
>> overrun the 4 KiB rbuf.
>>
>> Keep the remaining size unsigned and clamp it as an unsigned value so that
>> each receive is bounded by DRBD_SOCKET_BUFFER_SIZE.
>>
>> A KASAN reproducer reported:
>>
>>   BUG: KASAN: slab-out-of-bounds in _copy_to_iter
>>   Write of size 32672 at addr ffff888027129000 by task drbd_r_r0/5002
>>   Call Trace:
>>    _copy_to_iter lib/iov_iter.c:197
>>    simple_copy_to_iter net/core/datagram.c:521
>>    __skb_datagram_iter net/core/datagram.c:435
>>    skb_copy_datagram_iter net/core/datagram.c:537
>>    tcp_recvmsg_locked net/ipv4/tcp.c:2846
>>    tcp_recvmsg net/ipv4/tcp.c:2949
>>    inet_recvmsg net/ipv4/af_inet.c:896
>>    sock_recvmsg net/socket.c:1159
>>    drbd_recv_short drivers/block/drbd/drbd_receiver.c:322
>>    drbd_recv drivers/block/drbd/drbd_receiver.c:331
>>    config_unknown_volume drivers/block/drbd/drbd_receiver.c:3624
>>    receive_SyncParam drivers/block/drbd/drbd_receiver.c:3671
>>    drbd_receiver drivers/block/drbd/drbd_receiver.c:5366
>>
>> Fixes: 4a76b1612f35 ("drbd: Map from (connection, volume number) to device in the receive handlers")
>> Cc: stable@vger.kernel.org
>> Reported-by: <co+4618907cccdeffa@bugs.sh>
>> Assisted-by: LLM
>> Signed-off-by: Weiming Shi <bestswngs@gmail.com>
>> ---
> 
> Looks correct, thanks.
> 
> Reviewed-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>

For this and others, I suggest you just pick them up and send them
to me. As it stands, we're throwing conflicts with changes headed
to 7.5 and the for-7.5/drbd branch.

-- 
Jens Axboe

