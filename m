Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721186;
	b=tivCniKishQaH2dKiHMI1m80h6eRbncQisZlfznPtzeMbJfrSFkgV7b5LQxwZE9J+mZU
	 DKKxzZ/7rc8zTg9y1EHNef0ZJbRn6AQH87OUPB5lYXtses9S4Mf9I3B9XwCNBPnWmooX4
	 gtUdqSg//Zbo5aY8dEQJV4D2leU8rkfw3dyjOI+pNKXvTos0/RW8VnIDFVbyb06ElQSBE
	 TOPIz7e3AhfS/vZH5g7gvZKNZq0pfp0Mfru46GZJdFIF8N6V5CwrJZyBXl/utGrCDTPLK
	 cE0FoEvSWXZRJb/4iaxmV4B6TZODyzCVKxv2uE0W363arTftHSfcycqSWfqWce2DTaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7k3uhEVS8Ac2X1ZB8vh8ok7OvTskOI7CwqejVEjQXCs=;
	b=IbbN6Z03BXuU7GcKsRVVzo53okLR6UkIX0hT+8d+QK5bIpokN/NykbBWRPaibkr1/A5d
	 zfHcacrPHMoVY3SrjkTGeo3iZPMLCXGHaHCEmMM1ASyB52Px6tmmMgAKiCYk/a4voZwhy
	 railoQV02eUBVhngT0fE7MpY++/PBUBHk1MwWLw5NhnWtxJLFfOwEB0f2G8268emG5Wrz
	 VcXuTLiaU++KL5TYvdghWsXIITkjMwoNWJ1MASbH340gHgQHbgLyw7dcPTKysHXtcJzxM
	 /njU2lRu/d7XMJUnxF8S+gC3wocALHRqigvNijiOdTD/qI31xIadKyIHuG8V5D/sKiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YLDC/zPj";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B09BA606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 09:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B09BA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YLDC/zPj
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so33594445e9.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 01:13:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796721184; x=1797325984; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7k3uhEVS8Ac2X1ZB8vh8ok7OvTskOI7CwqejVEjQXCs=;
        b=YLDC/zPjGD4bOPrD0adT5fNt69tBXIqID2Vv39t0s+C/FAU8Lz/6v36PTFQBWcnrxf
         d54Zxv2sxicj0lFbp9eNM7k2iqDezS08aiFHAJurgibDbcHsB8wTA18Pa4ObccZxz4kE
         dSSf4EfDpdOjzOxNuFmQrQHGCye5qaWVTUkGDnUBZpC11yOEWuog/ESDO/hPgjGUT7op
         yU5URBNOta9CjJbRLTCeoICIG9m482vwlkyRUolcibOg2ZjCoZ3cpEeF0n+ymRfaKW7g
         567Bkr1ZHn86fYtmSOrV/njeQ1qPGsvxk2XXKZnIPLGazPPNMN1HVA8kTDkD0SqVhL4q
         4QQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721184; x=1797325984;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7k3uhEVS8Ac2X1ZB8vh8ok7OvTskOI7CwqejVEjQXCs=;
        b=haWZNo3NSDhBE6zzGkhfcToUdlmAS3j2J+eGl4XEMIukJg2kp0mODLfO2nkqI38E9U
         mezWE3Ywt+zdlGqxzCnX7eG6f/DAdxZOqZWqIeDscM38FJCzpEv7Qanu5mDavGGJ9ND4
         Wqn+t6CWsocsL9BH4b2MTtoiANlMrrFqT5bG0BIMlBo+YyGyhKIGTgjJGV0wYbCLNiM8
         HDsBzbYrF/W+JYNoUap2b9TY6bqqxbWEiBdyKs5fzbrwxNNUbUD+/SfiXBjnw6sJLaM5
         0hgMedXdNs2TBaKtBiv55tTAmwg3BGTAaKxynG+LvMz66JwAMlEvOfaAIOFBu0VAgMuV
         dTPg==
X-Forwarded-Encrypted: i=1; AL+hErGyvPtJrssMwrXW6aSSKl1VVb1JB7SIGnVMJz+ndZuCEfbh5QK0tN9T2Zi6NZDR9OWAGqL/dT4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8dPFKunLOqtGM8Bmu8rD0OJLVGm3Nk5CIp8L/qBjNmvZLCeWps
	ZgK4lCDtIV4l5sXIqOLA/esggwrDLWvDA/tfIHh2/r77BjSLAztittbN
X-Gm-Gg: AZFdTZddQdn2K/eE4G2UEeQl4DxZwRue/SVQ2SEiBzh9EDo5AfKH94b/lwhEt4r7MSl
	lPrvoSNCWQO0JPH8E6ZQb9+L2adOpimpJ2DnUF9GpbL/bl5wd8tMNi+4XQ4lH5s0UdR6F/Mflsr
	LkC9PRr36ly7DXGcRWfuEtkerrj29oYMN//DSR6k7doZlqIAkMvzCvd+76ORAv/jfBSgxuP7VLn
	fmoB5gaP9EwGp1/8VcMOQyVxPwm6998hI1Y9h1BkFd6AnUvQw8dXmsqi/yPA/nAYNo5Rtwyvour
	YMhtoA+pJzCOxqwnGNYy9OxTrJ97MvbU15IyUS+A3ADL7rxk8k7lje1QhCzLOXWjyGQRyDw2UGA
	4fIjxElSXry2JekgXt//aA17BmPsLRg554wmSbXZVfavMRM0P+IZ9icTRPg3/a55yT2NMLUhChr
	mQaMJU4VeCrBPdVmk83A4zYvlgIxMSqGOYYKEVt48YWBgS9sv9CXy7/uODUW6rVaMsNBReDOsqm
	5t2gBeyMI7kNBqsjQ0Gr2WBXl1dWmxcka5os9O25cNCZf/rnN27mVvQvT6RBDjPhwRIs8phhYX4
	4OKm/N5MyqCdg4R1mA49Yf7uHvVXWStmuaFmwxiV/ygOJ+wYyW7bb3g=
X-Received: by 2002:a05:600c:4ed3:b0:4bb:a60a:fc8 with SMTP id 5b1f17b1804b1-4bbeb90c4e5mr278656115e9.35.1796721183993;
        Tue, 08 Dec 2026 01:13:03 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bf478bsm55128645e9.11.2026.12.08.01.13.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 01:13:03 -0800 (PST)
Message-ID: <da957109-b3d9-4031-9d6d-480d5b810586@gmail.com>
Date: Tue, 8 Dec 2026 10:13:02 +0100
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
Subject: Re: [PATCH] hugetlbfs: don't update i_size and ctime when fallocate()
 is interrupted
To: Hongfu Li <hongfu.li@linux.dev>, Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>, David Hildenbrand <david@kernel.org>,
 Mike Kravetz <mike.kravetz@oracle.com>,
 Hillf Danton <hillf.zj@alibaba-inc.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: linux-mm@kvack.org, Hongfu Li <lihongfu@kylinos.cn>,
 stable@vger.kernel.org
References: <20261208-for-fallocate-v1-1-171b44e94598@kylinos.cn>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261208-for-fallocate-v1-1-171b44e94598@kylinos.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 5:43 AM, Hongfu Li wrote:
> From: Hongfu Li <lihongfu@kylinos.cn>
> 
> hugetlbfs_fallocate() returns -EINTR when a signal arrives, but it only
> breaks out of the allocation loop: the post-loop metadata update still
> runs, so i_size is grown to offset + len and ctime is bumped even though
> that part of the range was never allocated. Faulting in the unbacked
> range afterwards can fail with SIGBUS under memory pressure while the
> file claims to be allocated.
> 
> Take the error path instead, leaving the metadata update to the case
> where the loop ran to completion.
> 
> Fixes: 70c3547e36f5 ("hugetlbfs: add hugetlbfs_fallocate()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
