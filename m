Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798579184;
	b=rzqcyGdteiPEeoyrNE5YlH4UmcuW6fJ5Y8QjQqGMTM/an1Pzjn9TSY+PG8mTRKrrdFIV
	 WYkcMnxrMXSeNZc7FVmIseYnRs1R8JMraXwchLzKnkkb2FNeBYeVX4HxwDZwAxBQ012Ti
	 2Li5HcfTDbYQR4+wM1+wmuDHXNcgqrGkNJ9ppOGUe3LwA6+K56ax4pKHvI1x417xAekH9
	 TfVVfPq0VKHHe70JpCXm6+65ofEZBp+NOIpIFOijKyc7cPXvL1oeXh0gvdozRuIPs8CQL
	 MAuNLaDej1uBEDqXZtfMyV6hlH7KVUzFvPrsxGlu473MWUxCl5gqR+H1hNmAXU63BzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798579184;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=TnbpuU/wHX7sw4Xg1KgGGEfclz0A6OLWDtVDAG4dCqE=;
	b=q5DHZKCWkcxKlYeKTHeIKtUpNfpFWb4zWf35On+dqtL0fO3AY+U92G/szDCMdkJrRfe2
	 FS4MRX1xDuj29Y/BQQq1jB5oKElSCbYRl8Snmog5BjrgblxhB9ZXQVEVR1eWi49V8j3KF
	 PvtI6yHarww+NMnT3cBUfz5IgFzz8ciQ/JFEjnJ1ukZNu+wHzNETWVf+y+WrKauDPkZre
	 17Swvu/XeT9/KWqBKbUfaMnPOSB8O2myHTSmRYqCfC1e/oPNIXmugsZuZm2xZgyA4h6tm
	 AaKmYdqclOGkIewli9f+3KRptTQClC/K2SfA2GCnsuEinHHEQFokX+SS/ZwqPBEgxng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=QNvKJ5aw;
	arc=none smtp.remote-ip=185.70.43.20
Received: from mail-4320.protonmail.ch (mail-4320.protonmail.ch [185.70.43.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E07E606A335;
	Tue, 29 Dec 2026 21:19:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E07E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=QNvKJ5aw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798579181; x=1798838381;
	bh=TnbpuU/wHX7sw4Xg1KgGGEfclz0A6OLWDtVDAG4dCqE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=QNvKJ5awRHhipehdmrA+aSqtO5jdjgkQAIzW2jNatbZpIEwKlg/9s2j6MCMgDBiL4
	 Ik0yM5diQqeHVptC8KimQrAlRIEfDJbPhNbgUfsJJ6tinQghiH7wrJA/bfsUOwiJ0F
	 hlXpysOEF18QfIuvPfpE6Rn29ez5/k3s7+yc3AShp9Mec90598u3y2vhk6osefaLYx
	 mPbkz79r5SmVH5zl/mEbKhjj5bkEqyaoSSKSIPaxM4DrCBGvjzgUKTNDEKitYRJ3O6
	 rp6ixBBdo4WDz1iZ9wIXWPLyJ9g1XOVcJRc70iUhVRDlI+xFG9DxZuar9/L/jruZ7n
	 AImb+jK6FuAaQ==
Date: Tue, 29 Dec 2026 21:19:37 +0000
To: Dominik Frisch <dominik.a.frisch@icloud.com>
From: Yun Wang <arsenova@a7snv.com>
Cc: Jens Axboe <axboe@kernel.dk>, io-uring@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] io_uring: start a linked timeout before the first attempt in io-wq
Message-ID: <G_fvuCd1pycFa9BlcsKOxMcWxOYdYixJi4-gkNxJELjIgOEJPkSqA0lUCOIbh9u3z4wilkCLoZa4koQFKNCwAWN-_Y5xPcgjf4TvGXLCgSw=@a7snv.com>
In-Reply-To: <20261229184643.98541-1-dominik.a.frisch@icloud.com>
References: <20261227180629.76244-1-dominik.a.frisch@icloud.com> <4b7a155b-99e4-453d-bea5-cb261cd54d33@kernel.dk> <20261229184643.98541-1-dominik.a.frisch@icloud.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: e05b86720448321066623b743d09bb7cbcd1ae06
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Wednesday, December 30th, 2026 at 2:47 AM, Dominik Frisch <dominik.a.fri=
sch@icloud.com> wrote:
> Start the timeout in io_wq_submit_work() again.

This works for all three kinds here. I tested it on c67911f7fb42
(io_uring-7.5) in QEMU, x86-64, with lockdep, with and without KASAN. The
liburing test from PR 1718 passes, too. It now has a multishot read as
well, which fails with v1.

Tested-by: Yun Wang <arsenova@a7snv.com>

There's one more case that hangs, with and without the patch. If no
worker is free, the request waits in the io-wq queue, and its timeout
isn't started:

    IORING_REGISTER_IOWQ_MAX_WORKERS, one worker
    A: SPLICE from an empty pipe, the worker blocks in it
    B: SPLICE from another empty pipe -> LINK_TIMEOUT, 100 ms

Neither B nor the timeout completes. It's the same without a limit, if A
and B are IOSQE_ASYNC writes to the same file, and A is stuck.

On 6.14.4 B is canceled after 100 ms. io_queue_iowq() started the timeout
there, and b53e523261bf removed that as well:

     static void io_queue_iowq(struct io_kiocb *req)
     {
    -       struct io_kiocb *link =3D io_prep_linked_timeout(req);
            ...
            io_wq_enqueue(tctx->io_wq, &req->work);
    -       if (link)
    -               io_queue_linked_timeout(link);
     }

If I start it there on top of v2, B is canceled again.

> The linked timeout cancels by user_data and stops at the first running
> match, so I think it finds the request of the previous loop, which its
> worker has not let go of yet.

I see the same here. With KASAN, ltimeout-iowq.c hangs now and then, and
it doesn't if each loop has its own user_data.

Thanks,
Yun
