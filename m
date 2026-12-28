Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798471333;
	b=midSrfZASQkZ7UH03qTCkgPG/e4C84/Xq1GqwkJE1SscbdWcpq8PYi+A4QYL/5wRxyGp
	 RsAfUwhoxw+Wzd5eCtxgqBYwHSrnm5h0SOGY55xVZf+/+XzoQ4ThCcHrEWpFnI5Hjc8E4
	 3MV4lp11JVc1CfbX8qrvQQFisbzp4wW3kuOTwdB37iH5jbQnBZ6mHdaeYiy4AHTh0hXuh
	 kZdNjdsnJs0Rhr9z/ih0LXIZsKhlY3J9/NyS4T8p3qEe8IOOAI1zrBomR4jSwFZ+MiDcH
	 5KkyqzgJzwZanTPjAg5ULvo7plqecxia9ZgfXxiXTtCNWUedss84mcuQtTGO0Oh3Vsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798471333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ENCBKUnR6KIf5RqVyIhiM08Coupvr2n/9ClN1Kp+lWU=;
	b=aI1n5gN/rt3DCth3lFP56XW5aSaUcPqXQqLKIL5MpjlbIhCjVrwMkaFvbMyl2T0sSDuc
	 dnn5oLzQEq0uguVnbL8o6j+j28EiyvUuV96zc3eXU7kDADQrSKdoZO5TOKWwyG3SYMRSl
	 2QqaZh0+icUTk45CjbXbjakdY/yFuG6Vvz5+qVZaoUqZ5Ua2pJBrIp5madb3shFRQCk8W
	 62aUxe5keSjBvZTqlEmCF0KMbwjSRzQ1h0lj+LGulFaXzeWFnHXuCEvqexHtbj3EOvcqa
	 p6w4ZLDQhxKqQv+c8N5XGj9jxR7hED1o9oKpa8ddwzgINyGjuMlE5nu+2qMi7D/YwwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jKsd/p/r";
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BF8F606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 15:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BF8F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jKsd/p/r
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bba3b1ef79so2900907a91.2
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 07:22:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798471332; x=1799076132; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ENCBKUnR6KIf5RqVyIhiM08Coupvr2n/9ClN1Kp+lWU=;
        b=jKsd/p/r0okZ3AdmHTPI7ZQbQa171P7FEy3ysalbzRcO0y2kShMP4J3ek8X3mhNSYs
         F8OUpcOgLDi+B0BfSfCfjwzqgpUNJu5yGgPwGjTDVVrsnfka3K0p/Vpn2w+axx64yuFz
         1nO4k/HpjjP2IZQX4sqP0o53cwg1iuckwxugm5N+W0edrQmJsG44PWgQiGtym5fqjKGw
         Dr61YbU0WUUP8lCsHehvW0W225v6jf9knXQJf7oLgwIIhIN3ajLV6ztkpewKO/9/CDsw
         BG8hrmZjXifDAsyJrZbU7pNa69plP4E557jmfO5y8yUw17U6BHzRbfW9Gyi5nZkVy2oJ
         RmPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798471332; x=1799076132;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ENCBKUnR6KIf5RqVyIhiM08Coupvr2n/9ClN1Kp+lWU=;
        b=ag15Eg/YURr9Gv/nmpHPtwyqvvllZqmfFisxTwS4VO+HCf6IlkZY8TrHMnrKMyAmi0
         76D492MyAI9M3OY5OOiLBfvOH2jted941E0EcGOeM3GyFw597SkcY24zUNLOK5io9LdR
         ZR3aPb+wMTVh5knPKOGVBV4F1iipSHMEIzY1s4gEhvvghWwcp6vcvwi7I0lADi/3BRyD
         +03EO0krKBstkXKzcqQBeB60rES9k+nPTDo/KxIfVaPE+wzUAwLLKWlEw8L+/9BJXJQ+
         O1v946EiGBG8JW/d7YVA3mYgFT8sz50ZFVmV8krhfunNK27VK3B/pPrYozRvvyLFOyd1
         i7oQ==
X-Forwarded-Encrypted: i=1; AL+hErEkl0SRNAwFBBEpNqhyju2/PX3ImLO+Q7WsbSsqGH2dsgqq7sghvrt4d6oWaqp/NG1+zMdfnBU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXvcESW/QVaiBP49tL+VRAdtaNs0b7B95MLrC6H8t/Vc22JwaD
	mnyFkxwrWj7bIfRCI/WTMqyzRPHvAihrYBVvC3WD691FhvZanzngFOVa
X-Gm-Gg: AZFdTZdc5GqQMb6anic0+EBh2LIAXIawh1RtE63EzAzZeb6IYQwFkpuY91rK+lgF5zx
	I3CX6tN9fbZlvDdH9NUm/4HXZRxg5p53MRgKQsdvLtJoUlSMe3PEMvyVKgSJkqRCS/3jugL7DSV
	szCCtD/g37aO4RqeMvh0Fv8tBk9OUvPVed8k4wj1OCC5RNXwHgRfhBdgayu+DxLvBs2bJW8Ynoj
	F5gWaq+uhXEdZHYi5GOE+iJwbRc97FqlAz3EWvHLg0hwLmCq2gL+TnK9RcXJFYY9liovmeE13eq
	WNOROKxJnb6/zPwPADvbk2XnzAK2wiVuHt+1m5c+6ZXBsUBVVQzEy+sJZN0z9rKjPdylKhMULJN
	nByWv0PGZZ5r4La7yZniOVdlh01i2JH315Zj7mSUGi4PNjZvGbgtAA815L8kgMZQqBlXSw/hxBJ
	FUXw8aja63LnpmvfeLoXLK5yJmz5rwKPUmk+yCmJ4+KiBmsMu9azSbtTSXY07Fzkzj5Uc+IARDF
	1xSo7BGdqPiP01lm+zdY9o6buPByCmwMaK5U0RJEqAjgwZtCfnbkq+68KVw0ROsdupiBzm4vwAM
	puzN/D4M5TWLZRDB+//AJAsgleWiDFRw7i6ppFRut7y/MMlstXH6wuqKBNS6SW+P
X-Received: by 2002:a17:90a:1c0f:b0:3bc:54f7:44c4 with SMTP id 98e67ed59e1d1-3bc54f746a6mr4315583a91.55.1798471332475;
        Mon, 28 Dec 2026 07:22:12 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb719a2b06sm24309856a91.2.2026.12.28.07.22.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 07:22:12 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Nikolay Aleksandrov <razor@blackwall.org>
Cc: Ido Schimmel <idosch@nvidia.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Shmulik Ladkani <shmulik.ladkani@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	bridge@lists.linux.dev,
	bpf@vger.kernel.org
Subject: Re: [PATCH net] net: bridge: drop packets without an Ethernet header
Date: Tue, 29 Dec 2026 00:21:57 +0900
Message-ID: <20261228152157.1672-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <cca066df-e365-4dae-adfa-33bc3d06cb82@blackwall.org>
References: <cca066df-e365-4dae-adfa-33bc3d06cb82@blackwall.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 12/28/26 Nikolay Aleksandrov wrote:
> I'd fix this in a more central place for everyone instead of sprinkling
> these checks all over.

Agreed. I tried three places on net main, with the reproducers for the
bridge and for bond_handle_frame(), which has the same problem. All three
fix both:

1. act_mirred drops a packet without an Ethernet header instead of passing
   it to the ingress of an Ethernet device, like bpf_redirect() does. But
   redirecting from an L3 tunnel to the ingress of, for example, a dummy
   device works today if the packet just goes to the IP stack. This breaks
   it.

2. __netif_receive_skb_core() drops it before calling the rx_handler of an
   Ethernet device. The setup above still works, but not when the dummy
   device has a macvlan on top. And the check is in the receive path of
   everyone.

3. act_mirred adds an empty Ethernet header (zero addresses and
   skb->protocol) in this case. Both setups keep working, and the bridge
   drops the packet because of the zero source address.

I would send 3 as a patch for act_mirred, in place of this one, and remove
the bond_handle_frame() part from my bonding patch. If you or Jamal prefer
1 or 2, I can send that instead.

This was tested and written with the help of an AI assistant (Claude).

Thanks,
Minjun
