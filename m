Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474632;
	b=Pwhr/kPA3HsObVsk0U2KuWyasDQ12P99/1DTsmqMXQWr2ePSttpcytk7kTCO30GNyKvi
	 FJIRwIVO69Kn867xXr9PPJQTvQkC58UvBaVsiLE8HGpCY4wuovKNlz/pFyNhAv9Hk4sJU
	 Q+CbHjA5hqM2YJPMWs+H5EkxEL3USUHdfXsNZ2EUgjeec2DRcUdgZo8uFc6hqxmHtEfvO
	 XcUUOjNR460ph2X18bdNMzC2tAeZA0ygxHM3eMAygsFbmCaoUb904KqBjffAOPPqNka+N
	 6tTl/vZImK2DFnUvsMwzTh668586eRKL1vr89Q5rnRbPpGwCHtqPW86xSBb7yr3L/sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474632;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=XnfEBWtl5G62siIQKnM2TV706ss3LRYRQ2NGHeUmiIA=;
	b=oPnLZ/n57q88pWjFCuYP676vs+xwq7GjmeNvQ1PW90yiNCUvsqtJo3P/YbJQLWEO3R+S
	 H3I3mWNAY0el01q4aR1iRqHclP4vSlhEXUWd55c+n7YwyMxG9vXXO0nu7CCjwY8MXMP8M
	 BpMgsx+UWwfdEoEE/p99aU6pBSW0kP4RtBuIXJxylWWmHTxB+A01rfgZiCuN64R9+ttMi
	 KU5rmNUrLmHag2TCwztmuhX2Zzs0ckkNffw/0BnoSp7hw2nfcpBjvIhvkJJDV0WCgtUzD
	 CEpr7YQycI4xykxtCSMs3tSsuBVGsOLGK6j0POukJd9n6Ob0+VUhEFuA4S5ML14ij6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBmXGoHS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6F14606A31F;
	Mon, 28 Dec 2026 16:17:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBmXGoHS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD42A1F000D9;
	Mon, 28 Dec 2026 16:17:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798474632;
	bh=XnfEBWtl5G62siIQKnM2TV706ss3LRYRQ2NGHeUmiIA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nBmXGoHS2a0fUbDjmxs/OlQ9o6mYL+s1JcU7JdzdzTiK05vURMfJSPALilmoOz8UK
	 87+klTtU53STmPBHNmwKccDtO9VKwAvksTnc7hB+8w2aGrd0ukK6zxNbuTI++v+2nB
	 kPZrVD6b+sL7+ZpSv/FvlaDthR3ST6RnJP8Yhs+NoglDbPS7JfluWb4yt1DKzGXMzs
	 T4jQWQul3utLr2Q0fHSOqWha59wwoCQNV0snKbnidI0uKt0SAaRWZ1z2VP3HSkSbuL
	 1Lm6N6n4Eiez0bcXxYuqHzyOJ8/JwtZYry64NYDQmQkAKuWVocQHnZeOv4fbn2d3aI
	 hN6rKkprXxhHg==
Subject: Re: [PATCH v2] net: bnge: reject an out-of-range HWRM response length
From: netdev-bot+sashiko@kernel.org
To: liuwb@xiaopeng.com
Cc: vikas.gupta@broadcom.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 bhargava.marreddy@broadcom.com, rajashekar.hudumula@broadcom.com,
 netdev@vger.kernel.org, stable@vger.kernel.org
Date: Mon, 28 Dec 2026 16:17:11 +0000
Message-ID: <179847463133.179043.10852444273512521646@kernel.org>
In-Reply-To: <20261224160036.3257551-1-liuwb@xiaopeng.com>
References: <20261224160036.3257551-1-liuwb@xiaopeng.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The lower bound in bnge_hwrm_resp_len_ok() is off by one against
  the response header it is meant to protect.
- [Medium] The new -EIO exit in the polling path of __hwrm_send_ctx() can
  release or reuse the response buffer while the device may still be…
- [Low] The commit message understates the bug in the polling path of
  __hwrm_send_ctx().

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the bnxt
  driver has the same unchecked firmware response length in…

--

net: bnge: reject an out-of-range HWRM response length

This commit adds bnge_hwrm_resp_len_ok() and calls it from both the
completion ring path and the polling path of __hwrm_send_ctx(). Firmware
response lengths below sizeof(struct output) or above the one-page response
buffer are now rejected with -EIO before the valid byte pointer is formed.

> The completion ring path writes the valid bit without checking it first,
> and the polling path reads it before failing. Short lengths make the
> valid bit overlap the response header, and long lengths access outside
> the buffer.

[Severity: Low]
This isn't a bug in the code, but is the description of the polling path in
__hwrm_send_ctx() (drivers/net/ethernet/broadcom/bnge/bnge_hwrm.c) accurate?

It reads as if the polling path only does an out-of-bounds read and then
fails. Without the new check, the loop ends as soon as the out-of-range byte
is non-zero:

	if (*valid)
		break;

Execution then skips the BNGE_HWRM_FIN_WAIT_USEC timeout branch and reaches
the write shared by both paths:

	*valid = 0;

With a resp_len larger than the page, that is an out-of-bounds write. The
path only fails after the read if the byte stays zero for the whole wait.

Polling is also the default, since bnge_hwrm_req_create() sets cmpl_ring to
BNGE_HWRM_NO_CMPL_RING.

Could the message say that both paths can write outside the buffer?

> diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_hwrm.c b/drivers/net/ethernet/broadcom/bnge/bnge_hwrm.c
> index 80231286d29a3..36a10ebe21411 100644
> --- a/drivers/net/ethernet/broadcom/bnge/bnge_hwrm.c
> +++ b/drivers/net/ethernet/broadcom/bnge/bnge_hwrm.c
> @@ -285,6 +285,19 @@ static void bnge_hwrm_req_dbg(struct bnge_dev *bd, struct input *req)
>  			dev_err((bd)->dev, fmt, __VA_ARGS__);       \
>  	} while (0)
>  
> +static bool bnge_hwrm_resp_len_ok(struct bnge_dev *bd,
> +				  struct bnge_hwrm_ctx *ctx,
> +				  u16 len, u32 req_type)
> +{
> +	if (len < sizeof(struct output) || (u32)len > BNGE_HWRM_RESP_RESERVED) {

[Severity: High]
Is the lower bound in bnge_hwrm_resp_len_ok()
(drivers/net/ethernet/broadcom/bnge/bnge_hwrm.c) off by one?

struct output in include/linux/bnge/hsi.h is exactly 8 bytes and has no valid
member:

	/* output (size:64b/8B) */
	struct output {
		__le16	error_code;
		__le16	req_type;
		__le16	seq_id;
		__le16	resp_len;
	};

A firmware resp_len of 8 passes the check, and __hwrm_send_ctx() then
computes:

	valid = ((u8 *)ctx->resp) + len - 1;

That is byte 7, the high byte of resp_len, so the valid byte still overlaps
the response header.

In the polling path, that byte is zero for a length of 8. The loop runs for
the full BNGE_HWRM_FIN_WAIT_USEC and returns -EBUSY instead of the new -EIO.

In the completion ring path, there is no valid byte check. The write of
*valid = 0 goes into resp_len, and a header-only response with an error_code
of 0 is returned as success.

Lengths 9 to 15 also pass. There a payload byte is treated as the valid byte
and then zeroed.

The generic error response, struct hwrm_err_output, is 16 bytes with valid at
byte 15, and hsi.h has no 8-byte output layout for any command.

Would sizeof(struct hwrm_err_output) be the right minimum here? At the least,
should a length equal to sizeof(struct output) be rejected?

> +		bnge_hwrm_err(bd, ctx, "Invalid hwrm resp len %u: 0x%x\n",
> +			      len, req_type);
> +		return false;
> +	}
> +
> +	return true;
> +}
> +

[ ... ]

> @@ -370,6 +383,10 @@ static int __hwrm_send_ctx(struct bnge_dev *bd, struct bnge_hwrm_ctx *ctx)
>  			goto exit;
>  		}
>  		len = le16_to_cpu(READ_ONCE(ctx->resp->resp_len));
> +		if (!bnge_hwrm_resp_len_ok(bd, ctx, len, req_type)) {
> +			rc = -EIO;
> +			goto exit;
> +		}
>  		valid = ((u8 *)ctx->resp) + len - 1;

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but does
__hwrm_send() in drivers/net/ethernet/broadcom/bnxt/bnxt_hwrm.c need the same
check?

It uses the firmware-supplied resp_len to locate the valid byte in three
places, and none of them compares it against the one-page
BNXT_HWRM_RESP_RESERVED buffer.

The completion path has no check on len at all:

	len = le16_to_cpu(READ_ONCE(ctx->resp->resp_len));
	...
	valid = ((u8 *)ctx->resp) + len - 1;

A zero length points before the buffer there, and a length above PAGE_SIZE
points past it.

The missed-completion recovery path for HWRM_RING_FREE only checks that len
is non-zero and that the sequence id matches:

	if (len && resp_seq_id == ctx->req->seq_id)
		valid_byte = READ_ONCE(*((u8 *)ctx->resp + len - 1));

The polling path relies on the same two conditions.

All successful paths then reach *valid = 0, so a resp_len above PAGE_SIZE can
give the same out-of-bounds write that this patch fixes in bnge.

Is an equivalent bnxt fix planned?

>  	} else {
>  		__le16 seen_out_of_seq = ctx->req->seq_id; /* will never see */
> @@ -414,6 +431,11 @@ static int __hwrm_send_ctx(struct bnge_dev *bd, struct bnge_hwrm_ctx *ctx)
>  			goto exit;
>  		}
>  
> +		if (!bnge_hwrm_resp_len_ok(bd, ctx, len, req_type)) {
> +			rc = -EIO;
> +			goto exit;
> +		}
> +

[Severity: Medium]
Can this exit in the polling path of __hwrm_send_ctx()
(drivers/net/ethernet/broadcom/bnge/bnge_hwrm.c) release or reuse the
response buffer while the device is still writing to it?

At this point the driver has only seen a non-zero resp_len and a matching
seq_id, which shows that the header has landed. The valid byte loop below
waits for the rest of the response, and the new check jumps to exit before
it.

For a context that is not held, the buffer goes straight back to the pool:

__hwrm_send_ctx()
  __hwrm_ctx_invalidate()
    dma_pool_free()

dma_pool_free() requires that the device not touch the block again.

A held context can be reused right away. bnge_hwrm_stat_ctx_free() ignores
the send error and loops:

	req->stat_ctx_id = cpu_to_le32(nqr->hw_stats_ctx_id);
	bnge_hwrm_req_send(bd, req);

The next send clears the same response page and issues a new command. If late
writes from the rejected response land after that memset, could they leave a
non-zero byte where the next valid byte is expected?

It isn't proven that firmware reporting an invalid length would still have
writes outstanding, but nothing in this path rules it out.

Before this patch, an oversized length could still wait up to 50 ms in the
valid loop if the out-of-range byte was zero.

Would a bounded delay before leaving on this path be safer?

>  		/* Last byte of resp contains valid bit */
>  		valid = ((u8 *)ctx->resp) + len - 1;
>  		for (j = 0; j < BNGE_HWRM_FIN_WAIT_USEC; ) {

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224160036.3257551-1-liuwb%40xiaopeng.com
