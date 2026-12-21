Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.80.4.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797821859;
	b=tcI+u0igna9UJW3LmVhuexjq23MsCvi3Cb0cI1lJg+1ryVY1f+nCgZJ5d/u8DPWvzlC6
	 sslWo6I0D0OdSpC7W5dIFF+fq8Wkasx7jpvSVJOdf255xJ3ap6DXvc+uWI2tJV8TiJwbO
	 bwwq0mCvfBVIc5HJ7bXBzM+poSCPZ8v3R5MS+2nyPpLCQWFITwQ94sNIUCYSW32H2YPnC
	 ZPlJ4QTwN08RvfskPn+plNcT0N3p+8MdHnGfbDzhMk5Zl8ul/kCkbLO+rD/EeAE5ffiaA
	 azGzRvqKqxF9yB20tG8glb2LzMguO+7bizG2uA44V1qs6eEUlVcbCuZRT2/HHTycW7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797821859;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:Date:
	 From:To:Cc:Subject:Message-Id:In-Reply-To:References:X-Mailer:
	 Mime-Version:Content-Type:Content-Transfer-Encoding:X-Virus-Scanned:
	 X-Virus-Status;
	bh=rhelOcmLxTZ2XoyLFzpySG7+y8hZ6Cct0+w1uatAk/0=;
	b=18ITvxN/L7+bgz88/08y44QabuVN8zD78KvisjYLJVy+tk0YunhR20r81qzajFjYbwfa
	 PRf2avYRaehWINpxTVawju/8S9zzConVrNAK8r8iXJj7BmvT6OjGdgCsAGLefVrkegalb
	 paIT+p07xQV7+sfi6msC/iX0xWcMJwnvwbuPZEcxK1aZHRaHdhTOliW6Ieimot3CAp4oY
	 gKiXl+sFpA2Kqhop4o7TbD0pdPxCYCYUl9P4ITorEP45twakaOVopY43PNvoRUT6dXP7H
	 bI/c9cm3sg3DCJPDdHd56KRMThMfklzTzq9CEjY1Tuoe4NfmriYfYaMOyYjiWg8MYPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniroma2.it;
	spf=pass smtp.mailfrom=uniroma2.it;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=nb0wv5rm;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=EXY7gPyE;
	arc=none smtp.remote-ip=160.80.4.32
Received: from smtp.uniroma2.it (smtp.uniroma2.it [160.80.4.32])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 658C4606A31A;
	Mon, 21 Dec 2026 02:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 658C4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=nb0wv5rm;
	dkim=pass (2048-bit key, unprotected) header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=EXY7gPyE
Received: from smtpauth-2019-1.uniroma2.it (smtpauth.uniroma2.it [160.80.5.46])
	by smtp-2015.uniroma2.it (8.14.4/8.14.4/Debian-8) with ESMTP id 6BL2uxDc010718;
	Mon, 21 Dec 2026 03:57:05 +0100
Received: from lubuntu-18.04 (unknown [160.80.103.126])
	by smtpauth-2019-1.uniroma2.it (Postfix) with ESMTPSA id 408921205A1;
	Mon, 21 Dec 2026 03:56:54 +0100 (CET)
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=uniroma2.it;
	s=ed201904; t=1797821814; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rhelOcmLxTZ2XoyLFzpySG7+y8hZ6Cct0+w1uatAk/0=;
	b=nb0wv5rms+VCIyDEGgR0dY3jKazItQMyPlwlfL6btuyIuBIaoZmsSQdalW25c7qHv0O5Bt
	MY8Lx9Mn9BjYFuCA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniroma2.it; s=rsa201904;
	t=1797821814; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rhelOcmLxTZ2XoyLFzpySG7+y8hZ6Cct0+w1uatAk/0=;
	b=EXY7gPyEYv23vc+p3c1xRxmE3hoUnTRQa28+a9l/RULDGqf0X2CM+ZK+OthCs7hZSbHUn/
	z2hSHwGyKVm2HpfwRQBiLcspjOXl9y+0mCEY7JURC7ioJAnD21pW5PHWaeI3ZJwVCsZgBJ
	v9FTCXOUAx9AUMio4/q/wEiz26xwOaxgbp/Buz2kHYRgiZYQkek/DhsnMrjRUV9rsW5sZa
	7d6KFSmd8SPcCcvYG1zKYhN58tNcw2dL6ZMXYjw8ZMOJJz+beRwEMcc4/mvcmodsH+9l2h
	y+VVXcTeav/iSwD3IAskvrliQhXOKtcoutTFEcIxXMFPNVwg+lHmQteY7YKzNQ==
Date: Mon, 21 Dec 2026 03:56:53 +0100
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
Subject: Re: [PATCH net 2/2] ipv6: sr: check destination address during SRv6
 HMAC verification
Message-Id: <20261221035653.c1a4f50297b167de355f0de6@uniroma2.it>
In-Reply-To: <tencent_DADFAA718BBD8FC3999352E0425323411505@qq.com>
References: <20261214091154.1018-1-1578597627@qq.com>
 <tencent_DADFAA718BBD8FC3999352E0425323411505@qq.com>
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

On Mon, 14 Dec 2026 17:11:54 +0800
Yunzhi Ke <1578597627@qq.com> wrote:

> RFC 8754, section 2.1.2.1 requires HMAC verification to start by checking
> that the current segment matches the IPv6 destination address: either the
> reduced-SRH D bit is set and Segments Left is greater than Last Entry, or
> Segments Left is at most Last Entry and the destination address equals
> Segment List[Segments Left].

Hi Yunzhi,

>
> seg6_hmac_validate_skb() only recomputes and compares the HMAC value.  The
> destination address is not part of the HMAC text, so a captured HMAC TLV
> can be replayed with a modified destination address, or at a different
> segment, and is accepted by both ipv6_srh_rcv() and the seg6local
> decapsulation paths.  This defeats the current-segment authorization
> provided by the HMAC TLV.

I could reproduce the replay with a modified destination address,
through ipv6_srh_rcv() and through End.DT6. With this patch, it is
dropped. With an SRH of three segments and an HMAC TLV, a captured
packet for the first segment can be sent to the second one, with
Segments Left set to its index. The first segment is skipped, and the
packet is still accepted with this patch, because Segments Left is not
in the HMAC text. Does "at a different segment" include this case?

>
> Linux also does not include the HMAC TLV D/RESERVED 16 bits in its HMAC
> text (seg6_hmac_compute() uses a legacy layout), unlike RFC 8754 2.1.2.1.
> The D bit is therefore not authenticated and must not be used to skip the
> destination address check.  For now, reject reduced-SRH HMAC packets
> (Segments Left greater than Last Entry) instead of trusting the D bit.
> This is a deliberate conservative behavior change for that deployment;
> non-reduced SRH HMAC traffic is unchanged.  A separate RFC-compliance patch
> can add the D/RESERVED bytes to the HMAC text and re-enable the D-bit path
> later.

You are right that the D bit is not authenticated. The HMAC text of
seg6_hmac_compute() follows draft-ietf-6man-segment-routing-header-05,
since 013e8167899d ("ipv6: sr: remove cleanup flag and fix HMAC
computation"). In that draft, the 16 bits after Length in the HMAC TLV
are RESERVED and are not in the HMAC text. The D bit came later, and is
in RFC 8754.

As you wrote, this is a behavior change. In encap.red mode, the kernel
builds reduced SRHs with an HMAC TLV. With iproute2, the D bit is 0.
Today these packets are accepted. With this patch they are dropped. I
measured this through ipv6_srh_rcv() and at End, End.X, End.T, End.B6,
End.B6.Encaps, End.BPF and End with PSP, and also with l2encap.red. The
D bit does not change this, because the new checks do not read it.
Through ipv6_srh_rcv() and at End, as with a wrong HMAC, these drops
send no ICMP, and Ip6InHdrErrors and Ip6InDiscards do not change.

With the NEXT-C-SID flavor (RFC 9800, section 4.1.1), when the argument
in the destination address is not zero, End shifts the argument into the
destination address and does not change Segments Left. The destination
address is then not Segment List[Segments Left]. This means that some
non-reduced SRH HMAC traffic is affected too. SRHs with an HMAC TLV
built in encap mode that go through such a shift are accepted today and
dropped with this patch. The same happens with a NEXT-C-SID container
that ends with End.DT4, End.DT6, End.DT46, End.DX4, End.DX6 or a local
address.

>
> Add the destination address check before the HMAC computation.
>
> Fixes: 9baee83406d6 ("ipv6: sr: add calls to verify and insert HMAC signatures")
> Cc: stable@vger.kernel.org
> Assisted-by: LLM
> Signed-off-by: Yunzhi Ke <1578597627@qq.com>

Same comments as for patch 1/2 on the Assisted-by line and on the commit
message.

> ---
>  net/ipv6/seg6_hmac.c | 14 ++++++++++++++
>  1 file changed, 14 insertions(+)
>
> diff --git a/net/ipv6/seg6_hmac.c b/net/ipv6/seg6_hmac.c
> index bd2704d4c..7d393ceb2 100644
> --- a/net/ipv6/seg6_hmac.c
> +++ b/net/ipv6/seg6_hmac.c
> @@ -207,6 +207,20 @@ bool seg6_hmac_validate_skb(struct sk_buff *skb, struct ipv6_sr_hdr *srh)
>  	if (!hinfo)
>  		return false;
>  
> +	/* RFC 8754, section 2.1.2.1: verify the current segment.
> +	 *
> +	 * The HMAC TLV D/RESERVED 16 bits are not part of the HMAC text in
> +	 * this implementation, so the D bit is not authenticated and cannot
> +	 * be used to skip this check.  Reject reduced-SRH packets until the
> +	 * HMAC text is fixed; a separate RFC-compliance patch adds the
> +	 * D/RESERVED bytes to seg6_hmac_compute().
> +	 */

seg6_hmac_compute() has left these 16 bits out of the HMAC text since it
was added in bf355b8d2c30 ("ipv6: sr: add core files for SR HMAC
support"). How would the separate patch planned here keep working with
the kernels that compute it that way?

> +	if (srh->segments_left > srh->first_segment)
> +		return false;

This is the check that drops the reduced SRHs described above. It also
runs before the checks of patch 1/2 in ipv6_srh_rcv(). An SRH with a
valid HMAC and Segments Left greater than Last Entry + 1 gets an ICMPv6
Parameter Problem with patch 1/2 alone, and no ICMP with both patches.

> +	if (!ipv6_addr_equal(&ipv6_hdr(skb)->daddr,
> +			     &srh->segments[srh->segments_left]))
> +		return false;

This is the check that drops the NEXT-C-SID cases described above.

> +
>  	if (seg6_hmac_compute(hinfo, srh, &ipv6_hdr(skb)->saddr, hmac_output))
>  		return false;
>  

With encap.red or NEXT-C-SID and HMAC, Linux nodes can exchange traffic
with an HMAC TLV today. With this patch, the traffic described above is
dropped. The patch changes only the receiving side, so upgrading the
sending nodes does not help. I tested this with the patch on all nodes,
and the traffic is still dropped.

I agree that the replay with a modified destination address is something
that needs to be addressed. But with this patch, some configurations
that work today stop working.
IMO, this patch needs more work before it is ready. We should look for a
way to address the replay while keeping as many of these configurations
working as possible, including between nodes with and without this
change. In any case, the effects on these configurations need to be well
understood, tested and documented, also in the commit message.

Thanks,
Andrea
