Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798418512;
	b=VvfLXmYYbTjuxeHuKPiU7typ5Kd3cCohQBsh7IgaQvVyjFMII6aEv4eDnWlG386oh8go
	 sysOqxH7iOwyuRAdJmacteEg4Ra85EAVTWFkxq0mFxviAA285Z+rUsZclKnWoHwRE61oh
	 8xN2nnTqXAO0hiRjyoFmbbsuH4IyPCWh/+KEbVq9YILw/V2pdqiHqlCD5LciN2U2G7R5G
	 nnzwGTc8Skazh/UNX1QVyxyd1xON4fJtU3MBQEFP63CV0LE5t6dkOhF97c9kIjDMhftjB
	 ECuMptGgZZE1HEjP55H9VxKB/domltL2rS9S4aMKmwrpHpqE65se3hNdvyUzYIPKFHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798418512;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=4UJ1uJvFVyWtVDUCyN6SoJ9Z5EI9Edg0BdSZyRm/3MY=;
	b=htMAVJypkeLNzBGhDJKLfAn9N/+qs3enmddm4NFSJe8wO73a276nYgwDASFN0R1ekLRL
	 dXTw+nl7Oeh0KDobZDUPEhIwb84ysb/6vQOYawAVg55z59DQUM2h0gswdrK7iEK3ljF1v
	 eaIi4h9CkM1Vyts84BNmVo8GTImxBLytH13jEYbrEMC1j+TcASAdOy60o1wHCgNbMWG4W
	 l9x2hdG1uzTUe/mGYZZBR/ecAz+4eS3xIRXymM+/Uqh8D+BA6ZyjS5682y7GC5C8NePLg
	 Y03Lcbm9TRLsnqQT+bHWWiCerlpghkzUAXmF41cdpy0iFGAc6UsemH5e/yQO9srOC0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ai/0jlez";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED13606A31F;
	Mon, 28 Dec 2026 00:41:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ai/0jlez
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEAB71F000D9;
	Mon, 28 Dec 2026 00:41:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798418512;
	bh=4UJ1uJvFVyWtVDUCyN6SoJ9Z5EI9Edg0BdSZyRm/3MY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ai/0jlez1+RhBi6BybmQcUG2dzYQ4RHp0HgIYmVEmmwH23lN6sgK72F801ZI3s7oh
	 KZ7jqlLVc/DtSMCc+RqE7ksiSSAitvBzGFfdr5Y0fKGvrCiavysgzgCeejoCcYTyQx
	 eYfsugzGa1P8w+YfNr3emp3kglBFA+qrh6SCtwmyNPUOioVDOFJmT1KfL8uc8pid2e
	 hdmAaHvdCySDo2vjtay5gc1+8tniPPAD3GjuC8J3WOy2Bsq0o3YPmnKDUURc8dLQVj
	 9Bo8nKO4HeRe9rsQxyzfKV6NzXpYumgMyobx1GZhN3S2IpuE2vZReZk3NLBBLmWTdu
	 sez9zy0oJVXtA==
Subject:
 Re: [PATCH net] net: gso: fall back to skb_segment for a misplaced csum_start
From: netdev-bot+sashiko@kernel.org
To: xmei5@asu.edu
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, nbd@nbd.name,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 co+827bbd373380a2af@bugs.sh, stable@vger.kernel.org
Date: Mon, 28 Dec 2026 00:41:51 +0000
Message-ID: <179841851127.179043.14660182369014960443@kernel.org>
In-Reply-To: <20261224002314.3266624-1-xmei5@asu.edu>
References: <20261224002314.3266624-1-xmei5@asu.edu>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 3 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete because the new test in
  skb_gso_fraglist_ok() (include/net/gso.h:72-74) validates only…
- [High] The new false return in skb_gso_fraglist_ok()
  (include/net/gso.h:72-74) treats every CHECKSUM_PARTIAL head whose…
- [High] The new test checks csum_start against the transport header on
  the head skb only, but skb_segment_list() can make the two diverge on…
- [Low] net: gso: inaccurate Fixes trailer citing 89add40066f9

--

net: gso: fall back to skb_segment for a misplaced csum_start

This commit adds a test to skb_gso_fraglist_ok() so that a CHECKSUM_PARTIAL
fraglist skb whose csum_start does not point at the transport header is no
longer passed to skb_segment_list(). Such skbs take the skb_segment()
fallback instead. The goal is to stop lco_csum() from reading out of bounds
on frag_list members that inherited a bad csum_start from the head.

> diff --git a/include/net/gso.h b/include/net/gso.h
> index 6cf6a6dee234c..df7f20e0af92d 100644
> --- a/include/net/gso.h
> +++ b/include/net/gso.h
> @@ -69,6 +69,10 @@ static inline bool skb_gso_fraglist_ok(const struct sk_buff *skb,
>  	    !can_checksum_protocol(features, proto))
>  		return false;
>  
> +	if (skb->ip_summed == CHECKSUM_PARTIAL &&
> +	    skb_checksum_start(skb) != skb_transport_header(skb))

[Severity: Low]
This isn't a bug in the code, but is the first Fixes: tag accurate?

    Fixes: 89add40066f9 ("net: drop bad gso csum_start and offset in
    virtio_net_hdr")

That commit added the csum_start versus transport header tests to
tcp_gso_segment() and __udp_gso_segment(), and the csum_offset
validation for GSO packets in virtio_net_hdr_to_skb(). It did not touch
tcp4_gso_segment(), tcp6_gso_segment() or skb_segment_list(), so it does
not appear to have introduced the fraglist problem described in the
commit message.

The unchecked fraglist paths look older than that:

  - For TCP, the early return into __tcp4_gso_segment_list() and
    __tcp6_gso_segment_list() came with bee88cd5bd83 ("net: add support
    for segmenting TCP fraglist GSO packets").

  - For UDP, CHECKSUM_PARTIAL has been preserved on fraglist GRO skbs
    since f0b8c3034556 ("udp: do not transition UDP GRO fraglist partial
    checksums to unnecessary"), on top of 9fd1ff5d2ac7 ("udp: Support
    UDP fraglist GRO/GSO."). b128ed5ab273, which is already cited, then
    exempted SKB_GSO_FRAGLIST from the __udp_gso_segment() test.

The sibling test in skb_gso_fraglist_ok() from ab5b219a7340 ("net: gso:
fall back to skb_segment when fraglist cannot satisfy checksum") cited
9fd1ff5d2ac7 and bee88cd5bd83.

Since this is also marked for stable, a tag pointing at the wrong commit
can mislead the tooling and people deciding which trees need the
backport.

Would it make sense to replace the 89add40066f9 tag with bee88cd5bd83
for the TCP side, and to add f0b8c3034556 next to b128ed5ab273 for the
UDP side? If 89add40066f9 was cited on purpose, could the commit message
explain how it contributes to the fraglist case?

[Severity: High]
Should this test in skb_gso_fraglist_ok() also validate csum_offset? It is
controlled by the source in the same way as csum_start, and
skb_segment_list() copies it from the head to every frag_list member through
__copy_skb_header().

For a packet with VIRTIO_NET_HDR_GSO_NONE and NEEDS_CSUM,
__virtio_net_hdr_to_skb() only relies on skb_partial_csum_set(), which bounds
the offset against that packet's own linear length:

net/core/skbuff.c:skb_partial_csum_set() {
    ...
	if (unlikely(csum_start >= U16_MAX || csum_end > skb_headlen(skb))) {
    ...
}

udp_gro_receive_segment() and tcp_gro_receive() then compare ip_summed and
csum_level when merging a shorter last packet, but not csum_offset.

Take a head of about 1450 linear bytes with csum_start equal to its transport
header and csum_offset around 1400. It passes the new test, and a much
shorter last member inherits the same csum_offset.

If that member goes out through a GRE device with checksums enabled that
segments before xmit, can this still read past the end of the member's skb
head?

gre_build_header()
  lco_csum()
	partial = ~csum_unfold(*(__force __sum16 *)(csum_start +
						    skb->csum_offset));

This looks like the same dereference as in the KASAN report, reached through
a different virtio_net_hdr field. The two bytes read are also folded into the
transmitted outer GRE checksum.

Could the gate also require csum_offset to match
offsetof(struct udphdr, check) or offsetof(struct tcphdr, check), depending
on gso_type? The UDP and TCP fallbacks already rewrite csum_offset.

[Severity: High]
Is checking only the head skb in skb_gso_fraglist_ok() enough here?
skb_segment_list() can make csum_start and transport_header diverge on each
member even when they are equal on the head:

net/core/skbuff.c:skb_segment_list() {
    ...
		len_diff = skb_network_header_len(nskb) - skb_network_header_len(skb);
		__copy_skb_header(nskb, skb);

		skb_headers_offset_update(nskb, skb_headroom(nskb) - skb_headroom(skb));
		nskb->transport_header += len_diff;
    ...
}

len_diff is applied to transport_header but not to csum_start.

If the head's IPv6 header chain grew after GRO, len_diff is negative. This
can happen with inline SRv6 insertion in __seg6_do_srh_inline() or IOAM6
insertion in ioam6_do_inline(). Both push the new header on the head only,
and neither sets SKB_GSO_DODGY or skb->encapsulation, so the head still
passes every test in this function.

Each member then ends up with:

    csum_start = transport_header + inserted header length

On a GRE device with checksums enabled that segments before xmit, would
lco_csum() then read the checksum field from the wrong place and run
csum_partial() up to the wrong csum_start?

For a short member that goes past the packet data, and with a large enough
inserted header it could go past the slab object. On other checksum offload
devices, the checksum would be computed from and stored at the wrong offset.
No malformed csum_start from the source is needed for this.

Could skb_segment_list() re-derive csum_start from the member's final
transport_header? Alternatively, could the gate reject skbs whose head and
frag_list network header lengths differ? The second option would also cover
the members not receiving the inserted extension header.

> +		return false;

[Severity: High]
Can this return false cause a regression for valid UDP tunnel traffic, where
csum_start points at an inner L4 header?

A virtio guest sending VXLAN or Geneve with inner checksum offload exports
the inner csum_start through virtio_net_hdr_from_skb(). On the host, a
packet without a tunnel GSO type keeps skb->encapsulation at 0, so this
guard in udp_gro_receive() does not stop it from being aggregated:

	if (skb->encapsulation)
		goto out;

With rx-gro-list enabled, no local tunnel socket and a non-zero outer UDP
checksum, equal-sized packets are merged into a fraglist skb. At GSO time
csum_start is not the outer transport header, so the new test sends the skb
to the fallback:

net/ipv4/udp_offload.c:__udp_gso_segment() {
    ...
		gso_skb->csum_start = skb_transport_header(gso_skb) - gso_skb->head;
		gso_skb->csum_offset = offsetof(struct udphdr, check);
		gso_skb->ip_summed = CHECKSUM_PARTIAL;
    ...
}

This replaces the pending inner checksum request without resolving it first.

Would each segment then be sent with only the pseudo-header seed in its inner
checksum field, under a valid outer UDP checksum, so that the receiver drops
the inner packet?

Before this patch, on an egress device that passes can_checksum_protocol(),
skb_segment_list() kept the inner csum_start and csum_offset on each member
and the checksum was completed later.

The commit message says:

> Returning false rather than -EINVAL keeps the packet: every fallback
> path re-derives csum_start before anything reads it

In this case, doesn't re-deriving csum_start discard the checksum the source
asked for?

Could the pending checksum be resolved per member before the fallback, for
example with skb_checksum_help(), or could such packets be kept out of
fraglist aggregation in GRO?

> +
>  	return true;
>  }
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224002314.3266624-1-xmei5%40asu.edu
