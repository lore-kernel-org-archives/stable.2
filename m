Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445793;
	b=WvXIo0PLczIT75T2liI/eoR/CGbvRI6xkqwuggcTdLrLzaTE49dM39qzKjGDeh8bUhMe
	 gdXRIR/HreF5Sd+nPYgH48P0I9uQCl7Ye+ij5akXWcMfJwVm0jObk/hrzZI7M0CiDcF+q
	 0eQnTNC7YZs+YYKihPrbyqdfMRar1Dx7474MDbDzdlRUZ9rSWj/sl5XzpJscmJMwXaNJN
	 +dflw+mF2sM4mML0TV7bg188F8IdRvHMEp02Nr2cTeSMUGM0W6zWDmewBlgYSUmUC+mNI
	 AViXwKabD9NHd42fKRDqSQoHfmHDG6sfsoE8wZdYaeBjRneesDo5iwTQRGRQ9+z4Uow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=a0/hdqnW9PPK89zi8uTEzUpy5DaG6zd85GYKdUQgrVw=;
	b=lA2amgXonNxPMEa8uew55sDnjVXVlUgChQ2sG8wiUDcCkzc15vDJkg0mTKxSPeHOLGdE
	 ogUxJOkiYwJZcOsLcmX2F+05HYgctKQHBdx3o1pK07Hy9+EPQqURML4HVGHqlcC2Yd30x
	 B+p4ZTE3ns7zbEFh2ndaTqzcVl+CWjcW+QiCgWucEn1UpCfgk8iey8wJABTNy5Q68FTmx
	 ipyF4MQtCp6xu2J5kqlGOSAa68BNlnsNVbRx+PvhYsMriGqcPANbJ4SKS2iH8v3SfvDzs
	 9vWYWVOHWzMJSKp1EjeDwvlwkb2biDDNiKFQZlcTFgiWj1tnUph54tCS6/TLo60wjSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pk4WFRqt;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A56B1606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 18:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A56B1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pk4WFRqt
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-389abda70cbso3722308eec.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:29:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797445792; x=1798050592; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a0/hdqnW9PPK89zi8uTEzUpy5DaG6zd85GYKdUQgrVw=;
        b=Pk4WFRqtzHWLG6M8GPhPMGwhXIDVpFrUCa4N0NHRPGT6idUpro9ewHQe2w5p3T8zD8
         mrkPMN+xkQnbE3dhR9CBQ6x+3Zoip48Nj/YhzO5MCg4dLpkVQURDlvh/DoO/4v1l49lI
         w8wTat2yn6GtMN7KrmwwljRdlEJaUM1X4rcWMdtlV5ANqDphU6siy1ooiAdRBSs0RQgu
         4dIjTkuyRpXU1fpj62qW6aPlAqRX9MVhdbN21ijiSJF1xSG+c1TkGaa4Lmh3JmfRc77i
         Diq+/AVoVU3V3p08TJc9F/QP897QTbFQA3JwaDmsaIkdBXLIwNbbEsFt37hqj5AjtD6G
         fRMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445792; x=1798050592;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a0/hdqnW9PPK89zi8uTEzUpy5DaG6zd85GYKdUQgrVw=;
        b=NOupG3GE6s1QBA5hlGr5vUT7TbOsLE/WqAN0KpZ58AHCtmtVbrZ0Orh9KQyuhUEPFR
         cyobwBEfLmjvboIRwIsMMQFRStNEso/AnDQ7V2dxtNAp7DHQo6GJzv4sOIEuwNG2Sp/8
         1BaAFF444hVbVWWJSnm0stzeP8v81iiKnzuVEfQHQFj9qH13itByjUkFRd4RCgM5cuE5
         T/xc+dsoqgFaGN3PM1XFA59SXpEXlUiVIt7o7jnUybw81lgBSz/8pTUYZqLFUz8bVffH
         T61xGya8PSolPN8rr3shNHs/dFwTVB/7qvqx8q5hZ3EMn65axhed2gJkW6PLCD7c3byl
         hbyw==
X-Forwarded-Encrypted: i=1; AL+hErE5+Ywc+pD4FcjkSS/9mW14FmVBNvR6pp031OPmo6goMPrviX4l6Pr9irpnsY2VvEJ+3vjx0xQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCYWXkwN+FhLDnRt/LGyPwU71K+h+YH7czfIX75yW61f2xyibR
	oFFJly3v9GPzrxNggz03A0VakO4b+KH3dPQ7Vy2+Rj96+2up7c5K2Fz9
X-Gm-Gg: AZFdTZf4/uPeGtxJO3hy9E1iT3dH2ZD8exT6wNk4dBVwF9XZpNKJM/FdkRW5QeapO5Y
	WjA+qRORLbcEdl/mXxv6y3S9f+/crR0vUHKeaBVfw5zs/nslRsmAmzc+3SzeMMqZZS7qQEK51Nj
	SGNVQQlcUMn3nrOg2nQKUqayoUhKiQEs6IE5QHD+9+u038h8/D/qIBgZVBqZErDMy/sOUdV/owp
	pjWECobXyx95IZkwqjbHS7uOoyRugNLRvRBtlWsmvB6O0z+d+Pc7gYaC2mwEymr0mRL8oeR+Jc+
	3njEdK1i/5lOOHra67lD315g+XHN667LG+EwwLmOl3F7r5JarCiSrKtPq0HGYOjS/lHqROCXhCc
	g+3s5NLBGtiEDFIdFBO6e6/BVmgJ7nAu0qX2+hgZFvkeiffdpYp5GZZNPgVkEtoOw08/vI1w7YS
	N9CxMdQnSEoo7sZue76bxcN85FxH9OqmjhGLE2bUx99RGcZps5OerE2YUsRQdCeW9299bZ1T1mQ
	7k8tN/E1peSBIYo72nmRdSUlEes025wXDat+vUgAi6VNsGCgrKrJRx/hNS2iP9MtNbtJINXuF0X
	4dIq7kbBx8wAfTQbk0LVyIW1bhHYUHk85N2u5RmnplpE7LXNcF3l0fSFCECNZbrLOqyiyA+Qbng
	LjusAPePOf5mHYw==
X-Received: by 2002:a05:7300:5b95:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-38a53f8f604mr5068190eec.5.1797445791570;
        Wed, 16 Dec 2026 10:29:51 -0800 (PST)
Received: from ?IPV6:2620:10d:c085:21e8::1450? ([2620:10d:c090:400::4:678c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb30dsm13449576eec.5.2026.12.16.10.29.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 10:29:51 -0800 (PST)
Message-ID: <036776cb-f491-4031-b82f-defab28b8465@gmail.com>
Date: Wed, 16 Dec 2026 10:29:49 -0800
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
To: Chenguang Zhao <chenguang.zhao@linux.dev>, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org
Cc: hmohsin@meta.com, p@1g4.org, jiri@resnulli.us, netdev@vger.kernel.org,
 Chenguang Zhao <zhaochenguang@kylinos.cn>, stable@vger.kernel.org
References: <20261216123516.2392578-1-chenguang.zhao@linux.dev>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <20261216123516.2392578-1-chenguang.zhao@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/16/26 4:35 AM, Chenguang Zhao wrote:
> From: Chenguang Zhao <zhaochenguang@kylinos.cn>
> 
> Deleting a node shaper re-parents its children before calling the
> driver's delete op, but nothing on that path updates the node's
> leaves count. If the delete then fails, the node is left behind
> childless with a stale count. Later set and group operations start
> from the stored shaper and keep the stale count alive, so the usual
> leaves cleanup never reclaims the node, and deleting it again sends
> the driver a group() call with no leaves.
> 
> Zero the count once the children have been re-parented, so the
> leftover node stays consistent with its empty children list, as the
> recursive parent cleanup in __net_shaper_delete() already does.
> 
> Fixes: bf230c497d31 ("net-shapers: implement delete support for NODE scope shaper")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chenguang Zhao <zhaochenguang@kylinos.cn>
> ---
> 
> This issue was caught by the Sashiko AI review while it was looking
> at my netdevsim patch. That patch still needs another spin to address
> a few remaining comments, so I'm sending this core fix to net first,
> on its own.
> 
>    https://lore.kernel.org/all/20261207082349.1017115-1-chenguang.zhao@linux.dev/
>    https://lore.kernel.org/all/179686951767.3148.9460371893455684572@kernel.org/
> 
>   net/shaper/shaper.c | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/net/shaper/shaper.c b/net/shaper/shaper.c
> index b65b356da16b..2da838d4a4b9 100644
> --- a/net/shaper/shaper.c
> +++ b/net/shaper/shaper.c
> @@ -1229,6 +1229,8 @@ int net_shaper_nl_delete_doit(struct sk_buff *skb, struct genl_info *info)
>   		ret = net_shaper_pre_del_node(binding, shaper, info->extack);
>   		if (ret)
>   			return ret;
> +
> +		shaper->leaves = 0;

Hi Chenguang,

Thanks for taking a look. AFAIU, the fix for this issue is not as simple 
as clearing the counter.

On the delete path, the core first moves the children of the target node 
to its parent by issuing a group() operation, and only after that asks 
the driver to delete the node. So if the driver's delete() fails, the 
children have already been moved and the node is still left around. Your 
change fixes the stale leaves count in the core, but the operation is 
still only partially completed from userspace's point of view (userspace 
gets an error, while the hierarchy has already changed).

For the device state, assuming the driver's group() succeeded, the 
device should also have the children moved to the parent and the node 
still present. So clearing leaves makes the leftover core node match 
that state better, but it does not address the larger problem that the 
failed delete already committed the reparenting.

I am also not sure how likely this is without a driver bug or some prior 
core/driver state mismatch. It is not obvious to me that the node delete 
can fail after the reparenting has already succeeded.

IMHO this needs to go beyond just dropping the count, or we need to be 
explicit that this path can partially succeed even though userspace sees 
an error.
