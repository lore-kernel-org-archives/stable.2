Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798770081;
	b=TOm8z8l6btsM6y9+GsGWJNxjImUM2t9xgLPLyo/6F52gcTp/DTn30sXMB1TJ4ZN8sk/u
	 Ftm2BCM0685UGlYtIaQN2rB3hQu6oIRYQqU8EZGxcJdudsB+CQ/hz71eXKqqX7icV7dCp
	 3bclgXN0+ZRRhDuQxDIgY60meZJyNb504ax+a853SRCizCanc7vLmkDlmFIMO+2E0mPnS
	 ztr1H9Rca6TxzQdHmi2AyjPbuCZ/iNoKmSXFDjeu2EKWSN1t3s/Dz5wJ97g9hFwua8qNp
	 zBZQX/G394SM2XPs1DZ9qAcGlNsY7eyBrb5YbLod8xUZcJkMEh0OI7xZeheMCjc8W4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798770081;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=WkJyHeQ7w+HDHYrgmRBQuaJ+OSkKDiWvWXsiV5iyxtk=;
	b=kgnpsz876dMtzhhjvB7Oc2Zl+ZJpHz8WC+3LH8mBIkc0G5BGJvP+/x1Fy+56gZNB6Z44
	 DIuqCKCCkmC9JPW8RpdpaOyJ3rMInThslm5XfQrfIaDCDBZxxo8bDHDqumb+p2dQnYtls
	 dE/C4CTriCLqyFrvYDVGZHDmY3HcUQ02kOo+PO6ltrFbj+nm9nruvPejfZMflerLLoS+u
	 4X/kd4gyWLM/pOezKFGwZMPLv+G5tqk1S74VM/e+lr3g5l6zTC39yhvcIIkyxu/fjv7ws
	 9oA0mumh9rgBe8f2BC9tXW0T3tXR6lJ6lVq4aa+ODjjFj/6wigtUdGKg8p/xBgteakQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iHmnrbwx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A657606A68E;
	Fri,  1 Jan 2027 02:21:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iHmnrbwx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9C981F000D0;
	Fri,  1 Jan 2027 02:21:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798770080;
	bh=WkJyHeQ7w+HDHYrgmRBQuaJ+OSkKDiWvWXsiV5iyxtk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=iHmnrbwx0gG8//C/qb/OrWskVy15jMSyWJq/8/cfbT7fO1YTTkgu5LJlHB/jyXeqM
	 KqLje/d1sN7bJgXKRP8lmahWgwOuLC2kPwxM5pXvrJo9urz1h8NwY17F39sswIJd3H
	 oOXRZ8ZjsgFgRjla2rDy5zdxlVLLnSklKRL6Svb8HlKJyLmXWnGgg6jnVr0akzli6b
	 jlIbV2aP7g4JNSuH2fr6BNSzkufTU/Ufbaa4srybPryLTfSQNbpO0oQ8QPppG2V8/E
	 RWoI9IwizlbJCSizMkRdXOXzYZSjAgb1qaNrDuoqC5NhlobWDyOjtgu+jp4AL5Ljo9
	 TeewU7B3hrCYA==
Subject: Re: [PATCH ipsec 4/5] xfrm: hold the netns and the input device
 during async crypto on output
From: netdev-bot+sashiko@kernel.org
To: sbfmt06@gmail.com
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, chopps@labn.net, ipsec@lists.linux.dev,
 netdev@vger.kernel.org, kipreyyy@gmail.com, stable@vger.kernel.org
Date: Fri, 01 Jan 2027 02:21:19 +0000
Message-ID: <179877007952.2435140.1116049501971833865@kernel.org>
In-Reply-To: <20261229072014.142-5-sbfmt06@gmail.com>
References: <20261229072014.142-5-sbfmt06@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix leaves out the ESP packets that are encrypted from the
  device transmit path.
- [Medium] ipcomp_compress() does not drop the packet when
  xfrm_output_crypto_hold() fails.
- [Medium] xfrm: per-packet netns refcount contention in
  xfrm_output_crypto_hold()

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the patch
  makes its effect worse.

--

xfrm: hold the netns and the input device during async crypto on output

This patch takes references on the netns of the xfrm state and on skb->dev
before an output packet is submitted to an asynchronous crypto algorithm, and
drops them at the end of the completion callback. It covers AH, ESP and
IPComp, and is meant to drop the packet if the netns is already going away.

> diff --git a/include/net/xfrm.h b/include/net/xfrm.h
> index 964fe94bf2330..3532c142145ff 100644
> --- a/include/net/xfrm.h
> +++ b/include/net/xfrm.h
> @@ -1845,6 +1845,29 @@ int xfrm_trans_queue(struct sk_buff *skb,

[ ... ]

> +static inline bool xfrm_output_crypto_hold(struct net *net,
> +					   struct net_device *dev)
> +{
> +	if (!maybe_get_net(net))
> +		return false;
> +
> +	dev_hold(dev);

[Severity: Medium]
Can the per-packet netns reference in xfrm_output_crypto_hold() become a
scalability problem for multi-core IPsec output outside of init_net?

maybe_get_net() and put_net() operate on net->ns.__ns_ref, a single
refcount_t shared by the whole namespace. __ns_ref_get() skips the atomic
only for the initial namespace, so in any other netns each packet that
goes through a CRYPTO_ALG_ASYNC algorithm now does:

xfrm_output_crypto_hold()
  maybe_get_net()
    refcount_inc_not_zero(&ns->__ns_ref)

xfrm_output_crypto_put()
  put_net()
    refcount_dec_and_test(&ns->__ns_ref)

Before this patch, the AH, ESP and IPComp output paths did not touch this
refcount when submitting a request. The device reference is less of a
concern, because dev_hold() and dev_put() use per-CPU counters with
CONFIG_PCPU_DEV_REFCNT.

Setups that use pcrypt, a hardware crypto accelerator or per-CPU SAs
(x->pcpu_num) to spread the load now have all CPUs and all SAs of the
namespace writing to the same cacheline. The put often runs on a
different CPU than the hold, and chained transforms such as IPComp plus
ESP repeat the pair for each transform.

The cost is also paid by some requests that complete synchronously. The
AEAD wrappers from crypto/simd.c set CRYPTO_ALG_ASYNC, but
simd_aead_encrypt() normally completes inline when crypto_simd_usable()
is true. For these, esp_output_encrypt() takes and drops the netns
reference around a call that never returns -EINPROGRESS.

Was this measured with several CPUs sending through an async algorithm in
a non-init netns? Would a per-CPU scheme work here instead, for example a
percpu_ref in struct netns_xfrm that is drained when the netns exits, or
is there a reason to prefer the plain netns refcount?

[Severity: High]
This is a pre-existing issue, but can skb->dev already be stale when
xfrm_output_crypto_hold() calls dev_hold() on it, if the packet came from the
xfrm policy hold queue?

xdst_queue_output() in net/xfrm/xfrm_policy.c only forces the dst reference
before queueing the skb for the hold timer:

	skb_dst_force(skb);
	...
	__skb_queue_tail(&pq->hold_queue, skb);

For a forwarded packet, skb->dev is the ingress device, which the dst does
not pin. This path is used when net.core.xfrm_larval_drop is 0 and the SA is
not resolved yet.

If the ingress device is deleted while the packet waits, the timer later
sends the skb with the old pointer:

xfrm_policy_queue_process()
  dst_output()
    xfrm_output()
      AH, ESP or IPComp output
        xfrm_output_crypto_hold()
          dev_hold(dev)

Before this patch, the stale pointer was passed to the POSTROUTING hooks as
the input device. With an async algorithm, dev_hold() and the later dev_put()
now also modify the refcount of the freed net_device.

Could xdst_queue_output() clear skb->dev, as iptfs_output_collect() does
before iptfs_enqueue(), or hold a device reference while the skb is queued?

> +	return true;
> +}

[ ... ]

> diff --git a/net/ipv4/esp4.c b/net/ipv4/esp4.c
> index 1bb7c4b24cc6a..e00b516904aaa 100644
> --- a/net/ipv4/esp4.c
> +++ b/net/ipv4/esp4.c

[ ... ]

> @@ -501,6 +507,32 @@ int esp_output_head(struct xfrm_state *x, struct sk_buff *skb, struct esp_info *
>  }
>  EXPORT_SYMBOL_GPL(esp_output_head);
>  
> +static int esp_output_encrypt(struct xfrm_state *x, struct sk_buff *skb,
> +			      struct aead_request *req)
> +{
> +	struct crypto_aead *aead = crypto_aead_reqtfm(req);
> +	struct xfrm_offload *xo = xfrm_offload(skb);
> +	struct net_device *dev = skb->dev;
> +	struct net *net = xs_net(x);
> +	int err;
> +
> +	/* esp_output_done() passes these packets to xfrm_dev_resume() */
> +	if (xo && (xo->flags & XFRM_DEV_RESUME))
> +		return crypto_aead_encrypt(req);

[Severity: High]
What keeps skb->dev and the netns alive for packets that take this early
return in esp_output_encrypt() when the AEAD is asynchronous? The copy of
esp_output_encrypt() in net/ipv6/esp6.c has the same early return.

Here skb->dev is the egress device. validate_xmit_xfrm() sets the flag and
submits the packet, and on -EINPROGRESS the transmit path returns while the
crypto layer still owns the skb:

	xo->flags |= XFRM_DEV_RESUME;

	err = x->type_offload->xmit(x, skb, esp_features);
	if (err) {
		if (err == -EINPROGRESS)
			return ERR_PTR(-EINPROGRESS);

On success, esp_output_done() calls xfrm_dev_resume(), which uses the device:

	txq = netdev_core_pick_tx(dev, skb, NULL);

	HARD_TX_LOCK(dev, txq, smp_processor_id());
	if (!netif_xmit_frozen_or_stopped(txq))
		skb = dev_hard_start_xmit(skb, dev, txq, &ret);

On error, esp_output_done() uses the netns of the state:

	XFRM_INC_STATS(xs_net(x), LINUX_MIB_XFRMOUTSTATEPROTOERROR);

If the egress device is deleted or the netns exits before the crypto
completes, are these not use-after-free accesses of the net_device and the
struct net?

This does not seem to need offload hardware. When the ESP offload type is
registered (esp4_offload or esp6_offload), x->type_offload is also set for a
plain software SA. For such an SA without encap, xfrm_dev_offload_ok()
accepts packets that fit the MTU:

	if (!dev)
		return true;

xfrm_dev_resume() can also put the skb on sd->xfrm_backlog for a later
softirq without a device reference:

	skb_queue_tail(&sd->xfrm_backlog, skb);

Should the hold cover the XFRM_DEV_RESUME packets as well, including that
backlog handoff?

> +
> +	if (!crypto_tfm_is_async(crypto_aead_tfm(aead)))
> +		return crypto_aead_encrypt(req);
> +
> +	if (!xfrm_output_crypto_hold(net, dev))
> +		return -ENETDOWN;

[ ... ]

> diff --git a/net/xfrm/xfrm_ipcomp.c b/net/xfrm/xfrm_ipcomp.c
> index c2cc88c8c360f..c84d71a86f090 100644
> --- a/net/xfrm/xfrm_ipcomp.c
> +++ b/net/xfrm/xfrm_ipcomp.c

[ ... ]

> @@ -286,9 +293,18 @@ static int ipcomp_compress(struct xfrm_state *x, struct sk_buff *skb)
>  		goto out;
>  
>  	acomp_request_set_callback(req, 0, ipcomp_output_done, skb);
> +
> +	async = acomp_is_async(crypto_acomp_reqtfm(req));
> +	if (async && !xfrm_output_crypto_hold(net, dev)) {
> +		err = -ENETDOWN;
> +		goto out;
> +	}

[Severity: Medium]
Is the packet really dropped here when xfrm_output_crypto_hold() fails in
ipcomp_compress()? The commit message says:

  If the netns is already going away, drop the packet.

The out label passes -ENETDOWN to ipcomp_output_done2(), which handles any
error by sending the packet uncompressed:

	err = ipcomp_post_acomp(skb, err, sizeof(*ipch));
	if (err)
		goto out_ok;
	...
out_ok:
	return ipcomp_output_push(skb);

ipcomp_output_push() always returns 0, so xfrm_output_one() sees success and
keeps sending the packet through a netns whose refcount is already zero. The
packet is also not counted in XFRMOUTSTATEPROTOERROR.

The other users of the helper, ah_output_digest(), ah6_output_digest() and
both copies of esp_output_encrypt(), return -ENETDOWN to the caller, so the
skb is freed and counted.

Could this path free the acomp request and return the error without going
through ipcomp_output_done2(), for example with:

	return ipcomp_post_acomp(skb, -ENETDOWN, 0);

> +
>  	err = crypto_acomp_compress(req);
>  	if (err == -EINPROGRESS)
>  		return err;
> +	if (async)
> +		xfrm_output_crypto_put(net, dev);
>  
>  out:
>  	return ipcomp_output_done2(x, skb, err);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229072014.142-1-sbfmt06%40gmail.com
