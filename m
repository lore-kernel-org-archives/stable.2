Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.147.23.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797819303;
	b=cff+eLZMXO+IS16T4gKwgND2vHuF1CO7IqVMCeqZwuSXzsIuolKkpuohERLme4od0OM+
	 A8v5H0vF7ob0PNcxFORCmMoNA8Fd8sQ8jriSw+PF8xVZ6UQKO1nK04pkzq7o2hGxb1jD2
	 3LPj3WT3kvKl327kfH+dDKCYDV9ldaw454QA/II6BfZj4TeRR+a7jsvWG/1yngism84Lf
	 DeIuBUWy6XX2UJPxZK040mdUKC3fDBFst9Ad6w1VEjdeXnIIhhbzLPe6MHY9LS5+DfEK8
	 +0zwQ7v+dYMGKzHQohpFXNDAFijS3cO7amRv2ufoVFcHiJnhgEMwmVpklvFUw9rq/pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797819303;
	h=DMARC-Filter:Received:X-Original-SENDERIP:X-Original-MAILFROM:
	 Received:X-Original-SENDERIP:X-Original-MAILFROM:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=hjVi0Zmj0W+G1hWpSjm9EXsh4XJpK2pjMi/SxY/ItxY=;
	b=zRxQdj0J9mdwrnrdtZD0I0gDro7BlpgifmuXXqlVEkg8UOahoy06aKdpdiXGS3MJgvMe
	 mS3DucbmfdM1XXjrwNQhrWaq4JylMIIruDXlFHEWMGr8gwPIFpkZYxD3NWDpkP5sNf6BD
	 +ddVDQuV5Czzj5AjXDkriWnIA2aB7JOOooyIibb3OriBxdJYKu4EqHzrrtLINQf+En+0j
	 Ik0wATkfS/Q9W6hDYlow2RGxJKCl7cb0HN/L/hp8T+9jCXsQh6iVxko9HBsMkX+EvWOVT
	 DyRVn9vMgopd9eC0zPeap+Y/nSKejdtsosOvp5iqfF2FbjEPgTHSVlDEoYjnqkEa4hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lge.com;
	spf=pass smtp.mailfrom=lge.com;
	arc=none smtp.remote-ip=156.147.23.52
Received: from lgeamrelo12.lge.com (lgeamrelo12.lge.com [156.147.23.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E777B606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 02:15:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E777B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lge.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lge.com
Received: from unknown (HELO lgemrelse6q.lge.com) (156.147.1.121)
	by 156.147.23.52 with ESMTP; 21 Dec 2026 11:14:52 +0900
X-Original-SENDERIP: 156.147.1.121
X-Original-MAILFROM: youngjun.park@lge.com
Received: from unknown (HELO yjaykim-PowerEdge-T330) (10.177.112.156)
	by 156.147.1.121 with ESMTP; 21 Dec 2026 11:14:52 +0900
X-Original-SENDERIP: 10.177.112.156
X-Original-MAILFROM: youngjun.park@lge.com
Date: Mon, 21 Dec 2026 11:14:52 +0900
From: Youngjun Park <youngjun.park@lge.com>
To: Lian Wang <lianux.mm@gmail.com>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>,
	Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>, Kunwu Chan <kunwu.chan@linux.dev>,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] mm/swap: mask the off-list bit when checking whether
 swap is full
Message-ID: <ayiLnOAV/tueUSia@yjaykim-PowerEdge-T330>
References: <20261220142710.2727-1-lianux.mm@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261220142710.2727-1-lianux.mm@gmail.com>

On Sun, Dec 20, 2026 at 10:26:52PM +0800, Lian Wang wrote:
> If try_to_unuse() fails before freeing any slots on a full swap
> device, swapoff calls reinsert_swap_info() while the device is
> still full.
> 
> add_to_avail_list() clears SWAP_USAGE_OFFLIST_BIT with
> atomic_long_fetch_and_relaxed(), which returns the old value with
> the bit still set. Comparing that value directly with si->pages
> puts the full device back on the available list, so subsequent
> allocations can keep trying a device with no free slots.
> 
> Mask the state bit when comparing the page count. Keep the existing
> cmpxchg so that a concurrent free can still make the device available.
> 
> Fixes: b228386cf237 ("mm, swap: clean up plist removal and adding")
> Link: https://lore.kernel.org/all/f53b388e1bcf6840457fe5041e989a3c0d0cc4df@linux.dev/
> Cc: stable@vger.kernel.org
> Acked-by: Chris Li <chrisl@kernel.org>
> Signed-off-by: Lian Wang <lianux.mm@gmail.com>
> ---
> This was patch 10/19 in the v5 swap queue series [1]. I'm sending it
> separately because it also fixes the current plist allocator. The
> one-line change is the same. The commit message now describes the
> swapoff error path.

Yeah. The swapoff error path looks like the only way to reach this in the
current plist allocator, since frees hold ci->lock.

> The xswap v8 series also includes this fix [2].
> 
> [1] https://lore.kernel.org/all/0d61898075921b05c626accfa34a60e16472b556.1795439990.git.lianux.mm@gmail.com/
> [2] https://lore.kernel.org/all/20261203164336.864691-3-baoquan.he@linux.dev/
> 
>  mm/swapfile.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 29a53951b628..3c79ff7f53ff 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -1326,7 +1326,7 @@ static void add_to_avail_list(struct swap_info_struct *si, bool swapon)
>  	 * that updater happen to be here, just skip adding.
>  	 */
>  	pages = si->pages;
> -	if (val == pages) {
> +	if ((val & SWAP_USAGE_COUNTER_MASK) == pages) {
>  		/* Just like the cmpxchg in del_from_avail_list */
>  		if (atomic_long_try_cmpxchg(&si->inuse_pages, &pages,
>  					    pages | SWAP_USAGE_OFFLIST_BIT))

LGTM :)

Reviewed-by: Youngjun Park <youngjun.park@lge.com>
