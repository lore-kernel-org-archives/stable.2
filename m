Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798512977;
	b=T1ZOqNrQ9jAiJL/GfLEmyZrhE92wx4BdDoncZwN/bfS0ympjrM4yAL074dQKLJvOpeJC
	 4nZUkx42cDq130gYS4Bq9Ie2bkibmUyR17Gft5ZC++i+T0Wv8tH0/HiCrTLKi81Ovnxzv
	 jQdnqhHLzg4V62my0r7VJVbpH4oyI6S6tUDu08IyMbv6KQIPdBndPcY7zxf4MlCOh9I7d
	 3xt8PMBPHfFmkLVu5TQDyLlXV0FFB2QGw9Xg3pG8GxlUSKEJQ5Yh5puRbKJS1R8CsRAVK
	 Nubr6iqPY7WJ0rroRHTtnI4hq2VZpO2SuFuehaX+8ShUvQ/HEhC9SLPWF69LkJnpVGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798512977;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Tcayy2QPSi5S7kq6QVAhVy1YuMuad+ODKZlg3tioev4=;
	b=5id0GLp/mS/0/NipPQg4oFQZeU9OKDRhb1feHjNXbE6PYUi5JRvNq529AmPC0JRMDyEe
	 auSVxqPS2r/tSTSkPNe7bXqTRbPuVqKMyw6iXUOXTsQzRuqGFBFFCy/t+QApC0wySWyrh
	 73IYYLnpGtTXGOFqjdGuZJVSd4YlC06pUB7yZsV/F9WGiZFBLgTcGQyapAaGAqQpB+rrR
	 1ns5s4teAMv6PbLJQM/kvqMk0ov40Mr7MvyLmMpOwfcoTrj3Z29mGwO3hnSuAk8laTVUf
	 ZCXWcaMrh/nv8ppkO4AndYadqyD/7jJI48je6GHdLrXUic37zvF9qFzDVb4eADU6AMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=vNkZP7Sx;
	arc=none smtp.remote-ip=115.124.30.99
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A5F1606A335
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 02:56:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A5F1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=vNkZP7Sx
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798512968; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=Tcayy2QPSi5S7kq6QVAhVy1YuMuad+ODKZlg3tioev4=;
	b=vNkZP7SxMBXtK8VKYJdeGmaJXGiADeJ6+isiN6fKcYR+DmkJlKJbba4C8QtA/CBOIRaDTzRDQ7dv4qxJeDs8FP3Flnx4D1lAtAxuNZjeuACualyTIBp26UhhT9/fcgnKrpZy5EqyNHIt73t9mbpYIw+Y6U7EaECP3PCsVut3pgI=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R191e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068066194;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XJ-pzFy_1798512967;
Received: from 30.221.145.188(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XJ-pzFy_1798512967 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 29 Dec 2026 10:56:07 +0800
Message-ID: <347fc0b2-c63a-4882-9a5f-0e8b9bc33c91@linux.alibaba.com>
Date: Tue, 29 Dec 2026 10:56:07 +0800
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
Subject: Re: [PATCH v4 2/2] ocfs2: recheck group layout in the reclaim worker
To: Michael Latman <mlatman@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: ocfs2-devel@lists.linux.dev, Mark Fasheh <mark@fasheh.com>,
 Joel Becker <jlbec@evilplan.org>, Heming Zhao <heming.zhao@suse.com>,
 Su Yue <glass.su@suse.com>, stable@vger.kernel.org
References: <20261229021813.506729-1-mlatman@gmail.com>
 <20261229021813.506729-3-mlatman@gmail.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261229021813.506729-3-mlatman@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/29/26 10:18 AM, Michael Latman wrote:
> A queued reclaim request identifies a group by allocator inode and
> block number.  If a group is freed, reused and freed again before
> the worker runs, two requests can refer to the same block.
> 
> After the first request reclaims the group, the allocator can reuse
> the descriptor block for a discontiguous group.  The second request
> can then find the new group on the chain and mistake it for the old
> one.  Reclaiming it as a single range can free unrelated clusters.
> 
> Check the current descriptor under the allocator lock and skip
> discontiguous groups before taking the global bitmap lock.
> 
> OpenAI Codex assisted with the code, testing and changelog.
> 
> Fixes: b4cc0016f8ea ("ocfs2: defer suballocator block group reclaim to workqueue")
> Cc: stable@vger.kernel.org
> Reviewed-by: Heming Zhao <heming.zhao@suse.com>
> Signed-off-by: Michael Latman <mlatman@gmail.com>

Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
> ---
>  fs/ocfs2/suballoc.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/fs/ocfs2/suballoc.c b/fs/ocfs2/suballoc.c
> index 00a82bd..3eed05d 100644
> --- a/fs/ocfs2/suballoc.c
> +++ b/fs/ocfs2/suballoc.c
> @@ -2955,6 +2955,10 @@ ocfs2_do_suballoc_reclaim()
>  	if (status < 0)
>  		goto out_alloc_unlock;
>  
> +	/* A stale work item may refer to a reused descriptor block. */
> +	if (ocfs2_gd_is_discontig((struct ocfs2_group_desc *)group_bh->b_data))
> +		goto out_group;
> +
>  	main_bm_inode = ocfs2_get_system_file_inode(osb,
>  						    GLOBAL_BITMAP_SYSTEM_INODE,
>  						    OCFS2_INVALID_SLOT);

