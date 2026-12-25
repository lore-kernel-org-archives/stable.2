Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798210344;
	b=FrZuBOj4m6gmPWuWU2WqYYafScndLqJ7ew1q6PobUUak1v2Nu6l2FpjaWO0sMPZb27K9
	 t8/Z7VYClnaR6FiJRPuf3k4HTMpcs0pNxAWe6sHhoLJyQSd10WQV/SJ/9u+NmxFLk+VIU
	 DVtkaNwk8ifFgOFyzVWNSkfZtUW9mPmMBO4j/oaDw/RneP2E4MBu7+MD9S/wdX53sB8Wj
	 spFjmEnjvUDpQW8jrGiyWQd79aZZ9l7iFdztjArSnqai6E4aFDVSA9gwVu2m26rerNG82
	 O01GzV6yZjsz6tzT0KyXn0f8+MndMess2okNbtcNZ9zmaqf54T6+4E4xvneZVsoryBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798210344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=yckGvySBQYzyyXum3kxiGNL1yxAEi5ywSzo1s7CDpzU=;
	b=FDUDKWCWGxIVIzBBGVNUWN7Adu8RDDn+kPD+P9tQWd3lv3jwFA9sE9g6WOdL63nyEPzV
	 U+jC34JYr0nCClhI50kc0ArBKAn7wfuLzUIfX7rSdK8JBvtTXJngaIDRH9FcRG5JV3ZeM
	 ODhCJZ2D5Na9kPtDcNQxrf7l1z+LDFEuZHqxul6vknz349AERPO2HRMfIbdCW4NVNB5VY
	 1lJ32Y2aqTkXLslJb0YV2VhBeOQ0oKxFniLUhDVLRXwnlwMclWYHC/ZYzgzMO0xITh3NT
	 wuTcfLOYBLRLbMLRkpQAkX7GcJafaAHjsZ6rVL1FJb1VsrtEo7jD5S5ppRwY+A88pqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QUqrZ9QI;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE4CB606A31F
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 14:52:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE4CB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QUqrZ9QI
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so1652940b3a.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 06:52:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798210343; x=1798815143; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yckGvySBQYzyyXum3kxiGNL1yxAEi5ywSzo1s7CDpzU=;
        b=QUqrZ9QIOERfCQKCPhc3kMSl7DyvuScD/0F7W8rFek9fXVKDJ1VrQ5ZkJnIOnlnk3t
         avFqm1oeMkkcJWat8n08AEOb3uVGnM3Y6DrsJmcO8HX5aw8fk+OjUyzqb0/TxRLx8ENN
         XswL1KozCBDGoynGmcQETq4R6TYk3Hr4cHqJaADmGxx1yZKiVrQP7L4GqoDUjGFJiEwb
         FkssjoC8SmhHHHGg8DTbGNgqagUGUMzEoTPjLZqB15z0Z+CpESQXH5Kj2vpDQ79d5/AB
         Q3op3bnm54ws/iIBBTibRMEP47IzFQiykzWeu4xLRm3ULNyTR+fxcGqb7NrGdU3Hn5LA
         pZFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798210343; x=1798815143;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yckGvySBQYzyyXum3kxiGNL1yxAEi5ywSzo1s7CDpzU=;
        b=y5wMhowg1qAJX8KL/V60offZU3czey3fqFwGJL/TFc6VZZCOmQ+1LbYSG3H6hzf4TH
         QYsPupKI0Fwnm+xL/Cqz45hYELbWxf//tqW432wEwuiXzjo+Hcn8IjTWBFpvSv0OY+Sg
         LLTBJgeTQCb3R42fkV6XxypDHvDNxV64BS3hC6rUFMxDVPv9YNxxuRciIZg4XE4LD3i8
         godd8WwGre3LCcue5NDL0IyN47PSaJwyQUFexYLtngp7ZEQAsVG2BeJhYUlsaqBpadK+
         iyEkfd65ZQ1d/RRfn9vSQqRK0cPFfg/SOg7X30roHpIomQUX5/NkF4urE6m2ghf2TM/K
         dHNQ==
X-Forwarded-Encrypted: i=1; AL+hErH1elrJlmm9PWubfxFyilfuqOgNl+9CmjGzV5Bn/FQUaoUtI55oylJdTPpoWOdEkryTJuq5pR8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEX+CoiCjAuCnh+YPsj4NvpoYCGYH5BVvR4q0cbsKZprl0JaDUc
	3/V6FiMAhYOsirFOtErc5Ic81f1vFf2GQfu1Br4BZjpCNfxq4lkTPIIg
X-Gm-Gg: AZFdTZdlDyrrqvlttzmgnVNi/ONZQW1M0GRYKpyvHWytAcY7ldSdNCqTL1bL3MErLqI
	HVX0Sodnbbp5hQARYPc/QKUgo2A2l/bg/wEvE/O3B4G/2RLZwpLlz9Anp/W+hGDlVEc98uaNVON
	7HAZziEef5oIriDwHL+FgXOCd1Y3BYtretXvFD5Z9yyWx/9ydaWt1IgpvvY+vfEz/JBi9wBBkgk
	0Uc2Wji90Gl4dpByuTqc6Y+3oEYZ0W6NtxBiIa4d+ZmACnOx8Cd0qlrid3bCtVClBjmCxwHfroh
	ls1Djptoo4G5nzqAtJpU8V8QHmNeXDHRY7AEz5afKeRWuWRgabUx//03rPcaAS6pQWJyBFP/EbM
	22Ytxboa5CaeYb02bcuvMxYEAhWU1irM289Uj5QN9vPJDDK+NTitufErxNAh7LisJg1whnNHfMu
	Fr3JzriPIQVp1DTYIZrpcBZaPd+ISdQpqIBYn+xKJV++5Nsrv+T/GhqPKty2sPhQ19AJMmE2ed+
	bvlfmCIVZvp3Sa2wDbauwokiSTMvlr9QhHrdVS8wwyCfB7msajZLiEp+7JXOyo3hvfVbVn43VpR
	1nV/MwAFutJ5Tatgw8Vmpq29pkT+MfmelP9Zx2K3Oap/uYmh813ecw==
X-Received: by 2002:a17:90b:3c91:b0:3bb:66f0:4aae with SMTP id 98e67ed59e1d1-3bbbb7e0d40mr9454060a91.66.1798210343117;
        Fri, 25 Dec 2026 06:52:23 -0800 (PST)
Received: from [192.168.0.4] ([115.69.119.45])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe762eb75sm6585484a91.3.2026.12.25.06.52.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 06:52:22 -0800 (PST)
Message-ID: <944e2de8-37f4-43ee-9e6a-42cf20cc0b8c@gmail.com>
Date: Fri, 25 Dec 2026 23:52:33 +0900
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
Subject: Re: [PATCH] ceph: fix inode refcount leak in queue_realm_cap_snaps()
To: Xiubo Li <xiubo.li@clyso.com>, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261222062729.1905662-1-jdoh.kernel@gmail.com>
 <a474ac94-77bc-4b4b-9256-616f1ad7ba58@clyso.com>
Content-Language: en-US
From: Junwoong Doh <jdoh.kernel@gmail.com>
In-Reply-To: <a474ac94-77bc-4b4b-9256-616f1ad7ba58@clyso.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/24/2026 10:10 PM, Xiubo Li wrote:
> The same return has a second problem from 1ab36c9dfa01. It skips all
> the remaining inodes in the realm, not only the one that failed, so the
> snapshot gets their post-snapshot data. I wrote 'A' to six files and
> left them dirty, took a snapshot, then overwrote the files with 'B'.
> When the first allocation failed, all six files read 'B' in the
> snapshot.
> 
> Continuing the loop fixes both problems and restores the behaviour
> before 1ab36c9dfa01, where only the failed inode is affected (1/6 in
> the same test):
> 
>             if (!capsnap) {
>                 pr_err_client(cl,
>                     "ENOMEM allocating ceph_cap_snap on %p\n",
>                     inode);
>                 spin_lock(&realm->inodes_with_caps_lock);
>                 continue;
>             }
> 
> Could you fix this at the same time in this patch.
> 
> 
> Thanks,
> - Xiubo

Hi Xiubo,

Thank you for testing the patch, and for catching the second problem.

I have sent a v2 that continues the loop as you suggested:
https://lore.kernel.org/ceph-devel/20261225144706.3042936-1-jdoh.kernel@gmail.com/

Best regards,
Junwoong
