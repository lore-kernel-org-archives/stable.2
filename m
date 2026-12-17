Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494590;
	b=sHvJc4DHX+7wsGMh9eyQdr6XRv+r16VzwhpEPjP519Hs+onhyxdYevNQ2anKlkLFBqlp
	 szMzpI1Y6HUd9Qv7duUeCsywXFROBehBz5fc1GmpoDWUKfDPqO+c9lsXppedhcRiO7sIe
	 r54xTl8P0NNWikQfKZdMBbsJkw5icy/5NPaMx1qcCZHKzUnzooBXkZNI767vwsH1XOVXT
	 ZVA9dsB0AdgUAIR/Q9hG/BF4ksJaaCykh3J/7tsT8ckLwL90fwpMSNxNSteVV2ZTsoqxy
	 HoFvN34QyMdGaWlfnsW2ZycZo26zNIdSCfLovLiPAJPFNbXuFzUA8oma6RITv+47xgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494590;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XMhmgEU6CjZC+H2cfot04Ie0n+TBVfUEE2MpeKA2/Rw=;
	b=yqp3vOYUyDc5uRNJsb4hJuCxqWNiaVCeKkgP6eQkumBG6Ov3z6aEMUF3iHGWpXC+JPeL
	 25F89/SbqLVG8FHAlWUX9wYt8uds6bXmpUb+HgFgTJvmL2JMB20Y8M2nwq6pvVFjwJ1X5
	 Nr8m+ERvex5/BnjWI6Ii6J/gRMHCIWmwfFb2/qxsnMuGXPbfg2ZhOR+1jjlMQSLe8WTdi
	 7h/K0KzMnpiw/q8JGI0f0Eja1/jYUrpaU+io2gonZyQ8u3nszalSlFZee9lyf37L5pgJP
	 lZavemaxSrZS46bc7zkyvDPFzdnt2WpM559hBLGBs1E2YLyESu3y9cLKPbk6zPKs5/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A43rKAes;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0429606A32C
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 08:03:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A43rKAes
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 925F61F00936
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 08:03:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797494589;
	bh=XMhmgEU6CjZC+H2cfot04Ie0n+TBVfUEE2MpeKA2/Rw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=A43rKAesW0Mwq3/ZRPL4i3Ya13D2bq1YpPcC9hSQbvvDqAeL4FCFfBVdC+qvtygm1
	 CVmmW1bX6Z06IRn8X2c29zQiDMn5IeTv+bznk3+PJXNjF/ZdVILfop8j3AxeY0VA2P
	 QMkqzlBQ5umsxizimPZxPUxZOiJWQ+VYwYcDCavzrgMtbJ/7iVbqwkrbfw0HSr5Cbn
	 vSu/dA10in5NSUa2/ILecM8SjOAogkGg9VF3T14US1ZW44JFXL7ey0kfab+QjHdp8H
	 Ax3lHM9+8TP2p9slanD5nGCCQi9IAi8xuyop/HhqcMGcD8ey5Msg3WnJ34H1r01E9h
	 rhKzHYL0cIoNg==
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-71dfdc6c0a2so347017eaf.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 00:03:09 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFxseSLhaeE4vxs6h0KGtpv1FxRSLJ1IIJLGH5T+4twxU5zWQV/8LGhxXC3NDkY/Il+9x+sq3w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJgbz3xNtxrbwT3vYRkapWpy7jIT36UD1cNxImsyUjwlRV+KsY
	4/ZikL/wq4sShXgeoUnerQJ22aZ5OJOqQBc9b6kiBfNoCtpzkFK0jfLrAaUnFO9QfyVMmo+vSfY
	SUlaKtN28JK/KthC/JcHYOKiNhcHNrKE=
X-Received: by 2002:a05:6820:2916:b0:71a:f35e:584c with SMTP id
 006d021491bc7-725d7c6e8dfmr677758eaf.43.1797494588829; Thu, 17 Dec 2026
 00:03:08 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216174200.447232-1-edumazet@kernel.org>
In-Reply-To: <20261216174200.447232-1-edumazet@kernel.org>
From: Eric Dumazet <edumazet@kernel.org>
Date: Thu, 17 Dec 2026 09:02:56 +0100
X-Gmail-Original-Message-ID: <CAL4Wiio_7O2T=WgKP8Te+-SUDuL8_KWOwRbdx8yM0rt9MFjxKA@mail.gmail.com>
X-Gm-Features: Aa3M54rfAqPEGlfWPOEBfnV651xAq5-U_XP23gbYdobekQXEga30UMorc7EeWOE
Message-ID: <CAL4Wiio_7O2T=WgKP8Te+-SUDuL8_KWOwRbdx8yM0rt9MFjxKA@mail.gmail.com>
Subject: Re: [PATCH net] tcp: reject connect() of a former listener before TCP_SYN_SENT
To: "David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Neal Cardwell <ncardwell@google.com>
Cc: Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, Manas <manas@hacktron.ai>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mer. 16 d=C3=A9c. 2026 =C3=A0 18:42, Eric Dumazet <edumazet@kernel.org> =
a =C3=A9crit :
>
> After listen() + shutdown(SHUT_RD), a listener is moved to TCP_CLOSE and
> unhashed; inet_unhash() records inet_csk(sk)->unhashed_state =3D TCP_LIST=
EN.
> A subsequent connect() then enters tcp_v4_connect() / tcp_v6_connect(),
> which set TCP_SYN_SENT *before* calling inet_hash_connect():
>
>         tcp_set_state(sk, TCP_SYN_SENT);
>         err =3D inet_hash_connect(tcp_death_row, sk);
>         if (err)
>                 goto failure;           /* -> TCP_CLOSE */
>
> Commit 8cc3aef0cb19 ("tcp: Do not allow buggy transitions between ehash
> and lhash2.") added a guard that rejects this transition, but the guard
> lives in __inet_hash_connect(), i.e. one step too late: the socket has
> already made a transient TCP_SYN_SENT excursion before it is rolled back
> to TCP_CLOSE.
>
> That transient state is observable because a SYN that referenced the
> socket as a listener before shutdown() unhashed it is processed on the
> lockless listener path in tcp_v4_rcv():
>
>         if (sk->sk_state =3D=3D TCP_LISTEN) {
>                 ret =3D tcp_v4_do_rcv(sk, skb);
>                 goto put_and_return;
>         }
>
> This path takes no socket lock, so it is not serialized against the
> lock_sock()-held connect()/close() running on another CPU. It can observe
> the transient TCP_SYN_SENT and drive tcp_rcv_synsent_state_process() ->
> tcp_set_state(sk, TCP_SYN_RECV) -> tcp_send_synack(), which hits
> "wrong queue state" (tcp_connect() never ran, so there is no SYN in the
> retransmit queue), while the concurrent close() -> inet_csk_destroy_sock(=
)
> trips WARN_ON(sk->sk_state !=3D TCP_CLOSE).
>
> Perform the unhashed_state =3D=3D TCP_LISTEN check at the very start of
> tcp_v4_connect() and tcp_v6_connect(), before any tcp_set_state(), so the
> illegal transition is refused with -EINVAL before the socket state is
> touched. The __inet_hash_connect() check is kept as a backstop.
>
> The issue was reported by Manas, together with a self-contained userspace
> reproducer; no kernel changes, debugger, tracing or packet injection are
> needed to trigger it. It races an incoming SYN against shutdown() +
> connect() on a listener, using interrupt timing (timerfd/epoll, a method
> adapted from the kernelCTF CVE-2023-4622 write-up) to delay the CPU
> processing the SYN on the lockless TCP_LISTEN path while the listener is
> unhashed and briefly moved to TCP_SYN_SENT on another CPU. On a qemu VM
> with at least 3 CPUs it reliably observes the former listener ending up i=
n
> TCP_SYN_RECV after connect() has returned -EINVAL. The fix was prepared
> with the help of an AI coding assistant; it builds cleanly with no new
> warnings and passes checkpatch.pl.
>
> Tested against the reproducer in a 4-CPU virtme-ng VM: the unpatched
> parent commit hits the bad state within a few thousand rounds (former
> listener observed in TCP_SYN_RECV), while with this patch applied the
> reproducer finds no hit over 500k+ rounds. The TCP selftests (the tcp_ao
> suite, tcp_port_share, tcp_inq and tcp_mmap) pass on the patched kernel
> with no new warnings.
>
> Fixes: 8cc3aef0cb19 ("tcp: Do not allow buggy transitions between ehash a=
nd lhash2.")
> Reported-by: Manas <manas@hacktron.ai>
> Cc: stable@vger.kernel.org

It seems I forgot to sign this patch.

pw-bot: cr
