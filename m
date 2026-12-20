Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.80.4.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797798785;
	b=sSckjuLxvZ3uuAmr31qRhHcfWXwNRIsiFkRzw/JUnoshNvPttEW6dOSfaSXNRbIaoBNg
	 47smXEA6/iLzzmsDF76bTvDIrThF16Tkh5xgkGeTJLZFuEYiGZ9UY9k1hn3LbBjadG9Q9
	 C9k4BBj8UtWEE3uOlr0/2kVKg1l5O+wVCfBRQF4QN7lOCW06PCuthY1YtAeIzWc5vEsyy
	 PE+S7YWXqgfvVBSljgEjoLQWfKVUUDPt9jAATgMIaEB8s9qg/Lwww4grtlWhX+IYn2vN6
	 qN2CpDsQlyoQ6OaYtH5z2s6TRbeO6VomBQXE9TXjJ/iOo+u/a1qorJnjoO4C4Wd9yew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797798785;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:Date:
	 From:To:Cc:Subject:Message-Id:In-Reply-To:References:X-Mailer:
	 Mime-Version:Content-Type:Content-Transfer-Encoding:X-Virus-Scanned:
	 X-Virus-Status;
	bh=MnfyQd8BVkylxI3QnNd/+goVFqZO6iEKYTjbDBgd7xU=;
	b=0dzHvNu4VTe0dhjGGPR5k88k0y9PISM72bzziGHxRRGazeIR0YLBsk67+mYl+5eBP9nb
	 IprFQLeC4Vx1mqEDvM+yt+GjKlL7Q4kydGtpSuQbwGBfcTcsVcUo0dv01TC4v/0Awq5xv
	 DOEWXwGG5si3ojIneWHzA9DZi/BIkNqmWciHZvky74s0snB8iGRoU3LSHX2xbpPA3HrRq
	 W90Ez0gh+qpN9zSl5PBxb0OjRYgTF2IdUbe8X86EEXlS+T5etKxe3Ug4knyqDd5jRYcTX
	 6J4RfTNupFruairrsuzCrvT5GKomWLDy6NcgmE1g2SYe5QMnvHgnGVuZ56/QBjgmH2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniroma2.it;
	spf=pass smtp.mailfrom=uniroma2.it;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=KImCZLWq;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=W4A6Baxc;
	arc=none smtp.remote-ip=160.80.4.32
Received: from smtp.uniroma2.it (smtp-2015.uniroma2.it [160.80.4.32])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BC324606A31A;
	Sun, 20 Dec 2026 20:33:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC324606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=KImCZLWq;
	dkim=pass (2048-bit key, unprotected) header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=W4A6Baxc
Received: from smtpauth-2019-1.uniroma2.it (smtpauth-2019-1.uniroma2.it [160.80.5.46])
	by smtp-2015.uniroma2.it (8.14.4/8.14.4/Debian-8) with ESMTP id 6BKKWNH6006355;
	Sun, 20 Dec 2026 21:32:28 +0100
Received: from lubuntu-18.04 (unknown [160.80.103.126])
	by smtpauth-2019-1.uniroma2.it (Postfix) with ESMTPSA id DB3AF1209E1;
	Sun, 20 Dec 2026 21:32:18 +0100 (CET)
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=uniroma2.it;
	s=ed201904; t=1797798739; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MnfyQd8BVkylxI3QnNd/+goVFqZO6iEKYTjbDBgd7xU=;
	b=KImCZLWqdiJuOmap3ZpsJvMIMSOu3siDoE7zYZdYL25e7Ao18euW4KkXGOkmUQg67BhkkR
	uuODDEpFdjHjU1Cg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniroma2.it; s=rsa201904;
	t=1797798739; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MnfyQd8BVkylxI3QnNd/+goVFqZO6iEKYTjbDBgd7xU=;
	b=W4A6Baxc4z89xLb9InELVJ91EKhhKo2vP16ipjZTXP5R0G0yFXnLRJCzOJpg+RjR+dTP+P
	Thf4qgRkYBpnMjemmooPVAf8pn8AvzT8ClxRz5rblsekTK0a1YCotigKbp0pTJGPnDowYS
	bcjjQNUYZt3VEUOYvCRIJDBI9HAJ20dKXt+uGyY3RfDV2qysQVSvdFhdEmdXH8/LjgAR5u
	LnhixmKjdNxvxm+8wg2HAaK1FuBUToTREojnnM8j0fabB7dFQHvm4uuHndqthksJ3kce72
	9nokETr/DRORQq0VQ1F17QtwazIbKnuBi5osANXKBHELE2VOI9h2Upcw/SD45A==
Date: Sun, 20 Dec 2026 21:32:18 +0100
From: Andrea Mayer <andrea.mayer@uniroma2.it>
To: Yunzhi Ke <1578597627@qq.com>
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
        stable@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
        Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo
 Abeni <pabeni@redhat.com>,
        Willem de Bruijn <willemb@google.com>,
        Simon
 Horman <horms@kernel.org>,
        Stefano Salsano <stefano.salsano@uniroma2.it>,
        Andrea Mayer <andrea.mayer@uniroma2.it>
Subject: Re: [PATCH net 1/2] ipv6: sr: enforce RFC 8754 Last Entry and
 Segments Left checks
Message-Id: <20261220213218.de5a6a03dc4d39e8e898ef1e@uniroma2.it>
In-Reply-To: <tencent_1343049835831372F0C71BC1D94F38043809@qq.com>
References: <20261214091154.1018-1-1578597627@qq.com>
 <tencent_1343049835831372F0C71BC1D94F38043809@qq.com>
X-Mailer: Sylpheed 3.5.1 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Virus-Scanned: clamav-milter 0.100.0 at smtp-2015
X-Virus-Status: Clean

On Mon, 14 Dec 2026 17:11:53 +0800
Yunzhi Ke <1578597627@qq.com> wrote:

> RFC 8754, section 4.3.1.1, S09-S11 requires an SRv6 segment endpoint to
> reject an SRH whose Last Entry exceeds (Hdr Ext Len / 2) - 1 or whose
> Segments Left is greater than Last Entry + 1.

Hi Yunzhi,
thanks for the patch.

>
> ipv6_srh_rcv() only verifies that Segments Left is smaller than
> Hdr Ext Len / 2.  An attacker in possession of a validly signed SRH can
> therefore set Segments Left outside the signed segment list; the kernel
> then uses 16 bytes from the SRH TLV area as the next segment address and
> forwards the packet to a destination that is not part of the
> HMAC-authorized segment list.  This bypasses the segment list
> authorization provided by the SRH HMAC TLV.

I could reproduce this on net. Without this patch, a signed SRH with
Segments Left set past the segment list is forwarded to the address I
inserted after the list. With it, the packet is dropped. Signed SRHs
built by the kernel, in encap and encap.red mode, are delivered as
before.

>
> Add the missing checks after the HMAC validation and before the segment
> address is used.

It would help to say in the commit message what changes for a user.
As far as I can see, when the SRH fails the new checks, the packet is
dropped, Ip6InHdrErrors is incremented and the source gets an ICMPv6
Parameter Problem pointing to Segments Left.

For the v2, please also add how the issue was found and how the fix
was tested, as you did in your reply to the bot. Please also say
whether reproducing it needed a modified kernel.

>
> The pre-existing Segments Left vs Hdr Ext Len / 2 check is kept; for a
> reduced SRH with Segments Left == Last Entry + 1 == Hdr Ext Len / 2 it is
> stricter than RFC 8754, but that is a separate pre-existing behavior.
>
> Fixes: 1ababeba4a21 ("ipv6: implement dataplane support for rthdr type 4 (Segment Routing Header)")
> Cc: stable@vger.kernel.org
> Assisted-by: LLM

checkpatch, as run by the netdev CI on this patch, reports this line:

	WARNING: Non-standard signature: Assisted-by:
	ERROR: Unrecognized email address: 'LLM'

> Signed-off-by: Yunzhi Ke <1578597627@qq.com>
> ---
>  net/ipv6/exthdrs.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
>
> diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
> index 843f78d2c..d286ba404 100644
> --- a/net/ipv6/exthdrs.c
> +++ b/net/ipv6/exthdrs.c
> @@ -375,6 +375,7 @@ static int ipv6_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
>  	struct ipv6_sr_hdr *hdr;
>  	struct in6_addr *addr;
>  	int accept_seg6;
> +	int max_last_entry;

Please keep the reverse xmas tree order: max_last_entry goes above
accept_seg6.

>  
>  	hdr = (struct ipv6_sr_hdr *)skb_transport_header(skb);
>  
> @@ -423,6 +424,17 @@ static int ipv6_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
>  		return 1;
>  	}
>  
> +	/* RFC 8754, section 4.3.1.1, S09-S11 */

With the lines of the pseudocode, the reader has to open the RFC to
see what is checked. A comment that says what is checked would be
clearer, for example:

	/* RFC 8754, section 4.3.1.1: the segment list must fit in the SRH
	 * and Segments Left must not exceed Last Entry + 1.
	 */

> +	max_last_entry = (hdr->hdrlen >> 1) - 1;
> +	if (hdr->first_segment > max_last_entry ||
> +	    hdr->segments_left > hdr->first_segment + 1) {
> +		__IP6_INC_STATS(net, idev, IPSTATS_MIB_INHDRERRORS);
> +		icmpv6_param_prob(skb, ICMPV6_HDR_FIELD,
> +				  (u8 *)&hdr->segments_left -
> +				  skb_network_header(skb));

The (u8 *) cast is not needed: segments_left is __u8.

> +		return -1;
> +	}
> +
>  	if (hdr->segments_left >= (hdr->hdrlen >> 1)) {
>  		__IP6_INC_STATS(net, idev, IPSTATS_MIB_INHDRERRORS);
>  		icmpv6_param_prob(skb, ICMPV6_HDR_FIELD,

The two blocks do the same thing when they fail, but they test
different conditions. Yours is the check in RFC 8754, section
4.3.1.1. The old one comes from 1ababeba4a21 ("ipv6: implement
dataplane support for rthdr type 4 (Segment Routing Header)"), which
predates RFC 8754. As your commit message says, the old check is
stricter than RFC 8754 in one case. Since one check comes from the RFC
and the other is not in RFC 8754, the choice of keeping them separate
looks reasonable to me.

There is no selftest that exercises the SRv6 HMAC. I think it would
be good to add one, also for the case fixed here.

For the v2, please run scripts/get_maintainer.pl on the patch and Cc
everyone it lists.

Thanks,
Andrea
