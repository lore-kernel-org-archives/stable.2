Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798521727;
	b=stSpoPS/7cDcu7duPeXL8cp832WUA+i0r3YCODk5Bj+wJSav68T9JUkbsbHkoM1xvnTZ
	 XY+NlDRSWOD040I+yydVnqXcPZcM6n35oCSwumHd6PVhpHsyoB/MMVOa8VA51Gso0+J06
	 4BWdo/vkuzYsIE0+0blyVhn+cSWDYZJwqUx0DIT6gCx2XdzaT6s2EZDv8HKs/EPsLycL7
	 trvakF6lGveEyEVxCz/edG1orA52w9a/KEwhU5ZOGnvxaxKrm20JjdGFsY75aDkNRTh3F
	 I+odvgKItgCRNyg5m3dwAe7ZLIs2xw3w2GNg5fPW4oYI6U8DgoxOvJ53O4vJe7LvFng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798521727;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HZxYnmxnh7q/3akoCih9u+7fH6qA4EIfZBNm2TpwGD4=;
	b=UjO5MWKcY7gKvypo8V43gdEaUkOiMXSXc7HjNmon65WOl7v+8GpUt05Dl1n8c2m8aacm
	 99Iy0QqZ5taXJNrt4I2kbfz/nYPmuhPCKNmpIOLZZPZCHrmYpDy6OFGNUvvchgnnt5nRM
	 SlFiE3MQONHzv/JRVMiiWgDIQE/nRYvpkl49jK7wSFer4iEWNlQ796DU1jLY2sGrk7W+5
	 cctEJhSA+s5CyX3x6P0iMaSDXdyUGVD7xjAKvO6Sre7D50kSAloULYLV7rKklmpGlA+Uz
	 86lQ52KLJOqSg5Qf4xjl4pDRC7ix1+3Hv2LxeD/e8M58YBGULfjlW8cjd1CVsWfMWKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OM5u7AHw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 578D7606A31F;
	Tue, 29 Dec 2026 05:22:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OM5u7AHw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F6621F000D9;
	Tue, 29 Dec 2026 05:22:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798521726;
	bh=HZxYnmxnh7q/3akoCih9u+7fH6qA4EIfZBNm2TpwGD4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OM5u7AHwUAnBKXdPVcxJm3c0S6CIl3uPZo/rNDrRKaOuUiU7lyF/YV14Zhr8Ih+n4
	 JVT2N3Wn8/KlUSfwPUPOMyV+U3ZdOazKkLVOfZ4J7SV7KWrzWbM1/Wm/csXbByC07m
	 +gBMWOQSUYhn1Yh/xBnz8D8r2fMs7KE/wG4BDesZQB8IgFC64YtLrTvjCA2da4Bd8M
	 +M3IvW2XFvDtmC0NdVtQ1Y/sXnUq4zMPRKA6sihw5CZ/dSfR7q5d7HDTmdKU9VhMGs
	 ouGiwvNiSlcOXfWk2OrRPxZhEHnWDxEV0MRqoR+15RoRDuKbbT2TpIoyqknXID4NWf
	 ISsUUp+joSfXA==
Subject: Re: [PATCH net v2] atm: add sock_orphan() and protect sock lifetime
 in pop callback
From: netdev-bot+sashiko@kernel.org
To: sid753855@gmail.com
Cc: 3chas3@gmail.com, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 linux-atm-general@lists.sourceforge.net, netdev@vger.kernel.org,
 stable@vger.kernel.org
Date: Tue, 29 Dec 2026 05:22:05 +0000
Message-ID: <179852172587.2435140.7615990554760551165@kernel.org>
In-Reply-To: <20261225051100.564-1-sid753855@gmail.com>
References: <20261225051100.564-1-sid753855@gmail.com>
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

Critical: 0 · High: 2 (1) · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

Unanswered issues:
- [High] atm_pop_raw() in net/atm/raw.c now calls sock_hold(sk) without
  owning a sk_refcnt reference.
- [High] When a TX skb outlives vcc_release(), the struct sock/atm_vcc is
  never freed, and this patch leaves that lifetime bug in place.
- [Low] The commit message does not say how a pop callback can run during
  or after vcc_release().

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but br2684 has its
  own late TX completion bug that the new protection in atm_pop_raw()…

--

atm: add sock_orphan() and protect sock lifetime in pop callback

This commit calls sock_orphan() from vcc_destroy_socket() so that sk->sk_wq is
cleared before the socket inode is freed. It also adds a sock_hold() and
sock_put() pair around the body of atm_pop_raw(), with the intent of keeping
the sock alive across the sk_write_space() callback.

> vcc_destroy_socket() does not call sock_orphan(), so sk->sk_wq
> remains set after the socket inode is freed.  atm_pop_raw() then
> dereferences the stale pointer through sk->sk_write_space().
>
> Also, atm_pop_raw() drops sk_wmem_alloc before calling the
> callback, allowing a concurrent sock_put() to free the sock.
>
> Add sock_orphan() in vcc_destroy_socket() and sock_hold/sock_put
> in atm_pop_raw(), matching sock_wfree() pattern.
>
> Tested on v7.4.0+ with KASAN.

[Severity: Low]
This isn't a bug in the code, but could the commit message say how
atm_pop_raw() ends up running during or after vcc_release()?

vcc_destroy_socket() in net/atm/common.c calls vcc->dev->ops->close(vcc)
before the socket is orphaned and released, so the problem depends on a driver
leaving a TX skb outstanding once its close handler returns.

usbatm_cancel_send() in drivers/usb/atm/usbatm.c pops every queued skb and the
current skb for the VCC, so that path looks drained.

pclose() in drivers/atm/solos-pci.c appears to leave an skb in flight only
when alloc_skb() fails:

	skb = alloc_skb(sizeof(*header), GFP_KERNEL);
	if (!skb) {
		dev_warn(&card->dev->dev, "Failed to allocate sk_buff in pclose()\n");
		return;
	}

or when this wait expires:

	if (!wait_event_timeout(card->param_wq, !skb_shared(skb), 5 * HZ))

Is one of these the intended trigger?

The message also mentions testing with KASAN. Could it include the KASAN
report or a reproducer, and say whether a completion after close was
exercised?

[ ... ]

> diff --git a/net/atm/raw.c b/net/atm/raw.c
> index 87d136c7554b4..fd6cfb0bd42f6 100644
> --- a/net/atm/raw.c
> +++ b/net/atm/raw.c
> @@ -36,9 +36,11 @@ static void atm_pop_raw(struct atm_vcc *vcc, struct sk_buff *skb)
>  
>  	pr_debug("(%d) %d -= %d\n",
>  		 vcc->vci, sk_wmem_alloc_get(sk), ATM_SKB(skb)->acct_truesize);
> +	sock_hold(sk);

[Severity: High]
Is there anything that guarantees sk_refcnt is still nonzero when
atm_pop_raw() in net/atm/raw.c calls sock_hold() here?

An in-flight ATM TX skb only pins the sock through sk_wmem_alloc. From
atm_account_tx() in include/linux/atmdev.h:

	refcount_add(skb->truesize, &sk_atm(vcc)->sk_wmem_alloc);

It does not take a reference on sk_refcnt. If solos-pci pclose() returns with
an skb still in card->tx_skb[port], vcc_release() can do the final sock_put()
before the completion arrives through:

fpga_tx()
  solos_pop()
    atm_pop_raw()
      sock_hold()

In that case sk_refcnt is already 0. Wouldn't sock_hold() then report
"addition on 0; use-after-free" and saturate the counter, or hit BUG() with
CONFIG_BUG_ON_DATA_CORRUPTION?

Can the use-after-free described in the commit message also still happen? If
the completion lands between the two decrements in the release path:

CPU1                                  CPU0
vcc_release()
  sock_put()
    sk_refcnt 1 -> 0
                                      atm_pop_raw()
                                        sock_hold()
                                          increment from 0, saturates
                                        atm_return_tx()
                                          sk_wmem_alloc drops to 1
    sk_free()
      sk_wmem_alloc 1 -> 0
      __sk_free()
                                        sk->sk_write_space(sk)
                                          sk already freed
                                        sock_put(sk)

The commit message says this matches the sock_wfree() pattern, but
sock_wfree() in net/core/sock.c does not use sock_hold(). It keeps one unit of
sk_wmem_alloc across the callback:

		WARN_ON(refcount_sub_and_test(len - 1, &sk->sk_wmem_alloc));
		sk_write_space(sk);
		len = 1;
	}
	...
	if (refcount_sub_and_test(len, &sk->sk_wmem_alloc))
		__sk_free(sk);

Could atm_pop_raw() do the same instead of using sock_hold() and sock_put()?
That would mean returning acct_truesize - 1, calling sk_write_space(), and
then dropping the last unit in a way that completes the deferred free, for
example with sk_free().

>  	atm_return_tx(vcc, skb);
>  	dev_kfree_skb_any(skb);
>  	sk->sk_write_space(sk);
> +	sock_put(sk);

[Severity: High]
When a TX skb outlives vcc_release(), does anything ever free the struct
atm_vcc and its embedded sock?

After the final sock_put() in vcc_release(), sk_free() only drops the
sk_wmem_alloc bias and leaves the rest to the TX completion side:

	/*
	 * We subtract one from sk_wmem_alloc and can know if
	 * some packets are still in some tx queue.
	 * If not null, sock_wfree() will call __sk_free(sk) later
	 */
	if (refcount_dec_and_test(&sk->sk_wmem_alloc))
		__sk_free(sk);

For ATM the completion side is atm_pop_raw()->atm_return_tx(), which only
passes the "reached zero" result to a warning:

	WARN_ON_ONCE(refcount_sub_and_test(ATM_SKB(skb)->acct_truesize,
					   &sk_atm(vcc)->sk_wmem_alloc));

The sock_put() added here doesn't seem able to finish the free either. With
sk_refcnt already at 0, sock_hold() has saturated it, so
refcount_dec_and_test() returns false.

The missing free predates this patch, but the commit message says
atm_pop_raw() now matches the sock_wfree() pattern, and the final __sk_free()
is part of that pattern. Holding back one sk_wmem_alloc unit and freeing when
it reaches zero, as suggested above, would cover this case too.

>  }

[Severity: High]
This isn't a bug introduced by this patch, but can a late TX completion also
oops in br2684_pop() before it ever reaches atm_pop_raw()?

br2684_regvcc() in net/atm/br2684.c sets atmvcc->pop to br2684_pop, and
br2684_close_vcc() never restores it:

	brvcc->atmvcc->user_back = NULL;	/* what about vcc->recvq ??? */
	brvcc->atmvcc->release_cb = brvcc->old_release_cb;
	brvcc->old_push(brvcc->atmvcc, NULL);	/* pass on the bad news */
	module_put(brvcc->old_owner);
	kfree(brvcc);

If solos-pci pclose() fails its allocation or times out with a br2684 skb
still in card->tx_skb[port], fpga_tx() later calls solos_pop() and enters
br2684_pop():

	struct br2684_vcc *brvcc = BR2684_VCC(vcc);
	...
	brvcc->old_pop(vcc, skb);

	/* If the queue space just went up from zero, wake */
	if (atomic_inc_return(&brvcc->qspace) == 1)
		netif_wake_queue(brvcc->device);

With user_back cleared, brvcc is NULL and the brvcc->old_pop load faults.

If br2684_pop() instead loaded brvcc just before br2684_close_vcc() freed it,
wouldn't the old_pop, qspace and device accesses touch freed memory?

pppoatm_unassign_vcc() in net/atm/pppoatm.c does restore the callback:

	atmvcc->pop = pvcc->old_pop;

Doing the same in br2684_close_vcc() would address the NULL dereference. The
race with a concurrent completion would also need synchronization or a
deferred free of brvcc.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225051100.564-1-sid753855%40gmail.com
