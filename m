Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157509;
	b=ulSHFymidSdr6UT/TBfKkrdKydnbf+Z48zeHotBHOnnYYD8/x6cmWKMEsYU4g3lKAemQ
	 Ps42LtKCZRlH6Q8W8xCNoFyQrdQiZaV/e5fdLrBd6rYVqDz3IojibqpAgd51JNFWCzZGK
	 lVoIXOkuEgjc3h9BTM6nlr3C87lOsrmhkbVXcl3gIC1bKpVkwITCDaMc04/QphUUCzq8S
	 7gW2qEaQDpt9XTBLOWRVZxwuU8HuwM4fO6Zs/FlIDY8qGiwCP6NlM1RATr3GoxGvlIG6A
	 qF0GHEFWHYTEihrLZdQ78F+2OFCFpdAfZMAleQQKv7jKAIeXYvNEurNEzCZHCEjiKWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157509;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=XbZoeHZocDpOMax5x2HgfdQdSryRPRq8nDyyMmkizXc=;
	b=PzTxGHu78PsP64Iu8aOx2N+k9DVsyGG8IcFLi0CRuSl/8YmGO2dE/u0qpEiA2dtofysO
	 7y7XWyCW/oCIW88O24+ft7fxjy16DKPHrOBkM0BygZpujKCXtPT653CO0RlUsjNerzLtl
	 Ygph5yN3Fn+xt25S6wu0h4ZLr72Y/jVFHLJaI7QsyWvPXfSC6RRdU+JwNLlJ8gFZK34W9
	 UCNnOaM8bpVxQ+0EhhZYY7wNdD7n6HtCJpxe2H5mVPvRPXvxJU2aQUFnwhSk4GijhXA+/
	 kyJ4s4n6GeVRdwLVnW4HlM9lteg3xQpqwph6jrT+TkGK5ayKHX0P9QVxcgR7X9qrXHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HqKwOOIs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60982606A31D;
	Sun, 13 Dec 2026 10:25:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HqKwOOIs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D9521F00936;
	Sun, 13 Dec 2026 10:25:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797157509;
	bh=XbZoeHZocDpOMax5x2HgfdQdSryRPRq8nDyyMmkizXc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=HqKwOOIsAjRzD+V/RYSFP5RyaJAe98ldqGOo0RZe3Qgwv0Blw/a8lZQNicG9Ll4Fw
	 7RYMbtpSIiM3bIO8nWpAZwwsguwBRIyxypTld5ZNKHLgyU+q75j2l5xvAxk9WxQxkJ
	 ggfdthGIOKs7/w1YfRux38x6HE9RpxVtcP3z089BfNk+S0JOx0cLOZytC75q8bKPLu
	 q4zPKwXOJIDDkkZQo26GbsqPw3BMlwekvMi1K5+mBgz9FwNkPr/DFz48Pg5MgJe7gz
	 YVbsV8U+XwEXJrGkMQVdKS3aq3MXUm6hTmLmlHO/Ac6ZvdyMYBJtI4HhJ/42jsxnxf
	 Fb+pgJeg2YKHQ==
Subject: Re: [PATCH net v2] octeontx2-af: mcs: validate ctrlpktrule index,
 type, and ownership
From: netdev-bot+sashiko@kernel.org
To: zihengw03@163.com
Cc: sgoutham@marvell.com, rkannoth@marvell.com, gakula@marvell.com,
 sbhatta@marvell.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Sun, 13 Dec 2026 10:25:07 +0000
Message-ID: <179715750780.3136.4916792940106043374@kernel.org>
In-Reply-To: <20261209100339.2310082-1-zihengw03@163.com>
References: <20261209100339.2310082-1-zihengw03@163.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The ownership and per-type range checks this patch adds to
  mcs_ctrlpktrule_write() do not stop one function from overwriting…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it is the same
  bug the patch fixes in mcs_free_ctrlpktrule(), sitting in the general…

--

octeontx2-af: mcs: validate ctrlpktrule index, type, and ownership

This patch hardens the MCS control packet rule mailbox handlers. It
snapshots request fields with READ_ONCE(), rejects unknown rule types and
limits allocations to the per-type slot range. It also adds bounds and
ownership checks to the free and write paths, and the write path now
takes rvu->rsrc_lock.

> diff --git a/drivers/net/ethernet/marvell/octeontx2/af/mcs.c b/drivers/net/ethernet/marvell/octeontx2/af/mcs.c
> index 6784c0a6be547..c0086fc5a955b 100644
> --- a/drivers/net/ethernet/marvell/octeontx2/af/mcs.c
> +++ b/drivers/net/ethernet/marvell/octeontx2/af/mcs.c

[ ... ]

> @@ -601,97 +606,133 @@ int mcs_free_ctrlpktrule(struct mcs *mcs, struct mcs_free_ctrl_pkt_rule_req *req
>  		return 0;
>  	}
>  
> -	rc = mcs_free_rsrc(&map->ctrlpktrule, map->ctrlpktrule2pf_map, req->rule_idx, pcifunc);
> +	if (rule_idx >= map->ctrlpktrule.max)
> +		return -EINVAL;
> +
> +	rc = mcs_free_rsrc(&map->ctrlpktrule, map->ctrlpktrule2pf_map, rule_idx, pcifunc);
> +	if (rc)
> +		return rc;
> +
>  	dis = mcs_reg_read(mcs, reg);
> -	dis &= ~BIT_ULL(req->rule_idx);
> +	dis &= ~BIT_ULL(rule_idx);
>  	mcs_reg_write(mcs, reg, dis);
>  
> -	return rc;
> +	return 0;
>  }

[Severity: High]
This isn't a bug introduced by this patch, but the pattern fixed here
still exists in rvu_mbox_handler_mcs_free_resources() in mcs_rvu_if.c:

drivers/net/ethernet/marvell/octeontx2/af/mcs_rvu_if.c:rvu_mbox_handler_mcs_free_resources() {
    ...
	case MCS_RSRC_TYPE_FLOWID:
		rc = mcs_free_rsrc(&map->flow_ids, map->flowid2pf_map, req->rsrc_id, pcifunc);
		mcs_ena_dis_flowid_entry(mcs, req->rsrc_id, req->dir, false);
		break;
	case MCS_RSRC_TYPE_SECY:
		rc =  mcs_free_rsrc(&map->secy, map->secy2pf_map, req->rsrc_id, pcifunc);
		mcs_clear_secy_plcy(mcs, req->rsrc_id, req->dir);
		break;
    ...
}

req->rsrc_id is a u8 taken from the mailbox. mcs_free_rsrc() uses it to
index pf_map[rsrc_id] without a bounds check. flowid2pf_map, secy2pf_map
and sc2pf_map have 128 entries on CN10K-B and 64 on CNF10K-B.

Can an rsrc_id above the table size read past the end of the *2pf_map
array? If the out-of-bounds u16 happens to equal pcifunc, mcs_free_rsrc()
would also clear a bit past the end of the bitmap and store zero to
pf_map[rsrc_id].

rc is never checked, so the hardware teardown runs even when
mcs_free_rsrc() returns -EINVAL. Could a PF or VF pass another function's
rsrc_id and disable its TCAM flow entry, clear its SecY policy, or
disable its RX SC CAM entry?

The other write handlers in the same file have no bounds or ownership
checks either. rvu_mbox_handler_mcs_flowid_entry_write() still has:

	/* TODO validate the flowid */
	mcs_flowid_entry_write(mcs, req->data, req->mask,
			       req->flow_id, req->dir);

The same goes for the mcs_flowid_ena_entry, mcs_sa_plcy_write,
mcs_secy_plcy_write, mcs_rx_sc_cam_write and mcs_tx_sc_sa_map_write
handlers. The last one writes mcs->tx_sa_active[req->sc_id] with an
unchecked index.

Since this patch is tagged for stable as MCS mailbox hardening, should
these paths be covered too?

[ ... ]

>  	case MCS_CTRL_PKT_RULE_TYPE_RANGE:
> -		if (!(req->data0 & BIT_ULL(40)) || !(req->data1 & BIT_ULL(40)))
> +		if (rule_idx < MCS_CTRLPKT_DA_RANGE_RULE_OFFSET ||
> +		    rule_idx >= MCS_CTRLPKT_DA_RANGE_RULE_OFFSET +
> +				MCS_CTRLPKT_DA_RANGE_RULE_MAX)
> +			return -EINVAL;
> +		if (!(data0 & BIT_ULL(40)) || !(data1 & BIT_ULL(40)))
>  			return -EINVAL;
>  
> -		idx = req->rule_idx - MCS_CTRLPKT_DA_RANGE_RULE_OFFSET;
> -		if (req->dir == MCS_RX) {
> +		idx = rule_idx - MCS_CTRLPKT_DA_RANGE_RULE_OFFSET;
> +		if (dir == MCS_RX) {
>  			reg = MCSX_PEX_RX_SLAVE_RULE_DA_RANGE_MINX(idx);
> -			mcs_reg_write(mcs, reg, req->data0 & GENMASK_ULL(47, 0));
> +			mcs_reg_write(mcs, reg, data0 & GENMASK_ULL(47, 0));
>  			reg = MCSX_PEX_RX_SLAVE_RULE_DA_RANGE_MAXX(idx);
> -			mcs_reg_write(mcs, reg, req->data1 & GENMASK_ULL(47, 0));
> +			mcs_reg_write(mcs, reg, data1 & GENMASK_ULL(47, 0));

[Severity: High]
Do the new ownership and range checks stop one function from writing
another rule's registers here? In mcs_reg.h the DA_RANGE macros step 8
bytes per rule, but the MAX base is only 8 bytes after the MIN base:

#define MCSX_PEX_RX_SLAVE_RULE_DA_RANGE_MINX(a) ({	\
	...
	offset = 0x4040ull;				\
	...
	offset += (a) * 0x8ull;				\

#define MCSX_PEX_RX_SLAVE_RULE_DA_RANGE_MAXX(a) ({	\
	...
	offset = 0x4048ull;				\
	...
	offset += (a) * 0x8ull;				\

This makes DA_RANGE_MINX(1) the same address as DA_RANGE_MAXX(0).

The COMBO macros (MIN 0x4080, MAX 0x4088, ET 0x4090) overlap in the same
way:

  COMBO_MINX(1) == COMBO_MAXX(0)
  COMBO_MINX(2) == COMBO_ETX(0)

The CNF10K-B offsets and the TX macros use the same layout.

Say PF A owns RANGE rule 16 and PF B owns RANGE rule 17, which is just the
second allocation from offset 16. A write from PF B passes the new checks.
Its DA_RANGE_MINX(1) write would then land on rule 16's MAX register.
Would that overwrite PF A's upper bound while rule 16 is still enabled?

The real registers for RANGE rules 17-19 and COMBO rules 21-23 also seem
to never get programmed, but their enable bits still get set.

The commit message says the old code allowed "overwriting another rule's
registers". For that to be fixed, does the per-rule stride also need to
change (for example 0x10 for DA_RANGE and 0x18 for COMBO, checked against
the hardware manual)?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209100339.2310082-1-zihengw03%40163.com
