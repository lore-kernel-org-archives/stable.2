Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797553445;
	b=3i8wFe98iv/kcfhYr3afiX4+OEduqycf6C0zIDn5fh1S+6UyaOz/m1IBWNoxtr1V+SZA
	 hTvXssM2T5BT6Q27V7rbuW3BEI9FUFpXuXJ8wE0QG5di/Gx8AkcZ8A/YqdHgyo1fCb+6C
	 Bz4hYxXrggwGwz9v+le1EkV5PTI7lVNtjSbbfB3zT1C1/wGqvGz4xQfsYkHWoxkSjJc+0
	 ApqIY2JqnWaQBAs0togSkvtFQ96Fln76wzubx794cLRykajIrcZzUHxcmMMAXJ6FSsxbo
	 c5dVB73h2e9oDxN0CT2SdeNUSGTzKqeHhw/SR0jg+sRYRGLbuG6mvv60Kwz1Idg7Y+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553445;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=O1/t9g5PljAZRDT18kzg2bgyLwDDEQ/KSfvth4bV7Ls=;
	b=dJjzAKAL1q/FGsqWuDC8a3HSAO2Ha7N1EIk66+h5b2FUWCk5FeghhcdHV8BjDVTuAA4B
	 Tj377jb02psQ+dIo+mxbCLi6bMrZl61sVCJglkDt2FiyusofvY5i4QtgjSAyfQJGf1y/2
	 zD55YYx8EKHEoBuiVs3A55umlOxkDu//JJ2xb4TaH7J49la04iJid0A69etoYGhUUfUaM
	 QcFzSRBtY0MA8z1W+gjIONm4cF+4USlGg2qQIYx4Qq/YBgt11LJNUHKdtb7CvvH/IHP6x
	 aCnXnIjf+bZ0sHhwRVTGFJ20kHCvnAOv8+jPXlS/GftcAPB7d0lAUx8yY0clGaZllvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bdImol1J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF114606A31D;
	Fri, 18 Dec 2026 00:24:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bdImol1J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A86BE1F000D9;
	Fri, 18 Dec 2026 00:24:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797553445;
	bh=O1/t9g5PljAZRDT18kzg2bgyLwDDEQ/KSfvth4bV7Ls=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bdImol1JrG1Yq5txjS6pG7R8Zn6CXMVgW/JHTbNhXjIMKr+mcLOVtv1BXnLKnlpVN
	 jEh+skqzSJvL5lwcOmazsK/mgmrcnZg0NsP7Z1UFU93QHfRY4qk5hcp3e3Z9rzKLyX
	 IJssYRYzVj/leEO1MPNPIJy1tTvDFcY1QkuF0Flur4T2CsC6BXjm50XDyitA+cq/6H
	 gs289sdaidszDaobBI6GA37jJqR6ghvnuXTI35NMqVZxje66PCv1axad0zCbrc+PLI
	 PbZwMYJZHcI6h/mbAfLBaLW0pC3zWwflsWa6/cxFbsjTHfRrmrws3kAGMqJB1oYUKq
	 ebM1CQjfQ+QDg==
Subject: Re: [PATCH net v2] vxlan: fix NULL deref when joining a group without
 a socket
From: netdev-bot+sashiko@kernel.org
To: luowentao077@gmail.com
Cc: netdev@vger.kernel.org, jbenc@redhat.com, fmancera@suse.de,
 guwen@linux.alibaba.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, kuniyu@google.com,
 antonio@openvpn.net, ecree.xilinx@gmail.com, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Fri, 18 Dec 2026 00:24:04 +0000
Message-ID: <179755344417.3147.7617173234879041173@kernel.org>
In-Reply-To: <57fbe990-2291-4680-8434-0aa6900062da@gmail.com>
References: <57fbe990-2291-4680-8434-0aa6900062da@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch makes vxlan_igmp_join() return -EAFNOSUPPORT for an
  IPv6 group when vn6_sock is NULL (an external or vnifilter device…
- [Medium] The commit message says that when the first per-VNI join
  fails, vxlan_multicast_join_vnigrp() runs its rollback loop with vgood…

--

vxlan: fix NULL deref when joining a group without a socket

This patch adds NULL checks for vn4_sock and vn6_sock in vxlan_igmp_join()
and vxlan_igmp_leave(). A join now returns -EAFNOSUPPORT when the socket
for that address family is missing, and a leave returns 0. This fixes a
NULL dereference under ipv6.disable=1 when an external or vnifilter device
uses an IPv6 multicast group.

> diff --git a/drivers/net/vxlan/vxlan_multicast.c b/drivers/net/vxlan/vxlan_multicast.c
> index a5ef6f66f00d4..6341cf3da44d7 100644
> --- a/drivers/net/vxlan/vxlan_multicast.c
> +++ b/drivers/net/vxlan/vxlan_multicast.c

[ ... ]

> @@ -38,6 +41,9 @@ int vxlan_igmp_join(struct vxlan_dev *vxlan, const union vxlan_addr *rip,
>  	} else {
>  		struct vxlan_sock *sock6 = rtnl_dereference(vxlan->vn6_sock);
>  
> +		if (!sock6)
> +			return -EAFNOSUPPORT;
> +

[Severity: Medium]

This avoids the oops. Do the callers that now get -EAFNOSUPPORT leave
committed state behind?

vxlan_vni_update_group() changes the FDB entry, the stored group and the
old membership before it tries the join:

drivers/net/vxlan/vxlan_vnifilter.c:vxlan_vni_update_group() {
    ...
	ret = vxlan_update_default_fdb_entry(vxlan, vninode->vni,
					     oldrip, newrip, ...);
	...
	if (group) {
		memcpy(&vninode->remote_ip, group, sizeof(vninode->remote_ip));
	...
			ret = vxlan_igmp_leave(vxlan, &old_remote_ip,
					       0);
	...
			ret = vxlan_igmp_join(vxlan, &vninode->remote_ip, 0);
			...
			if (ret)
				goto out;
	...
out:
	return ret;
}

The out path does not restore any of this.

vxlan_vni_add() has already put the node into vg->vni_hash, vg->vni_list
and the socket VNI hash. It also sends the notification whatever err is:

	err = vxlan_vni_update_group(vxlan, vninode, group, true, &changed,
				     extack);

	vxlan_vnifilter_notify(vxlan, vninode, RTM_NEWTUNNEL);

	return err;

So under ipv6.disable=1, "bridge vni add vni N group ff05::1 dev vxlan0" on
an up device returns -EAFNOSUPPORT to the requester. Listeners still get
RTM_NEWTUNNEL, and later dumps still show the VNI.

vxlan_changelink() works the same way. It calls vxlan_config_apply() first,
then returns join_err from vxlan_multicast_join() without reverting the
config.

Once the IPv6 group is stored, every later "ip link set vxlan0 up" fails
with the same -EAFNOSUPPORT through
vxlan_open()->vxlan_multicast_join()->vxlan_multicast_join_vnigrp(). The
device stays down until someone removes or changes that VNI.

The commit message relies on this leftover state:

  vxlan_vni_update_group() stores vninode->remote_ip before joining so a
  subsequent stop, delete, or group update calls vxlan_igmp_leave().

Would it be better to reject an IPv6 group before anything is committed?
For example, vxlan_process_vni_filter() and vxlan_nl2conf() or
vxlan_config_validate() could check ipv6_mod_enabled() and point
NL_SET_BAD_ATTR at the group attribute.

The missing unwind predates this patch, and other join errors such as
-ENOBUFS can reach it too. With this patch, though, the error is
deterministic for this configuration.

[Severity: Medium]

The commit message also says:

  vxlan_multicast_join_vnigrp() runs its rollback loop when the first join
  fails (vgood is NULL), ... Returning 0 lets those callers continue

Is that rollback safe to run? Before this patch this configuration oopsed.
Now it runs the rollback every time the device is brought up:

drivers/net/vxlan/vxlan_multicast.c:vxlan_multicast_join_vnigrp() {
    ...
		ret = vxlan_igmp_join(vxlan, &v->remote_ip, 0);
		if (ret == -EADDRINUSE)
			ret = 0;
		if (ret)
			goto out;
		vgood = v;
	}
out:
	if (ret) {
		list_for_each_entry_safe(v, tmp, &vg->vni_list, vlist) {
			...
			vxlan_igmp_leave(vxlan, &v->remote_ip, 0);
			if (v == vgood)
				break;
		}
	}
    ...
}

If the first multicast VNI fails, vgood stays NULL and the loop never
breaks. vxlan_igmp_leave() is then called for every multicast group in
vni_list. That includes IPv4 groups after the failing entry, which were
never joined.

vni_list is sorted by VNI. So under ipv6.disable=1 this happens every time
the lowest-numbered multicast VNI has an IPv6 group.

The loop also counts a join that returned -EADDRINUSE as a success. The
rollback then leaves that group without the vxlan_group_used() check that
vxlan_multicast_leave_vnigrp() does.

Two vnifilter devices with the same dst_port and flags share one vxlan_sock
through vxlan_find_sock(). Can the rollback on device B call
ip_mc_leave_group() on that shared socket and drop an IPv4 membership that
a running device A joined? A would then silently stop receiving multicast
BUM traffic for that group.

vxlan_multicast_join() also joins cfg->remote_ip before it calls
vxlan_multicast_join_vnigrp(). It does not leave that group when the
per-VNI joins fail:

	if (cfg->flags & VXLAN_F_VNIFILTER)
		return vxlan_multicast_join_vnigrp(vxlan, cfg);

The error path in vxlan_open() only calls vxlan_sock_release(), and on a
shared socket that just drops a reference. Does the cfg->remote_ip
membership then stay until the shared socket is closed?

The rollback logic predates this patch. However, the commit message treats
it as a safe path, and this configuration now reaches it on every bring-up.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/57fbe990-2291-4680-8434-0aa6900062da%40gmail.com
