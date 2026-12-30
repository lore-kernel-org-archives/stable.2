Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646574;
	b=K3tk0s2JJKSLu01w+lwPko3IUwz5NlJoUiA0v3ngpoiIE7qckn30i9VzdCdwSukjLy83
	 79dIXbQsX0tQhI+WI+6mnXDVjKCP1LthbXMwAVpyyf30xU+Kn1Oo7TdYuUYhGz3eAYfDK
	 nIg4+DdMEEXS4H67AmtAeO4zFggReVPBb+tK7tGej2DAXP+sl5j+u6jsYPV7X1CiqjIO2
	 +19AQwUATwWaYLkFR5N5+zqLpf/yZO4g8PshgEUAsx3LTYAYFQ+gBvxmia02eAulKDy9x
	 Mk2C8RXH2TlNpEne8x0KtUfE4/+/wTpJb7tKVlfw9Rs0bYb85dKHlt7YqhFolqQxhQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1cddHBerSlShT85PSjabVt+USrkULVgn8QKn+2kRtrk=;
	b=G3XKv1HEs2OrJhL/4cy8uCufPOSM0PpwOy21ywk3Umf71bwmX6XHFYJ5o7UXPRnNxFHG
	 wON7oyy3gfoZQx/9Kchv24VJ2omqVNybcQBO7whQAMcGLet2mWR/2gFg+5/SlhvGSGHWP
	 j84QJz10WrLHHIySaW0YSO3XG1dyTWhOdAli1t2SmPKA4A7McpBK+1rHjTZ67OM1AoxUf
	 PWUe68KplKwGvuWHi6Z1sdeuaWWjZeWATqZ+9CUXtCGhsLAUprHHa4FJnv9pBs166YsKs
	 nq9kj9OTyAL3FsunCQ83QdIlNewAXo4Uc8A/2+1cax5QZDfStESZn5KaIU5ciRENmSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=epozrajo;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9DB1606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 16:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9DB1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=epozrajo
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so49491295e9.3
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 08:02:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798646572; x=1799251372; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1cddHBerSlShT85PSjabVt+USrkULVgn8QKn+2kRtrk=;
        b=epozrajobjehHFqI7tzV/HNeK72c/qsU/G8ooyzGzBzH3B9jD+3wZTe/+3EHhNBUjD
         QXlVn+lylwhAHuo2n5o+hfpxOe8kfW/VSeLCcCpCEb+gXkhDRSBl3o3zhjrpIFsSXu7N
         reDFYtROhJ9PzEf84BwQ4Fy0FmdrCe6uRkPgqkAWkQ43wOScOkJgXvOBJZZTy9VZ2EGV
         TjZdLcqToZlvQ5T2mP2iPDvCRGUz2QgZ7M5ofjd3LlAQYnoGTAWYszoHjAC9HW7fZqM0
         epBiLTzUk73AUdYQVDOsSiNEC+Jo4xOsjW8oI2WC9vzRgdW5s4EyLVIeTubSfeE0uKwr
         sEvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798646572; x=1799251372;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1cddHBerSlShT85PSjabVt+USrkULVgn8QKn+2kRtrk=;
        b=g8R3sDKWaOctj8JcDe3D3nGqogen+HRSCH9XZqB8zp2CJMhAh3Mqlj8DR5Mugp0AcE
         GDCw2cEhdUkZATDOXvtpbqJcaYfiaPCmEVUAQe/yP86qhWea//uxTFhuGKtcJmdA/VLv
         87hEU9wIlWaisagj28QtERb81cRhpVK0dq4VklgGDg6ViHWzG5wfMHFxlQVRDmodeb3G
         zWxLANVUy5uN3K1SUxFnKeVJ/vMHfeN34CfRCalJz59hw+LTB6xZNZ4tbQXyiAVBVZzb
         /80iOWlUxiRUQNJUpS5okn67MrnVP+wQWylmGYBYHZjJ1n1Zht4rf0voFk87OW+G+8w2
         3ldw==
X-Forwarded-Encrypted: i=1; AL+hErFx+Q/K27+R1vwswG6lJa/ZbdhzkCRisDb6LhaVsySxlEhr0WZuKaIVEKzg5+EAVvasUnxLzqQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWnHPkBZs6Wp5X+ave7mgcnt4Rtraphw6IWqDO3Vc+MQ2FOo6Y
	SgfqLQc4dS9BtR5ifASxyc0FXrboS5ivKfNJT5f5eO71OK32cWT7KgOAFxdRtVycwQ4=
X-Gm-Gg: AZFdTZc7sX0l3earY98raQik9GK9CdJXNdfE0ubWULWv2p+Zi0RiNByLr1OQ37jBBFK
	itKPcJDYXjfRizpWfnt7YjUD0t3T+1vU+qoH7nVXMuviaAOkWbBVXXs+9LXJc6SLWYTRnI5kU/p
	Jsms0gXRnPF6uvE3JaBi5H8PlwBEXu4i6NIyoXAjgSVIrF2qjkHstFjTW84/W7sI7KJNMFtkmpT
	rAIrIwRaFfIKtBRHUsbMBhDUTq1FL3CW4/uiRfo8olmy6Cxe7iqvR1KeHZx8+2KhNBW48rACgPE
	t/KoFc3EwdUHEmNzB4Tcj9JXCN6B7rgcFB9KEW37cf3XnIr+PpAQn4hw0s9h+ZCaSVBrkx5vkKH
	tMdPrXh+39U5Mkm0pZ7I5ic1YwkgeXzdEgAgndcqsn3Zl8DsZ/l+ETqrhyGEV99tbBDw92do5Go
	068l68VsZnFI/rBDXPG59XDJJDd7Ge4YXQI4vSUWYZoEPdEH/F7TLhvgD4s+AS3ObLEwCjLdMX7
	s3xoIQ22ZqsPjOHNAZkmQ1VBH+gM8SLDd/y7daRNOuQbKXFwYS0wIO+plneHJ2FgssNPSscviuS
	yKSgodSpMzgJ8AUZSQbo2e6TqcIe3CcFXWIroiEGMLj0aTJKG/uuwhfNhRyP3TrMtB/LVxpR0GA
	Fn6rzqaSgXos=
X-Received: by 2002:a05:600c:4e4b:b0:4bd:d4b0:93f2 with SMTP id 5b1f17b1804b1-4bdd4b0941bmr399316475e9.16.1798646572249;
        Wed, 30 Dec 2026 08:02:52 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm827783425e9.15.2026.12.30.08.02.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 08:02:50 -0800 (PST)
Message-ID: <40dc1f37-a04d-4a73-9405-31f80aec1c68@suse.com>
Date: Wed, 30 Dec 2026 17:02:50 +0100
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
Subject: Re: [PATCH] module: load codetags before parsing parameters
To: desmitry@gmail.com
Cc: Luis Chamberlain <mcgrof@kernel.org>, Daniel Gomez <da.gomez@kernel.org>,
 Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>,
 Suren Baghdasaryan <surenb@google.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Kent Overstreet <kent.overstreet@linux.dev>, Hao Ge <hao.ge@linux.dev>,
 linux-mm@kvack.org, linux-modules@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261227-module-codetag-params-v1-1-f1d036a153fc@gmail.com>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261227-module-codetag-params-v1-1-f1d036a153fc@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/27/26 6:59 AM, Dmitry Bakhmatov via B4 Relay wrote:
> From: Dmitry Bakhmatov <desmitry@gmail.com>
> 
> The callback of a module parameter may allocate memory. With memory
> allocation profiling enabled, the allocation is accounted to a tag of the
> module, but load_module() calls parse_args() before codetag_load_module()
> allocates the per-CPU counters of the tags. The kernel then writes through
> a NULL per-CPU pointer:
> 
>   BUG: unable to handle page fault for address: ffff88809db24008
>   RIP: 0010:__alloc_tagging_slab_alloc_hook+0xf7/0x130
>   Call Trace:
>    __kmalloc_noprof+0x17c/0x190
>    quirks_param_set+0xd7/0x340 [nvme]
>    parse_args+0x12c/0x260
>    load_module+0x168a/0x1890
> 
> This one is nvme.quirks= with nvme built as a module. When it happens in
> the initramfs, the machine doesn't find its root disk.
> 
> Load the codetags right before parse_args(). Unload them when one of the
> steps that follow fails; that wasn't needed as long as
> codetag_load_module() came last.
> 
> Fixes: 12ca42c23775 ("alloc_tag: allocate percpu counters for module tags dynamically")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-6
> Signed-off-by: Dmitry Bakhmatov <desmitry@gmail.com>

Looks ok to me from the module loader's perspective.

Reviewed-by: Petr Pavlu <petr.pavlu@suse.com>

-- 
Thanks,
Petr
