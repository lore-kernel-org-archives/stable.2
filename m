Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122852;
	b=loz7NqCcQBjAugOqiU7w28uDvNXLuYVqI8wIl62mZmLQne32cdoeTiZDqFsWtxcM2Saw
	 WRC07BNP8Pyxs9WlQNFIpnogZY+hYTnTbXb2b/rWBRrcQY+vt+0lHVklNDxMsv59EJmGO
	 33BQ+1dg8xpHB0xp20pTu++OSQORpioldBzNflvJa4HKJTVYU6F+ICYFhyqw23AX7HTJv
	 vSOpHLv87JOt1rTQ0HjYUm7WYpCvK8zCxVIl2qlOY9AiyrNaxlSxwxA1JUDyejtese/6K
	 RlR4p8NH0vj6D9m1pU2huqcMqU3Yu3ghg6HIUz7EHMUs5PPWdL7V0oRzHIpA09Ai9Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122852;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=WxlHYDTr/cptM3q4UUSOU4rGgehcydNB8GEkKdQdTco=;
	b=WV+qNfScCy1JG3fu1SGVYisif+zRouUEHVO+dLYNbO5mKiBdbGDE3pgUaVVd+FisNXkb
	 mxWT6u9hrihPgFNxLGBQFIAT62GiRv8PtylYzE+NT9OH+6xp+IPgx/A7bzACdQRIJVWXe
	 ZcbUFJPEWxR0RjbeSFN0ulSIPfXf2rlA+35SNABQPYhfTv3ggop8mCrLtefFgC69gIUj4
	 bIdlPIjnbSe5TcY+2WrVZcxj2taTrBJSmC3AJkUhN6F4gkUrNUshAOg3se3fbVaow5wS8
	 CgJNZ08MRvjrYOMHeo21yj483n3j10Rd3iX0Q6jH7j4oV3ebKRZJZPUgJo+bNICQ5uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=P1HRUNjv;
	arc=none smtp.remote-ip=115.124.30.132
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57BAC606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 11:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57BAC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=P1HRUNjv
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796122847; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=WxlHYDTr/cptM3q4UUSOU4rGgehcydNB8GEkKdQdTco=;
	b=P1HRUNjvnwheAdqW4QVB9rpxH9+NJ2HakmQ9EF4G5EadT+4SwjFpF3J+YIvs7h02P9zcn0TcqxuxtHYGWPeMs1z4eAsUtaUlAr9mv44UI3B7zmodBTs2EUkVg60MjpudfyWOKfTr/2C25+Q96MubfddlfeLdibOTlgWic25rFzE=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R191e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XG-1JSh_1796122846;
Received: from 30.180.33.101(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XG-1JSh_1796122846 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 01 Dec 2026 19:00:47 +0800
Message-ID: <83f68a61-0a2b-4a38-9ac0-52c7f1a97f9a@linux.alibaba.com>
Date: Tue, 1 Dec 2026 19:00:46 +0800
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
Subject: Re: [PATCH] ocfs2: don't free a NULL chunk in
 ocfs2_local_quota_add_chunk()
To: Jan Kara <jack@suse.cz>, zzjas98@gmail.com,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>, ocfs2-devel@lists.linux.dev,
 stable@vger.kernel.org
References: <20261130-kbug-l1059-ocfs2-quota-v1-1-ea88bd28639b@gmail.com>
 <nzcjdniso3fiiv65y6rc3nmib2cw37suvqihqkjfp6qzrzwg5u@pz7r4tzwn7ix>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <nzcjdniso3fiiv65y6rc3nmib2cw37suvqihqkjfp6qzrzwg5u@pz7r4tzwn7ix>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/1/26 6:36 PM, Jan Kara wrote:
> On Mon 30-11-26 17:56:19, Zijie Zhao via B4 Relay wrote:
>> From: Zijie Zhao <zzjas98@gmail.com>
>>
>> ocfs2_local_quota_add_chunk() allocates the in-memory chunk only after
>> the local quota file has been extended. If ocfs2_extend_no_holes() or
>> ocfs2_simple_size_update() fails, for example with -ENOSPC on a full
>> filesystem, or if kmem_cache_alloc() fails, the function jumps to the
>> out label with chunk still NULL. The out label then calls
>> kmem_cache_free(ocfs2_qf_chunk_cachep, NULL).
>>
>> Unlike kfree(), kmem_cache_free() does not accept NULL. It calls
>> virt_to_slab() on the pointer and reads the struct page derived from
>> address 0. This can oops, or warn about freeing an object that is not
>> from a slab page.
>>
>> Allocate the chunk before the file is extended and return right away if
>> the allocation fails. Every jump to the out label then has a valid
>> chunk to free. A failed allocation also no longer leaves the local
>> quota file grown by two unused blocks.
>>
>> Found by a static analysis tool.
>>
>> The fix and this changelog were drafted with AI assistance (Claude Code,
>> with a second review by OpenAI Codex), then reviewed by the submitter.
>>
>> Fixes: 9e33d69f553a ("ocfs2: Implementation of local and global quota file handling")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
> 
> Looks good. Feel free to add:
> 
> Reviewed-by: Jan Kara <jack@suse.cz>
> 

Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>

