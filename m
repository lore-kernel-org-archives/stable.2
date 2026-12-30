Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660393;
	b=xHXs/DJvW71tD2Nj0vpgHE+U/YoqmIyaA11o97RrD/hR4NAUZvG+0vNtaxgcZx8thm2r
	 UulcDbyHyP0hoMuzH3sbj9Izll7v6uFpNpypQBEjFUWfSDfPgpn6B2NjshrgOBib9C8fy
	 JiD8AVftks9pniADPGm2XAfaXjSXFOPFiRqoxLSSZQW0PlJzxt+BdNx3iipX4dvijiNfs
	 5xLbAESzYJMff6jhDyQshcsCqU2qK7uJ9f09te2hFmmjv5uld2omw3d9G4LHSVtSER39z
	 50dm2dZ02zGIxhnrO3KFKQurHzSafiVsgC80pDysmwEGZW0lytdJO5hPb6uIypXC1Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660393;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JQftmKOJb1CiJtllyEuiD9fZJWOBqk8yAw49xctrTAE=;
	b=lio3LpWGDPXaDY2FQWX5KcnzCtW/REW0laD+JNEBtcUjeulZ1xLsMHp8x0cZ3lV9yd4T
	 M4daCZU0mwDtL+SonVC47pcJInrziIFhlKolF8LoleL7H5FxwVv/beDrWDVKDHaqUW3va
	 Dg4IPVIAaix0eXBVpP6sTu0oCYsBtVBTqpoUr0MhaRcjz+0AkzHM4WJf7Xr0SBqKhLo9N
	 CFvoiPlIcc4dkaJovbCGhXNzsFZHXelwtRDUjT/GWBNuqGntSp7GNNtZ7At7pl5eF1WBG
	 +htvwDZHCNzd8oCgC0Kpchtf6nJ+ttIA607ZYPHAnomlZp9WbG5hDJKzHVPp5JLSIuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W6ChQJDE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76AAD606A31F;
	Wed, 30 Dec 2026 19:53:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W6ChQJDE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB6291F000DA;
	Wed, 30 Dec 2026 19:53:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660393;
	bh=JQftmKOJb1CiJtllyEuiD9fZJWOBqk8yAw49xctrTAE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W6ChQJDEMu8MDYPJfpipzGGpQD9Bk5cKtzRwwq+JR+G9/acP0JNf6zFz0dkqQQRFk
	 3DFzKMAN9MFKkmCxCQPIsUZfOiz8hVqoKQ3UpKuTggCOvdktBtzDBm9S6kHysUm0Gn
	 wqLpXL0JFjll4ynab54RAcjfDI5EUfKo7Fm0YongsIf5esshP/mconsjTrNufU5g4x
	 q15z5DJv5qTr9yUvC4HWNuHiM0jsR/1K5wv6//O7oVqrkB6Xp+szwuHPL8pzRVwCqB
	 D7xoGBMzBv/CR46pcfd+1+X/lcrrkopq/Hw5q38hyQzDwHyk6vYoaDLzxqrvgZULlJ
	 emPBiYBLqYJmg==
From: Jakub Kicinski <kuba@kernel.org>
To: justiceupholdyqm@gmail.com
Cc: Jakub Kicinski <kuba@kernel.org>,
	netdev@vger.kernel.org,
	bharat@chelsio.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net v6] cxgb4: fix unbounded ETHTOOL_GRXCLSRLALL walk and NULL deref
Date: Wed, 30 Dec 2026 11:53:05 -0800
Message-ID: <20261230195305.2883125-1-kuba@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <179819474894.24688.7109767202166191650@gmail.com>
References: <179819474894.24688.7109767202166191650@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This is an AI-generated review of your patch. The human sending this
email has considered the AI review valid, or at least plausible.
---
cxgb4: fix unbounded ETHTOOL_GRXCLSRLALL walk and NULL deref

This commit bounds the ETHTOOL_GRXCLSRLALL walk in get_rxnfc() by the filter
table size and propagates errors other than -ENOENT. It also checks for a
NULL adap->ethtool_filters, returns -EMSGSIZE when the caller's buffer is too
small, and returns -EAGAIN while CXGB4_FULL_INIT_DONE is clear.

> diff --git a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
> index c72c0bcd45c80..320f791292534 100644
> --- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
> +++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
> @@ -1801,19 +1801,31 @@ static int get_rxnfc(struct net_device *dev, struct ethtool_rxnfc *info,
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
> +		if (!(adap->flags & CXGB4_FULL_INIT_DONE))
> +			return -EAGAIN;

[Severity: Medium]
Can this check in get_rxnfc() make ETHTOOL_GRXCLSRLALL fail on a healthy
adapter that has been probed but never opened?

The commit message describes the check as covering "a device that is going
down", but CXGB4_FULL_INIT_DONE is only set in cxgb_up():

drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c:cxgb_up() {
    ...
	adap->flags |= CXGB4_FULL_INIT_DONE;
    ...
}

That runs on the first cxgb_open() or during EEH recovery, so the flag is
also clear from probe until a port is first opened.

In that state ethtool_filters is normally allocated and in_use is 0, since
cxgb4_ntuple_set_filter() requires the same flag. An empty list would be the
accurate answer.

Before this patch, a query with rule_cnt == 0 skipped the loop, set
info->data and returned 0. Now it returns -EAGAIN, while the
ETHTOOL_GRXCLSRLCNT query that normally precedes it still succeeds and
reports 0 rules.

The two commands also seem to disagree in two other states:

  - after cxgb_down() in eeh_reset_prepare(), in_use is not cleared, so
    ETHTOOL_GRXCLSRLCNT can report N > 0 rules while ETHTOOL_GRXCLSRLALL
    returns -EAGAIN

  - on the fw_attach_fail path, ETHTOOL_GRXCLSRLCNT returns -EOPNOTSUPP but
    ETHTOOL_GRXCLSRLALL returns -EAGAIN, because the flag is tested before
    the NULL table

Is the check needed here? Without it, in_use > rule_cnt already returns
-EMSGSIZE, and a walk with rule_cnt > 0 gets -EAGAIN from the first
cxgb4_ntuple_get_filter() call, which the new loop propagates.

Could it be dropped, or could the missing table be tested first, with -EAGAIN
returned only when in_use is non-zero?

> +		if (!adap->ethtool_filters)
> +			return -EOPNOTSUPP;
>  		info->data = adap->ethtool_filters->nentries;
> -		while (count < info->rule_cnt) {
> +		if (adap->ethtool_filters->port[pi->port_id].in_use >
> +		    info->rule_cnt)
> +			return -EMSGSIZE;
> +		for (index = 0; index < adap->ethtool_filters->nentries &&
> +		     count < info->rule_cnt; index++) {
>  			ret = cxgb4_ntuple_get_filter(dev, info, index);

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can
this walk still hit a NULL pointer dereference or a use-after-free on struct
filter_entry?

cxgb4_ntuple_get_filter() treats a set bit in the ethtool bitmap as proof
that the entry exists, and does not check f:

drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c:cxgb4_ntuple_get_filter() {
    ...
	f = cxgb4_get_filter_entry(adap, ftid);

	cxgb4_fill_filter_rule(&cmd->fs, &f->fs);
    ...
}

For hash filters, cxgb4_get_filter_entry() returns lookup_tid(), which is
NULL once the tid has been removed.

The entry is freed from the firmware event queue handler:

drivers/net/ethernet/chelsio/cxgb4/cxgb4_filter.c:hash_del_filter_rpl() {
    ...
	clear_filter(adap, f);
	cxgb4_remove_tid(t, 0, tid, 0);
	kfree(f);
    ...
}

This takes no lock shared with the ethtool reader, does not wait for an RCU
grace period, and does not update the ethtool bitmap. The bit is only cleared
in cxgb4_ntuple_del_filter(), when cxgb4_flow_rule_destroy() returns 0.

There appear to be two ways to leave the bit set after the entry is freed.

The first is device removal. remove_one() deletes the filters without RTNL
and before the netdevs are unregistered:

remove_one()
  clear_all_filters()
    cxgb4_del_filter()
      hash_del_filter_rpl()     <- from the firmware reply, frees f
  ...
  unregister_netdev()

In between, the netdev is still registered and CXGB4_FULL_INIT_DONE is still
set, so the ioctl passes every check, including the new ones.

The second is a delete timeout. cxgb4_del_filter() gives up after 10 seconds:

	ret = wait_for_completion_timeout(&ctx.completion, 10 * HZ);
	if (!ret)
		return -ETIMEDOUT;

The bitmap bit and in_use are then kept, but a late reply still frees the
entry. Would every later ETHTOOL_GRXCLSRLALL or ETHTOOL_GRXCLSRULE on that
location then dereference NULL?

If the reader fetches f just before the kfree(), it would read freed memory
instead. TCAM entries are not freed, but filter_rpl() clears them in place,
so could a reader also report a torn or all-zero rule as valid?

A NULL check on f would stop the deterministic oops. Closing the race would
also need a shared lock or RCU-deferred freeing, with the bitmap cleared
whenever a filter is torn down.

>  			if (!ret)
>  				rules[count++] = index;
> -			index++;
> +			else if (ret != -ENOENT)
> +				return ret;
>  		}

[ ... ]
-- 
pw-bot: cr
