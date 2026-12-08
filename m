Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742349;
	b=Wlr2XGM3afrRZTc5EyFKpCaakh8D1KvPTe0rRqkUoYqKT/J36z5u9cvs36Z3AvWKwt4l
	 XB3LQbcRQLa1CVJDnWh2S494XJjekycLSScW4XGgs/8NW0Z9UiwYPjJHVUqLGsvmnnhfx
	 QGWbgg61i/3jeTY9Epvx6Lps3VWO0wnsqbGEQn/VLuH2MTmkCTn1T+k6liems6u3/rKZT
	 0ezQiwY/ggx/7W6azd/HQWDQwuLUjG9uQRecF/JA1yZAkjYNh05+lhRiVXd1zpEMOyOr+
	 1dG7O2LrwJwb9wvmGKVm53fmkflUINhSCf7wlUsHXcWi19UnfTNzBlktaaT+t6higXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742349;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=w/7K0xIHWrn+Bw1ZhQfRwG+MX9+iSClZKxr7iUL8csU=;
	b=ZhXK4cpGPMgwcDfuynOB8EpGWfVLwLpB18GCHcKWIVCD3+VBPumENWb5+QHVir0UU8/n
	 ourV40NxDeOEKNnDPcjHkxJ9pBmlBSeZtlls+YkIkCgJrYTqMCwD7/qQpHb5jR5pFR6Fs
	 W3x73wXm0ofDauu4tYqBWSXFTqzTbJtvwSwCLd/P80a2OkQj5mv8ZFJsCyTm7zmuyA8qS
	 EdyTfKSRmK30yKzr3LHJHsVKu9P6sz6LLiuaktnnL0szAoMsEMM841CNLkHquqooCsxzO
	 h2ddsVmplZj0yqRoDHso3A6/XBr57F16xZCtrq4x4e6L9Ujf77uGHGfS8IUtAOC5+Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OIo8VPrk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19A10606A32D;
	Tue,  8 Dec 2026 15:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OIo8VPrk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DC791F0092B;
	Tue,  8 Dec 2026 15:05:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742349;
	bh=w/7K0xIHWrn+Bw1ZhQfRwG+MX9+iSClZKxr7iUL8csU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OIo8VPrkanG/hI1Gg50ukcsESD9wK79xxSsEUsVxqqKkq9aE2plfM+oHIMe7zCKC9
	 jHc1PuFdBj8e9pYBtfNe74VhltndRV71pk9ijGV3ibbq5XUncs0rImf7E0nlonUjPc
	 EIlLjtLRab1B6PMng5E1YOuO+gvfIVqzpTeawQzNxahUOGyWJ2LWwvc91dcTldDQUg
	 GtSXpuj7lvfCPemX6+eIYeWupzhlYRbQoalXBSD18pJKR/GGh1afWE+5dB4olLWFSn
	 lJzhqtEpSS2Fk6PojSf8K64eGe6Zfw1eEeXy1Tb9lDwJjNoAyH2/R4pO6c9W3qUQYr
	 1s0XQGzHeQ0cw==
Subject: Re: [PATCH] net: arcnet: fix packet length calculations in
 capmode/rfc1051/rfc1201
From: netdev-bot+sashiko@kernel.org
To: enelsonmoore@gmail.com
Cc: netdev@vger.kernel.org, stable@vger.kernel.org, mgr@kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com
Date: Tue, 08 Dec 2026 15:05:48 +0000
Message-ID: <179674234807.3148.13467379312535701316@kernel.org>
In-Reply-To: <20261205220304.399676-1-enelsonmoore@gmail.com>
References: <20261205220304.399676-1-enelsonmoore@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The three rx() hunks change `length >= MinTU` to `length >
  MTU` in drivers/net/arcnet/capmode.c:rx(), rfc1051.c:rx() and…
- [Low] The commit message says 257-byte packets were being transmitted
  as 260 bytes and applies this to rfc1201 too.

--

net: arcnet: fix packet length calculations in capmode/rfc1051/rfc1201

This commit takes two off-by-one fixes that were made to arc-rawmode.c
and applies them to capmode, rfc1051 and rfc1201. In rx(), the test that
picks ofs changes from length >= MinTU to length > MTU. On the transmit
side, the long-packet test changes from > MinTU to >= MinTU.

> diff --git a/drivers/net/arcnet/capmode.c b/drivers/net/arcnet/capmode.c
> index 7a0a799737698..b566313dc87e1 100644
> --- a/drivers/net/arcnet/capmode.c
> +++ b/drivers/net/arcnet/capmode.c
> @@ -51,7 +51,7 @@ static void rx(struct net_device *dev, int bufnum,
>  	arc_printk(D_DURING, dev, "it's a raw(cap) packet (length=%d)\n",
>  		   length);
>  
> -	if (length >= MinTU)
> +	if (length > MTU)
>  		ofs = 512 - length;
>  	else
>  		ofs = 256 - length;

[Severity: Medium]

Can a length of 256 actually reach this function? arcnet_rx() computes
length before it calls the protocol rx():

drivers/net/arcnet/arcnet.c:arcnet_rx() {
    ...
	if (rxdata.pkt.hard.offset[0]) {
		ofs = rxdata.pkt.hard.offset[0];
		length = 256 - ofs;
	} else {
		ofs = rxdata.pkt.hard.offset[1];
		length = 512 - ofs;
	}
    ...
}

Short frames give 1..255 and long frames give 257..512. The old
length >= MinTU test already matched that split exactly.

This rx() also never changes length, because the skb is sized from the
value passed in. So the hunk can't change the received packet length.

The only frames handled differently now are short-format frames with
offset[0] of 1 or 2. Those have length 255 or 254, which is above MTU
(253). Before the patch, ofs = 256 - length matched the offset[0] that
arcnet_rx() used. After the patch, ofs becomes 257 or 258.

Does the following read then fetch the payload tail from the other half
of the 512-byte card buffer?

	if (length > sizeof(pkt->soft))
		lp->hw.copy_from_card(dev, bufnum, ofs + sizeof(pkt->soft),
				      pkt->soft.raw + sizeof(pkt->soft)
				      + sizeof(int),
				      length - sizeof(pkt->soft));

That half holds whatever an earlier RX or TX frame left behind. The data
is then passed up through netif_rx(), and for capmode it reaches packet
sockets. Since ofs + length == 512, the read stays inside the buffer,
but the data is stale.

The same change is made in rfc1051.c:rx() and rfc1201.c:rx(). In
rfc1201.c, ofs feeds copy_from_card() in both the unsplit path and the
split reassembly path. arc-rawmode.c:rx() already uses the same
length > MTU test, so it looks like it has the same mismatch with
arcnet_rx().

This is tagged for stable as a length fix. Should the rx hunks be
dropped? If they stay, could the commit message say that they don't
change anything for spec-compliant traffic?

[ ... ]

> diff --git a/drivers/net/arcnet/rfc1201.c b/drivers/net/arcnet/rfc1201.c
> index f2ec58d06fc35..f8c0d7e125ee6 100644
> --- a/drivers/net/arcnet/rfc1201.c
> +++ b/drivers/net/arcnet/rfc1201.c

[ ... ]

> @@ -448,7 +448,7 @@ static void load_pkt(struct net_device *dev, struct arc_hardware *hard,
>  
>  	/* assume length <= XMTU: someone should have handled that by now. */
>  
> -	if (softlen > MinTU) {
> +	if (softlen >= MinTU) {
>  		hard->offset[0] = 0;
>  		hard->offset[1] = ofs = 512 - softlen;
>  	} else if (softlen > MTU) {	/* exception packet - add an extra header */

[Severity: Low]

The commit message quotes "257 byte packets were being transmitted as
260 byte packets" and applies that to rfc1201 as well. Is that accurate
for load_pkt()?

Before this patch, softlen == 257 failed the softlen > MinTU test and
took the exception packet branch. That set ofs = 255 and offset[1] = 251,
and wrote a 4-byte excsoft header with split_flag 0xff in front of the
data, giving a 261-byte frame.

The receiving rfc1201 rx() already handles this:

	if (soft->split_flag == 0xFF) {		/* Exception Packet */
		...
		length -= 4;
		ofs += 4;
		lp->hw.copy_from_card(dev, bufnum, 512 - length,
				      soft, sizeof(pkt->soft));
	}

So the packet is delivered correctly as 257 bytes.

capmode and rfc1051 pad by 3 bytes, but rfc1201 doesn't seem to have
had the 260 byte problem. For 257-byte segments, this hunk changes the
wire format from an exception frame to a plain long frame. Old and new
receivers decode both correctly.

Could the commit message describe the rfc1201 change separately, so
stable backporters don't assume rfc1201 users were affected?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205220304.399676-1-enelsonmoore%40gmail.com
