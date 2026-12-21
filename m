Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797821453;
	b=lXIgRIV14AyDWG7qrUm6AmzL7Er1Xjabcj0HmucN2z7j3mTX4zra4jIIFDSGHRj5FzZx
	 mJF6E88xhFnEk1PkbyAeV8BBFehPnlKdCJp9HABxeWoFXbpn0GRDPwzPbeA+UGoFV0e/H
	 C6g5IGFo8ipEvnIeaynqfVbdoejP1Bds84AHvZlAY16BLoNYPewbtHwBxErau2vQ+8TfZ
	 w6RKOYa1szf17UihxwsxQnmA7CbP0N4gHVoJsxLFsKMYjveXBIqrWhx/0Ph7k8LAEFpBP
	 S3Fk833RyWoCOstXx/xclxVcU1FLEu/B67y4ezC7RbsoGLLtvzAKzET7uD7JDmk3CWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797821453;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=R8J/MRo75C81RT+2KKL9pMvJ4mLBj++gHS/Qi3hyC/c=;
	b=iL3E6DEKV5H1wzm+HGTSZ/BJ80F9kDhKYq8RBNXF9B+43ekCR0gtTxTKMQqsDQRYLS83
	 dbcNHpjlQjSP0v92hmN1Brq7/SQUvDP7PTZW/j9ZliNhOpB+SPomNH3FFBSCdHHHCWmhH
	 4GKz6Qel/xg4mVhn4rwxPMPMdUGsdHXYHZ09X2/8YjHQWT6BM3NxRbhsTq43MEPTcZ3nW
	 UOPXJF9gMMaGQlQDnJQKR2sYhpKjK253zBWBuTMtKfMt5Lc12LS2dXOfGsdhCl9bTHa+z
	 bBpoN6X7buGWoBso8b17j8AJO2gr3HMmqzSyHUeZTE+u3P2RSb8S8spA1G4nTHVeuOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ocWj3RJs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EFF5606A31A;
	Mon, 21 Dec 2026 02:50:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ocWj3RJs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA9781F000D9;
	Mon, 21 Dec 2026 02:50:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797821453;
	bh=R8J/MRo75C81RT+2KKL9pMvJ4mLBj++gHS/Qi3hyC/c=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ocWj3RJsBYySOmdPvis5LMr37JzFzye5TfOH7D1TFHmMdYihBu8SpzOdMox9KMrN8
	 XOmtRUWegKdt/yDl+EA10mHMcVCn6rY+SHvsSw4tBfu6jp3KMqnEZonlcNP6E/3TYG
	 bqmcH3GnpAyn9AAK/W/1ZFFB+xoG7rtqarvCfohko1hf5lpaWH1acRc2b9lDgy91vw
	 avQ91fTzFZPoQsZsqAPrSW6KsyLMRxFAsdvkPzYlcgzvdsYKcQ+Bg6i87I+VgN+f0E
	 2eSMcHzhRZpeHNz1yVuQxKkjyNYsOOEe/qadH3ACQ8oE9MF/lcg26USIyRml9IH1YE
	 DahnU/qU6aslQ==
Subject: Re: [PATCH net] cxgb4: bound the ETHTOOL_GRXCLSRLALL filter walk
From: netdev-bot+sashiko@kernel.org
To: justiceupholdyqm@gmail.com
Cc: netdev@vger.kernel.org, bharat@chelsio.com, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, kuba@kernel.org
Date: Mon, 21 Dec 2026 02:50:52 +0000
Message-ID: <179782145232.3147.10034497678588632532@kernel.org>
In-Reply-To: <CA+TLk-7Ep8k1zeOocsPA_Xn3i+qmx62-nBj5wYQY6TxRMF0-ww@mail.gmail.com>
References: <CA+TLk-7Ep8k1zeOocsPA_Xn3i+qmx62-nBj5wYQY6TxRMF0-ww@mail.gmail.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 3 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new bounded GRXCLSRLALL loop in get_rxnfc() swallows every
  non-zero return from cxgb4_ntuple_get_filter(), including the global…
- [Low] The authorship and the DCO sign-off do not match.
- [Low] The stated testing does not cover the code that was submitted.
- [Low] The commit message understates part of what the patch fixes.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the filter-
  table walk that the patch rewrites reaches an unguarded and…
- [Low] This problem wasn't introduced by this patch, but
  ETHTOOL_GRXCLSRLALL in get_rxnfc() still reports a truncated list as…

--

cxgb4: bound the ETHTOOL_GRXCLSRLALL filter walk

This patch bounds the ETHTOOL_GRXCLSRLALL loop in get_rxnfc() by the
filter table size (nentries), so the loop can no longer spin with RTNL
held. It also returns the number of locations found in rule_cnt. It adds
NULL checks for adap->ethtool_filters in the GRXCLSRLCNT and GRXCLSRLALL
paths.

> Walk the filter table once, bounded by nentries, and stop when the
> caller's buffer is full.  Return the number of locations found, and
> do not dereference a filter table that failed to initialize.

[Severity: Low]
The new adap->ethtool_filters NULL checks fix a different bug from the
unbounded walk. adap->ethtool_filters stays NULL in three cases:

  - init_one() takes the goto fw_attach_fail path
  - tid_init() fails
  - cxgb4_init_ethtool_filters() fails

In all three cases the port netdevs are still registered with
cxgb_ethtool_ops.

__dev_ethtool() lets any user issue ETHTOOL_GRXCLSRLCNT and
ETHTOOL_GRXCLSRLALL. Before this patch, a plain "ethtool -n ethX" from
an unprivileged user could therefore oops the kernel.

Could the commit message describe this unprivileged NULL pointer
dereference explicitly, or could the fix go in its own patch? As written,
the subject only mentions the loop bound.

> Fixes: 27ee29936443 ("cxgb4: add support to fetch ethtool n-tuple filters")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hanyang Zhou <JusticeUphold@gmail.com>

[Severity: Low]
The Author: line is "Uphold Justice <justiceupholdyqm@gmail.com>". The
only sign-off is from "Hanyang Zhou <JusticeUphold@gmail.com>", and there
is no From: line in the body.

Could the author identity and the Signed-off-by be made to match?
checkpatch will report a missing sign-off from the patch author.

> Compile-tested cxgb4_ethtool.o with GCC 11.4 on a v5.15 source tree.

[Severity: Low]
Is this the diff that was actually built? In get_rxnfc(), the hunk
context has switch (info->cmd) { followed directly by
case ETHTOOL_GRXCLSRLCNT:. That layout only exists after the ETHTOOL_GRXFH
case moved to cxgb4_get_rxfh_fields() (8d90593fd539) and the
ETHTOOL_GRXRINGS case moved to get_rx_ring_count() (ceec168d03db).

In v5.15 and in 27ee29936443, this comes right before GRXCLSRLCNT:

	case ETHTOOL_GRXRINGS:
		info->data = pi->nqsets;
		return 0;
	case ETHTOOL_GRXCLSRLCNT:

So the patch as posted can't apply to v5.15, and older stable trees will
need a separate backport. Could the testing note describe what was
actually built?

> diff --git a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
> index c72c0bcd45c80..def63d0d117c5 100644
> --- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
> +++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
> @@ -1801,19 +1801,24 @@ static int get_rxnfc(struct net_device *dev, struct ethtool_rxnfc *info,
>  
>  	switch (info->cmd) {
>  	case ETHTOOL_GRXCLSRLCNT:
> +		if (!adap->ethtool_filters)
> +			return -EOPNOTSUPP;
>  		info->rule_cnt =
>  		       adap->ethtool_filters->port[pi->port_id].in_use;
>  		return 0;
>  	case ETHTOOL_GRXCLSRULE:
>  		return cxgb4_ntuple_get_filter(dev, info, info->fs.location);
>  	case ETHTOOL_GRXCLSRLALL:
> +		if (!adap->ethtool_filters)
> +			return -EOPNOTSUPP;
>  		info->data = adap->ethtool_filters->nentries;
> -		while (count < info->rule_cnt) {
> +		for (index = 0; index < adap->ethtool_filters->nentries &&
> +		     count < info->rule_cnt; index++) {
>  			ret = cxgb4_ntuple_get_filter(dev, info, index);

[Severity: High]
This is a pre-existing issue and was not introduced by this patch. The
walk being rewritten here calls into an unguarded, unsynchronized
dereference in cxgb4_ntuple_get_filter():

	ftid = adap->ethtool_filters->port[pi->port_id].loc_array[loc];

	/* Fetch filter_entry */
	f = cxgb4_get_filter_entry(adap, ftid);

	cxgb4_fill_filter_rule(&cmd->fs, &f->fs);

For hash filters, cxgb4_get_filter_entry() returns lookup_tid(), which
is t->tid_tab[tid]. f is never checked for NULL.

remove_one() calls clear_all_filters() without RTNL. It does this before
it sets CXGB4_SHUTTING_DOWN, and before cxgb_down() and
unregister_netdev():

remove_one()
  clear_all_filters()
    cxgb4_del_filter()
      ... firmware reply, softirq ...
      hash_del_filter_rpl()
        cxgb4_remove_tid()   /* tid_tab[tid] = NULL */
        kfree(f)

Nothing clears ethtool_filters->port[].bmap, loc_array or in_use, and
CXGB4_FULL_INIT_DONE is still set at this point.

Can a concurrent unprivileged GRXCLSRULE or GRXCLSRLALL, which holds only
RTNL, pass every check in cxgb4_ntuple_get_filter()? If so, it would
either oops on a NULL f inside cxgb4_fill_filter_rule(), or copy a
kfree()d filter_entry back to userspace.

TCAM and hpftid entries live in arrays and are not freed, so this looks
limited to hash filters on is_hashfilter() adapters. remove_one() is the
only caller of clear_all_filters(), so plain ifdown/ifup does not leave
stale bits behind.

>  			if (!ret)
>  				rules[count++] = index;
> -			index++;
>  		}
> +		info->rule_cnt = count;
>  		return 0;

[Severity: Medium]
While CXGB4_FULL_INIT_DONE is clear, cxgb4_ntuple_get_filter() returns
-EAGAIN for every location before it looks at the bitmap:

	if (!(adap->flags & CXGB4_FULL_INIT_DONE))
		return -EAGAIN;

Is that error lost in the new loop? Every lookup fails, count stays 0,
and GRXCLSRLALL returns success with rule_cnt = 0.

cxgb_down() clears CXGB4_FULL_INIT_DONE but leaves the ethtool bmap,
loc_array and in_use in place. It is called from eeh_err_detected(),
eeh_reset_prepare() and remove_one(). cxgb_close() doesn't call it.

In that state:

  - GRXCLSRLCNT still reports in_use > 0
  - GRXCLSRULE returns -EAGAIN
  - GRXCLSRLALL now reports success with zero locations

Some callers loop over the count from GRXCLSRLCNT rather than the
rule_cnt returned here: ethtool_get_max_rxnfc_channel() and
ethtool_check_rss_ctx_busy() in net/ethtool/common.c, and the userspace
rxclass_rule_getall(). They end up reading zero-filled rule_locs[]
slots.

Before this patch, this state made the loop spin with RTNL held. The
patch turns that into a misleading success instead of an error.

Would it make sense to check CXGB4_FULL_INIT_DONE up front and return
-EAGAIN, as GRXCLSRULE, SRXCLSRLINS and SRXCLSRLDEL already do?

[Severity: Low]
This isn't a bug introduced by this patch, but a truncated list is still
reported as complete. If the caller's buffer is smaller than the number
of installed filters, the loop stops on count < info->rule_cnt and
returns 0 with rule_cnt equal to the buffer capacity.

The uapi kernel-doc for struct ethtool_rxnfc says:

 * On return, @data is the size
 * of the rule table, @rule_cnt is the number of defined rules, and
 * @rule_locs contains the locations of the defined rules.

Other drivers return -EMSGSIZE in this case, for example
ixgbe_get_ethtool_fdir_all():

		if (cnt == cmd->rule_cnt)
			return -EMSGSIZE;

Should cxgb4 do the same? A caller that races with a rule insert between
GRXCLSRLCNT and GRXCLSRLALL would then get an error it can retry on,
instead of a silently incomplete list.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/CA%2BTLk-7Ep8k1zeOocsPA_Xn3i%2Bqmx62-nBj5wYQY6TxRMF0-ww%40mail.gmail.com
