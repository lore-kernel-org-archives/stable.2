Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617245;
	b=oWk1/Mz4BP47+Lkt6AiOawUzdHyOmXpfb/68Qa0g7m8yQ3iI0LNL159UFuX6+nTCLAIT
	 b3V7WFxvxNR2zSsANnqLOUizLHzAbkhn5DBP9DXj7EqnbiHc5GVyR3eEgVcnmWdpGa9ir
	 JlKrXWYQtDRqF9vFmsF5ew2+bmxAZK4zTBXjXb9VSHb0NTzUGPv7ij0i0U4ju/jbnYcxR
	 VsjFz8JHYyxU/zshcU49AAHGO/LOMm5zgQZaJ9yYH0D0TLVMoiN23IUB08sYovsymphnD
	 0/fuQ7hklzziyBBerse5ZKxqHeM4D4wLEiLOgRx6wUxyseaPPCkwQ+XHCIB+egqH0uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617245;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=aFCcWiQa0XuJ24BbsSqSCnkvcCa7xJKy+kgBtorIA5c=;
	b=xkSpHX+S75qXWgUoWmrvOPSEeXGhJGCcsNMZAdARCwj505WeaZUB20zviMkoyEWwXpBP
	 x3UA5p8Cu3r2SYMIKqkIlEB7fyASS/rgpSE31+HWe7tsDq3cAMUyWEwu1OSupiF1jZkJy
	 0I3CM7IO6sb4e+kI1P8Ke6cswzr3+mOaZL/g1mm5MZEwIuuKCtYZU514ID2VAiRbR6YGx
	 lZ1s9Gzy7yGXYZ6trlkOKeKbocIu6qRvhYzfxiEEzDAzQwUHEle6ID9BVBdgsHXSXgJkt
	 8Xvpv+BfLzyAtOKlrSdHUwgedFf2+TK8vIEjvf5A8MkDx/IQKxgxkBNAhsaSrKXycoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bCY8kKCU;
	arc=none smtp.remote-ip=91.218.175.125
Received: from out-125.mta0.migadu.com (out-125.mta0.migadu.com [91.218.175.125])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF845606A68B
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 07:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF845606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bCY8kKCU
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=aFCcWiQa0XuJ24BbsSqSCnkvcCa7xJKy+kgBtorIA5c=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798617240; v=1; x=1799222040;
 b=bCY8kKCUgD1LIDbZYZf/4U/QDXiW+4GVFc6jcysRBOPMtADU0HKcLRgwp64wYXOBjRw1VvQW
 t8x6RI+VLhN+p2QQoy0nOzw3QNhX80UvekCFzGvNCHONGaPX0KIBq2IWbBMRf+/lvFHhZkp9EHq
 tcehuLi1o51nBZItY2HRwtQc=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 757244e19d084937;
	Wed, 30 Dec 2026 07:53:59 +0000
X-Mizu-Trace-ID: 757244e19d084937
X-Migadu-Flow: FLOW_OUT
Message-ID: <56b32e7f-ce96-4d67-87bf-ac589fd17969@linux.dev>
Date: Wed, 30 Dec 2026 15:53:53 +0800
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
Subject: Re: [PATCH net] net: shaper: reset the node leaves count when
 deleting a node shaper
To: Mohsin Bashir <mohsin.bashr@gmail.com>, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org
Cc: hmohsin@meta.com, p@1g4.org, jiri@resnulli.us, netdev@vger.kernel.org,
 Chenguang Zhao <zhaochenguang@kylinos.cn>, stable@vger.kernel.org
References: <20261216123516.2392578-1-chenguang.zhao@linux.dev>
 <036776cb-f491-4031-b82f-defab28b8465@gmail.com>
Content-Language: en-US
From: Chenguang Zhao <chenguang.zhao@linux.dev>
In-Reply-To: <036776cb-f491-4031-b82f-defab28b8465@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


在 2026/12/17 02:29, Mohsin Bashir 写道:
>
>
> On 12/16/26 4:35 AM, Chenguang Zhao wrote:
>> From: Chenguang Zhao <zhaochenguang@kylinos.cn>
>>
>> Deleting a node shaper re-parents its children before calling the
>> driver's delete op, but nothing on that path updates the node's
>> leaves count. If the delete then fails, the node is left behind
>> childless with a stale count. Later set and group operations start
>> from the stored shaper and keep the stale count alive, so the usual
>> leaves cleanup never reclaims the node, and deleting it again sends
>> the driver a group() call with no leaves.
>>
>> Zero the count once the children have been re-parented, so the
>> leftover node stays consistent with its empty children list, as the
>> recursive parent cleanup in __net_shaper_delete() already does.
>>
>> Fixes: bf230c497d31 ("net-shapers: implement delete support for NODE scope shaper")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Chenguang Zhao <zhaochenguang@kylinos.cn>
>> ---
>>
>> This issue was caught by the Sashiko AI review while it was looking
>> at my netdevsim patch. That patch still needs another spin to address
>> a few remaining comments, so I'm sending this core fix to net first,
>> on its own.
>>
>>    https://lore.kernel.org/all/20261207082349.1017115-1-chenguang.zhao@linux.dev/
>>    https://lore.kernel.org/all/179686951767.3148.9460371893455684572@kernel.org/
>>
>>   net/shaper/shaper.c | 2 ++
>>   1 file changed, 2 insertions(+)
>>
>> diff --git a/net/shaper/shaper.c b/net/shaper/shaper.c
>> index b65b356da16b..2da838d4a4b9 100644
>> --- a/net/shaper/shaper.c
>> +++ b/net/shaper/shaper.c
>> @@ -1229,6 +1229,8 @@ int net_shaper_nl_delete_doit(struct sk_buff *skb, struct genl_info *info)
>>           ret = net_shaper_pre_del_node(binding, shaper, info->extack);
>>           if (ret)
>>               return ret;
>> +
>> +        shaper->leaves = 0;
>
> Hi Chenguang,
>
> Thanks for taking a look. AFAIU, the fix for this issue is not as simple as clearing the counter.
>
> On the delete path, the core first moves the children of the target node to its parent by issuing a group() operation, and only after that asks the driver to delete the node. So if the driver's delete() fails, the children have already been moved and the node is still left around. Your change fixes the stale leaves count in the core, but the operation is still only partially completed from userspace's point of view (userspace gets an error, while the hierarchy has already changed).
>
> For the device state, assuming the driver's group() succeeded, the device should also have the children moved to the parent and the node still present. So clearing leaves makes the leftover core node match that state better, but it does not address the larger problem that the failed delete already committed the reparenting.
>
> I am also not sure how likely this is without a driver bug or some prior core/driver state mismatch. It is not obvious to me that the node delete can fail after the reparenting has already succeeded.
>
> IMHO this needs to go beyond just dropping the count, or we need to be explicit that this path can partially succeed even though userspace sees an error.

Hi, Mohsin

Thanks for the review.

I don't think we can roll the reparenting back once the delete fails: after ops->group() succeeds, the device has already moved the children, and undoing that would take another group() that can fail on its own. So the best the core can do is keep the shadow state in sync with the device — children moved, node left childless, delete retryable. That's what the leaves = 0 change gets us.

Fair point on likelihood — no in-tree driver can hit this today, so I see it as a core self-consistency fix for when node-scope drivers show up.

I'd like to take the second option: keep the fix and document in the delete op docs and a code comment that the reparenting is committed by the group() and not rolled back if the delete then fails. Does that work for you?

Thanks

Chenguang

