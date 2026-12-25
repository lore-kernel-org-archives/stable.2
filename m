Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798209169;
	b=NVPTxhceL9M7UMGs0aTYgY/aXrOtHB0rW2NQV9sfIKv0tgU8Lir/vCE0sU7pB+7yG9j+
	 I8Rerq3CwUWlSUrg+yf7uhRY8zRpcnASL+oHwZOTtA+1g09CfyEqowFhIfAtPwkTai2E0
	 JJyCPhyMgi2YpIeZMCTeXxYn4rgIQJuw0M2lzLPSrHRPf08LRTHJIilPNEH9tmki3buZA
	 btBP9dpCWK1AtKoLs6JKGieNMCinx+p+SSHSxKnXq//n7x7oyZP+c1WCG2Ih7DLextZFs
	 dsVEA3FrZeU6rfr6PKyH6gcUejLdWEKqBL7iV2YTaLopq2S6eBKNEDDVojBG1sgQySQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209169;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2zi2lxdqWsH+HBkgMpmtRWd+5gcFlne3ohlNB8jTWX0=;
	b=4hzIHankcUVqZnxuynJ0O7NmDM2/jpyQ77Yco7t0R5FamriKrJ34DDYtFNkg01QjQxQD
	 g+X+RvDxBvLUUsnLmLMFuAQdZSoC7zYlv84QXSWHy7fK4G2dmRfqFHvqbXprkL6jsq/Ro
	 dI6nC3mmfPmBMlJTzQrSL53GbH9bPll5WuO/O7kRsJuQwhd73xiHTX/L98FiVGoLx4Yk+
	 T/nlXZlQWS+O7P4FgxPKXSpPgN9V0RJuC6BLfpmVL4R83zMHF04JjZN7FoF2v+QL1r/jx
	 7EtcfBxGT8fjTX83DWr4sUKrWvhjttq7g/17qF8jCaKz/cIup6zKquSD+YO5YnvUKTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=pkyIj27T;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=SvebYRzH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.51
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD7F606A321;
	Fri, 25 Dec 2026 14:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AD7F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=pkyIj27T;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=SvebYRzH
ARC-Seal: i=1; a=rsa-sha256; t=1798209159; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=Qpw0zCitzFdIoMKOB5zZPsHQ9DupzJz3Z/t8XmXB5GjqMDQVthwkBcZGgdel+pq7m+
    QzhhUQZLicVSvP6aT1Y67m2dRAlRpkkLUA0IGXWcGTM8o5N0IE0Pl9qqc2ArSvQnD5DP
    hkyonVQ6OSTH7+fHIpjqDsDYewJO3C8TeydkY8Y0QnSwq0TZdo3sM/ivHPSVyQQpcKQA
    Ft7AP1IkYlvEc3LUjU87LXcDEFWO4sBSpa4gACowhTj83VyZxvxi+/oOQx3uzqQoor9J
    F2OBx2SHy6NeaHOBLolkhEbQr07tse/Svm2z2eXjzaujX8+LMP0hM72iJf3/2Q6qFcci
    aPBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1798209159;
    s=strato-dkim-0002; d=strato.com;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=2zi2lxdqWsH+HBkgMpmtRWd+5gcFlne3ohlNB8jTWX0=;
    b=UuscSezbNwFo5pvdDTFsuCiUsi9RPlektYoPXQ2rFPjnXZjxxMpWYiag+zZGXDvFJO
    y0s5ghzimjOFteNvB7QvhqTJ5lA88SluQ6neq6Rocinumbidf6i0QatZk68LH0OweAsw
    h6qHB2vi724J2+JIJVowXv/b9lTnftdZdsTXO/veQsPMh61gNgputDZ76SNfBlhZ8W0g
    lXyj+fUlsPCqeApZCgjjNFiaaKYl16m4lMZB+Lq75bhcV6QsaDTCyKLnM7/lKoPzozeP
    BOjLUbdL0Ko549+JVJ+mMqh9n1+Ct0yn8XXfkjViDA++dvP8p047YSMIRlX0hfTeTXzB
    wG1w==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1798209159;
    s=strato-dkim-0002; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=2zi2lxdqWsH+HBkgMpmtRWd+5gcFlne3ohlNB8jTWX0=;
    b=pkyIj27TIjkvsMKsbLjaJJ/dxICOfjpb6LveNV5VZTFl7Dd0uIJqsMBoXA3HHL7+eB
    5w37+QR0dn6CMqzjXsBJbxBlIS7d2/9BIYab7ibOo2ZF8WneWlnFhmYQZmE1N1/mrt1G
    1XK9une5uf7+18sG24NyqwG11clQSNLrEZZRbpBdVK6oaF+6aNGxS0yxl/1tf4ChJM0p
    U/OGZnnT6GVHNeVOKx8g/8s2PCelmfocMsHPWlv67YEs1Hlr1+Ns3dVdgAseHzU7jboV
    Mgn2tYi0wDVKXEWwAEoiKMQv9tQoVAdfPPYxyCWqW/SVRmOyh+nypH7WOP/LwUAa+6dr
    b3QA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1798209159;
    s=strato-dkim-0003; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=2zi2lxdqWsH+HBkgMpmtRWd+5gcFlne3ohlNB8jTWX0=;
    b=SvebYRzHOvqIK57au/JHbP7Rb68/17ZG6iWxE0DkZiGYRpkAtII9RqeaUOlLllWtE+
    p+m8swXCxMmYTS4xJJCQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [IPV6:2a00:6020:4a38:6810::989]
    by smtp.strato.de (RZmta 55.6.9 AUTH)
    with ESMTPSA id K2124d2BPEWcDN5
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Fri, 25 Dec 2026 15:32:38 +0100 (CET)
Message-ID: <6ba70ccd-af89-4726-979d-b8a31796de6a@hartkopp.net>
Date: Fri, 25 Dec 2026 15:32:38 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH can v2 1/2] can: vxcan: set can_iif and reset the hop
 counter only across namespaces
To: "Benjamin Aregger (HESS AG)" <benjamin.aregger@kognetwork.ch>,
 Marc Kleine-Budde <mkl@pengutronix.de>, Vincent Mailhol <mailhol@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>,
 Luca Niederhauser <luca.niederhauser@joluna.ch>,
 linux-kernel@vger.kernel.org, linux-can@vger.kernel.org,
 linux-kselftest@vger.kernel.org, stable@vger.kernel.org
References: <20261224205231.1118914-1-benjamin.aregger@kognetwork.ch>
 <20261224205231.1118914-2-benjamin.aregger@kognetwork.ch>
Content-Language: en-US
From: Oliver Hartkopp <socketcan@hartkopp.net>
In-Reply-To: <20261224205231.1118914-2-benjamin.aregger@kognetwork.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Benjamin,

On 24.12.26 21:52, Benjamin Aregger (HESS AG) wrote:
> A CAN frame carries the index of the interface it first appeared on
> (can_iif in the CAN skb extension) and the number of can-gw jobs that have
> routed it (can_gw_hops). vxcan_xmit() hands the frame to the peer, which
> usually lives in another network namespace. It starts the hop counter and
> the skb UID afresh on every crossing, and it leaves can_iif as it is.
> 
> can_can_gw_rcv() in the peer's namespace compares that index with the
> index of a job's destination device:
> 
> 	/* is sending the skb back to the incoming interface not allowed? */
> 	if (!(gwj->flags & CGW_FLAGS_CAN_IIF_TX_OK) &&
> 	    csx->can_iif == gwj->dst.dev->ifindex)
> 		return;
> 
> The two numbers belong to two namespaces, so the check goes wrong both
> ways:
> 
>   - If the index of the interface the frame was sent on equals the index
>     of the job's destination device, every frame is dropped. The job
>     stays at "0 handled 0 dropped 0 deleted" and no message says why.
>     With containers this is easy to hit: a new namespace hands out the
>     indexes 2, 3, 4, ... and the first interfaces of a host have such
>     indexes too.
> 
>   - A job from a bus back to the vxcan pair does not recognise the frames
>     that came from that pair. With echo enabled on the job towards the bus
>     (cangw -e) and can-gw loaded with max_hops of 2 or more, every sender
>     receives its own frames back. With the default of one hop the frame is
>     deleted by the hop limit instead.
> 
> Set can_iif to the peer's index when the frame enters another namespace.
> In that namespace the peer is the interface the frame first appeared on.
> That also holds for a frame that comes back into a namespace it has left:
> it enters as a new frame. Jobs that route a frame in a circle through two
> namespaces are not stopped by max_hops, as the hop counter starts afresh
> in each namespace. Until now the stale index stopped such a circle when a
> job was about to send the frame to the interface it was first sent on.
> With this patch it no longer does.
> 
> Leave can_iif alone when both ends are in one namespace. The index is
> valid there, and the check stops a frame that a socket sent on one end
> from being routed back to that end by a job from the other one.
> 
> Also reset the hop counter only when the frame enters another namespace.
> The reset gives the frame a clean start in each namespace. With both ends
> in one namespace it defeats max_hops instead: with one job from a bus to
> one end of the pair and one job from the other end back to the first end,
> a single frame circulates until an end of the pair goes down. The hops
> are now counted across such a pair, so the jobs on both sides of it share
> one hop limit, and a frame that is routed on both sides needs max_hops of
> at least 2. A private hop limit (cangw -l) of the second job no longer
> applies to such a frame, as can-gw only looks at it on the first hop of a
> frame. The skb UID still starts afresh on every crossing: it is not part
> of the loop protection.
> 
> Reproducer (root, iproute2 and can-utils):
> 
> 	modprobe can-gw
> 	ip netns add gw; ip netns add box
> 	ip -n gw link add dev bus0 type vcan
> 	ip -n gw link set bus0 up
> 	ip -n gw link add dev pair0 type vxcan peer name can0 netns box
> 	ip -n gw link set pair0 up
> 	ip -n box link set can0 up
> 	ip netns exec gw cangw -A -s pair0 -d bus0
> 	ip netns exec box cansend can0 123#00
> 	ip netns exec gw cangw -L

This commit message has become very long.
Better concentrate on documenting the problem and how it is fixed.
The reproducer can be omitted IMO as you can reference your new selftest.

Best regards,
Oliver

> 
> bus0 in "gw" and can0 in "box" both get index 2, and the job shows
> "0 handled 0 dropped 0 deleted". With one more interface created in "box"
> before the pair, the frame is forwarded.
> 
> The dropped frames were seen in real use, in a setup that bridges the CAN
> interfaces of a host into containers with vxcan pairs and cangw jobs: the
> frames of one container never reached the bus while those of the others
> did. The commands above reproduce it on an unmodified kernel. The
> returned frames and the loop in one namespace turned up while this was
> analysed and the fix tested. The fix was tested with these commands and
> with the net/can selftests, including the one added by the next patch,
> which covers all three.
> 
> Kernels up to 6.19 keep the index in the skb headroom
> (can_skb_prv(skb)->ifindex), which clones share, and the gateway hands
> one frame to several jobs. There the frame has to be copied with
> skb_copy() in place of skb_clone() before the index is set, and the hop
> counter is skb->csum_start.
> 
> The AI coding assistant Claude Code (models Claude Fable 5.2 and Claude
> Opus 5.6) was used to locate the cause and to write the first version of
> this fix and this description. The code of this version is the one Oliver
> Hartkopp proposed in the review, which also moves the reset of the hop
> counter.
> 
> Fixes: a8f820a380a2 ("can: add Virtual CAN Tunnel driver (vxcan)")
> Reported-by: Luca Niederhauser <luca.niederhauser@joluna.ch>
> Suggested-by: Oliver Hartkopp <socketcan@hartkopp.net>
> Link: https://lore.kernel.org/linux-can/c589afaf-7ace-4055-b2c8-2dac4bc6bae7@hartkopp.net/
> Cc: <stable@vger.kernel.org> # see patch description, needs adjustments for <= 6.19
> Signed-off-by: Benjamin Aregger (HESS AG) <benjamin.aregger@kognetwork.ch>
> ---
> 
> Notes:
>      Changes in v2:
>       - The code is Oliver Hartkopp's version from the review of v1: the hop
>         counter is reset only when the namespace changes, in the block that
>         sets can_iif, and the peer's namespace and index are read with
>         dev_net_rcu() and READ_ONCE(), which also answers the data race
>         Sashiko reported.
>       - No IFF_UP check for the race Sashiko describes: the peer is closed
>         and synchronize_net() has run before its namespace and index change,
>         and netif_rx() drops frames for a device that is not running.
>       - The description covers the hop counter in one namespace and the
>         frames that come back into a namespace. The test setup and the
>         tested versions moved here. New subject.
>      
>      v1: https://lore.kernel.org/linux-can/20261223182614.3041744-2-benjamin.aregger@kognetwork.ch/
>      
>      Tested in QEMU/KVM on x86-64 with vcan and vxcan, without CAN hardware:
>      on kernels built from the net tree, and with only vxcan.ko rebuilt on
>      the mainline builds from kernel.ubuntu.com of 7.4 and 7.3.11 (this
>      patch) and of 6.18.70, 6.12.123, 6.6.166 and 6.1.196 (the variant for
>      <= 6.19). The problem was first seen on a distribution kernel based on
>      6.12. The numbers are in the cover letter.
> 
>   drivers/net/can/vxcan.c | 12 +++++++++---
>   1 file changed, 9 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/net/can/vxcan.c b/drivers/net/can/vxcan.c
> index 51148a81d..8475e2830 100644
> --- a/drivers/net/can/vxcan.c
> +++ b/drivers/net/can/vxcan.c
> @@ -77,11 +77,17 @@ static netdev_tx_t vxcan_xmit(struct sk_buff *oskb, struct net_device *dev)
>   		goto out_unlock;
>   	}
>   
> -	/* reset CAN GW hop counter */
> -	csx->can_gw_hops = 0;
> -	/* start with new CAN skb UID in the other namespace */
> +	/* start with a new CAN skb UID for the peer */
>   	csx->can_skb_uid = 0;
>   
> +	/* reset the hop counter and update the incoming interface only
> +	 * when crossing network namespace boundaries
> +	 */
> +	if (!net_eq(dev_net_rcu(dev), dev_net_rcu(peer))) {
> +		csx->can_gw_hops = 0;
> +		csx->can_iif = READ_ONCE(peer->ifindex);
> +	}
> +
>   	skb->pkt_type   = PACKET_BROADCAST;
>   	skb->dev        = peer;
>   	skb->ip_summed  = CHECKSUM_UNNECESSARY;

