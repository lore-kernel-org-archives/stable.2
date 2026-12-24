Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798073031;
	b=HqYCuOvPBB4yV0qQSaAwkq5FbMxus/k19epAYlfLnE8T5lY6X16ivNiWglOj7+3vnHpw
	 ztnazKQ228xtYlr2Tg42KchCdJW0wTwO+ktH3mtxpQBCE/wkVET0pkMm0eqGt9EodRF8D
	 pVXAtnX75GNV7qMPzeCIC6CM1MBLRJixXR+pRGqWyNdYFmYaBnnIwpVIlTwHs4vgK/jIJ
	 mIhHObi50+66AyGY+JRv3KAbw9m9spRbhOxHgJFoaK7qhkjGzTWU06oWWkSnx9atye99Z
	 WZ9RKpoa3553B+CPhEGGrcH3JX6Iuc1tIGZsQ/4rfCKdZEg+i8cO3FZSP+5E5meAyLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798073031;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=u5Ur9K8YaZuGRbSoG9Dfv1d99tWx8sGsU4FbIrzmwg0=;
	b=Dn60Qus6kcOAGs0Is/OIhJhOVx60G6J29da9vsGiHETOB2Rigf8+dUcJVS8e5SmyT8tM
	 dkr0ZSSH4uLJYAU+IXKDMrQinY1Mh090opIBnHm2vj1yqi14liHihHndQ5WIgVNYG/UzB
	 fosJh1zSSz//0cyChNVmvaEvTBb+qb696yTqjZzKaGdR3Y4Pn5ULkBi/EB0ASw+HyPYJI
	 L9KfZIB+1s7Osy7tDM+LomwKfl6UaBXJh7tcoSTLq2ddBEj67tZB8twVusHnOrKEmXFCG
	 SSW+1K5r2Ft9xlEZsPClKgJbDAEoN+Qy3Os2UvQa+oomZ0HdNAeVaEFojuHlIorEBLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+KFcol7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72695606A31A;
	Thu, 24 Dec 2026 00:43:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+KFcol7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8976A1F000D9;
	Thu, 24 Dec 2026 00:43:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798073031;
	bh=u5Ur9K8YaZuGRbSoG9Dfv1d99tWx8sGsU4FbIrzmwg0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=F+KFcol7nOaLsT0rrtkuARJv7eRlhNTLvLI1YMjVMbgiymyNCAuTamovvYNpe42kH
	 k1v5XOMn4sosViEy9rdPujRtCmscJtNps9Ur8bMmxR2H5iVfBh8VrgllYdIuG2A0rj
	 XLYNWaTkkwGX05oUMcM7HaEMP0P4A1NAuUHk42jGgLJEs/+boCgc4uw40gjkue541c
	 30mRywpCUHZCiO+fnqYw5RuHytVk6TElZIPUM1cM9D+m5PtHTW/KZbY3d3jSWlk++0
	 HHQTqdJG6oTuqLvwpORKsNbZm6ayqhlUnv9Pchvzcc/JHuBRIeAG3l+lMVPssL9d0F
	 xr32NG5I3aaUw==
Subject:
 Re: [PATCH net] ch_ipsec: Fix uld_ctx_list locking and teardown ordering
From: netdev-bot+sashiko@kernel.org
To: runyu.xiao@seu.edu.cn
Cc: ayush.sawal@chelsio.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, jianhao.xu@seu.edu.cn,
 stable@vger.kernel.org
Date: Thu, 24 Dec 2026 00:43:50 +0000
Message-ID: <179807303009.179043.11659364057491985737@kernel.org>
In-Reply-To: <20261220134301.4173829-1-runyu.xiao@seu.edu.cn>
References: <20261220134301.4173829-1-runyu.xiao@seu.edu.cn>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch moves cxgb4_unregister_uld(CXGB4_ULD_IPSEC) ahead of
  the uld_ctx_list drain in ch_ipsec_exit().
- [Low] ch_ipsec: Fixes trailer cites wrong commit 76f919ebffe2

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the sibling
  ULD ch_ktls…

--

ch_ipsec: Fix uld_ctx_list locking and teardown ordering

This patch takes dev_mutex around the list removal in
ch_ipsec_uld_state_change() and switches it to list_del_init(). It also
initializes u_ctx->entry in ch_ipsec_uld_add() and guards list_add_tail()
with list_empty(). Finally, it moves cxgb4_unregister_uld(CXGB4_ULD_IPSEC)
ahead of the uld_ctx_list drain in ch_ipsec_exit().

> diff --git a/drivers/net/ethernet/chelsio/inline_crypto/ch_ipsec/chcr_ipsec.c b/drivers/net/ethernet/chelsio/inline_crypto/ch_ipsec/chcr_ipsec.c
> index efbe07a3ba07d..c7998d3052cc1 100644
> --- a/drivers/net/ethernet/chelsio/inline_crypto/ch_ipsec/chcr_ipsec.c
> +++ b/drivers/net/ethernet/chelsio/inline_crypto/ch_ipsec/chcr_ipsec.c

[ ... ]

> @@ -801,6 +805,8 @@ static void __exit ch_ipsec_exit(void)
>  	struct ipsec_uld_ctx *u_ctx, *tmp;
>  	struct adapter *adap;
>  
> +	cxgb4_unregister_uld(CXGB4_ULD_IPSEC);
> +
>  	mutex_lock(&dev_mutex);
>  	list_for_each_entry_safe(u_ctx, tmp, &uld_ctx_list, entry) {
>  		adap = pci_get_drvdata(u_ctx->lldi.pdev);

[Severity: High]

With cxgb4_unregister_uld() moved ahead of the drain, can the drain end up
dereferencing a freed or NULL adapter?

cxgb4_unregister_uld() calls cxgb4_shutdown_uld_adapter(), which clears the
handle and never calls state_change():

drivers/net/ethernet/chelsio/cxgb4/cxgb4_uld.c:cxgb4_shutdown_uld_adapter() {
	if (adap->uld[type].handle) {
		adap->uld[type].handle = NULL;
		adap->uld[type].add = NULL;
    ...
}

So every u_ctx is still on uld_ctx_list after unregister drops uld_mutex.

If a cxgb4 remove_one() runs in that window (sysfs unbind or PCI
hot-remove), detach_ulds() skips the IPSEC slot because the handle is now
NULL:

drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c:detach_ulds() {
    ...
	for (i = 0; i < CXGB4_ULD_MAX; i++)
		if (adap->uld && adap->uld[i].handle)
			adap->uld[i].state_change(adap->uld[i].handle,
					     CXGB4_STATE_DETACH);
    ...
}

t4_uld_clean_up() skips it too. remove_one() then calls kfree(adapter), and
device_unbind_cleanup() clears drvdata.

The drain holds only dev_mutex, and remove_one() never takes that lock:

CPU0                                  CPU1
ch_ipsec_exit()
  cxgb4_unregister_uld()
    handle = NULL
                                      remove_one()
                                        detach_ulds()  /* skips IPSEC */
                                        kfree(adapter)
                                      device_unbind_cleanup()
                                        dev_set_drvdata(dev, NULL)
  mutex_lock(&dev_mutex)
  adap = pci_get_drvdata(u_ctx->lldi.pdev)
  atomic_set(&adap->ch_ipsec_stats.ipsec_cnt, 0)

Depending on timing, this could be a NULL pointer write. It could also be a
use-after-free write into the freed adapter if the free happens between
pci_get_drvdata() and atomic_set(). After a hot-remove it could be a
use-after-free read of a freed pci_dev, since ch_ipsec holds no reference
on lldi.pdev.

Before this patch, if remove_one() finished before exit, it delivered
DETACH and took the u_ctx off the list. The drain then never touched that
adapter.

The commit message says the new ordering matches chcr_crypto_exit(), but
chcr_crypto_exit() seems to dereference the adapter after unregister in
the same way.

Would it work to drop the adapter access from the post-unregister drain
and only kfree() the u_ctx there? ipsec_cnt could then be reset from the
DOWN/DETACH callback instead.

> @@ -809,7 +815,6 @@ static void __exit ch_ipsec_exit(void)
>  		kfree(u_ctx);
>  	}
>  	mutex_unlock(&dev_mutex);
> -	cxgb4_unregister_uld(CXGB4_ULD_IPSEC);
>  }

[Severity: High]

This isn't a bug introduced by this patch, but the sibling ULD ch_ktls in
drivers/net/ethernet/chelsio/inline_crypto/ch_ktls/chcr_ktls.c appears to
have both of the issues this patch fixes in ch_ipsec.

chcr_ktls_exit() still frees each u_ctx before it unregisters:

drivers/net/ethernet/chelsio/inline_crypto/ch_ktls/chcr_ktls.c:chcr_ktls_exit() {
    ...
	mutex_lock(&dev_mutex);
	list_for_each_entry_safe(u_ctx, tmp, &uld_ctx_list, entry) {
		...
		list_del(&u_ctx->entry);
		xa_destroy(&u_ctx->tid_list);
		kfree(u_ctx);
	}
	mutex_unlock(&dev_mutex);
	cxgb4_unregister_uld(CXGB4_ULD_KTLS);
}

Until unregister runs, adap->uld[CXGB4_ULD_KTLS].handle still points at
the freed u_ctx. A concurrent remove_one()->detach_ulds() would then call
chcr_ktls_uld_state_change() with that stale handle. So would an
EEH-triggered notify_ulds() with DOWN or START_RECOVERY:

	case CXGB4_STATE_DETACH:
		pr_info("%s: Down\n", pci_name(u_ctx->lldi.pdev));
		mutex_lock(&dev_mutex);
		u_ctx->detach = true;
		list_del(&u_ctx->entry);
		ch_ktls_reset_all_conn(u_ctx);
		xa_destroy(&u_ctx->tid_list);

Would this write u_ctx->detach, call list_del() on an already poisoned
entry, and walk the xarray, all on freed memory?

The CXGB4_STATE_UP case in chcr_ktls_uld_state_change() also still calls
list_add_tail() without any check. cxgb_up() sets CXGB4_FULL_INIT_DONE and
drops uld_mutex before notify_ulds() takes it again:

drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c:cxgb_up() {
    ...
	adap->flags |= CXGB4_FULL_INIT_DONE;
	mutex_unlock(&uld_mutex);

	notify_ulds(adap, CXGB4_STATE_UP);
    ...
}

If cxgb4_register_uld(CXGB4_ULD_KTLS) runs in that gap, uld_attach() sends
UP because FULL_INIT_DONE is already set. notify_ulds() then sends a second
UP. Could the same entry be added to uld_ctx_list twice?

Should the same changes go into ch_ktls as well? If ch_ktls is not
affected, could the commit message explain why?

[Severity: Low]
Is this the right commit for the Fixes tag?

As far as I can tell, 76f919ebffe2 only dropped chcr_add_xfrmops() and
update_netdev_features() and set .xfrmdev_ops in ch_ipsec_uld_info. It
doesn't touch ch_ipsec_uld_add(), ch_ipsec_uld_state_change() or the
module exit path.

The code this patch changes looks like it came in when the driver was
created in 1b77be463929. That includes the uninitialized u_ctx->entry,
the list_del(&u_ctx->entry) without dev_mutex in the
START_RECOVERY/DOWN/DETACH case, and the free-before-unregister
ordering on exit.

With Cc: stable on this patch, the Fixes tag is what the stable tooling
uses to decide which trees get the backport. Pointing at an unrelated
commit could give it the wrong range.

Should the tag be the following instead?

Fixes: 1b77be463929 ("crypto/chcr: Moving chelsio's inline ipsec functionality to /drivers/net")

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220134301.4173829-1-runyu.xiao%40seu.edu.cn
