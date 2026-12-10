Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=149.28.215.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919479;
	b=dCAWrnZKvxcSlpfMxfNc6i7tf9VffJwmnHgUOwKey69FSWLzy8Ui4uljqjGldfnxM1Zt
	 g2on0LP0yi1ZI/XI8mEDBudqs+6mMWGojjQLPIzbf3F6O7ylgGjbfQfBQ1kvY44zxnA2p
	 NiDXwmjYElKpfwLox4kGVEnwLnI/BeQN8bKZM7pHEXPM96ig7x5CW3u2ldV6+1xQCP3oF
	 tJcLHBfZKek9sxSpY5yipk4YjRuFsdwS3FEeLOY/xeJI6lgitXDQfexNatPQqG7ywHx8t
	 F28mkTy73lwfjkYAHj2Ug+atUQqP8yMeLF8lBxI9FmJ9ro2gv1P6B2/BT6hg129uoiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919479;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=6xIiOvaiQ1Zl3fPoqPgirDvlX6M2n556aNumI52IE7o=;
	b=Q9M6YX2qFtXGNhtDQHxlbCe5tK0OCJDEUCcBghT9GEeSgp7QroktvJznbeGjRBYraapq
	 V0GVF2LDZXR4Y1FiCL49/6OS0sjESc/XiAhGvxo7MQwMyjsknkqwk9NUzTGkgxJ+9Y7pk
	 5K181QfGy3PhZ8phvEheveGMypBuZRNGJRSiMydgggxxobmX/5MGPYTAXTUlHTpckV1cs
	 P4Ku5h1yF8WxfUwOd7iCwIVe8nzlXjJK+R/ZOszlcwkrcP8O+gVbxihPt58a7UUOyvd1F
	 bqqGG5KjKviH7z8jRiVdJdCZEnGjWyBiVkCP9sh/A4QYBdHQrsnCrPiXLM2i5MFsOMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ovn.org;
	spf=pass smtp.mailfrom=fe-bounces.ovn.org;
	dkim=pass header.d=ovn.org header.i=@ovn.org header.a=rsa-sha256 header.s=fe-13eddc7e57 header.b=P7G9lNtf;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=R6i+f+KJ;
	arc=none smtp.remote-ip=149.28.215.223
Received: from smtp.forwardemail.net (smtp.forwardemail.net [149.28.215.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30AFF606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30AFF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ovn.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.ovn.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ovn.org header.i=@ovn.org header.a=rsa-sha256 header.s=fe-13eddc7e57 header.b=P7G9lNtf;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=R6i+f+KJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ovn.org;
 h=Content-Type: MIME-Version: Message-ID: Date: References: In-Reply-To:
 Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt;
 s=fe-13eddc7e57; t=1796919471;
 bh=6xIiOvaiQ1Zl3fPoqPgirDvlX6M2n556aNumI52IE7o=;
 b=P7G9lNtfh1rb7q8713FAy0YwUPGQjzGMJVkJyABCB7gK/TTDvXPGxUy4SMTE/xFmGlRUnxlOk
 pSMwL6bwTxLuuo5P0uFoXwAhYcF71u6/h6ps+n/Oh6WtdhzGvtUXPCAvRRc1ptUpVlRyNXZv3b7
 6cbcXbCTdyZvQWQgZqmq7n0=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Type: MIME-Version: Message-ID: Date: References: In-Reply-To:
 Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt;
 s=default; t=1796919471; bh=6xIiOvaiQ1Zl3fPoqPgirDvlX6M2n556aNumI52IE7o=;
 b=R6i+f+KJSqCdzFC+DrizuuH5EdHqPdY4BAnmo/PaY6PoEqA+6FCqAI5dMyRPbdnFzuUCGqZM9
 tVN5jrgZ3qlCpFs55868MzHsS/mK0yojqQ/6gceG+QdZJPC4Q10RbHywp/r5mghb7BUN49qqiir
 syPTR0YoE2l10NTB3kPbnrU=
CFBL-Feedback-ID: 6b1ad0ae5a5b500e247cecdb:3cf50e41b1ee30dbf4283c49cfb8adf5
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b1ad0ae5a5b500e247cecdb
X-Forward-Email-Sender: rfc822; aconole@ovn.org, smtp.forwardemail.net,
 149.28.215.223
X-Forward-Email-Version: 2.19.50
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Aaron Conole <aconole@ovn.org>
To: Minxi Hou via dev <ovs-dev@openvswitch.org>
Cc: netdev@vger.kernel.org,  Minxi Hou <houminxi@gmail.com>,
  aconole@redhat.com,  davem@davemloft.net,  dev@openvswitch.org,
  echaudro@redhat.com,  edumazet@kernel.org,  horms@kernel.org,
  i.maximets@ovn.org,  i.maximets@redhat.com,  jhs@mojatatu.com,
  kuba@kernel.org,  linux-kselftest@vger.kernel.org,  matttbe@kernel.org,
  netdev-bot+sashiko@kernel.org,  pabeni@redhat.com,  shuah@kernel.org,
  stable@vger.kernel.org,  willemb@google.com
Subject: Re: [ovs-dev] [PATCH net v7 2/3] net: openvswitch: do not record
 user features when the change fails
In-Reply-To: <20261127173039.ovs-features-v7-3-houminxi@gmail.com> (Minxi Hou
	via dev's message of "Fri, 27 Nov 2026 12:43:14 -0500")
References: <20261127173039.ovs-features-v7-1-houminxi@gmail.com>
	<20261127173039.ovs-features-v7-3-houminxi@gmail.com>
Date: Thu, 10 Dec 2026 11:17:48 -0500
Message-ID: <87qzfp9kk3.fsf@bytheb.org>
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

Minxi Hou via dev <ovs-dev@openvswitch.org> writes:

> ovs_dp_change() stores the new features in dp->user_features before it
> updates the per-cpu upcall port IDs, and that update fails when the
> per-cpu-pids attribute is empty or its length is not a multiple of four.
> The update runs only when the same request also sets
> OVS_DP_F_DISPATCH_UPCALL_PER_CPU, which is what user space that wants
> per-cpu upcalls sends.

Cut ", which is what user space that wants per-cpu upcalls sends"

> The request returns -EINVAL with the new features already recorded, while
> the code that enables or disables the tc skb extension key never ran.
>
> The datapath then claims TC_RECIRC_SHARING without holding the reference
> the bit stands for. A later request that clears the bit drops a
> reference that was never taken, and a datapath destroyed with the bit
> clear never drops the one it did take. The key is shared with the other
> users of recirc sharing, so the count can reach zero while one of them
> still reads it, and a disable on a count of zero warns from
> static_key_dec_not_one(), which panics a host that runs with
> panic_on_warn.
>
> The request only needs CAP_NET_ADMIN, which a user namespace that owns a
> network namespace provides. datapath_policy has no entry for
> OVS_DP_ATTR_PER_CPU_PIDS and the operation skips strict validation, so an
> empty attribute reaches the check that fails.
>
> Record the features last, in one setter that also takes and drops the
> reference, and use it from every place that changes or clears the bit.
> Two of those places leaked a reference: a datapath that fails after
> ovs_dp_change() enabled the key was freed without a disable, and
> ovs_dp_reset_user_features() cleared the bit without one. The reset runs
> when an outdated user space instance sends OVS_DP_CMD_NEW for a name that
> already exists. Clearing the bit there drops this datapath's reference to
> a kernel wide key. Other holders keep the key enabled, so this datapath's
> packets keep using the tc skb extension; what was lost is the reference,
> and the count no longer matches the number of holders.

This is way too long.  I think everything from "Clearing the bit..." to
"number of holders." can be snipped out as just restating stuff.

"The reset runs when an outdate user space instance..." sentence is
kindof restating existing comments in the code.

> __dp_destroy() clears the bit before the ports are detached and before the
> datapath leaves the list, so an upcall can still be reading the other bits
> from the receive path, and the clear goes through the same setter.

Maybe just rewrite as:

__dp_destroy() clears the bit such that a simultaneous upcall can still
read the relevant bits while the clear goes through the same setter.

> Reported-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
> Link:
> https://lore.kernel.org/netdev/998d522f-e61d-420f-9834-6bdcbaab1361@kernel.org/
> Fixes: 35d39fecbc24 ("net/sched: Enable tc skb ext allocation on chain
> miss only when needed")
> Cc: stable@vger.kernel.org
> Signed-off-by: Minxi Hou <houminxi@gmail.com>

Overall, this commit message is very long and parts of it look restated from
other parts:

  - CAP_NET_ADMIN paragraph looks mostly lifted from 1/3
  - "__dp_destroy() clears the bit..." gets restated 3 times in the code

Please try to adjust your hermes setup to limit the verbosity it
produces, otherwise it makes reading it much more like an exercise in
avoiding intellectual DoS.

> ---
>
> v7: two corrections from Sashiko.
>
> The commit message said that after the reset the datapath's packets no
> longer share the tc skb extension. The key is kernel wide: clearing the bit
> drops this datapath's reference, and other holders keep the key enabled, so
> the packet path is unaffected and the loss is the reference itself.
>
> The comment on ovs_dp_set_user_features() claimed the WRITE_ONCE() covers
> every lockless reader. Only this helper and queue_userspace_packet() are
> marked; ovs_dp_process_packet(), output_userspace() and
> ovs_vport_get_upcall_portids() still use a plain load on an aligned u32 and
> test one bit. The comment and the @user_features kernel-doc now say that.
>
>  net/openvswitch/datapath.c | 56 +++++++++++++++++++++++++++++---------
>  net/openvswitch/datapath.h | 10 ++++++-
>  2 files changed, 52 insertions(+), 14 deletions(-)
>
> diff --git a/net/openvswitch/datapath.c b/net/openvswitch/datapath.c
> index 8124b298c75f..b463031643b3 100644
> --- a/net/openvswitch/datapath.c
> +++ b/net/openvswitch/datapath.c
> @@ -1712,6 +1712,38 @@ static struct datapath *lookup_datapath(struct net *net,
>  	return dp ? dp : ERR_PTR(-ENODEV);
>  }
>  
> +/* Called with ovs_mutex, which every writer holds. The store is a single
> + * WRITE_ONCE() because the field is read without a lock from the packet path;
> + * this helper reads it with READ_ONCE() for the same reason. Readers that
> + * still use a plain load -- ovs_dp_process_packet(), output_userspace() and
> + * ovs_vport_get_upcall_portids() -- read the u32 once and test one bit, so
> + * they are not marked here. The store happens before the reference is taken
> + * or dropped, the order ovs_dp_change() used.
> + */

/* Called with ovs_mutex.
 *
 * Keep the %OVS_DP_F_TC_RECIR_SHARING bit and the tc skb extension
 * reference.  WRITE_ONCE() because the packet path reads the field
 * without the lock, and READ_ONCE() for the same reason.
 */

> +static void ovs_dp_set_user_features(struct datapath *dp, u32 features)
> +{
> +	u32 previous = READ_ONCE(dp->user_features);
> +	bool was = previous & OVS_DP_F_TC_RECIRC_SHARING;
> +	bool now = features & OVS_DP_F_TC_RECIRC_SHARING;
> +
> +	WRITE_ONCE(dp->user_features, features);
> +
> +	if (now && !was)
> +		tc_skb_ext_tc_enable();
> +	else if (!now && was)
> +		tc_skb_ext_tc_disable();
> +}
> +
> +/* Give up the reference for the recirc bit without touching the other bits, so
> + * an upcall that is reading them keeps seeing what it saw.
> + */

I'd drop this comment.  It's pretty obvious from the function name.

> +static void ovs_dp_clear_recirc_sharing(struct datapath *dp)
> +{
> +	u32 features = READ_ONCE(dp->user_features);
> +
> +	ovs_dp_set_user_features(dp, features & ~OVS_DP_F_TC_RECIRC_SHARING);
> +}
> +
>  static void ovs_dp_reset_user_features(struct sk_buff *skb,
>  				       struct genl_info *info)
>  {
> @@ -1724,7 +1756,7 @@ static void ovs_dp_reset_user_features(struct sk_buff *skb,
>  
>  	pr_warn("%s: Dropping previously announced user features\n",
>  		ovs_dp_name(dp));
> -	dp->user_features = 0;
> +	ovs_dp_set_user_features(dp, 0);
>  }
>  
>  static int ovs_dp_set_upcall_portids(struct datapath *dp,
> @@ -1781,7 +1813,7 @@ u32 ovs_dp_get_upcall_portid(const struct datapath *dp, uint32_t cpu_id)
>  
>  static int ovs_dp_change(struct datapath *dp, struct nlattr *a[])
>  {
> -	u32 user_features = 0, old_features = dp->user_features;
> +	u32 user_features = 0;
>  	int err;
>  
>  	if (a[OVS_DP_ATTR_USER_FEATURES]) {
> @@ -1809,9 +1841,7 @@ static int ovs_dp_change(struct datapath *dp, struct nlattr *a[])
>  			return err;
>  	}
>  
> -	dp->user_features = user_features;
> -
> -	if (dp->user_features & OVS_DP_F_DISPATCH_UPCALL_PER_CPU &&
> +	if (user_features & OVS_DP_F_DISPATCH_UPCALL_PER_CPU &&
>  	    a[OVS_DP_ATTR_PER_CPU_PIDS]) {
>  		/* Upcall Netlink Port IDs have been updated */
>  		err = ovs_dp_set_upcall_portids(dp,
> @@ -1820,12 +1850,7 @@ static int ovs_dp_change(struct datapath *dp, struct nlattr *a[])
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
>  
>  	return 0;
>  }
> @@ -1947,6 +1972,8 @@ static int ovs_dp_cmd_new(struct sk_buff *skb, struct genl_info *info)
>  err_destroy_portids:
>  	kfree(rcu_dereference_raw(dp->upcall_portids));
>  err_unlock_and_destroy_meters:
> +	/* The datapath is freed here and never reaches __dp_destroy(). */
> +	ovs_dp_clear_recirc_sharing(dp);
>  	ovs_unlock();
>  	ovs_meters_exit(dp);
>  err_destroy_ports:
> @@ -1969,8 +1996,11 @@ static void __dp_destroy(struct datapath *dp)
>  	struct flow_table *table = &dp->table;
>  	int i;
>  
> -	if (dp->user_features & OVS_DP_F_TC_RECIRC_SHARING)
> -		tc_skb_ext_tc_disable();
> +	/* Only the recirc bit goes here. The datapath is still on the list and
> +	 * its ports are still attached, so an upcall can be reading the other
> +	 * bits from the receive path while this runs.
> +	 */

Shrink it:

 /* Clear only the recirc bit: the datapath is still on the list with
  * its ports attached, and an upcall can still read other bits.
  */

> +	ovs_dp_clear_recirc_sharing(dp);
>  
>  	for (i = 0; i < DP_VPORT_HASH_BUCKETS; i++) {
>  		struct vport *vport;
> diff --git a/net/openvswitch/datapath.h b/net/openvswitch/datapath.h
> index 7a7afaeceee5..b041a95b203f 100644
> --- a/net/openvswitch/datapath.h
> +++ b/net/openvswitch/datapath.h
> @@ -76,7 +76,15 @@ struct dp_nlsk_pids {
>   * ovs_mutex and RCU.
>   * @stats_percpu: Per-CPU datapath statistics.
>   * @net: Reference to net namespace.
> - * @user_features: Bitmap of enabled %OVS_DP_F_* features.
> + * @user_features: Bitmap of enabled %OVS_DP_F_* features.  A datapath
> + * that has %OVS_DP_F_TC_RECIRC_SHARING set holds one reference to the tc
> + * skb extension, so this is a reference count on a kernel wide key rather
> + * than a switch for the datapath's own packet path: the bit can be cleared
> + * while the key stays enabled for other holders.
> + * ovs_dp_set_user_features() keeps the bit and the reference in step, and
> + * every change goes through it with ovs_mutex held.  ovs_dp_change() calls
> + * it after the per-cpu pid update, which can fail, so a request that fails
> + * leaves the features alone.

Way too much details here.  Maybe just:

  * @user_features: Bitmap of enabled %OVS_DP_F_* features.  Written
  * only by ovs_dp_set_user_features() under ovs_mutex(), which keeps
  * relevant feature bits sync'd.  READ_ONCE() locklessly from the
  * packet path.
    
That's still a lot, but just gives the details needed.

>   * @max_headroom: The maximum headroom of all vports in this datapath; it will
>   * be used by all the internal vports in this dp.
>   * @meter_tbl: Meter table.
