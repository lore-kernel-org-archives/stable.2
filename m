Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662767;
	b=FfOcYIy7tqloSEkqALNVuApo4FXrm1avDmRnO2zj0xlfEzB0PlSdgRUrPM6jx5i825sw
	 zdhdhaeq+L75/u8dJoJOKcuOuVQqL8XT+n5hwz5dCh2MA4ZyhsXvAdyTR5lMlgi3R2m9y
	 6HJIQV9QQMaMbUBEp3cjKm146UaI4QKCZt59+TIptlNJAatltq8Jm3hkpxjrtKv29yzhm
	 4kHdpXjNqfSgFXm/rujV5Fo9ZSeR/LTKRlrQh9XSIUFu0K8WyxWRr+X+16vMf3lnKxAk9
	 UqcQIfqRu8ISPYz6aWGH+vC3IhRVEKbKrdGVL4AhD64jRQAKdrXm7sGw762oVdO9+iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=StKp8WehBgrj+IhTB2tpLa+b53qoHYaM9vSqDaAynyg=;
	b=XBCBeDrt4HY/C/b+KG/6zhC6uMSRjhNfNVibNe9mKoA91t47ptblOX/S4HgoOS0AQEcA
	 sQSq2VyiCv0jIXHHHeOldKRPi4v9NREIw7w6Wl+qROa3xXpWRN1m7++SboGav3RfEDCU3
	 L3v2vR50bJSZvAtM/2zSSBx+lWiE2leOMgEYi9aOXtCGw5GLAJZHozK8K5enPoF6dbo8b
	 Sn8J8jPX+shoUvq88SvNBXclWoo+05UlqiEG1l2JYRxd6vJiE1BoMCJ7RmRuBLWOlMn8M
	 MJ5vUGaHOcQQ2E+UAMC0bha9fAd/hLz8NrXqPjN86tS75DOrtticYIDuDqBo4yw0SmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b="PHf/BDQe";
	arc=none smtp.remote-ip=74.125.82.225
Received: from mail-dy1-f225.google.com (mail-dy1-f225.google.com [74.125.82.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1ADD606A688
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 16:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1ADD606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=PHf/BDQe
Received: by mail-dy1-f225.google.com with SMTP id 5a478bee46e88-387504e1934so3847332eec.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 08:59:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796662766; x=1797267566; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=StKp8WehBgrj+IhTB2tpLa+b53qoHYaM9vSqDaAynyg=;
        b=PHf/BDQepFGyhLEX8COqYKXcIMuZdPWJJ3apuwPAd1kkxaQDcv8WihrZQyAKp1u05p
         lDt/6xAD/xcjKJJGr0btEQMgLMOOEV+kP7qXPLI1VhwfgW0gTZsunHJKZbhW44WRNpFp
         IXdLubmNcp3fTPGZya3ZNqsL1B9hHPWpFU9Ekn/nkuSkTAF4FL+YfW3a34Ppc4Dq2snD
         merXcINk1SsxBFeEMnjihUHIvri+86z/7i7xOI8OdHGNM73ogd4zyncqECK1R8Ov4FZY
         irzoG21yRC/HDTyaR7sADGEKXbZz019kOpdytS9946kzJGH0yi2PeQBC67gxCp8usUy1
         wfaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662766; x=1797267566;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=StKp8WehBgrj+IhTB2tpLa+b53qoHYaM9vSqDaAynyg=;
        b=GBivG5nZKgEawrDpNGn/wCmLgVSTU9umGXc/FnMqBlkXf7tvZZ8SQWY4sGxhQ5NsTB
         51PoSNTIwB6Fv9TrFq6aOfs5S7ZGYQt8K0+lsAmrdAWmy+nnIGymm2ZgnWeEn2J3Xcp+
         Hl6Pp+FVVKjWwbQDSXZo0PaIuCNW3zka6TCPMJEM79umiyrPTBo3daylu3NtwlNecD85
         jice6L56CqD+dpbb9RWeuB7rtEI0ohon5ITCCw0AejbjZHM7HYOJYmN36zYKT8FGRopA
         5YhQuXBV6mE2ZItZ+qCTmEYmcsfqSFSecfWraBHeCPYb4YOihgoaeCRb4Inyj63sPNPP
         pEHQ==
X-Forwarded-Encrypted: i=1; AL+hErFTsc7uqe7FyAsLACHkhYtxhfK1feEE36VbhPUNYnRBaO6cH0KZemf2oX12XW1m/rATCUWhKAo=@vger.kernel.org
X-Gm-Message-State: AB4q+uELto5FIEqDdkByFrOothrrF+v5TpVMzQWvhK/eegAcHBUs3NnE
	HiLLHG1EWfEUjJ8Lx6U/NkoPgLCMbuFR4iP8tEdlHoRvZojRE0KBQtQaNbSYC8QCVyEjkUKLjDe
	SL74LQbu7aaSpcJJsDVVew57lQ6pC4NAISOYyB0k9YP2iYBfRchlc
X-Gm-Gg: AZFdTZcgwFlyEM+i1n9hVPFRB7iQefWyE3lDz2Bt54cNjY+sJ1RGjpOgcvvD2TvqYsM
	3UY0Mnnn41ZoPscDPp4iS9N9toCtv4UAd3N4o5vKcssl8lPIh+aPM/wV2rywmSWcVi6HuU0LH/E
	D9hnvummqvEaE9Pu3ZSHC5jOYtNpqz2yIhxL6rNKb5Sb9v1MqYgs7QNXPaEPm4yvkVNYH0Og0VO
	BnxAjBeYqyIwwiu+NAwqnQcLkJtnpBD4QxYXe8Xwwt7PEMJlihNYVZOQ+Onb9wqJou0McbfCByG
	HGgdycGwwnn0YqIUE/9IjsyMUVC7lFM3Z6upfUaT7kW7SiXcGEDi2iU/weC3DCrM/aBympMjo2N
	4ZJF8dBeJljY3uS+zfqAJFt5gAkA=
X-Received: by 2002:a05:7301:d811:b0:386:9d31:2d18 with SMTP id 5a478bee46e88-38751e4df27mr10185865eec.0.1796662765820;
        Mon, 07 Dec 2026 08:59:25 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-3875207ce05sm1679527eec.1.2026.12.07.08.59.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 08:59:25 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: netdev-bot+sashiko@kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Matthieu Baerts <matttbe@kernel.org>,
	Mat Martineau <martineau@kernel.org>,
	Geliang Tang <geliang@kernel.org>,
	Florian Westphal <fw@strlen.de>,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net] tcp: drop skb extensions before queueing a received skb
Date: Mon,  7 Dec 2026 09:59:24 -0700
Message-ID: <20744b6a-6df2-4a80-b9ef-8c9f0cccc50b@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <179608651264.3146.13590410168903598099@kernel.org>
References: <bd169df0-f88c-417b-91aa-c9b0f11a28b8@mid.andrii.net> <179608651264.3146.13590410168903598099@kernel.org>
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
> Can MPTCP subflows still hit the leak described in the commit message?
[...]
> Would it work to test skb_ext_exist(skb, SKB_EXT_MPTCP) instead of
> sk_is_mptcp(sk)? Other options are to unshare the block before deleting
> SKB_EXT_SEC_PATH, or to drop everything except the MPTCP/PSP extensions,
> similar to what skb_ext_scrub() does for PSP.

Subflows can, going by the code; not reproduced. v2 will test both
the socket and the skb, and unshare the block before deleting the
secpath.

> Does this actually release the xfrm states on IPv6 sockets that have rx
> options set?
[...]

Not for the pktoptions skbs, but they are freed directly, not deferred,
and no later than their socket, which holds its netns. Across netns
skb_scrub_packet() drops the secpath; I have not checked every crossing.

> This isn't a bug, but is the reason given in this comment accurate?
[...]

No. v2 will call tcp_cleanup_skb(skb, sk) in tcp_add_backlog() too, so
the comment goes, and so does the changelog's sentence on the backlog.

Andrii Tereshchenko

pw-bot: changes-requested
