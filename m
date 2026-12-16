Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455160;
	b=3u8U6RC7Eg2BzIMRv7ssE5Q20EuN79eRdgURVi5uzG95Eoqv7pM4TkWN5AuX93o9sIqq
	 FH4GolBXukau+Bew4OkdqiVxqd3D0CRFKV6jEFX/AJ4KXeO57R8VrqkeeYHju52mYNTAT
	 M9UXu46cbtf4X1h3a6y4ChcIuQROh0tJewF41EQITdaIjF8B63aSRavcwIAXNPFwLd5/Y
	 z7kHw0hscW9stiXQr5VIr1Yv+P257MsXvJqa0S5CB/lNIXXfdZ0JdtR16astt62afVjv6
	 8y9Ob/7qaEscenLUfSgvFbtlb+DQfqTw0CbEB8TRtgj46r0ir8b70xe6hlwiCqmD1rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455160;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=f85CdvwpTSQxOZDNjSAltIEld3STmcDc6V6ePdzntW8=;
	b=sf75w4geh3fi3YrvBvIcmdQtYKC3uawejjFJhmvkqmbDKcI7c/eNfs+9cncPNMeC3yZL
	 g42+YkLcWtBlP8Rs0EQhOZuqU49N75mtF1E2dEzSvNipAKrAvTg622MBVnL31dvjjD0B0
	 fB0ENWtn4UNzz6UdteXnU9gtDh2QxGo4C8m4OsjxsumvGLEgijlRNsWSG+If4CuTLWecE
	 IuOa4t/xdy+E7MNFrcJN8C/uzXPyb7i6bgZTyDe2woqfe0OYVUEcKXwbiuv2eVmv7ydge
	 EyRq2Q0/AlXAeYay1qNy237M3cRXn5lPwS2VzPeVXjUBAW4MGFHIKSsFzbUilCtCVEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BH6nhqr2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4176606A33C
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 21:06:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BH6nhqr2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B069D1F01567
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 21:06:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455160;
	bh=f85CdvwpTSQxOZDNjSAltIEld3STmcDc6V6ePdzntW8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BH6nhqr2RBmzKb65xgLVZ+KJj2/vY/Ce/vuXSTudEaSvkdSIwl92UBJE2CZnhHcXU
	 3HCikSxeWpAMgORawgAewWrqH7eXmwN3MW2AhVvMp62/ZuWt4kzKBwmiT2jwABbZuM
	 KsRQ9qtk45efn0KOwsKtxJ2rXjcSPb7/6mapR759KPYaDCK4WxNmdvhSx25bJA/1dC
	 faGtJqAnIY2GMRYxhxEYLJsHEsxY4Yv0MBsra/0Iox4SBc21/LYULtr5cnXTBs+JUp
	 Xex04SANGk/RdtzF3muM/PxT8flcdrv3Q+TTalQGkJdtRQSBrN/r8Im2WheSzkbvIy
	 EcuG/fN5xuoZA==
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-50bbcd8b12fso25385fac.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 13:06:00 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFcNTh+Tl3k7yuLBEOHEHtBa4/GIGs2a/KVTC4wsmXfm5tkb+8rUcBY1rHkUKL1sch5VMvOwE8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJyxlXQA7Sv6qSnsBir9vtH1/wR4eN/ZkQdpxQhRIsSZm35x0i
	Z5wkR073lO5I6gpCGkbgf4vy0q5XlhdGOex1I/qU++cHhs4wd/5nT1iFWt5QRlO1YsoD4n8IHkX
	wGJn0gRGOK1fVRnYlD0DZH+HhkjGIliI=
X-Received: by 2002:a05:6870:7999:b0:485:d31b:775c with SMTP id
 586e51a60fabf-508c5483c75mr3775929fac.26.1797455159971; Wed, 16 Dec 2026
 13:05:59 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-tsecr-reqsk-ack-v1-0-de83533e284d@hueske.digital> <20261214-tsecr-reqsk-ack-v1-1-de83533e284d@hueske.digital>
In-Reply-To: <20261214-tsecr-reqsk-ack-v1-1-de83533e284d@hueske.digital>
From: Eric Dumazet <edumazet@kernel.org>
Date: Wed, 16 Dec 2026 22:05:48 +0100
X-Gmail-Original-Message-ID: <CAL4Wiio+XNZkaXfy7jESkqi6hgLBzouM6T_CA+_3+zEdhWzx_A@mail.gmail.com>
X-Gm-Features: Aa3M54r7MZqhy11WCj44K9EVfVyzwc_X5Bn5W2LKFLulM-VKxohuAtgHkspWcvI
Message-ID: <CAL4Wiio+XNZkaXfy7jESkqi6hgLBzouM6T_CA+_3+zEdhWzx_A@mail.gmail.com>
Subject: Re: [PATCH net 1/2] tcp: record the TSval of ACKs sent by a request socket
To: tobias@hueske.digital
Cc: Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le lun. 14 d=C3=A9c. 2026 =C3=A0 19:45, Tobias Wiesing via B4 Relay
<devnull+tobias.hueske.digital@kernel.org> a =C3=A9crit :
>
> From: Tobias Wiesing <tobias@hueske.digital>
>
> Since commit 3ba075278c11 ("tcp: be less liberal in TSEcr received
> while in SYN_RECV state"), tcp_check_req() drops a segment whose TSecr
> is not between snt_tsval_first and snt_tsval_last, the TSvals of the
> SYNACKs sent. A request socket also sends ACKs: for an out-of-window or
> PAWS-rejected segment, and as the challenge ACK on such a drop. These
> carry the current TSval, which is not recorded. A peer that echoes it
> is then dropped (TcpExtTSEcrRejected) until it retransmits with an
> older TSecr after the next SYNACK.
>
> Without TCP_DEFER_ACCEPT the request rarely outlives the third ACK, and
> the next SYNACK retransmit follows soon. With it, the bare third ACK is
> dropped, the request stays in SYN_RECV and no SYNACK is retransmitted
> before the defer period ends. A client that sends a keepalive probe on
> the idle connection gets such an ACK, and its first request is not
> taken before its first retransmit after that SYNACK, which comes 31 s
> after the connect for TCP_DEFER_ACCEPT of 30 s, Apache's default on
> Linux.
>
> A listener with TCP_DEFER_ACCEPT of 30 s, a client with SO_KEEPALIVE
> and TCP_KEEPIDLE of 2 s that sends its request after 4 s idle, on
> 7.4-rc7:
>
>   before: request read after 52.75 s, TcpExtTSEcrRejected +9
>   after:  request read after  0.02 s, TcpExtTSEcrRejected +0
>
> Record the TSval of these ACKs in snt_tsval_last. The accepted range
> stays between the first SYNACK and now, which SYNACK retransmits reach
> as well. A reqsk ACK that races a SYNACK retransmit may store the older
> of two TSvals; the echo of the newer one is then dropped once, as with
> two racing SYNACKs today.
>
> Fixes: 3ba075278c11 ("tcp: be less liberal in TSEcr received while in SYN=
_RECV state")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tobias Wiesing <tobias@hueske.digital>

Reviewed-by: Eric Dumazet <edumazet@kernel.org>

Thanks.
