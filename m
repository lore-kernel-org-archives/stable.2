Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466685;
	b=W4JfMXY6amww0PERghoKhjjDClDwgJS8Wqxf7Xlhwj6tpBBq7V+XAg3RATEpZgTV0xKI
	 Ne0rPuzpjh2Oc+asVT/ClNn3YNJxAIfAEMcTeICe70id/aiDqL+DxwBS5myK8Py/EhB08
	 7xVtUaiue4tcXD8nernci1rEKNsD1bG1RYcxuGpdZX0sANZIy7Gbp7sQDi+qb1Q4W515f
	 kRZQiNf3jIaCwN9JDX55Y+GDIBh15H368VC2G2TXnjHRu3Yz0bkp47pbxBwvsoDHTieA+
	 Yjwxrgybo1AcrIFRJcmDz4JS/K7SUbjWDOIPD66eYLefqdeDWaTyU9DZjWnbLGJGWrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ng6jlHtD+Sj6IMLqsdCI8tsM1axYHcN7mlUfh3qbO+k=;
	b=roboHRk18recr3824xD52fwkvbxVPpOCjtO9Zel31bMkM7vJxM9/8B2EyT0cVMYyrcUw
	 19H2xCMws2gKIQ/cX1y/RenJhQLdFac1u6st3ZnIk4lruep6Gu4LHOsvpxRHqm6+35b2B
	 3SApChyJ5pEVTXz22moVVckND6ufIdYbqW7cGNOFMTV6IEyFWDfw7XmVbhBYU2UEae36k
	 y55rDeT6CKPsNuKhUqmIOH5kt1rwmO0jPJGTgjtHGOnqJkkmZLxqB/VLx4ZNjK6nyj/G4
	 QMEwZEBJtFcSJ6YdVoCIO/e+wl+wEDxvligjHBfNaTc+Mc9+swEl0C/XRq3D/dZQGkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=OTgWuAZZ;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF79A606A68D
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 14:04:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF79A606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=OTgWuAZZ
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6cf7c1ec504so500736a12.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 06:04:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798466683; x=1799071483; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ng6jlHtD+Sj6IMLqsdCI8tsM1axYHcN7mlUfh3qbO+k=;
        b=OTgWuAZZL+T9Tb9LKL4g4wMh2wfrTTHJsJe2CtpHeJZCh3c57OxOcwqh6YxlKw3mju
         qU3oozOTxWNUpPghWE2Jf3SsY/ayBFcjwJXkR1WqTeYXu56VhdhGlPrFI9Qu4Nh+0FV+
         dbBm259L8jF5v7Wsokfpr6/gucC9cKelIU8zy+jlg5W1q+FbXizYV+EwxiKfncL/VN9+
         0qxr6QJr4f1mVfGHtUWs4yHKD9YkFGoWa1qyJaNNpqG2TtSl/xPIQ6s6F2q9D+ohS2yF
         sGSvhP+LUm1xdhrSWmuQVQarvMqD87I93PGYZ6ONM/WPVwTpUR5dqa5NxiGUNKk2zczi
         WMhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466683; x=1799071483;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ng6jlHtD+Sj6IMLqsdCI8tsM1axYHcN7mlUfh3qbO+k=;
        b=Pze85YVt5gruAbwfe4rfPDvkoKe8NbJ2ZrE6b9upzR8HQiTE3mm6jXa2puKPguwNZt
         xRCCTq28li6Bj195TukazL9lAhKyJWPvWdfqjUrAo9Eg5mCq7WwDWmKecqoSouw7YpSW
         FCBQiC2AOKzWNCfcQtBRy/RI/y/3RIjmkoNKzMkibaot1x6LvcbXtmxmQ0VKPcQ4xdGa
         10kRLp7snTylkrSTwjvXTw8IgjdosrGAnLRaDw6VBHCSMq/3EYCh5TxFIA7mPlPgePE6
         tzi1hR9SaOnz02NnEZDb5cJExPju27Y8bz30r06Ro0CBr7k8tMuS0xUXM1tD1kKHB+aa
         fJVA==
X-Forwarded-Encrypted: i=1; AL+hErGWG3YWLbqtScx1ZfPsSXmRQ+I+O0qJ+vXwlYAwEulKZtBs2evhunI18HSh22G9AUDCX8enEDA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAlFdEmwgMLwhf1jwfP2sLA7iMPBxpYgDuCUaX7F/DwBhSFxsk
	3vU1uxWdibBGnE8ARodYMrjFUdLr2NxfK8vbmmpDNQwMJxT+rvrnM/65TNw3gGJ9XmY=
X-Gm-Gg: AZFdTZfcK8AQoBHGRDycaIcFte/o72ukH9xJjPgqq88npu0dbF9k9PIpO2MKzBdTW1t
	pe2lzX1BCXP3C5EZnzRNZT1e7MP08sL7rTYnhz9+ec6Lk1ZCrWZkl6lRXkvXXYhV3V6Zag5bJV7
	fib1xvzgai7PSe3o9MM8B6nNol1gBFb7g8X2wp2MXjW11UiujA6yezpZ8njmxNVy+a02YYRm106
	rLHNlMPSpj2HEe64fI44Xm+2IvVuwzeGNCkulHm+CGDiPv1N0JrjD1hdk7vp3ENpWZDQxPBPm2z
	Qf6gD4JDAsY6uMB3JaWyVvEqxtKuLMoVUj4phLBBhtuKlOiqyQJfvMJTgTt2GI6jHcDMGDrqhCz
	lKeEhtzB9AVAFf8OUW/+cTs68ATJM3xkp4kewzhXyPkoUcsQBooZWNt8JPxT7PAIe2xM7Caxge2
	uzZH7XfScZRTP0yvWLUk0qUzEI0kFiXQTIyMfY0iS9eGW2K7E/O5i9AcdZS5k/xTtP4P+MhNCBy
	J6T2pPShWGQmC7Dlgi1qYYiWCdyZz/YTZuPI5cdsQ0Zx2I7JjB5bOd86ImBTEfC3a4MnGQvlSC+
	9bZ48GnhSHZGysoD/mWmpue19ga4V6EhK8w4ES48hAFZGPr0+jBZJzMjtJHcoXTmFRipBu1U1+r
	ryA==
X-Received: by 2002:a17:906:b1c6:b0:c56:c294:5360 with SMTP id a640c23a62f3a-c59ea7ce56fmr1181272866b.2.1798466680986;
        Mon, 28 Dec 2026 06:04:40 -0800 (PST)
Received: from [10.202.112.30] ([202.127.77.110])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246258b96sm20276288b3a.29.2026.12.28.06.04.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 06:04:40 -0800 (PST)
Message-ID: <c97f748a-02a4-4aee-ba38-ca7fcb7c09a0@suse.com>
Date: Mon, 28 Dec 2026 22:04:33 +0800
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
Subject: Re: [PATCH v2] ocfs2: skip reclaim for discontiguous suballocator
 groups
To: Michael Latman <mlatman@gmail.com>, ocfs2-devel@lists.linux.dev,
 Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Su Yue <glass.su@suse.com>, Andrew Morton <akpm@linux-foundation.org>,
 stable@vger.kernel.org
References: <CAM6z+4LoV=yDCzetR394DWNJsf+gBdhiJEN0ChgbC1er1=1XVw@mail.gmail.com>
From: Heming Zhao <heming.zhao@suse.com>
Content-Language: en-US
In-Reply-To: <CAM6z+4LoV=yDCzetR394DWNJsf+gBdhiJEN0ChgbC1er1=1XVw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/28/26 20:52, Michael Latman wrote:
> _ocfs2_reclaim_suballoc_to_main() returns a single range of clusters
> to the global bitmap starting at the group descriptor.  For a
> discontiguous group, c_total includes blocks from all its extents.
> Reclaim can therefore free live clusters between extents and leave
> later extents allocated.  If the range crosses a bitmap group
> boundary, the bounds check fails after the group has been detached
> and OCFS2 can go read-only.
> 
> Skip discontiguous groups in _ocfs2_free_suballoc_bits() so the
> suballocator can reuse them without queuing reclaim work.
> 
> Check the descriptor again in ocfs2_do_suballoc_reclaim().  A stale
> work item identifies the group by block number, which may have been
> reused for a discontiguous group in the same allocator.
> 
> OpenAI Codex assisted with log analysis, code, testing and the
> changelog.
> 
> Fixes: 4a54331616b3 ("ocfs2: give ocfs2 the ability to reclaim
> suballocator free bg")
> Cc: stable@vger.kernel.org
> Signed-off-by: Michael Latman <mlatman@gmail.com>
> ---
> Changes in v2:
> - Skip discontiguous groups before queuing reclaim, as Heming Zhao
>    suggested.  Keep the worker check for stale work items.
> - Shorten the diff hunk headers to avoid the line wrap seen in v1.
> 
> Tested in x86-64 QEMU guests on mainline a79543c10b20 and with a
> backport to Ubuntu 7.0.0-1021-gcp, which reclaims synchronously.
> 
> On each kernel, fsck.ocfs2 reported 1024 CLUSTER_ALLOC_BIT errors in
> each of three unpatched runs and none in three patched runs.  A
> separate boundary test on each unpatched kernel left the file system
> read-only with 1024 errors.  Both patched kernels stayed writable
> with no bitmap errors.
> 
>   fs/ocfs2/suballoc.c | 10 ++++++----
>   1 file changed, 6 insertions(+), 4 deletions(-)
> 
> diff --git a/fs/ocfs2/suballoc.c b/fs/ocfs2/suballoc.c
> index 8c7e7b5..653e148 100644
> --- a/fs/ocfs2/suballoc.c
> +++ b/fs/ocfs2/suballoc.c
> @@ -2955,6 +2955,10 @@ ocfs2_do_suballoc_reclaim()
>   	if (status < 0)
>   		goto out_alloc_unlock;
> 
> +	/* A stale work item may refer to a reused descriptor block. */
> +	if (ocfs2_gd_is_discontig((struct ocfs2_group_desc *)group_bh->b_data))
> +		goto out_group;
> +
>   	main_bm_inode = ocfs2_get_system_file_inode(osb,
>   						    GLOBAL_BITMAP_SYSTEM_INODE,
>   						    OCFS2_INVALID_SLOT);
> @@ -3119,11 +3123,9 @@ _ocfs2_free_suballoc_bits()
>   	fe->id1.bitmap1.i_used = cpu_to_le32(tmp_used - count);
>   	ocfs2_journal_dirty(handle, alloc_bh);
> 
> -	/*
> -	 * Reclaim suballocator free space.
> -	 * Bypass: global_bitmap, non empty rec, first rec in cl_recs[]
> -	 */
> +	/* Reclaim can only return a single contiguous range. */

It's clearer to restore the original comments and add 'discontig bg.'
Besides the Sashiko low issue, the rest looks good to me.

- Heming

>   	if (ocfs2_is_cluster_bitmap(alloc_inode) ||
> +	    ocfs2_gd_is_discontig(group) ||
>   	    (le32_to_cpu(rec->c_free) != (le32_to_cpu(rec->c_total) - 1)) ||
>   	    (le16_to_cpu(cl->cl_next_free_rec) == 1)) {
>   		goto bail;
> 
> base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e

