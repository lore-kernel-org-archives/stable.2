Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811831;
	b=HXvbHRVHoUHxCoBoSRXEx64dQpnsNvZNs9E87A+mRM00/hn0wqjKLtxynowg7L5O1oGC
	 mPlaBiitMX6hj3w0B+sAWER/ayt5kO0IT+mvCz9eXuqNZmVsmspwQcvWxfiWCBGmMN3e6
	 OzFz4KGuVTpDvzsjnAMQg3zv0rsDhYFF9P8Vyu2jroynnJ2vZ4vGbT40Qgj5QJY0wwk3G
	 hdP+hi3eVyhM4S9R3E19NMUQzrxd17WpeOvQWp70M28ATmtu7D6fuu5pWugwG0utrs6wP
	 dnky69Q4ft+DnD+dXomqqJe34NR1dS4rZq58gIWYXNnWuzU3KNQl/WWRndZhkSujpPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811831;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=cV7KZU2fYqeg99mY52q8T8u28ElMIh0YT8cw/XLkMmY=;
	b=Bmnwm39D+KrSNxTbQwBex4iMBSphCER6qtS0NhIrNNGdOHOs2w+trfqNr65MlrEDKa5g
	 UBRnftreqZpSIg8oc7eLRC38qe+Y2j3UU2w5fYkCeHkDQtsQQImOLaMwDRUWWzn+HJEPg
	 GVxfEEK7zmj1pV3yRRG6qPh/+KzWqqPQ2D3r9LvdDP+3bjkl+/bNO2QvLHJ8lS2O8ZAQt
	 xmwMhwjrFKJE7uwgLrWctMHZ5M58hrLdwupYLp9zRL2yYZOQPOjqd0iieMHX4TlU0Gyfn
	 zQwxQPSb6rWfneb0oaKlOH+Fg/jqxSaqUL4k60/z+IesqwvgNhR8KiF1XhGl5jvgiDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q1YiFp+3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9526606A32F;
	Wed,  9 Dec 2026 10:23:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q1YiFp+3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D09741F0092B;
	Wed,  9 Dec 2026 10:23:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796811831;
	bh=cV7KZU2fYqeg99mY52q8T8u28ElMIh0YT8cw/XLkMmY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Q1YiFp+3svcZfELTes0jPmJqBJiwbRXukBppQHZQxnCi2l6/3TV0RUuCJjS7dmJYW
	 YqLrrdkNsuRG2Gl+pMmeGjJSnfGk2KXqLA5YgTfJkLTkp2nI/g7xAtKg8oKCxZUhEB
	 yQ1tBlabjhrJR85+9/9x/XP5+VJdnXpol3hBtiNWsrsh20RnFllm50yFhKgABG5lHY
	 +TFEt2mPFiDnPqMkIJPO877hkrpqSM73cin6PoZ4MB2cKxAb13Rgc4Fy+e5tcc2jcq
	 W8thADe5VuQEZIpMgTJiss/d3b2ooUxQ44ZOAYLK93fTLrJGqOIGfilD7/eDsNRuVY
	 8U+LvUVacynRQ==
Subject:
 Re: [PATCH net] octeontx2-af: mcs: validate ctrlpktrule index and ownership
From: netdev-bot+sashiko@kernel.org
To: zihengw03@163.com
Cc: sgoutham@marvell.com, rkannoth@marvell.com, gakula@marvell.com,
 sbhatta@marvell.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Wed, 09 Dec 2026 10:23:50 +0000
Message-ID: <179681183037.3148.8102308536736296206@kernel.org>
In-Reply-To: <20261206074134.88987-1-zihengw03@163.com>
References: <20261206074134.88987-1-zihengw03@163.com>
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

Critical: 0 (1) · High: 1 (2) · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The ownership check this patch adds to mcs_ctrlpktrule_write()
  does not keep tenants apart in hardware, because the register macros…

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but several
  MCS write handlers reachable from the PF/VF mailbox use request-…
- [High] This problem wasn't introduced by this patch, but
  rvu_mbox_handler_mcs_free_resources() has the same two defects this…
- [High] This problem wasn't introduced by this patch, but
  rvu_mcs_flr_handler() calls mcs_free_all_rsrc() for RX and TX holding…

--

octeontx2-af: mcs: validate ctrlpktrule index and ownership

This patch adds bounds and ownership checks on req->rule_idx in
mcs_free_ctrlpktrule() and mcs_ctrlpktrule_write(). It also adds per-type
register range checks, rejects unknown rule_type values, and takes
rvu->rsrc_lock around the control packet rule write mailbox handler.

> diff --git a/drivers/net/ethernet/marvell/octeontx2/af/mcs.c b/drivers/net/ethernet/marvell/octeontx2/af/mcs.c
> index 6784c0a6be547..d74ebdc532abc 100644
> --- a/drivers/net/ethernet/marvell/octeontx2/af/mcs.c
> +++ b/drivers/net/ethernet/marvell/octeontx2/af/mcs.c
> @@ -601,21 +601,35 @@ int mcs_free_ctrlpktrule(struct mcs *mcs, struct mcs_free_ctrl_pkt_rule_req *req
>  		return 0;
>  	}
>  
> +	if (req->rule_idx >= map->ctrlpktrule.max)
> +		return -EINVAL;
> +
>  	rc = mcs_free_rsrc(&map->ctrlpktrule, map->ctrlpktrule2pf_map, req->rule_idx, pcifunc);
> +	if (rc)
> +		return rc;
> +
>  	dis = mcs_reg_read(mcs, reg);
>  	dis &= ~BIT_ULL(req->rule_idx);
>  	mcs_reg_write(mcs, reg, dis);
>  
> -	return rc;
> +	return 0;
>  }

[Severity: High]
This is a pre-existing issue, not one introduced by this patch.
rvu_mbox_handler_mcs_free_resources() in mcs_rvu_if.c appears to have the
same two problems that are being fixed here for mcs_free_ctrlpktrule():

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
	case MCS_RSRC_TYPE_SC:
		rc = mcs_free_rsrc(&map->sc, map->sc2pf_map, req->rsrc_id, pcifunc);
		/* Disable SC CAM only on RX side */
		if (req->dir == MCS_RX)
			mcs_ena_dis_sc_cam_entry(mcs, req->rsrc_id, false);
		break;
    ...
}

req->rsrc_id is a u8, and nothing checks it against flow_ids.max,
secy.max, sc.max or sa.max. The flowid/secy/sc maps have 64 entries on
CNF10KB and 128 on CN10KB, and the SA map has 128 or 256.

Can mcs_free_rsrc() read flowid2pf_map[] and the other maps out of bounds
when rsrc_id is past the end?

If the out-of-bounds u16 happens to equal pcifunc, mcs_free_rsrc() would
also run __clear_bit() past the end of the bitmap and store
pf_map[rsrc_id] = 0 out of bounds.

The handler also ignores rc before calling mcs_ena_dis_flowid_entry(),
mcs_clear_secy_plcy() and mcs_ena_dis_sc_cam_entry(). Could a VF use this
to tear down another tenant's flow-id TCAM entry, SecY policy or RX SC CAM
entry even though mcs_free_rsrc() returned -EINVAL?

>  
>  int mcs_ctrlpktrule_write(struct mcs *mcs, struct mcs_ctrl_pkt_rule_write_req *req)
>  {
> +	struct mcs_rsrc_map *map;
>  	u64 reg, enb;
>  	u64 idx;
>  
> +	map = (req->dir == MCS_RX) ? &mcs->rx : &mcs->tx;
> +	if (req->rule_idx >= map->ctrlpktrule.max ||
> +	    map->ctrlpktrule2pf_map[req->rule_idx] != req->hdr.pcifunc)
> +		return -EINVAL;
> +

[ ... ]

> @@ -637,6 +655,10 @@ int mcs_ctrlpktrule_write(struct mcs *mcs, struct mcs_ctrl_pkt_rule_write_req *r
>  		mcs_reg_write(mcs, reg, req->data0 & GENMASK_ULL(47, 0));
>  		break;
>  	case MCS_CTRL_PKT_RULE_TYPE_RANGE:
> +		if (req->rule_idx < MCS_CTRLPKT_DA_RANGE_RULE_OFFSET ||
> +		    req->rule_idx >= MCS_CTRLPKT_DA_RANGE_RULE_OFFSET +
> +				     MCS_CTRLPKT_DA_RANGE_RULE_MAX)
> +			return -EINVAL;
>  		if (!(req->data0 & BIT_ULL(40)) || !(req->data1 & BIT_ULL(40)))
>  			return -EINVAL;
>  

[Severity: High]
With the new ownership check in place, are RANGE and COMBO rules actually
kept apart in hardware? Each range rule has two registers, but the macros
in mcs_reg.h step only 8 bytes per index:

#define MCSX_PEX_RX_SLAVE_RULE_DA_RANGE_MINX(a) ({	\
	...
	offset = 0x4040ull;				\
	...
	offset += (a) * 0x8ull;				\
	offset; })

#define MCSX_PEX_RX_SLAVE_RULE_DA_RANGE_MAXX(a) ({	\
	...
	offset = 0x4048ull;				\
	...
	offset += (a) * 0x8ull;				\
	offset; })

That makes DA_RANGE_MINX(1) == 0x4048 == DA_RANGE_MAXX(0).

Suppose tenant A allocates RANGE rule 16 (idx 0) and tenant B allocates
rule 17 (idx 1). B's write passes the new bounds and ownership checks,
and then:

mcs_ctrlpktrule_write()
    idx = req->rule_idx - MCS_CTRLPKT_DA_RANGE_RULE_OFFSET;   /* 1 */
    reg = MCSX_PEX_RX_SLAVE_RULE_DA_RANGE_MINX(idx);          /* 0x4048 */
    mcs_reg_write(mcs, reg, req->data0 & GENMASK_ULL(47, 0));

Wouldn't that overwrite the MAX register of A's rule 16, whose enable bit
is still set?

COMBO rules have three registers each and the same 8 byte stride, so
COMBO_MINX(1) == COMBO_MAXX(0) and
COMBO_MINX(2) == COMBO_MAXX(1) == COMBO_ETX(0). The TX macros and the
mcs_blks > 1 offsets overlap in the same way.

The commit message says the old code was "allowing a VF to overwrite or
enable another tenant's rule". These macros come from the Fixes: target
cfc14181d497. For that claim to hold, should the stride also change
(0x10 for range, 0x18 for combo)?

[ ... ]

> diff --git a/drivers/net/ethernet/marvell/octeontx2/af/mcs_rvu_if.c b/drivers/net/ethernet/marvell/octeontx2/af/mcs_rvu_if.c
> index cd9cca5a9cf5c..d2cbc5bf2b467 100644
> --- a/drivers/net/ethernet/marvell/octeontx2/af/mcs_rvu_if.c
> +++ b/drivers/net/ethernet/marvell/octeontx2/af/mcs_rvu_if.c
> @@ -848,7 +848,9 @@ int rvu_mbox_handler_mcs_ctrl_pkt_rule_write(struct rvu *rvu,
>  
>  	mcs = mcs_get_pdata(req->mcs_id);
>  
> +	mutex_lock(&rvu->rsrc_lock);
>  	rc = mcs_ctrlpktrule_write(mcs, req);
> +	mutex_unlock(&rvu->rsrc_lock);
>  
>  	return rc;
>  }

[Severity: Critical]
This isn't a bug introduced by this patch. Several other MCS write
handlers in mcs_rvu_if.c also use indices from the request without any
bounds or ownership check.

rvu_mbox_handler_mcs_tx_sc_sa_map_write():

	mcs->mcs_ops->mcs_tx_sa_mem_map_write(mcs, req);
	mcs->tx_sa_active[req->sc_id] = req->tx_sa_active;

mcs_probe() allocates tx_sa_active with
alloc_mem(mcs, mcs->hw->sc_entries), which gives 64 u16 entries on
CNF10KB and 128 on CN10KB. sc_id is a u8. Can an sc_id at or above
sc_entries write past the end of tx_sa_active[]?

rvu_mbox_handler_mcs_sa_plcy_write():

	for (i = 0; i < req->sa_cnt; i++)
		mcs_sa_plcy_write(mcs, &req->plcy[i][0],
				  req->sa_index[i], req->dir);

In struct mcs_sa_plcy_write_req, plcy is u64 [2][9] and sa_index is
u8 [2], but sa_cnt is not bounded. Does an sa_cnt above 2 read past the
end of the request?

sa_index[] is also never checked against sa.max or sa2pf_map[]. Can a VF
overwrite another tenant's SA policy and key material this way?

rvu_mbox_handler_mcs_secy_plcy_write(),
rvu_mbox_handler_mcs_rx_sc_cam_write() and
rvu_mbox_handler_mcs_flowid_entry_write() also program entries at any
index without an ownership check. The last one even says so:

	/* TODO validate the flowid */
	mcs_flowid_entry_write(mcs, req->data, req->mask,
			       req->flow_id, req->dir);

[Severity: High]
This is a pre-existing issue, but it is related to the rsrc_lock added
here. rvu_mcs_flr_handler() frees the shared MCS bitmaps and pf_maps
without taking rvu->rsrc_lock:

rvu_flr_handler()                 /* runs on rvu->flr_wq */
  __rvu_flr_handler()             /* holds rvu->flr_lock only */
    rvu_mcs_flr_handler()
      mcs_free_all_rsrc()
        mcs_free_rsrc()
          rvu_free_rsrc()
            __clear_bit(id, rsrc->bmap);

Meanwhile, rvu_mbox_handler_mcs_alloc_resources() runs on the mbox
workqueue under rsrc_lock. It reaches rvu_alloc_rsrc(), which uses
find_first_zero_bit() and __set_bit(). Other FLR sub-handlers, such as
rvu_detach_rsrcs(), do take rsrc_lock.

Can an FLR of one PF/VF race with MCS_ALLOC_RESOURCES from another
function on the same bitmap word and lose one of the non-atomic updates?

That could leak an entry. It could also leave a SecY/SC/SA that is still
owned marked as free, so it gets handed out to a second tenant.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261206074134.88987-1-zihengw03%40163.com
