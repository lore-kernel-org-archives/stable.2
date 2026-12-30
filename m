Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798641281;
	b=dd5MH9kXquP6XOVl+8L9eVgrdXyjl2piTDp/9eAhFlMsdiTIMRSZ4D4v8MpaWyjv/CvV
	 U94aYhR+KiavRpwVzdassM+oOazIyFvA8tbgvPfzAaA4DV/KkWY98noWEWWTpzIiNc8IK
	 zXdtM7K8HLptdy9rT1A76ycXxCvpZOKRlRztSCL4Lf9zYRv36abgwlVA7S/q/dpSZCKSQ
	 IjeVcl1Fy6k2zLDLy4iBrfEsANHyaM4G4ytWZz2wT35zIZEp4HOTJKp9PC+vhCBvXCcXf
	 mvgPvOcY7JjDrCXNFnjIR6Oj/bREBjL0N6LLHdt73L1lD5DFyAfcS5VPvcbISc023pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798641281;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=ZxAyWIW2wo15Kf6aH53wqptFdRFKrkZ8hUnkCozKKt8=;
	b=TzXj93vO8YdWtZtrgGmATNndyiQlDAchIUmnMIioLiPYwGCV2oROcApDQkkydLHLuFj2
	 rF++033HJdFLfifz10ro+F/XQZ4tqbxF4mK3gJSl6FTrBcabOo7W6RU8xzl7jOZkLQ8GC
	 bFLTHR/13oEa+hv9R54owvQTeD5R2DKbKBwmtbOEh81O/iB6pnB3XFAwNmrfsRz9w0BOh
	 /6G8Y1khOaGw0g1wG8dSBLgaFu7rALnH7x+6hX91TSoE243SvXHkOJII+St2Y6sf8oy0R
	 KRXsLJ8mUS8leN5M2m9j8SKoWcVw/+R2VdBmdkgNEHkGmQ9QjBZNT6o6a2UqZg8WFyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="h/AGQ0kc";
	arc=none smtp.remote-ip=209.85.215.228
Received: from mail-pg1-f228.google.com (mail-pg1-f228.google.com [209.85.215.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C2F606A684
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 14:34:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00C2F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=h/AGQ0kc
Received: by mail-pg1-f228.google.com with SMTP id 41be03b00d2f7-ce4b5e2cc88so431747a12.1
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 06:34:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798641280; x=1799246080;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZxAyWIW2wo15Kf6aH53wqptFdRFKrkZ8hUnkCozKKt8=;
        b=1YAgtU0VGVztMGm+3LA5zJevF4dyP1QuZ6ohTLlyRx0SMts0t4185wP4F6H0oLnQ6l
         7iju2S5RYBpLFygeMNJNgKijhfbXhronVQPQRjJqYncAPGQlrfcKHZWZge0wLz92bFbN
         7aSoal/2PZn3Ru96DmUJYZwtyW8vvuSAwERpOeqeYX1djl+XiLaf19PI2ZH4wquXfEw/
         RHkeUDHumVGyTQO0xI47igzOVrZAKF7gFlWKtUbQLFhmZviAueLQxJgsDIxPFWbzhWGh
         Nn+sh6ReF+G5w6lUFgVWLVfXd8QV6QRHW/C5Q8EjPhNGelezFeWKunttpXMGg+rQdhwu
         XlXQ==
X-Forwarded-Encrypted: i=1; AL+hErGTxidXlPn0jQoRHxg2V0LdmL/R7/uub5QrYgrMMczASVPmZW7OIie16eytqdnwZ6Z3CA3Cp1I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZYrjnmHI+WSU/I7Mx+t+lk0TEY8UfiJMXPD55NpYAyDPIBPCN
	MJSE7ymRI347mM2cZbj54d0DpuHDTPMyYWpyZCW+OyF+kpmxABL2XZpLvb33F7OCHG8LqPbjReo
	lqlcUU/3PiRAl6tvHNujSThQE6iy1qhu1SjXDxbfyrv0ZEDnzVVL7/fEeYssz+rSa3qPuotnz+G
	2sbSln0vw9M28N2LPcMUC0DBE6P+NmQvLbMdJhRt1/uWkp+PFXSpp/rvieDtr2aWljn2M+gwW2D
	ATm7cXCeg==
X-Gm-Gg: AZFdTZdELueeer+Vqg0B1h+ldR5WxhDHBtnSz3hgYXQJgY3BGnitXGhiNVn05Y0ztBD
	PVnS/qch0QPopH66BwoYEfPiS0Rz9RAEHK+aOsqcrxgjnizt+a0zaogCmKdmCyD/76tZ0hNbTtZ
	3RB3ygU8Nu4Fiz1e/qP/T9WF/GVfhsQJYGhinZQmkjDbq0G4NdL/lqaBPO42jfM8DjHAMPuGsSH
	pDlZJuPVq90jfUoYNqScdX+jqSP5bJGxIKNe7naJMnebReYaIKyutaghI4qO0BBx9gtGKTJb/XA
	4Z/PamaGZhh0lykxc6UBe4zWef82/eZhgsHrFTL17q8GADiq1xyJecFf66xxY3uh7gAxZ8eF8F7
	y7jkpeTNEPYxtIFmO4e3L/bFFxW1MHqDmqntWBe8+GkeWtd7+BWnfaRvt+u9KWmSV8IYYsA3EUL
	kQModRC0YvD4GZQB27ZO368msqTQFKVE42U421OA+raNft+Vw=
X-Received: by 2002:a17:90b:48c7:b0:3b8:adaf:3cbd with SMTP id 98e67ed59e1d1-3bbbb7d40cbmr14453208a91.37.1798641280173;
        Wed, 30 Dec 2026 06:34:40 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bb6b9960absm22771538a91.5.2026.12.30.06.34.39
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 30 Dec 2026 06:34:40 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7dd91234f86so4240897137.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 06:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798641279; x=1799246079; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZxAyWIW2wo15Kf6aH53wqptFdRFKrkZ8hUnkCozKKt8=;
        b=h/AGQ0kc3/Rg+hMSCiq+yM8AqgkKNm7SjfF0HFC/ra2bQPDnRXoJ8eGPstAiF5ZVz6
         3Ip1feM46bIORP8a6s3fpBwcmMwj6a2UE228D9t2VdZ4VSOXBiNG+VcvqdUkdBFL2az2
         MhYN6o/avdeI406fppYiYyablRz7H/94/gZ6Q=
X-Forwarded-Encrypted: i=1; AL+hErGS0IqY/Juqo3fu4g7g+2Q5TvzZw1I2kY9WTHdKh4VvAX4jiP0EerSpc/g2rGqiN7KHijZRvSc=@vger.kernel.org
X-Received: by 2002:a05:6102:370f:b0:7ba:b5ea:c4b8 with SMTP id ada2fe7eead31-7ddbfe5d38bmr4618053137.1.1798641279132;
        Wed, 30 Dec 2026 06:34:39 -0800 (PST)
X-Received: by 2002:a05:6102:370f:b0:7ba:b5ea:c4b8 with SMTP id
 ada2fe7eead31-7ddbfe5d38bmr4618040137.1.1798641278594; Wed, 30 Dec 2026
 06:34:38 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224160036.3257551-1-liuwb@xiaopeng.com> <179847463133.179043.10852444273512521646@kernel.org>
In-Reply-To: <179847463133.179043.10852444273512521646@kernel.org>
From: Vikas Gupta <vikas.gupta@broadcom.com>
Date: Wed, 30 Dec 2026 20:04:25 +0530
X-Gm-Features: Aa3M54q2EuOrzF03TRIPqZuqFtzvG3laYZWo_YrTlr9l_Tbgy9s0tEra-PMH_as
Message-ID: <CAHLZf_tDyHDEzB+Of_JTVkx0W6x0=NCT_OtKoUVmj=3ZCmw+oQ@mail.gmail.com>
Subject: Re: [PATCH v2] net: bnge: reject an out-of-range HWRM response length
To: netdev-bot+sashiko@kernel.org
Cc: liuwb@xiaopeng.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	bhargava.marreddy@broadcom.com, rajashekar.hudumula@broadcom.com, 
	netdev@vger.kernel.org, stable@vger.kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="0000000000008c09760663dace19"

--0000000000008c09760663dace19
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Liu,

On Mon, Dec 28, 2026 at 9:47=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 (1) =C2=B7 Medium: 1 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] The lower bound in bnge_hwrm_resp_len_ok() is off by one against
>   the response header it is meant to protect.

Can you please fix the lower bound in v3?

> - [Medium] The new -EIO exit in the polling path of __hwrm_send_ctx() can
>   release or reuse the response buffer while the device may still be=E2=
=80=A6

Please drop the second check (polling-path -EIO). Returning -EIO there
isn't appropriate=E2=80=94the following ctx free can invite a post-DMA writ=
e,
which isn't appropriate and needs a separate approach (recovery),
not an inline -EIO.

Thanks,
Vikas

> - [Low] The commit message understates the bug in the polling path of
>   __hwrm_send_ctx().
>
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but the bnxt
>   driver has the same unchecked firmware response length in=E2=80=A6
>
> --
>
> net: bnge: reject an out-of-range HWRM response length
>
> This commit adds bnge_hwrm_resp_len_ok() and calls it from both the
> completion ring path and the polling path of __hwrm_send_ctx(). Firmware
> response lengths below sizeof(struct output) or above the one-page respon=
se
> buffer are now rejected with -EIO before the valid byte pointer is formed=
.
>
> > The completion ring path writes the valid bit without checking it first=
,
> > and the polling path reads it before failing. Short lengths make the
> > valid bit overlap the response header, and long lengths access outside
> > the buffer.
>
> [Severity: Low]
> This isn't a bug in the code, but is the description of the polling path =
in
> __hwrm_send_ctx() (drivers/net/ethernet/broadcom/bnge/bnge_hwrm.c) accura=
te?
>
> It reads as if the polling path only does an out-of-bounds read and then
> fails. Without the new check, the loop ends as soon as the out-of-range b=
yte
> is non-zero:
>
>         if (*valid)
>                 break;
>
> Execution then skips the BNGE_HWRM_FIN_WAIT_USEC timeout branch and reach=
es
> the write shared by both paths:
>
>         *valid =3D 0;
>
> With a resp_len larger than the page, that is an out-of-bounds write. The
> path only fails after the read if the byte stays zero for the whole wait.
>
> Polling is also the default, since bnge_hwrm_req_create() sets cmpl_ring =
to
> BNGE_HWRM_NO_CMPL_RING.
>
> Could the message say that both paths can write outside the buffer?
>
> > diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_hwrm.c b/drivers/n=
et/ethernet/broadcom/bnge/bnge_hwrm.c
> > index 80231286d29a3..36a10ebe21411 100644
> > --- a/drivers/net/ethernet/broadcom/bnge/bnge_hwrm.c
> > +++ b/drivers/net/ethernet/broadcom/bnge/bnge_hwrm.c
> > @@ -285,6 +285,19 @@ static void bnge_hwrm_req_dbg(struct bnge_dev *bd,=
 struct input *req)
> >                       dev_err((bd)->dev, fmt, __VA_ARGS__);       \
> >       } while (0)
> >
> > +static bool bnge_hwrm_resp_len_ok(struct bnge_dev *bd,
> > +                               struct bnge_hwrm_ctx *ctx,
> > +                               u16 len, u32 req_type)
> > +{
> > +     if (len < sizeof(struct output) || (u32)len > BNGE_HWRM_RESP_RESE=
RVED) {
>
> [Severity: High]
> Is the lower bound in bnge_hwrm_resp_len_ok()
> (drivers/net/ethernet/broadcom/bnge/bnge_hwrm.c) off by one?
>
> struct output in include/linux/bnge/hsi.h is exactly 8 bytes and has no v=
alid
> member:
>
>         /* output (size:64b/8B) */
>         struct output {
>                 __le16  error_code;
>                 __le16  req_type;
>                 __le16  seq_id;
>                 __le16  resp_len;
>         };
>
> A firmware resp_len of 8 passes the check, and __hwrm_send_ctx() then
> computes:
>
>         valid =3D ((u8 *)ctx->resp) + len - 1;
>
> That is byte 7, the high byte of resp_len, so the valid byte still overla=
ps
> the response header.
>
> In the polling path, that byte is zero for a length of 8. The loop runs f=
or
> the full BNGE_HWRM_FIN_WAIT_USEC and returns -EBUSY instead of the new -E=
IO.
>
> In the completion ring path, there is no valid byte check. The write of
> *valid =3D 0 goes into resp_len, and a header-only response with an error=
_code
> of 0 is returned as success.
>
> Lengths 9 to 15 also pass. There a payload byte is treated as the valid b=
yte
> and then zeroed.
>
> The generic error response, struct hwrm_err_output, is 16 bytes with vali=
d at
> byte 15, and hsi.h has no 8-byte output layout for any command.
>
> Would sizeof(struct hwrm_err_output) be the right minimum here? At the le=
ast,
> should a length equal to sizeof(struct output) be rejected?
>
> > +             bnge_hwrm_err(bd, ctx, "Invalid hwrm resp len %u: 0x%x\n"=
,
> > +                           len, req_type);
> > +             return false;
> > +     }
> > +
> > +     return true;
> > +}
> > +
>
> [ ... ]
>
> > @@ -370,6 +383,10 @@ static int __hwrm_send_ctx(struct bnge_dev *bd, st=
ruct bnge_hwrm_ctx *ctx)
> >                       goto exit;
> >               }
> >               len =3D le16_to_cpu(READ_ONCE(ctx->resp->resp_len));
> > +             if (!bnge_hwrm_resp_len_ok(bd, ctx, len, req_type)) {
> > +                     rc =3D -EIO;
> > +                     goto exit;
> > +             }
> >               valid =3D ((u8 *)ctx->resp) + len - 1;
>
> [Severity: High]
> This is a pre-existing issue and was not introduced by this patch, but do=
es
> __hwrm_send() in drivers/net/ethernet/broadcom/bnxt/bnxt_hwrm.c need the =
same
> check?
>
> It uses the firmware-supplied resp_len to locate the valid byte in three
> places, and none of them compares it against the one-page
> BNXT_HWRM_RESP_RESERVED buffer.
>
> The completion path has no check on len at all:
>
>         len =3D le16_to_cpu(READ_ONCE(ctx->resp->resp_len));
>         ...
>         valid =3D ((u8 *)ctx->resp) + len - 1;
>
> A zero length points before the buffer there, and a length above PAGE_SIZ=
E
> points past it.
>
> The missed-completion recovery path for HWRM_RING_FREE only checks that l=
en
> is non-zero and that the sequence id matches:
>
>         if (len && resp_seq_id =3D=3D ctx->req->seq_id)
>                 valid_byte =3D READ_ONCE(*((u8 *)ctx->resp + len - 1));
>
> The polling path relies on the same two conditions.
>
> All successful paths then reach *valid =3D 0, so a resp_len above PAGE_SI=
ZE can
> give the same out-of-bounds write that this patch fixes in bnge.
>
> Is an equivalent bnxt fix planned?
>
> >       } else {
> >               __le16 seen_out_of_seq =3D ctx->req->seq_id; /* will neve=
r see */
> > @@ -414,6 +431,11 @@ static int __hwrm_send_ctx(struct bnge_dev *bd, st=
ruct bnge_hwrm_ctx *ctx)
> >                       goto exit;
> >               }
> >
> > +             if (!bnge_hwrm_resp_len_ok(bd, ctx, len, req_type)) {
> > +                     rc =3D -EIO;
> > +                     goto exit;
> > +             }
> > +
>
> [Severity: Medium]
> Can this exit in the polling path of __hwrm_send_ctx()
> (drivers/net/ethernet/broadcom/bnge/bnge_hwrm.c) release or reuse the
> response buffer while the device is still writing to it?
>
> At this point the driver has only seen a non-zero resp_len and a matching
> seq_id, which shows that the header has landed. The valid byte loop below
> waits for the rest of the response, and the new check jumps to exit befor=
e
> it.
>
> For a context that is not held, the buffer goes straight back to the pool=
:
>
> __hwrm_send_ctx()
>   __hwrm_ctx_invalidate()
>     dma_pool_free()
>
> dma_pool_free() requires that the device not touch the block again.
>
> A held context can be reused right away. bnge_hwrm_stat_ctx_free() ignore=
s
> the send error and loops:
>
>         req->stat_ctx_id =3D cpu_to_le32(nqr->hw_stats_ctx_id);
>         bnge_hwrm_req_send(bd, req);
>
> The next send clears the same response page and issues a new command. If =
late
> writes from the rejected response land after that memset, could they leav=
e a
> non-zero byte where the next valid byte is expected?
>
> It isn't proven that firmware reporting an invalid length would still hav=
e
> writes outstanding, but nothing in this path rules it out.
>
> Before this patch, an oversized length could still wait up to 50 ms in th=
e
> valid loop if the out-of-range byte was zero.
>
> Would a bounded delay before leaving on this path be safer?
>
> >               /* Last byte of resp contains valid bit */
> >               valid =3D ((u8 *)ctx->resp) + len - 1;
> >               for (j =3D 0; j < BNGE_HWRM_FIN_WAIT_USEC; ) {
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261224160036.3257551-1-liuwb%40xiaopeng.com

pw-bot: cr

--0000000000008c09760663dace19
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
ZKzsTDzWEhPsCM5DcbMg/B7eD9n+rBWHxsk+yKJKdkLpkpTKdxxTd1Y5Ln+k5KCTjxlCUQQ7Q2Zz
qYU8bfRq5ZMwUVJD3NZCqEKbEIgSX2vXFS61zdPwnLyHyaC/erAWmgHLu4kzpk/V10NcnUjX9FYK
f/Ggi9MeMNG20gEIUbCg3RgYf89YLXUJDOuoz/Yajw/VuiVlwS81wF44DmJhAVcGzrI00uydpksG
oQY2qVlhYsvNTqU2V/uaBrKQnyM0PkU140cCAwEAAaOCAdwwggHYMA4GA1UdDwEB/wQEAwIFoDAM
BgNVHRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDovL3NlY3Vy
ZS5nbG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5BggrBgEFBQcw
AYYtaHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUGA1UdIARe
MFwwCQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUFBwIBFiZo
dHRwczovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDagNKAyhjBo
dHRwOi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwIwYDVR0RBBww
GoEYdmlrYXMuZ3VwdGFAYnJvYWRjb20uY29tMBMGA1UdJQQMMAoGCCsGAQUFBwMEMB8GA1UdIwQY
MBaAFAApNp5ceroPry1QLdugI4UYsKCSMB0GA1UdDgQWBBQI6pBWVwIN47wGrC1m7lYfqN94QjAN
BgkqhkiG9w0BAQsFAAOCAgEAOdSnSEyuTvTtsnmEilB0JfgRKx1MM7kNdv0pfWcINJhssfHD8Fc5
wm+JzenYR9yJAkntX0Lr9yv+OG0Jqhvy7u9gKljfI4jXO4qxZ2jf1YvI+fDK29/NV3JAQuipT3Vs
IxBI73CQO11VwMePOTsUNM1s+9cWT5zLuqOEEu+95jRo5KEtH1/4nahrToLU1Y+flylsBaAUhB72
KoBBzdewa+psa32lY8X23AWDoczIlUBmPt0hmApBvHOUCYszSiBu4/VhVDuq2iMBtnYAj2j9Q7Ct
pZHPj6fQv247S9dTDDym05r8arHAsUw7B29KvPfxeaqexL4gwQQjIsfdZeh88XYLXA+mvEej6OlO
YO3546G7bczFxIjO6V9RrvYEeAb+n7udXYymuIm02XtxIkr/Uk0gRuFoOpG2Dw1OH8xsOUER1+16
qGb2QKMgaKL/IIM3gXAuCxNVBOT+Fj/wh5hw7MFvTTXPFA8IKusoHZYpxdrr9xjoJ/wt6j4/E6K4
IO/WuSc4nM6kshiwIu5c6r97213ZtJFOrjoITiBIYFP0WQsTsEbWvaBX/7daT5IVr9rvCOCk2JA8
bOWwP4OYXCKJY5nZOntb0ECSI7RM0kGelGY4MAD42+OBWHxKU1Qvt5WK4kIXdKpdFp9Drv17PyCU
dR4AvAJyWnkqZyi5QuRg/hMxggJXMIICUwIBATBiMFIxCzAJBgNVBAYTAkJFMRkwFwYDVQQKExBH
bG9iYWxTaWduIG52LXNhMSgwJgYDVQQDEx9HbG9iYWxTaWduIEdDQyBSNiBTTUlNRSBDQSAyMDIz
Agxt8eaxmNwH4eu5pUowDQYJYIZIAWUDBAIBBQCggccwLwYJKoZIhvcNAQkEMSIEIMSTL7UCBvSd
AoWZEW1GhDovHE5srBiitLxe2H3xRD7BMBgGCSqGSIb3DQEJAzELBgkqhkiG9w0BBwEwHAYJKoZI
hvcNAQkFMQ8XDTI2MTIzMDE0MzQzOVowXAYJKoZIhvcNAQkPMU8wTTALBglghkgBZQMEASowCwYJ
YIZIAWUDBAEWMAsGCWCGSAFlAwQBAjAKBggqhkiG9w0DBzALBgkqhkiG9w0BAQcwCwYJYIZIAWUD
BAIBMA0GCSqGSIb3DQEBAQUABIIBAInIpN+RZkIORuU/4NGWTz5g9qvJnI/pGa3JA39OLIEYO8KM
MxAV+Wx/M/EVrzX8KXXZPAU1+EhphxeObhHb9VY6I0vJ/77M4IkTaWOMP6U1qIn+fesWDSjZ+GDZ
HqdNM8nkQXddVA+94vqko2bV3pao8wbfWIszJJitFfdzSj3o87zJNZmZEoyFdiZaTgwMnvRWh/76
csNvmmLHVpjMmrzfMLnk8pn/6A+0WaQ9NId5e6TW9p+N8gX0G0q+ey1hqFW4uO9V+ghcsKaayJwp
z6Lze3R+XV2PxLK493hpgtLFIe4HNUaFf3xgLhm5y6dNkG38xcQVTWhnL7XJogN/gJ8=
--0000000000008c09760663dace19--
