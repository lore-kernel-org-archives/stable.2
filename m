Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798297232;
	b=4ZUtnZgeYTiVF0wdD4XBeFqiw3evdWKjS0kn/Tune9YZnRrgYFSHq8jHoyNinvh7/q6N
	 jtz56xSllpMxZCx+MRr3dTqoN5Y0/uBU6eQmPrW+DuTdf830UJB4Nf57fjIU0IMSy978Z
	 MkxR1x4SYDGf7QXzHE0mcl0xxYz+lix1/USXKazWv5PpAk38HclahgNmUHwIeMVGrPGsi
	 EIHrlfosjXvqsrpEcrHxQeUXBDFawuPU63WnGAVrARo2JZcBBtJyWEWxMvPwi0ls/94oN
	 T5NTq9ezrMDr/4qor5fGGdQX/Rv6JoSiJ4lALjzNfoL7rrnGjUEfyx4OL8KSzsbIEIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798297232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Q/Yp/mEMmwFnPpabL0PknkhytIQJV0lbPKK6eHyxzp0=;
	b=vSEV1LxYBQhtxSjWpgHO4uP1qFP8OaJOlvi4evkbJZOzkNDkPhe4F/lURcCmXuWfDFjy
	 yvRi6Byg312nxlyi1cQtCHre/OF2L42a6kw3/oftccFaaiHtBp7auO07gqMH1bMjoA2Ge
	 APTa3zSWW9BJ2ZGQr3m75SwSLDatdyJMI61QDSUO3tgHUcWOhtP+JkSOvPWQ5rtU9wO+H
	 Acjf/FjmqPHQSEeZxx2X1BNfd1c3tXGsx5Df5Y8KvX3uR8gaE2XBHHgQzOuphPSUFOQP4
	 XtdDKp2ZPSI4WnvRuTL+N9gcN5buEKqZRwHsFUHMTWQeTZAitNXpzyELUiUUzNraRFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="L/WISqU2";
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE090606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 15:00:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE090606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=L/WISqU2
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38af265f23cso8754605eec.1
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 07:00:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798297230; x=1798902030; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q/Yp/mEMmwFnPpabL0PknkhytIQJV0lbPKK6eHyxzp0=;
        b=L/WISqU2EAMd23Ncgjt3txe5dywXnGd5uXThcFCNtiI3YwYgxnwZtJaECA0A3/HIja
         sWVGwlRrtEVsnKGpe201WIW1dQl0xKQ4NoLI4q4tnABiTgB0EIqRwMXBWrUto17Yw2dF
         gehcCRMK0JSQpDfZ45O8Rz63hWElTKw9UULo5QQ7V/tyo6+wm/w5a5BI8G8wRKly4kz3
         fLJWlHxG9gFTTVpUBy00ONrsB5P8/YnJCxSFH3IIbK2IjWSDH01+/9A5ZnMNjHYrXkTM
         ZSJvoTU8oNvEopvSUJwLX4zE1+lIioOInREq9bIxfwv3oFw/+V0aISlaqk+jv2reb3db
         GUwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798297230; x=1798902030;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q/Yp/mEMmwFnPpabL0PknkhytIQJV0lbPKK6eHyxzp0=;
        b=Do6kwUYhtyMn0DUX4gWedvdCxYZxnhXPPSlPNOqEUoq48giogk92EKV+YY/IrueyMH
         im7dXA50ja+1p3Uw2bW1b65t3pNWRAj1VTppixVXZ0opGkSdLnQui0WKTlRodWmO15J0
         ACnPx1czi8akRWdKs08wstnfcKmqreqgwceVFD56prTDVrBGJNBRVR4fNAB0QlRqqY+B
         y3AEcx6vdCJwNvocaukNTFQ3sRO5yVWJf0jNO+U6QPNpq/or4LIjmsBeBL1cysDERRSD
         fknDKN1DQp+grWLPBzzDwk4lKLELE4x3Lcf6iyJvDu2hPzEy1/o/g9qsYSKc6uRu6luG
         VS/A==
X-Forwarded-Encrypted: i=1; AL+hErE7mYmM0kvL0QcMMqFkMx/kE/s/5jht8MFu9G1dbjP48gtEJfOaz0O/X8NDzXDRatlr5A/ybjE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4Dm9kEEOYUQIZy+zKt+7VkAPpjkz6nQAtYL6lrcaEmwRTNvEn
	xS1+eNzo7DM9xwVPjNOTb3OGFZuLPmyI1Uu+J+gzGQoSKda1VPoJZ6xo6FhRel/6QiedhpMR54h
	Zg0MPJAM=
X-Gm-Gg: AZFdTZegBEk7WfxNSyh8VFLob2PHJwD333MDIk9AhLNc36FI3FP61u8JEIw34W50xw2
	kgok7nYYDATxDfGhYxfN5XtoZ/Bg8AoEulTwgiPWbIOcyHWovLdCF+ogBwj4tbXSTYO2gZ9j/ZW
	tiq69+hr1w92lujqE6J+9AoM4LPjxLq4N+6ua9FFgQ3mZfqOyb5A5p83iLxz1Jcw9kxlUCXMv3R
	MuKZ/RZXi2Jhwy4yVtbxpEhP8P8qien7rS4PdpEa/zEiJEE9zk3ZyeXPkpuU7bGhto3jNzlMLCz
	pZa7JZaugeWeZhjyj8FYr6Hqk29KY+0THSF4ZndFBMBd+gaZukqTPaC4JSTX8M6cO3RyNR97WRL
	d8l1HSqj/DVeC+0TYAvbNsHtE/Sg/jC26g8EXCYF9lB3UZp2ecQ9h6bTXWQt7DlwqGBS5nOx3eS
	yUFyV3Kc/pW/Ib9T7Woehe1IpAMsUDpaf8oEyCX3O5dBdwYvhFD9IyWds+sCZoFzDP6ma+LDUY6
	MbgjU7sbpv1WNclan51VZrTFCtwv5DJg+9Q8fI853eS9zbD91A9+T4uPd/8Rqjplh2Ifr/xijUb
	/dd6kUgfTB2rHX3N8faPONKcj6Smz1CnFXBt39GLDZX1OHntbLIW1SwnAJgnsaEQguFgB57c9yF
	WrqUYwJvkLgoyw6+q+iFZXVclDCIwJTd0RCuMAhHoiK50jHsyH+FdXgCpnspcWWJgEeHmOMiZ
X-Received: by 2002:a05:7300:1888:b0:389:c27a:e550 with SMTP id 5a478bee46e88-38b27835666mr21183915eec.25.1798297229487;
        Sat, 26 Dec 2026 07:00:29 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm24085623eec.7.2026.12.26.07.00.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 07:00:28 -0800 (PST)
Message-ID: <8f7d5ad6-4c52-43e1-b7a6-50faa1d1eaa7@kernel.dk>
Date: Sat, 26 Dec 2026 08:00:28 -0700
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
To: chenliming@kaihong.com
Cc: linux-block@vger.kernel.org, stable@vger.kernel.org,
 john.g.garry@linux.dev
References: <20261225103813.1913953-1-chenliming@kaihong.com>
Subject: Re: [PATCH] null_blk: reject invalid blocksize in configfs
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261225103813.1913953-1-chenliming@kaihong.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

What follows below is an LLM review of the patch.

> +	if (blk_validate_block_size(dev->blocksize)) {
> +		pr_err("invalid block size value\n");
> +		return -EINVAL;
> +	}
> +
>  	return 0;
>  }

This part looks fine. blocksize=0 with memory_backed=1 hangs at power
on without it, and fails with -EINVAL with it.

> -	if (g_bs > PAGE_SIZE) {
> +	if (blk_validate_block_size(g_bs)) {
> +		pr_warn("invalid block size\n");
> +		pr_warn("defaults block size to %u\n", SECTOR_SIZE);
> +		g_bs = SECTOR_SIZE;
> +	} else if (g_bs > PAGE_SIZE) {
>  		pr_warn("invalid block size\n");
>  		pr_warn("defaults block size to %lu\n", PAGE_SIZE);
>  		g_bs = PAGE_SIZE;

This changes what an oversized bs= does. blk_validate_block_size()
rejects anything above BLK_MAX_BLOCK_SIZE, which is PAGE_SIZE without
CONFIG_TRANSPARENT_HUGEPAGE and 64K with it. So without THP the
"else if" branch can't be reached any more, and bs=8192 now gives a
512 byte device where it used to be clamped to PAGE_SIZE. I see that
here on x86-64 without THP:

  null_blk.bs=8192
  null_blk: invalid block size
  null_blk: defaults block size to 512

With THP, bs=8192 is still clamped to 4096 but bs=131072 gets 512.
Checking the two in the other order keeps the existing clamp:

	if (g_bs > PAGE_SIZE) {
		... g_bs = PAGE_SIZE;
	} else if (blk_validate_block_size(g_bs)) {
		... g_bs = SECTOR_SIZE;
	}

g_bs is an int, so a negative value is caught by the first test, as it
is today.

The commit message describes the min3(dev->blocksize, ...) loops, which
are gone in the block tree since "null_blk: keep each copy within one
logical block". The hang is still there (null_block_span() returns 0
for pos 0, and null_handle_discard() is unchanged), but the text should
match the code it's applied to. The QEMU command line and the test
environment section can go below the --- line or be dropped.

-- 
Jens Axboe

