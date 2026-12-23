Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046973;
	b=Q/s5Zn1lqUbKaQggUu4djy9hzt2l/9AVEZrSSEJesNOHiXxB7i/p+llQxY4t2B/3//uY
	 w1AWemPxKHeS0Mw8zoC2ZqSHXZR4i9HgbPfE/DrbvgM6FXfPa2abQvbAo5XFesiiCGW+D
	 DY4WJ73oKlRo0ko04N7NGg20I5+ZWkXfY8LDzYmjhImNsy4z4olR/KBS+HPXYSnltjMpl
	 8xAaOBLpOvHWnBwCeUXGx3jzSgMtGtXpxnv7zvaSaMEs4G+Hoa6FpWxlPNtaik1rh9PIM
	 Wz5MPer4qQP0WZGOMLqTI/Ph+fmZMxIcMdfwLS/Qfwz+wUqCIUJIZZNPdwLnCuNSJbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046973;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=FU4mi2jXfD9pVCnq72MYVfFVJ+nc+LitbBbG8wR6oUs=;
	b=QKkerTcqaUoSVn4J+K6mr8FeS8zcj10EAinY2MIuSEZPG2pqF4rCARxUCCedGVqin6T6
	 PXTs2N8lt4HW5ei0EWBWfczah+70e3326kUtIG+/5gqSNSnjy4bActZLLW7JMCxsdW9nj
	 SaDozhUatrZMjxBN2EJKlTSsMyyoR9UL5OtVpP5VcIDwtOgPlnJC3hhJDFbVkZx2kI1hq
	 9eSwyJKZxUgDG+e+MhGwVHgOmeUQEG+tBIaZK6XiWPfP6C6zjtlDKBa6AK3r44iwIRIj3
	 z6jkuCq17CmUWK72YR3HIaEHDrYq7VN7HFsc1q21zpwPBRNWrJ2+EqZ30KMDhxgz5hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZxN9Ajty;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC40606A336;
	Wed, 23 Dec 2026 17:29:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZxN9Ajty
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDA7E1F000D9;
	Wed, 23 Dec 2026 17:29:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798046972;
	bh=FU4mi2jXfD9pVCnq72MYVfFVJ+nc+LitbBbG8wR6oUs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ZxN9AjtyKJsAtcrPTAiShkVSeaTkTnxbdDvWZXUfIKUX/j0FjUydvDaK5XLCxDpyD
	 z0KcNS0rEx02pDhc+gRjjRsTwyJxpd+QrJ58EMXzvn6Alcn+btIaW5zuEZXSJTBz/m
	 scYWq2TsykE5X8YPrQMV7IMdhs/1DsfYezaLRGkZu/2XMrhv9SLZksEWQTuSfLJD3S
	 wCPaICeLRF5LJJxSGF2SoQuqUVNxScEhF0/kiMF/tGNzZoqK3ubg0UMZW5mMvUedOE
	 Gom2Z3qYT3XPOqTWTZA9El8qKfmO5aUWIRtxEwfrn2+pzwE3ARYTDaSlgKqaAQFDM1
	 RUnm2kc9f2AOA==
Subject:
 Re: [PATCH v2] net: openvswitch: only export ND data for zero ICMPv6 code
From: netdev-bot+sashiko@kernel.org
To: l1za0.sec@gmail.com
Cc: aconole@redhat.com, echaudro@redhat.com, i.maximets@ovn.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, netdev@vger.kernel.org, dev@openvswitch.org,
 linux-kernel@vger.kernel.org, l1zao@zju.edu.cn, stable@vger.kernel.org
Date: Wed, 23 Dec 2026 17:29:31 +0000
Message-ID: <179804697151.179043.4562480948918664136@kernel.org>
In-Reply-To: <20261221112817.585657-1-l1za0.sec@gmail.com>
References: <20261221112817.585657-1-l1za0.sec@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 (1) · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch makes the serializer check the ICMPv6 code but
  leaves the validator checking the type only.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but the patch
  only stops the serializer from copying uninitialized ND bytes.
- [Low] This problem wasn't introduced by this patch, but
  match_validate() (net/openvswitch/flow_netlink.c:274-285) removes…

--

net: openvswitch: only export ND data for zero ICMPv6 code

This patch changes __ovs_nla_put_key() so it emits OVS_KEY_ATTR_ND only
when sw_flow_key_is_nd() is true. That matches the parser, which only
initializes the ND fields when the ICMPv6 code is zero. The goal is to
stop upcalls for NS/NA packets with a nonzero code from exposing
uninitialized ND key data.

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

[Severity: Medium]

With this change the serializer checks the ICMPv6 code. match_validate()
in the same file still uses the type-only test:

net/openvswitch/flow_netlink.c:match_validate() {
    ...
	if (match->key->tp.src ==
			htons(NDISC_NEIGHBOUR_SOLICITATION) ||
	    match->key->tp.src == htons(NDISC_NEIGHBOUR_ADVERTISEMENT)) {
		key_expected |= 1 << OVS_KEY_ATTR_ND;
    ...
	if ((key_attrs & key_expected) != key_expected) {
		/* Key attributes check failed. */
		OVS_NLERR(log, "Missing key (keys=%llx, expected=%llx)",
    ...
}

ovs_key_from_nlattrs() also still accepts and stores ND key and mask data
for any code.

Will the kernel now emit keys for type 135/136 with a nonzero code that
its own validator rejects with -EINVAL? Here are a few cases where this
shows up.

A flow installed without a UFID as icmpv6(type=135,code=1),nd(...) is
accepted, because ND is mandatory there. ovs_nla_put_identifier() then
serializes the unmasked key without ND. If that dumped key is passed back
to OVS_FLOW_CMD_GET, OVS_FLOW_CMD_DEL or OVS_FLOW_CMD_SET, the path is
ovs_nla_get_match()->match_validate(), and it fails with "Missing key".
Before this patch the round trip worked.

Take the same no-UFID flow with a wildcarded code mask.
OVS_FLOW_ATTR_KEY (the unmasked key, code 1) has no ND attribute.
ovs_nla_put_mask() passes the masked key (tp.dst masked to 0) as swkey,
so OVS_FLOW_ATTR_MASK does include ND. Does one reply then carry an ND
mask with no matching key attribute?

If the code mask is an exact nonzero value, the dump silently drops the
ND mask that the flow still matches on.

For NS/NA packets with code != 0, the upcall key built by
queue_userspace_packet() no longer carries ND. Sending that key back in
OVS_FLOW_CMD_NEW is now rejected with "Missing key".

The commit message doesn't mention these changes to dump and reply
behavior.

Could match_validate() use sw_flow_key_is_nd() as well? That would cover
key_expected ND, mask_allowed ND and the CT_ORIG_TUPLE_IPV6 exclusion.
The parser, conntrack, ovs_flow_key_extract_userspace(), the serializer
and the validator would then all agree.

[Severity: Medium]

This is a pre-existing issue, but this patch only stops the serializer
from copying the uninitialized ND bytes. The bytes are still
uninitialized in the key built from the packet.

ovs_vport_receive() declares the key on the stack and never zeroes it:

net/openvswitch/vport.c:ovs_vport_receive() {
	struct sw_flow_key key;
    ...
}

Since 7c988176b6c1, parse_icmpv6() clears the ND region only for code
zero NS/NA:

net/openvswitch/flow.c:parse_icmpv6() {
    ...
	if (icmp->icmp6_code == 0 &&
	    (icmp->icmp6_type == NDISC_NEIGHBOUR_SOLICITATION ||
	     icmp->icmp6_type == NDISC_NEIGHBOUR_ADVERTISEMENT)) {
    ...
		memset(&key->ipv6.nd, 0, sizeof(key->ipv6.nd));
    ...
}

When there is no conntrack entry, __ovs_ct_update_key() only sets
key->ct_orig_proto = 0. The aliased ipv6.ct_orig/nd union is left
untouched.

For an NS/NA packet with a nonzero code, masked_flow_lookup() runs this
for every mask whose range covers ipv6.nd:

	ovs_flow_mask_key(&masked_key, unmasked, false, mask);
	hash = flow_hash(&masked_key, &mask->range);
	head = find_bucket(ti, hash);

Does this hash and compare stale stack data? KMSAN would report it as an
uninit-value use, and a remote packet can trigger it.

match_validate() also allows an ND mask when only the type is exact:

	if (match->mask && (match->mask->key.tp.src == htons(0xff)))
		mask_allowed |= 1 << OVS_KEY_ATTR_ND;

Could a flow that matches ND fields with the code wildcarded then match
or miss type 135/136 code != 0 packets depending on leftover stack
contents?

[Severity: Low]

This isn't a bug introduced by this patch. The same type-only test in
match_validate() also removes CT_ORIG_TUPLE_IPV6 from mask_allowed for
NS/NA with any code:

	/* Original direction conntrack tuple
	 * uses the same space as the ND fields
	 * in the key, so both are not allowed
	 * at the same time.
	 */
	mask_allowed &= ~(1ULL << OVS_KEY_ATTR_CT_ORIG_TUPLE_IPV6);

Everywhere else, the overlap rule uses sw_flow_key_is_nd().
__ovs_ct_update_key() fills key->ipv6.ct_orig for NS/NA with
code != 0. ovs_flow_key_extract_userspace() accepts
OVS_KEY_ATTR_CT_ORIG_TUPLE_IPV6 for those keys:

	if (attrs & (1 << OVS_KEY_ATTR_CT_ORIG_TUPLE_IPV6) &&
	    (key->eth.type != htons(ETH_P_IPV6) ||
	     sw_flow_key_is_nd(key)))
		return -EINVAL;

So the kernel builds keys containing CT_ORIG_TUPLE_IPV6 for type 135/136
code != 0 packets, and with this patch it serializes them in upcalls.
Can a flow matching that tuple ever be installed? The mask is rejected
with "Unexpected mask", and the key separately requires ND.

The match_validate() change suggested above would fix this too.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221112817.585657-1-l1za0.sec%40gmail.com
