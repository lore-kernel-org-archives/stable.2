Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798723478;
	b=GQZc+Mfgd5vL7jJu/C9SD19ZcgnId9W5BCdVL30k8ShW5sZWZspzhPBEa6o/+s7htOhQ
	 72rhus+9IZc8fzENAXLOy+9WtRQQgw46NOGmZOrm0H/3MBLZ5XE9PXUm6EEutYdq8rFUk
	 Tti9NmdLByPWJoYdu0HPvcbsS1/qDHsIC2nXS2dQOzvhwuEH2c87oPm0TzDPDnw3koPl/
	 VqZJZTcN7IDo4WrinlzWHZ6XPBelRB704YBdVb79yfchRvcacRr1tR2FvQdqwp5kUGC+c
	 cZ4r4XhWVPD/xZZppis+gM/orW+/nu2CVDgCtVPK6NVyo88wLZYR/axY6bh2OL5/BMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798723478;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HxRXPeKOidUcZgIqcOEI6ELsPLcIDtfE84CohXx/3bo=;
	b=wPIS1/rq+xOGVoiWJ+SiJuKGXceTMze+1IAkgKryIpOeFSkGjxZFz4HaJkh+T07QG3d8
	 vyS+Y938XojJBrfTskFnH1HgH3EFu1YLS3OFghrXriOmD8Ddv8DoVMOY/+Wl5d3xSZJz4
	 4mJlji8BzhsCkQ1IhUhd5oam+yr5ymijI0nsJmpUppyABgAMSnrPORIXqXJowxpRJy13f
	 fOBntnomK8gkbn4SrT38ehGAZoYxbs+l/jhB6pQd2AtEniraSsnOdR1sAkOcmq+WkfBnU
	 ugz5AUxanTzQ2dQcPwcuusWN2XHFfgNCCV2B8T+TyYlssGe+ohMj2h80HBxx5+sxb7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WOXtfNGz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF567606A31F;
	Thu, 31 Dec 2026 13:24:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WOXtfNGz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93AF61F000DA;
	Thu, 31 Dec 2026 13:24:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798723478;
	bh=HxRXPeKOidUcZgIqcOEI6ELsPLcIDtfE84CohXx/3bo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WOXtfNGz+zr3pJK+vgzTi7avFQtbwwSSh6rBrNenuRwOk5HO5vsfWJh3kUesd0fvK
	 Uf+JJEql9RD4MNZEA7Wj+oAe9LlkL1njZApfpv771pjGn3rnd3Xv5rxTLkpHCmgjeX
	 i4bUQxDRsTHztIOtsFO/wr/JnBi/lvUzOi2P/zQixpVlRTJYSRuDlg2ygZg90XjEaa
	 fozEepsp1xcvK2OY7VuyMdZA9d0bGqmcMZ5BPm6QhP/kaMvyg5FK4OPF37H3a1AsJ/
	 GQwzyybZbmgANZr8uhxP540rBvPmYxi4OpgK1RmRLsUjh+C0/qinEDhBVssAdoGUz1
	 M1atjpMfaA1mQ==
Subject:
 Re: [PATCH v3] net: openvswitch: only use ND keys for zero ICMPv6 code
From: netdev-bot+sashiko@kernel.org
To: l1za0.sec@gmail.com
Cc: aconole@redhat.com, echaudro@redhat.com, i.maximets@ovn.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, netdev@vger.kernel.org, dev@openvswitch.org,
 linux-kernel@vger.kernel.org, l1zao@zju.edu.cn, stable@vger.kernel.org
Date: Thu, 31 Dec 2026 13:24:37 +0000
Message-ID: <179872347710.2435140.2002781925321792607@kernel.org>
In-Reply-To: <20261230125144.4078193-1-l1za0.sec@gmail.com>
References: <20261230125144.4078193-1-l1za0.sec@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 3 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] match_validate() (net/openvswitch/flow_netlink.c:274) decides
  whether the ND fields and CT_ORIG_TUPLE_IPV6 conflict by calling…
- [Medium] For ICMPv6 type 135/136 with a nonzero code, match_validate()
  (net/openvswitch/flow_netlink.c:274-305) no longer expects…
- [Medium] A nonzero-code NS/NA flow with a CT_ORIG_TUPLE_IPV6 mask that
  covers the addresses but leaves ipv6_proto wildcarded loses the tuple…
- [Medium] The patch reverses what OVS_FLOW_CMD_NEW accepts for NS/NA
  keys with a nonzero ICMPv6 code, and the commit message does not…
- [Low] ovs_vport_receive() (net/openvswitch/vport.c:425) now zero-
  initializes the whole struct sw_flow_key for every packet received on…
- [Low] The commit message says __ovs_nla_put_key() copies ipv6.nd fields
  that were never initialized, but it never states the consequence:…

--

net: openvswitch: only use ND keys for zero ICMPv6 code

This commit makes match_validate() and __ovs_nla_put_key() use
sw_flow_key_is_nd(), so that the ND fields are only used for ICMPv6 NS/NA
messages with code zero. An ND mask is now accepted only when both the type
and the code are matched exactly. The packet key in ovs_vport_receive() is
also zero-initialized.

> Consequently, __ovs_nla_put_key() copies ipv6.nd for a nonzero-code NS/NA
> message even though those fields were never initialized.

[Severity: Low]
This isn't a bug in the code, but could the commit message state the
consequence here, which is that kernel stack memory is disclosed to
userspace?

Before this patch, ovs_vport_receive() in net/openvswitch/vport.c left its
on-stack key uninitialized, and parse_icmpv6() in net/openvswitch/flow.c
cleared ipv6.nd only for code zero:

	if (icmp->icmp6_code == 0 &&

For a received type 135/136 packet with a nonzero code, the upcall path
queue_userspace_packet()->ovs_nla_put_key() then copied 28 bytes of that
stack key into OVS_KEY_ATTR_ND. The exceptions were when a conntrack entry
had filled the union, or when the kernel was built with automatic stack
initialization.

The subject and body mostly describe a key and mask consistency fix, so
stable and distribution maintainers may not recognize this as an information
leak fix.

> Use sw_flow_key_is_nd() in both the serializer and match_validate().
> Only allow an ND mask when both the type and code are matched exactly.

[Severity: Medium]
Should the changelog say that this changes which OVS_FLOW_CMD_NEW requests
are accepted from userspace?

Before the patch, match_validate() in net/openvswitch/flow_netlink.c required
OVS_KEY_ATTR_ND for a type 135/136 key with any code. After the patch:

  - A type 135/code 1 key that includes ND and has no mask fails with
    -EINVAL ("Unexpected mask"). ovs_nla_get_match() still builds the exact
    mask from all key attributes, including ND.

  - The form that is now required, without ND, fails on older kernels with
    "Missing key".

  - A code 0 key with a nonzero ND mask and a wildcarded code was accepted
    before and is now rejected.

The rejection is only mentioned in the notes below the --- line. Since this
is tagged for stable, can the changelog describe the change and say whether
existing userspace is affected?

> diff --git a/net/openvswitch/flow_netlink.c b/net/openvswitch/flow_netlink.c
> index de0053f701b3a..d68d57b886cf7 100644
> --- a/net/openvswitch/flow_netlink.c
> +++ b/net/openvswitch/flow_netlink.c
> @@ -271,9 +271,7 @@ static bool match_validate(const struct sw_flow_match *match,
>  				if (match->mask && (match->mask->key.ip.proto == 0xff))
>  					mask_allowed |= 1 << OVS_KEY_ATTR_ICMPV6;
>  
> -				if (match->key->tp.src ==
> -						htons(NDISC_NEIGHBOUR_SOLICITATION) ||
> -				    match->key->tp.src == htons(NDISC_NEIGHBOUR_ADVERTISEMENT)) {
> +				if (sw_flow_key_is_nd(match->key)) {
>  					key_expected |= 1 << OVS_KEY_ATTR_ND;

[Severity: Medium]
What happens in match_validate() when a type 135/136 key with a nonzero code
still carries OVS_KEY_ATTR_ND?

ND is no longer expected for such a key, but the key check only looks for
missing attributes:

	if ((key_attrs & key_expected) != key_expected) {

The stray attribute is rejected only if ND also ends up in mask_attrs. With
an explicit mask that omits ND, or has it all-zero, the request appears to be
accepted.

If the request also has a CT_ORIG_TUPLE_IPV6 key and mask, which this patch
newly allows for these messages, can the flow end up matching the wrong
conntrack addresses? In ovs_key_from_nlattrs(), metadata_from_nlattrs()
stores ipv6.ct_orig first, and the ND block then writes over the same union:

	if (attrs & (1 << OVS_KEY_ATTR_ND)) {
		...
		SW_FLOW_KEY_MEMCPY(match, ipv6.nd.target,

For a flow without a UFID, the stored unmasked key also keeps the ND bytes,
while __ovs_nla_put_key() no longer reports them. If the key also includes
CT_MARK or CT_LABELS, the range compared by ovs_flow_cmp_unmasked_key()
covers the union.

Could a GET, SET or DEL using the key reported by the kernel then fail with
-ENOENT?

Would it make sense to reject OVS_KEY_ATTR_ND in key_attrs when an NS/NA key
is not an ND key?

>  					/* Original direction conntrack tuple
>  					 * uses the same space as the ND fields
> @@ -281,7 +279,9 @@ static bool match_validate(const struct sw_flow_match *match,
>  					 * at the same time.
>  					 */
>  					mask_allowed &= ~(1ULL << OVS_KEY_ATTR_CT_ORIG_TUPLE_IPV6);

[Severity: High]
Can this exclusion be bypassed when the key has a nonzero code but the mask
wildcards the code?

sw_flow_key_is_nd() is called on the unmasked key only. Consider this
request:

  key:  ICMPv6 type 135, code 1, CT_ORIG_TUPLE_IPV6
  mask: type 0xff, code 0, CT_ORIG_TUPLE_IPV6 nonzero

The old type-only check rejected this with "Unexpected mask". With the patch,
the branch is skipped and the flow is accepted. ovs_flow_cmd_new() in
net/openvswitch/datapath.c then masks the key:

	ovs_flow_mask_key(&new_flow->key, key, true, &mask);

This turns tp.dst into 0, so the stored flow->key now satisfies
sw_flow_key_is_nd().

On dump, ovs_nla_put_masked_key() and ovs_nla_put_mask() pass &flow->key as
swkey. Doesn't __ovs_nla_put_key() then emit the ct_orig bytes as
OVS_KEY_ATTR_ND, giving a dump that match_validate() rejects if it is
installed again?

In the datapath, this flow also covers code 0 NS/NA packets. If ct_orig_proto
is not constrained by the mask, does masked_flow_lookup() in
net/openvswitch/flow_table.c compare their ND target/sll/tll bytes as if they
were conntrack tuple addresses?

The commit message says the change "keeps ND key and mask handling consistent
with key extraction and conntrack", which doesn't seem to hold for a
wildcarded code.

Could the CT_ORIG_TUPLE_IPV6 mask be allowed for an exactly matched NS/NA
type only when the code is also matched exactly and is nonzero?

> -					if (match->mask && (match->mask->key.tp.src == htons(0xff)))
> +					if (match->mask &&
> +					    match->mask->key.tp.src == htons(0xff) &&
> +					    match->mask->key.tp.dst == htons(0xff))
>  						mask_allowed |= 1 << OVS_KEY_ATTR_ND;
>  				}

[Severity: Medium]
Does the CT_ORIG_TUPLE_IPV6 mask survive a dump for nonzero-code NS/NA flows
if the tuple mask covers the addresses but leaves ipv6_proto wildcarded?

match_validate() now accepts such a mask, even with the ICMPv6 type and code
both matched exactly. ovs_flow_mask_key() then clears flow->key.ct_orig_proto,
and ovs_nla_put_mask() passes that masked key as swkey. In
net/openvswitch/conntrack.c, ovs_ct_put_key() skips the whole tuple in that
case:

	if (swkey->ct_orig_proto) {

The nonzero address mask would then be silently left out of the dump. An
omitted mask attribute means wildcarded in the uapi, so would replaying the
dump install a broader flow than the original?

The check in ovs_ct_put_key() predates this patch and affects other IPv6
protocols in the same way. However, this mask was previously rejected for all
NS/NA types, and the commit message says the change "restores round-tripping
of keys and masks for NS/NA messages with a nonzero code".

>  			}

[ ... ]

> diff --git a/net/openvswitch/vport.c b/net/openvswitch/vport.c
> index 083f7a8d9d4e4..a109445334293 100644
> --- a/net/openvswitch/vport.c
> +++ b/net/openvswitch/vport.c
> @@ -422,7 +422,7 @@ u32 ovs_vport_find_upcall_portid(const struct vport *vport,
>  int ovs_vport_receive(struct vport *vport, struct sk_buff *skb,
>  		      const struct ip_tunnel_info *tun_info)
>  {
> -	struct sw_flow_key key;
> +	struct sw_flow_key key = {};

[Severity: Low]
This isn't a functional bug, but ovs_vport_receive() now clears the whole
struct sw_flow_key, including tun_opts, for every packet received on every
vport.

Commit 0714812134d7 ("openvswitch: Eliminate memset() from flow_extract.")
deliberately removed this kind of full-key clearing from the receive path. It
reported the ovs_flow_extract() profile dropping from 0.64% to 0.56% on a 10G
link.

Could the commit message mention the per-packet cost and that earlier
decision? Alternatively, would a narrower clear be enough, such as clearing
ipv6.ct_orig for non-ND IPv6 keys when no conntrack tuple is filled in?

>  	int error;
>  
>  	OVS_CB(skb)->input_vport = vport;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230125144.4078193-1-l1za0.sec%40gmail.com
