Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637694;
	b=JzIYyjdOuD9KWirkyRGvXjiB2TpA2RaCk8u9bwF4awHytPua2tQBorhYR6rPfOitRgun
	 uG9wAhW91YiBrt/Pap/2y/kCBv41chIKKKDtNjesYUt+HljL73iyXSjDbkFMUXT0vvXBr
	 rtsjm8TgXYsTuUEUw6siH9Ey/WmamwgSf+yjJrrs94mqcw3X4ebg3nTf4M8dWNk2xVsbg
	 /0dpeLYCrmrMQJRNTPuT6bnm90oahWSfJr8In0spxgYZ7o1uejIBiRJATb1h/cx6qhOw5
	 91NSCx6+2bG/8UmVHlGPTkw5pZeFv+BU5yNTnPMacMek/4hh9B+U05+ia9q+M5Psf9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+l93GdtstlRMJftMckCvzbUYNsGKaBB1J8crj+sJ7WI=;
	b=fRNj1QXKSeyJB3LeYrW0gPmGwBTFL06om8TGp2/DGjFy5i6WdV2NqYoEV4mMT2j+Ip0i
	 /t7yjID6AjRrwBd8wUdwYPFZ6/ODifn6SE+IkubQHFP9eZujkAhJxQrXxoTxVjCVnY3VG
	 ORZiGQsT6pbfr/s/owLdh0gUjoZ+IszvppvOBCCl6uKP3tThWnrs9sVExqVF1uYx6qbbj
	 OCDf7txaUL3yFk7oKLOTvNUcvrUyJGqtl7ouUWy/+eZsZLIVNiFgEsEDBKv9B2v1MrfWU
	 jX0J4uJ3QolVEBTSekNhfVG20IsRiT7n4LcUGdQU/qInLc2vU0t2il74wdU2sJ2la4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ckTPtL12;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC5EC606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 13:34:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC5EC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ckTPtL12
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bf379eea15so18384225e9.2
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 05:34:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798637692; x=1799242492; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+l93GdtstlRMJftMckCvzbUYNsGKaBB1J8crj+sJ7WI=;
        b=ckTPtL12w3BhMA3J3iAAzNwI2SrGHPMHu8uI0RTNHMUpY3M/zjTAP34T1XhqCIvWib
         czK3f4K/eW5xUn6DBRpOMjQZBqcSemmgohuN9TceX/a66pYU1BLeWME5X9tewWo9kekd
         G8TxQOO97F2Ff8sVR0MX86cYVWQ7dMcbK4QTR4pZpcoBEJuT1Xm0q14W/dCvAqCt3ChW
         ta/SpOD2bKCEYEahAISBalikNjFXB/vBfK1KFVWIwC3bebhJrn6KsU5gWXZB/57UkC5N
         eVJtgsL/chcpydm69W68SfXW8tYsLi3VwM+2IaxERHpSsF0v8Dpkq8wsogakTIJz5DzT
         4NSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798637692; x=1799242492;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+l93GdtstlRMJftMckCvzbUYNsGKaBB1J8crj+sJ7WI=;
        b=RUAWVZ9NZ+IscvKiQZCq4MELx1rAWmYcmtGCSRffmXMUpbUtgDx2D6xCgQXaIMw92x
         Vy8dGyyAVCR1UcKDW6WE4AFBBRMO8v5FwCdXMEkVVUZbi0Gsl+4amnCM8jK07Bgfjree
         btiY48JHoeTNNAOdvUTrn5uej9U6AZ+9QLidHjYPDld0Hkjpl7VhjLPho0agqcidCAfZ
         tMCaJQlvALms1PYaGXmQhrTX8fH4l5r96/8xuMxqN5Y1eO8jxAx+kZtgOGCITyd5JTUo
         2Syw44358YPtsWJ6IwhRt3+jYCPo5UVWz7t9DksW6om5Z9aguch0i64ngu+Vosg5/p3R
         XgJg==
X-Forwarded-Encrypted: i=1; AL+hErFhpUtlB/wVEFHdJ1qAnq2RSKcb/8giQePma/uc7OxxolYE2fBaqZllKCpcI3vkROdTQPkJ5ZI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF375zhqA/22t7EClhPVw4nXw5OC7qL7RiIQorOArBxYjwcQYer
	ZZzBIK3Hh64DnY17QBXH7/gaHZh2Xl2rZiqumm3XOmPYHt98ajwdldcTfLStR1yLT14=
X-Gm-Gg: AZFdTZd5qyJyQRKw37IHepqBXyvE7sn3ElHJ3LbTk+ptAC2j6AMjzN+PJyxUEmpXft9
	ZGzkEgiQ0iAZ7J/Qa9PeqgF7p0/TXva8X6U6IOaP8Ajo5uRjz+hNIxUrQ5WoHOQ4cv17tkU+a2x
	3P6ZNM6FAF8ZcUqm0UjToxbAUEpNlrRXtrNOMSqfq1oaadiBV+w720vtw837c4DkOfd8x46JEzR
	Oit2udyuggvXOLm7MgSd8Qf0VAnKrqYXYRiPKgyLfAFkkk1xnATtUAPoRnZGxoEt72MdDryEqlK
	ccTFlJ6dEJ0TjGCmzJR/jxgOXRODg0SqmQufL6nlmZlwW0gMapbj+7vzdOqtHvPj+r562KvIMe/
	Zf3pLfkM/Q38+2DNJQsfzluHGBTO7u7CVjislFOJn1/MID+qQDmR8ZZnuhkHSfG/uu3Mp/xLA2W
	7/ARBbCD+SJtbD5TcknZCZvRvZjAu8Xjf1la77B0iwaH/H1PNECuuxI2YBZ/fmvIpmJ3spHBQbm
	MEbyOQvJhN2O8Ms7WickkrL1gMx0l0D0TF0qjzBzY8kNeOhODHqXIj4PWTkmQlPlVXBQbCE6AWc
	8R98vJfJEzsDNGLUuLEp/pqKVqTw/lXVtWZ0pxVnDQyZyDXsVcwErlSA0tG0gJvzNpdBlcHVOE+
	WESAKhMfS6Dg=
X-Received: by 2002:a05:600c:8287:b0:4bd:813f:5587 with SMTP id 5b1f17b1804b1-4bdcf8b5828mr428746905e9.21.1798637692083;
        Wed, 30 Dec 2026 05:34:52 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef510accc5sm72054684f8f.59.2026.12.30.05.34.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 05:34:51 -0800 (PST)
Message-ID: <c81baf77-186a-4e62-bde6-a5d8bcedf684@suse.com>
Date: Wed, 30 Dec 2026 14:34:51 +0100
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
Subject: Re: [PATCH] module: do not BUG on an address lookup that races with
 the end of init
To: Sasha Levin <sashal@kernel.org>
Cc: Luis Chamberlain <mcgrof@kernel.org>, Daniel Gomez <da.gomez@kernel.org>,
 Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>,
 Peter Zijlstra <peterz@infradead.org>, Rusty Russell
 <rusty@rustcorp.com.au>, linux-modules@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261227010903.3143006-1-sashal@kernel.org>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261227010903.3143006-1-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/27/26 2:09 AM, Sasha Levin wrote:
> diff --git a/kernel/module/main.c b/kernel/module/main.c
> index 296a3c57adf60..b19a67f33a844 100644
> --- a/kernel/module/main.c
> +++ b/kernel/module/main.c
> @@ -3963,8 +3963,14 @@ struct module *__module_address(unsigned long addr)
>  lookup:
>  	mod = mod_find(addr, &mod_tree);
>  	if (mod) {
> -		BUG_ON(!within_module(addr, mod));
> -		if (mod->state == MODULE_STATE_UNFORMED)
> +		/*
> +		 * do_init_module() takes the init ranges of a module out of
> +		 * the tree and clears them right away. It does not wait for
> +		 * a lookup that already found the module by one of them, and
> +		 * for that one the address is in no module anymore.
> +		 */
> +		if (!within_module(addr, mod) ||
> +		    mod->state == MODULE_STATE_UNFORMED)
>  			mod = NULL;
>  	}
>  	return mod;

If the previous 'BUG_ON(!within_module())' can legitimately trigger,
what is the reason for keeping the condition as an if-check? What if
a concurrent do_init_module() clears mod->mem[MOD_INIT_*] right after
this check?

If I understand correctly, a __module_address() caller can currently
obtain a mod pointer for which the result of within_module(addr, mod)
may change while the caller is still in the RCU read-side critical
section. This might be acceptable, in which case the
'if (!within_module())' check in __module_address() doesn't add much, or
it isn't, in which case the synchronization to free the init data should
be revisited.

-- 
Thanks,
Petr
