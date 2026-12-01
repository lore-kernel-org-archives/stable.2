Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796155058;
	b=vtZGqOYihBxS33P+z7cpaO1x1/rWwM3zmQaHsZbz/3SRaNe5UCAbGUCzD+c8QNyfGH2l
	 ceC7su7+zHo+jc6RJr2bSAmuI/KTHgBmz1jYos0xTQP8XkyHcAlixYldR2V+bkPXIpQAF
	 ZjGUtJVxWTw3Z6ggg8N9M424ao0IS0+S4eAXyWkWHfqL6KDzlUE4RqugZbFbNvihpR+zJ
	 bdsI0sKdHfo2krSuOJt7SmEg2/rAimaDxYBZOs47r41mhui1rbWLDM+D+feomdYkhXpWp
	 JczYVw3UBdVftjYQDvBEN9MYn1nPvEskylPglEOWBARwQbUR3qDRTNFu6T4jKbo3grQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wFnKVzo1cEWR/ighyDI10wi6swTupgW4hqn3H4V2mDc=;
	b=ONiNRphe6SqbE5w47y21yAJEaH7iOHKoE9vHy9givkvU+b1JR9EZcVvZtZsrTctnQZqf
	 6BLo4+kot4kGiSXfFgKD09gKX6u22N+WsWW8gu5Qo1ckwX+/XBkxZfqG6qF+OP4OUdkaF
	 VJA7m/pKu3QZVz+YwU1JtyyRvrG6BC0w/EI5bdw/3U/C+EseVj6qTwRZWtfLs/2qpJUlB
	 TrSha/wLJAHGfNo8hbCnx/h4TSTAyMfbFXDB4d8ExEt8jaHR7VeZzUSKS94L79E5BAsOQ
	 7V1URY8GP5UNJlP9asQazk8IDIAdGqdbk1O2HrdodLf9KTR2d/kLL01apsm0N8G+Xkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=NRh39e6g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91ABB606A330
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 19:57:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91ABB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=NRh39e6g
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-71ad3b9de7aso473476eaf.3
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 11:57:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796155056; cv=none;
        d=google.com; s=arc-20260327;
        b=WiLO6qavjDmuLdAUGhyp7K5D7X0lAJIda4qpD0YKJ0jcaACN++s+SlF71BU5YxEsa7
         Bvt5G2E2kkVAS38ghP0Ut69Wo5YUc+PvYiEOyWVr5MlX3LuxuoL9g6zi2/SW/1AzFZb7
         OqHzLUrzI7+KtRcGUsySZ3xT1Dhz2EzTT3u0JFWPb4W0CY6DF2943P+1qQNXZGOAFjx2
         6ElglreaRciV5fYqlzTUXhV2s5sIqOC1KeYVej9IcR9Sx+AU6CxdRdlPiWqFpBnVWbO/
         Hq57xuTLN9plVXbIhciyiZQjGJ9mKUQcm127yLsPcefpbiiRCv0qhH9vrNKOPiTyLdNT
         IX1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wFnKVzo1cEWR/ighyDI10wi6swTupgW4hqn3H4V2mDc=;
        fh=mBTOeb8JNgJmgI/jlM7pDjw+nHS+9mcBXO7wLCMDf3Y=;
        b=kWiKD0K3dRhZ7ZUSHClroKLAfmNO3WumzHc5yZ2q77dR9VyflTrhfy1MQj59nExrnc
         uO8b1BAOEz4fpsf4ogL3OZDUPHiIcA2HS16TyzNvlbHa5B4koZPXn0Wo6DTaLpQdDVJ4
         D4sQq77xt9gkMzhy9QugmtRFBE2Eoy3/KCaDTJB2bFlJ9I+x3qRq2zInP4hWp5xZzV4z
         TVWcubS32uP5b4wA8metNVx6x5NJtXl6OOyIfuHDYoDzD0ExwTiVM9ag4CkKXWIwp7lP
         PY5PeaMzDlxWqOuDrxEFbhwmAWYOgyzWxzSSBri1Eir2h/f96YX62JK5CG5bwWwPQjdp
         psFQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796155056; x=1796759856; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wFnKVzo1cEWR/ighyDI10wi6swTupgW4hqn3H4V2mDc=;
        b=NRh39e6gqyoDWnqZuw+fj/6KGJyNQZUbD0ZgsrNg81sdbInwAVXl1XvHRuSXhiuVSd
         j9TahQr32M38IhMzGsR5+oa8D3ZcTdubUL8B1baI7vUxtgDzy3tOjRYqZBnGd0O84N2a
         uXGYNGiLWufJb9nxK5YMSffQPO0YHON0OoZQjNeE8ztFsnqVzxmysSW9LYJ5xdxB1n4Y
         keN8OwaYGV4him1/RMPrxxZEyRRAlhWdWbkd2mQJF27Vg9G8bhONXWCOQsR/VVmJr4EP
         E8sk4ZlviC3Lo3bYwWSnt1qCN+rhxESznYfjgJocylClQCvCy+DxUcYXrrkldvNIhZiS
         WEVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155056; x=1796759856;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wFnKVzo1cEWR/ighyDI10wi6swTupgW4hqn3H4V2mDc=;
        b=pZqPkzpQ7jkKHh/Q1hcwa5eTB6SQatVCFqayyDuLZ7bbSJVtfrQabaScu2lRCVNeQi
         nnn62tLUArEoZID42HLxiyAFJmdm1RQsa0FdaogWPhfizRSUkG8lwHF1/lOO9InhsQq9
         ZwscJFhrEAb0bn91O/8CHjdUoIGA7RQIRAY0pXPD8Bw7p1YjRMYx0xVCBMDwhrOYVMlS
         ZTUd1qgTD8nzyDRV6aXYnf5wOliXBzT73NKU2Pkf9kmo02J+jHzSzdPy/7Dzgu/b0x2k
         TRuEsXcwEu0javRTUQKfxaOV0yVqR86Zmv0oopoUsURg199mSxh/KOGp34fYUVOiRaYZ
         foIQ==
X-Forwarded-Encrypted: i=1; AL+hErGvdGLfssN7JwyxiDCUQ6VULOlqKMwM/dXdxUvh3njJyNHo3i3C+R8Krn702rX9VZDeHpGDd74=@vger.kernel.org
X-Gm-Message-State: APuU4Z+xVM9hJaQpOKlvazbEEqiRdtdl+j0mHdsnSDzSVx6u/royuxE/
	/ZbZUTYJGmsfvJzWiGcYrm3tQddcR0TxZIZNjHwpj6kMeDGMOYiRu4GPK/Lfcv04IjbVfAYvtMc
	Qk/Hml2mjs6s4JTzeqUu+IJBGvF0zyTPtL/LXmNhelQ==
X-Gm-Gg: AZFdTZej78DwiON++Rd/9yEjzzd9cQ7MSuLPjdrYFScLlB6+7VAImm9h5wex0nqXo2V
	8H8ID0VJKJYhau2t39Zy+VsMgWqTxKRgchs/T6Ted6v1V7kA1W3Jsc/u89iebc+YH8ct+xwr3lU
	JY9tbxdRWy/qpT7fv0rEIUB46W1Y9IA4q9MbPdDMVuZLyoGSFL4BsDbsHVpIFI8/FaVZ9/iFBbD
	IjaiIZr9/kchvnmHEK8kxz8Ot+zNbAn+kF3BH9xqT4V6I7xZCldNRWqtQHkot5ysJDux8GnBd6d
	shLkY4jZShYemDDlAbOSK3V6IXQfGqs0mLVctIVHBWS1BB3TJbqyzJ2xtORNgXu0F6ck+4F1NRY
	6r/2EGTKrLfN3xsR2f1YPsT5aP1+BZs/OLodt
X-Received: by 2002:a05:6870:d111:b0:4b6:e0e2:858f with SMTP id
 586e51a60fabf-4bc7c888731mr53915987fac.1.1796155056463; Tue, 01 Dec 2026
 11:57:36 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201095153.1012606-1-tom.leiming@gmail.com> <20261201095153.1012606-3-tom.leiming@gmail.com>
In-Reply-To: <20261201095153.1012606-3-tom.leiming@gmail.com>
From: Caleb Sander Mateos <csander@purestorage.com>
Date: Tue, 1 Dec 2026 11:57:25 -0800
X-Gm-Features: Aa3M54pzKmNqcfiQUQosKaGxxYzphQvCgjFWKm2UqBx2laGqain9mdCIiAJrA3Y
Message-ID: <CADUfDZpDepoV-TxJZ8=j4+Kd2ounpg6FWckf3tRwZw9NR5CYhA@mail.gmail.com>
Subject: Re: [PATCH v2 2/5] ublk: fail READ/WRITE if the result from the
 server is invalid
To: Ming Lei <tom.leiming@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org, 
	Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 1:52=E2=80=AFAM Ming Lei <tom.leiming@gmail.com> wro=
te:
>
> __ublk_complete_rq() passes io->res from the server straight to
> blk_update_request(). If it isn't a multiple of the logical block size,
> the data moves by io->res bytes but the start sector by io->res >> 9,
> so the requeued rest is read or written at the wrong place.
>
> Fail a READ or WRITE with -EIO if io->res isn't a multiple of the
> logical block size or is larger than the request, as is already done
> for a READ that returns 0. Fail a WRITE that returns 0 too, so that it
> can't be requeued forever once a short WRITE is completed by io->res
> again.
>
> The byte count of a READ's data that is copied only in part from the
> server's buffer has the same problem. Fail the READ if that count isn't
> a multiple of the logical block size.
>
> Fixes: 71f28f3136af ("ublk_drv: add io_uring based userspace block driver=
")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ming Lei <tom.leiming@gmail.com>

Reviewed-by: Caleb Sander Mateos <csander@purestorage.com>

> ---
>  drivers/block/ublk_drv.c | 16 +++++++++++++---
>  1 file changed, 13 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
> index 0699f22714fd..1a0cbaf5690a 100644
> --- a/drivers/block/ublk_drv.c
> +++ b/drivers/block/ublk_drv.c
> @@ -1577,8 +1577,16 @@ static inline void __ublk_complete_rq(struct reque=
st *req, struct ublk_io *io,
>         blk_status_t res =3D BLK_STS_OK;
>         bool requeue;
>
> -       /* failed read IO if nothing is read */
> -       if (!io->res && req_op(req) =3D=3D REQ_OP_READ)
> +       /*
> +        * The result of READ and WRITE is the number of bytes done. A sh=
ort
> +        * one has to be whole logical blocks, so that a requeued rest st=
arts
> +        * at the right sector. Fail anything else: more than the request=
, not
> +        * aligned, or nothing done.
> +        */
> +       if (unlikely(io->res !=3D blk_rq_bytes(req)) && io->res >=3D 0 &&
> +           (req_op(req) =3D=3D REQ_OP_READ || req_op(req) =3D=3D REQ_OP_=
WRITE) &&
> +           (!io->res || (unsigned int)io->res > blk_rq_bytes(req) ||
> +            !IS_ALIGNED(io->res, queue_logical_block_size(req->q))))
>                 io->res =3D -EIO;
>
>         if (io->res < 0) {
> @@ -1600,7 +1608,9 @@ static inline void __ublk_complete_rq(struct reques=
t *req, struct ublk_io *io,
>          * Re-read simply for this unlikely case.
>          */
>         if (unlikely(unmapped_bytes < io->res)) {
> -               if (unlikely(!unmapped_bytes)) {
> +               if (unlikely(!unmapped_bytes ||
> +                            !IS_ALIGNED(unmapped_bytes,
> +                                        queue_logical_block_size(req->q)=
))) {
>                         res =3D BLK_STS_IOERR;
>                         goto exit;
>                 }
> --
> 2.56.1
>
