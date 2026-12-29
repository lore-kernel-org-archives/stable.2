Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510095;
	b=Xag/l5oFkXXIwZlHHqK352A4vSE2CywOptxKj+z08a6kkR1kWlLa3/yeO51hHVVWNZeo
	 2Fn7R5mvSxNeleiY4wYd8qwqM+evW8fQmtTONTLr/Jr/NQxOC+BYzCqxWgYd+qrkejqrj
	 1iHRa27LF//3YAxLDao412lnzsD0uWjUhZnKVG9t1U56co/EfOvMfPw2Iumj7YokrR/AH
	 HCaBnzi+7wFjMvRZmn9c79Mnh5PoisQN++swQplme9aEXknDo4GCEseoySoUDZOV0yup2
	 3L6DaUIfBPbvRmSEdlPdlA6EAPQrknH/Yr1Ha11YoguKiRRgGrGxeuMEssJEgb/hTTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510095;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xILL763aThSPLeKIA8cZJ8pMOBe8KJvJC7mqgvnL+f0=;
	b=q96Ocdka3FKt1Lad3bTnXcdB9tSEvT9n94f+YVEZXd6B9ceUteWZClqB0Qln+uWmCmTI
	 meaxoUJE3waFklOEYT8A9kZeh2vpzdyi0knTs1IVIStwp/eBWWwGNiATpv7wz5rZx26OX
	 IrRZYhXoEuCCoPOHctOB8eY33hYejcrq8kgb9ooOkgql0sogFey9zjbNWB1YONSkqBnDj
	 EXGQVDz4nUHFK62UAgxbU0i7UClpd2M5dj2HyUabcCw/XPXldzpOb+0MrYwr0fedXdGgk
	 i3Yva12SBdPJTg7meiVhEVySyJ6TO20LyDpAR/7UHqbB7naFKR38qP7dQh0wQ1CGRXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TcBVBuJO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96453606A31F;
	Tue, 29 Dec 2026 02:08:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TcBVBuJO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D50FB1F000DA;
	Tue, 29 Dec 2026 02:08:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798510095;
	bh=xILL763aThSPLeKIA8cZJ8pMOBe8KJvJC7mqgvnL+f0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=TcBVBuJOLsyVAiFiquTOAelqt9edXgaOuV4xsqNrbzTCTiKiT7z4igPsq5TKf3T6l
	 sE/Se3Z4OecGBzbxyWEreIOQrOK5v+S6F86DpRqwj6g01gT+FyVWsmKLlC/3kNGEWg
	 XFKJmJczoAToVzSiYSYVRLfVU16PiVspKoFJ/9Fvd8YrST6eo6d5ZiD2xOJe1crR0S
	 rWyr7PpCFIIuGQN1Ws87cv+L/yCE6gWWM3Rs+uZmn9CL3nZz8nXbhnextOqKSDb0ro
	 ERDSsYC+gHQiLsXIj5K4ckTNXrl3f7Fm9Sj2EBSwBpkHi9mGhVb5QhLtXfxQzMCgdS
	 6B7nwmH//bGQw==
Date: Mon, 28 Dec 2026 18:08:14 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Jimmy Chen <chunchichen@linux.microsoft.com>
Cc: Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 "David S . Miller" <davem@davemloft.net>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, Jamal Hadi Salim
 <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, Meagan Lloyd
 <meaganlloyd@linux.microsoft.com>, Thara Gopinath
 <tgopinath@linux.microsoft.com>, stable@vger.kernel.org
Subject: Re: [PATCH net] net: sched: fix lost TX wakeup race in
 net_tx_action()
Message-ID: <20261228180814.69191706@kernel.org>
In-Reply-To: <20261218060752.360161-1-chunchichen@linux.microsoft.com>
References: <20261218060752.360161-1-chunchichen@linux.microsoft.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 14:07:52 +0800 Jimmy Chen wrote:
> net_tx_action() clears __QDISC_STATE_SCHED with clear_bit() and then
> runs the qdisc. For a locked qdisc, the dequeue path then checks
> whether the TX queue is stopped. clear_bit() does not imply a memory
> barrier, so that later load of the queue state can be satisfied
> before the SCHED clear becomes visible to other CPUs.
> 
> netif_tx_wake_queue() is the mirror image: it clears
> __QUEUE_STATE_DRV_XOFF and then calls __netif_schedule(), which tests
> SCHED with test_and_set_bit(). Both of those are fully ordered.
> 
> With only one side ordered, the following store-buffering outcome is
> allowed:
> 
>   CPU0 (net_tx_action)              CPU1 (TX completion)
>   clear_bit(SCHED)                  test_and_clear_bit(DRV_XOFF) == 1
>   qdisc_run()                       __netif_schedule()
>     queue stopped (DRV_XOFF == 1)     test_and_set_bit(SCHED) == 1
>     -> nothing dequeued               -> no reschedule  

Looks legit but our favorite pattern is to pay the cost of the barrier
only after we found that DRV_XOFF, and do a re-check.
Can we change qdisc_maybe_clear_missed() like this instead?

  -       if (!netif_xmit_frozen_or_stopped(txq))
  -               set_bit(__QDISC_STATE_MISSED, &q->state);
  -       else
  +       if (netif_xmit_frozen_or_stopped(txq))
                  set_bit(__QDISC_STATE_DRAINING, &q->state);
  +       else if (q->flags & TCQ_F_NOLOCK)
  +               set_bit(__QDISC_STATE_MISSED, &q->state);
  +       else
  +               __netif_schedule(q);
-- 
pw-bot: cr
