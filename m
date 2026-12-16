Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457428;
	b=tc66+dYYOK/FYbh5/lckjKCsoiIJpxVE+VYi10bAl+9LZu9tOnkzyTgtzII0sJPfGeyw
	 VsYK6mQKnYgz09jMU+riEUZL01IpiaG+THDKamWWYe8DTMJYGCGjmenQRDhZoIuTU6fJC
	 fBsBvnkLdh/sX1DhpPT6849PnAEniP8yjShSGXNALrGPrdLuOk8o+wCCHCdLzcX4Kyzdk
	 imPU4bsT9AQq5e4pNge5dpPnAFBywD4J42AjC7hnxurpdMKybX1+yDNWcNks/1+k0YSQz
	 pRI0us4PUjSdHKqZYPlaEVZAoeFZJaKj4t8XbiAuyN00JPWEoIrdomfa4YNBPqL4GGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457428;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=O6Hg20+mtEjQBL7nQOZGYpV9c+obeSBPH3RuL+qLGVU=;
	b=wCCGIVyk1UTu8TQePwMhY148MHUTrWdkIVlj+8BzWW+SECM/9AnG6KcgK7L88ixXdqHN
	 4iBA1r9Ft7yV4iL0DeSDg7eH7BMaFVox+UsdJhTWn2PiAIS9yx8VtE0rBVbhLoNHzO4cJ
	 vWV3RxbbK0Xp2kydTvFVb/LV+ju4kXMI4jNizpa20nwx6JIWCOIQm2Iyzm/zOmFFO5YHj
	 ruA3F2MTiBwIYxMKDx2sR6t8jcj1YYpPV1csd+3ANP692KVhJVaTvVtnfpcFpQWrYwsOs
	 9LhgfLAoP3y1exHyfQKsySbv2n2m+zCLYkVsOi9FZoSPByim5OfjdCBehjfCQweWxHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ldHeHM+9;
	arc=none smtp.remote-ip=91.218.175.95
Received: from mta0.migadu.com (out-95.mta0.migadu.com [91.218.175.95])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C1B8606A680
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 21:43:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C1B8606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ldHeHM+9
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=/WojulPdjdoBIolshvC0PZDb9eLzZ+4yeBSbmd/5v7E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797457414; v=1; x=1798062214;
 b=ldHeHM+9sn/tuNZcYfkN7PkUEpwACMibZ72bwbPa+z69IUTEyhdosaQPBBsH6qyEqmnQxSjp
 aZYY/OZ1DV435cF2iM9iM4oVyjFQKvFz81XN8Zj1wSOGow+ZfbbRWJY9Ap2Zmp2x0QLbKuDolJE
 6ryn2nVcSD+UmTR2L2qv0oik=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 13b9c5dbc90e522b;
	Wed, 16 Dec 2026 21:43:34 +0000
X-Mizu-Trace-ID: 13b9c5dbc90e522b
X-Migadu-Flow: FLOW_OUT
Message-ID: <0db52940-bf94-4f39-8876-6d0eb1943138@linux.dev>
Date: Wed, 16 Dec 2026 22:43:33 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5] jffs2: skip inode cache deletion when xattr refs are
 present
To: Tristan Madani <tristmd@gmail.com>, David Woodhouse
 <dwmw2@infradead.org>, Richard Weinberger <richard@nod.at>
Cc: KaiGai Kohei <kaigai@ak.jp.nec.com>, linux-mtd@lists.infradead.org,
 stable@vger.kernel.org, syzbot+44664704c1494ad5f7a0@syzkaller.appspotmail.com
References: <20261206203746.3410073-1-tristmd@gmail.com>
Content-Language: en-US
From: Haris Iqbal <haris.iqbal@linux.dev>
In-Reply-To: <20261206203746.3410073-1-tristmd@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/6/26 21:37, Tristan Madani wrote:
> From: Tristan Madani <tristan@talencesecurity.com>
> 
> jffs2_del_ino_cache() triggers BUG_ON(old->xref) when an inode cache
> entry still has xattr references.  This can happen during unmount:
> generic_shutdown_super() calls evict_inodes() before put_super(), but
> jffs2_evict_inode -> jffs2_do_clear_inode -> jffs2_xattr_delete_inode
> only clears xrefs when pino_nlink == 0.  For inodes with nlink > 0
> at unmount time, xrefs survive past eviction, and the subsequent
> jffs2_del_ino_cache() hits the BUG_ON.

Nit: jffs2_do_clear_inode() only calls jffs2_del_ino_cache() when the
inode cache has no nodes left, like the root inode of a freshly erased
filesystem. Files with xattrs and their own nodes unmount fine, so it
may be worth naming that condition here

> 
> Rather than freeing the xattr ref slabs at this point (which would leave
> dangling raw_node_refs reachable by GC), skip the inode cache deletion
> entirely when xrefs are still attached.  The inode cache and its xrefs
> are then torn down together by jffs2_free_ino_caches() during
> jffs2_put_super().
> 
> Add a jffs2_ic_has_xrefs() helper that checks ic->xref when
> CONFIG_JFFS2_FS_XATTR is enabled, so the check compiles cleanly in
> both xattr and non-xattr configurations.
> 
> Reported-by: syzbot+44664704c1494ad5f7a0@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=44664704c1494ad5f7a0
> Suggested-by: Richard Weinberger <richard@nod.at>
> Fixes: aa98d7cf59b5 ("[JFFS2][XATTR] XATTR support on JFFS2 (version. 5)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tristan Madani <tristan@talencesecurity.com>

Tested in a QEMU/KVM x86_64 guest, on the ubifs next branch (7.2.0-rc6) 
with this patch applied, using the syzbot steps on 128 KiB / 4 KiB 
mtdram (setxattr on the root of a freshly erased fs, then umount):
the BUG_ON is gone. A remount and the mtd-utils fs-tests, with no KASAN 
or lockdep reports.

Tested-by: Md Haris Iqbal <haris.iqbal@linux.dev>
Reviewed-by: Md Haris Iqbal <haris.iqbal@linux.dev>

> ---
> Changes in v5:
> - Instead of freeing xattr ref slabs (which leaves dangling raw_node_refs
>    for GC), skip the inode cache deletion when xrefs are still attached
>    and let jffs2_free_ino_caches() tear down both at unmount.  This avoids
>    both the stale raw_node_ref issue and the sleeping-after-state-change
>    race identified in v4 review (Richard Weinberger).
> 
> Changes in v4:
> - Move jffs2_xattr_free_inode() call from jffs2_del_ino_cache() (which
>    can be called under spinlock) to jffs2_do_clear_inode() (which holds
>    only the inode mutex), avoiding sleeping-in-atomic (Richard Weinberger).
> - Use Haris Iqbal approach of placing the call just before
>    jffs2_del_ino_cache() inside the nodes-exhausted check (Haris Iqbal).
> - Dropped patches 1/3 and 3/3 from the original series; this v4 is a
>    standalone single patch replacing the entire series.
> 
> Changes in v3:
> - Replace BUG_ON with jffs2_xattr_free_inode() call (v2 downgrade to
>    WARN still triggered syzbot).
> 
> Changes in v2:
> - Downgrade BUG_ON to WARN_ON_ONCE (dropped in v3).
>   fs/jffs2/readinode.c | 17 ++++++++++++++++-
>   1 file changed, 16 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/jffs2/readinode.c b/fs/jffs2/readinode.c
> index 1caabff9dc910..5516779270255 100644
> --- a/fs/jffs2/readinode.c
> +++ b/fs/jffs2/readinode.c
> @@ -1410,6 +1410,20 @@ int jffs2_do_crccheck_inode(struct jffs2_sb_info *c, struct jffs2_inode_cache *i
>   	return ret;
>   }
>   
> +/*
> + * xrefs point to their inode cache and GC reaches them via the raw node
> + * refs, so an inode cache with xrefs has to stay until
> + * jffs2_free_ino_caches() tears down both.
> + */
> +static bool jffs2_ic_has_xrefs(struct jffs2_inode_cache *ic)
> +{
> +#ifdef CONFIG_JFFS2_FS_XATTR
> +	return ic->xref;
> +#else
> +	return false;
> +#endif
> +}
> +
>   void jffs2_do_clear_inode(struct jffs2_sb_info *c, struct jffs2_inode_info *f)
>   {
>   	struct jffs2_full_dirent *fd, *fds;
> @@ -1439,7 +1453,8 @@ void jffs2_do_clear_inode(struct jffs2_sb_info *c, struct jffs2_inode_info *f)
>   
>   	if (f->inocache && f->inocache->state != INO_STATE_CHECKING) {
>   		jffs2_set_inocache_state(c, f->inocache, INO_STATE_CHECKEDABSENT);
> -		if (f->inocache->nodes == (void *)f->inocache)
> +		if (f->inocache->nodes == (void *)f->inocache &&
> +		    !jffs2_ic_has_xrefs(f->inocache))
>   			jffs2_del_ino_cache(c, f->inocache);
>   	}
>   

