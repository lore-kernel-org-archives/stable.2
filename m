Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004350;
	b=Y/lYXA8aivFAVHk0ni4nHgNCcGbhK9osIyDhjanChzi8Q648vUSMQ8wJFzmVGOrF99sH
	 m/pr1gPXpJHkx5K7V5dWCzkjJ7yGUE3b6XEha4sbnDuMZm8GznlSiSya/6jlRJMAtwVgE
	 4GASnzXLqFMX9227KZnBsLA22XG0W9zLEqVDAPbeVsKGvHl1SjBaeap1UTOzdZ6rKHvY4
	 jqh5N7DIb1hJcujpy80f8RgC8Q2h2Jr1VV7Y3oK/rnCTG7DeAbS5rCuXz3goPwjxcD1qH
	 xyJRjh6MlELaSYqjTUoEwyNgDcNuntMtugkeNJ9HQzYpxsK10gkY0npsteK0x3qG3zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004350;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=wPlmvo7ZjFNpEE+IoffTvgmOgjQf3BdxgUYZ16prDxk=;
	b=dEj6SUldYC1WTs3W1fFImPc04N1PedVeGG0o1cn+/UEQB9dPg7xIfLQ9g/8Ql07aBxhf
	 90hXAQ6PaovYZ0VuUdM/JlKE4EyZFaUhu0mSFr5EFW6sEMW74cxPX20K0wC/dW5ZxiR/6
	 jlhfNjtcWAAi8hOqUV3zla/Kh2ZR1qtnBz9adeVMlWVAvHNvpmM/Rjn343idopP0fLuvE
	 gxX7KVJK+wHQ+6vV9cXQpIyy38xAdQzBQnyquRAkmCIms60OnEY9/eUQzDJf6fFrdKcMI
	 MvkXwWj+VDXYVVkQRMBsd1BCa8NzubagfpHC4NsOwzQYKa1DNlAivr4jYyXdbAM7HlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FkqosBmV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48379606A31A;
	Wed, 23 Dec 2026 05:39:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FkqosBmV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F048F1F000D9;
	Wed, 23 Dec 2026 05:39:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798004349;
	bh=wPlmvo7ZjFNpEE+IoffTvgmOgjQf3BdxgUYZ16prDxk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FkqosBmV3jIePa2sAkliXtQc40Z7JWu68I6cuvtZodpAQ515GNDCcJYKbQlj47PSA
	 No+chGqw6oieq8mtkHU9HgCzBz76lPlTuw/BevtKG6P5OGuUe5JG4JIgvQVQD3qvvq
	 KweOSvLceywpA45aijWfoy0qCyUw+FKnbDAzYLvqINgqyS8rACYzfagni1wDA8cd0k
	 rtOk0U7ytgNr2nrS6Krf75MDY4CPL/H35cJDe9fNSd9+oQQUhiM5NECrkwPV1qyl9+
	 KrLVZ9J4nX6+iUjExSOZ4qYkQhSyXqo6L1ZKTvSnpeXGK3kdghF0nw7LbUSmu7Bari
	 8lCbt/VBfkAMg==
Subject:
 Re: [PATCH] net: openvswitch: only export ND data for zero ICMPv6 code
From: netdev-bot+sashiko@kernel.org
To: l1za0.sec@gmail.com
Cc: aconole@redhat.com, echaudro@redhat.com, i.maximets@ovn.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, netdev@vger.kernel.org, dev@openvswitch.org,
 linux-kernel@vger.kernel.org, l1zao@zju.edu.cn, stable@vger.kernel.org
Date: Wed, 23 Dec 2026 05:39:08 +0000
Message-ID: <179800434846.179043.17444945063016484934@kernel.org>
In-Reply-To: <20261219043310.3857143-1-l1za0.sec@gmail.com>
References: <20261219043310.3857143-1-l1za0.sec@gmail.com>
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

Critical: 0 · High: 1 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] After this patch, the kernel's netlink key writer and its key
  validator disagree about when an ICMPv6 key carries OVS_KEY_ATTR_ND.
- [Medium] The patch stops exporting ipv6.nd for ICMPv6 NS/NA with a
  nonzero code.

--

net: openvswitch: only export ND data for zero ICMPv6 code

This patch changes __ovs_nla_put_key() so that it emits OVS_KEY_ATTR_ND
only when sw_flow_key_is_nd() is true. That is the same check
parse_icmpv6() uses before it initializes the ND fields. The aim is to
stop upcalls for ICMPv6 NS/NA messages with a nonzero code from exposing
uninitialized key data.

> diff --git a/net/openvswitch/flow_netlink.c b/net/openvswitch/flow_netlink.c
> index de0053f701b3a..783dbe4c97a0d 100644
> --- a/net/openvswitch/flow_netlink.c
> +++ b/net/openvswitch/flow_netlink.c
> @@ -2207,8 +2207,7 @@ static int __ovs_nla_put_key(const struct sw_flow_key *swkey,
>  			icmpv6_key->icmpv6_type = ntohs(output->tp.src);
>  			icmpv6_key->icmpv6_code = ntohs(output->tp.dst);
>  
> -			if (swkey->tp.src == htons(NDISC_NEIGHBOUR_SOLICITATION) ||
> -			    swkey->tp.src == htons(NDISC_NEIGHBOUR_ADVERTISEMENT)) {
> +			if (sw_flow_key_is_nd(swkey)) {

[Severity: High]

After this change, do the key writer and match_validate() disagree about
when an ICMPv6 key carries OVS_KEY_ATTR_ND?

match_validate() in net/openvswitch/flow_netlink.c is unchanged and
still checks only the type:

match_validate() {
    ...
	if (match->key->tp.src ==
			htons(NDISC_NEIGHBOUR_SOLICITATION) ||
	    match->key->tp.src == htons(NDISC_NEIGHBOUR_ADVERTISEMENT)) {
		key_expected |= 1 << OVS_KEY_ATTR_ND;
		...
		mask_allowed &= ~(1ULL << OVS_KEY_ATTR_CT_ORIG_TUPLE_IPV6);
		if (match->mask && (match->mask->key.tp.src == htons(0xff)))
			mask_allowed |= 1 << OVS_KEY_ATTR_ND;
	}
    ...
	if ((key_attrs & key_expected) != key_expected) {
		/* Key attributes check failed. */
		OVS_NLERR(log, "Missing key (keys=%llx, expected=%llx)",
		...
		return false;
	}
}

For an NS/NA with a nonzero code, the upcall key is built by
queue_userspace_packet()->ovs_nla_put_key()->__ovs_nla_put_key(). That
key no longer contains ND.

Suppose userspace sends that key back in OVS_FLOW_CMD_NEW, SET, GET or
DEL. Wouldn't ovs_nla_get_match()->match_validate() then fail with
"Missing key" and return -EINVAL?

If userspace reuses the upcall key as-is when installing the flow, it
could no longer install datapath flows for these packets. They would
stay on the upcall path.

Flow dumps look affected as well. Take a flow that userspace installed
with an ND key, as match_validate() requires, and an exact nonzero code:

  - ovs_nla_put_identifier() (unmasked_key, when there is no UFID) and
    ovs_nla_put_masked_key() now dump it without ND.
  - ovs_nla_put_mask() drops the ND mask, but ovs_key_from_nlattrs()
    stored that mask and lookups still use it.

Would the dump then hide match fields that are still applied? Would a
later get or delete using the dumped key fail with -EINVAL?

Before this patch, the writer and the validator used the same type-only
check, so this round trip worked.

The same block in match_validate() also clears
OVS_KEY_ATTR_CT_ORIG_TUPLE_IPV6 from mask_allowed based on type alone.
__ovs_ct_update_key() in net/openvswitch/conntrack.c already uses
sw_flow_key_is_nd() and fills ct_orig for these packets:

	} else if (key->eth.type == htons(ETH_P_IPV6) &&
		   !sw_flow_key_is_nd(key) &&
		   nf_ct_l3num(ct) == NFPROTO_IPV6) {
		key->ipv6.ct_orig.src = orig->src.u3.in6;
		key->ipv6.ct_orig.dst = orig->dst.u3.in6;

Should match_validate() switch to the same check (code == 0, with the
code fully masked) in this patch, so that every user of this key layout
agrees?

[Severity: Medium]

Can the uninitialized ipv6.nd data still be reached through flow
install and lookup?

parse_icmpv6() in net/openvswitch/flow.c clears and fills ipv6.nd only
when the code is zero:

	if (icmp->icmp6_code == 0 &&
	    (icmp->icmp6_type == NDISC_NEIGHBOUR_SOLICITATION ||
	     icmp->icmp6_type == NDISC_NEIGHBOUR_ADVERTISEMENT)) {
		...
		memset(&key->ipv6.nd, 0, sizeof(key->ipv6.nd));

match_validate() requires the ND key and allows an ND mask for any type
135/136. It does not check the code value or the code mask.
ovs_key_from_nlattrs() then copies the ND key and mask into the match
unconditionally.

When OVS_FLOW_CMD_NEW has no mask attribute, the mask is built from the
key attributes set to 0xff. So an exact-match flow for NS/NA with a
nonzero code is also an exact match on ND. With an explicit mask, the
code can be wildcarded while ND stays masked.

For a received NS/NA with code != 0, the key is the non-zeroed stack
variable in ovs_vport_receive(). With no conntrack entry,
__ovs_ct_update_key() only does:

	key->ct_orig_proto = 0;

That leaves the ipv6.nd/ct_orig union holding stale stack data:

ovs_vport_receive()
  ovs_flow_key_extract()
    ...
      parse_icmpv6()      <- memset skipped for code != 0
  ovs_dp_process_packet()
    ...
      masked flow lookup  <- applies the ND mask to ipv6.nd

Wouldn't the matching flow, its stats, and whether an upcall happens
then depend on uninitialized stack bytes? Would KMSAN also report an
uninit-value use here?

7c988176b6c1 was built on the rule that ND fields should not be accessed
in non-ND packets. Does that rule hold only once match_validate() also
uses the sw_flow_key_is_nd() check, allowing or requiring ND only for
code == 0 with the code fully masked? This is the same match_validate()
change raised in the comment above.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219043310.3857143-1-l1za0.sec%40gmail.com
