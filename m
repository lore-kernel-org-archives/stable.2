Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797834287;
	b=XglF0AVOFgREat6XQoLxnPUgZCfs8u07lw/cJ9i2z1sYP5DJKxEI2N10LRh8dbjt3Bo8
	 1v92/hNtTp3DczfDVlS8zAL+n/bo31nYSjJ7xzM9ttaSFXvMnWe3n15UD5Vuwm0nzTBPy
	 O3CIGN+c1XjQ8PYQRLo8m1TgnuVVSGclK8hNLLQjo/G7T+V6tlRiLizWW3amZ/AEOs/b8
	 pF/OT+0OisZQQvd4QzhwLhUKnlfjNkeuQYKlg2OlJhREbfehKHJ7z4EEb45PqDIE2wmiq
	 kVZfIF54XypAhNBD1VnnhYakrkQlAegpm356skfmAeCuZJMFSMMyi/tfPd2bYnkm3UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797834287;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=D0FsVGGFknssQ8huaqDs/m5+5q7ujE0xGBLLtqpDqyU=;
	b=hyJ1IDlwY9ko7+Qqo2LwU42YcnWXJbcut+dOSUNHlUlK8MZF562s7JjlcQD/sB2v6I6q
	 nddHYi5tEKzwrvvKKXH40dhdpBKlIkVRlKaW/HpR8mpdZmnxtzieMP38aoVd9AaeS8PBZ
	 nYU2mLyYY3xbqzFm3b9zzLwnlOFdBMNIXdjHLbZ91Q69gllTNfVc6KcuNSxLfLCJnpfTU
	 EyO4NDrsadzqLzkIo9M537DOxPBU2D1t4vh9HMYf9a/rvysEuEAoeSrJSiwrY6XIphHlD
	 yrfUkAP1EyusKe0E4xxafGRTTIw4sK/GsOboEHqoiSlbLsAfKSPl8FO3jyPFo5/yAOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WW4n8wYe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D3E606A31A;
	Mon, 21 Dec 2026 06:24:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WW4n8wYe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE01E1F000D9;
	Mon, 21 Dec 2026 06:24:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797834286;
	bh=D0FsVGGFknssQ8huaqDs/m5+5q7ujE0xGBLLtqpDqyU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WW4n8wYec7PVXoqS6sB4YkR0UKmh2m8ARZ2vMI2yGo/oGbMVGjvtbEj5dxE4WGc7G
	 aMy1e5m5nKmzsp75Y8zUNywLf3ITw6u/X2tSOwaAVyPBtodJbhEKzHuNDWiix3OClt
	 bWM+05lCDzKcOnYGWieAIEB3BdQ763tbSQoWeKlIcyg47F0ZlNI0gf0tAEpEjeTlbp
	 u902vHuJHoxL6EVP269flqZtJdNl9H4gixuTR8ZYHS7cPBxLtoLvn/DHu1m9Wx82DM
	 EacMqjltUOgBhC/X0TRDJp7++Rp6cEjsI5cURcx4ytMxhm7Iie95D5/6McFDheLpga
	 MuDpDFX+Y7Q7g==
Subject: Re: [PATCH] net: fix xmit recursion stack overflow on 32-bit
From: netdev-bot+sashiko@kernel.org
To: tristmd@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 andrew+netdev@lunn.ch, maheshb@google.com, netdev@vger.kernel.org,
 stable@vger.kernel.org, tristan@talencesecurity.com
Date: Mon, 21 Dec 2026 06:24:45 +0000
Message-ID: <179783428544.3147.4465424057985031208@kernel.org>
In-Reply-To: <20261217152434.3619277-1-tristmd@gmail.com>
References: <20261217152434.3619277-1-tristmd@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] By the commit message's own figures, a limit of 4 still
  overflows the 8K stack it is meant to protect.
- [Medium] The `THREAD_SIZE <= 8192` condition lowers the transmit
  nesting allowance from 9 to 5 levels in production kernels on every…
- [Medium] On every THREAD_SIZE <= 8K build (and KASAN builds),
  XMIT_RECURSION_LIMIT is now 4.
- [Low] net: Fixes trailer cites ipvlan check-in instead of 11a766ce915f

--

net: fix xmit recursion stack overflow on 32-bit

This patch lowers XMIT_RECURSION_LIMIT from 8 to 4 whenever THREAD_SIZE is
8K or less. The CONFIG_KASAN case already used 4. The goal is to stop the
ipvlan/IPVS NAT xmit recursion loop from overflowing the 8K x86_32 stack,
which has no guard page.

> diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
> index e7a91d3febc04..54e88085a4c67 100644
> --- a/include/linux/netdevice.h
> +++ b/include/linux/netdevice.h
> @@ -3710,7 +3710,7 @@ struct page_pool_bh {
>  };
>  DECLARE_PER_CPU(struct page_pool_bh, system_page_pool);
>  
> -#ifdef CONFIG_KASAN
> +#if defined(CONFIG_KASAN) || THREAD_SIZE <= 8192
>  #define XMIT_RECURSION_LIMIT	4

[Severity: Low]
The Fixes: tag points at 2ad7bf363841 ("ipvlan: Initial check-in of
the IPVLAN driver."), but nothing under drivers/net/ipvlan/ is
touched here. The patch changes the core XMIT_RECURSION_LIMIT that
dev_xmit_recursion() checks in __dev_queue_xmit(). The commit message
itself says macvlan and bonding can drive the same loop, so this is
not an ipvlan-specific bug.

The ipvlan check-in did not add or change XMIT_RECURSION_LIMIT. The
non-KASAN limit was raised from 3 to 10 by 11a766ce915f ("net:
Increase xmit RECURSION_LIMIT to 10."). When fb7861d14c8d ("net:
core: reduce recursion limit value") later trimmed it from 10 to 8,
it cited that same commit in its own Fixes: tag.

Should the trailer be the following instead?

Fixes: 11a766ce915f ("net: Increase xmit RECURSION_LIMIT to 10.")

As written, the tag points stable backport tooling and anyone reading
the history at the ipvlan driver. That also implies the stack depth
problem started with ipvlan, rather than with the core limit that
this patch is lowering.

[Severity: High]
Using the commit message's own numbers, does a limit of 4 keep this loop
inside an 8K stack?

dev_xmit_recursion() only trips when the counter is strictly greater than
the limit:

include/linux/netdevice.h:dev_xmit_recursion() {
	return unlikely(__this_cpu_read(softnet_data.xmit.recursion) >
			XMIT_RECURSION_LIMIT);
}

__dev_queue_xmit() also runs the check before it increments the counter:

net/core/dev.c:__dev_queue_xmit() {
    ...
		if (dev_xmit_recursion())
			goto recursion_alert;
    ...
			dev_xmit_recursion_inc();
			skb = dev_hard_start_xmit(skb, dev, txq, &rc);
			dev_xmit_recursion_dec();
    ...
}

So counter values 0 through 4 pass. Five full levels of this chain still
run:

ipvlan -> ip_local_out -> IPVS -> ip_output -> neigh_resolve_output ->
__dev_queue_xmit

The sixth entry then pushes its own __dev_queue_xmit() frame and calls
net_crit_ratelimited() at recursion_alert, at the deepest point of the
stack. Commit 7f1de03e3103 states the same rule: a limit of 4 permits 5
levels of nesting and blocks the 6th.

The commit message says:

    XMIT_RECURSION_LIMIT is 8, so the check fires after 9
    entries: 9 * 1.4K + ~2K initial chain = 14.6K, far exceeding the 8K
    thread stack.

The same formula with the new limit gives 5 * 1.4K + ~2K = ~9K. That is
still more than the 8K THREAD_SIZE on x86_32, and without VMAP_STACK the
overflow would still corrupt memory silently.

The THREAD_SIZE <= 8192 test also covers 4K-stack configurations. Those
get the same 5 levels, so the shortfall there is larger.

The ~1.4K per level figure appears to come from the objdump measurements
on a non-KASAN x86_64 kernel in commit 7f1de03e3103. Was it re-measured on
x86_32?

Has the overflow been reproduced, and has it been confirmed gone with this
patch? Per-level stack cost also depends on the path taken (netfilter
rules, encapsulation), so a fixed nesting count may not bound stack use
here.

[Severity: Medium]
The THREAD_SIZE <= 8192 test applies to every 8K-stack architecture, not
only to x86_32 without VMAP_STACK. That includes arm32, which can select
HAVE_ARCH_VMAP_STACK, and also ppc32, mips32, sparc32, csky, nios2, sh,
m68k and others.

On those production kernels, the allowed no-queue transmit nesting drops
from 9 levels to 5. Anything deeper now ends at recursion_alert in
__dev_queue_xmit() with "Dead loop on virtual device" and
SKB_DROP_REASON_RECURSION_LIMIT.

Commit 7f1de03e3103 measured 5 levels in the VXLAN/VRF selftests (VRF ->
VLAN SVI -> bridge -> VXLAN -> veth), so a limit of 4 leaves no headroom.
MAX_NEST_DEV is still 8, so users can still build deeper stacks, and those
will now fail at transmit time.

Should the commit message mention this behavior change? The patch carries
a plain Cc: stable@vger.kernel.org. The earlier KASAN-only version of this
change used stable+noautosel and said there was no behavior change for
production kernels.

[Severity: Medium]
Should IP_TUNNEL_RECURSION_LIMIT be adjusted along with this? It is
defined in include/net/ip_tunnels.h:

/* Recursion limit for tunnel xmit to detect routing loops.
 * Unlike XMIT_RECURSION_LIMIT (8) used in the no-qdisc path, tunnel
 * recursion involves route lookups and full IP output, consuming much
 * more stack per level, so a lower limit is needed.
 */
#define IP_TUNNEL_RECURSION_LIMIT	5

On KASAN and THREAD_SIZE <= 8K builds, the tunnel limit (5) is now higher
than the general limit (4). That is the reverse of what the comment says,
and the (8) in the comment is no longer accurate for these builds.

Both limits use the same counter. iptunnel_xmit() and ip6tunnel_xmit()
check dev_recursion_level() > IP_TUNNEL_RECURSION_LIMIT and increment the
counter themselves.

__dev_queue_xmit() only checks and increments the counter in the no-queue
branch. The qdisc branch (__dev_xmit_skb() -> sch_direct_xmit()) does
neither.

So a chain of qdisc-backed tunnel devices is bounded only by
IP_TUNNEL_RECURSION_LIMIT. An example is gretap over gretap, which can be
built from a user namespace. That still allows 6 tunnel levels on 8K
stacks, and each tunnel level costs more stack than the ~1.4K level that
this patch treats as unsafe to allow 9 times.

Could that path still overflow the stack on the configurations this patch
targets?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217152434.3619277-1-tristmd%40gmail.com
