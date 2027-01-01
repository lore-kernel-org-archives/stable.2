Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=121.127.44.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798809159;
	b=New5+IwEoJS7u47PGGprgH57A3sqMxkIPchFU1X0W2vUS8G/O7WBu1ZJ2aZnhq9RBjwk
	 mb6/WXFjPDkgK+uYiP8bPytmE4A8WLHK9ZpEBRmg/1P3+VsnABwA4MD5+XXkQXTFwNwkk
	 9W8E3EmIC7+PNz33sQVDYodEwDBD6upMJ6GTee49Ycuicrc38Fpk6Jrg73J5QG4lFOIZ6
	 u52PrJV9j6BO6ayIlh17ocP6HZSBJKFO830bVPWGMZHkJNfCkWDJWim0X5zYvDdvWMQ7e
	 mWSAV9fZkLFO9FV0VgQF7fZg8U0OOsVS1o7sLsQD49mUozWLkDbKuauy+K0C9VnbIoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798809159;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=0eG1Tym6Ss9aIcLow/KCYLB0Gmef27B7SptfPwxu9F0=;
	b=blAW6dDDiVCJHuskupGeDPYa9CDqSpe4Ogfw93RTxNyGn+RwuxBKWdIE+5TvRRpXDs29
	 wQ/Uo3xIGJOTcvJ6L4oS/ssIq/wddx7SRRS8pJgCPsm/8QtaJamdl61X/BtPmUEvbTSq0
	 5opaiyU8Wjoav4ystBqQDrruszqXd0DToESsyznXvGI1yNDD4OrdQpeTNyHaJl6dAPmc0
	 SpvSNUnhXlTtV0rIXJBAjNiO6p5DPsbmY59A8VAssUV5cRgZIiLqpuL0hT6OB7O9FkzRm
	 jdEKuQ/WPAJOA3JydAna0Xk37NaYiDo6ExyVixv9ocXrlD6RHeyT847MTlaXxuCYtcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ovn.org;
	spf=pass smtp.mailfrom=fe-bounces.ovn.org;
	dkim=pass header.d=ovn.org header.i=@ovn.org header.a=rsa-sha256 header.s=fe-13eddc7e57 header.b=adTADxPN;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=IJBSc1Y9;
	arc=none smtp.remote-ip=121.127.44.73
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3338606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 13:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3338606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ovn.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.ovn.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ovn.org header.i=@ovn.org header.a=rsa-sha256 header.s=fe-13eddc7e57 header.b=adTADxPN;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=IJBSc1Y9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ovn.org;
 h=Content-Type: MIME-Version: Message-ID: Date: References: In-Reply-To:
 Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt;
 s=fe-13eddc7e57; t=1798809152;
 bh=0eG1Tym6Ss9aIcLow/KCYLB0Gmef27B7SptfPwxu9F0=;
 b=adTADxPNK0mXj3VyGH4nJk16dH0REsrueA+34DkymeNKiDpI+UMUDV0vPqfL1J7YL8Gh107zJ
 dZlzs7vOA/kS6C3p2cz/19CLfxUQBJRhWEpxabZB1u5bcneZc/J0Qx1wUEHc1Zxjr/BGi+bepos
 R7fFm9Xofa1pzIilgZjNRSI=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Type: MIME-Version: Message-ID: Date: References: In-Reply-To:
 Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt;
 s=default; t=1798809152; bh=0eG1Tym6Ss9aIcLow/KCYLB0Gmef27B7SptfPwxu9F0=;
 b=IJBSc1Y97DC6VQpC7VcJk+sDYWDc7bzbDS0YKnNobWv/fBmkkDdfQ22b46Kv1bh2b+8nii68G
 mnHVOVFd+H1NQ2kbnPdQ5i9syfPkU/Lr1A/58i13tbPi0t0ecq0pU5+AorNTshsi6CnKDY64eNi
 7koMu0eHq1l6vT/+n0mdJ/I=
CFBL-Feedback-ID: 6b37a63e019bc222bbba2eb8:98bca78572e1019b42535df8bf992ed6
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b37a63e019bc222bbba2eb8
X-Forward-Email-Sender: rfc822; aconole@ovn.org, smtp.forwardemail.net,
 121.127.44.73
X-Forward-Email-Version: 2.20.0
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Aaron Conole <aconole@ovn.org>
To: Ilya Maximets via dev <ovs-dev@openvswitch.org>
Cc: Haocheng Yu <l1za0.sec@gmail.com>,  Aaron Conole <aconole@redhat.com>,
  Ilya Maximets <i.maximets@ovn.org>,  Eelco Chaudron
 <echaudro@redhat.com>,  "David S . Miller" <davem@davemloft.net>,  Eric
 Dumazet <edumazet@kernel.org>,  Jakub Kicinski <kuba@kernel.org>,  Paolo
 Abeni <pabeni@redhat.com>,  Simon Horman <horms@kernel.org>,
  netdev@vger.kernel.org,  dev@openvswitch.org,
  linux-kernel@vger.kernel.org,  Yihe Zhang <l1zao@zju.edu.cn>,
  stable@vger.kernel.org
Subject: Re: [ovs-dev] [PATCH v3] net: openvswitch: only use ND keys for
 zero ICMPv6 code
In-Reply-To: <3c376e15-c82c-4274-9851-4c8c66134155@ovn.org> (Ilya Maximets via
	dev's message of "Wed, 30 Dec 2026 16:39:26 +0100")
References: <20261230125144.4078193-1-l1za0.sec@gmail.com>
	<3c376e15-c82c-4274-9851-4c8c66134155@ovn.org>
Date: Fri, 01 Jan 2027 08:12:29 -0500
Message-ID: <87jykogts2.fsf@bytheb.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Ilya Maximets via dev <ovs-dev@openvswitch.org> writes:

> On 12/30/26 1:51 PM, Haocheng Yu wrote:
>> parse_icmpv6() initializes the neighbor discovery fields only for ICMPv6
>> Neighbor Solicitation and Advertisement messages with code zero.  The
>> netlink serializer and the flow match validator both test only the
>> message type.
>> 
>> Consequently, __ovs_nla_put_key() copies ipv6.nd for a nonzero-code NS/NA
>> message even though those fields were never initialized.  At the same
>> time, match_validate() requires OVS_KEY_ATTR_ND for such a key, allows an
>> ND mask even if the code is wildcarded, and excludes the overlapping
>> CT_ORIG_TUPLE_IPV6 mask, although conntrack fills that tuple for these
>> non-ND messages.
>> 
>> Use sw_flow_key_is_nd() in both the serializer and match_validate().
>> Only allow an ND mask when both the type and code are matched exactly.
>> This keeps ND key and mask handling consistent with key extraction and
>> conntrack, and restores round-tripping of keys and masks for NS/NA
>> messages with a nonzero code.
>> 
>> Also zero-initialize the packet key in ovs_vport_receive().  Otherwise
>> the uninitialized ipv6.nd/ct_orig union can still be consumed by a masked
>> lookup even when it is no longer serialized.
>> 
>> The issue was found by a static-analysis tool using LLM-based analysis
>> and was reproduced at runtime.
>> 
>> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
>> Fixes: 7c988176b6c1 ("net: openvswitch: fix overwriting ct original tuple for ICMPv6")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
>> ---
>> v3:
>> - Use sw_flow_key_is_nd() in match_validate() as well.  Allow an ND mask
>>   only when both the type and the code are matched exactly.
>> - Zero-initialize the packet key in ovs_vport_receive() so uninitialized
>>   union bytes cannot be consumed by a masked lookup.
>> - Add runtime checks for flow installation, lookup and deletion, rejection
>>   of invalid ND keys and masks, and CT original tuple masks.
>> 
>> Testing:
>> Built with GCC on Linux 7.4.0-rc7 at base commit
>> 9e74372f2d5d53703018ea93805f0f3315399193, with CONFIG_OPENVSWITCH=y,
>> CONFIG_INET6_AH disabled and CONFIG_INIT_STACK_NONE=y.
>> 
>> The earlier QEMU reproducer still shows the nonzero-code upcall without
>> OVS_KEY_ATTR_ND.  A second raw-netlink test exercises OVS_FLOW_CMD_NEW,
>> GET and DEL without a UFID.  It verifies that a type 135/code 1 flow can
>> be installed, looked up and deleted without ND; that a type 135/code 1
>> key with an ND attribute or an ND mask with a wildcarded code is rejected;
>> that a code 0 NS with ND still works; and that a nonzero-code key can use
>> a CT_ORIG_TUPLE_IPV6 mask.  All 12 checks passed in three fresh QEMU
>> boots with the v3 kernel.  The same test against v2 fails the nonzero-code
>> flow installation and CT original tuple cases, and still accepts an ND
>> mask with a wildcarded code.
>> 
>> No sanitizer build was used.  The zero-initialization fix was verified by
>> compiling the modified path and by code inspection; the runtime checks
>> above cover the observable key and mask validation behavior.
>> 
>>  net/openvswitch/flow_netlink.c | 11 +++++------
>>  net/openvswitch/vport.c        |  2 +-
>>  2 files changed, 6 insertions(+), 7 deletions(-)
>> 
>> diff --git a/net/openvswitch/flow_netlink.c b/net/openvswitch/flow_netlink.c
>> index de0053f70..d68d57b88 100644
>> --- a/net/openvswitch/flow_netlink.c
>> +++ b/net/openvswitch/flow_netlink.c
>> @@ -271,9 +271,7 @@ static bool match_validate(const struct sw_flow_match *match,
>>  				if (match->mask && (match->mask->key.ip.proto == 0xff))
>>  					mask_allowed |= 1 << OVS_KEY_ATTR_ICMPV6;
>>  
>> -				if (match->key->tp.src ==
>> -						htons(NDISC_NEIGHBOUR_SOLICITATION) ||
>> -				    match->key->tp.src == htons(NDISC_NEIGHBOUR_ADVERTISEMENT)) {
>> +				if (sw_flow_key_is_nd(match->key)) {
>>  					key_expected |= 1 << OVS_KEY_ATTR_ND;
>>  					/* Original direction conntrack tuple
>>  					 * uses the same space as the ND fields
>> @@ -281,7 +279,9 @@ static bool match_validate(const struct sw_flow_match *match,
>>  					 * at the same time.
>>  					 */
>>  					mask_allowed &= ~(1ULL << OVS_KEY_ATTR_CT_ORIG_TUPLE_IPV6);
>> -					if (match->mask && (match->mask->key.tp.src == htons(0xff)))
>> +					if (match->mask &&
>> +					    match->mask->key.tp.src == htons(0xff) &&
>> +					    match->mask->key.tp.dst == htons(0xff))
>>  						mask_allowed |= 1 << OVS_KEY_ATTR_ND;
>>  				}
>>  			}
>> @@ -2207,8 +2207,7 @@ static int __ovs_nla_put_key(const struct sw_flow_key *swkey,
>>  			icmpv6_key->icmpv6_type = ntohs(output->tp.src);
>>  			icmpv6_key->icmpv6_code = ntohs(output->tp.dst);
>>  
>> -			if (swkey->tp.src == htons(NDISC_NEIGHBOUR_SOLICITATION) ||
>> -			    swkey->tp.src == htons(NDISC_NEIGHBOUR_ADVERTISEMENT)) {
>> +			if (sw_flow_key_is_nd(swkey)) {
>>  				struct ovs_key_nd *nd_key;
>>  
>>  				nla = nla_reserve(skb, OVS_KEY_ATTR_ND, sizeof(*nd_key));
>> diff --git a/net/openvswitch/vport.c b/net/openvswitch/vport.c
>> index 083f7a8d9..a10944533 100644
>> --- a/net/openvswitch/vport.c
>> +++ b/net/openvswitch/vport.c
>> @@ -422,7 +422,7 @@ u32 ovs_vport_find_upcall_portid(const struct vport *vport,
>>  int ovs_vport_receive(struct vport *vport, struct sk_buff *skb,
>>  		      const struct ip_tunnel_info *tun_info)
>>  {
>> -	struct sw_flow_key key;
>> +	struct sw_flow_key key = {};
>
> This is a performance critical path called per packet and the key is
> a very big structure, expensive to clear.  It's not cleared on purpose
> and we must not do that unless absolutely necessary.  And if it is
> necessary then we'll need some performance numbers in the commit message
> to assess the impact.  As it is it's a NACK from me for this part.

I do agree that we shouldn't willy-nilly add this initializer.  Just an
FYI, we could probably just do what other parts of the kernel do and
rely on the config behavior to zero the stack (which is why on distros
like RH, Debian, etc, this doesn't leak uninitialized bytes).

> For the rest of the patch, it changes the user API and needs some deeper
> look.  IIRC, ovs-vswitchd should not add ND keys when code and the type
> are not exact matched, but I need to check.  I'll get to that next week.

I thought I tested the earlier version with ovs-vswitchd, but I would be
good to get your verification.  Regardless, ovs-vswitchd may not be the
only user of the openvswitch module.  It seems LLMs really like it too.

> Best regards, Ilya Maximets.
> _______________________________________________
> dev mailing list
> dev@openvswitch.org
> https://mail.openvswitch.org/mailman/listinfo/ovs-dev
