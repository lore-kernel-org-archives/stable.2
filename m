Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617976;
	b=3ShBocjSyEh+sqipLHHelTBdJ1gnyowwHDL+5CXmqVVdmmCEr7UvIjbYCFxlKAh+vQA0
	 EOgqu8EVZO/hyn0RbWInKyLijuAG6Zntym880Vrx9GFhwfRrxj4z7RUvimKJ2ULhK1MFr
	 17C0ALEgmI+kfcCLi0H8CWHeMiTL54PJuV5mY4nRGravjDLDn6MOFDXxLS/aNSkIN92Rl
	 hjHpeQOMKCBAsU+Umcic1dD1ZozdoJL+jN2+Hq1IMX1zoUDzmOtdD6e6gdXa2pdE9f9P6
	 guyBMG2I41C51wlPRO4O9gUzX492fL78l26OFkXlmUwv1OsIm8OsmbzrF7AY5000u8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=i/8ZHIm9FoETjkCww44pkFnEfaqG9uUF5x0ZzECRHGA=;
	b=KMIXwZ3M/oq7KbK9ULb3VQxIjjVn/7VRZFNzq1SbKO6/TsTEva4yuS7P84ZK0RQxIw5/
	 cX1q8YWGCDeqd/RhpH9l4bhTqdOizZjCyO3nidSxBbqkRcgU0yTjfxCFcPl3awgZCrr+p
	 WG6lFqefjzZDRxqVis4mYdWaEiJY1rtteU26+YgQCg/WAGdsSPiMMPsiOvp/EudwxLwyr
	 JMwFBajRH7put7y/SvKHHovoAKIZpIRu0rqQPjIAfIwCE4dRPElJ657M5OAIfbENecA00
	 T/nfXWv5lniyUhRkaKErsEsDjaRoHjv+ynfhQ6XpcMNo/pjnqybM80hH52CB/ILOaEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=cutsKcTV;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A33B7606A31F
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 04:32:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A33B7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=cutsKcTV
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b5e1644e2fso1095354a91.2
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 20:32:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796617975; x=1797222775; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i/8ZHIm9FoETjkCww44pkFnEfaqG9uUF5x0ZzECRHGA=;
        b=cutsKcTV6PeaicDyOWejpLGTdjMp8tr2P6VE7Svhdxji95vHmrp06RtCdPIJ0B/ZSd
         e0dOY/W7LxdGZKsR27KqmMwePVV/DTeLFsSrRFR/kVh5/nj+rb7hRFPxhAOOuPFNxqUD
         8TJM5PfkE/d1ua2Q5DJyQXNprI82XGY15St8ZPNnHWFHww69Up8NUE08OMl64lRQ8tJ4
         wp/HStP/Q+NsdDQRJyWpZde+wprAcqZC8qWT392/IAYWsHles7f2u4okduxZK/VjUNVS
         ZZOnqRjzSPxencrktNichGKpG5hqHqXi5LVZcSP7ZauLcev+vwl6HKd5sbZvgp4RsMvR
         lggQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617975; x=1797222775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i/8ZHIm9FoETjkCww44pkFnEfaqG9uUF5x0ZzECRHGA=;
        b=1LRZM8Z6dpYllB8SDNYRfQSr02ZyksowUUR1c3+ZFDeboRzoZyp5ybp2IZBCHCMncV
         SyR5UdbEs1uI4U3Gnx/D/zr5h1zPD/8FP5lruruRhNRuS6VwhDqeqHBgZzBDLPGfgUGC
         Df1mZPrXglkvHjVgUJotu3iP28HU2R00sg299mPfLxWQfrRkOqtIG9d9+ixVkxZmtDew
         XB16HwlNcGTT9UYa0OAukDYnLyUGdbiPKxqFs0CtTLBlImo3picCwOb5qNi7b2PDFGmB
         kqUASHkz01qMaYyVR5/J0jVkp89nfdADWCN1NnRRR6ASvVt0kMJb415a0IdsGp3vFvzg
         8/BA==
X-Forwarded-Encrypted: i=1; AL+hErGljqDBldnr7DfKgK6EgskczK+Klvsx+wI22D1rOo1WZtWLyNo1ZXAAs3uQucL/mCZXQRrRJ/k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdjCjMXoSrjNWaY/btn0epdx8eTFbh9CIoEpgbf/Nxwe6NKTSb
	TWqLwQwy3b+7P5GRnE6Y6LjXiaiUCNDFWtnDLPHH8ihmAf3fN0Zx4iKKP2xsvgIflMA1vuY14Zq
	i7uJaDr87oGdXQRjuI4Z2+oyZva1jiXnG+IqU5XP4zpZJzW7C1B4p
X-Gm-Gg: AZFdTZed17MeTZgaZ13Rli8Nj5Dd1SHMfq3p7KR03CEz5os7UjHnct4IH7JARf0EFBc
	b6cO6E9LJycmEks5r/TwivFQBSS/BitaRZbuNPBZwvlDrWY2X8iH1RiUPByEUIp4Ro7N7CmNI8j
	PYBiJawL712Ekyba3gKVu6n4ReaTQHRvB5dTkHEvU57O9nOD1wMePqqitz932uX0p9YrzSrVAq5
	lyjcMAoVPJ/jTymiQNDZzk3nXTvnDhilGMfq4cjBf1syZwwnHMUazkJJz+IidljkFKJXNbVq3Z/
	3OwAMBS9+nVzMrP242FBhjMz0m5QdU1SCq/YnmXnFbBzi8Hrn6IqB0kTPy752bBuEl494VKYN0n
	vzGhHRl5FK9V9nN+7MqqSMAyGw6w=
X-Received: by 2002:a17:90b:2804:b0:3b4:1877:8d35 with SMTP id 98e67ed59e1d1-3b5e063d909mr8929952a91.52.1796617974849;
        Sun, 06 Dec 2026 20:32:54 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b616ce05fdsm2484643a91.5.2026.12.06.20.32.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 20:32:54 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: netdev-bot+sashiko@kernel.org
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH ipsec 1/3] xfrm: iptfs: don't let the inner MTU wrap around
Date: Sun,  6 Dec 2026 21:32:54 -0700
Message-ID: <6ba19831-fe37-40f2-adf5-15b071c58025@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <179601434170.3146.9884657168587090352@kernel.org>
References: <10ceac4a-a93a-4ed9-9ea5-356c931664fe@mid.andrii.net> <179601434170.3146.9884657168587090352@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Sashiko (netdev AI review) wrote:
> Only iptfs_get_inner_mtu() raises the new 0 return value to 1.
> iptfs_get_cur_pmtu() is the other caller, and it passes the raw value
> through:
[...]
> Would this put an MTU of 0 in the ICMP FRAG_NEEDED and PKT_TOOBIG
> messages and in the socket error queue? For the same SA,
> xfrm_state_mtu() reports 1.
[...]
> The packets are dropped either way, so only the reported value differs.
> Should iptfs_get_cur_pmtu() or iptfs_is_too_big() use the same "?: 1"
> floor so both paths report the same MTU?

Yes. With dont-frag and an outer MTU that leaves no room for data,
iptfs_output_collect() hands the 0 to iptfs_is_too_big(), which reports
it, while the get_inner_mtu callback gives 1 for the same SA. In v2
iptfs_is_too_big() reports the same floor. iptfs_get_cur_pmtu() has to
keep returning 0: without dont-frag, iptfs_output_queued() drops only
on the 0.

> This isn't a bug, but the kernel-doc above iptfs_get_inner_mtu() still
> says:
>
>  * Return: Correct MTU taking in to account the encap overhead.
>
> The function now also returns 1 when the outer MTU can't carry any data.

Right, v2 will say so.

Andrii Tereshchenko
