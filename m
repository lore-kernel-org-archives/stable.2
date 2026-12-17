Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507273;
	b=SrwqWQ1Dv47rmtCdflVzeLn2xovQQBPIi4A4MNAmy52J0c3yjmzMfwZARs2boEP5g3sG
	 DaWBw6EB51k0UN2qTclZtaalG0FdOzxS1i/XfIVQg+tc8Dl2pAmfnvv6KT7te94LdbxWb
	 WMdTog733uGZQyLmHB9rDd8MkTyJ60rfpYjgpi1Q/bCWl+B/3SZc0yr8sBk5pPs6Jj99o
	 wM6Px4ixubh97lvW1u9aVxEVZnPdbs7xgfsrRjCQz4BQRxGcYnC+30/j9DtANlH85nBLv
	 Q/RQD20F0+a4TCnCFehbb2SEZEePKUC+yQJicf7Y9UF0JRAS3qIIftnWjSS4UkxzmuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507273;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=JhmqNh8yRKzH/gzqAQ6wR1OH3gwPVnjlU0i+R5Fhuyw=;
	b=twJ6K6JFy+zJhTCPl3yhxQ8uBTPwM737Nze6XEGtYeb+HVLT6yyyf3ZYRNLVDlKkg3+9
	 6G6ns2dvbL+GmKR9+fz9/qODw7mhf6PQhOjIzvPUqnn52edfxFwbjwcygKSVI70qtIDij
	 PHFacPkcEG4Cbsu0o7f2c4DficbWB5vp1KxE7P0dajiVH4pxTTI8irJ21Z7fEdhp8b5OI
	 YpKHtxONTIAv7uIlBvHxTmME9+3+RHfxZj/LA+or5YD7BV6QyP4RpXL8IWENTiWrwJ6Ef
	 RJe4y+2too+MLpOn+yidulLFrksfVIWjE9Qb6exuiUhS4icyfDEv+n/ccOlo9tyD3zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iV58701o;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=U7b7wmuO;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91BD0606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91BD0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iV58701o;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=U7b7wmuO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797507271;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JhmqNh8yRKzH/gzqAQ6wR1OH3gwPVnjlU0i+R5Fhuyw=;
	b=iV58701oXGp93Lhg6G83lwIx0hLG3RpdNqSeqQ02Gcdj9tdYY/u5UTj/B2pPFXJY1vxRHv
	1PkUVosgqlPZuq1LD9P4h4gshYKgQljn+fXa0NsZPQD6iJbbuKeHKVBT9k6juEBlSiGohV
	8EcwPT4jT+BXqK1bBHHF24tze+xvM0s=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-622-37Z_UPMyPpiVEtz6B2OXEg-1; Thu, 17 Dec 2026 11:34:29 +0000
X-MC-Unique: 37Z_UPMyPpiVEtz6B2OXEg-1
X-Mimecast-MFC-AGG-ID: 37Z_UPMyPpiVEtz6B2OXEg_1797507268
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bc23a9d3ddso6869805e9.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 03:34:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797507268; x=1798112068; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JhmqNh8yRKzH/gzqAQ6wR1OH3gwPVnjlU0i+R5Fhuyw=;
        b=U7b7wmuOwQXXzubghqYchiEL7+Bm5+S3YBqmYA4o1W+znr+e+MGvMIBrJH8o+syuh+
         1L6yZWbowwNFa/7IR/EFOzOCuGikaOrSQFYNiohZe9kFQeugIAeX/PRzpJZ7SZK4ft1F
         t0I4NgXKOSR385DqdK2ArGvMsVZ9PDnrL/biOass0dtXCzICFSRDpf3AzIddsDQuT0Ij
         shmLo6ng0TXylNeksVy43rKztcA9hUeNH6+UjxMM1CEyth73xfyvtlgwTkqvGOpoK26g
         06C7Y+tYQZ2ffxJ1L0cEM8d+08mzI4xUQUEzKZuNtF1bdzpvAA+h5CuK8SMeTwCsg02B
         mGXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507268; x=1798112068;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JhmqNh8yRKzH/gzqAQ6wR1OH3gwPVnjlU0i+R5Fhuyw=;
        b=q8iRczj3YyeZ/bzNIt4qJhcW+Qt4Xw8aWZO/FzavCA4moMMbA8pFdoLzZtQxxfiI80
         AowWyrsWq5hdgrZWa43b2D62wD7ugzVfrFsWzXzlx81EOgs2s6rYcusZtE2IjCscmzfx
         L1a33Bw2lK1rQBTaB+hRZXH+aQ7RF6rBLulyH7BPKEzMzN1ccXqMDWmlQM8l6b4p1wki
         2ldYfgtUXpwP6Z5WS0HMx6Scmh7ZeohPIpwHo6od1sWivuY1QMe/u1VeyiusW/qd+DHJ
         oMWFiVmwGthbB6VMndzqAiFMfMvIUb5Hn0zZas0Ru8IKw1jgEPVLqZS/H99FV4o819MD
         0BHg==
X-Forwarded-Encrypted: i=1; AL+hErHoVa4YhaklkRnFencAx32ydSQMa994CFNZrTDikqfIRl3ohxcm2UMAmlSUmV+PXd9aI9mRgLQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmAigUF1MYDEC9xPyl4ToUdsmfqAQZOO21XTiiNTPLEab5PXt3
	bbzgiqPmXAQmHJNEY1/Vy40e2M03dOeJ27A9e10PKvc/Vh9xKQT4oAn6cUS6LRJM1Qit/naZmHq
	At+qhpDQtAkkaj6y9RtUYF2ZBF4h8GtV6q8CbrPQrMIV9ENP+jv7ka0TK41m9wPaBCQ==
X-Gm-Gg: AZFdTZcIkJ3+g0Hg9pQQMx77ryuW8eGSE1F1xTBVbzlKBSbM/fuMu9mVPCVJNtVeQV/
	kaR/rsqN4yXEfN92wRFe6hMk2CTt4ahCzTSPhUk2ca9Cnz8CsZpPtDX/jygAIoyBIFhRK3rvhHd
	IXzjPK7VJTqHge0Yq0QN35tuJWrJU7JFduZB4U80XyDAWnlNmMGQBph2DbJKb2E416281VOw287
	no1j6N00ErUvSK0XnZmNRAj3UWK8I3zUHfvW28R2EUmavIQje9pFadzq7afdvEY9ulb1/PMwmy1
	gMN0LelHHigFSJy9bb0aESGrpeRoZsoEkY6oJghbjuPK+ZOXNBSxkVlVUDlWQlbj3ZoCVtsAfEd
	WNJpneaJKPIQLUoWpZnXO+LgVP04N6KGtSPISeZza0OoSxQUocxueTOD16sjkv5KUlpJ6ton9vR
	7kAahPfSKHq/Kwt5qsRyE7BhVIxKIigniPbR928LoMkLpFdwIz5jLI8t8=
X-Received: by 2002:a05:600c:4686:b0:4bd:9511:486f with SMTP id 5b1f17b1804b1-4bd9e0b406bmr30306325e9.9.1797507268460;
        Thu, 17 Dec 2026 03:34:28 -0800 (PST)
X-Received: by 2002:a05:600c:4686:b0:4bd:9511:486f with SMTP id 5b1f17b1804b1-4bd9e0b406bmr30305955e9.9.1797507268092;
        Thu, 17 Dec 2026 03:34:28 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm98604425e9.4.2026.12.17.03.34.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:34:27 -0800 (PST)
Message-ID: <39644d23-a985-4fbe-8746-51b4380374e5@redhat.com>
Date: Thu, 17 Dec 2026 12:34:24 +0100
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
Subject: Re: [PATCH net] net: re-notify tx_queue_len when a qdisc resize is
 rolled back
To: netdev-bot+sashiko@kernel.org, jhs@mojatatu.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, willemb@google.com, horms@kernel.org, tariqt@nvidia.com,
 eranbe@nvidia.com, jiri@resnulli.us, adrianox@gmail.com,
 stable@vger.kernel.org
References: <CORE-ATNO.v2.r0.20261209023921-1@mojatatu.com>
 <179714931335.3136.17764672995718412632@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179714931335.3136.17764672995718412632@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/13/26 09:08, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The rollback notification in `netif_change_tx_queue_len()`
>    (net/core/dev.c:10237) ignores its return value.
> - [Low] The re-notification is added on the shared `err_rollback` label
>    in `netif_change_tx_queue_len()` (net/core/dev.c), so it fires on both…

I think both the above should be addressed; the `low` one using separate
rollback labels, and the `mid` one adding the mentioned warn.

/P
