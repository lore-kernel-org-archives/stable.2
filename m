Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717279;
	b=v5o1rkyoHmg9brwBXgLBTrxp+/jYWjODHRXIvPdSweVsQWbb8HsF8Q+wKg83h7mZELvc
	 yhgtyziltfvEAoPsZ71nTYXf4u/12rl1o4e8TweK65pF0g6voigGXZIl+fOlE1BNeDT7F
	 lpRX9K7MBSG0TsCN4es09cG43pTOV7sDQKd0wUB6pjMWBPMaK45bdTfrJDfwp1ZSqgBpH
	 Gu6rp2kdwaWg7bsVSXH8PAkK4HUhWVz0ySnkd2k+JKPumWGTZYiWTCrpF/VtONDW+py4d
	 4c7pYTptmWdVfPWUnSO49XhUG8hc+eWZLpM/oPPnBTn/WMwdqGW4a+p995O0367eYHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bToOa9k+MHEQa6Yz7gGCyFAQfnRJyvCIwNQ1OFxt8kw=;
	b=bS1mnIlnAtNriM4I7ZrjW5T0eC+pgL/XZN9Lvj2XfCwG8PSZJfXB0pfI0OEOuBadCvk+
	 2uzPRyje+5F0wWGdtu2XhUFyczKVpWhdvys+qFWimHn7dxkvMzno4eTN8s24BGQKDnl06
	 hXZFFcoaFE/bi0prRofskiUaendTEHzWghPq4wqjvxWluspI8aCi8LW3TfrrSQrZmYdYY
	 Md81tpFRYR7+Ka/mVR3Fj4pU2K4YOPaTicGUfMVVS3v2it0dVJvMcDiuQGAkB7kpjBatx
	 M+UWMq9y7AIo0P2R4Z6X+JgPWWsLEeIIN4vUMjsTQ1NO+FveerWNB4r0I1c6rfSmXdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SLPtWD2S;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4EF8606A683
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 11:41:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4EF8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SLPtWD2S
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso12538686c88.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 03:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798717278; x=1799322078; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bToOa9k+MHEQa6Yz7gGCyFAQfnRJyvCIwNQ1OFxt8kw=;
        b=SLPtWD2S1sQjz59hUaR64LUfC5mZump0hxQ/L+NhtSZrUHS4bvBoAVd38H3/wL9Gms
         3Kud6X5UIXTZFuRp8BDLUTUa9C9bB+xBYSQGmVLKF1dD5f70bMQ1A72pJ5CTWK/a3m/+
         BjKhlFL/AQJVX5Ge5ZghnbBp+lENzRY1qwJ5mqiOoYc5fYtfao/sQnLjE5f9soYwd6bn
         q6JfktWg6qrs1clCZuTaaiKziLwIOWa1l8Sb9njhvrOoHwJy3ueJs9mxYKBeWScjuH1H
         x8VonIk6WxUFOh3lFYH3ARaPxa89t6+6smHZwueXvrZy1oQNHN6N/JRaYWIs6pJ6BgSg
         cJaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798717278; x=1799322078;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bToOa9k+MHEQa6Yz7gGCyFAQfnRJyvCIwNQ1OFxt8kw=;
        b=aRa0OOol48YhqbyMONo+ecqnMrxD8RuCze4rNxHUaLOnwmuUgjJyB1+q6dO2Nie4YL
         Xgt+hpJaHnn3s2I1pwWWYzbAzUw3cwH7F+Wpky9aHaxzj6r0ot1ibyoLbDHfZQR8cgNa
         yyy98nIuIhFc8jo+BZ/iTA7+Xcpli1fJXuUmnjA+IjMkdKQIkTvAlt96BxZW3Fu5TO97
         e5ZFgHlwileya24DfNKAbyFXh2InmOR+29HvsJJCarX3yQ0MLeekszEwbnpiWKEpfFg/
         twm1bXYVWh6gUDcAf0o19KtCynJB47h7ylUulY1ckKvY2iSU3Ko0oRx/6qdwk3fZoLs5
         guiA==
X-Forwarded-Encrypted: i=1; AL+hErEKQJ5ApAdmv60lyafIO70JYc2UidsDAZNcPYJVv62TQTMUsfeKZP8ik5f/L1amglKh3K59onw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkkEgm631uGrGy2BCVxu5rnEz9WDwPuvKPWYwxnzYDnnDXBQnC
	q5lxxUjKZ13GxkPzOq7PeqmPgzXNrS7IbxqOwBkGUhzD9+Rwg4LUc7kv
X-Gm-Gg: AZFdTZdPG0rwnloq6EDHRwDpvXHyzsH0dg8fMiY3EFr3vQr2SYdWnhKi4QJHwhqDT1z
	FybWCtQMGNkC5wGY/NX38QPdZ1GiIsw2znWqDxDwXFHLSojKxeUNYsvoMgf28RLTha7Pc0AEy2W
	ovdcMf/LoAVbiCM5/SnmqArhLF6Dp1mc3mV4c9k2XDgmz6+S7k4updr06Uw/PP7fYhmPi9ap1lV
	y9duRbXhKuLb1Joc9Fa4jX1eNHTwtLO5TOAM25RZ18ShE1bVioTAKkTtEuHhRiJtzBKOFUJU5Jq
	vIwaJXRVQ7vATwq496UCZdCfsvvx5Rg7z5AM2hvd4dLdWFWumcxaJ9Il2vDtSkWx8a7B4c1TIls
	n2W76sr2o9lGx00QjKNYOAoXik++YgegQXbgkrc+DEjRGbReZuXyU3mX++1qstQZT2JwGpj7w1i
	H3vcHTe0Pax1oABnso+ETvFlBvu6C6uXOLCBu83ZxVQoBKdI9BXXnBPLpqgDJJ5MH6W6jqp5GXx
	mUMEAGgdF8HphSVGuGaFgL0keEEpDfu5LBg1swaA49MegDYMLLLRQop2+UR01qN1Cm7HxwtBoTw
	VdM396G9FoYSpTWtxiCtTWEvFTN4T4sowq60btG1l6g9ZWz6LkFnur+OsatGt3YA
X-Received: by 2002:a05:701b:4583:20b0:1b6:15cc:b7ef with SMTP id a92af1059eb24-1c9b8c2a1d4mr27411760c88.25.1798717277598;
        Thu, 31 Dec 2026 03:41:17 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm103744619c88.12.2026.12.31.03.41.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 03:41:17 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Minjun Choi <sbfmt06@gmail.com>
Cc: edumazet@kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	fw@strlen.de,
	magnus.karlsson@intel.com,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH net v2 1/2] inet: frags: fix use-after-free of sockets in reassembly
Date: Thu, 31 Dec 2026 11:40:49 +0000
Message-ID: <20261231114049.459874-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231105903.1151-2-sbfmt06@gmail.com>
References: <20261231105903.1151-1-sbfmt06@gmail.com> <20261231105903.1151-2-sbfmt06@gmail.com>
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

Hi Minjun,

Tested v2 on net at 32e1a4804, arm64 under QEMU with KASAN and
PROVE_LOCKING: unpatched, 1/2 only, 2/2 only and both.

                                        unpatched    1/2 only   both
  AF_XDP on veth, act_ct, IPv4          underflow    clean      clean
  AF_XDP on veth, act_ct, IPv6          underflow    clean      clean
  two IPv4 fragments from a packet
    socket, netem, vrf                  KASAN UAF    clean      clean

With 2/2 only, all three still fail as unpatched, so each needs 1/2.
With both patches, 5 of 5 pairs were reassembled in each AF_XDP case.

To reach the new failure path I added a test-only switch that makes the
reservation fail for sock_efree() skbs. The fragments were dropped, with
no warnings, no frag memory or packet sockets left over and nothing in
kmemleak. With the switch off again, all 200 datagrams reassembled.

I also sent 300 datagrams per family through netem and 300 fragment
pairs per family, closing each socket at once. Nothing was left in
sockstat and kmemleak reported nothing.

The reservation now happens before the destructor is changed, so a
failure leaves the skb with its reference, as it should. 1/2 also
applies to 6.18.71.

Not covered: openvswitch, reaching the wmem limit without the forced
failure, x86, PREEMPT_RT and real hardware.

Reviewed-by: Vineet Thakran <vineet789thakran@gmail.com>
Tested-by: Vineet Thakran <vineet789thakran@gmail.com>

Thanks,
Vineet
