Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797674472;
	b=0D0KSO6+pxBDThEj7FoQAJpOiha0lng2F6ZL1yMesf7+1ZFgNSR4HGcSDEo96NyMRHMR
	 vp7LrNb+c637CBUt76yeRt991V4issLh0zIOkhAJQJldwlohHxPoV15CbqvjR2nYx3vWe
	 lkUUK5wnsTrVDgOxVPeWrrQ4+/NZnACwYdj9hKc67XmPkgMrDx0KUWeF3lWJV06bYIyot
	 Wn8vweuaYmwf78fk7LWLzfuc3QbQEJkFY8oGn7gy4/meCp1KG5h6wnGcB3QqcWCrCNO1n
	 9uTX1i6BMmhz335tjw98UDXHxzFBMmVFQ3j9eVUIP+TDMN//9jN064WJn574KF/Ru0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674472;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=z39stahqt+q3cA2/vKGG0zbDQTSlQtCPkrbgYw39iG0=;
	b=WM2PajbFG5ukC+G93qCdNrL9U9UWznT0mqH7XSHhfl03mR2Laxgv+1UgzqyGSP8P3Rzd
	 axazbZMiny7bM072TEgOeKMwbIJfRfNQ5VCJwApIJFT/WUJ0AV+MbaaxFM0zR07SWRTxj
	 nAaY3oUmkt26gomqyDvbDN7BSgoTYmzStP3j9FtUyXszHnLG/XB0Ngl3E+3QrgauvG8hB
	 HxAZImoMPIyyUQwEmaCoH13Aq5NvRYFm9U9wH/puhkZ1g5BzYFmF82r5nxxZw0LaPiHrD
	 0QNe5MdivrsjKC/L2ETpQaTtfR6z/TFptTTglfnY+ycUDiHXmo2QyV1VoojQDyjROVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Lxtu4tbv;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LzMYkekH;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E614D606A331
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 10:01:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E614D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Lxtu4tbv;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LzMYkekH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797674471;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=z39stahqt+q3cA2/vKGG0zbDQTSlQtCPkrbgYw39iG0=;
	b=Lxtu4tbv3KRXN5K+1m8e+eS1jKH3KKThxLnSTGG660zkODInwliOdRfo3CSg84cJXVQKws
	jPWWfL3/Mk9YNDOE6oT9VhQhfNEgsN7VNSOiRHCn3DPwXkUhHnP8MmihIcsNIbJBpJftiP
	WqKKbssdkM+HGodkZnDptUxJawlOByI=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-582-UrabSd9QMIezY54KaRFitw-1; Sat, 19 Dec 2026 10:01:07 +0000
X-MC-Unique: UrabSd9QMIezY54KaRFitw-1
X-Mimecast-MFC-AGG-ID: UrabSd9QMIezY54KaRFitw_1797674466
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4ecee62ec4eso1069550f8f.3
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 02:01:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797674466; x=1798279266; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z39stahqt+q3cA2/vKGG0zbDQTSlQtCPkrbgYw39iG0=;
        b=LzMYkekHM2mtAs+dWYns6QBHRnzIcZhcnBeXY9/hsEus+tOumU/Nx+bQczDGlbrvB3
         YDgj6vOevQNOLzNt6HK2D23Hi9tpvKNqvcb5haK6yVDhO3nXFmtl2TN/znNeLNOMwF8B
         bhKuZOgNr56YEbg/G4y3z74p+oIqWdlUApLqLRIwP+pfYsToOliRsCmyfhBx5W1W74aX
         Ppr9slpmPS+LLZJOidvjEA5Fa6GUutoT+hCfDFK7+53TSCH4Sv+qa3o4YQrpoNeShRSz
         ecGpQNReHT43odipgb4+raWLSD44CY2jihKi5SIkz83ObK+0EtpNCb4afSGpgFom58ey
         6ItA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797674466; x=1798279266;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z39stahqt+q3cA2/vKGG0zbDQTSlQtCPkrbgYw39iG0=;
        b=xDF1skAkyKq4hzMacK8Xl9iRfUBxvzLnNojz92GScww4QmNwunrcBzTsMOpLzzY32M
         JRzUmyIAAtPQp0pJ0N7El2OmfLC1PZ8UaJUhBxThNzmxfSYTYw1jiRLYRvsOGCsaOkSY
         AswWX1d64ZtNOpYv/r6PD8MWC63TicqduSliF3qtZka55QoBBCXhJnuBLOMcu7i/DUk0
         X3EHWJJf1YewkgZoy5rJiFryJIBVDr1PVidwKDKe0PwSbj0LiwYtl2uHqsQOtzXIV6yX
         m3ZW//EWgfJjNR9qvQRuxyk+i2RhWRtk+l8Ib6JuDmxumQu9Wux9bYSrb8jkicD8k48e
         4mTA==
X-Forwarded-Encrypted: i=1; AL+hErHtXwdiHiW/1I7HBJpiV0OTXyNQkKsXEow9HjUariDLoHAL6wjF/dk/LuDlNepbwMo1XoZt6Uk=@vger.kernel.org
X-Gm-Message-State: AB4q+uERa7OJEKl99ojosiDpcnuH0YnJuE8OrroPN51tj+zVTAGYdbYN
	7LlrbMaCi64ONviYNP2EyvNs94ECisIJi69yVEfqTpdHhP3nLeEtbpI2zandf6qNUW6WLRZPylG
	PCk0yiS4OWTHUQSqfHbTX0hFha6hvU5x41OyWD2dE00fvD91X3chhdcX6lg==
X-Gm-Gg: AZFdTZfQxwyXHRynvqsa42aKHYjQLO7MFR/WLFcDAyHfE0uLSu6A7mxIz7YoFsfM3yY
	fKlbw2R+R6zLifEw+8SvO2Ly/RXZ9jRsC3gE2LSF1vcT5//Ydz0qmfbVOa1K2Fpk6LW79Vq21XV
	Jty+dr+YIlBNuN7Uc1ojgfO7IfkNIOPHHwuzNh+LGB9r5apykv5N+PqkaiRG+4iaXMkqhEApDdP
	bb7nbD9BGV/Vp3cjf6W9VQYZHoDF2/poHlvQZEasensAXoLW1Mgg6iNLzzjMUw3LIDK2UAKHH9E
	RHmI/lfL21emsMfV6iXeseO5EdPUyXxKueflESrrMWh0FG8h0l+2Yjw9S7YZCJOQDRPne73OSj2
	PsLVCMDjQlNeU0gDvsJrBMYtrZ3IweGO+pRy/fpDbMguxLN16JjazCfYUxGPXJb53p6ithHEAmB
	GJX9OwQ9N8Kz5gdfWAW3Gp4CcfbPVg7oaTS+/YPEtohUPknl6drKkcmS0=
X-Received: by 2002:a05:600c:4f4d:b0:4bd:8348:62ab with SMTP id 5b1f17b1804b1-4bdb28c2766mr15839215e9.34.1797674465615;
        Sat, 19 Dec 2026 02:01:05 -0800 (PST)
X-Received: by 2002:a05:600c:4f4d:b0:4bd:8348:62ab with SMTP id 5b1f17b1804b1-4bdb28c2766mr15838555e9.34.1797674464821;
        Sat, 19 Dec 2026 02:01:04 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm57068035e9.14.2026.12.19.02.01.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 02:01:03 -0800 (PST)
Message-ID: <c8dfaec7-3cc4-4a68-ae92-2a029e75eef2@redhat.com>
Date: Sat, 19 Dec 2026 11:01:01 +0100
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
Subject: Re: [PATCH net] tcp: fix MD5 and AO payload hashing for frag_list
 skbs
To: =?UTF-8?B?SsOpcsOpbXkgSmVhbg==?= <Jeremy.Jean@oss.cyber.gouv.fr>,
 Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>
Cc: Kuniyuki Iwashima <kuniyu@google.com>,
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org, stable@vger.kernel.org
References: <20261213210632.140056-2-Jeremy.Jean@oss.cyber.gouv.fr>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261213210632.140056-2-Jeremy.Jean@oss.cyber.gouv.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/13/26 22:06, Jérémy Jean wrote:
> The TCP-MD5 and TCP-AO hash helpers are shared by IPv4 and IPv6. IPv6
> reassembly advances each fragment data pointer past the Fragment
> header, but does not update the child transport header. The helpers
> therefore hash the Fragment header and omit bytes at the end of each
> frag_list child.
> 
> The omitted payload bytes are not authenticated. An active attacker
> who can observe and inject packets can therefore modify them while
> reusing a valid TCP-MD5 digest or TCP-AO MAC, without knowing the
> key.
> 
> When no TCP header is being skipped, start hashing at skb->data.
> 
> Fixes: d7fd1b5747ff ("tcp: tcp_md5_hash_skb_data() frag_list handling")
> Fixes: 1e03d32bea8e ("net/tcp: Add TCP-AO sign to outgoing packets")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
> ---
>   net/ipv4/tcp.c    | 5 ++++-
>   net/ipv4/tcp_ao.c | 6 ++++--
>   2 files changed, 8 insertions(+), 3 deletions(-)
> 
> diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
> index 80de376..c81939b 100644
> --- a/net/ipv4/tcp.c
> +++ b/net/ipv4/tcp.c
> @@ -4894,13 +4894,16 @@ int tcp_getsockopt(struct sock *sk, int level, int optname, char __user *optval,
>   void tcp_md5_hash_skb_data(struct md5_ctx *ctx, const struct sk_buff *skb,
>   			   unsigned int header_len)
>   {
> +	const u8 *data = skb->data;
>   	const unsigned int head_data_len = skb_headlen(skb) > header_len ?
>   					   skb_headlen(skb) - header_len : 0;
>   	const struct skb_shared_info *shi = skb_shinfo(skb);
>   	struct sk_buff *frag_iter;
>   	unsigned int i;

Minor nit: please respect the reverse christmas tree order above.

/P


