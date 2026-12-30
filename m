Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=149.28.215.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645186;
	b=ukl4N3XpyL5mqG356gqsdYtkwFCmYmf+4T97UYrctye3rN38G2AxKM4Zq9qb0e7T1nnu
	 Dlm3mbrDdbr//Glb38UpXB6FAKwFlnJKPbn7CCOe9RLEFiTROl+0PfoBFdz2gytGKqAYH
	 ZOm02IL8F2c9C3kX56RCSEn9NJ1acMShGmuKQloiHq61z/LkDJsqkRHvqF4lcLrnPI+6U
	 RGelyObAim6tpgQyqixHWwRUvSrgRaKWPdgpjktagLi5yYI6jJMJ1VDcBe0pEGy1bdONf
	 taB9kPoLChran52lLQ3rCd80nysIqeqcjWwl1EL4IF5qE7edOeK2fkUogFMgjuzw7FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645186;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=cCdVoQigjIlCy9ZwklQUMjasbUMql2Zioyh1afCPQzw=;
	b=jHyZf+EVb2mGlOFy3DZdTSKHVu7I8I9K872utjtnLUNfEhOCfMaKVY1P7Q9ZTmGo1528
	 js69mV4s1SNCjb0HrE0yxmfPbfl/jKHqjEvf6onRWm7MijS/F8BXGuVsj6I8ZMp6IQYwt
	 Lq4ucmy/unw+zQyN9fbUkc2Q5S0+jK2GLVrBbJuRR1xHQP+pktISzPDs8Pd/W1woPGGeb
	 ESsWwVplbkozsvHFtB0hmI+b5pqriZy5DXMHcRQ0AfVccSLcakmlnlA8aNF9OVR39xHrS
	 qvBcf/jATbmxUbdtbOkYEqXh4/y2evY7lBC6J9aTBha++nxFYhAbrp1B0pORZBAZvHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ovn.org;
	spf=pass smtp.mailfrom=fe-bounces.ovn.org;
	dkim=pass header.d=ovn.org header.i=@ovn.org header.a=rsa-sha256 header.s=fe-13eddc7e57 header.b=JKF8lClZ;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=hR+v2qr6;
	arc=none smtp.remote-ip=149.28.215.223
Received: from smtp.forwardemail.net (smtp.forwardemail.net [149.28.215.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1280606A688
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 15:39:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1280606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ovn.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.ovn.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ovn.org header.i=@ovn.org header.a=rsa-sha256 header.s=fe-13eddc7e57 header.b=JKF8lClZ;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=hR+v2qr6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ovn.org;
 h=Content-Transfer-Encoding: Content-Type: In-Reply-To: Autocrypt: From:
 Content-Language: References: Cc: To: Subject: MIME-Version: Date:
 Message-ID: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=fe-13eddc7e57;
 t=1798645178; bh=cCdVoQigjIlCy9ZwklQUMjasbUMql2Zioyh1afCPQzw=;
 b=JKF8lClZ1pb5aqDkBt6QJrIQJoiv9krYzYeUjI44q+OMu7C3ZGA2S0o/yEcJNbvnRXQCxQiyw
 JSrmz7OEoSCmRXrN0e+RbEKbdGRa2WH0Uosj9QIAEU1GlTPSY8CEThurC5xsVRHK5tkQGg3TEA4
 rvgGSwNBQbtQNZsq3XS3K/o=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: Content-Type: In-Reply-To: Autocrypt: From:
 Content-Language: References: Cc: To: Subject: MIME-Version: Date:
 Message-ID: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=default;
 t=1798645178; bh=cCdVoQigjIlCy9ZwklQUMjasbUMql2Zioyh1afCPQzw=;
 b=hR+v2qr6T02U7vkeE0ONgaik0wIgxPfL/MBclwjffdgsAgUz/bFA27HaBBVzSoyFMPMVPyU2M
 UFKLjBH04fnngnKKEXlcuouLeF9EhvMt+NIni8GLsUtWitUcMwMCrgOhD3VG4MS0BvV8smlEoyd
 YS/jfSMKCftksYdIksJQfRI=
CFBL-Feedback-ID: 6b3525b4b45e31aa16da383f:a383e2dcaef03fd1bb6945928a211214
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b3525b4b45e31aa16da383f
X-Forward-Email-Sender: rfc822; i.maximets@ovn.org, smtp.forwardemail.net,
 149.28.215.223
X-Forward-Email-Version: 2.19.56
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <3c376e15-c82c-4274-9851-4c8c66134155@ovn.org>
Date: Wed, 30 Dec 2026 16:39:26 +0100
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
Subject: Re: [PATCH v3] net: openvswitch: only use ND keys for zero ICMPv6
 code
To: Haocheng Yu <l1za0.sec@gmail.com>, Aaron Conole <aconole@redhat.com>
Cc: Eelco Chaudron <echaudro@redhat.com>, Ilya Maximets <i.maximets@ovn.org>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org, dev@openvswitch.org, linux-kernel@vger.kernel.org,
 Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
References: <20261230125144.4078193-1-l1za0.sec@gmail.com>
Content-Language: en-US
From: Ilya Maximets <i.maximets@ovn.org>
Autocrypt: addr=i.maximets@ovn.org; keydata=
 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
In-Reply-To: <20261230125144.4078193-1-l1za0.sec@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/30/26 1:51 PM, Haocheng Yu wrote:
> parse_icmpv6() initializes the neighbor discovery fields only for ICMPv6
> Neighbor Solicitation and Advertisement messages with code zero.  The
> netlink serializer and the flow match validator both test only the
> message type.
> 
> Consequently, __ovs_nla_put_key() copies ipv6.nd for a nonzero-code NS/NA
> message even though those fields were never initialized.  At the same
> time, match_validate() requires OVS_KEY_ATTR_ND for such a key, allows an
> ND mask even if the code is wildcarded, and excludes the overlapping
> CT_ORIG_TUPLE_IPV6 mask, although conntrack fills that tuple for these
> non-ND messages.
> 
> Use sw_flow_key_is_nd() in both the serializer and match_validate().
> Only allow an ND mask when both the type and code are matched exactly.
> This keeps ND key and mask handling consistent with key extraction and
> conntrack, and restores round-tripping of keys and masks for NS/NA
> messages with a nonzero code.
> 
> Also zero-initialize the packet key in ovs_vport_receive().  Otherwise
> the uninitialized ipv6.nd/ct_orig union can still be consumed by a masked
> lookup even when it is no longer serialized.
> 
> The issue was found by a static-analysis tool using LLM-based analysis
> and was reproduced at runtime.
> 
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: 7c988176b6c1 ("net: openvswitch: fix overwriting ct original tuple for ICMPv6")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> ---
> v3:
> - Use sw_flow_key_is_nd() in match_validate() as well.  Allow an ND mask
>   only when both the type and the code are matched exactly.
> - Zero-initialize the packet key in ovs_vport_receive() so uninitialized
>   union bytes cannot be consumed by a masked lookup.
> - Add runtime checks for flow installation, lookup and deletion, rejection
>   of invalid ND keys and masks, and CT original tuple masks.
> 
> Testing:
> Built with GCC on Linux 7.4.0-rc7 at base commit
> 9e74372f2d5d53703018ea93805f0f3315399193, with CONFIG_OPENVSWITCH=y,
> CONFIG_INET6_AH disabled and CONFIG_INIT_STACK_NONE=y.
> 
> The earlier QEMU reproducer still shows the nonzero-code upcall without
> OVS_KEY_ATTR_ND.  A second raw-netlink test exercises OVS_FLOW_CMD_NEW,
> GET and DEL without a UFID.  It verifies that a type 135/code 1 flow can
> be installed, looked up and deleted without ND; that a type 135/code 1
> key with an ND attribute or an ND mask with a wildcarded code is rejected;
> that a code 0 NS with ND still works; and that a nonzero-code key can use
> a CT_ORIG_TUPLE_IPV6 mask.  All 12 checks passed in three fresh QEMU
> boots with the v3 kernel.  The same test against v2 fails the nonzero-code
> flow installation and CT original tuple cases, and still accepts an ND
> mask with a wildcarded code.
> 
> No sanitizer build was used.  The zero-initialization fix was verified by
> compiling the modified path and by code inspection; the runtime checks
> above cover the observable key and mask validation behavior.
> 
>  net/openvswitch/flow_netlink.c | 11 +++++------
>  net/openvswitch/vport.c        |  2 +-
>  2 files changed, 6 insertions(+), 7 deletions(-)
> 
> diff --git a/net/openvswitch/flow_netlink.c b/net/openvswitch/flow_netlink.c
> index de0053f70..d68d57b88 100644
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
>  					/* Original direction conntrack tuple
>  					 * uses the same space as the ND fields
> @@ -281,7 +279,9 @@ static bool match_validate(const struct sw_flow_match *match,
>  					 * at the same time.
>  					 */
>  					mask_allowed &= ~(1ULL << OVS_KEY_ATTR_CT_ORIG_TUPLE_IPV6);
> -					if (match->mask && (match->mask->key.tp.src == htons(0xff)))
> +					if (match->mask &&
> +					    match->mask->key.tp.src == htons(0xff) &&
> +					    match->mask->key.tp.dst == htons(0xff))
>  						mask_allowed |= 1 << OVS_KEY_ATTR_ND;
>  				}
>  			}
> @@ -2207,8 +2207,7 @@ static int __ovs_nla_put_key(const struct sw_flow_key *swkey,
>  			icmpv6_key->icmpv6_type = ntohs(output->tp.src);
>  			icmpv6_key->icmpv6_code = ntohs(output->tp.dst);
>  
> -			if (swkey->tp.src == htons(NDISC_NEIGHBOUR_SOLICITATION) ||
> -			    swkey->tp.src == htons(NDISC_NEIGHBOUR_ADVERTISEMENT)) {
> +			if (sw_flow_key_is_nd(swkey)) {
>  				struct ovs_key_nd *nd_key;
>  
>  				nla = nla_reserve(skb, OVS_KEY_ATTR_ND, sizeof(*nd_key));
> diff --git a/net/openvswitch/vport.c b/net/openvswitch/vport.c
> index 083f7a8d9..a10944533 100644
> --- a/net/openvswitch/vport.c
> +++ b/net/openvswitch/vport.c
> @@ -422,7 +422,7 @@ u32 ovs_vport_find_upcall_portid(const struct vport *vport,
>  int ovs_vport_receive(struct vport *vport, struct sk_buff *skb,
>  		      const struct ip_tunnel_info *tun_info)
>  {
> -	struct sw_flow_key key;
> +	struct sw_flow_key key = {};

This is a performance critical path called per packet and the key is
a very big structure, expensive to clear.  It's not cleared on purpose
and we must not do that unless absolutely necessary.  And if it is
necessary then we'll need some performance numbers in the commit message
to assess the impact.  As it is it's a NACK from me for this part.

For the rest of the patch, it changes the user API and needs some deeper
look.  IIRC, ovs-vswitchd should not add ND keys when code and the type
are not exact matched, but I need to check.  I'll get to that next week.

Best regards, Ilya Maximets.
