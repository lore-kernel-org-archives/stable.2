Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600329;
	b=sXF378REyfolhzOz54nmKZ7aTxJaB8QTVwAxK+j5BJK187M24zRpEWLGW5OkfGEhz34/
	 fykPgxZfgbM11Y6gdoXYSrYXvG+0m9FWBGfxtwNUku36M+fo0cgwdMV83iLO0ah35aZd9
	 YkEbQsTGjqz7pGMLAdFOCCnl4dFbPyY5ktE39gxgge6qU/YYkTBCkR9ANRbkvzubUgInz
	 WvYidqNix3EVtSO9vxlG6Q5uIAJ+M44cpsB2K2OIVV6hwNG/sZu2uYnhMK7hZ54qB7u5G
	 7wWs37Kk8SJKBFIHMNlY8XzzZ58w/Jhr/96VRs/c/Zz0nckeDRnAGQAHVjEcr6uFR6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=OZLgPp/gpr3StzSdbu+aoortVHOTUouatkIfLZW90zQ=;
	b=KOWJznbCod1WG6PtH919uiRvZ6OsoKDvLGF86bjRVpudUpceuYpY509VurhkgHNMMaAn
	 9db6NUoroQlfpdV52xVBk0VcNd2BuUiBsUpjSojhrzElTa6qhsW7N/2q/7gnnOZsYRyUv
	 oeE3d41PjIeOgPsJb1pZfTJ1cdkD+Hcs0O2EieV6NFrfrkywye9/p52xdBh+Zb49fSzy4
	 tiMM9YE5wCdFs5aGdxEj0djXg5pweNthLTL5Ism6P62JmUu1cVB5kUgfFVGganAs8hSgG
	 REfUavhVtV268nHIDeXupRpeKmlGWXqMukEmYe50x2SAPoVEivK+5iy9q1w+ya1MYBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C5sdf0Bh;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 585FE606A32F
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 13:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 585FE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C5sdf0Bh
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f540ba08b3so17538355ad.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 05:25:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797600329; x=1798205129; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OZLgPp/gpr3StzSdbu+aoortVHOTUouatkIfLZW90zQ=;
        b=C5sdf0BhUjc0my0bxqW0XGPlp1GUEo00OC8SFKdZJHAsN3d5aLFLyyQFWvpgu5yW3w
         /fihTS3BT/8YPrRY89xciZ1o/PE3Rbo8XJo+k+cgAfZ324QttRNGqPnn5KwE5mMvQkha
         rwkv99S4pc6Z8O6vy1SseukukhgyT8zaQFsDwyfkYp1craKdgf/9SRX5eYqL/BVnQkWH
         7SOcLqJ6gEP6NEopFbN/tWyP/RUpOL32n+P1gYf+KqNgS93LvIinwRClDZ2g9c+gwOK4
         YBAW1Kp7kP7U6XZ+x/ewYcZRmqOLWsZx4aILSC5kBf94hKgvemBSGgMbh8kN3n8GquRJ
         ixfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600329; x=1798205129;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OZLgPp/gpr3StzSdbu+aoortVHOTUouatkIfLZW90zQ=;
        b=A4K1SpjeAmlAptOmMQkaP+zTgyRe4+riLIZcT2LxYh1r+7mkqnjwig8Vgk+O9zv2um
         jTcNin6prjiIzGVVMlhlXpi8R1ZoDY0xtZfT0/E193M2E5k3EDfOGs3bEn9HmHwgvZTJ
         uPw0wv46GX5RZPtt8lXGVE9iTSI3kBkmwCUoPF/nIDPvzcf5sAEk5JmBPiRgtEbn/YKK
         uaN5Bcn+JOoY1CPpAsBLERHgsSs0H03RdPpgMnzK1jTiyC20RIFVilBuBmaKtUJk6stn
         YTUlMRLeX1+1CEY6RivrLSXPnN2lYdVZWXzWAmOWTR2IGBltvVgeaAGXPMfeEGenc28k
         sQ6Q==
X-Forwarded-Encrypted: i=1; AL+hErGw/qIpYIp0OKoAKl2gkSMA5HNAGl0t/DYitt8mhEUHf35Gf1Uxp/TwV4jh8p6/2P+DLW1PcIQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGweLGPQGK9sxUs+qZsCCjHU5zqDyXdHNvfLyK8kKyTYEK7bOta
	EpAMTOIBLcDA+Ef6PJJPkRV7vn+Q5GKaeAQt4KhCHTFy7m3xYFO66Qz+r6rLq7Ne8oYg4kgFaEz
	O/3/jOA==
X-Received: from ploz23.prod.google.com ([2002:a17:902:8f97:b0:2ef:dfba:4d60])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:32ce:b0:2f0:4168:fb35
 with SMTP id d9443c01a7336-2f548eb9274mr50810715ad.11.1797600328468; Fri, 18
 Dec 2026 05:25:28 -0800 (PST)
Date: Fri, 18 Dec 2026 22:25:28 +0900
In-Reply-To: <20261214062028.1840087-1-xuanqiang.luo@linux.dev>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214062028.1840087-1-xuanqiang.luo@linux.dev>
Message-ID: <ayU0PZXA9siWI-gE@google.com>
Subject: Re: [PATCH net v2 1/2] tcp: do not queue post-FIN segments in tcp_rcv_state_process()
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Xuanqiang Luo <xuanqiang.luo@linux.dev>
Cc: netdev@vger.kernel.org, Jiayuan Chen <jiayuan.chen@linux.dev>, 
	Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>, Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Mon, 14 Dec 2026 15:20:27 +0900, Xuanqiang Luo wrote:
> From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
> 
> In TCP_CLOSE_WAIT, TCP_CLOSING, and TCP_LAST_ACK, a FIN has already been
> received in order, so RCV_SHUTDOWN is set and tp->rcv_nxt has advanced
> past it.
> 
> tcp_rcv_state_process() currently only ignores segments with
> !before(seq, tp->rcv_nxt) in these states and falls through to the
> TCP_FIN_WAIT1/TCP_FIN_WAIT2 check:
> 
>   after(end_seq - th->fin, tp->rcv_nxt)
> 
> An overlapping segment with seq < tp->rcv_nxt whose payload ends at
> tp->rcv_nxt and carries FIN (e.g. seq == tp->rcv_nxt - 1, 1 byte of
> payload and FIN, so end_seq == tp->rcv_nxt + 1) bypasses both checks.
> tcp_data_queue() then treats it as a partial overlap, queues it after
> the FIN on sk->sk_receive_queue, and advances tp->rcv_nxt.
> 
> Repeated segments keep queueing post-FIN skbs, leaving SIOCINQ/tcp_inq()
> non-zero after EOF and causing __tcp_close() to see unread data and send
> an RST (LINUX_MIB_TCPABORTONCLOSE).
> 
> Per RFC 9293 section 3.10.7.4, also ignore segments with
> after(end_seq, tp->rcv_nxt) in these states. Pure retransmissions
> (seq < tp->rcv_nxt and end_seq <= tp->rcv_nxt, such as retransmitted
> FINs) continue to fall through to TCP_FIN_WAIT1/TCP_FIN_WAIT2, where
> after(end_seq - th->fin, tp->rcv_nxt) is always false (given the
> tcp_sequence() bounds), and reach tcp_data_queue() to trigger D-SACK and
> an immediate ACK.
> 
> Note that overlapping segments carrying new payload past tp->rcv_nxt in
> these three states previously fell through to the TCP_FIN_WAIT1/2 reset
> path (LINUX_MIB_TCPABORTONDATA + RST), and are now ignored just like
> seq >= tp->rcv_nxt segments.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/sashiko-outbox-233462@kernel.org/
> Closes: https://sashiko.dev/#/bug/linux-ddef83cf-eb5a-48d6-b4ef-687a557a5260
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>

Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
