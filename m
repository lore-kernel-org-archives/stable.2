Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=149.28.215.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857975;
	b=Bq7lljghW2Tjh47XAkx9Bl+OS8kJ0nffPN4ChBmzGkzgDKJFj414R0/6VaMjPfnJbiiz
	 P7hg8tc1F115rP8nL0OCqO0B7C9/6OWszUQVkS+eCrbLB5zB5Bk5ErEllai9F+lYeyy/6
	 wS95mqFerBouojNwoHKFN3X0oGCJHcvmWsYxgciRkLPIDJO6WsKaoVCUvUL9AEavo1HP/
	 bKc2poXiklMtgwUxasVPTmLD3h8jl6PlYVtWDcL99MsbkSFfO3KLI7MYSiUYZPmGZwBIa
	 RicxAW68O51fULTe/rKjF124zdAMDZ8xFJ2NzpmeE+b3H7+zEsUbRcOKxFNToezq43A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857975;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=xIXUwiNmBLguTj9RREtJz3Dl2AlORVysRjTuhnXXjQs=;
	b=2JtC9+RksbEZPhHkioY1hLgUE5s42og5R+11IsdNwu6sRlPWjCa9pYZUy2cP3YZ0fGXk
	 v+52KtCVjcWmkMOKyWKOtb/oQQsqN9SDC9Lf70C3JiAWwoAMRgq8Ogvr0dTvDLSDWgUao
	 1wgjrUDybwvol0g9PsOotvWBkXFUUzIV5u7rNpHmImp+1X+3PcvkjUlUQRYEmjPV4pK2S
	 Pc1qX2v4XkbpmrAVo9m5k+NnuKtFaxafNydnPlvsf2G6xzn8RF6fDiIAWyp4Sxoms+q1B
	 402kYgQgyxfJIdCDskwwXfvC4wrPGjaUfPhjvJtVy9Kdy84zP4uttFnq4nMOATRtJWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ovn.org;
	spf=pass smtp.mailfrom=fe-bounces.ovn.org;
	dkim=pass header.d=ovn.org header.i=@ovn.org header.a=rsa-sha256 header.s=fe-13eddc7e57 header.b=sRK6Ifea;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=fnoEH00O;
	arc=none smtp.remote-ip=149.28.215.223
Received: from smtp.forwardemail.net (smtp.forwardemail.net [149.28.215.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CDEF606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 12:59:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CDEF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ovn.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.ovn.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ovn.org header.i=@ovn.org header.a=rsa-sha256 header.s=fe-13eddc7e57 header.b=sRK6Ifea;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=fnoEH00O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ovn.org;
 h=Content-Type: MIME-Version: Message-ID: Date: References: In-Reply-To:
 Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt;
 s=fe-13eddc7e57; t=1797857968;
 bh=xIXUwiNmBLguTj9RREtJz3Dl2AlORVysRjTuhnXXjQs=;
 b=sRK6IfeaUGjaSDxnm/SvnhGJgilg3KvjUzdZyzJZ9lQLJsDwG6feYThpE2vnJ38ZVN+LYsINN
 p0mmsgecaOMDIvenmF+BliVsEn8HbApDWIJjgFMtRoe2Ch9pvzt8gvist8NyMVoliyeQZOchKGv
 Bk3Cu/YAEHUXtHl7QOH+JnE=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Type: MIME-Version: Message-ID: Date: References: In-Reply-To:
 Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt;
 s=default; t=1797857968; bh=xIXUwiNmBLguTj9RREtJz3Dl2AlORVysRjTuhnXXjQs=;
 b=fnoEH00OKUTCEcgUnmqUeLbv9MaECLKQ8w1PL1vrnk05ZUOc3tuB8FGmPzxeuQ0utKbJP055L
 jL6gyK8Ski1VLKmFw4h51ur9zlSCINF5IB1CV2a4s74jFcYpMAi79Rz3uUIFDloSBZiTFhQq7Ba
 nsBu4FlmTqlBchiCiC2AAi8=
CFBL-Feedback-ID: 6b2922af80c6291acfca08bd:e3d7ea8e29d8d1c330e0a41a8d856f54
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b2922af80c6291acfca08bd
X-Forward-Email-Sender: rfc822; aconole@ovn.org, smtp.forwardemail.net,
 149.28.215.223
X-Forward-Email-Version: 2.19.56
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Aaron Conole <aconole@ovn.org>
To: "l1za0.sec--- via dev" <ovs-dev@openvswitch.org>
Cc: aconole@redhat.com,  l1za0.sec@gmail.com,  echaudro@redhat.com,
  i.maximets@ovn.org,  davem@davemloft.net,  edumazet@kernel.org,
  kuba@kernel.org,  pabeni@redhat.com,  horms@kernel.org,
  netdev@vger.kernel.org,  dev@openvswitch.org,
  linux-kernel@vger.kernel.org,  Yihe Zhang <l1zao@zju.edu.cn>,
  stable@vger.kernel.org
Subject: Re: [ovs-dev] [PATCH v2] net: openvswitch: only export ND data for
 zero ICMPv6 code
In-Reply-To: <20261221112817.585657-1-l1za0.sec@gmail.com> (l1za0.sec's
	message of "Mon, 21 Dec 2026 19:28:17 +0800")
References: <20261221112817.585657-1-l1za0.sec@gmail.com>
Date: Mon, 21 Dec 2026 07:59:26 -0500
Message-ID: <87a4lyiyc1.fsf@bytheb.org>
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

"l1za0.sec--- via dev" <ovs-dev@openvswitch.org> writes:

> From: Haocheng Yu <l1za0.sec@gmail.com>
>
> The packet parser initializes the neighbor discovery fields only for
> solicitation and advertisement messages with code zero. The netlink
> serializer currently emits those fields based on the type alone, so an
> upcall for a nonzero code can expose uninitialized key data.
>
> Use the same neighbor discovery predicate as the parser when deciding
> whether to emit the ND attribute.
>
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: 7c988176b6c1 ("net: openvswitch: fix overwriting ct original tuple for ICMPv6")

This is only partially right.  It is what was explicitly zeroing the
data fields, but the actual issue where we aren't checking ICMP6 code
value is much older, all the way to
ccb1352e76cf ("net: Add Open vSwitch kernel components.") in
`ovs_flow_to_nlattrs()`.  I think it is probably worth flagging (I don't
think you need to make any changes) since it isn't strictly-speaking
correct behavior.

> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> ---

Thanks.  I think we similarly have a point in the netlink parser where we
don't care about having the code == 0 as well, but I'm not as concerned
about that since it is just checking predicates, and it won't
meaningfully change anything.

In future, if no code is being changed, and there isn't a need to
rebase, it probably doesn't make sense to post a new version.  Just
posting a new version to include a reproducer that won't be used in tree
is excess load on the CI infrastructure.  You can just post a follow up
email with the reproducer.

Reviewed-by: Aaron Conole <aconole@ovn.org>
