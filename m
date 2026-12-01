Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796155442;
	b=TZKlyr7jUyk3RGbwvkOmMgmPZZ6R4lP8K8Vactdg+je42ZZQg6JiSALyh9Q+39mua+vn
	 23qBvddh1jmyfX8affn8l0f4DPQhgZ8CHTJpMLpnWDLHs2LltM7yLKCBvIh4mqooRDjBt
	 uJewC8qTJV7Je27IKPRDKMyd2ZyI4o35s4ARgkEfo8kIxhpb6ZgtO9plYze20S6V+mydM
	 DstBJ4P1wmh3UnNNAy1KpUqxFIwTLn2vkZF1zaJZ8JATMrcYSHKMBgS7JlxKwDUnQUIaa
	 3GOmb5pnE/QnDBbKyuCX3NRhJ7DYxRy0A64q2cWAjRfL70BrcZC8U2eMAkbDANkpA2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UL91ie0tTDhUJsk9XjWtI29VnIa9wskmyCvsE5HtKWA=;
	b=TImqX/yKyXXUmlNOiO31p0rNfMmnnaoavNuhjSM39NryApWDEDTItKuE14USK6jgQK2P
	 kFjX1n8clYdzlgHE7N3uWod+FhxiU4nqDiORKSIe4mrEVOKmD5wLB40biqohpcx3Zy0dy
	 qcOJGZvpkfnQ3hYkED70sjeZg3arTpn76yqBnFVTWMW93DzYk1wSmdMegI0+5mbEhDi6b
	 tYzE8xOndZ9De/RbVzeZUNGZG0N0aYegGGcSCvrjk0TP07fJ1Y9i7AqBfMthBHsg6LmGS
	 K5Oab+vcNPFI0c7KjaBZcw09C/tT57YEam8Rs38j1z01zMWJ/Q3BDBDz8zsm32790XQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=X5k0O1ny;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27ACE606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 20:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27ACE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=X5k0O1ny
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-6b199e4ba99so757992eaf.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 12:04:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796155441; cv=none;
        d=google.com; s=arc-20260327;
        b=GTUBdnjBERPqqAPCRVSn3rFcg+AMfK9wNDoGUjgknwpHvzc6iHNwkJNpuhozffwcM/
         ei7cMZ7Fi9ei412zLcUr97ZUK/x7WnylPf0AdvO9KxDovIyJApL7N910LfzWbucMgx0i
         nytHOEuq7YtS4Fn0BDPHdqfvyc9AAlTchdDKocNFGxZiGbTvXFYfBGN6GVton6BK5v3p
         ETVSjJTDU2BIAMdSTy4QAIgHjhpZ85C3wFfSzXn+WYANLbap1/OKcO80oGnFrxoTRYug
         QlWmpDfxuFBtUa7Dk0QpT0sJYICJsJPJNIuAbJWkKkVUZ+4rOnZ/4ESSR0mltqsCbjmm
         e37Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UL91ie0tTDhUJsk9XjWtI29VnIa9wskmyCvsE5HtKWA=;
        fh=auSbjvkxPrrcC6JJDvZD9qpY6CW5tIixJ2nNsMaZw0w=;
        b=IKyX3og4i649gD/sFOXb3+YPuceEr+5wAuKfX1kTDb4kkfjfErXVB3DNjCDvse6DhR
         xeylgnmO0nqDwTHrmagV90Rxvofn++jDw07zCMoNaKW6Q5X+rVOR4CyhUHpPpuwE9hf7
         VzFm7pILRjXvHikYeWG5YpdrzjGNqdYEEGe7+HvXr9/1TGbFfJ5dBOJujwNb8XEC9W6X
         AtP3/TbBU49aREdjm9DzdDMI1DB4RB7ri+zyrVedJkWe9t5JcXVxHxfNgsUspYDSqSMm
         6yeBR/otVryzhs9DPK9OJtBidQQErJj+yvrijaY36LKsBwaeeBANMbsiNZcYbMdr0vFn
         uoWg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796155441; x=1796760241; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UL91ie0tTDhUJsk9XjWtI29VnIa9wskmyCvsE5HtKWA=;
        b=X5k0O1nyhUjAp4HESZpEsV7PVFK8a0udpvAKF9BQ18cKKcMOj/Tid1TdF6i4BSOwl4
         WIeAoEXNkWGdieew/8fKHQ5xp+gMBcHZgUrEM/eK5KsDQBt3ukJqhkNcjsHUBqkpjNOV
         wZSKyap47AMahxLGWGiNObtL1B5i0aJ4ahAffP5YT154NNkWvao/L+sSmjAsLpRG2H6x
         kLpSLHq7LSQmsDyGfK+M6bCofNsmdPVvmCocVr3UCt5OWm/lIQHy7FejMrkN4WbVetye
         3F6PqebaKrKbsJYpii/wCQqPhfKNUBHFkKZTAo6IulvSer6NDDEf0Y9oulVLnrZCBfFm
         Xtwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155441; x=1796760241;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UL91ie0tTDhUJsk9XjWtI29VnIa9wskmyCvsE5HtKWA=;
        b=C5YLyzUjBOiyuxSyrlMkGWFr/AJoFHb11VY3Z3ob6Jal8PbWlmXwQbssglPPqTJcPv
         4zn7lxZShmrPO+hl2XmfQa9FhTQL0Vajq3Y34fmJu4Ba7A6Gi29L7+rQzp9aSDB7rVCw
         01D5+2OHtCHb1gdFS5YWiJQwF1GRPXpwI5/rLmAsjKTCGjMFc8fWFUw2umd6Vygteaui
         iZK9AsTNNUlQ+5kWM3xK2cjzW+7pPO5Dv10jCKXIzdteEnTM6qvHQcmkT2mCbucdDYY0
         4GAYYO7ESIqKOjWcMz3D9jOXAjZpeiKfy9OE1pZXnUqMvLKaKJEhcxs+EBWQmrHwo/xn
         J45g==
X-Forwarded-Encrypted: i=1; AL+hErFGWVqPg0AtVuEHTo3XkEnMdMsCLJ1E7pzHN3DXLWPzEamyRZv3/mwV66dPv4O8KcEjNwLLp4g=@vger.kernel.org
X-Gm-Message-State: APuU4Z+be5x/EYTV1/2M8UhAGtShdtEI9FnDsnWMC0g/orKkZxquyEYx
	gpt0pIoVjzaV4qRMp4bq8jVLIklNaLKv3vCphNIrkKa7PKH15M9CAJpgHFfBTZ5dddtxwUpJtfb
	soLPrSHzev4SxtOV679PTQtn0YyPxlmY4N2OzAWzCiQ==
X-Gm-Gg: AZFdTZdJoyokU56guZt2l9E4E2yNfQ1QgDpRjnBq4/yAnW6cTJc0ajNo/KtBdy1zfny
	ejW/iDg2xlZAp/2dUiep8p4G3T35EceiJX/LvsZMm3sIAKP5jZEFdI10qXAHBLKSV/xp4OLUaa/
	4Erhz1mlpKvrX4R7R6Y3p506ro2HAzGojKhC6qdv3SkGdI6qvKiEFYmZ2sgwSKNE/eavRXSEe4v
	iYl3nMXofMdthh3UXHsGgUWX3TYEo+d9elvST5avqbpo9qlq+We3yVw2uUwX+HzWWRLQVjZUGnX
	KJ06eKIERE14WzX/Ug77vGG4lOycIbvtZ58k7PRXbLgMfFOiElqvqCoSGYcn6EIlo57awDkjRkD
	UTJRIarjz7/zWADUBDhG3FK7tch2PfoqkJ+Fd
X-Received: by 2002:a05:6871:2cc:10b0:4a7:235d:b346 with SMTP id
 586e51a60fabf-4bc7beaf18bmr42800943fac.1.1796155440772; Tue, 01 Dec 2026
 12:04:00 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201095153.1012606-1-tom.leiming@gmail.com> <20261201095153.1012606-4-tom.leiming@gmail.com>
In-Reply-To: <20261201095153.1012606-4-tom.leiming@gmail.com>
From: Caleb Sander Mateos <csander@purestorage.com>
Date: Tue, 1 Dec 2026 12:03:50 -0800
X-Gm-Features: Aa3M54r9_UOegxBqvxzHL9MoKwVNUZvZPk0Wjs7HEsPYwIDeMHMVNkSy3ZzD8is
Message-ID: <CADUfDZpPFiicOpcaGOCgj-3yeFfyuxYUM3zprjT=a7wwfV5e8A@mail.gmail.com>
Subject: Re: [PATCH v2 3/5] ublk: don't complete a short request in full
To: Ming Lei <tom.leiming@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org, 
	Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 1:52=E2=80=AFAM Ming Lei <tom.leiming@gmail.com> wro=
te:
>
> Since commit a8a79eba22dc ("ublk: lift checks out of
> ublk_{,un}map_io()"), __ublk_complete_rq() ends the request in full and
> ignores io->res when there is nothing to copy back: every WRITE, and
> every request on a user copy, zero copy or auto buffer registration
> device. A short write or read from the server is reported as complete.
> Shmem zero copy requests have had the same problem since commit
> 4d4a512a1f87 ("ublk: add PFN-based buffer matching in I/O path").
>
> Skip only the copy step, and complete READ and WRITE by io->res through
> blk_update_request() again, requeueing the rest. Other requests are
> still ended directly, including report zones, whose reply can be short.
>
> Fixes: a8a79eba22dc ("ublk: lift checks out of ublk_{,un}map_io()")
> Fixes: 4d4a512a1f87 ("ublk: add PFN-based buffer matching in I/O path")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ming Lei <tom.leiming@gmail.com>
> ---
>  drivers/block/ublk_drv.c | 20 +++++++++++++++++---
>  1 file changed, 17 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
> index 1a0cbaf5690a..5cffd8c4e0a3 100644
> --- a/drivers/block/ublk_drv.c
> +++ b/drivers/block/ublk_drv.c
> @@ -1569,7 +1569,6 @@ static void ublk_end_request(struct request *req, b=
lk_status_t error)
>         local_bh_enable();
>  }
>
> -/* todo: handle partial completion */

Nice, I was wondering what that comment was referring to :)

>  static inline void __ublk_complete_rq(struct request *req, struct ublk_i=
o *io,
>                                       bool need_map, struct io_comp_batch=
 *iob)
>  {
> @@ -1594,10 +1593,24 @@ static inline void __ublk_complete_rq(struct requ=
est *req, struct ublk_io *io,
>                 goto exit;
>         }
>
> -       /* shmem zero copy: no data to unmap, pages already shared */
> +       /*
> +        * FLUSH, DISCARD, WRITE_ZEROES and zone management requests usua=
lly
> +        * don't return a byte count, so end them directly. So is report =
zones
> +        * (DRV_IN): its reply can be shorter than the buffer, and a requ=
eued
> +        * rest would rerun the report. So is zone append: a requeued res=
t would
> +        * be appended again at a moved write pointer.

"So is" seems grammatically awkward. Maybe "Neither does"/"Nor does"
would better match the previous "don't return"?

> +        */
> +       if (req_op(req) !=3D REQ_OP_READ && req_op(req) !=3D REQ_OP_WRITE=
)
> +               goto exit;
> +
> +       /*
> +        * Nothing to copy for WRITE, user copy, zero copy, auto buffer
> +        * registration or shmem zero copy, but io->res still tells how m=
any
> +        * bytes are done.
> +        */
>         if (!need_map || !ublk_need_unmap_req(req) ||
>             ublk_iod_is_shmem_zc(req->mq_hctx->driver_data, req->tag))
> -               goto exit;
> +               goto update;

Could avoid this goto by flipping the if condition and moving the
ublk_unmap_io() call inside in the if block. I think that would be
more readable, but a larger diff. What do you think?

Aside from those minor points,
Reviewed-by: Caleb Sander Mateos <csander@purestorage.com>

>
>         /* for READ request, writing data in iod->addr to rq buffers */
>         unmapped_bytes =3D ublk_unmap_io(req, io);
> @@ -1618,6 +1631,7 @@ static inline void __ublk_complete_rq(struct reques=
t *req, struct ublk_io *io,
>                 io->res =3D unmapped_bytes;
>         }
>
> +update:
>         /*
>          * Run bio->bi_end_io() with softirqs disabled. If the final fput
>          * happens off this path, then that will prevent ublk's blkdev_re=
lease()
> --
> 2.56.1
>
