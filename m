Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613596;
	b=BHz4RnoJNlCAClNJTnKn41yjBf0fJolSMmSUHN2x1fF+94RX5IvUUGT4MY7TaUEqBd/e
	 hDi30FJwPUC7K7aghXmbFf7Yid39SIL8mcmffMnYncmLcmCudCuG0h4DBIPTL3SNPLfhc
	 D0OshmvR8BSdmF7Fs8elY55A1b0FbTUSzZNbJy4ofkxTsiw+CVd2wDOr734MkxlvRlJhe
	 IEkGx+dAvWCN8dcYMLmJlxJ1rFhY25klO2T9m0+JYNLkYFRTEOTIAv3FEZC2yh6yVmTca
	 Ynl2KwG0JcTwtN5aTym352E5s89T/MHrJ/sL1Sqfiwv5xMQJL6nxgODu0ze0RXXiSZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=b5AayyQ7d3t6rqHXDh9Z5PzmnjgDkhTbE4Eyr7gZRQo=;
	b=FRS+t6vVpDqYcJaw92OJD2uSCqaggpQb25BL8E/tc2k+ivfSms0K8uAXrmonyawgb+6Q
	 wq282tNQ/+6gt1Gw4EXc7Mgs9iWYkFvbLRN8QKj+5ZANwtw803G5xoXtNHltWvyB7aAHb
	 Tua7efc1FERFEiARRaLLFpKcGX90BrLSboMYsavwvMrLIhGnf/0VRqHBz8xwpXDjO9kWL
	 IXKTgoAM1AIy9emc1DtWsyNNxPWHSZof3BNovpEXwnPgp4F06vRlzWOM0E2S53H6n1Ufz
	 LsO9mX8xXfKwbUexgxvkBOes91mQVzruobxDS5ghXX7mipEy0/Nw8dji2eR6HFy1baA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=bedIR8lZ;
	arc=none smtp.remote-ip=209.85.210.228
Received: from mail-pf1-f228.google.com (mail-pf1-f228.google.com [209.85.210.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD6B6606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 03:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD6B6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=bedIR8lZ
Received: by mail-pf1-f228.google.com with SMTP id d2e1a72fcca58-8b2f59de176so2151608b3a.2
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 19:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796613595; x=1797218395; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b5AayyQ7d3t6rqHXDh9Z5PzmnjgDkhTbE4Eyr7gZRQo=;
        b=bedIR8lZf7R7r5bFnjmmYP+yZ+0TlTgabhrEDma1j+lik8s5T1vxda5qBuTjpKffDp
         GJCMCZSFd7jigh0dh+iqVdIRFmh6x9/0l7qdmIrvSYxzk4MsmSgY5KeRiPXLRBJ3jrJU
         FzoUo70nqSXeSd80luKAKXPF2q1mcIqwg9CVEw4sw8WlIzVoe4JpE7cd/7u0g15NUKQ9
         lcBa83pJfOMmjMwymN+H1U06kKikCXtbZalAx0dFEczeFQq81FsbPJGWqKRjBMO6mL/2
         CzeqIwOarDe1IK0hilTadWCE1kIG9bQCkzxrN4gBIXEkaa1HWl1XY3tElp8W8CiUDvct
         ojuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613595; x=1797218395;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b5AayyQ7d3t6rqHXDh9Z5PzmnjgDkhTbE4Eyr7gZRQo=;
        b=vJCJE+fUZAz425rjhGfK6IDzuIgS7h+CRWBtP05bKLdMYPrzgXjejISw8O6UG3IIqc
         NjUWxDy/aH36sZCxMp7dhNE4X/aXO8d/lELZopNEVxRl/8jtPCrK8YrJUpTn62zrMZvB
         qBCZ7HB5adW9iK0haRavavZc4e/ej9qMzNPGjOlLRGbPb1r6ISVHLDDC0L+JBWRJWigO
         FsvdbvIKzcPqNfzcOMRLYV/SSUZDB7a4umsNV6hjt0t3Y/+Iqy0zg12knWWe1kE9QbTt
         GKlLSxDikF/5Z1+xQURkW5+l1kYe1xB3LtrU2B0Q8AglWbkObn1fXY8bSlWlvjAvVJ4n
         lQOQ==
X-Forwarded-Encrypted: i=1; AL+hErEUTJinSu5CLaAbI1HQHYrVKEZCbjMWo/I0udqOFKnjiTg9KJegRSGb2PU5zP2bQrP16Hkvvj0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQsnicoi9FAd96vwTlkVtfjZPHVMViBaG09P1fRCpzTht8LW78
	EgdDf/bGSHgnq1eIVNdS9VAW0i8xRd62Z8fdSFQdLC+2YajXBalOYf2J4shRmBcqPs1T4Dr7FHN
	SJQBgLpDhhK45p94+Qdhdo9fr62z4RkEUwuwEKnxWkT1YCv5gjL/C
X-Gm-Gg: AZFdTZcniZLJCIwLfH51a8skugeShXT0KagOpOnpGC3UBwJ1RJHEXtU88yefdYBQheC
	kwIYRP/RqTx6z+M1Jpnyf4UqdMibezGLEKLIo9ifeTjOOP7/X7LtSkCy0RNGlTD6Q9J3mewBIXo
	DUUCuv2pds6GqGnoG7reBv5B6gWe56nN4dMG0ugxke6Cz2xicEjUOGU5YT9DVSiZu3CH34WEo28
	NSNHjliwqIh4kfTlY6DA3ZBAduc6U2gq1AXc4rSrY1C4mAEnCc/SGLmwyqrqQrZa6RtgBvIkXoh
	pWRn4MReAr7FWmjgwp8Cl1QkLsMnYQjPLABXAlKNNHsbMC/SDqfbuggDtkudjcGYibuFE5VXAZi
	gJjjHRlvdctkRek8c9mUHg/fJNZE=
X-Received: by 2002:a17:90b:1d45:b0:3b3:ff66:4097 with SMTP id 98e67ed59e1d1-3b5e0652b31mr8285290a91.26.1796613595086;
        Sun, 06 Dec 2026 19:19:55 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b616610855sm2057858a91.1.2026.12.06.19.19.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 19:19:55 -0800 (PST)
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
Subject: Re: [PATCH ipsec 3/3] xfrm: iptfs: keep outer packets within pkt_size
Date: Sun,  6 Dec 2026 20:19:54 -0700
Message-ID: <0351b770-db21-4ad0-b06b-48dd6bb21fff@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <179601434315.3146.14435933528551398228@kernel.org>
References: <d72476bc-56b1-4d0a-8e1b-e21107a51564@mid.andrii.net> <179601434315.3146.14435933528551398228@kernel.org>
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
> This check only runs when the SA is created, against the header_len the
> SA has at that point. Is it also needed on the migration path, given that
> the new comment in iptfs_get_cur_pmtu() says migration can change
> header_len?
[...]
> Take AES-GCM as an example. On IPv4 the overhead is 52 bytes with 4-byte
> alignment, so iptfs_user_init() accepts a pkt_size of 60 to 79. After
> migration to IPv6 the overhead becomes 72. __iptfs_get_inner_mtu(x,
> pkt_size) then returns 0, and iptfs_get_cur_pmtu() returns
> min(pmtu, 0) = 0. UDP encap adds 8 bytes and opens a similar window.
[...]
> Could the pkt_size check be repeated in the clone path of
> iptfs_init_state() after __iptfs_init_state() recomputes header_len, so
> that such a migration fails instead of creating an SA that drops all
> traffic?

Yes, it is needed there, and the example is right (from the code; I
have not run it yet). A migration clones the SA with its pkt_size and
sets header_len again for the new family and encapsulation, and
nothing checks the one against the other. When pkt_size then leaves no
room for data, iptfs_get_cur_pmtu() returns 0 and the migrated SA
sends no data: without dont-frag, iptfs_output_queued() drops every
packet, and with dont-frag iptfs_is_too_big() turns each one away and
reports an MTU of 0. Before this patch such an SA, without dont-frag,
kept sending, in outer packets larger than pkt_size.

It takes a pkt_size less than 20 bytes above the smallest one the SA
accepts, for a move from IPv4 to IPv6, so it is a corner case, but the
series should not add it. In v2 the clone path of iptfs_init_state()
repeats the check after __iptfs_init_state(), and such a migration
fails, as creating the SA with that pkt_size on the new family does.

Andrii Tereshchenko

pw-bot: changes-requested
