Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179831;
	b=WIQy9ElJ+WUBgH21NtBR/B3ebapT/dhly9aclk5s3IAQmR6F1KtIFlWTFpIvjj5WnQZk
	 OhUaBZfwyACGDW02VHAUZpvygaNjPWEoC9+VBhxT4rdZXPE2E1ZES+k1HOy7lOcBU/jIo
	 yN2x9CI6hRFFK5uea5a0GmUSwQnw4ElLTn6KlbWwshA3dLplakXHF/R/hCe9iYELbpriB
	 LsHeiayw3Xk53oRzOjDHJ+eLprZahHhdk8myUYsArl7iit3QQWXKyB+gLNtCHePAjFfhV
	 orxSqjJwHEzf8CAE1ovxyjKEuJyGYEyvnJNXwKnjPzDROAw2qGt7vfd6JBGzN0l5Nvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179831;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=k16pZ73xoAEE2mKRqa2xlgdH+LLrsHoz3tHixSYWqUI=;
	b=1GNpujORTyJ7Axuasfyxn+VRYK+eJir+7BRb+HdEfSN3WxWXqkXqq0TDlslDkkoWKRFb
	 Wc7Dq93JEmxNm0xY5Irz5OHnivNzbqCDCGvJ87i/ldk/+s03Bnu4OMucWU+RDWd0++ROn
	 sU5D5JiSn8t/5AqFsmKBN8mK1Ewjjcas5Fm0yEX3CgYcUhGFwK0/kajo01jcvxM/ksiyx
	 cjyPZFipD11GQ7GAWhI2h4+NswewJCzMXX2CDu379YjdgUzMUSQZKjWqbnFjG9i41D47E
	 SxfEBB5behvFY70sM59MHXzgRFFM1dDX26yecsoz/s523lPUDJs+i1R53RWBs27TKuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bz+gz1rA;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KF8ifTzS;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C90F6606A327
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 16:37:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C90F6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bz+gz1rA;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KF8ifTzS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797179829;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=k16pZ73xoAEE2mKRqa2xlgdH+LLrsHoz3tHixSYWqUI=;
	b=bz+gz1rAF5bJTIUCh5TlAuVDwH4EVqiSgx/ryTJ0ny3yM9lg985K0CY2ySeILWShP95gP9
	1z/sz9YwT5NK8Yk+NUMuR8tcH0acpHtre15IZLAZzD93KHBfsq1cnWBKkCqtIIHlT3Ret7
	FozRn2R8SXO5at2kte9pAJEN23Hu8WI=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-644-3LDNsirJP4K-3VaAbD_Wag-1; Sun, 13 Dec 2026 16:37:08 +0000
X-MC-Unique: 3LDNsirJP4K-3VaAbD_Wag-1
X-Mimecast-MFC-AGG-ID: 3LDNsirJP4K-3VaAbD_Wag_1797179827
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48e0af48c18so1834241f8f.2
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 08:37:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797179827; x=1797784627; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k16pZ73xoAEE2mKRqa2xlgdH+LLrsHoz3tHixSYWqUI=;
        b=KF8ifTzSsKyLe8cRpGxKJwTcKMe7Z9iyRtxiFGeAjEJsjONiWfL2ROtnvr/hBGO6Wc
         XNC93639GIPGKpUXS7VI7kE1ckPn+q870UKPnYQiXygTZdfOilWp5tSRGqkH0Pqy3AYV
         ErZZSuQXK8tL9iPidRGa1Tqr1HibAIbVu+7MFMbElk6r91mv8YIGJ7jF+1dY6pmlNLAo
         MKPx5U5qJxtwP8SPjVyTJDqSkKyYneZDabtX/1RZI/LfEINhcWQd13EnB/Ksw+7Ne9TU
         AzSFTHraGnMGapT2yeZgOydCjv2EJRT+UOiwpNvi7aO779uoAFcjEuC2yzcnz1kNNK/v
         3XIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797179827; x=1797784627;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k16pZ73xoAEE2mKRqa2xlgdH+LLrsHoz3tHixSYWqUI=;
        b=ZufXmUdHsY2hr6IY6svHOwnRpuLdZxYTglN5zctSInmQNNvY5wRmoKX9dDG16VGKp6
         So9aCagWZWZ+k/sSSOdVmiBzkcPi3V/p1COHigAOKdCxEMSqSY8ENCmE4cAUKgfzvhCY
         b00PI3dcUQzubpUNq4WIdFzIJeM2Ud19kn3MeSan6LrVfaZjJmcZDIXSO5IB7qpFY4Tf
         mgsWwjONhlE8zrd8wujcZKThuiE/o6pTKgVpP37BzY8y/IBJHr9Q3y2G+IR5KOV4gdTw
         1DtI5bcAHipz5RaxhWOmCqSUEdkqvz0OsQQEn2HFVU+cIGWajWbaA5WHY+0iIzLzUpDs
         2/fA==
X-Gm-Message-State: APuU4Z+QbXv1uTifVxDAfH7gwoMS6uemahLZ1kKTl4Uo8ds7NjC8jwZY
	BdryzYm/YMk4YT/N/MMa0Hs8Wd6IR/z+kcIBjmpstx4aEUrvhTw+ubJu88Xp4yzhDTbS8SiHwtA
	8gbRQ42IjdS0PyLGqpUIDwor+Fr8PGCsjdUC5kuzqD7KLjix8OM7T3vaqOw==
X-Gm-Gg: AZFdTZdNXhh9z94ga2Hy5nskN2QsMFQG48+RwrL4ieRl2bvzBJWRHb2V+rbgNnz4Ggv
	lE0VYjLa00fCGuyzNUzQ2NXbEmAMHMT2QWxIdk6AxHegjKwTcIaWrKR0+QVnPfwnxUQjFov4aje
	jqcCApk5Jyfoja17BiRwbg+mhBlxHolougxTabAnf5uMHT/iYGS5raPy092fqs1XVo+O2Qtg8jh
	ggCV1jNnXXFwC92/yyPguWm5/RLHN7NXwNvMMHeS6hIwBfw4CteIgxlKFu2V0ujuFtfXuQHzR4a
	f43udKM4bt0ZOzYMqBe4Oe7HnizIftnEKHZJb9l7kOwEpJpOL0pTZOyY3IYUH2N/On9USX1NyVs
	oIXvQhITe7LtQm0FNqUZw5jKsoe/5Ac//mTteJO4wIYtMD25rNCcKvlmLxZGWLEf8uh7Qj8OO4T
	3VYkAUMhZs6l2lwVtWTpNdgmNTDJIF/T42UNBxZiBBg6Qg
X-Received: by 2002:a05:600c:3ba4:b0:4bb:e561:dda2 with SMTP id 5b1f17b1804b1-4bc368a9cf0mr81511175e9.23.1797179826853;
        Sun, 13 Dec 2026 08:37:06 -0800 (PST)
X-Received: by 2002:a05:600c:3ba4:b0:4bb:e561:dda2 with SMTP id 5b1f17b1804b1-4bc368a9cf0mr81510865e9.23.1797179826479;
        Sun, 13 Dec 2026 08:37:06 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a781f4asm197213795e9.6.2026.12.13.08.37.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 08:37:06 -0800 (PST)
Message-ID: <e15d0bfd-cda5-4ddd-ad15-56cf36f0c865@redhat.com>
Date: Sun, 13 Dec 2026 17:37:05 +0100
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
Subject: Re: [PATCH] net: arcnet: fix packet length calculations in
 capmode/rfc1051/rfc1201
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>, netdev@vger.kernel.org
Cc: stable@vger.kernel.org, Michael Grzeschik <mgr@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>
References: <20261205220304.399676-1-enelsonmoore@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261205220304.399676-1-enelsonmoore@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/5/26 23:02, Ethan Nelson-Moore wrote:
> Two off-by-one bugs in packet length calculations were fixed in
> arc-rawmode.c by commit 52edc17f94f7 ("bugfixes and new hardware
> support for arcnet driver").
> 
>  From its commit message:
> 
>        rx():
>        - Fixed error in received packet lengths; 256 byte packets were
>          being received as 257 bytes packets.
> 
>        prepare_tx():
>        - Fixed error in transmit length calcs; 257 byte packets were being
>          transmitted as 260 byte packets.
> 
> However, these fixes were never applied to the other protocol drivers.
> Do so.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
> ---
>   drivers/net/arcnet/capmode.c | 4 ++--
>   drivers/net/arcnet/rfc1051.c | 4 ++--
>   drivers/net/arcnet/rfc1201.c | 4 ++--
>   3 files changed, 6 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/net/arcnet/capmode.c b/drivers/net/arcnet/capmode.c
> index 7a0a79973769..b566313dc87e 100644
> --- a/drivers/net/arcnet/capmode.c
> +++ b/drivers/net/arcnet/capmode.c
> @@ -51,7 +51,7 @@ static void rx(struct net_device *dev, int bufnum,
>   	arc_printk(D_DURING, dev, "it's a raw(cap) packet (length=%d)\n",
>   		   length);
>   
> -	if (length >= MinTU)
> +	if (length > MTU)

Sashiko feedback looks legit. Additionally you should also explain the
variable change above.

/P
