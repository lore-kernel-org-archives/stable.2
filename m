Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797609255;
	b=jSQqDV3j4vLY0cwoviyAsqVTITFpdJaEN7y985ALiGzBGd2lns0zFaTakrAs2QQ+UbnI
	 XZuIDIaLQWozHB5aI/G7dNNnjWo/zJFMqQqVNx0fSP6zek3UhjO3rq8wFi4l0oE0EExaa
	 Daz001XRW2FZEIg2hAYMbIJYxQLzb3Vl6Il6ninG+qe08DJvUyNBRPIJgC1n8Rja3ahSD
	 3AJ9U5BdUSyNu6x7ApSR9u9Aj7hYk2urXN/4P5PVtN7tlMaXH+rwjfX7AsVihUg+vyWEn
	 piNXwyID550yfusjuMpHheSIYECwWtVWCKnvwbF/Py0jcJJyq/4qw97gmA2UZP2IJlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HzdG141pGIlCzVepJQHXBVjPuYXg7yVAVimwr7AdOXw=;
	b=rEASVX3uvM0fBlF9S5JzzgA4VPO0dXIv7ApLoLC7CERhxD5M3xPXGMsbxebPcwg2MG4d
	 DVHvrwbJt2ivyZ71bVWwWZqDSXqMuMRcwPPhno4FInp/4ohTgtA6rK1qku0w2iwEr1xv6
	 ISCC8xXYMxtDLOlozyjNdyFSKbsjI/z4qRIt/LiZqTgG2HFOz2Zdh+tkGHfE5ttWPPcFo
	 Fo+SiymyHlvV0eiiAqqMBfV0lxQQjUbC7dnO6fdQOA99ccRBzFAOV7obMz2Ca4Te8llPA
	 wSJa/meSKDD3PNFEAEcJKOKfUTjSlfAOFwQ4KdgcFeoDUPvEUW0McnOLHKdXte/OySA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CwDn6LqH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9860B606A33B
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 15:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9860B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CwDn6LqH
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5605ae666fcso5881cf.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 07:54:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797609253; cv=none;
        d=google.com; s=arc-20260327;
        b=WmNFsQbgr7vWkwKkcB9XH+6nGxIhHPkum9HNvt8Nr38hojv5GSFvo2R+qTLkSlnBFl
         Zfh2mNWSEpnYvt+Dh+msTbpzqlWxQDRAVrKgw0k/i1h88aZt2i3Rkpt0rtxYEzv5Wt4m
         ZJo9Cx9TrOffMhzi+O22XQ3qkIqs93j9Ti/iTmeOJJ0oNI+IwyKqnU8pVS/oN3GuPgjY
         Z6NklgXoiRxOqS4Bb/3J8I4Ikno22YvxdL0ulbsSoUJFkKdGoBWtqypLles3ik7492QL
         FLejpjZUG4dS8NYBizrBfpM0byeTI63e1gre4SOFofC1wBqqr5tvJEDKCYDjzGVZiP1h
         DGvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HzdG141pGIlCzVepJQHXBVjPuYXg7yVAVimwr7AdOXw=;
        fh=HPWkogzZjCZZRy7CwPVB7VgLQhrLdx7awj73CkWnoW4=;
        b=aVHumutUn3hdlAdnsn0Ra4F5+FW/dNhjhqyWjIcH0BDAFdnyh+9KksRWpK8D1erjFz
         msMw5oFpCu0lZwaqSwCLI7znsf7rigTOUiAbTqgktvBJYf210AtnAghIyF21YP6LEFGh
         K4IDNy9MPY4LR8kHwMth7nMT0LmdScBHrbRMckD5rVFFyUHLdxP/SiXDGX7xH9U74xfK
         yfqhv9EPm2LaQKD+cPyKFCLssJ2l8/OKlWvoxdG/KTO5b9qT3LHclB7K5mcvs8MsrtPf
         46r3b9MKuon2pVIO1W9sV5N0BvXMiAXWoe2b64FJDH6exF2Fb76IjaRb8A1dru6k8sCC
         J7iA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797609253; x=1798214053; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HzdG141pGIlCzVepJQHXBVjPuYXg7yVAVimwr7AdOXw=;
        b=CwDn6LqHjQJGUvAbfOQOeVqQHtwjrReuSBKFqz63xr3qJ0n/EtLd0cKcVnL+jgpKve
         Jr0NyEP1oU1+nxftQN5YSpvjohB2eDks0fH8c/NCVjACQAuzYg4WTa4Qk4CKYCII/rAg
         5mejwPkKkHJpUMFko3FRszF/R6h2k98pHJRTzcy2VF8os73mnajF0qo4Hrh0s7t9q8cN
         Hli+pJIeA6lr85tWwe4WYipJe6KySIprKW8+oLyhsd96RKJBR9jnK3Bi/lvF3KgoUt+8
         /HjQXdnCreEkBeCtlPkcJ6yFi0yu+lJNfB9yso0Ppfik3OCt1IJoecfGg3mXONtA+/TX
         deBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609253; x=1798214053;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HzdG141pGIlCzVepJQHXBVjPuYXg7yVAVimwr7AdOXw=;
        b=YMWnyUVA+qvYiwXrHdJYNxOm3hTzpiRWIAcI7BSq/9iKRhuV/9P+0+ixhDQEz/NuAR
         5OEigMGmeDpcLvB/OTFTx0mtC4ubZqQjMouc9FSxlSDXEFvtoFdfYMsesutaI7BZWR62
         wucYOXDnKLxz+V8N8WJkmAwKAx1T3LeyStPgU3HmxtwvP9MlXDBUfUdzvFWsbdL9z2kZ
         LEb6cCy1uAtfewdgvWPHAstQcrvsYBsTR1TgSuqbxVCsgp7OoDnFGY0FXiww2e3FbUs6
         Zq7KeMnzA0mos5ygeUh3yI6l4vgCf08NtI+iC7WzaxXaolPraimy4yIifuC6NujTzI8N
         XVqg==
X-Forwarded-Encrypted: i=1; AL+hErF/lsLpxeMoBVmge3DMvYd/+dDYMnh52vCeq7m3fMk3S8en3a/eIGA4vpLFRLKrCFjH2Xd6u9U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsBDX+4QiuHW63uXGcm+4B0Vp8FNr54eDVIGr687EkBHzR5vIs
	KvPRV9n31tNPUGy821S1MAIi0DbjYEWg175NKUgZ63MHkYHtXJbCQHMEOmZenNblgKO5FsjBBWh
	8Y/rQnH1tYx7taGv4JqoeMm9CGK9Z9BILJVvcnv4D
X-Gm-Gg: AZFdTZflPhp1MzVxwPF9EyeVJIAQ6qaFX6xdqPE3GTCh4yzP17At9+Wdh3sZhyZKx7h
	X8E8LotsPOOJIDfcVjA30nDEpmbgN4Czy4FMIJXeN73N15pMQ9rgtAdKP+1IXkztZFkAoliGyMN
	JTzCgkxaUZuj3og+DWIBNymJ54kOGqa6D5e2+5Zjb3DKeLNw6dkpXacn33M7R9/sZqHZsWuKTBc
	CjWksUjfK6++VhDu7uMQFuWt4RBs2CseIy8ulvaoHfq35akR0MTUFWopPIj0gH3vOePu2KD02x6
	FQT3TL/S1FjAOV2514rJJtVpji/8Z9BQe9NuA2WdsJEBS7j49Ff/UXWWHRhdhlk419Ngauf87ku
	zXnznTlsOSCB5cRA+D13c145Y/60B2ORrNY535DJJk3gfxtuw3ZxVxtgxzyaukvHTsIdd5cGeAw
	/+MUJsIyVhwEwRCs8lI9iG2I29iI3Q1dBCAW80mhjAXQx1m/B0
X-Received: by 2002:ac8:6112:0:b0:560:27eb:fc37 with SMTP id
 d75a77b69052e-5605c34f368mr8624681cf.19.1797609252769; Fri, 18 Dec 2026
 07:54:12 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214062028.1840087-1-xuanqiang.luo@linux.dev> <ayU0PZXA9siWI-gE@google.com>
In-Reply-To: <ayU0PZXA9siWI-gE@google.com>
From: Neal Cardwell <ncardwell@google.com>
Date: Fri, 18 Dec 2026 10:53:55 -0500
X-Gm-Features: Aa3M54od4vREltGFHSwmmQF2wUt1RsmQ5ulfnRQQ_Tzn_xw4tZxMJ-vDa8-gzKw
Message-ID: <CADVnQymt4qjpt+UN=aFLXwb1HHfhZkLDisFQcSkGU1XituxX_A@mail.gmail.com>
Subject: Re: [PATCH net v2 1/2] tcp: do not queue post-FIN segments in tcp_rcv_state_process()
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: Xuanqiang Luo <xuanqiang.luo@linux.dev>, netdev@vger.kernel.org, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Eric Dumazet <edumazet@kernel.org>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>, Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 8:25=E2=80=AFAM Kuniyuki Iwashima <kuniyu@google.co=
m> wrote:
>
> On Mon, 14 Dec 2026 15:20:27 +0900, Xuanqiang Luo wrote:
> > From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
> >
> > In TCP_CLOSE_WAIT, TCP_CLOSING, and TCP_LAST_ACK, a FIN has already bee=
n
> > received in order, so RCV_SHUTDOWN is set and tp->rcv_nxt has advanced
> > past it.
> >
> > tcp_rcv_state_process() currently only ignores segments with
> > !before(seq, tp->rcv_nxt) in these states and falls through to the
> > TCP_FIN_WAIT1/TCP_FIN_WAIT2 check:
> >
> >   after(end_seq - th->fin, tp->rcv_nxt)
> >
> > An overlapping segment with seq < tp->rcv_nxt whose payload ends at
> > tp->rcv_nxt and carries FIN (e.g. seq =3D=3D tp->rcv_nxt - 1, 1 byte of
> > payload and FIN, so end_seq =3D=3D tp->rcv_nxt + 1) bypasses both check=
s.
> > tcp_data_queue() then treats it as a partial overlap, queues it after
> > the FIN on sk->sk_receive_queue, and advances tp->rcv_nxt.
> >
> > Repeated segments keep queueing post-FIN skbs, leaving SIOCINQ/tcp_inq(=
)
> > non-zero after EOF and causing __tcp_close() to see unread data and sen=
d
> > an RST (LINUX_MIB_TCPABORTONCLOSE).
> >
> > Per RFC 9293 section 3.10.7.4, also ignore segments with
> > after(end_seq, tp->rcv_nxt) in these states. Pure retransmissions
> > (seq < tp->rcv_nxt and end_seq <=3D tp->rcv_nxt, such as retransmitted
> > FINs) continue to fall through to TCP_FIN_WAIT1/TCP_FIN_WAIT2, where
> > after(end_seq - th->fin, tp->rcv_nxt) is always false (given the
> > tcp_sequence() bounds), and reach tcp_data_queue() to trigger D-SACK an=
d
> > an immediate ACK.
> >
> > Note that overlapping segments carrying new payload past tp->rcv_nxt in
> > these three states previously fell through to the TCP_FIN_WAIT1/2 reset
> > path (LINUX_MIB_TCPABORTONDATA + RST), and are now ignored just like
> > seq >=3D tp->rcv_nxt segments.
> >
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Closes: https://lore.kernel.org/all/sashiko-outbox-233462@kernel.org/
> > Closes: https://sashiko.dev/#/bug/linux-ddef83cf-eb5a-48d6-b4ef-687a557=
a5260
> > Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
>
> Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>

Reviewed-by: Neal Cardwell <ncardwell@google.com>

Also looks good to the LLM I asked to review.

Thanks!
neal
