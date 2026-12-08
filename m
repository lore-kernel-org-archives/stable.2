Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694606;
	b=4AzYPDW3R83lRI1yQjFUSGWxouBFmQMbaptk1aSVeNsED2aAQ22x5Raj8hG8nt+c9IPP
	 EI7zzmzIiNMQNx/n9+qPxDE7iqAs3qGTmVng2/aovCZrTvoUEfHlfXohPdH6LKAqUOwcT
	 PNZQUHBixo8p4i5ZpUCfpc+KK1hQw6A8E1Y4HFIW6aZt/FaLNYQY4LFJrMB5JTLSEuAEt
	 TSVdM422MC+ZRQvWrGwGqmR6QpoxyZIciuH7xs7GnEv5sR9BTvgR2722RhOqF+zuSEr5A
	 QpbalJzuqI+FQZje0huumqLMvaU0CeiR8TlD8GV4y/zJta94AgJFKTnuRTgl9+7FThQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=v8TgbYcBKcAZetuNQUHOiWRhY0FzGqLKRD3pA4YMEdw=;
	b=kXwJ/y2TqPJ6NsUqFyL10ymnnd8WJsuzpFG9UE2rN3BA4kFtEBfc/w5Og2zok0cIRZ0H
	 8lPul7hXjqbsz7r9UT09PejnMT2JfaZ9Fe3mAFBNlGVz+rWzqfFMf8mwcMtMtf8AB+rby
	 8T9m34lpmhurH+hmLYzR8hHNR7QuaSn+jDBezOVnaKSGQ3SEswIvKXW9LWxU/EgAVB7XV
	 S+NCy1HsuqYSMQYCxWLlfnBXC+jibT6TOPGBgd4Yk3eUfNJeZj3v1b48s0mClntOMG10C
	 OAr38/rv7AmUOUwt9dwKT+cS0rEe7cIt4aLqOpwx+Rb2zRHGYZHx8x3j5FWGzWRTjqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=Z8Pd2Rkx;
	arc=none smtp.remote-ip=209.85.222.226
Received: from mail-qk1-f226.google.com (mail-qk1-f226.google.com [209.85.222.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A357C606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 01:50:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A357C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=Z8Pd2Rkx
Received: by mail-qk1-f226.google.com with SMTP id af79cd13be357-94961d90b79so401326985a.3
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 17:50:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796694604; x=1797299404; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v8TgbYcBKcAZetuNQUHOiWRhY0FzGqLKRD3pA4YMEdw=;
        b=Z8Pd2RkxxI+brlrNA5OjPVesLJWU8s0KJAOW7ECuG/H4OqGv01cRPU7CHFXNzJ+s4K
         UksQQYrDWK7cGTQzfhyVS2gN9ieY40ad2lVNleH9Behcweet6oqzn6NfCT//ufcZTEbH
         6f/tUxAT0Lxi8od4PhWusoaZFcT7d1RWQ1no/nbJD0LgOcMe18UxaQk24o1QLBks0J0N
         34IEmgF+SzDWQPBaJQ6ILIi2DbkiI4alavr7WzMmPoSL0xevk9FwYz2cXndXzCv4xLOz
         6BBh7rgiKzyFFF47WfZo2pwos7iELacmOa57jXoKZ3wt/rDUc91TJB85AL48bKS4Afte
         Bjog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796694604; x=1797299404;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v8TgbYcBKcAZetuNQUHOiWRhY0FzGqLKRD3pA4YMEdw=;
        b=LaLi0YbnZrfGZ4nT/4zLkjtOPf4jh3MBuLdn0Bfqfl7dqeqUNlG76MJhBiDv0HXvic
         wex9smQBqr1e5Ng2a4BhVhOdoQDJxCxU2v+MQ6yHudhwWuX7H87jBa5zDkU1M8tKxmxb
         GrHCmRkrTmjVKsVQH4o47PFnv3NwHUe4uM1hDzY/MvSQoev/Bi/DmHB547suOOBPdWnp
         nlJsWGO05W/vCtWYflgZQJ8CQeLCTSz8uf8rftKAHpVVJmlhvNxxJqvY/LsP3uC1Rpnv
         iNBX5ft4QfXfVVCSBvTns3RSdcVdzaiNwW1CMXIUJBsh3yFnvJZ4PI915UFmUALyM01w
         w/zQ==
X-Forwarded-Encrypted: i=1; AL+hErHZja1IxkMvQCkB5vgz5jg40DIf9ORkyHfxyIG/0NbLHKnUBqjAe3pK9BEOgpXKq1RWlAqu50Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z+4zEZxZqcFduiJMtn/aXA9vBWxKSD2PcgfqHT+Xfo6v7wP6f/g
	ClQlUM/Be1LW8jTOkwIGL0b2Vgqxn+vVa/aEw8IPhhtwcVa1CozvgsNtXPu3mZvwHLfYRYI7gBQ
	0F7rtUor2AJlfQwQuIza/HRxIBQ7sJA9EsntCqP1rVb5+mvizR0f4
X-Gm-Gg: AZFdTZdY7Hgvqdf4nip/nn0TrcHh9foHPGXQw9C6bznF9ZA4OkRrYzgINiqF5nnZcuV
	UoVdqYQEHVrvKH0236yGtUMxDUjxnrAykFdSwwAO41iU2yhiy+Rwq0/LxjCrUYhLZP/ASxqufGk
	FlbAGbGsyDu3NVM4UYXVuIKkFM6BD8uqEiLDycpiE0Te3ryoxcQuZxygPzWpSuNLJz8rLqJge16
	e38LGJfgt1OYDyQq0xNqUzZOCCKW18W2ddTwPU/rTWHYwj7GOCD3obhco8quFtenod+VxporNTE
	rKLWR3sjoI+HQX4HSSq0Y6UfDsjVfyx0exmSoDsPHp7SdpOj5IZ/4MXK6F5V4fBa+C3my15HSjB
	aVPnxP2Vhy70jnMKtqJh7Kg==
X-Received: by 2002:a05:620a:84c7:b0:949:9388:41db with SMTP id af79cd13be357-94a82f12d7dmr1777383085a.58.1796694604511;
        Mon, 07 Dec 2026 17:50:04 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id af79cd13be357-94a7e786b51sm92175885a.12.2026.12.07.17.50.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 17:50:04 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: netdev-bot+sashiko@kernel.org
Cc: Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net] udp: drop skb extensions before deferring the free of a consumed skb
Date: Mon,  7 Dec 2026 17:50:02 -0800
Message-ID: <fc7e7dee-0791-40ba-98a8-c37672d1e2a9@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <179608303318.3146.3152537105022972219@kernel.org>
References: <c3d49b69-bd8d-4c34-b02d-60b64d175610@mid.andrii.net> <179608303318.3146.3152537105022972219@kernel.org>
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
> Does this cover reassembled datagrams? skb_ext_reset() drops extensions
> only on the head skb. Fragments that were not coalesced stay on
> skb_shinfo(head)->frag_list, and each keeps its own skb_ext and sec_path.
[...]
> Do the frag_list skbs need their extensions released here too, or
> should skbs like these not be deferred at all?

It does not cover them, going by the code; not reproduced. That case is
no worse with this patch, so I would like it applied as it is. The
fragments get a separate patch; where the fix goes is still open.

> This isn't a bug introduced by this patch, but does TCP have the same
> problem? The commit message says secpath_reset() alone is not enough,
> and TCP uses only that:
[...]
> Should tcp_eat_recv_skb() or tcp_cleanup_skb() also call skb_ext_reset()?

Yes, in tcp_cleanup_skb(): that is the TCP patch posted with this one.
The TCP patch's review is answered on its thread, and it gets a v2:
https://lore.kernel.org/netdev/bd169df0-f88c-417b-91aa-c9b0f11a28b8@mid.andrii.net/

Andrii Tereshchenko
