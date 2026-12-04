Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383923;
	b=1bslHKOTXxNPvIUDPzfT/iP257redmYsH25nuTsgA/cnEFR3IZWUNn0QPyV38PIZCOo9
	 LxK5unAGn7fe0mhHimAjx9ZcX3XjsZkVsT1w1dTHzM2k+cxurvzSH5v9pSlTjdZOQpHEh
	 mw3Rr6MwhhKsldqPQM1dLS03wun2jnE4LeTP5087aUCGuqvUhDeKEfNuIlfoQaZY7idJG
	 p99+11Oj4ODT3sanI5OSvLlBxJxvvEuf4P9nGPC1R+BeV+D3oF7a5m2THp1dMzuLZqe51
	 vwFBb0THP1Q3tand5px/WT1opxfQwBygrY5f57QcNl+XePk7HkOTMkTan/rInyF6Oxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383923;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=A8/8xCkTzLHGU4WSktH7WYq1We0n5pcfp2I67KP5uJg=;
	b=Fx1ljOGm/c0LNRKGV44dOX2NZuaH2yarEz7qkeWEGZ1v1htyjMjri2c7tay5sub4BzX1
	 qQMC3bFfE05X1bRIsbXlvzFwDflX1W2Yu6rkadvjQ60txoJOP2NL/yPsmpSsgBKTTPMsZ
	 VEdiDNQ+ifKxMNsPb8LFXsyXZqva3JrSQ8v0Ewmk8cMORuUQMd9wzrH7lR/ZhNBjOxiY+
	 nb/MAWKYTN6cN2Eolhia9m7ey6R2ZlgOsg+GfNisHeuHks3wHs4mqTyej7QhBdL0soF7I
	 wCnCqKvwLdqokaRMwxRUGoFH+vIMYZY5ji6IkksmCbgkpzdawMEtRY+twjpT9idHZBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Xl/PXQvq";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gY+ZoAKP;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44438606D58E
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 11:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44438606D58E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Xl/PXQvq;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gY+ZoAKP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796383922;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=A8/8xCkTzLHGU4WSktH7WYq1We0n5pcfp2I67KP5uJg=;
	b=Xl/PXQvqwsWBofxfv3j0HMGAQEtjXYFb9XG13nLz5mlS+EzDa7HM+FjgH5UDuIfZdz5urR
	LwvEMbH1A3IW11R9T+9wb1SBj426wjXyti6ms40pcPxIN+Std90UIybT29G8lZd1BgTuQM
	PXhHsQ0VKElbHJ65VecXOUouqcRH13k=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-592-HttiuVBSOjqYuydbD99BTA-1; Fri, 4 Dec 2026 11:32:01 +0000
X-MC-Unique: HttiuVBSOjqYuydbD99BTA-1
X-Mimecast-MFC-AGG-ID: HttiuVBSOjqYuydbD99BTA_1796383920
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4beee84c431so619579f8f.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 03:32:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796383920; x=1796988720; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A8/8xCkTzLHGU4WSktH7WYq1We0n5pcfp2I67KP5uJg=;
        b=gY+ZoAKPNjNCvMFmRPu/yjXwQD/Ro7uqesM5vlRGyl683DAz1RfsG94DVV9CQu3ZKE
         FFRTkNnTQ1BAtIC2xsLJXz1pat1oooQPPPhpYegp5d0bkO+3YtVp7udawxUAxmv5FGQu
         AiU96k4b8J5XL0nsYKu+tKmgr5gLloBoJetT5OWb+1slPzjP7EadQt5fz8jwfeXBY04r
         67MN6CM0WossxbtZzLwaNnHy9CxqdUpUSPTN5mpQ3qI/P08augRICPz6nBG4WcMjdW1f
         XMYVMHhONYb2wNEvKSneLTwvwuAPX//oUN2TYM34ffWWVIw3JN32r9CjsmxwSFt7uobH
         S4cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383920; x=1796988720;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A8/8xCkTzLHGU4WSktH7WYq1We0n5pcfp2I67KP5uJg=;
        b=L6NToYwr6jeEX3DtyDuKgHcn7e7FSc5w21xiHTHdyAnE+Kfmoi+CALwHSHHfHzkR29
         P0EojjXgaFCZo8Qb841XlPCEw9B4AJMUihwLNiBdOA7y4VG2Yd2vM5kKW4e3v1bRlK3U
         GvsP90/gnSliWMA69DJNR7sGaOwBTnSKZbuSVU3t5oglj7ovqZr0t1aztP5lPp+gQq26
         DNoA+0i9/zan7LxHg76DTP7Dv360mpI1CiDFJwX4tlJ0cdydfQL4J/oTJjFbxhsGPzbi
         WV6xAcsaXFPQXB0+tlEsV9xaxD6IUKeShbTtDD3j1Kg6JxtoZ9V2XY+M5ECeIhf2/rds
         8Wlw==
X-Forwarded-Encrypted: i=1; AL+hErHYXs3VRQNcsS4mTvf/ERW2KzPTWZqvDaafeWBE7XNeQ/gSo+t9dHuuEcG5QxnkIfpe22MiONM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8s2Jr2WI/SG4t9UMP6iV3glmPEKLcCRY6ShtWoAPAas4SfP9Q1
	pcvgACZiKWAVozYnHEfK/i8vZ8kfOAdqD07Kzp6ydjX8iscgLyJ4/slu89XY0rbqZM3zXkvQuZc
	B4rD1vR7E1VlFZ11WbM1BFiNCal9y8TbgsAD1gCEwAAUC+4nnKDNDuzUUwQ==
X-Gm-Gg: AZFdTZdj9Zfw1ti93Bfw0IoASsSlo7t2oTH/A9ZGCJystXZDKtc9rEmk6c+PYw6X2Aa
	VEDjLnqB2FZpKyUt6qiajsLEbv5KWZcQfMEgSVF0+EMIHibmGF89Im5Dkwuc3W0DbiUoRVDjX+4
	fxmb25LUylJxn0XfaoQB5RqEA926mu72idcwwYtnBJ1886t+1EVtB1jun1A/ObMw/mJxs0qLdFK
	cDCMgKF1YiGKswKdioAkxfRqUiXTlD5DUzr9pSyZiiXbnI1yFNB3X23ASSDPbB8OTI5ZYta7zmG
	ZbPg6fjnvblE70PyzrXvS99swnXgWATFJv0vMGUCiQXeTsIBhsDBv9rOxf4fAvR/rDpjaJdIv+P
	hUAJVQ9mtn1qdaWJYisWSsUBDfVuADOfjKgqk/utvJGhWkV7OCwBCt5v7m4pA6Qa1V5dVVuJQnh
	0fYywgTDCnzc5XdLUHxnWcoSpgqsn95y+urdcc69h75JE=
X-Received: by 2002:a05:6000:4209:b0:4d1:3fc4:c6cc with SMTP id ffacd0b85a97d-4d1ea3be936mr4030021f8f.15.1796383919655;
        Fri, 04 Dec 2026 03:31:59 -0800 (PST)
X-Received: by 2002:a05:6000:4209:b0:4d1:3fc4:c6cc with SMTP id ffacd0b85a97d-4d1ea3be936mr4029973f8f.15.1796383919243;
        Fri, 04 Dec 2026 03:31:59 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174fe6fbcsm4745646f8f.58.2026.12.04.03.31.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:31:58 -0800 (PST)
Message-ID: <b8d8c7ff-1847-4f8b-8219-5f7d34560f7e@redhat.com>
Date: Fri, 4 Dec 2026 12:31:57 +0100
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
Subject: Re: [PATCH net] bonding: check slave xdp_features in bond_xdp_xmit
To: Hangbin Liu <hangbin.liu@linux.dev>, Jay Vosburgh <jv@jvosburgh.net>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, Jussi Maki <joamaki@gmail.com>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org, stable@vger.kernel.org
References: <20261127-bond_xdp_xmit-v1-1-c2a7b622b95d@kylinos.cn>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261127-bond_xdp_xmit-v1-1-c2a7b622b95d@kylinos.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/27/26 04:08, Hangbin Liu wrote:
> From: Hangbin Liu <liuhangbin@kylinos.cn>
> 
> bond_xdp_xmit() may select a slave that bond_enslave() made visible
> before bond_xdp_set_features() republished the bond's xdp_features.
> Frames enqueued in that window pass __xdp_enqueue()'s bond-level
> checks, and the bulk-queue flush later calls bond_xdp_xmit() without
> rechecking anything. The selected slave may be unable to transmit
> XDP frames:
> 
>    - NETDEV_XDP_ACT_NDO_XMIT appears only once the driver's XDP TX
>      queues are up.
>    - a linear-only slave receives multi-buffer frames enqueued while
>      the bond still advertised NETDEV_XDP_ACT_NDO_XMIT_SG.
>    - with no bond->xdp_prog, bond_enslave() skips the capability
>      check: a slave without XDP joins while the bond still
>      advertises NETDEV_XDP_ACT_NDO_XMIT (built from the other
>      slaves; __xdp_enqueue() never looks at dev->xdp_prog) and
>      bond_xdp_set_features() drops the flag only afterwards.
> 
> Apply the __xdp_enqueue() contract to the selected slave at xmit
> time: require NETDEV_XDP_ACT_NDO_XMIT and, for fragmented frames,
> NETDEV_XDP_ACT_NDO_XMIT_SG, failing with -ENXIO otherwise (the
> caller frees the frames).
> 
> Fixes: 9e2ee5c7e7c3 ("net, bonding: Add XDP support to the bonding driver")
> Cc: stable@vger.kernel.org # b9d460c92455 ("bpf: devmap: check XDP features in __xdp_enqueue routine")
> Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>
Given the 'broken from day-1' status, and the mostly theoretical
nature of the issue, I think this is net-next material.

/P
