Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030578;
	b=KQDzMnUvcOjZzAp8eHpllnZ11DrEzf0blAt2JMbQBSuIxA1whqASBs3bAGDC7jsf0qiw
	 PJIhZYweZrDY5736dkO8ms8IlOBa7R+uqe1gLjhn9mbT+hVw6ZxKpy1413drgur79ZIOM
	 TfLbYnBvSSuwe4pvWC4xhfQnkD2p8T9z44EJda9V1OaRroh8q17cQN48x42wSZsaZkvre
	 4udFDxsKYVdEuOMhaWU5iKzam5fhol2jnygKb/GE7C3VwZahbnbzYu40vhCHdOjaGzloA
	 qxXwMcTR++JBSHxYdeukl8/jQUGUlu2ar7aIe8pEMDyK97I2kzGnemgednPJG4JQVow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030578;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=iu65cZVr48TdmVAsXLn37a7gNDWGtwWddX/hEOkJDoo=;
	b=iZ8sJPJwudXzBw0kYWWByu+IRRbxeiUe8YflrtdO8e4VT9Kykty/TA8Qek22Ha6iBxqO
	 NFu6Zq8GwlpD8XR4nD6+d4GC9B0v+BMAt2ewacXkG/m8VUo9jGAjSnW7p+SIrr+2HfZmk
	 2y6Fg63Hv5I0isclgs8F3qi3wduKO/r1Jq43Nk09o6OwXNx8fzjmNPy5HyhTDLrWJHvHr
	 kJrq9c2y6/qmud/WJOO3gw7HOKs8gQ5g01FudpxtpmBX/uLhDMnhq4RZOwAG8WzPU7Pc1
	 KSmKEdjTCql8kHMlSwaFSNMnu/YIXvxCBf0pOfxf6Ix4IyQVHxkLK4ND+IInx7tWVOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WU3zFAmK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4500B606A31A;
	Wed, 23 Dec 2026 12:56:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WU3zFAmK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 433621F000D9;
	Wed, 23 Dec 2026 12:56:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798030577;
	bh=iu65cZVr48TdmVAsXLn37a7gNDWGtwWddX/hEOkJDoo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WU3zFAmKqtnOn68qs7dcaoLHGdLEKOhG9mGTrTv3Rk7+1VURaU7UwM1IQ8os0Ey6n
	 2y/S1nyDdHhOsf9h7jlA1SgZ/tVSWQnKRTR07sHUzQRNy4mLyPAYh/9sHGNScxcYWM
	 6P+9cdfe4PvzPnbzGOExjNLv5ebjFV7UG6iRpwvyyfMhBVpAxNBhot5e7vCxyUGecw
	 uHbfPJNEb7D/Rx0iYZ8+12th6wzzP2d8AoJ5yddcpl552XbBp+Rs3LO0H+XEOlIhsL
	 UxsH8yO7AKvE02CQWtiuVELqj04qCs2ojW+Ixi0MVEjxqrz2MoT55aB2sn6VlZKbTX
	 iLkhZEUSKjCfg==
Subject: Re: [PATCH net] net: arcnet: drop RFC1201 frames shorter than the
 protocol header
From: netdev-bot+sashiko@kernel.org
To: liuc63@xiaopeng.com
Cc: mgr@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, linqj@xiaopeng.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Wed, 23 Dec 2026 12:56:16 +0000
Message-ID: <179803057681.179043.13980107381085224681@kernel.org>
In-Reply-To: <20261219124235.10691-1-liuc63@xiaopeng.com>
References: <20261219124235.10691-1-liuc63@xiaopeng.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 0 (1) · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new check in rx() (drivers/net/arcnet/rfc1201.c:151-155),
  `if (length < sizeof(pkt->soft))` (16 bytes), runs before the code…
- [High] The new minimum-length check is applied to `length` before the
  exception-packet adjustment, so it does not close the unsplit-path…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but the other
  ArcProto rx() handlers have the same short-frame pattern.
- [Low] This problem wasn't introduced by this patch, but in rx()
  (drivers/net/arcnet/rfc1201.c:169) the exception branch re-reads the…

--

net: arcnet: drop RFC1201 frames shorter than the protocol header

This patch adds a minimum length check to rx() in
drivers/net/arcnet/rfc1201.c. Any frame shorter than sizeof(pkt->soft) is
dropped before the split and unsplit paths run. The aim is to stop the
unsplit path from copying a full struct archdr into a smaller skb, and to
stop length - RFC1201_HDR_SIZE from underflowing in the split path.

> diff --git a/drivers/net/arcnet/rfc1201.c b/drivers/net/arcnet/rfc1201.c
> index f2ec58d06fc35..edfa066e3854d 100644
> --- a/drivers/net/arcnet/rfc1201.c
> +++ b/drivers/net/arcnet/rfc1201.c
> @@ -148,6 +148,12 @@ static void rx(struct net_device *dev, int bufnum,
>  	else
>  		ofs = 256 - length;
>  
> +	if (length < sizeof(pkt->soft)) {
> +		dev->stats.rx_errors++;
> +		dev->stats.rx_length_errors++;
> +		return;
> +	}

[Severity: High]
Can this check drop valid last fragments of split RFC1201 packets?

The check runs before rx() picks the split or unsplit path, so it also
applies to split fragments. The driver's own transmit side produces short
last fragments. In continue_tx():

	seglen = maxsegsize;
	if (seglen > out->dataleft)
		seglen = out->dataleft;
	out->dataleft -= seglen;

	load_pkt(dev, hard, newsoft, seglen + RFC1201_HDR_SIZE, bufnum);

maxsegsize is 504, so the last segment carries (L mod 504) data bytes plus
the 4-byte header. Its softlen can be as small as 5, and load_pkt() encodes
it as:

	hard->offset[0] = ofs = 256 - softlen;

On receive, arcnet_rx() already handles length < sizeof(soft) on purpose:

	} else {
		memset(&rxdata.pkt.soft, 0, sizeof(rxdata.pkt.soft));
		lp->hw.copy_from_card(dev, bufnum, ofs, soft, length);
	}

Before this patch, the split path in rx() handled such a fragment
correctly. It only needs length >= RFC1201_HDR_SIZE:

	lp->hw.copy_from_card(dev, bufnum, ofs + RFC1201_HDR_SIZE,
			      skb->data + skb->len,
			      length - RFC1201_HDR_SIZE);
	skb_put(skb, length - RFC1201_HDR_SIZE);

With the new check, a final fragment of 5 to 15 bytes is counted as an
rx_length_error and dropped. Reassembly never completes. in->skb stays
allocated until a later frame from the same source aborts it.

With the RFC1201 MTU of 1500, wouldn't every datagram of 505-515 or
1009-1019 bytes now be silently lost between ARCnet hosts? If rfc1051 is
also loaded, choose_mtu() picks 507, and 505-507 byte datagrams would
still be affected.

The commit message says:

    That frame carries no payload: drop it before the header is consumed.

Does that hold for split fragments, which carry data after a 4-byte
header?

The three hazards seem to need different bounds:

  split path:             length >= RFC1201_HDR_SIZE
  unsplit archdr memcpy:  length >= sizeof(pkt->soft)
  ARP fixup:              RFC1201_HDR_SIZE + sizeof(struct arphdr) + 1

Would it work to check RFC1201_HDR_SIZE up front, and apply the
sizeof(pkt->soft) bound only in the unsplit branch?

> +
>  	if (soft->split_flag == 0xFF) {		/* Exception Packet */
>  		if (length >= 4 + RFC1201_HDR_SIZE) {
>  			arc_printk(D_DURING, dev, "compensating for exception packet\n");

[Severity: High]
Is the new check applied to length too early, before the exception packet
adjustment?

A frame with split_flag == 0xFF and a length of 16 to 19 passes the new
check. After that, the length >= 4 + RFC1201_HDR_SIZE test above is always
true. The "short RFC1201 exception packet" else branch becomes
unreachable.

The exception code then does:

	length -= 4;
	ofs += 4;
	lp->hw.copy_from_card(dev, bufnum, 512 - length,
			      soft, sizeof(pkt->soft));

This brings length back down to 12..15 and re-reads the soft header. For
a short-format frame, the re-read header comes from stale card RAM. For a
long-format frame with offset[1] of 493..496, it comes from the frame
itself.

If the re-read split_flag is 0, the unsplit path runs:

	skb = alloc_skb(length + ARC_HDR_SIZE, GFP_ATOMIC);
	...
	skb_put(skb, length + ARC_HDR_SIZE);
	...
	memcpy(pkt, pkthdr, sizeof(struct archdr));

The skb_put() region is 16..19 bytes, but the memcpy() copies 20 bytes.

If proto is ARC_P_ARP, the MS-DOS fixup also reads ar_hln/ar_pln and may
do:

	*cptr = saddr;

That write is at skb data offset 16. Isn't that at or past skb->len when
the adjusted length is 12?

This looks like the same short-frame write past the skb_put() region that
the commit message describes fixing. Should the bound be checked after the
exception adjustment, for example by requiring
length >= 4 + sizeof(pkt->soft) in the exception branch?

[Severity: Low]
This is a pre-existing issue, and this patch did not introduce it. The
exception branch re-reads the soft header at 512 - length, whatever the
frame format and regardless of ofs:

	lp->hw.copy_from_card(dev, bufnum, 512 - length,
			      soft, sizeof(pkt->soft));

When the adjusted length L is below 16, this reads card offsets
[512 - L, 528 - L), which runs past the 512-byte receive buffer. Before
this patch the overrun could be up to 12 bytes (L = 4). After it, the
overrun is up to 4 bytes (L = 12).

The com20020 backend computes the card address with no bounds check:

	int ioaddr = dev->base_addr, ofs = 512 * bufnum + offset;

So the extra bytes come from the next card buffer, or from beyond card RAM
when bufnum is 3. Those bytes then decide split_flag and proto, and are
copied into the delivered skb. Should this re-read use ofs, or check that
the frame is long-format?

[Severity: Medium]
This is a pre-existing issue, and this patch did not introduce it. Other
ArcProto rx() handlers use the same short-frame pattern.

arcnet_rx() passes frames with length < sizeof(soft) to whichever handler
the proto byte selects:

	arc_proto_map[soft->proto]->rx(dev, bufnum, &rxdata.pkt, length);

rx() in drivers/net/arcnet/rfc1051.c and rx() in
drivers/net/arcnet/arc-rawmode.c both allocate length + ARC_HDR_SIZE and
then do this without any minimum length check:

	memcpy(pkt, pkthdr, sizeof(struct archdr));

rx() in drivers/net/arcnet/capmode.c sizes the skb from length and then
copies a fixed-size header:

	memcpy(pktbuf + ARC_HDR_SIZE + sizeof(pkt->soft.cap.proto) + sizeof(int),
	       pkthdrbuf + ARC_HDR_SIZE + sizeof(pkt->soft.cap.proto),
	       sizeof(struct archdr) - ARC_HDR_SIZE - sizeof(pkt->soft.cap.proto));

For short frames, don't all of these write past skb->tail as well?

A single 16-byte bound in arcnet_rx() would break RFC1201 split fragments,
so a per-protocol check like the one in this patch seems the right
approach. Could the peer handlers get similar checks in follow-up patches?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219124235.10691-1-liuc63%40xiaopeng.com
