Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797061174;
	b=dSrfGtjv+wvGZqL4ZixgbfCSpO7cqnFjLCG9klXJxKNoL5pQEE/iYHEzlaOKFHOaZ6k7
	 OPLbNWL066OaB3/ffVcvxkzaXym2xsr+t+sFWz+fA2ZGF3/UxJv+8JIY4cGXoNqRlZA6l
	 +1uBKbPYjCXn/QJj/6Fz3OCzqHPLRfenuELcqFgmANr94ftxupeZWRoUgCcjDhFTVID7x
	 FYRTJIw3NhROb7fpl38O9gCnjSTUXYEFzW6wxygnhBo/KsevyfOm1rULyCprbAtVSsNyU
	 TLhMSrjL8Qo9A9/Of3G4Uhk4K9wwOCccael1lWNEUl5EZE2cLN+549af+JpFk5iiinQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=0a4FRfZZyMEuFX22M1x9IOK++K49ruO3WotAdDdDRD0=;
	b=YPFDDdSLuqJ3s8sqoiIteoyXngkNBwkOmquW0J8J1G9SBjbbGG1bkHemK3LWl5t45dky
	 1ajjoNQYvLNPz9EMqG126LkiQ0VeSPDNYvAaM7tt95IG4m3eq/kHD5+v1lVk2T0qsEWqw
	 /RA8+Sc9q2VhkDmWsFk7w7T+kxoH0Z8H9Xskkh4B4J8S4RbydMtjZHistun7AKKVgSC+p
	 8pBIwWsmmmZ/1Q3qJ/4q/x8BlcXndmfJ2zPCm7PZn0O71jWECL0emqML2fmLiCgey94fa
	 gAUlJt7DuATYRUokilPfD/Wy3cCwduSeH1L4AHtRLxDQ0msjW8j4rQhe27My5+AeRCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VqoUWe6R;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8CC0606A31A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 07:39:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8CC0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VqoUWe6R
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo1018352f8f.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 23:39:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797061172; x=1797665972; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0a4FRfZZyMEuFX22M1x9IOK++K49ruO3WotAdDdDRD0=;
        b=VqoUWe6RZwI/wwkGVmW9Me1RPFqNFLhIyjl51zqgtFpQ6Df1vRKkTHTSoCZajnVtcQ
         G2Q8H4VP32eE8K+CyQnH5LkDQcUUHkoPr1HxuHTMunQqLDopMBHqoopCSnyD/bFd0JjF
         W0Lty3vdvgtaigoGT4xl3NM3E1J2V9WwufA9p6TrVqpo4bnukcMTLFuO3N6yq9RsbE3u
         soLL1MGbM/a56I5PeTBeZndtmXutpqlkcTfw8nijanSzpWwWbgAabwTLWweTfxVhd0eh
         0yVctGf1IGoSuJ/xJEsJbt0SdX9+mzCj0l1YgdT5rLTFXTFhuI+pgPjAsicY17qtGExK
         BaHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797061172; x=1797665972;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0a4FRfZZyMEuFX22M1x9IOK++K49ruO3WotAdDdDRD0=;
        b=BMgpOT+OXqkBJDWTGMnlaN+UF7MAwwbmjkGu0Bxp1UOPzsAFZgM6HSELOiwcXNhSKu
         z70tLxOKY90lWc7udd0jQcabzTnhLwuNHPCYgdmlPZaHi1eiwaBBTB9+lVpUt1q2wLZ+
         oCGrkArRCquYzZX3RXw4Tbl84MfrMlBcz+3hRaHNZHNDLb6TjHZFZigi/eFHbLY3gHNH
         h0FasyvfJIGoqSa0zF0uWAi/FfS0b5tbBwRuwzW7dDGG5dbwv+dUhwFcrXuzlHthQshL
         mWCYeyzaYnAfy7M1Bb+uQEVblN7FMpQlmwhmESHCy2LwmgHiu/kQCr8j7KnfJY3+1QcF
         7zbA==
X-Forwarded-Encrypted: i=1; AL+hErFQLKRszJXt5Yyr2olOY7zvwfYdjuxN+apNTUSf+szz9SgixrEz9Vr51u280uh3P7y3cdU5L3k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHOG4k8l6bi7oa6YI5iVdEQee4SbvvjJlIBtc1f45aAjzSmHn4
	498x5j7L/GKcgQ/TsZts/b5ateKoxVuIrO6+naoW2XvNBAAgb2kQ60lLaVv7A6mL8AY=
X-Gm-Gg: AZFdTZfTGRsw5HxBoxxwXAulIFqIq5dNb5Rq7b287ntSYIi0g7el8BwpWU7nNUfvxKK
	vnUoUnkbq2Jhsuz0Of35XeNsnqKZH6/hqQDpBntA8rnAkZIqmf/aODJWPW9qfIZNpIMN9DPZYfM
	J1UOud6hXTjQ7zgd/ViZnCmzVU9Za0wlarEDm0lebqG77j34MMWviZ14tmsvZ85DW/sAWUi7sVC
	UKATPfnG40/yZXuGK0MDT68cvoUKfH8o+fYGRGxiw+3vIbbMMCPq/gEupuKmtg/kynywbjyKZ8V
	0OJ83H2J5JyRF0borwoNDfTXUD4L09cZZeTUjr9OzwDGdtxCkWBWKPWOcHIN7BSVvwS3nv0Z+A7
	LYxS4kWoYIX0503/wfrgg1RjA/Y9p+630vw7oURidQbqZZKOLXyZm48PlH9AoZs+1PxP2rPnYQs
	TKjAdXtOqnUY8bhU63oZ4IPNMWwbuJB54lExiX7mjlRwoXcXvyZ8Rt0Sxct3KWvWuoAs80Uj/ms
	ULCuKCdmuSatOVJhi8eTZIUqWidSvLgtCYM0IkNkWh7FDa7dBZXuHCGV4/ljjTW2NY78SfuuLAT
	vfLbsf60DJCKP5KWSSIkrhhHfMwXE5IKcRJQlf8usw4HlwMFdkD4Mik=
X-Received: by 2002:a05:6000:4558:b0:492:b1c5:6db6 with SMTP id ffacd0b85a97d-4e4b7101ed6mr1636847f8f.6.1797061172132;
        Fri, 11 Dec 2026 23:39:32 -0800 (PST)
Received: from [192.168.0.20] (nborisov.ddns.nbis.net. [85.187.216.251])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e79946sm10162918f8f.24.2026.12.11.23.39.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 23:39:31 -0800 (PST)
Message-ID: <ccd1d7e6-7a8f-4be0-8e54-48e3717cd0d2@suse.com>
Date: Sat, 12 Dec 2026 09:39:30 +0200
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
Subject: Re: [PATCH v3] x86/devmem: Drop /dev/mem access for confidential
 guests
To: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>,
 "Li, Xiaoyao" <xiaoyao.li@intel.com>, "x86@kernel.org" <x86@kernel.org>,
 "naveen@kernel.org" <naveen@kernel.org>
Cc: "mingo@kernel.org" <mingo@kernel.org>, "kees@kernel.org"
 <kees@kernel.org>, "gregkh@linuxfoundation.org"
 <gregkh@linuxfoundation.org>, "Annapurve, Vishal" <vannapurve@google.com>,
 "kas@kernel.org" <kas@kernel.org>,
 "dan.j.williams@intel.com" <dan.j.williams@intel.com>,
 "suzuki.poulose@arm.com" <suzuki.poulose@arm.com>,
 "arnd@arndb.de" <arnd@arndb.de>, "mpe@ellerman.id.au" <mpe@ellerman.id.au>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>
References: <20261130120003.136771-1-nik.borisov@suse.com>
 <aa236d7c-43b8-48f5-9a2c-ebd6b785c3bc@intel.com>
 <a98cf2ebd857de1c5dd95369c4b23379d48ed07a.camel@intel.com>
 <4b945c2a-3d7a-454e-8685-ea3ba2b01aae@suse.com>
 <935c745ef128c732e9965abfcab44696780853d7.camel@intel.com>
From: Nikolay Borisov <nik.borisov@suse.com>
Content-Language: en-US
Autocrypt: addr=nik.borisov@suse.com; keydata=
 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
In-Reply-To: <935c745ef128c732e9965abfcab44696780853d7.camel@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12.12.26 г. 3:56 ч., Edgecombe, Rick P wrote:
> On Fri, 2026-12-11 at 10:56 +0200, Nikolay Borisov wrote:
>> Nikolay reported that accessing BIOS data (first 1MB of the physical
>> address space) via /dev/mem results in a "crash" / terminated VM
>> (unhandled SEPT violation). See report [1] for details. This particular
>> issue was fixed by 81256a50aa0f (x86/mm: Make memremap(MEMREMAP_WB).
> 
> I think it is extra info now.
> 
>>
>> Unfortunately this is not the end of the story as the following cases
>> allow for a CoCo guest to cause a violation:
> 
> We need to explain what the violation is. I think Xiaoyao was going to propose
> some verbiage.
> 
>>
>> - devmem access to "unaccepted" confidential memory,
>>
>> - For *system RAM* above 1MB, it's possible the kernel maps it as shared
>> which
>>     will conflict with the access via /dev/mem
>>
>> - Accessing an address without a backing memory, as such access via
>>     /dev/mem is mapped private, which in turn would cause an
>>     EPT_VIOLATION, which eventually will be propagated to QEMU as
>>     KVM_EXIT_MEMORY_FAULT and result in guest termination
>>
>> Additionally SEV-SNP also suffers from crashes when the first megabyte
>> of memory is accessed via /dev/mem. In summary, it is fraught to allow
>> uncoordinated userspace mapping of confidential memory.
> 
> But that was fixed? Is it the same private/shared conflict as TDX or something
> BIOS specific that is now fixed?

I don't think it's being affected, Naveen can you confirm that without 
this patch reading the first 1 mb of memory still causes problems on 
SEV-SNP?

> 

<snip>

> 
> Like I mentioned before, we should call out that this could affect userspace and
> why we think it won't.

Basically that this prevents /dev/mem access but since the world has 
moved on we don't expect legitimate use of the first megabyte of memory 
and that in a high-security environment userspace shouldn't use /dev/mem ?

