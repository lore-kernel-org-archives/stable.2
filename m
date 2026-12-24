Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798072284;
	b=tmXkJv03NCobsmAUwbfKEcyu12O9yH7CZeRIVxHemlFXgyMkJ/7ntkZsxv7SGZD2Tr1s
	 770MY6ACDf26PLun2XhccdLJFo0os8h2PeArDAow+/9pCO9/xMz1GeGFKA8XrHX75jO+v
	 Y1TlfE52Qrv4qM3/xefeo1i2IGVIA7zb+mqn1b/rIA/GcofO6RHiungFZUmXlNIVBeQOS
	 S6iQIqR93Mrf06EtpE33BWPatxkxyYyphFRFph/ios5ZJBPEtbiYBu+57PyYSuq5VR32E
	 jWKoWzVKsxxUvPLo8LBUbEtP5NtuQFkVgy6XWq6tVbxkpkYVIMOmECFyZBLlO7n6u+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798072284;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=vTC4gfe+9s8D9gOiZhRQQ1fgIEOu/ug3v/3to65JLHY=;
	b=UhwVqSLMrpzTNf3MKu6k9U5E0CjKbHyMwEmXSk0d/Y/ifUvfqlJQ6TFwRHg/P6XAx2RW
	 uQbxk0vq8gGKxH1Twgh4x3WsEeNLHy9hbTPhmxpZ1FPDJFgQG1Qr1ERD0THW6O/XBFO5r
	 MV3yVW6sJLzu7geUrpWIy5DbpTvwJPhbHylQ36jqDSyrpPGH5c9hDofoJKBEKNXUv+Wfh
	 Pm3g5xFXrqnK7JTs545+NQdsxaWQ9YYksBwvr01n1Eesj03bcLEI+TEbhwe97Zz3+dGsX
	 5fk7r4GEueZpHmAq+VNtw4YeLDXi1WUluPEjqDJmGV68xcaoOVaoP5IZFfgvk2slKtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jrqIFaVO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CAB7606A31A;
	Thu, 24 Dec 2026 00:31:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jrqIFaVO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 582051F000D9;
	Thu, 24 Dec 2026 00:31:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798072283;
	bh=vTC4gfe+9s8D9gOiZhRQQ1fgIEOu/ug3v/3to65JLHY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jrqIFaVOmwhxYXMBTYVEtKHBBS6C5wxnobL4d1m4Kf5JmodQbfOsEk5m+WVSHK47R
	 nYWfVfUbj9T2RYBvDcsTlTPk4cdcaVXLCjQcVdf9X4h2yrcQeOD9h7w9FwHo4M2k0G
	 sluHyLddR2xKbtb57tG3hAAYfm08EJkr0Ad1HCo2lXzcbH4KvmsRHSLSAMmQ7K0j//
	 JdHM3fcQjrsvriM8tRPeViLKIa/xU2dY3sP+HK0a6B3rKQVGZA5SS4bSuWZYimx4Tz
	 uErjLRjoClBcJTFO0lDbXp6ap6wvbGktZe5mJgd6jtq3OLzR2jUbORepdR2lbxmcs9
	 EHlWSmDpcxiVw==
Subject: Re: [PATCH net] net: failover: Use rtnl_dereference() in
 failover_unregister()
From: netdev-bot+sashiko@kernel.org
To: runyu.xiao@seu.edu.cn
Cc: sridhar.samudrala@intel.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, jianhao.xu@seu.edu.cn,
 stable@vger.kernel.org
Date: Thu, 24 Dec 2026 00:31:22 +0000
Message-ID: <179807228290.179043.4274303177981612369@kernel.org>
In-Reply-To: <20261220103048.4084875-1-runyu.xiao@seu.edu.cn>
References: <20261220103048.4084875-1-runyu.xiao@seu.edu.cn>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.
- [Low] The test evidence in the commit message depends on a fix that has
  not been submitted, for a real bug in a different file.

Pre-existing issues:
- [Low] The kernel-doc for the exported failover_unregister()
  (net/core/failover.c:275-281) has no Context: line saying RTNL must be…

--

net: failover: Use rtnl_dereference() in failover_unregister()

This patch changes failover_unregister() to read failover->failover_dev
with rtnl_dereference() instead of rcu_dereference(). Callers already hold
RTNL and do not take rcu_read_lock(). The goal is to fix a suspicious RCU
usage warning under CONFIG_PROVE_RCU when a virtio-net failover device is
unbound.

> This issue was found by a static analysis tool and reproduced at runtime
> in QEMU on x86_64 7.4.0-rc6 with CONFIG_PROVE_LOCKING=y,
> CONFIG_PROVE_RCU=y, and -device virtio-net-pci,failover=on (with
> net_failover's stats_lock initialized so lockdep remained active).

[Severity: Low]
The test results here depend on a local change that is not part of this
submission.

nfo_info->stats_lock in struct net_failover_info is never initialized. In
drivers/net/net_failover.c, the only references to it are in
net_failover_get_stats():

	spin_lock(&nfo_info->stats_lock);
	...
	spin_unlock(&nfo_info->stats_lock);

net_failover_create() has no spin_lock_init() for it.

On an unmodified tree, the first stats read already happens at netdev
registration. Lockdep then sees an uninitialized lock and calls
debug_locks_off(), and every later RCU_LOCKDEP_WARN() check stays silent.
So neither the before nor the after result can be reproduced as described.

Could the stats_lock initialization be sent as its own fix, ideally ahead
of this patch, so the test evidence behind the stable request can be
checked?

> diff --git a/net/core/failover.c b/net/core/failover.c
> index 4c3894a02cb71..2ede35790e709 100644
> --- a/net/core/failover.c
> +++ b/net/core/failover.c
> @@ -283,7 +283,7 @@ void failover_unregister(struct failover *failover)

[Severity: Low]
This is a pre-existing issue and was not introduced by this patch.

The kernel-doc for the exported failover_unregister() in
net/core/failover.c has no Context: line saying that RTNL must be held.

failover_register() has the opposite requirement. It takes rtnl_lock()
itself through failover_existing_slave_register(), so it must be called
without RTNL. Neither kernel-doc block mentions this difference.

Would it be worth documenting the locking requirements of both functions?
This is documentation only. The single caller, net_failover_destroy(),
holds RTNL at the call, and rtnl_dereference() now checks that under
lockdep.

>  {
>  	struct net_device *failover_dev;
>  
> -	failover_dev = rcu_dereference(failover->failover_dev);
> +	failover_dev = rtnl_dereference(failover->failover_dev);

[Severity: High]
Is this fix complete for the unbind path described in the commit message?

The only caller of failover_unregister() is net_failover_destroy() in
drivers/net/net_failover.c. It reads failover->failover_dev the same
unprotected way, before taking RTNL and without rcu_read_lock():

drivers/net/net_failover.c:net_failover_destroy() {
    ...
	failover_dev = rcu_dereference(failover->failover_dev);
	nfo_info = netdev_priv(failover_dev);

	netif_device_detach(failover_dev);

	rtnl_lock();
    ...
	failover_unregister(failover);
    ...
}

This code runs on virtio-pci unbind:

virtnet_remove()->net_failover_destroy()

It also runs from the virtnet_probe() error path.

RCU_LOCKDEP_WARN() keeps a separate __warned flag for each call site.
lockdep_rcu_suspicious() only prints a warning and does not turn off
debug_locks.

With CONFIG_PROVE_RCU=y, wouldn't this site still emit "WARNING:
suspicious RCU usage", before failover_unregister() is even reached?

That seems to contradict the commit message:

  "completed with zero RCU or lockdep warnings (debug_locks=1) after
  applying it"

Copying the same one-line change there would not help, because RTNL is not
held yet at that point and rtnl_dereference() would also warn.

Could that read move under rtnl_lock(), or use
rcu_dereference_protected(..., 1) or rcu_access_pointer(), since the
caller owns the failover instance?

>  
>  	netdev_info(failover_dev, "failover master:%s unregistered\n",
>  		    failover_dev->name);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220103048.4084875-1-runyu.xiao%40seu.edu.cn
