Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798440795;
	b=vPCdjDcIg5Sb+jGf6kN3SXgGizv+JwF4sJb+0SuOdkkn7iiql37PANxj2q8pnlc9bP++
	 X2Z+nKtCjtO0HRuQUHhxcYf+FMJ9dnBtmm9AiFEevMpaFqFBZXOIvzLpMc5+MuS62My8S
	 TFqh934csr2B11mQiQHbf4QsfH5BgBm8dCIAN9AknDFgzelmpvVhFy/M1Gp3knlWNF2bh
	 i744rbg4YsI8csPlzzLymBRIquI4ze3YIiGCkEMfjYbn9JI5RQa/SUQLVhyH3ntBdOGyb
	 H/BTXku6KnCaCbad4iPkzxhtB63/mWDmnzhFAUv9mgW5+XMqQpjnxUQWQBumH0YW4TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798440795;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=LR1yirpCrX55Q32ILK9IdnPLOzVk8SouvCcfShc+35A=;
	b=BJ7Je5ib8tan+yF+CDJ2L7EYaEkAz8hR9nw91q3OFbbfhD8QLuWoqNwbn32zk4tBRG/t
	 PBauBijvUn5Mbunk72R/2QsPniS1qqe7QNDtJqyrljVatDu6+tPM+CHlQ+qTYxd14TruY
	 k9Sths0EPAQVjIlwdqKnmAYvl54qAZO6bb5zI695d/KtSCnNNG/Ct0JidIMZMeVIgnX80
	 Lm9PIkkAQWOuC3SUXKLx3hyWe/tpoBVOQf1FvA3X78FTABIt/oqyKCv/fcLeVBIKYKHbU
	 cSqm5tW9lz9g04kOAvmiEejJ/seHGodDGG5+HeiGMeUuhz1FQPdDK8imSaZc91KV1mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DCy+jn/b";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A543606A686;
	Mon, 28 Dec 2026 06:53:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DCy+jn/b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 161C51F000DA;
	Mon, 28 Dec 2026 06:53:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798440795;
	bh=LR1yirpCrX55Q32ILK9IdnPLOzVk8SouvCcfShc+35A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=DCy+jn/b3F4DBKtkSBpzUIFxx0pBKTBhmJXK5cOgnyvUWpufbba+N0r78K/5IU/Xn
	 c4eBNZ/Yg1DamoD93uMbeD9+HzpuaY3Q4rUljSw814HmQs7SpEOE6V5K+FDld/MzY8
	 uzMcOFgOFpwyVgJYJcuRDq+T1DgJFSKoRfWK+7V9Onfh1jTTfxBJy3jBpKCHwxk0zr
	 IPrN8Hu0heAEMu1FSsCdiLQtifE2v4NiwOT8AlMBQsj/SQ1aTMn4AM/r+E0p4GF0Sx
	 5Q3x3j98PB9Du1Msz4hk8Sj/QidtdtDZyr22h5oeahLjXzBeUuPxIZ/d+XvhbvccpN
	 FJT1Xd6pedLfw==
Subject: Re: [PATCH net v9 3/4] net: openvswitch: annotate lockless user
 feature readers
From: netdev-bot+sashiko@kernel.org
To: houminxi@gmail.com
Cc: netdev@vger.kernel.org, aconole@ovn.org, davem@davemloft.net,
 dev@openvswitch.org, echaudron@ovn.org, edumazet@kernel.org, horms@kernel.org,
 i.maximets@ovn.org, i.maximets@redhat.com, jesse@nicira.com, jhs@mojatatu.com,
 kuba@kernel.org, linux-kselftest@vger.kernel.org, matttbe@kernel.org,
 pabeni@redhat.com, paulb@nvidia.com, shuah@kernel.org, stable@vger.kernel.org,
 tgraf@suug.ch, willemb@google.com, zoltan.kiss@citrix.com
Date: Mon, 28 Dec 2026 06:53:13 +0000
Message-ID: <179844079360.179043.10856449781100155673@kernel.org>
In-Reply-To: <20261224065246.3615325-4-houminxi@gmail.com>
References: <20261224065246.3615325-4-houminxi@gmail.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The new kernel-doc for `user_features` in `struct datapath`
  (net/openvswitch/datapath.h) says "Readers holding ovs_mutex use…

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but the lockless
  upcall paths read `dp->user_features` and then `dp->upcall_portids`…

--

net: openvswitch: annotate lockless user feature readers

This commit uses READ_ONCE() for three reads of dp->user_features that can
run without ovs_mutex, in output_userspace(), ovs_dp_process_packet() and
ovs_vport_get_upcall_portids(). It also documents the locking rule for
user_features and the meaning of the recirc sharing bit in the struct
datapath kernel-doc.

[ ... ]

> diff --git a/net/openvswitch/datapath.c b/net/openvswitch/datapath.c
> index 67bc2b0be82f8..579a707bc11b2 100644
> --- a/net/openvswitch/datapath.c
> +++ b/net/openvswitch/datapath.c
> @@ -269,7 +269,8 @@ void ovs_dp_process_packet(struct sk_buff *skb, struct sw_flow_key *key)
>  
>  		if (OVS_CB(skb)->upcall_pid)
>  			upcall.portid = OVS_CB(skb)->upcall_pid;
> -		else if (dp->user_features & OVS_DP_F_DISPATCH_UPCALL_PER_CPU)
> +		else if (READ_ONCE(dp->user_features) &
> +			 OVS_DP_F_DISPATCH_UPCALL_PER_CPU)
>  			upcall.portid =
>  			    ovs_dp_get_upcall_portid(dp, smp_processor_id());

[Severity: Low]
This is a pre-existing issue and was not introduced by this patch, but can
ovs_dp_process_packet() see OVS_DP_F_DISPATCH_UPCALL_PER_CPU set while
dp->upcall_portids still reads as NULL?

On the write side in net/openvswitch/datapath.c, the PID array is published
first and the flag is stored afterwards:

ovs_dp_change()
  ovs_dp_set_upcall_portids()
    rcu_assign_pointer(dp->upcall_portids, dp_nlsk_pids);
  ovs_dp_set_user_features()
    WRITE_ONCE(dp->user_features, features);

The store-release in rcu_assign_pointer() does not order the later
WRITE_ONCE() of the flag.

On the read side, only a control dependency links the two loads, and that
does not order one load against another:

ovs_dp_process_packet()
  READ_ONCE(dp->user_features)
  ovs_dp_get_upcall_portid()
    rcu_dereference(dp->upcall_portids)

Suppose OVS_DP_CMD_SET enables per-CPU dispatch and supplies the first
OVS_DP_ATTR_PER_CPU_PIDS on a live datapath. A weakly ordered CPU handling a
flow miss could then see the new flag with a NULL upcall_portids.

ovs_dp_get_upcall_portid() would return 0, and the upcall would be lost in
ovs_dp_upcall():

	if (upcall_info->portid == 0) {
		err = -ENOTCONN;
		goto err;
	}

On the flow miss path the skb is then freed. If an older PID array was
already installed, the stale array could be used instead.

output_userspace() in net/openvswitch/actions.c has the same flag-then-pointer
sequence for OVS_USERSPACE_ATTR_PID.

Would it make sense to use smp_store_release() for the flag in
ovs_dp_set_user_features(), paired with smp_load_acquire() in these two
per-CPU dispatch readers?

>  		else
> diff --git a/net/openvswitch/datapath.h b/net/openvswitch/datapath.h
> index 7a7afaeceee5e..beae706212ab3 100644
> --- a/net/openvswitch/datapath.h
> +++ b/net/openvswitch/datapath.h
> @@ -76,7 +76,11 @@ struct dp_nlsk_pids {
>   * ovs_mutex and RCU.
>   * @stats_percpu: Per-CPU datapath statistics.
>   * @net: Reference to net namespace.
> - * @user_features: Bitmap of enabled %OVS_DP_F_* features.
> + * @user_features: Bitmap of enabled %OVS_DP_F_* features. Written by
> + * ovs_dp_set_user_features() under ovs_mutex. Readers holding ovs_mutex use
> + * ordinary loads; lockless readers use READ_ONCE(). The

[Severity: Low]
This isn't a functional bug, but is the rule for user_features in struct
datapath worded too broadly?

ovs_vport_get_upcall_portids() in net/openvswitch/vport.c now uses
READ_ONCE() unconditionally:

	if (READ_ONCE(vport->dp->user_features) & OVS_DP_F_VPORT_PIDS)

That helper can be called with either ovs_mutex or rcu_read_lock held. One
path that reaches it with ovs_mutex held is:

ovs_vport_cmd_new()
  ovs_lock()
  ovs_vport_cmd_fill_info()
    ovs_vport_get_upcall_portids()

The READ_ONCE() is correct there and should stay, since the RCU-only callers
need it. The comment just doesn't cover helpers shared by both kinds of
caller.

Could it say something like "readers that may run without ovs_mutex use
READ_ONCE(); readers that always hold ovs_mutex may use ordinary loads"?

> + * %OVS_DP_F_TC_RECIRC_SHARING bit tracks this datapath's tc skb extension
> + * reference.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224065246.3615325-1-houminxi%40gmail.com
