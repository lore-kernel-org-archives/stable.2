Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798440794;
	b=DpMlVpsALsOwKlt3BbaoOMXkdPtKbURRubBSsbBM3qcDtAjRbKdQgLS0d6DqOn/oTTpj
	 9c+TyiAxHnOUtib5gqdh1aqbGMiUw3pTDTIpdOqtm8jSP3xlxrJUEOqOg9dL/MsEnLYAK
	 qgCOvwul3hgIazBLvrmkTKxIsS3lpdDMDkjlp+H2uIAoKpktgyYOh+OHbMXpnGdz0Z2Lf
	 XvwqWjYneKP4j5D8dbp1AkQ228sDFKmaA3d48STOV2n3KMNtfmQX8+BATMRq6GxbeSwzL
	 QlLj9GG10gYcq3tRgqehBf4Gqf4NDvf+P0kEVYgw1RrnVlbA1u87skCZBZdkI0SskcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798440794;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=i+2ePFI99ZzKEkpfCqiOb9UhTqRPXbQm1aGgUWVjyUM=;
	b=zbtI2+2lZTUdrGIJXbQO5EpdlED6zLf0Ml4b0MJmkVbR9YOXD4wLJqGkoTkV/rwgWbsd
	 SipzceJsDSZsVTOsT90TffPgjNNHaTqhq3ojL8Z155MspgG/1V4PyOE3Y0WWDeRvtATHl
	 +41dnI7HpVbon1lS4H+b+2Uy2MGIlWZEyv2neGQYdeXDecfRsLmXEhy2pOsXl4Hmai9RO
	 mxv9mJ/hrhi0l0ljwKy9d8LUeToMEzH6fFxKFTyhC3CuELkReIFC7q2BUiplGT9rM6zXP
	 2xp9GVPITC8pGKTs7ymUgkkwvV7LZVbzyA5Gc958KtHtRhVlbwSGQCca+Ps/QSf+bfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kaOrnPf2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33D7A606A31F;
	Mon, 28 Dec 2026 06:53:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kaOrnPf2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B0621F000D9;
	Mon, 28 Dec 2026 06:53:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798440793;
	bh=i+2ePFI99ZzKEkpfCqiOb9UhTqRPXbQm1aGgUWVjyUM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kaOrnPf24obbICV8nnHVD0OypNWHdF8X9NZd/FyyWaKjXN4d+4GhYZTcLKZ6CXJd+
	 3hpFlDcxAAt6yhUJso9zTSl8hRhrXo6kXu6+d1zkMeYxvXeN9pIIfTP6Ot4flEP+gg
	 OX8ykZkgV6YnAbr90WOc/4vUCAXQyTwJCbOT9q+2zBTBuDOdMtzKv0Goh2oGlpF8Wq
	 fjzap7jturekWsgi141H/logAEJu1mrjEdUafuzw73JVNKtpwJ+PioutNjqop27P+3
	 TYjqd0o8m+Bukfyz1P4lQ+vrT4cSTIUtlivFZieZrKhw7Z5uVQ209Byxwm8OhBcZYV
	 GriPJf0oOPzeg==
Subject: Re: [PATCH net v9 2/4] net: openvswitch: do not record user features
 when the change fails
From: netdev-bot+sashiko@kernel.org
To: houminxi@gmail.com
Cc: netdev@vger.kernel.org, aconole@ovn.org, davem@davemloft.net,
 dev@openvswitch.org, echaudron@ovn.org, edumazet@kernel.org, horms@kernel.org,
 i.maximets@ovn.org, i.maximets@redhat.com, jesse@nicira.com, jhs@mojatatu.com,
 kuba@kernel.org, linux-kselftest@vger.kernel.org, matttbe@kernel.org,
 pabeni@redhat.com, paulb@nvidia.com, shuah@kernel.org, stable@vger.kernel.org,
 tgraf@suug.ch, willemb@google.com, zoltan.kiss@citrix.com
Date: Mon, 28 Dec 2026 06:53:11 +0000
Message-ID: <179844079195.179043.6813652095622491876@kernel.org>
In-Reply-To: <20261224065246.3615325-3-houminxi@gmail.com>
References: <20261224065246.3615325-3-houminxi@gmail.com>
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

- [Low] The commit message does not state the user-visible impact of the
  bug it fixes, although the patch is tagged Cc: stable.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  ovs_dp_change() applies the masks cache resize to the live datapath…
- [Medium] This problem wasn't introduced by this patch, but
  OvsDatapath.create() in the OVS selftest utility ovs-dpctl.py enables…
- [Medium] This problem wasn't introduced by this patch, but nothing
  orders the publication of dp->upcall_portids against the…
- [Low] At this commit, dp->user_features is stored with WRITE_ONCE() in
  ovs_dp_set_user_features(), but three readers that can run under RCU…

--

net: openvswitch: do not record user features when the change fails

This commit moves the user_features update in ovs_dp_change() after the
per-CPU upcall port ID update, so a failed request no longer records the new
features. It adds ovs_dp_set_user_features(), which keeps the tc skb
extension static-key reference in sync with the recirc sharing bit. The
new_vport() failure path, the old-version OVS_DP_CMD_NEW reset path and
__dp_destroy() now use it as well.

Link: https://lore.kernel.org/netdev/998d522f-e61d-420f-9834-6bdcbaab1361@kernel.org/

> ovs_dp_change() used to record user features before updating per-CPU
> upcall port IDs. An empty per-cpu-pids attribute makes that update fail
> with -EINVAL, leaving TC_RECIRC_SHARING set without taking its tc skb
> extension reference.

[Severity: Low]
This isn't a bug in the code, but could the commit message also describe the
user-visible impact, given the Cc: stable tag?

After the failure described above, a later OVS_DP_CMD_SET that clears the
bit, or __dp_destroy(), calls tc_skb_ext_tc_disable() with no matching
enable. That either hits this check in static_key_dec_not_one() in
kernel/jump_label.c:

	if (WARN_ON_ONCE(v == 0))
		return true;

or drops a reference held by another datapath or a cls_flower filter.

The opposite direction isn't mentioned either. A failed request that clears
the bit on a datapath that had it leaks the reference, as do the new_vport()
failure and old-version reset paths, so the global key stays enabled.

OVS_DP_CMD_NEW and OVS_DP_CMD_SET use GENL_UNS_ADMIN_PERM, so namespaced
CAP_NET_ADMIN is enough to reach this, while the key is shared by the whole
host. Would it make sense to state that too?

> diff --git a/net/openvswitch/datapath.c b/net/openvswitch/datapath.c
> index 0454311377fbd..67bc2b0be82f8 100644
> --- a/net/openvswitch/datapath.c
> +++ b/net/openvswitch/datapath.c
> @@ -1712,6 +1712,31 @@ static struct datapath *lookup_datapath(struct net *net,
>  	return dp ? dp : ERR_PTR(-ENODEV);
>  }
>  
> +/* Called with ovs_mutex. Keeps the recirc sharing reference in sync. */
> +static void ovs_dp_set_user_features(struct datapath *dp, u32 features)
> +{
> +	bool now, was;
> +	u32 previous;
> +
> +	previous = dp->user_features;
> +	now = features & OVS_DP_F_TC_RECIRC_SHARING;
> +	was = previous & OVS_DP_F_TC_RECIRC_SHARING;
> +
> +	WRITE_ONCE(dp->user_features, features);

[Severity: Low]
This is a pre-existing issue, but should the lockless readers of
dp->user_features use READ_ONCE() to pair with this WRITE_ONCE()?

At this commit, three readers that can run under RCU without ovs_mutex still
use plain loads:

  net/openvswitch/datapath.c:ovs_dp_process_packet()
	else if (dp->user_features & OVS_DP_F_DISPATCH_UPCALL_PER_CPU)

  net/openvswitch/actions.c:output_userspace()
	else if (dp->user_features &
		 OVS_DP_F_DISPATCH_UPCALL_PER_CPU)

  net/openvswitch/vport.c:ovs_vport_get_upcall_portids()
	if (vport->dp->user_features & OVS_DP_F_VPORT_PIDS)

KCSAN can report these when OVS_DP_CMD_SET or the old-version
OVS_DP_CMD_NEW reset runs concurrently with them. The store now done from
__dp_destroy() on a still-published datapath is one more concurrent writer.

The race looks benign, since each reader does a single aligned u32 load and
tests one bit.

The later patch "net: openvswitch: annotate lockless user feature readers"
in this series converts all three readers to READ_ONCE().

> +
> +	if (now && !was)
> +		tc_skb_ext_tc_enable();
> +	else if (!now && was)
> +		tc_skb_ext_tc_disable();
> +}

[ ... ]

> @@ -1809,9 +1834,7 @@ static int ovs_dp_change(struct datapath *dp, struct nlattr *a[])
>  			return err;
>  	}
>  

[Severity: Medium]
This isn't a bug introduced by this patch, but can a failed OVS_DP_CMD_SET
still leave the masks cache size changed?

Just above this point, ovs_dp_change() resizes the cache on the live
datapath:

	err = ovs_flow_tbl_masks_cache_resize(&dp->table, cache_size);

and ovs_flow_tbl_masks_cache_resize() in net/openvswitch/flow_table.c
publishes the result immediately:

	rcu_assign_pointer(table->mask_cache, new);

Consider a request that carries:

  - a valid new OVS_DP_ATTR_MASKS_CACHE_SIZE
  - OVS_DP_F_DISPATCH_UPCALL_PER_CPU in OVS_DP_ATTR_USER_FEATURES
  - an empty or misaligned OVS_DP_ATTR_PER_CPU_PIDS

ovs_dp_set_upcall_portids() then returns -EINVAL (or -ENOMEM if its kmalloc
fails), and ovs_dp_change() returns the error without undoing the resize.
ovs_dp_cmd_set() goes to err_unlock_free, so no notification is sent.

Userspace sees a failed request while the new cache size stays in effect.
Could the steps that can fail be completed before the resize is published,
or the resize be rolled back on error?

> -	dp->user_features = user_features;
> -
> -	if (dp->user_features & OVS_DP_F_DISPATCH_UPCALL_PER_CPU &&
> +	if (user_features & OVS_DP_F_DISPATCH_UPCALL_PER_CPU &&
>  	    a[OVS_DP_ATTR_PER_CPU_PIDS]) {

[Severity: Medium]
This is a pre-existing issue in the selftest tool rather than in this patch,
but does ovs-dpctl.py add-dp ever reach this branch?

OvsDatapath.create() in
tools/testing/selftests/net/openvswitch/ovs-dpctl.py enables
OVS_DP_F_DISPATCH_UPCALL_PER_CPU by default, but sends the PID array under a
different attribute:

	msg["attrs"].append(["OVS_DP_ATTR_UPCALL_PID", procarray])

Documentation/netlink/specs/ovs_datapath.yaml defines upcall-pid as a scalar
u32, separate from the per-cpu-pids array. Datapaths created this way have
the dispatch bit set, but ovs_dp_set_upcall_portids() is never called and no
per-CPU PID array is installed.

Should create() send OVS_DP_ATTR_PER_CPU_PIDS instead?

The later patch "selftests/net/openvswitch: check that a failed set keeps
the features" in this series adds OvsDatapath.set(), which does send
OVS_DP_ATTR_PER_CPU_PIDS and covers this path. The attribute used in
create() is still unchanged at the end of the series.

>  		/* Upcall Netlink Port IDs have been updated */
>  		err = ovs_dp_set_upcall_portids(dp,
> @@ -1820,12 +1843,7 @@ static int ovs_dp_change(struct datapath *dp, struct nlattr *a[])
>  			return err;
>  	}
>  
> -	if ((dp->user_features & OVS_DP_F_TC_RECIRC_SHARING) &&
> -	    !(old_features & OVS_DP_F_TC_RECIRC_SHARING))
> -		tc_skb_ext_tc_enable();
> -	else if (!(dp->user_features & OVS_DP_F_TC_RECIRC_SHARING) &&
> -		 (old_features & OVS_DP_F_TC_RECIRC_SHARING))
> -		tc_skb_ext_tc_disable();
> +	ovs_dp_set_user_features(dp, user_features);

[Severity: Medium]
This is a pre-existing issue, but is anything ordering the
dp->upcall_portids update against the OVS_DP_F_DISPATCH_UPCALL_PER_CPU bit
stored here?

The old code stored the feature bit before installing the port IDs, so the
new order narrows the window. On a weakly ordered CPU it still looks
possible for a reader to see the new bit with the old pointer when
OVS_DP_CMD_SET newly enables per-CPU dispatch on a live datapath:

CPU1
ovs_dp_change()
   ovs_dp_set_upcall_portids()
      rcu_assign_pointer(dp->upcall_portids, dp_nlsk_pids);
   ovs_dp_set_user_features()
      WRITE_ONCE(dp->user_features, features);

CPU2
ovs_dp_process_packet() or output_userspace()
   tests dp->user_features & OVS_DP_F_DISPATCH_UPCALL_PER_CPU
   ovs_dp_get_upcall_portid()
      dp_nlsk_pids = rcu_dereference(dp->upcall_portids);

The release in rcu_assign_pointer() only orders earlier stores, and
WRITE_ONCE() adds no ordering. On the reader side, the control dependency
does not order the two loads.

If CPU2 sees the bit set but upcall_portids still NULL,
ovs_dp_get_upcall_portid() returns 0 and ovs_dp_upcall() drops the upcall:

	if (upcall_info->portid == 0) {
		err = -ENOTCONN;
		goto err;
	}

If it sees a stale array instead, the upcall goes to an old port ID.

Would smp_store_release() on user_features, paired with smp_load_acquire()
in the two packet-path readers, close this? The later patch "net:
openvswitch: annotate lockless user feature readers" adds only READ_ONCE(),
so the gap remains at the end of the series.

>  
>  	return 0;
>  }

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224065246.3615325-1-houminxi%40gmail.com
