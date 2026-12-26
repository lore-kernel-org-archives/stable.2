Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798275079;
	b=XTaeybmlmhuClx9z7KmfgKAb08AaP7cuFSzHq0vnEPDEhYoG17xwO/jGdLqC0Uhbadri
	 h77tnelHAucJ3wTLueEmk6eRtKAt91SaiNJ3h8RMSV4jwCIbFp2uYDcRd67s/azYJsYQ9
	 naVmky2lm3EX/R1KSQ/PuSryi+mWpK+eNYVFS/tRgW/WLxDcOhKQSBLsWdZMpwxRo9lXN
	 zZtXn62dBJ/2OgeH4x4vEnW4WByMOPbJ0nQ1280A5kORuES5KKmS/UxjT9PGfsKOC3JBE
	 Pt09rMTcZy0juJJF29N3kqU4AjbztxQOvG/a79QroO1EO/9JDSGP1zeMpDAptf5ckBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798275079;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=PgGtl/GIidn2/7UKP58VZeQ9EUjPU5iJeQDUZPtJZyQ=;
	b=K+BMkS2cfjQJH+lQPYc5/i9GmUXr6Wa633tXPh8BTAKDx1K/A/xH00hJh+IcBTru9BFA
	 pnRCX6qnGEenltQFgeLSqPddroNP+5YCvyxShGF6vkcBYaTYLNuTXElbyQ6zEMdeafjFU
	 X9ZAPu5GhL/+WGv/6r6XDd6D49gsCi1Kyirvx9TGkbE8F6vivRKa4HvfL/xPdx+kQJzAn
	 65ZqmyE6H1TAMpzdiZtRsaF+OhUYGAgM6TWFTQ4CnXxOGW5Sz2fGaHQrwE+Xn0A6hKN0K
	 8c+3rjbN3OQBUHUmchRC6rsHDubNKKFWFUIe2D3RwWyy1lnFhP93WFKoSmtmqQ1mTnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jH04qesw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A028606A31A;
	Sat, 26 Dec 2026 08:51:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jH04qesw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 978941F000D9;
	Sat, 26 Dec 2026 08:51:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798275079;
	bh=PgGtl/GIidn2/7UKP58VZeQ9EUjPU5iJeQDUZPtJZyQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jH04qesw7CIyNiqki3vB4JKVkDTKUavk/6QF4fl6M7UCFsSQf6k89I8Ns7qoAsecz
	 Z2w2Gjk8TjVpwOF2jMhpUQU9KS2kQBYV0lP/ArxEaO3g2UQVXBPudsBAiAZR5JM4pm
	 NQkiXmg1q8EvlTyGaicVhvwZydSAj50ymY/mLwrgbEGWqbIDWTie6iOzjMYy80boyv
	 6598747GfrARxhN7CXcCF/BRM0aDgLSNag6E0j3j+2A2MwQ+iSkeggmCIIAs07GPV1
	 kw8UzAJj/OKXR31LwR6P54VvQdApZtYxNrBL2PMkg3sIUuMyQGKzlm6MI94NJnLL+r
	 S8Bj8xH1u5JCg==
Subject: Re: [PATCH] net: b44: validate the RX frame length before using it
From: netdev-bot+sashiko@kernel.org
To: liuwb@xiaopeng.com
Cc: michael.chan@broadcom.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, stable@vger.kernel.org
Date: Sat, 26 Dec 2026 08:51:18 +0000
Message-ID: <179827507812.179043.4257541104768867690@kernel.org>
In-Reply-To: <20261222084015.895975-1-liuwb@xiaopeng.com>
References: <20261222084015.895975-1-liuwb@xiaopeng.com>
X-sashiko-severity: Medium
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

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch still accepts RX frames shorter than an Ethernet
  header.
- [Medium] net: b44: b44_rx() allows frames shorter than ETH_HLEN into
  eth_type_trans()
- [Low] The commit message understates the impact of the u16 length wrap.

--

net: b44: validate the RX frame length before using it

This patch adds bounds checks on the RX descriptor length in b44_rx().
After the zero-length retry loop, the re-read length is now also checked
against the upper bound. Lengths too short to hold the FCS are dropped
before the FCS is subtracted.

> b44_rx() checks the upper bound of the RX frame length but not the lower
> bound. Lengths 1-3 pass the len == 0 retry loop, then len -= 4 wraps the
> u16 to 0xfffd-0xffff. skb_put() is then asked to append ~64 KiB to an
> skb sized for RX_PKT_BUF_SZ bytes, triggering skb_over_panic() in NAPI
> context.

[Severity: Low]
Is this description complete?  The skb_put() panic only happens on the
non-copybreak branch:

    if (!bp->force_copybreak && len > RX_COPY_THRESHOLD) {

b44_alloc_rx_skb() sets bp->force_copybreak = 1 at runtime when it falls
back to GFP_DMA buffers because of the chip's 1GB DMA limit. This is a
normal condition on BCM4401 systems with more than 1GB of RAM.

With force_copybreak set, a wrapped len takes the else branch instead:

    copy_skb = napi_alloc_skb(&bp->napi, len);
    ...
    skb_put(copy_skb, len);
    skb_copy_from_linear_data_offset(skb, RX_PKT_OFFSET,
                                     copy_skb->data, len);

For a request of about 64KiB, napi_alloc_skb() falls back to __alloc_skb(),
and that can succeed. skb_copy_from_linear_data_offset() then reads about
64KiB past the end of the 1566 byte RX buffer. The result goes to
netif_receive_skb() as packet data, where AF_PACKET or bridging can expose
it.

The code change fixes this path too. Since the patch carries Cc: stable,
could the commit message also mention this out-of-bounds read and kernel
memory disclosure, and not only the NAPI-context panic? That would help
stable and security triage.

> diff --git a/drivers/net/ethernet/broadcom/b44.c b/drivers/net/ethernet/broadcom/b44.c
> index f994636fbd5f1..b40dc92e6d7d6 100644
> --- a/drivers/net/ethernet/broadcom/b44.c
> +++ b/drivers/net/ethernet/broadcom/b44.c
> @@ -790,12 +790,15 @@ static int b44_rx(struct b44 *bp, int budget)

[ ... ]

>  		/* Omit CRC. */
> -		len -= 4;
> +		if (len <= ETH_FCS_LEN)
> +			goto drop_it;
> +		len -= ETH_FCS_LEN;

[Severity: Medium]
Should this lower bound also leave room for an Ethernet header?  The
new check only guarantees that something remains after the FCS is
stripped, so an rh->len of 5 to 17 still gets through and leaves len at
1 to 13, which is less than ETH_HLEN.

Those lengths are below RX_COPY_THRESHOLD, so b44_rx() takes the
copybreak path:

    copy_skb = napi_alloc_skb(&bp->napi, len);
    ...
    skb_put(copy_skb, len);
    skb_copy_from_linear_data_offset(skb, RX_PKT_OFFSET,
                                     copy_skb->data, len);
    skb = copy_skb;
    ...
    skb->protocol = eth_type_trans(skb, bp->dev);

Only len bytes of copy_skb->data are written, and the rest of the
header area is left uninitialized.

In eth_type_trans(), eth_skb_pull_mac() calls
skb_pull_inline(skb, ETH_HLEN). That returns NULL without touching
skb->data or skb->len because ETH_HLEN > skb->len, and nothing checks
the result. eth_skb_pkt_type() then reads eth->h_dest, and
eth_type_trans() reads eth->h_proto at bytes 12 and 13, which were never
written for any of these lengths.

The read stays inside the allocation, so this does not crash, but
skb->protocol, and for the shortest frames skb->pkt_type, are derived
from uninitialized memory. netif_receive_skb() is also handed a
malformed skb whose MAC header was never pulled.

A conforming MAC should drop runts this short, so it would take a
faulty or emulated device to report such a length. That is also the
case for the lengths 1-3 this patch sets out to handle. The 5 to 17
range was not handled before this patch either, but since a lower bound
is being added here, it would make sense to cover it as well.

bgmac_dma_rx_read() in drivers/net/ethernet/broadcom/bgmac.c already
uses the stricter minimum before it strips the FCS:

    if (len < ETH_HLEN + ETH_FCS_LEN ||
        len > BGMAC_RX_MAX_FRAME_SIZE) {

Could b44_rx() test len < ETH_HLEN + ETH_FCS_LEN here instead?  That
would cover both the u16 underflow and the short header case.

[Severity: Medium]
Is this lower bound high enough?  Descriptor lengths 5 to 17 pass every
check in b44_rx(). Once the FCS is removed, they leave a frame of 1 to 13
bytes, which is shorter than ETH_HLEN.

Such a frame is below RX_COPY_THRESHOLD, so it takes the copybreak path:

    copy_skb = napi_alloc_skb(&bp->napi, len);
    ...
    skb_put(copy_skb, len);
    skb_copy_from_linear_data_offset(skb, RX_PKT_OFFSET,
                                     copy_skb->data, len);
    skb = copy_skb;
    ...
    skb->protocol = eth_type_trans(skb, bp->dev);
    netif_receive_skb(skb);

In eth_type_trans()->eth_skb_pull_mac(), skb_pull_inline(skb, ETH_HLEN)
returns NULL without pulling, because ETH_HLEN > skb->len. The return value
is ignored.

eth_skb_pkt_type() then reads eth->h_dest, and eth_type_trans() reads
eth->h_proto at offset 12. Both reads come from the uninitialized tailroom
of copy_skb.

Can skb->pkt_type and skb->protocol end up computed from uninitialized
memory here? This would also pass a runt skb with skb->len < ETH_HLEN to the
stack.

MAC header parsers such as AF_PACKET's dev_parse_header() ->
eth_header_parse() could then copy uninitialized h_source bytes to user
space.

bgmac_dma_rx_read() in drivers/net/ethernet/broadcom/bgmac.c uses the same
RX header format. It already rejects these lengths before stripping the FCS:

    if (len < ETH_HLEN + ETH_FCS_LEN ||
        len > BGMAC_RX_MAX_FRAME_SIZE) {

Would replacing the check with len < ETH_HLEN + ETH_FCS_LEN handle both the
u16 wrap and the runt frame case?

>  
>  		if (!bp->force_copybreak && len > RX_COPY_THRESHOLD) {
>  			int skb_size;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222084015.895975-1-liuwb%40xiaopeng.com
