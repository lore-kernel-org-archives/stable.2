Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113351;
	b=S1KjXXj1vR5iKdR88W9Yi7246dufNJ5ldbdqU/hsrW5lfr/KYM7egKUF1hU6WUzo2zqU
	 c8xF5Y2YxZfXaDCfXtPefZMETUqUSnqsb20XhiOh/qDDlOwPAdM5F7MjBFOSWS0DJyDMP
	 nWeffrRMW0aRjtK3QXVAzqOge4MsR0DhDJskKjLsWzjJF80+NMf7ZURcDyv+8HDM2JZ8f
	 6hqKhsX3IRSApaYCkv1yLuq0S+4deCO8Zs2Ro1xxJaFgfPwZs9hXAY4J/A+X3GF3XfvhU
	 MTMfEAsjBhrxrCLNgM7klram7q7ENcZKiXwAJQ8Y7JNaV3N6b1yqRsEnhHcsrFfOeiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113351;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=y/blZUDpgkTHNtAzMwftt/C+/nYV8wPmFQftf/HvMsw=;
	b=ACeWsS7CrkvUt0kgu9a+dLch6P4Wwx32k07mGsgsqeBIH/eVt5CPpG5g/AFH06HOSzwB
	 DDbr3qJR6ySc2UCMyHz8F0AfMQfr4C/ryMo6t6VKMzgbuuKNCIYZFEqznPeRhaWZWMUzJ
	 xecTQpc4pkXQ+TbnyJdUeowB107YG7DAlx6rmZkdeH0R1Vce4ZNTZac0t5NHPvn/8rMa9
	 Soo3y4VU29S1xAaSUrIsUt4nNj/k6ZL4g5yYNzCLqB5iFwzxYjdGKVrOnj0I17SUPSPZk
	 AxKGMwjSPp6cnwAIvZ4pnxQKVBM0LQZ9sSHOMxCDHpbZOyARQZ+MlI6rTzMI0xqwKMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNtfEWoZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 888FF606A33B;
	Thu, 24 Dec 2026 11:55:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNtfEWoZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 141C81F000DA;
	Thu, 24 Dec 2026 11:55:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798113351;
	bh=y/blZUDpgkTHNtAzMwftt/C+/nYV8wPmFQftf/HvMsw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=KNtfEWoZfb9c8/MF+O4FGZKLbJeZjPRjtSmtglQuirBpbcT1ryYb+ABmCQbyE6NcY
	 5/3r0FkvOSqfhctMrbd6PgWEF0CQkN2bQTL/7BYpRRDPDVR4CfTOUVg6pEGhPhBLMt
	 WdTJ34pRZWbkVWxsJZVSdZARDlp/TDUlXJmEz5zKmi3OpljemAcyEggSHm+/e0wa+O
	 MrVlm1bGQykhf5bEb1ZIoWZ3aJ0h8Z7e0KshMOQjAWa5GJUCWV69d/GOZBXGFt/uQZ
	 9B/7FDQNXxQtJL8CY2nTuuUTI7KEoIgBUhlEjNFiVJZO5ChUfoh/1isJqt1I68Z3qB
	 wymYVEoLFPjDA==
Subject: Re: [PATCH net v3 4/4] vxlan: vnifilter: reject IPv6 multicast groups
 without IPv6 support
From: netdev-bot+sashiko@kernel.org
To: luowentao077@gmail.com
Cc: netdev@vger.kernel.org, jbenc@redhat.com, fmancera@suse.de,
 guwen@linux.alibaba.com, dust.li@linux.alibaba.com, hangbin.liu@linux.dev,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, kuniyu@google.com,
 idosch@nvidia.com, razor@blackwall.org, roopa@nvidia.com, aroulin@nvidia.com,
 petrm@nvidia.com, antonio@openvpn.net, ecree.xilinx@gmail.com,
 stable@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 11:55:49 +0000
Message-ID: <179811334966.179043.2788531297525789759@kernel.org>
In-Reply-To: <f2e3ecd4-9b66-40e1-8461-183371539804@gmail.com>
References: <f2e3ecd4-9b66-40e1-8461-183371539804@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.

--

vxlan: vnifilter: reject IPv6 multicast groups without IPv6 support

This patch adds an early check in vxlan_process_vni_filter() for
RTM_NEWTUNNEL. If the multicast group is IPv6 and IPv6 is disabled, or
the device is up and has no vn6_sock, the request now fails with
-EAFNOSUPPORT. Before, that case only failed inside vxlan_igmp_join(),
after the VNI state had already been changed.

> diff --git a/drivers/net/vxlan/vxlan_vnifilter.c b/drivers/net/vxlan/vxlan_vnifilter.c
> index 7414947a641d6..98d3e8a2ab69a 100644
> --- a/drivers/net/vxlan/vxlan_vnifilter.c
> +++ b/drivers/net/vxlan/vxlan_vnifilter.c

[ ... ]

> @@ -988,11 +989,23 @@ static int vxlan_process_vni_filter(struct vxlan_dev *vxlan,
>  	}
>  
>  	cfg = rtnl_dereference(vxlan->cfg);
> -	if (vxlan_addr_multicast(&group) && !cfg->remote_ifindex) {
> -		NL_SET_ERR_MSG(extack,
> -			       "Local interface required for multicast remote group");
> -
> -		return -EINVAL;
> +	if (vxlan_addr_multicast(&group)) {
> +		if (!cfg->remote_ifindex) {
> +			NL_SET_ERR_MSG(extack,
> +				       "Local interface required for multicast remote group");
> +			return -EINVAL;
> +		}
> +#if IS_ENABLED(CONFIG_IPV6)
> +		if (cmd == RTM_NEWTUNNEL && group.sa.sa_family == AF_INET6 &&
> +		    (!ipv6_mod_enabled() ||
> +		     ((vxlan->dev->flags & IFF_UP) &&
> +		      !rtnl_dereference(vxlan->vn6_sock)))) {
> +			NL_SET_ERR_MSG_ATTR(extack,
> +					    vattrs[VXLAN_VNIFILTER_ENTRY_GROUP6],
> +					    "IPv6 multicast group requires IPv6 support");
> +			return -EAFNOSUPPORT;
> +		}
> +#endif
>  	}

[Severity: High]
This check only blocks one way vxlan_igmp_join() can fail. Can other join
errors still leave the VNI half-applied in the way the commit message
describes?

vxlan_vni_update_group() updates the default FDB entry and copies the group
into vninode->remote_ip. On update, it may also leave the old group. Only
after that does it try the join, and on failure it returns without undoing
any of these steps:

drivers/net/vxlan/vxlan_vnifilter.c:vxlan_vni_update_group() {
    ...
	ret = vxlan_update_default_fdb_entry(vxlan, vninode->vni, ...);
    ...
		memcpy(&vninode->remote_ip, group, sizeof(vninode->remote_ip));
    ...
			ret = vxlan_igmp_leave(vxlan, &old_remote_ip, 0);
    ...
			ret = vxlan_igmp_join(vxlan, &vninode->remote_ip, 0);
			if (ret == -EADDRINUSE)
				ret = 0;
			if (ret)
				goto out;
    ...
out:
	return ret;
}

For a new VNI, vxlan_vni_add() has already put the node into vg->vni_hash
and vni_list, and into the vs hash if the device is up. It then sends the
notification whatever the result:

drivers/net/vxlan/vxlan_vnifilter.c:vxlan_vni_add() {
    ...
	err = vxlan_vni_update_group(vxlan, vninode, group, true, &changed,
				     extack);

	vxlan_vnifilter_notify(vxlan, vninode, RTM_NEWTUNNEL);

	return err;
}

The new check doesn't cover these join failures:

  IPv4: __ip_mc_join_group() returns -ENOBUFS once the shared vxlan IPv4
  socket reaches net.ipv4.igmp_max_memberships groups (default 20). It
  returns -ENODEV if ip_mc_find_dev() fails.

  IPv6: __ipv6_sock_mc_join() can return -ENOMEM from sock_kmalloc(),
  -ENODEV from ip6_mc_find_dev(), or an error from __ipv6_dev_mc_inc().

For example, adding VNIs with 21 distinct IPv4 multicast groups on an up
vnifilter device makes the 21st join fail with -ENOBUFS. Userspace gets an
error, but that VNI stays installed. RTM_NEWTUNNEL has been sent, and
remote_ip and the FDB entry point at a group the socket never joined.

Updating an existing VNI through vxlan_vni_update() has the same problem.
The old group has already been left when the new join fails, so the VNI
ends up in no group at all.

Should vxlan_vni_update_group() and vxlan_vni_add() roll back when
vxlan_igmp_join() fails instead? That would mean restoring the FDB entry
and remote_ip, re-joining the old group, removing the new node, and not
sending the notification. With that in place, this check for one specific
errno would no longer be needed.

>  
>  	err = vxlan_vni_add_del(vxlan, vni_start, vni_end, &group, cmd,

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/7818c9ae-07d8-4156-b2d1-98e220c3b11c%40gmail.com
