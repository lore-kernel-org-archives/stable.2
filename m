Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226174;
	b=3JHZmtfTf3vqkBELhSE70i/z17p5XtA5n4ejr3XyvjS77YAfPgbqCkra6L4VbTiYvKnI
	 s5r+P2SgHwxLqTsVBuEJfSVvmgBhvWzdXlhdww1Mj/cFTGMhGyWNTIFy1Q39J7XSXp17c
	 SAn0ESynd98ONrrwQ6NveD1L0eyQn2xQ98oZVcRcdWsUTQW8iKyIXhn6sjX9h+lTOhG9U
	 uchfW3rrC7PY5WUMscX1B0jwa5UpHiOqAlziOf/W85V56R5vRxY/KY8ho6hNEx+Ih/3MS
	 MnosMCPtMz+6TLhGEEzeRi+TtV2il2QZsm45AbaOTbuEnzWCDGNwltJe7RBzO+5vT8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=eg1H3GkEBtflM363nV04vmcE9ccrM2CzFXrJtVbreco=;
	b=SogntrtG+iXV9REzGWlAi8C5S0uzM7zOEIfWrzG2VyZPSkiYLZDGS77SUBzAIREn7H6P
	 8WScjC7cVKfnfWc4cSTxiI09rByumSEXJ0p/kQheCGK1VCQHQo6KhJB1gTgkbuk6CCESo
	 0ZRJfLwjLnZEr2Mw3pQtktu4vW9S8OUPZzgK1U+agyb4FHVC22WUkhPtc5kMPBYxmFBtP
	 n62yM4gn4jN1wq2em5HCPtlssL5XqBa9j1JcAPcQzsSjnXlPoWGIGOI1MsO14eIN0x9PZ
	 57FljvVQSR/Be2DjeJcI0P1Sx1PQN8S5DNxxrWqN/Yx3BWlSJgygvxfiOizm4ZR7w1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CF9E0VQt;
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31E15606A332
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 15:42:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31E15606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CF9E0VQt
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3adfe7a31dfso9326091fa.3
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 07:42:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796226172; x=1796830972; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eg1H3GkEBtflM363nV04vmcE9ccrM2CzFXrJtVbreco=;
        b=CF9E0VQtuvblmWhdqk/mYCKeXffZtI+byzWsO8S16bkN++/ZLqQGUCktwDl4OiCGSB
         iopov+axkWtd9bPvLqwWE+cyURqe+pRE53Ff53RCfOmvepnA/FbIOm4OPJ1CGOoh1GGh
         ifPME5HiWFfgt6O9Y0gTa+/jRM2t4JZOh7jhq8H12FMqY/HrLvLZGbWKHGx3kViFz9ld
         Yavd1WBAJXCLDmpCmEYHVjXpKTi7WxbY8IUq6/Kit4kLGFEoNTMEFJ+Jam8Onqnlx9eP
         Dwv3Tt+HqKFomQHLBYIepsSAO6AOqaVhvMCcMu8uJN2CDAu2OnU86cy16T38d6V5t3nO
         Vv9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226172; x=1796830972;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eg1H3GkEBtflM363nV04vmcE9ccrM2CzFXrJtVbreco=;
        b=CfGp77QedbFhbWy9GpyqLHwVDiPyQBEsRfix3jGnsEoDs1AUxrzauTdlTjC3G6FHdf
         3uaHQ89X6CESEloHezXQMnx5QvWtucJzc9JhOjg83KFNGB4o1l6lMUtlwrYimQShxIMa
         X9rUkTNK1JZ9ozcbjAaQtQ718cjAY+Hb5grzWIWFdWFuvsHeduGITM/ue7vV4GDl6/oG
         TPNesiS4uK5Eqh+ikL6FhAgeFRWznr3QdxlyCmLtYbUC4o43d1e9L764cVSs63Lbepmj
         ck5oDT2un6oO857QkNvzSuT73CkkEwh94kQI1erbHL5EsLOQHuWyUkGJZtiXT4YVpTQ+
         RoBQ==
X-Forwarded-Encrypted: i=1; AL+hErHMGAPyzyoTwlqzHvNmPOnKldgxxFNLnIND0ccw+MhiKRhqbAOZBIGSrdCdCej2kE5MaEBjG4U=@vger.kernel.org
X-Gm-Message-State: APuU4Z8WosUY1rs0rF4aZVlIEgTFxrUm3jWxwbYOdtyGT27rSWH71LdO
	DjcF6fFw5PzXZQF67g9SZOc9XZo+/oM+0Nvj4QABGF382Gkg9gildcoVGnI84zzzpnA=
X-Gm-Gg: AZFdTZeh2Cde3c16sFrIoPqmUtHS3OinSpJbinxID7y8ULfSHrUrvtBm0R4DYHsQ51K
	8zG5hn/TfxGSydzu6fUsrIT5XaFEkwF7lTiv99MVGOP6Lmv5msdEMaPO2OBHgkbCQloVZBFHjka
	0WhbjWE4WJimFq+1DRQ3EvjCviw0E791pp2SNx8F4asi2OSRD2LXvFB4t44X+U0aStlcs3Rbo5q
	y/VDHNCAKOJ12/EXyL3MB2UD+4rjD9d1LanFIpfrIWuxcPrzNk9sE1bmJvrzlYYEjBro5KYld86
	BetY9RrPn9irurXmSc6dIaNeONSpuTFAhunep5tve+CEe5v7bqWT+x2q1lKyFfJ/ImSAye5W8Xm
	VKU9wPycmp8zGDvyJBHDvFJVNaNkFM95r+WsMARo4nnxlIsOSWK3UIG3jEr3BdMbD4pLpkH2Jqb
	G3x4Y+Oydy6zRoamLG3uItqXqM4jJXClHCJ0WAU2YLwXxcvhuLGVlkHn7l6fnIXt+Mb5D/RLwls
	BVgr7QlA0GKuqYKOZVdBgTR6HNzjLPEdAtn03Gvd/sxe0xZaO2gw2clAaOmlAPNeCagCOxdbLM+
	eMUFUIwJECkK6LDVtCzEgut0F/kQLiTTPQHV5S/nUu8BR+LVsfbV+4qA06ObbKsRT6gcSKBA3gi
	C2PF3XA==
X-Received: by 2002:a05:6512:304a:b0:5c1:57b9:90d3 with SMTP id 2adb3069b0e04-5c1bc6d29ffmr14201863e87.1.1796226172357;
        Wed, 02 Dec 2026 07:42:52 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcff98c6sm10143364e87.25.2026.12.02.07.42.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 07:42:52 -0800 (PST)
Message-ID: <df172aa2-a414-4648-8ffd-bb3dbc63bf5c@linaro.org>
Date: Wed, 2 Dec 2026 17:42:12 +0200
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
Subject: Re: [PATCH v4] scsi: core: Clear cmd->flags for terminal queuing
 error
To: John Garry <john.garry@linux.dev>, Bart Van Assche <bvanassche@acm.org>,
 James.Bottomley@HansenPartnership.com, mkp@kernel.org
Cc: linux-scsi@vger.kernel.org, stable@vger.kernel.org
References: <20261130075402.113855-1-john.garry@linux.dev>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261130075402.113855-1-john.garry@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/30/26 09:54, John Garry wrote:
> If a request can't be queued in scsi_queue_rq(), then we error out with
> a blk_status_t code. Such a scenario may be the scsi_device has its
> transport offline.
> 
> For BLK_STS_RESOURCE or BLK_STS_DEV_RESOURCE, the request may be requeued
> in the block layer. For other errors, the block layer ends the request and
> so we won't see it again (until recycled).
> 
> Normally when a request completes scmd->flags is cleared in
> scsi_end_request().
> 
> However for the error scenario mentioned above, scsi_end_request() is
> not called and so scmd->flags is not cleared. As such, when the request
> is recycled we see the old value in scmd->flags.
> 
> Fix this issue by clearing scmd->flags in the error scenario mentioned by
> calling scsi_cleanup_rq().
> 

It's even a better fix than my change sent earlier today:

* https://lore.kernel.org/linux-scsi/20261202140713.1614683-2-vladimir.zapolskiy@linaro.org

> Fixes: 54bebe46871d ("scsi: core: Clear flags for scsi_cmnd that did not complete")
> Cc: stable@vger.kernel.org # v6.1+

The only discrepancy I see is the mismatch between v6.1+ and commit
54bebe46871d, which landed into v6.2.

I've also noticed that there was a relevant discussion about it at
v2/v3 times, anyway it might be better to specify commit 4abafdc4360d
("block: remove the initialize_rq_fn blk_mq_ops method") from v5.16.

> Signed-off-by: John Garry <john.garry@linux.dev>

Tested-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir
