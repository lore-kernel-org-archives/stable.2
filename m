Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894853;
	b=Pk2udkbfyr/plBjtuveQzf+cQS5kqPhpktoxJpGl7NDMGn+fKxFd0S/piiSMHshABX83
	 iK5QlzJZajK3G7DLe+X7exuZteJLyBXJJMwhZnfs8lAD19+e/WlpOooDozGxkcTRWvuRp
	 B4n8QlAvlUNKoAN9WcgpQCtzqFplnkEnkEzDdYlUwmjXtF00KcNsMf1JYWSEt6XGenIQd
	 R3PsB4r8pfq/rCHHMmBksL+nWjwR+ukuxXbyZm6NHrhpj1iBCJ5UpwB5JadvAPuQVY+Vr
	 bxdEkvXjSmk8HnJ8Q9RCV4yar/dmiavqjd+2s99nK/57YBJ1iJ7yJbYv3kL3/7jcWCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894853;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Gn9YYsTCwmQdqhBrVnqu6trA6zbQz0aV3iKxKHNDQIE=;
	b=nb6wUYGsBgevqzKvPsWQngU3hYRA89zpG9cS9imhstFvehV1G7uoA7UdH4AZ2KKoD695
	 Z/iNxlRzRVs6xQ9MtOHg8t0uIoyoZs68Uvowc7MyZuwmMdj3uJBrJUvuCwrnW4KtRJgk7
	 7U69hz0UWSFSr3Ft8TpZhhLgDZtvRrYwzfUWGCvi5GSgB9qb4U2bs/IBgA1n+JRL0hf5B
	 FKTS9787bP5yfSowhU1ttIXog1pjl+iOyXYe+b75Swti1CU/H7KQjtqaGYfmWiiRmZt6B
	 SWtmdw5IEO/PLYSlmjqqTSSuQJdVqPT12QZYbI8C2bH+SMVm+IyyWWpabwHokCcP1fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EM7FekfI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F48D606A31F;
	Sat,  2 Jan 2027 13:00:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EM7FekfI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBD911F000C4;
	Sat,  2 Jan 2027 13:00:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798894852;
	bh=Gn9YYsTCwmQdqhBrVnqu6trA6zbQz0aV3iKxKHNDQIE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=EM7FekfIafSLRZof2KZ5HZayvV482xc7WRrPPPdQ67kyW/UPFspL8fwY5HCbhPHxv
	 kw9awmx6HW+aAHi2JXyVA0JojYF6X85XRMUIllfeY762ckjgK9dxgxHWCmIPgzmERb
	 U8X58OOew9eAVj5jydFYNt4Azeqtfhlk+Zb9Pmr8viUNkAehT2uc7FY08mRS2fZX3R
	 ok/3Fl5FJ/4s2JFC4/julPufBOrh06XG56YBeIwtt4n9ztW7/zke+sXbiKi+8iDpxh
	 6O/w4I+a53wXGU7Cg3Z4qRj4WlC5y4WZ25HplE9KKz+ue5Wrcw8gEh5OtINOcOUV62
	 kmsLYMcerNJIg==
Subject:
 Re: [PATCH net] ppp: look up PPPIOCBRIDGECHAN target in the channel's netns
From: netdev-bot+sashiko@kernel.org
To: smorag@akamai.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, tparkin@katalix.com,
 linux-ppp@vger.kernel.org, netdev@vger.kernel.org, arcohen@akamai.com,
 stable@vger.kernel.org
Date: Sat, 02 Jan 2027 13:00:51 +0000
Message-ID: <179889485149.2435140.9649938620666218105@kernel.org>
In-Reply-To: <20261229-p-22-v1-1-77aac5437420@akamai.com>
References: <20261229-p-22-v1-1-77aac5437420@akamai.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch silently removes the ability to bridge PPP channels
  that live in different network namespaces, even for a caller with…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  PPPIOCBRIDGECHAN can bridge a channel that has already been, or is…

--

ppp: look up PPPIOCBRIDGECHAN target in the channel's netns

This commit makes PPPIOCBRIDGECHAN resolve the target channel number in the
network namespace of the channel attached to the /dev/ppp file, instead of
the caller's current network namespace. This prevents a channel attached in
an unprivileged user and network namespace from being bridged to a channel in
the initial namespace. The lookup now matches what ppp_connect_channel() does
for PPPIOCCONNECT.

> diff --git a/drivers/net/ppp/ppp_generic.c b/drivers/net/ppp/ppp_generic.c
> index 040f7f2160377..430f82780ec3e 100644
> --- a/drivers/net/ppp/ppp_generic.c
> +++ b/drivers/net/ppp/ppp_generic.c
> @@ -765,7 +765,11 @@ static long ppp_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
>  			if (get_user(unit, p))
>  				break;
>  			err = -ENXIO;
> -			pn = ppp_pernet(current->nsproxy->net_ns);
> +			/* Only bridge to channels of the network namespace
> +			 * this channel belongs to (and was authorised in),
> +			 * not of the caller's current namespace.
> +			 */
> +			pn = ppp_pernet(pch->chan_net);

[Severity: Medium]
Does this lookup change in ppp_ioctl() (drivers/net/ppp/ppp_generic.c) also
remove cross-namespace bridging for callers that have CAP_NET_ADMIN over both
namespaces?

Before this patch, a privileged process could do the following:

    PPPIOCATTCHAN in netns A        (pch->chan_net is A)
    setns() to netns B
    PPPIOCBRIDGECHAN with a channel number from B

With the lookup now done in pch->chan_net, the last step returns -ENXIO.

If the same number also exists in A, could it instead bridge to an unrelated
channel in A? The numbers come from a per-namespace counter in
ppp_register_net_channel():

    pch->file.index = ++pn->last_channel_index;

The commit named in the Fixes: tag handled endpoints in different namespaces
in ppp_channel_bridge_input():

    skb_scrub_packet(skb, !net_eq(pch->chan_net, pchb->chan_net));

After this change the !net_eq() argument looks like it is always false.

The commit message describes a corrected lookup namespace, but doesn't say
that this configuration stops working, and the patch is tagged for stable.

If dropping it is intentional, could the changelog say so and explain why
that is acceptable for stable?

Alternatively, would it work to keep the current namespace lookup and require
ns_capable(net->user_ns, CAP_NET_ADMIN) on the target namespace?

>  			spin_lock_bh(&pn->all_channels_lock);
>  			pchb = ppp_find_channel(pn, unit);
>  			/* Hold a reference to prevent pchb being freed while

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can
PPPIOCBRIDGECHAN bridge a channel that has already been unregistered, or is
being unregistered concurrently?

ppp_ioctl() (drivers/net/ppp/ppp_generic.c) drops all_channels_lock before it
calls ppp_bridge_channels():

    spin_unlock_bh(&pn->all_channels_lock);
    if (!pchb)
            break;
    err = ppp_bridge_channels(pch, pchb);

ppp_bridge_channels() then checks only ->ppp and ->bridge on each side, and
never looks at ->chan or file.dead.

ppp_unregister_channel() doesn't take ppp_mutex, and it calls
ppp_unbridge_channels() exactly once per channel.

The first case needs no race. If the source channel was unregistered while
its /dev/ppp file stayed open, the ioctl still returns 0. Frames received on
the live peer are then freed in ppp_channel_bridge_input():

    if (!pchb->chan) {
            /* channel got unregistered */
            kfree_skb(skb);
            goto outl;
    }

PPPIOCCONNECT on the live peer also fails with -EINVAL because ->bridge is
set. This lasts until an explicit unbridge, or until the live peer is
unregistered.

In the second case, the source A is already unregistered and the target B is
unregistered during the ioctl:

CPU1
ppp_ioctl(A, PPPIOCBRIDGECHAN)
   ppp_find_channel() returns B
   refcount_inc(&B->file.refcnt)
   spin_unlock_bh(&pn->all_channels_lock)

CPU2
ppp_unregister_channel(B)
   ppp_unbridge_channels(B)
      B->bridge is NULL, returns -EINVAL

CPU1
   ppp_bridge_channels(A, B)
      A->bridge = B, reference taken on B
      B->bridge = A, reference taken on A

Both channels are now past their only automatic unbridge and hold references
on each other.

Once the /dev/ppp files are closed, does this leak both struct channel
objects? Neither channel is on the lookup lists any more, so no new file can
attach to issue PPPIOCUNBRIDGECHAN.

The network namespace would stay pinned as well, since ppp_release_channel()
only calls put_net_track() when the channel refcount reaches zero.

ppp_connect_channel() already rejects unregistered channels by testing
->chan under downl:

    if (!pch->chan) {
            /* Don't connect unregistered channels */
            ...
            ret = -ENOTCONN;

Could ppp_bridge_channels() do a similar check on both channels, testing
->chan under downl while holding upl at the point where ->bridge is
published, so that it is serialized against ppp_unregister_channel()?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229-p-22-v1-1-77aac5437420%40akamai.com
