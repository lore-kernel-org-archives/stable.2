Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170281;
	b=taxRpH9V3y5JFb7vzwAEN+CcGs98EbBHNx8xUKjt2qYfSsbOcT1ZbeqmpwvBCWyDHh4d
	 /+A0tJrA3cMSu91zV/w+LmzRopJXhwJv9g3YvzfFOE3qFqOg7DDz4bJ6gc6YgrlMUt9ls
	 97vFyqWBI0gNXlRd0wdqdoceRrIMhzehkoBpYw0+6WIZSbZfcAWYRc2XBVJMT8CuuqvSj
	 lwnuqoOWxarc/HMOWQ1J9RYhmyzCsFNMqSPfkTSmEWacSqwUCZkTbxELPxFgM/JzJgXjd
	 bCTn5rd/J75WyVl1HrEcqWX6UonXpDSiekcfKJ2VVsH94qcHIyAZfVbRoVX6CS98Hwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170281;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+xoBxAmK3oWP2zW/k+qkCrP+bYaBZQ0nZVebg+lHupQ=;
	b=PbVMz6uqMZV85EpTNjdEoZoyOTQBIbRdYdNskeXsiEsy4Reh8bxxpu4BmgK+5QcQqNld
	 pZ6dvSe1vDy4Vrp7nDo/iyA5Hrx+XuobLOkHxFoGZQvKzQCzrfDBVcGuur6TbR6wruvjy
	 X2gctIw/nHl9pWExUFfakzoOHRRq1krgX+52Yp4NTVK/AlE02iYQCR7z/m9BQ3f0loezf
	 PqFv9YJ1kJPyMoM7A1M+KRh4BT0+mnDPg2BbYqaQphn7oRk2Lc7r6AfshT2pPDFkYwKad
	 5/f7Ka9/pelvsLXzuKim0OVVjuQd+PeRl+z+pT1kpm/qJvpPUjYb5GMmFLUPN8Wk/5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RzNe7u2l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2793D606A31D;
	Sun, 13 Dec 2026 13:58:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RzNe7u2l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1EE81F00936;
	Sun, 13 Dec 2026 13:57:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797170280;
	bh=+xoBxAmK3oWP2zW/k+qkCrP+bYaBZQ0nZVebg+lHupQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=RzNe7u2lddHzcaIsqfFx9OM9jee9cBTrn8Fu0f4q8BpJHlbLIqi5YEwkJCfu87HR+
	 dj4j5OaFh9uQ9seUfZAmTGiKQoj19BOJxQ+hdui2yWSIeftzri1QXM9fxEpgjYvM/w
	 MOycLXJRBIWFLIwP7/P4znCV9EqjhtsuFPrlP5vS/zc+dTS3oQhtebnsjNw57B0IoP
	 FQQYa5GHvd48bNF2prVSPjbDzo2l5byypZxKqa+VAesF2Q/eIIeasCttZQehfzLFpS
	 /DqiRycH5Lm3X3MjEoxHlJsk+0nEn0ov9HCPa83qQofk/Kt73q/poqGMKyl8uKTsIy
	 blk8DB9+ggt9w==
Subject:
 Re: [PATCH net] net/ncsi: validate table sizes in Get Parameters responses
From: netdev-bot+sashiko@kernel.org
To: aambrozewicz@nvidia.com
Cc: netdev@vger.kernel.org, sam@mendozajonas.com, fercerpav@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, gshan@redhat.com,
 elb12345@hotmail.co.uk, yuxiaozhang@google.com, michael.bommarito@gmail.com,
 kattamurivamsikrishna17@gmail.com, stable@vger.kernel.org
Date: Sun, 13 Dec 2026 13:57:59 +0000
Message-ID: <179717027905.3136.17962750747770288452@kernel.org>
In-Reply-To: <20261209125650.3016989-1-aambrozewicz@nvidia.com>
References: <20261209125650.3016989-1-aambrozewicz@nvidia.com>
X-sashiko-severity: Critical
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

Critical: 1 · High: 0 (1) · Medium: 3 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] The patch caps the Get Parameters counts at the enable-flag
  widths (8 MAC, 16 VLAN).
- [Medium] A short Get Parameters response is still read past its end
  before the new check runs.
- [Medium] net/ncsi: pskb_may_pull() called on shared skb in
  ncsi_rsp_handler_gp()
- [Medium] net/ncsi: TOCTOU race in unlocked filter checks in
  ncsi_rsp_handler_gp()

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it is the same
  count-driven over-read the patch fixes for Get Parameters.

--

net/ncsi: validate table sizes in Get Parameters responses

This commit adds length and count checks to ncsi_rsp_handler_gp(). It
pulls the response and rejects it unless the response holds the fixed
part and both tables, Get Capabilities has allocated the channel's
tables, and the MAC and VLAN counts fit both those tables and the enable
flag widths. It also changes the ncsi_rcv_rsp() error logs to use the
handler's type, because the pull may free the old header.

Link: https://lore.kernel.org/r/AS8P251MB0001747FE185395C4303F511C8BD2@AS8P251MB0001.EURP251.PROD.OUTLOOK.COM [1]

> diff --git a/net/ncsi/ncsi-rsp.c b/net/ncsi/ncsi-rsp.c
> index 84cc8ac0ca2f8..3187513d62e15 100644
> --- a/net/ncsi/ncsi-rsp.c
> +++ b/net/ncsi/ncsi-rsp.c

[ ... ]

> @@ -864,6 +869,35 @@ static int ncsi_rsp_handler_gp(struct ncsi_request *nr)
>  	if (!nc)
>  		return -ENODEV;
>  
> +	/* Check the fixed part before reading the table sizes, then that the
> +	 * tables fit the packet, their enable flags (DSP0222 1.2.1 Tables 95
> +	 * and 96) and the tables sized from Get Capabilities.
> +	 */
> +	len = ntohs(rsp->rsp.common.length);
> +	if (len < NCSI_RSP_GP_FIXED_LEN ||
> +	    !pskb_may_pull(nr->rsp, sizeof(struct ncsi_pkt_hdr) + len))
> +		return -EINVAL;

[Severity: Medium]
This pull is new to ncsi_rsp_handler_gp(). Is nr->rsp guaranteed to
be unshared when it runs?

ncsi_rcv_rsp() is the packet_type handler that ncsi_register_dev()
registers with dev_add_pack(), and it stores the skb in nr->rsp
without calling skb_share_check(). When another ETH_P_NCSI packet_type
follows ndp->ptype, deliver_skb() takes an extra reference before
calling ncsi_rcv_rsp(). One example is an AF_PACKET socket bound to
ETH_P_NCSI. In that case skb_shared(nr->rsp) is true by the time this
pskb_may_pull() runs.

If the response is non-linear and the linear area lacks the tailroom
for the pull, or the skb is cloned, __pskb_pull_tail() calls
pskb_expand_head(). That hits DEBUG_NET_WARN_ON_ONCE() on a shared skb
and fails, so a valid Get Parameters response is rejected with
-EINVAL. With CONFIG_FAIL_SKB_REALLOC this also happens for linear
responses.

Otherwise __pskb_pull_tail() skips the expand and rewrites skb->tail,
skb->data_len and skb_shinfo(skb)->frags in place. That skb is still
held by the other handler.

The notes below the --- line leave unsharing to Yuxiao Zhang's pending
series. This patch, though, is marked for stable and adds the pull on
its own. Should ncsi_rcv_rsp() call skb_share_check() before storing
the skb in nr->rsp as part of this patch? Or should the backport
depend on that series?

[Severity: Medium]
The commit message says "A short response is read past its end". Can a
short Get Parameters response still be read past its end before this
check runs?

GP is registered with payload -1. ncsi_rcv_rsp() therefore takes the
length from the packet and passes it to ncsi_validate_rsp_pkt():

	payload = nrh->payload;
	if (payload < 0)
		payload = ntohs(hdr->length);
	ret = ncsi_validate_rsp_pkt(nr, payload);

Once code and reason are zero, ncsi_validate_rsp_pkt() reads the checksum
word and may checksum the whole claimed payload. Neither is bounded by
skb->len:

	pchecksum = (__be32 *)((void *)(h + 1) + ALIGN(payload, 4) - 4);
	if (ntohl(*pchecksum) == 0)
		return 0;

	checksum = ncsi_calculate_checksum((unsigned char *)h,
					   sizeof(*h) + payload - 4);

Take a short frame with a length field of 0xffff. Wouldn't this read
about 64 KB past the packet before ncsi_rsp_handler_gp() reaches the new
pskb_may_pull()?

The notes below the --- line say the checksum read is not covered here
and leave it to Yuxiao Zhang's pending series. Could the commit message
be narrowed so it doesn't claim the short-response over-read is fixed for
Get Parameters?

> +
> +	/* The pull may have moved the data */
> +	rsp = (struct ncsi_rsp_gp_pkt *)skb_network_header(nr->rsp);
> +	mac_cnt = rsp->mac_cnt;
> +	vlan_cnt = rsp->vlan_cnt;
> +	ncmf = &nc->mac_filter;
> +	ncvf = &nc->vlan_filter;
> +	/* No tables: Get Capabilities has not run, or failed to allocate */
> +	if (!ncmf->addrs || !ncvf->vids)
> +		return -EINVAL;
> +
> +	if (mac_cnt > BITS_PER_TYPE(rsp->mac_enable) ||
> +	    mac_cnt > ncmf->n_uc + ncmf->n_mc + ncmf->n_mixed ||
> +	    vlan_cnt > BITS_PER_TYPE(rsp->vlan_enable) ||
> +	    vlan_cnt > ncvf->n_vids)
> +		return -ERANGE;

[Severity: Medium]
These checks read nc->mac_filter and nc->vlan_filter without nc->lock.
The lock is only taken later, separately, around the MAC and VLAN copy
loops. Can the tables change in between?

ncsi_rcv_rsp() drops ndp->lock before calling nrh->handler(). It picks
the handler from the response type and matches the request by
instance ID only. ncsi_rsp_handler_gc() replaces addrs, vids and their
counts without taking nc->lock.

Suppose a Get Capabilities response for the same channel is handled on
another CPU after this function has checked mac_cnt and vlan_cnt
against the old tables. The copy loops then index the new ones:

- With smaller counts, the memcpy() into ncmf->addrs or the store into
  ncvf->vids writes past the new allocation.
- With zero counts, they hit ZERO_SIZE_PTR.
- After a failed allocation, they hit NULL.

ncsi_rsp_handler_gc() also stores the pointer and the counts
separately. Between those stores, this function can see the new
pointer with the old counts.

This needs two responses for the same channel processed concurrently.
That could happen while probing with several requests outstanding, or
with netlink NCSI_CMD_SEND_CMD requests in flight next to driver ones.

Would it make sense to do the NULL and size checks and both copy loops
under one nc->lock section? ncsi_rsp_handler_gc() would then also need
to publish the new tables under nc->lock. Or is the NC-SI receive path
serialized in a way that rules this out?

[Severity: Critical]
These caps keep ncsi_rsp_handler_gp() inside the u64 bitmap. Can the
bitmap still overflow into the table pointer through the Get Capabilities
counts?

Among the harms it fixes, the commit message lists "64 or more overflow
the bitmap into the table pointer after it". The check here uses the Get
Capabilities counts as table bounds, but nothing keeps those counts within
the 64-bit bitmap. In net/ncsi/internal.h:

struct ncsi_channel_vlan_filter {
	u8	n_vids;
	u64	bitmap;
	u16	*vids;
};

ncsi_rsp_handler_gc() stores the controller-supplied count (up to 255)
without capping it at 64, and marks every bit active:

	nc->vlan_filter.bitmap = U64_MAX;
	nc->vlan_filter.n_vids = rsp->vlan_cnt;

On the next channel configuration, the config_clear_vids state calls
clear_one_vid() until the scan comes back empty:

	index = find_first_bit(bitmap, ncf->n_vids);
	...
	clear_bit(index, bitmap);
	ncf->vids[index] = 0;

Once bits 0..63 are cleared, wouldn't find_first_bit() find set bits
inside the vids pointer itself? clear_bit() would then flip a bit of
vids, and the store would write through the corrupted pointer. Each later
pass corrupts it further, until the writes land near NULL.

The same mismatch seems to exist elsewhere:

- set_one_vid(): find_first_zero_bit() and set_bit() are bounded only by
  n_vids.
- ncsi_rsp_handler_svf(): set_bit() at cmd->index - 1 is checked only
  against n_vids.
- ncsi_write_channel_info() in ncsi-netlink.c: find_next_bit() runs over
  n_vids bits of &ncf->bitmap.

On the MAC side, ncsi_rsp_handler_sma() only checks cmd->index against
n_uc + n_mc + n_mixed (up to 765) before set_bit(cmd->index - 1, bitmap).
The addrs pointer follows that bitmap as well.

Because the handler is chosen by response type, a GC-type response
matched to any outstanding instance ID reaches ncsi_rsp_handler_gc().

Would capping the Get Capabilities counts at 64 in ncsi_rsp_handler_gc(),
or sizing the bitmaps from them, be needed to fully close this?

> +
> +	if (len < NCSI_RSP_GP_FIXED_LEN + mac_cnt * ETH_ALEN +
> +		  vlan_cnt * sizeof(__be16))
> +		return -EINVAL;

[Severity: High]
This isn't a bug introduced by this patch, but ncsi_rsp_handler_gmcma()
has the same count-driven over-read that this patch fixes for Get
Parameters.

It is also registered with payload -1. It loops over the
controller-supplied address_count (up to 255) without checking it against
the length field or skb->len:

	for (i = 0; i < rsp->address_count; i++) {
		netdev_info(ndev, "NCSI: MAC address %d: %02x:%02x:%02x:%02x:%02x:%02x\n",
			    i, rsp->addresses[i][0], rsp->addresses[i][1],
			    ...

Could a short response with a large address_count read up to 1530 bytes
past the packet? For linear RX skbs such as ftgmac100's, that runs into
skb_shared_info. The bytes are printed to the kernel log.

The first entry that looks like a valid unicast address is then copied
into ndp->pending_mac:

	memcpy(saddr->__data, rsp->addresses[i], ETH_ALEN);

config_apply_mac later sets it as the device MAC with
dev_set_mac_address().

The driver sends GMCMA itself on NC-SI 1.2+ controllers. A GMCMA-type
response matched by instance ID to any other outstanding request also
reaches this handler.

Would the same pskb_may_pull() and count check be wanted there?

> +
>  	/* Modes with explicit enabled indications */
>  	if (ntohl(rsp->valid_modes) & 0x1) {	/* BC filter mode */
>  		nc->modes[NCSI_MODE_BC].enable = 1;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209125650.3016989-1-aambrozewicz%40nvidia.com
