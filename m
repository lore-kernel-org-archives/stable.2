Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796110309;
	b=K07L+6jncluJxqeRXX/q0eJOKG9KQkYMpru3Bx9qijtG4310jfQnlDCogW1RVqDJubP1
	 T2ApFzYiMueym0sd+AM2Jx8viCei5mvvDasCEv8qzGrSrwx6aUWtZrv1J5aZI2pF0Bvs5
	 J2nsMo2W3GtEbT8wmuRclow3irXieCX56ozKamJtSGsX7frCcduPgX1oZiUv5z92QWnCT
	 yq/pZj6UtdyB9f0HuperFdTWyBQFQEoMkNRHx4z5U+OD3ZVNDtzQVPu+cwkdk7+4yhc1J
	 E71Bm2DCKMa0fuWQ5VYOCxypI23vcFA5Gn+DgwV+t5jtWargFtYRjais6HAER8NIEOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110309;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Ycu0aNX/TRiNgNWpBEMWh1FxhAUM7SO9MfCbfbcGLzk=;
	b=ipjMq068CUrtQMddsyyj/ktMXBYmsj3xMqeAA3euUpfzGNylvPhA4MGyh5yxHAhss/WL
	 BBI6zAT1Pom0U6aT8Q6QTAaDkOx7MdXDOLHCRC9yUVY6iHUr9q701fs/gyxUJLo+MtQHK
	 eTMPkGKSFpep7MZOFmjZwBz4lJaRED6jJfPt693/XpwlVvlUEi81OdAFzynZRgBE8yQkE
	 I9Mj9NWlHEHScmI/en4K/4idRvATCJAIe76Nen1ml2Zq44NCjzjrOvMSe3zg002OLJWpb
	 wqvrzjl2e9TB4p5UwIu2hW3/HMOoMrtAREOy0ZxmldK9jUx9nZpWJpkBbpVuKd4sTJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ttz8Hqdp;
	arc=none smtp.remote-ip=115.124.30.97
Received: from out30-97.freemail.mail.aliyun.com (out30-97.freemail.mail.aliyun.com [115.124.30.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B7B7606A690
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 07:31:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B7B7606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ttz8Hqdp
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796110303; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=Ycu0aNX/TRiNgNWpBEMWh1FxhAUM7SO9MfCbfbcGLzk=;
	b=ttz8HqdpNaITowYzJAxB7CY0Iq7c04nZruBuee/lJ+lErixCWvDKnagjVbcSE/4snCvGOUcNCywuXT7kUQn1S66UbaZF0o3TuVqkZZagSyEltn/MLvNikLqZxXHjW08fWx/XCMwERqWQKG4JQvjrd78EpnkWcPt69rbrpMZLGxE=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R181e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=14;SR=0;TI=SMTPD_---0XFwRHs3_1796110301;
Received: from 30.74.144.135(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XFwRHs3_1796110301 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 01 Dec 2026 15:31:42 +0800
Message-ID: <908d52b3-07d0-4977-91c3-cf63ec073489@linux.alibaba.com>
Date: Tue, 1 Dec 2026 15:31:40 +0800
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
Subject: Re: [PATCH] mm: vmscan: fix inverted free page check in
 allow_direct_reclaim()
To: Zelin Deng <zelin.deng@linux.alibaba.com>, linux-mm@kvack.org,
 Andrew Morton <akpm@linux-foundation.org>,
 "hannes@cmpxchg.org >> Johannes Weiner" <hannes@cmpxchg.org>,
 Kairui Song <kasong@tencent.com>
Cc: stable@vger.kernel.org, Qi Zheng <qi.zheng@linux.dev>,
 Michal Hocko <mhocko@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>,
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>
References: <20261130064652.184634-1-zelin.deng@linux.alibaba.com>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261130064652.184634-1-zelin.deng@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

CC more relevant people

On 11/30/26 2:46 PM, Zelin Deng wrote:
> Commit 4bd22a7ae574 ("mm: fix duplicate accounting of free pages in
> should_reclaim_retry()") removed the free-page fallback from
> zone_reclaimable_pages() and added an explicit check in
> allow_direct_reclaim().
> 
> Before that change, allow_direct_reclaim() skipped a zone only when it had
> neither reclaimable nor free pages. The new check was inverted: it skips a
> zone when it has no reclaimable pages but does have free pages. It also
> keeps a zone that has neither, adding its watermark without adding any free
> pages.
> 
> As a result, allow_direct_reclaim() can keep returning false and leave
> direct reclaimers throttled even though free pages are available.
> 
> Negate the free-page test to restore the previous behavior while keeping
> free pages out of zone_reclaimable_pages().
> 
> Fixes: 4bd22a7ae574 ("mm: fix duplicate accounting of free pages in should_reclaim_retry()")
> Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
> Cc: stable@vger.kernel.org
> Signed-off-by: Zelin Deng <zelin.deng@linux.alibaba.com>
> ---

The fix looks good to me.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
