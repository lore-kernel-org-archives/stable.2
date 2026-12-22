Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948930;
	b=ZkLZHzIqBJRXmJszi0rUjHkZsLuHTNP3r0+Fq9tjjDFM5SHAOvNyU38WsDVFbRfd2gPQ
	 xVk0OoiKode1VpWhhVVSfMxpLWrimBrUKZRZShlvxo+quPGQukF1kUmrNcYTeJEnhiNjk
	 KbYvOy+P/bzRRlg9x//gD7n6yVdny6m/DZhuD6te9/geELlTXC+BGEHEgA0PNf4Ir4KjB
	 sacCcs7tS98nweJlAIgSJ6fdQr7p3lA/klfj/H4Q+niWzRzn92LYXNZB/DTM1FUdtLYz0
	 CjRubthBM/zORw7GkCRtVoBnCVe258F0zGtFu6/BjZORd00nBa03hUUHOGt1inf6UbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948930;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rvSiN32mKci1iTPegeOD+ctJQHSpS0Wc/5M4Gg3YJiE=;
	b=KSjS88kn5e9FyOa+kDRO0cf1iapBghTPJ/Cy5ipL1nQM8Uzbtwba7SIamX6n22JNsSyn
	 NVrxuwh2EXloDgRRw4GlA6JVTBblbX9zodJTcNRx+QNnazreM//q1bbN6TSLc++AaWy2j
	 3/EcZEfghe8JG2JOHv9Zj7+mo2lJN8pvoyfZzvPu4x6+dxw/1L3nRmLByjeZGxavja365
	 8zyns0Ve3FQv3v0LOJU20AFDnGmGm2lHGS0YLwQPy+qGftD4Be+ZPttIEBevsPvqaUUty
	 AKlv8KBtr81iuRQL7UbYFALOCXTYhMTws4Ie9106kSmuDcJWgkoC6Gr1RIT9Oaj5QEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bTtyDEuf;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Aqvjl6y2;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EBD3606A333
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 14:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EBD3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bTtyDEuf;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Aqvjl6y2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797948929;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rvSiN32mKci1iTPegeOD+ctJQHSpS0Wc/5M4Gg3YJiE=;
	b=bTtyDEufyVa3qPzRPKoR2Z/tG7/pITjlJ3HvUMkckmFYvFBrOivVFglcDWCsl1WsVPfLhx
	SnYaEDlh6v0Z2dZ3sHfSqGj8vc6VHcwytxNIfPcURdbxu6mUQElKh8a7k3WYXjzVIjnSfC
	eq+Jnws5trMx0VqyHIFSF/bAZqNbdvY=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-336-1cA87NDTNvWcmwVQEmmE7w-1; Tue, 22 Dec 2026 14:15:27 +0000
X-MC-Unique: 1cA87NDTNvWcmwVQEmmE7w-1
X-Mimecast-MFC-AGG-ID: 1cA87NDTNvWcmwVQEmmE7w_1797948926
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bd7eb04b46so6363325e9.0
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 06:15:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797948926; x=1798553726; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rvSiN32mKci1iTPegeOD+ctJQHSpS0Wc/5M4Gg3YJiE=;
        b=Aqvjl6y29DSZNbFx3HmaP8+jx5+jvFT7HsSows2ObyM5AAG85Gl1wuaXCR21dJTR0D
         uYgBLQCC5A8zgGJdLhrMvDxtIDRWRE84zGayyvCrT4aprjMOz+nPdO9o+HgfGSgUsjv9
         SgxBXPlVpwqev0EvME45oFTqu0caB1BQwiiam4yfAGn0Pr54wdINhmdXjIhbbZePKPar
         4wMoQuhGJeeDTQ9j+iq/iWVxL+bhU4Hw3ijoX1Oq4+wNOvWclELDEyL8EeRBhmrcnxGj
         WB3ghOxTuDCwz3NZPH5dBrN0OIuh+Y07KBtptktSxjVgQ1Rq90K+oB9gfDWW7ZKFzysW
         HdLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797948926; x=1798553726;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rvSiN32mKci1iTPegeOD+ctJQHSpS0Wc/5M4Gg3YJiE=;
        b=MUT9CKgljSw9SdkHCe5R+6f3/dR1IsraVji62txQphOhE6ByrI5uL+s4kNAItwuwK2
         /gWsJKqUzWLL6oMB9EEVoV+y7gqVkQNMUxlEilrONX7iP/vrLrLRIcTHCGAJBVHEymlB
         vOxSCnXqAcBj+ESt3WVmzgGX3XY62nDOyam/HYrXqc9feE09XAAPnw/4Mb5h5LczUfN4
         37035Vqfx6rVYRoKcBLo6PyI3wsQXJoxl8+Xxcg9ls2VgC7FWPmoginyhVmWFTcTaN9a
         EwQWKG/q/nhCB7djVzcpeWg2cSukleMa3x68ufDSXqQtPcqT0HNM0uaucXJi+ALk7tq/
         ToUg==
X-Forwarded-Encrypted: i=1; AL+hErFBAeHLK/TYmAdEYgKyXMBe4BGvjgf+lWJlqTRnmS5WUb83h9SKKz3zkds4QEh28Cptv07q4qc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpTmoNxrlVWHRcQKekAJaz6mZOcPU8BEMaKAB7Abiolgc+V9h2
	JHZ3+xMSMz6mzGBP43XPxSX0ynZFqR3GQFzUMjBbbYKgCN1xRleUmnoSHLZpsqgpymX8NJRcxOn
	vt7FHVs4wOgXhLZGu56gl6J7A96pi/3n0NpJtWAhcn6xXA8X2iKGEhTTh/g==
X-Gm-Gg: AZFdTZdA65SX9s2yzcdCsWgBFTwhMMHdJgS0WaJNRT4evqwTjKeVPHfXCEOGPcGvbC0
	iDGYmzLYpa8wQEorTEtWwq2YSVollfIF67hJTBPdOXzW2K8VL7ki7zSg697azV5cTElzlKcnRq2
	rB5gH7WLn4kKl3HzdI0tuWPdKVYEUb0SwRWgqich+cnFwLFvJCo217uXZ68CQ2c5IHqJw61QXZ2
	W+71wkhbqlwf3tK9Ng/gzwUAQXRxPPoAFMR/wcANfGCf2aE2mapJhaqfxYoDTeSaev0mkzxW8/2
	yicKSlfMXY9oiZCbFLAvgZ1EkuZV/rUG/FQzP1Nu5H5FY+7av9EMHP6CyDqx4ChAIbPB9xz1KKD
	ApjMHefssNWKHcLGqjPFZJY8IsJbNxeSFQXK8dld+ZUhJJ7S6/nFuICo7877B85aPL+fa0rG2+O
	ciyLTQJ02uugIQPDzUYs5xmVTHKu1xsCrEu3b2zkNBYnV9qXNYOjzcY+I=
X-Received: by 2002:a05:600c:34d3:b0:4bd:96c1:5643 with SMTP id 5b1f17b1804b1-4bdcf8b9583mr42279465e9.29.1797948925853;
        Tue, 22 Dec 2026 06:15:25 -0800 (PST)
X-Received: by 2002:a05:600c:34d3:b0:4bd:96c1:5643 with SMTP id 5b1f17b1804b1-4bdcf8b9583mr42278885e9.29.1797948925479;
        Tue, 22 Dec 2026 06:15:25 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm272648085e9.15.2026.12.22.06.15.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 06:15:24 -0800 (PST)
Message-ID: <ec046c91-279b-410c-8bdc-1a08869fea38@redhat.com>
Date: Tue, 22 Dec 2026 15:15:22 +0100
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
Subject: Re: [PATCH net v8 2/3] net: openvswitch: do not record user features
 when the change fails
To: Minxi Hou <houminxi@gmail.com>, netdev@vger.kernel.org
Cc: aconole@ovn.org, davem@davemloft.net, dev@openvswitch.org,
 echaudron@ovn.org, edumazet@kernel.org, horms@kernel.org,
 i.maximets@ovn.org, i.maximets@redhat.com, jesse@nicira.com,
 jhs@mojatatu.com, kuba@kernel.org, linux-kselftest@vger.kernel.org,
 matttbe@kernel.org, paulb@nvidia.com, shuah@kernel.org,
 stable@vger.kernel.org, tgraf@suug.ch, willemb@google.com,
 zoltan.kiss@citrix.com
References: <20261216104013.2701388-1-houminxi@gmail.com>
 <20261216104013.2701388-3-houminxi@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261216104013.2701388-3-houminxi@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 11:40, Minxi Hou wrote:
> ovs_dp_change() records user features before updating per-cpu upcall
> port IDs. An empty per-cpu-pids attribute makes that update fail with
> -EINVAL, leaving the features recorded without taking the
> TC_RECIRC_SHARING reference.
> 
> Record the features after the fallible update, and use one setter to
> keep the recirc bit and its reference in sync.
> 
> Reported-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
> Link: https://lore.kernel.org/netdev/998d522f-e61d-420f-9834-6bdcbaab1361@kernel.org/
> Fixes: 35d39fecbc24 ("net/sched: Enable tc skb ext allocation on chain miss only when needed")
> Cc: stable@vger.kernel.org
> Signed-off-by: Minxi Hou <houminxi@gmail.com>
> ---
> v8: Shorten the commit message and the setter and teardown comments
> (Aaron Conole).
> 
>   net/openvswitch/datapath.c | 49 ++++++++++++++++++++++++++++----------
>   net/openvswitch/datapath.h |  4 +++-
>   2 files changed, 39 insertions(+), 14 deletions(-)
> 
> diff --git a/net/openvswitch/datapath.c b/net/openvswitch/datapath.c
> index 960d97c71fc3..944cd31ae273 100644
> --- a/net/openvswitch/datapath.c
> +++ b/net/openvswitch/datapath.c
> @@ -1710,6 +1710,33 @@ static struct datapath *lookup_datapath(struct net *net,
>   	return dp ? dp : ERR_PTR(-ENODEV);
>   }
>   
> +/* Called with ovs_mutex.
> + *
> + * Keep the %OVS_DP_F_TC_RECIRC_SHARING bit and the tc skb extension
> + * reference in sync. WRITE_ONCE() because the packet path reads the field
> + * without the lock, and READ_ONCE() for the same reason.
> + */
> +static void ovs_dp_set_user_features(struct datapath *dp, u32 features)
> +{
> +	u32 previous = READ_ONCE(dp->user_features);

There is some confusion that need to be cleared above.

dp->user_features is always written under the ovs lock and can be read
both outside and inside such lock.

The write operation needs a WRITE_ONCE(), but only the read operation
outside the lock need the READ_ONCE() annotation. I.e. above is not needed.

I _think_ it would be cleaner to fix the _ONCE() annotation in a
separate patch.

> +	bool was = previous & OVS_DP_F_TC_RECIRC_SHARING;
> +	bool now = features & OVS_DP_F_TC_RECIRC_SHARING;

Also please respect the reverse christmas tree above.

> +
> +	WRITE_ONCE(dp->user_features, features);
> +
> +	if (now && !was)
> +		tc_skb_ext_tc_enable();
> +	else if (!now && was)
> +		tc_skb_ext_tc_disable();
> +}
> +
> +static void ovs_dp_clear_recirc_sharing(struct datapath *dp)
> +{
> +	u32 features = READ_ONCE(dp->user_features);

For the reason mentioned above, READ_ONCE() is not needed here.

/P
