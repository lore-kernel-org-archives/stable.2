Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798140894;
	b=z+J/lhluvMtgfS88/z/UjBBmy12/V6HIKY4f/3p110ZBwhPY8zsmlBLjwNEf6JSN/Z4p
	 8pr/c3zJlk/7NCv30qa25bExVCoyuHUTb4Ozet4GDTT8HinEnWaEECS6WIWyVaXsBRkP6
	 bZBVntKF+TDLbnVlImRLFXKFilfVyqUs9Fc81C9ZTnCBRtXeG1L/abZkXoiy5f1Ic4qBM
	 ZqlJBezRgHGYtVTDnVROr0K1s697nfGC98oq7DoAq2VF5nBXv9OU8C8xUEMhJunCEieoZ
	 CvHHhhlW/wfSHBaPrGZ72ttOqyckDOaqyMEa+g4Iu9LXWzYys2AKpqw5Cejp97NHU1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798140894;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9bTF/CO5FPPjMc94ZNGwNYX/n/+mBjwXlaj2JIrfxfE=;
	b=jKhvsSuyUYYsFMzwS94jDSwM9B+VTEBxpYe71PBkx3BPx+PnISXPqR7qqF207QHqlv08
	 26RLYh0tLEtghwlCBrlgrjvBEmVBjmUqwadJLz848oGG5hA9KMcdXXsealIOqt9TJT7kc
	 HsGsyBM8qx2/0GweibZ8Y/JHfNuKpBOfbvIp/uK8YLXuDJW7HFwinnYnoVbYCL00BgXEG
	 3VMl1I03RU8HEfjrKFtnvtJEFzNHqm8MtHnNhSGFA9j4Y0tXhy6otNct9MDVyX8/m/DQM
	 LFullomGTbHH/aciEMC/Km642DVRce3/TK0jr0hDjnIQjSxikI9AEQJstbY9PEE8lCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MI6jkZgJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3461606A31A;
	Thu, 24 Dec 2026 19:34:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MI6jkZgJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAFD41F000D9;
	Thu, 24 Dec 2026 19:34:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798140894;
	bh=9bTF/CO5FPPjMc94ZNGwNYX/n/+mBjwXlaj2JIrfxfE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MI6jkZgJLiIOIC3jiTPzAXC9E2QzfuiK0F2NJJvegit2aPcssRf+VuFZv1Q/Ywhfq
	 TFAShsnCiX1NhBdmO0KqLztKD3vlRFKwpsvTxeeRPXQWcT4+R89ZKOf4lPjcZoD7Dy
	 MknntsEc1/UypRgz57qdMj1CMBmXel9D5QedSK/OzknFQrkJ5MIdIHb4p9f4j4RCcs
	 d0IIZJSlYguuyXMkP+KLrx618v0/YsF8KQJSaZJwxsb/H8T7rdbd+KtloVuA94ZV2Q
	 d5niy4TUz0HM/pd1s49+UzDin0jYgN9szzDDw0ChXoz0VCnS8yo2wcUv+denrtujc1
	 TPWyEduA7RtPw==
Subject:
 Re: [PATCH net] atm: add sock_orphan() in vcc_destroy_socket() to prevent UAF
From: netdev-bot+sashiko@kernel.org
To: sid753855@gmail.com
Cc: 3chas3@gmail.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 linux-atm-general@lists.sourceforge.net, netdev@vger.kernel.org,
 stable@vger.kernel.org
Date: Thu, 24 Dec 2026 19:34:53 +0000
Message-ID: <179814089336.179043.12474289909716233982@kernel.org>
In-Reply-To: <20261222073241.492-1-sid753855@gmail.com>
References: <20261222073241.492-1-sid753855@gmail.com>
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

Critical: 0 · High: 1 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] In net/atm/raw.c, atm_pop_raw() still has a use-after-free on
  the struct sock itself when TX completion races with close().
- [Medium] Even with the patch, the exact scenario in the commit message
  (TX completes after close()) still produces a kernel WARNING and…
- [Low] The commit message names no in-tree driver that can reach the
  bug.

--

atm: add sock_orphan() in vcc_destroy_socket() to prevent UAF

This patch adds sock_orphan() at the end of vcc_destroy_socket(), so
sk->sk_wq and sk->sk_socket are cleared before the socket inode is freed.
The goal is that a TX completion arriving after close() finds a NULL wait
queue instead of dereferencing freed memory. That path is
atm_pop_raw() -> sk->sk_write_space() -> vcc_write_space().

> Reproduced on v7.4.0+ with KASAN using a fake ATM device that
> delays TX completion:

[Severity: Low]
Which in-tree driver can reach this path?

The in-tree ATM drivers seem to pop outstanding TX skbs synchronously in
their close paths. usbatm_cancel_send() pops the queued skbs and then
handles current_skb under tasklet_disable():

drivers/usb/atm/usbatm.c:usbatm_cancel_send() {
    ...
	tasklet_disable(&instance->tx_channel.tasklet);
	if ((skb = instance->current_skb) && (UDSL_SKB(skb)->atm.vcc == vcc)) {
		...
	}
	tasklet_enable(&instance->tx_channel.tasklet);
    ...
}

solos-pci pclose() pops the queued skbs, queues PKT_PCLOSE on the same
per-port FIFO and waits for it. As far as I can tell, an in-flight DMA
skb in card->tx_skb[port] can only be popped late if that wait times out:

drivers/atm/solos-pci.c:pclose() {
    ...
	if (!wait_event_timeout(card->param_wq, !skb_shared(skb), 5 * HZ))
		dev_warn(&card->dev->dev,
			 "Timeout waiting for VCC close on port %d\n", port);
    ...
}

It can also happen if the alloc_skb() for the PCLOSE header fails and
pclose() returns without waiting:

	skb = alloc_skb(sizeof(*header), GFP_KERNEL);
	if (!skb) {
		dev_warn(&card->dev->dev, "Failed to allocate sk_buff in pclose()\n");
		return;
	}

The reproducer depends on a fake device that pops TX skbs after ->close()
has returned. Could the commit message name the in-tree path that can
reach this, or say that only misbehaving or out-of-tree drivers are
affected? That would help when evaluating the Cc: stable tag.

> diff --git a/net/atm/common.c b/net/atm/common.c
> index 81195727fa18b..488d309b48118 100644
> --- a/net/atm/common.c
> +++ b/net/atm/common.c
> @@ -190,6 +190,7 @@ static void vcc_destroy_socket(struct sock *sk)
>  	}
>  
>  	vcc_remove_socket(sk);
> +	sock_orphan(sk);
>  }

[Severity: High]
Does this fully close the use-after-free reachable from atm_pop_raw()?

sock_orphan() stops vcc_write_space() from following a stale sk->sk_wq.
However, atm_pop_raw() still drops the skb's whole wmem charge before it
calls sk->sk_write_space():

net/atm/raw.c:atm_pop_raw() {
    ...
	atm_return_tx(vcc, skb);
	dev_kfree_skb_any(skb);
	sk->sk_write_space(sk);
}

atm_return_tx() subtracts the full acct_truesize from sk_wmem_alloc and
keeps no reference. Once it returns, nothing pins the sock.

Could this interleaving free the sock while atm_pop_raw() is still using
it?

CPU0 (driver TX completion)      CPU1 (close)
atm_pop_raw()
  atm_return_tx()
    sk_wmem_alloc: 1 + T -> 1
                                 vcc_release()
                                   vcc_destroy_socket()
                                     sock_orphan()
                                   sock_put()
                                     sk_free()
                                       sk_wmem_alloc: 1 -> 0
                                       __sk_free()
  sk->sk_write_space(sk)
    vcc_write_space()
      vcc_writable()

ATM does not set SOCK_RCU_FREE, so the sock is freed right away. The
rcu_read_lock() in vcc_write_space() does not help here.

CPU0 would then load the sk->sk_write_space pointer from freed memory.
vcc_writable() would also read vcc->qos.txtp.max_sdu, sk->sk_wmem_alloc
and sk->sk_sndbuf from it.

sock_wfree() avoids this race. It keeps one unit of sk_wmem_alloc across
the callback and calls __sk_free() if the final subtract reaches zero:

net/core/sock.c:sock_wfree() {
    ...
		/*
		 * Keep a reference on sk_wmem_alloc, this will be released
		 * after sk_write_space() call
		 */
		WARN_ON(refcount_sub_and_test(len - 1, &sk->sk_wmem_alloc));
		sk_write_space(sk);
		len = 1;
	}
	/*
	 * if sk_wmem_alloc reaches 0, we must finish what sk_free()
	 * could not do because of in-flight packets
	 */
	if (refcount_sub_and_test(len, &sk->sk_wmem_alloc))
		__sk_free(sk);
}

The commit assumes a TX completion that is not synchronized with
->close(). Under that assumption, does atm_pop_raw() need the same
pattern before the commit message's claim holds? The claim is that "any
later skb destructor or write-space callback finds a NULL wait queue and
skips the wakeup safely".

[Severity: Medium]
Separately, what happens in the exact scenario from the commit message,
where the TX completion arrives after vcc_release() has finished?

vcc_create() sets sk_wmem_alloc to SK_WMEM_ALLOC_BIAS, and
atm_account_tx() adds skb->truesize for each TX skb. On close,
vcc_release()->sock_put()->sk_free() only drops the bias:

net/core/sock.c:sk_free() {
	/*
	 * We subtract one from sk_wmem_alloc and can know if
	 * some packets are still in some tx queue.
	 * If not null, sock_wfree() will call __sk_free(sk) later
	 */
	if (refcount_dec_and_test(&sk->sk_wmem_alloc))
		__sk_free(sk);
}

ATM TX skbs never use sock_wfree(), though. vcc_sendmsg() uses plain
alloc_skb() plus atm_account_tx(). The late completion goes through
atm_pop_raw()->atm_return_tx():

include/linux/atmdev.h:atm_return_tx() {
	WARN_ON_ONCE(refcount_sub_and_test(ATM_SKB(skb)->acct_truesize,
					   &sk_atm(vcc)->sk_wmem_alloc));
}

For the last outstanding skb, doesn't this take sk_wmem_alloc to zero,
fire the WARN_ON_ONCE() and then never call __sk_free()? In that case
vcc_sock_destruct() never runs, and the sock leaks along with the netns,
cred and memcg references it holds. The sk->sk_write_space() call that
follows is only memory-safe because of that leak.

Also, by the time this late pop arrives, vcc_destroy_socket() has already
called module_put(vcc->dev->ops->owner) and atm_dev_put(vcc->dev).

With this patch applied, wouldn't the fake-device reproducer still hit
this warning, which crashes the machine under panic_on_warn? The
underlying problem, a driver calling vcc->pop() after ->close() has
returned, looks unchanged.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222073241.492-1-sid753855%40gmail.com
