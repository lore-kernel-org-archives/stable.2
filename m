Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797149315;
	b=ipwmVNDdGij2TOlpTkJgbc7xQ8B0UYI8AKdPS0PlUmMA05ud5RF4OcP6vBwyythoHNSG
	 eOyvvUVnO0GhRxTUMuzuL8UJq5gskiikPJUMFSVf1GtgSLn1b66zKWfI1g6Dz1l1/g4uc
	 2U7Vc2sZAFygpzCpTiqMimKtjtEWOWj/r8NLWeg/D6XtKHJXdw9TZcrLJ2jj1WbvqpVNm
	 NUQE+9csm1xwV93fJqG+9R5WSxZZ2wEg+/VplsMJYuXYYmwRHTuHgFwt2q8mg31x50sk8
	 eg1uDfmflBy6daOFCgNsbszIBsvDp6myZ842m+eUm3QOfc4BermXVJ5edrwe4W4/y3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797149315;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=caCMGN46E6u/VDY3wMGP6l9oMGh9PqBrkzfaneeMZ5E=;
	b=gBygd/ffA3vGy29z/aLzdyJ1VzWXor4AvQYSLFRYXvbOjH8/z72uyKltCsSG7dBizdUR
	 R8UBuK+xz15Aje0LhzHokj/gVjD91kdIAREP3hevFCJ8+BfMW9hu68BJSJX2mu6F1MYrO
	 Om4OusAzsiKaUbYSezbFZcWM3/31pcvFSdaUp3B1sMxa30dMEe9uyy87dcvvMT5QoHOEe
	 1VVqnKFQalCj3+yvsVKgPfRgfxMr16MGLf/QYRn8qc3ihL5qf2SDvL1A+SyP/kw5k0We9
	 TWa/bn/PctBUAS2XZC1R7RPrYIu6W58sjR8oSRhnrHKJa0Gk9/rrzPhCVM9LgbUjPZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FpKWW1ei;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D326606A31D;
	Sun, 13 Dec 2026 08:08:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FpKWW1ei
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2CCF1F01562;
	Sun, 13 Dec 2026 08:08:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797149314;
	bh=caCMGN46E6u/VDY3wMGP6l9oMGh9PqBrkzfaneeMZ5E=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FpKWW1eiuBgQKlhYRU66w44cSToNyWI6sAOi50afqaAcL1iieerEhyMGiGAH19Jgl
	 SFIdtgIlgfRVhKK4B+ecu9FwJSx6xnuFMDgbEhTrMnEPUDejENkOq988UpJOGCUWiM
	 IsxrX2AB51kcumuXHhaL6G5r48p0sD3R+wXH39L/V9zDnae4irmeLwSjn7VlOT57YE
	 TWnC6ounH5yC4P0wvQBEc/zjFPZvMdS0QHSaDUR13MkEmbYDfKXBOBuJ6Yzy2IqW5h
	 lIYeN2EHT9VRa5ZQDbNIycSqeOT4U7+cRWGVDEo6j1p81HeLLMWiqHdD5d01DRT/j+
	 yPcZiWhxKYXYg==
Subject: Re: [PATCH net] net: re-notify tx_queue_len when a qdisc resize is
 rolled back
From: netdev-bot+sashiko@kernel.org
To: jhs@mojatatu.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 tariqt@nvidia.com, eranbe@nvidia.com, jiri@resnulli.us, adrianox@gmail.com,
 stable@vger.kernel.org
Date: Sun, 13 Dec 2026 08:08:33 +0000
Message-ID: <179714931335.3136.17764672995718412632@kernel.org>
In-Reply-To: <CORE-ATNO.v2.r0.20261209023921-1@mojatatu.com>
References: <CORE-ATNO.v2.r0.20261209023921-1@mojatatu.com>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The rollback notification in `netif_change_tx_queue_len()`
  (net/core/dev.c:10237) ignores its return value.
- [Low] The re-notification is added on the shared `err_rollback` label
  in `netif_change_tx_queue_len()` (net/core/dev.c), so it fires on both…

--

net: re-notify tx_queue_len when a qdisc resize is rolled back

This patch fires NETDEV_CHANGE_TX_QUEUE_LEN again from the err_rollback
path of netif_change_tx_queue_len(), after dev->tx_queue_len has been
restored. The goal is that tun, macvtap, ipvtap and rtnetlink listeners
pick up the original length again when dev_qdisc_change_tx_queue_len()
fails.

Link: https://lore.kernel.org/netdev/20260928142233.1131459-1-adrianox@gmail.com/

> diff --git a/net/core/dev.c b/net/core/dev.c
> index 3202166848563..fbc20d530a8c1 100644
> --- a/net/core/dev.c
> +++ b/net/core/dev.c
> @@ -10234,6 +10234,7 @@ int netif_change_tx_queue_len(struct net_device *dev, unsigned long new_len)
>  err_rollback:
>  	netdev_err(dev, "refused to change device tx_queue_len\n");
>  	WRITE_ONCE(dev->tx_queue_len, orig_len);
> +	call_netdevice_notifiers(NETDEV_CHANGE_TX_QUEUE_LEN, dev);

[Severity: Low]
The subject says the re-notify happens "when a qdisc resize is rolled
back". However, both failure paths in netif_change_tx_queue_len() use the
err_rollback label:

    res = call_netdevice_notifiers(NETDEV_CHANGE_TX_QUEUE_LEN, dev);
    res = notifier_to_errno(res);
    if (res)
        goto err_rollback;
    res = dev_qdisc_change_tx_queue_len(dev);
    if (res)
        goto err_rollback;

So when a notifier rejects the first NETDEV_CHANGE_TX_QUEUE_LEN, a second
notification now goes out as well. For example, tun_device_event(),
macvtap_device_event() or ipvtap_device_event() return NOTIFY_BAD when
tun_queue_resize() or tap_queue_resize() hits -ENOMEM. That second
notification also makes rtnetlink_event() send a second RTM_NEWLINK.

The rejection path existed before commit 7effaf06c3cd, which only moved
it onto the shared label.

On that path the change also looks like a fix. rtnetlink_event() is
registered before tun/macvtap, so it has already broadcast the rejected
length. The notifier that rejected the change gets an extra resize to the
length its rings already have.

Could the commit message say that both rollback paths now re-notify, so
stable backporters know the full behaviour change?

[Severity: Medium]
What happens if a listener fails to apply the restored length? The return
value of this call is thrown away.

Take the commit's own reproducer, run on a tun device:

netif_change_tx_queue_len()
    call_netdevice_notifiers(NETDEV_CHANGE_TX_QUEUE_LEN)
        tun_device_event()->tun_queue_resize()   /* rings now new_len */
    dev_qdisc_change_tx_queue_len()              /* -ENOMEM */
  err_rollback:
    WRITE_ONCE(dev->tx_queue_len, orig_len);
    call_netdevice_notifiers(NETDEV_CHANGE_TX_QUEUE_LEN)
        tun_device_event()->tun_queue_resize()   /* -ENOMEM again */

During the rollback, tun_queue_resize() and tap_queue_resize() allocate
again with GFP_KERNEL: kmalloc_objs() for the ring array, then
ptr_ring_resize_multiple_bh(). ptr_ring_resize_multiple_bh_noprof()
allocates every queue before swapping any of them in, so on failure all
rings stay at new_len:

    queues = kmalloc_array_noprof(nrings, sizeof(*queues), gfp);
    if (!queues)
        goto noqueues;

    for (i = 0; i < nrings; ++i) {
        queues[i] = __ptr_ring_init_queue_alloc_noprof(size, gfp);
        if (!queues[i])
            goto nomem;
    }

tun_device_event(), macvtap_device_event() and ipvtap_device_event()
then return NOTIFY_BAD. netif_change_tx_queue_len() ignores it, and logs
nothing beyond the earlier "refused to change device tx_queue_len"
message.

The device and RTM_NEWLINK would then report orig_len while the tun/tap
rings still hold new_len. Queues attached later through tun_attach() are
sized from dev->tx_queue_len, so the device can end up with rings of
different sizes.

The commit message says "tun, macvtap and ipvtap resize their rings to
the rejected value". That can still happen here, under the same memory
pressure that caused the rollback.

The commit message notes that the notifier's return is ignored because
the rollback cannot be undone. Even so, could the result of this
notification be checked, with something like a netdev_warn() emitted on
failure, so this state is at least visible?

>  	return res;
>  }
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/CORE-ATNO.v2.r0.20261209023921-1%40mojatatu.com
