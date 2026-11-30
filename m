Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796061655;
	b=BLTsf6h/UdSuGo2xjhqAF2KzMJPK3HQs8ZCJzbzBujsgpiNxvbfTOBJSeLGnG7lf80Zm
	 iIgKKYeuV/JmfMPxwbhQ/UiifCOi1kPBT8WIVhVoLjRyT6L4F90G/QvW/8Aki/YFXgZYo
	 i4cvPs8A0C2lbWgAgnc027rG/omSLOg5eeY5RXYt7sHxf3ZlP076H3wfOiklFp6YH/lxu
	 ROq/69T4C1LNGlF+Cr48rxUA6kUkkStLdpxrs6QEMQLa7UO8czNyWc64HdxEz4SnXXkkH
	 oZk2UMOB4/kbT7TTtR39PEjCfP99OrhoMcMrjJrlAQFKcIVcGx7bi5WgYf0yDPG5x6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tAegSQvCw3SWJ1kIcYmb3LLVwdoXYJaF901YAxOB87I=;
	b=20T4EkfzYWmZZEJ+AP/lbAbqmTwRCaEBLIBljOUNF822atifYDaD+3p47kRFU3slYpck
	 H1Pz3e+egwK24iIeK5b9PpMyrTOhW2+tfD177QN9tPKOiVHSw46lZI2EfjxirJCkTiB4k
	 W2YbkolWax0ZZhQZ7oNoHk2/tB3v0V0PHDz3Z3pbZIYhdjMtQm6A2YSczVVuw8elCgilf
	 8xS45ZnE74PkqhIa6Q0/k33sWsvkjZiGa3TIAJ6XhJ0vb6PtPfvWoGO5D822IJacg8C4j
	 nOuaVUayliLU7k6vI07hDSAofLdIpF6gEgWgm2TtBhDm5G0IyDEm7P1tRns/2/g99dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=PcYyM3ac;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07956606A325
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 18:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07956606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=PcYyM3ac
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86287bb539fso898438a34.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 10:00:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796061654; cv=none;
        d=google.com; s=arc-20260327;
        b=M5ID2+SXsVqHi9cZNzH2HAkHydGmDlt3Lc6ubEIcBEqJnUqO4wH9JlVIT/uhEISIHt
         0ztJBt89epFLX/Tf1sAXLO2kWC6DyIVvS2nyUCmFoHsV5VHlhYPlfGN0o0PIoMKH0Bqu
         wOfGwJDQ+OCgfhMPBDgg1xCj39tKwyEx5xyd2C3DYCloV2LDPi0yMQtUu3v7xXFkVkIk
         +qbjz3UuqaNutSuaDTgoCQHHmWWAmAvMtir9tCDJ34DHgQwLXklA4XdGXYZXI00JMOQ6
         QbVuwC1Fc2pLtQM7WEpPAQ13H57c1Y2EcESSvSEQ7viI3b7I98tLSuSxkjZ0LiTRXblI
         SoIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tAegSQvCw3SWJ1kIcYmb3LLVwdoXYJaF901YAxOB87I=;
        fh=C6iBJZtKnVatHQDU/1L9aG0GTEstQoZSrkljc75g/AQ=;
        b=AvE2Ws0rzgR6XfukEWwbZk46IUWxKysIv3jc7Y/EECI96qbtZ1Xf6DOet70xblVfT3
         pP5l661QxC1xz2bgzTDIxhUvQq1H0mmdoZF+zBA7SRVryooFSYyKneoqenQ0lI0ZSQOy
         bQuCg4yejhdtr4GN6LKWWQFjysuwy2XClLOV72Jjs0Rk6QO1bK7hJHsTz17TQVX889vd
         joCzzyjzSRfSRbpVPyjhO0mLop1QV7XQ5H7Gehk9ybbgZHigpPk7N+nEyPX9uk8tg4+T
         zL8+aMP/akTHQy/es/GQs4YZMv6CNxcl8mfYCpNIe5c1xOD+T0HHTax4Ka6OfYCDoVQs
         qSSw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796061654; x=1796666454; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tAegSQvCw3SWJ1kIcYmb3LLVwdoXYJaF901YAxOB87I=;
        b=PcYyM3acr0IaWFHNcEJ2bq82gTQTei2O+xfvbobVUhhPcT+5qnnfQM72wWH++Xnz2A
         xiDIIECQzX+TEvXipQS+rB5xehyvXo4dFjU+UOMTdOydDqx8amwirVIl1Mtord+pwYQk
         ZZINftCEHTMXuWEjOfE7Cr0lzG7Kalh2qIhcD5Mna97Y2xMoCsWh125cTCfCu2Aj2dU6
         0r1M9l5c+R5erHtE9pusNEiCCOGmg+ocRt/q7fBPn1KD27t2vnxbeAMYMUv3fxxUSKF9
         QKI9YW7MqnhMReRJqrfewgBJ+PomFdPWy2YmTFR6LpSWXPlUF39LrGFlfpHiXFjMwI/O
         2bJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061654; x=1796666454;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tAegSQvCw3SWJ1kIcYmb3LLVwdoXYJaF901YAxOB87I=;
        b=1xOQ884YucOPIwicQLYOCVq8XzS7J52yQ5KsciGEYXjR3sq1x9wqH5TxluLUP05G8Q
         h8uyOMMU+4/GnD0NUqoZorQs6qG1JEoTIdMHEhhzYjn6wFOchjN5AuPwMTr9el/h5b9i
         dTiTbdPHrvDcg/Xi+LEgUXoUv87R2XJqxiral8+JNahMke/rnCOuDit51JnMtaP8SbKj
         VuqgAFjvBJBzSukheN3Z9gmdpzo1ndfxBIwineMSXa78xqeALhKb59sFDQZ3thyP/y9t
         Yg317/oSArap08bN6Uv2G3+kKMM5YTQgrFepZguQLCQUtE6rzUvwAyeTTw32lMBRa6oV
         jayQ==
X-Forwarded-Encrypted: i=1; AL+hErE/YblHzjMHbK7P+jZIo11pw1gDA/I//rC6Pjer7peJazK4hzmoDYOh0eDKfnyEBCgwg7HhgC4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/khV65Qqli7fXL622S7JDHo9VC+of92s922ghkGqGlUTiaLpDt
	tT4Nd2q1zcRu+/wZFG9PDaofASl6XRT+B6HRoIz1JH4MZ1NqlU6GCefK5uRMHG5kYvTuLnApBP9
	DIglg2fXGV9tSp1y99kMwgvhoX8ABy1x56bJ8KfywWno/a5arGyk7gCZTnQ==
X-Gm-Gg: AZFdTZd6dM4p9zD7jd+rCYpNm/k78GSWO9PKuq7EgcL8f+VsCZPf6LpK9b5biehyUd/
	Il5O0lM2aR8kDuow7SRhN3Q+hUSZ6tMUoXehNRE2PblhN81Nt5wgIY3wLlh5zdsB2kTbvoSxdO5
	sqmGhRMB/Rqct8CG1HqLZOouGlKyqzjhv8B3Zvl5iZixoVJDQadWP6Lqg5uXHx1wa/TdGVF7VAS
	G6nTHGQrTJB3J3D9K/y8braqeSV1bBD7vBzP8699bgjl8/WEM1iU1b0yc1JamImzraYCURWkbdQ
	lRt9g2k0hX5WNL2FnAPVBHH8yCZAEwLIb/1X0OPD/jBXG8gqw6x4lp2jDvRzPspQGD7RrTJ1djp
	vdSJR4v6NL289pI/vo5J2CWUeI9+iorwA8yM0
X-Received: by 2002:a9d:7448:0:b0:863:6bf7:c262 with SMTP id
 46e09a7af769-8636bf7c46fmr22017400a34.3.1796061653395; Mon, 30 Nov 2026
 10:00:53 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130023937.606428-1-tom.leiming@gmail.com> <20261130023937.606428-2-tom.leiming@gmail.com>
In-Reply-To: <20261130023937.606428-2-tom.leiming@gmail.com>
From: Caleb Sander Mateos <csander@purestorage.com>
Date: Mon, 30 Nov 2026 10:00:42 -0800
X-Gm-Features: Aa3M54oq1foQOLeTW0UJcyGqoZM5m2zKYQVr4n2yla36O5UP2UJZvrCwsN4WkHY
Message-ID: <CADUfDZqB2rAQFXH1FgLbUpW7g=h80ZVYaeoyv_EDQn95rrVYoA@mail.gmail.com>
Subject: Re: [PATCH 1/5] ublk: fail READ/WRITE if the result from the server
 is invalid
To: Ming Lei <tom.leiming@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org, 
	Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 6:39=E2=80=AFPM Ming Lei <tom.leiming@gmail.com> wr=
ote:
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
> ---
>  drivers/block/ublk_drv.c | 16 +++++++++++++---
>  1 file changed, 13 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
> index 0699f22714fd..db1b049b7ac0 100644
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
> +       if ((req_op(req) =3D=3D REQ_OP_READ || req_op(req) =3D=3D REQ_OP_=
WRITE) &&

Are these the only I/O types that need to be checked? Looks like
partial ZONE_APPEND operations are failed in blk_update_request(), but
do we still need to validate that io->res <=3D blk_rq_bytes(req)? How
about for DISCARD, WRITE_ZEROES, and DRV_IN (for the zone report)? And
what about requests without data (FLUSH, zone management, etc.)?

> +           io->res >=3D 0 && unlikely(io->res !=3D blk_rq_bytes(req)) &&

Move the unlikely() branch first?

Best,
Caleb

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
