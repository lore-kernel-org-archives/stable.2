Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797475834;
	b=D5LAN/kKGY8J8fi1BRmSEHLrQZLVuLEGXuHITb7KU3eOmRxQFSDi2/H3OPTE/H5KZpJ4
	 NC592ELXRTtNfY3HHPk3qvPjPy5rCYzOGciR2sLyNYkllcm/PsAMRs83I3lFD8weIrffF
	 inYgz6O/PVQwu0ZoOP2sX3msGDR7yuGnDongCK+cesXaqPm8ID+du4yMhLnowtl6fMtXY
	 afBOrh37fcOZw0j8ZQBMyCDNeJ+Us3EGQrMszjPpxgcmfhJVoCnjS5IA8xDXgf/q8dDhN
	 vg8dpbOSaNJW9dreks21pmh7Uy+dh42oy/DsF4Z+C1heW0NlOlLxmFIQyRJDb6jqOCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475834;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=k3Lt9NJWqeokvRmekpy4Y9TGn6AzxpJUZOuydzgKRaw=;
	b=yBSLc6DgYah0OSQtYKeWhpitDWygBIvDVX8n2SmXTvb1k98jV9D+GpqQM1EUpS9tN7vW
	 AQgqieKFG3kKQmXCaGxIrEoSLRKeln6wLDBR8elDKzB5M8XV44lmxpKedFN+ALRrHVy6y
	 fU1Tn9b3IYYlofZG4mLyKLHKalTmhd1O0+ON1TTP+Vm6H+UeIR4wW9T21i0/7twj43nS2
	 ExUuxyw+Tb26i+CctfTaSgBaDcIg6JmITrh0hiX7Y93aRryJvOuKFuAdoyQ8HcrnYyyNP
	 mZI1AbrmhWzR7Y/OfoGf+Zauu0qa4TIdYzljb96lX5BuMFWTAy/mj264DBSg50CW2MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThWAKPOj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14C3D606A31D;
	Thu, 17 Dec 2026 02:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThWAKPOj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C0651F00936;
	Thu, 17 Dec 2026 02:50:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797475833;
	bh=k3Lt9NJWqeokvRmekpy4Y9TGn6AzxpJUZOuydzgKRaw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ThWAKPOjag9fa7hR7IWumjPN8JcUkEj3AapuV+hZF14qqLPT2iN+55QIV/kvDX5qe
	 CHGlsLy6rgRu1w/Ts6x5F4P1MC0H2b8+ULAzw4mA5ukFZ85QYgzTpsxsNoRYZHiIAS
	 EB+4QDgVwFTHNRsqhdEBMfWIKysO0YCTxI7tEn5f8rHi7u85TBA2ETNLy/TnodZcJB
	 i2sUfAJ2Ypu2VVqDfdcmJpvObhISJBeCxStEVCMb4Vgz24s02Fp8JpZ9rWoErKNyg5
	 rBB4GbsGxmSQ3aFMHZCaEtGkZlc3ZCjEopjevIBIDDtXK5g1uniZ09S3QtB2XI7OPP
	 z5YVmfwkBltJg==
Subject: Re: [PATCH net] cxgb4: bound the ETHTOOL_GRXCLSRLALL filter walk
From: netdev-bot+sashiko@kernel.org
To: justiceupholdyqm@gmail.com
Cc: netdev@vger.kernel.org, bharat@chelsio.com, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, kuba@kernel.org
Date: Thu, 17 Dec 2026 02:50:33 +0000
Message-ID: <179747583305.3147.18203737847197470434@kernel.org>
In-Reply-To: <CA+TLk-6Gx0Wwty2qHvGSmtnmMFZhPev11PCHaqJLVA8rx3jWeg@mail.gmail.com>
References: <CA+TLk-6Gx0Wwty2qHvGSmtnmMFZhPev11PCHaqJLVA8rx3jWeg@mail.gmail.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 (1) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In get_rxnfc()
  (drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c:1815-1822), the…
- [Low] The submitter identity does not match the sign-off.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it is a pre-
  existing NULL dereference / use-after-free in the same accessor that…
- [Medium] This problem wasn't introduced by this patch, but the
  rewritten loop keeps it.

--

cxgb4: bound the ETHTOOL_GRXCLSRLALL filter walk

This patch limits the ETHTOOL_GRXCLSRLALL walk in get_rxnfc() to the
filter table size, so a large rule_cnt from userspace can no longer spin
forever under RTNL. It also writes the number of locations found back
into rule_cnt, and adds NULL checks for adap->ethtool_filters.

> Signed-off-by: Hanyang Zhou <JusticeUphold@gmail.com>

[Severity: Low]
This isn't a bug, but the Author line and the sign-off don't match:

  Author: Uphold Justice <justiceupholdyqm@gmail.com>
  Signed-off-by: Hanyang Zhou <JusticeUphold@gmail.com>

Both the name and the address differ, so checkpatch will report a
From:/Signed-off-by: mismatch. Could the patch be resent with one
identity for both?

> Compile-tested cxgb4_ethtool.o with GCC 11.4 on a v5.15 source tree.

In v5.15, get_rxnfc() still handled ETHTOOL_GRXFH and ETHTOOL_GRXRINGS at
the top of the switch. In the tree this diff targets, those cases have
moved to cxgb4_get_rxfh_fields() and get_rx_ring_count(). The diff
context starts the switch at ETHTOOL_GRXCLSRLCNT.

Was the diff as posted built against the tree it applies to? It carries
Cc: stable and has not been run on hardware.

> diff --git a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
> index c72c0bcd45c80..def63d0d117c5 100644
> --- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
> +++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_ethtool.c
> @@ -1801,19 +1801,24 @@ static int get_rxnfc(struct net_device *dev, struct ethtool_rxnfc *info,

[ ... ]

>  	case ETHTOOL_GRXCLSRLALL:
> +		if (!adap->ethtool_filters)
> +			return -EOPNOTSUPP;
>  		info->data = adap->ethtool_filters->nentries;
> -		while (count < info->rule_cnt) {
> +		for (index = 0; index < adap->ethtool_filters->nentries &&
> +		     count < info->rule_cnt; index++) {
>  			ret = cxgb4_ntuple_get_filter(dev, info, index);

[Severity: High]
This isn't a bug introduced by this patch, but the accessor called here
for each index doesn't look safe against filter teardown. Can it
dereference a NULL or freed filter_entry?

cxgb4_ntuple_get_filter() checks only the port bmap bit, then does:

	ftid = adap->ethtool_filters->port[pi->port_id].loc_array[loc];
	f = cxgb4_get_filter_entry(adap, ftid);
	cxgb4_fill_filter_rule(&cmd->fs, &f->fs);

For ethtool hash filters, loc_array holds the hash TID. In that case
cxgb4_get_filter_entry() falls through to lookup_tid() and returns
tids.tid_tab[tid].

During device removal, remove_one() calls clear_all_filters() without
RTNL and before unregister_netdev(). Each hash filter delete completes
in hash_del_filter_rpl():

	clear_filter(adap, f);
	cxgb4_remove_tid(t, 0, tid, 0);
	kfree(f);

Nothing clears ethtool_filters->port[].bmap, loc_array or in_use.
CXGB4_FULL_INIT_DONE stays set until cxgb_down() runs later in
remove_one().

In that window, an unprivileged ETHTOOL_GRXCLSRULE or ETHTOOL_GRXCLSRLALL
on the still-registered port can go two ways:

  - after the reply, it sees f == NULL and cxgb4_fill_filter_rule() oopses;
  - if it races with hash_del_filter_rpl(), it reads a freed
    filter_entry, and that data is copied to userspace through cmd->fs.

The ethtool side holds RTNL, but clear_all_filters() and the CPL reply
handler do not, so nothing serializes them. The old while loop called
the same getter for every index, so this patch doesn't widen the window.

>  			if (!ret)
>  				rules[count++] = index;
> -			index++;
>  		}
> +		info->rule_cnt = count;
>  		return 0;

[Severity: Medium]
The commit message lists "the loop ignores the error" as part of the
bug. Doesn't the new loop still ignore every non-zero return?

cxgb4_ntuple_get_filter() returns -EAGAIN for every index before it
checks the bitmap:

	if (!(adap->flags & CXGB4_FULL_INIT_DONE))
		return -EAGAIN;

eeh_reset_prepare() can clear CXGB4_FULL_INIT_DONE through cxgb_down()
while the netdev stays attached, and it leaves the ethtool bmap and
in_use untouched. If eeh_reset_done() bails out early, this state lasts
until the next cxgb_open().

In that window ETHTOOL_GRXCLSRLCNT still reports port[].in_use, which may
be greater than zero. ETHTOOL_GRXCLSRLALL gets -EAGAIN for every index,
ends with count == 0, sets info->rule_cnt = 0 and returns 0.

Before this patch, that state hung under RTNL. Now the call succeeds
with an empty list that disagrees with GRXCLSRLCNT.

Should errors other than -ENOENT be propagated, for example:

	else if (ret != -ENOENT)
		return ret;

[Severity: Medium]
This is a pre-existing issue, but this loop is being rewritten anyway.
When count reaches info->rule_cnt, the loop stops even if more bmap bits
are set at higher indices, and the call still returns 0.

The struct ethtool_rxnfc kernel-doc in include/uapi/linux/ethtool.h
says:

  On return, @data is the size of the rule table, @rule_cnt is the
  number of defined rules, and @rule_locs contains the locations of the
  defined rules.

When the walk is cut short, the caller can't tell a complete list from a
buffer that was too small. This can happen without any bad intent if a
filter is added between a GRXCLSRLCNT call and the following GRXCLSRLALL
call, since each ioctl takes RTNL separately.

igb_get_ethtool_nfc_all() returns an error in the same situation:

	if (cnt == cmd->rule_cnt)
		return -EMSGSIZE;

Would returning -EMSGSIZE here be more consistent with the uAPI?

>  	}
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/CA%2BTLk-6Gx0Wwty2qHvGSmtnmMFZhPev11PCHaqJLVA8rx3jWeg%40mail.gmail.com
