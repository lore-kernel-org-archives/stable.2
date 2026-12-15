Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364287;
	b=HmTiZ8LNCM9zHPPPfe6dgrUgHzNkwW9Z0HenT/sZa53Dcn5NfnkFoBULZi7kri6wkdfG
	 sZGLyN/Ivmv3Vo/OptHxBQZZl3cW+nV34PXZBsjQb6p0JlR/jYnCvLQLpNenMoovVRKyi
	 sRuImRZz/QTCbNqJ/djoO2fOto0L1MnoRN05U+5M1b1ih1GwkjzLjuDzNvrMN/v382Xhj
	 2581C+e+4wqj659vGwkkTQYhVwS4eU6frULc8Bwj+zOMmde0kouKZdLcB4DCNSmd+Gf8q
	 6KRLu1Kng+xLnanI5boLFqMSoOyrIoc/+GGMOy5t+reiD1v038nzvBscih0mlbWKGrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364287;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WyjpAcZzcmHxgZcwm6ahTVo5FbtGfSoApc7wGZXTtUM=;
	b=ly1cWTiFOkBDQ6tt/qh0boHvBZudZh8/4Hjq/jpYVNcrlCrLH5tQ/6hiigdA61kkgBlf
	 ffp+T0IepTrC52UEHq8ywoITGh69jXZ1QcTyXQqkxNH6qtQGNOVsYJo0YgChN+QhK5H7b
	 dGnh3VhPnm2N140SRgq40llTD8Sb8L8ozD50ArvZH/Nf7Lcoa7tB8pxufoPu26NlzQ4Ar
	 GCf636Ar65v0TgPyB1550w8hmQj+BGIXnmTRBN/LsUh+RXO6w0Zu/c4gzW9NXxiWRis/3
	 jXVteqn1vF5fMrWca+FYugN3N/OI7V1fmOpta2lDkMwCQqcU1ybvgxBbB+BXESZ0XNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBmIks6B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33FF3606A31D;
	Tue, 15 Dec 2026 19:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBmIks6B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DB991F00936;
	Tue, 15 Dec 2026 19:51:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797364287;
	bh=WyjpAcZzcmHxgZcwm6ahTVo5FbtGfSoApc7wGZXTtUM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HBmIks6BRtk5zDxvPZX8Lv04ondz/FW1gKjHb9darkTku1/T7AMqu6GLuSxDA2HxV
	 hGWYjgVxt/+JJB8/0PAcka3pIqCSpwwedkTmCI+Sj8EatW6d4sELJKWRNYDFAh2UX7
	 SS4D2rDkT2BFYLCEKib10JaHRt1Sg7q951wIYwS0Jj96/u2Prw7gj7n9mP+KNL7yox
	 NpbYlyX0gn2NcxrPkhsREkWkSnGFteo3X3lLia9Y9ppILjvQRUDz7ZpRHdvZcV4hPI
	 J6s1XPjBRn0X0r8ApJ3cOab2eyck2StnD5MeGQmZsLyydwy0vE5GegeIZfLqCWqVLZ
	 N/HeDvQkvOVGA==
From: Simon Horman <horms@kernel.org>
To: luob87709@gmail.com
Cc: Simon Horman <horms@kernel.org>,
	david@ixit.cz,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net v4 1/2] nfc: rawsock: serialize SEND_SHUTDOWN and write queue teardown
Date: Tue, 15 Dec 2026 19:51:11 +0000
Message-ID: <20261215195111.946932-1-horms@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207065256.457-2-luob87709@gmail.com>
References: <20261207065256.457-2-luob87709@gmail.com>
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

This is an AI-generated review of your patch. The human sending this
email says "This does appear to be a legitimate concern."
Full review at: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207065256.457-2-luob87709@gmail.com?part=1
---
nfc: rawsock: serialize SEND_SHUTDOWN and write queue teardown

This patch serializes three things in net/nfc/rawsock.c under
sk->sk_write_queue.lock: SEND_SHUTDOWN updates and checks, write queue
purging, and tx_work scheduling. rawsock_tx_work() now returns cleanly
when the queue is empty, and rawsock_sendmsg() refuses to queue new data
once SEND_SHUTDOWN is set.

> 2. rawsock_tx_work() checks SEND_SHUTDOWN without sk_write_queue.lock
>    and then passes skb = skb_dequeue(&sk->sk_write_queue) directly to
>    skb_get_kcov_handle(skb) and nfc_data_exchange() without checking
>    for NULL.  If rawsock_report_error() purges sk_write_queue in
>    between, skb is NULL and dereferencing it crashes.

[Severity: Low]
Is there a concrete interleaving where this can happen?

rawsock_report_error() has two callers:

  rawsock_tx_work(), after its own dequeue
  the error path of rawsock_data_exchange_complete()

The second caller can only run while an exchange is in flight. During that
time tx_work_scheduled stays true, so rawsock_sendmsg() does not schedule
tx_work:

    if (!nfc_rawsock(sk)->tx_work_scheduled) {
        schedule_work(&nfc_rawsock(sk)->tx_work);
        nfc_rawsock(sk)->tx_work_scheduled = true;
    }

The only other place that schedules tx_work is the success path of
rawsock_data_exchange_complete(), and that path doesn't call
rawsock_report_error().

Work items don't run reentrantly. nci_data_exchange_complete() in
net/nfc/nci/data.c also claims the completion only once:

    if (!test_and_clear_bit(NCI_DATA_EXCHANGE, &ndev->flags)) {
        kfree_skb(skb);
        return;
    }

So the callback can't fire twice for one exchange.

The only possible route is outside rawsock. nci_data_exchange_complete()
reads cb_context before it claims the bit. An unsolicited target frame
that races with a new transceive from another socket might then deliver a
stale completion to an earlier socket. That would be a separate NCI issue,
and the commit message doesn't describe it.

The locked __skb_dequeue() and the NULL check look like reasonable
hardening. Could the commit message either describe a concrete
interleaving (driver and context), or present this part as defensive?

> diff --git a/net/nfc/rawsock.c b/net/nfc/rawsock.c
> index f7d7a599fade7..2fa0f05aff2dc 100644
> --- a/net/nfc/rawsock.c
> +++ b/net/nfc/rawsock.c

[ ... ]

> @@ -239,14 +250,19 @@ static int rawsock_sendmsg(struct socket *sock, struct msghdr *msg, size_t len)
>  	}
>  
>  	spin_lock_bh(&sk->sk_write_queue.lock);
> -	__skb_queue_tail(&sk->sk_write_queue, skb);
> -	if (!nfc_rawsock(sk)->tx_work_scheduled) {
> -		schedule_work(&nfc_rawsock(sk)->tx_work);
> -		nfc_rawsock(sk)->tx_work_scheduled = true;
> +	if (sk->sk_shutdown & SEND_SHUTDOWN) {
> +		rc = -EPIPE;
> +		kfree_skb(skb);

[Severity: Low]
Should this branch check for a pending socket error before it returns
-EPIPE?

sock_alloc_send_pskb() in net/core/sock.c reports sk_err first:

    err = sock_error(sk);
    if (err != 0)
        goto failure;

    err = -EPIPE;
    if (READ_ONCE(sk->sk_shutdown) & SEND_SHUTDOWN)
        goto failure;

rawsock_ops uses sock_no_shutdown, so SEND_SHUTDOWN here can only come from
rawsock_report_error(). rawsock_release() can't run at the same time
because sendmsg holds a file reference.

rawsock_report_error() always sets sk_err right before SHUTDOWN_MASK:

    WRITE_ONCE(sk->sk_err, -err);
    spin_lock_bh(&sk->sk_write_queue.lock);
    sk->sk_shutdown = SHUTDOWN_MASK;

Consider this sequence:

  thread A passes nfc_alloc_send_skb()->sock_alloc_send_pskb() while
  sk_err == 0, then runs memcpy_from_msg()

  meanwhile a failing rawsock_data_exchange_complete() calls
  rawsock_report_error()

  thread A takes sk_write_queue.lock and sees SEND_SHUTDOWN

Thread A then returns -EPIPE. The driver error (for example -EIO or
-ETIMEDOUT) stays in sk_err until a later syscall reports it.

That seems to go against the commit message's stated goal that waiters
"observe the NFC error rather than -EPIPE". Would something like this be
more consistent?

    rc = sock_error(sk) ? : -EPIPE;

> +	} else {
> +		__skb_queue_tail(&sk->sk_write_queue, skb);
> +		if (!nfc_rawsock(sk)->tx_work_scheduled) {
> +			schedule_work(&nfc_rawsock(sk)->tx_work);
> +			nfc_rawsock(sk)->tx_work_scheduled = true;
> +		}
>  	}
>  	spin_unlock_bh(&sk->sk_write_queue.lock);
>  
> -	return len;
> +	return rc ? : len;
>  }

[ ... ]
-- 
pw-bot: changes-requested
