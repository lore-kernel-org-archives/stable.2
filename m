Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798729620;
	b=d4457cfkMsFuehhWZHS/MuigIoGAQ3UQOASvcgUykkC6Jx1cKq33f5cRHbxY59lRp1pQ
	 JhYztVCXyWuTD/AmKyDXEYOvtG6W6tuU4viStQbSt9ouzO/ilhm1bb9EnEZmVm2e+/v5O
	 2TfpHt5+fsh0aHshuSHZoMKJnnvcnvrKh8BsIx34OxKIzW3NoMFDDvnjW485O5NuisIPf
	 5Ldau+BYbpxzaUSHNZEWcOnJz4k3ecSsAxdQL/6EuQnQV4PSU3p7HRqVensgdWbwE62OW
	 wqltEr55bfdftYC46TG8HibM/G2gnjv0lQfQvm8xVLxdzGbKKmEobFIw6/Tqbr6eDNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798729620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pB9WwcxrKBqv9mKjxs+6id3ipQUZVkGSV9H/oQ9k0Yo=;
	b=mHEl0x1OFvYZG3b/1FzGxPYTHtXnOvWkztTfwplsqVZBbET5bRxbEWhc9gfGwkWbncq/
	 T6L124JDNk8MDro7+8mwLHosaNAsh88//Brc2ucGpUeNQcnIc07ZbUlnMm08UVJh30hl+
	 +y1bFZeLOTW8mPLeg+oU01NMFfj0yv26Vaq/g+zFcX46XOPOhHWwf6/WXNjvSMNQj9jhj
	 +lKUp9Gji5qkFUNLrK+311fKOxpuVslYLM/70Nhldfm8eesUHD0c5VfE4Fq4s63oIMkf6
	 avUZXyhM+UnLxZO0jKM7qUX4fMXgIcPp3MyY0vXQ6/i4YnLyYUjIyQ5BDZiXz4BXubA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nJvsi+1i;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F73606A683
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 15:06:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56F73606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nJvsi+1i
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so50874135e9.2
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 07:06:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798729618; x=1799334418; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pB9WwcxrKBqv9mKjxs+6id3ipQUZVkGSV9H/oQ9k0Yo=;
        b=nJvsi+1iUmz/pCfSuse93lAlq4n+SlFaN9jQVVqCt+w1go+4i3so6paIdsP9nkvpUx
         ZetuLTu70k5d5CTNx08vC4/CaqLbsTvW//Iu7+rekBwmqzUihf0LM4Ry/gGNghUAgXbp
         O8rkYK990i230DMfATV/nU+OgOwWc6Q7tK3gdUOHu63tWO8pqeWmuSncIGUMdziL4Gjd
         BNl0c5s8AFqp8FykvK+jqeh7XvsNv+E2QasIz+YQ7x0jP8cviy4x+Mic13SEesn5kb3V
         sQleqIM1wSPKKBPL5d/HCBwO9QUxdvJ77smkxuxnrdtU+K5j4XkIlOoxB+a6EFOnlPKL
         89Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798729618; x=1799334418;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pB9WwcxrKBqv9mKjxs+6id3ipQUZVkGSV9H/oQ9k0Yo=;
        b=jmMij60NGCnlPEjHdBkz7Rjjze1fT/DhSbOacV629uedgZ7HJhcLZQHZZrTTW4w7E+
         /++AgcIrf6/eZpqc7I2M3gquF+wHnYIT9NlUyqm01q/vFlLjEGBZdKiC8gsYhG8qtDV+
         1XMgetbWK/7RsLg+LDJJmLU75TzYpTiW3UTYpDBxEyG5iQtnuz/0KuSijO4CDyrcfMaQ
         giAp7wIc5bExPeVzjMHFJ6+lctyzxoo76rP7hDqtFLN5mvT+FmKNSrCAk1M/PP4aHYiX
         pVdzA6VJXdH/dvLke5Y2lX9uOVJ3491883THm/Pd1yzgBd2CinE219mWr/pZjKjj7g53
         6fXw==
X-Gm-Message-State: AB4q+uEZpvnFe1Px2PbbkVoNuJ7awf7b/mc2DRsUkTSBWGnm90xrUL48
	/XlqJydIhSs9IH0oBl4gPzTB83DbnRklO/3fahpS85s5OPHoOL5zx/mZ
X-Gm-Gg: AZFdTZd5pKj1UsKlLWNW9MUI+lQXs95bW+TDKo9xrkouvrAAemnK4ICPHI1ttFmoMT3
	K8Vn2rJj+QotOE6NhXeAhv3dTZrzzSrZgTFN3c65nywu8rTGaPtOfpnpM8vYMzcJdQpKuVQ4yDO
	8JDWS6HPj8bpAx6CH6IGEp4TPZtxWkkP0emyMY0z2xdJWnrmZkZ+QNlmZGnbQsU9OkgJT6p5bfI
	00AsKdcqkHwaGb87ouCE9BkUDB8Ovxvxkx1sim7LFifMZ3WxLmNrHrZ9E0kelHG0rRGKPd5EcId
	WCBKTDWaDXt4ukr09Rx9D24n+xQpIkFnkjopLlGfbo3KyPtNWf3vMBgHFpXfMvAty2oBpdaIRP4
	eG+CCWJA5BEzpT19eU6d+N1XD6pagwD1eBVX5VxBlVtaRQKF4S5D2Wu6vEhVyGqUfaZ8Y1aG98I
	3taDFRu1MzrS8cUKJ8yj8RpeCsYhVQ5EjdisTW4kR/rYzN7jwo9fBE6rnPzssUJ4iG0za08ZoqI
	IYu/NE/FxpaDD66L9BMlp/xj3uhvHa/JDZnsZaALp2Kf47lRX6w4otlvJyhGMZDCd2l1wftwZmL
	+f7cwtXD0Mx9EyoovCLN+9vrDS3XWiBdye4ZzetVXXkWaTAJ
X-Received: by 2002:a05:600d:1c:b0:4bd:bed9:22ab with SMTP id 5b1f17b1804b1-4bdcf85bce6mr362173115e9.1.1798729618174;
        Thu, 31 Dec 2026 07:06:58 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm60931691f8f.13.2026.12.31.07.06.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:06:57 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: stable@vger.kernel.org,
	Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org
Subject: [PATCH nf] netfilter: nft_inner: always store the parsed tunnel context
Date: Thu, 31 Dec 2026 18:05:27 +0300
Message-ID: <20261231150641.382225-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nft_inner_save_tun_ctx() skips the store if the cookie matches.  The
cookie is the skb address, which is reused quickly by the allocator.  If
a new packet gets the address of the previous one, the first inner
expression parses the packet but the result is not stored.  The next
inner expression sees NFT_PKTINFO_INNER_FULL and restores the header
offsets of the old packet.

Store the context unconditionally.

Found by Sashiko. Tested in QEMU with the rule

  udp dport 4789 vxlan ip saddr 1.1.1.1 vxlan udp dport 100 counter

and 1000 matching VXLAN packets whose inner IP header is 20 and 60 bytes
long in turn. The rule counted 501 packets before and 1000 with this patch.

Fixes: 7b1d83da254b ("netfilter: nft_inner: incorrect percpu area handling under softirq")
Cc: stable@vger.kernel.org
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
How to test: the rule above, with inner IP headers of 20 and 60 bytes in turn on one CPU; the counter must equal the packets sent.

 net/netfilter/nft_inner.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/net/netfilter/nft_inner.c b/net/netfilter/nft_inner.c
index 97fb4eea2d66..3af5ddd5ff32 100644
--- a/net/netfilter/nft_inner.c
+++ b/net/netfilter/nft_inner.c
@@ -265,8 +265,7 @@ static void nft_inner_save_tun_ctx(const struct nft_pktinfo *pkt,
 	local_bh_disable();
 	local_lock_nested_bh(&nft_pcpu_tun_ctx.bh_lock);
 	this_cpu_tun_ctx = this_cpu_ptr(&nft_pcpu_tun_ctx.ctx);
-	if (this_cpu_tun_ctx->cookie != tun_ctx->cookie)
-		*this_cpu_tun_ctx = *tun_ctx;
+	*this_cpu_tun_ctx = *tun_ctx;
 	local_unlock_nested_bh(&nft_pcpu_tun_ctx.bh_lock);
 	local_bh_enable();
 }
-- 
2.43.0

