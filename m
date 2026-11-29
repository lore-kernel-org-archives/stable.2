Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795984466;
	b=PfJZccUx3k8ombq9/PljpBMTcO0QvXS53qEADzWO0vtnm2+VzGP/DT1TWTBqrSUQGfkp
	 0h2u/Uxw8Zz0382hc8Vnlg72hu/TAsTgiUiQnZM3MtTdrFTmrAyElUtoAgWl4FaWQbf9b
	 vnBKz2EjE9ya7SZQ+1aL954PutMWkxLbYAo/K/+lJDmOdnO6+X7KZJ7iWUDj0muvaIBTe
	 v4YOzKll+vw7aEO/dmZXHU8apFDKEdGvRc+9G6vB3rekpeL+sb93K4FgNv4VK4Vh9dQ71
	 s7yQMnFUvNb7sSPTBACElJFaCBZJv5ZO8M3KsBkhpfXbsfI4jpgp/SsHUGQ0dPb5AvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795984466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yFspi58N1GPS0rLd4rRw+vooWBlDA/OBdNszlqJ3BjQ=;
	b=qptCFCdqeYyTVFa/m9qe5+omRm4JiPdZSfVFngAAfBb/Gj1W79ImCQ5JZXtimbQOxJQD
	 lk4LnOa0y7xm0mxg7J81dYcX27ukxxq7B1WnL8g6DKHXiT2+bi6zMsUl0OJlHgLbq7tWX
	 lkQwiUuohFZFkXYEzTMHPjcoBv/JYGq7A0/Z7Q8XjGPR6iLM5lXHdKfmd7Y3cPSKs2F7t
	 1r1JUTQOuRmkJrcdtEUJFLwU1tczgYkXTfmQC0vThNSp9vPpNvUnXyAm9LiOeG3E4B1R6
	 HDUjhcYVZFq+Yjkbwqb66qO8EWza5OzalrId1R6caDRycGKu7IZoG3h1KVdPnqa7WZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=iZzwCZVY;
	arc=none smtp.remote-ip=74.125.82.227
Received: from mail-dy1-f227.google.com (mail-dy1-f227.google.com [74.125.82.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DBA4606A329
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 20:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DBA4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=iZzwCZVY
Received: by mail-dy1-f227.google.com with SMTP id 5a478bee46e88-385c497bf94so12177642eec.1
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 12:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1795984465; x=1796589265; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yFspi58N1GPS0rLd4rRw+vooWBlDA/OBdNszlqJ3BjQ=;
        b=iZzwCZVYyDVGJ05tUSNN3J/XnPx29JdL9af0j5K30nBebojw7Fs2xnXGymMqyPjyvX
         NU7uQmrLQ7vvCVx9jMA2S26DYWTfA2pncyg2Gp7QipD9iPUlfxBF+Ao6IKVbVV1cBP2q
         buqs0b9CrZ3VdRoRIUMh/k7XS4WeWBc5iPxvOrla7QEQlLnl/qo0P4SkxhBFxGR+6nZy
         tJEqR8LLmdpcsc9S+V2nEVpnIU887FuciLa35ctNlp2oc7Mn3O6YuXxE2slvs5wR8Yp6
         WsfQxcmhPMvrm2RSdwoxqC0fylZRLaMJF5pF3GkUmHmVPRGFUrjaYtc+9L04wWBu4562
         B5EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795984465; x=1796589265;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yFspi58N1GPS0rLd4rRw+vooWBlDA/OBdNszlqJ3BjQ=;
        b=sFT5VmABq39wTLY22qUvEYEf/j/84s1RQFmLeSMjlYZ/Iw6EgCWn2diA4xR9luoJvw
         JQVMuS0+4UrXUQdbRe4ftUYtU8zisFbE17K+21hIfYDiaJrMf572kDyBQaMOKWqnQ+MU
         Gt4Ynca6sKG/HcPj3yIDleBlwe1yctiuNdiS9GReVyqPqJaga+MccarT4osqvwbBOANX
         PisliuZPOX4IPl1Wr7H7760CIyCkjAPLdGCkrhZsaJa4wfi2QCpQBRnKp7AjKjl8waqo
         zQFWg8RaitTJZh6gg4OQmMu3U5VDO5UjTX4yoshqQ3/OcCZYm8DIgfS9TI5KNYyNXpJ/
         XSAA==
X-Forwarded-Encrypted: i=1; AL+hErGw1/lY4iH0hNl/ON4X+XTHS4KU2v6godvEIyM+8IMTFZWvFe1HdFwYlbThqaRBuPKhjXN+CF0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qtgYcHK9+zMCaPYv3o6soJjchm4pK32CAebQlJSHNJpSBnPxo
	3ASidDy5WdGYE1B05igFlEyV5qzOPzffxiqL/J2drGdAOjqF8hczAutH88U+1VdR6pMXEHkVTUA
	Ivu2qXD8zOxkSL9wZdNjugCcw1C6ZvA7p4MjwhVzXgkNMj4TZjpvm
X-Gm-Gg: AZFdTZcHZDf7HXBxoOSYzMtJ+zCyVchQHb1I443bpeGHhj/OTw5d7jIDzXN6PCZFT3q
	DxxOIIpa57wmI/VYB1gTAYQ0mc5UkhaF96Ete6HG4HjsMyzTD/hpB3DVNPAAU/wJBeUOJUI6r8M
	GumHBcj1F6FfQvVBHhagsbK8BfzO9X0Qga7u4H6uRjqeP65xJsyiZ/Hm5nQkBgsD8PImeW+lDdd
	o09vRRF0RsILe3yCaLOOLG28MVkcfqs9fH35/JSFdHlR7ijAIqcYlyBcuyvdT6GIEnDpl5z/zUK
	2j4ZcLmscbLDCocUTjYK5J3tw3XTJkCSSYSaYMbnGIT2/uuYEbzPNkCZqVGbvNtPqRfRhG14OVH
	ah2JaqJLBbERilQPYp1Ov3VTmNak=
X-Received: by 2002:a05:7301:fd06:b0:369:f05d:6c5c with SMTP id 5a478bee46e88-3856f549471mr30537328eec.28.1795984464677;
        Sun, 29 Nov 2026 12:34:24 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-385667decddsm5163204eec.9.2026.11.29.12.34.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 12:34:24 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Dmitry Safonov <0x7f454c46@gmail.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH ipsec] xfrm/compat: pass on the translated length of a socket policy
Date: Sun, 29 Nov 2026 13:34:21 -0700
Message-ID: <e1f89dcb-9236-4232-814e-7504205508b1@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <5249741d-fa84-4d54-bf77-45f48dbbb169@mid.andrii.net>
References: <5249741d-fa84-4d54-bf77-45f48dbbb169@mid.andrii.net>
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

The netdev AI review [1] raised two older issues, outside this patch.
Adding Willem de Bruijn, whom I missed in the Cc.

Sashiko (netdev AI review) wrote:
> This is a pre-existing issue and was not introduced by this patch. Does
> this translation also run for x32 tasks, whose layout already matches the
> 64-bit one?
[...]
> Would compat_need_64bit_alignment_fixup() be the better gate here? On x86
> it is in_ia32_syscall, and net/ethtool/ioctl.c already uses it.

Yes, confirmed on ipsec master with X86_X32_ABI=y: x32 requests are
translated as i386 ones, so their SA and socket policy requests are
refused and a NEWPOLICY loses its template. Gating on
compat_need_64bit_alignment_fixup() fixes it.
x32 readers of dumps and notifications also get the i386 layout, through
af_netlink's compat copy; both fixes will come with the other xfrm
compat fixes.

Sashiko (netdev AI review) wrote:
> This is a pre-existing issue, but should this translation be limited to
> IP_XFRM_POLICY and IPV6_XFRM_POLICY?
[...]
> As a result, a compat task's PF_KEY socket policy shorter than 164 bytes
> is refused before any key manager sees it:
[...]
> The gap came in with 96392ee5a13b. That commit replaced the
> in_compat_syscall() -EOPNOTSUPP refusal for all optnames with the
> xfrm-format translator. Could an optname check be added to this fix?

Yes, it should. I have that fix ready as a separate patch, which runs
the translator only for IP_XFRM_POLICY and IPV6_XFRM_POLICY, and will
post it with the other xfrm compat fixes rather than fold it in here,
as it is a different bug.

[1] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/5249741d-fa84-4d54-bf77-45f48dbbb169%40mid.andrii.net

Andrii Tereshchenko
