Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979422;
	b=2c0liQmnIr2iNO7Ww7F/0ByucquxqVOCXCBhs3dgrdbZMaPwYUYjPFV5bZSz94zPlDM3
	 ddpZY+S1T4KFebkA4TLCdoIjQlABHf6il54NfXNk8qGMvGauday1c/s/KReERdi6N1w+q
	 Rj1pAk1jsRmdYBC6BtY8ifhL6g2dfOHLcKxeL0sYZh0nhatEJ/oZpa58ALm8UZHQ242w0
	 +whJZWahvpwgM5/EfySfGPYT3MouLLtB2uzsr4oTuFOext9++y7CT7XccdpIttp3G0XRq
	 18wTy+aQW/SEVCZJ91s/GIOphorNZibCywR2ddb2eSBI9f53Fn+mX8+IEZGumWe1dJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1DTxYgJCWNJney8gylZ2cUnDztNalVARjirG5TDq0tE=;
	b=zx+9W+QMg045c2RCP71wI1ErdhS/W7T32LvT03x1RQZr4spSKmOwNaTv5RKxAX7XGoIN
	 vEu3AYpqNH1S+Bp4xvHJnAeMr9Jj4N5AmE4iI0XPZBmJu/iFoJkpEZDYyqpagmWvAZwzb
	 FJ89pyvvmZq1wF6SUIipit+dokkC/a97xT7+jAB9dxmjWhXoQSgd8d2Sja2VIVpiKmEUl
	 +nM0oKC1F25Ver5y1QorY3fQrogh/YDU59b7OVOya4D96LunMqEh4kWtOfTE3/xOkDB0E
	 WaAvaFo7U46haPiC3leJKRT+tEIf/5NG2Eo5a5p+b8KPE0UTOAKF/9giOUFkoGdsF+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=dpwjgbRO;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA9A3606A680
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 08:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA9A3606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=dpwjgbRO
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so5621665e9.2
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 00:57:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796979420; x=1797584220; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1DTxYgJCWNJney8gylZ2cUnDztNalVARjirG5TDq0tE=;
        b=dpwjgbROdgErpC+0otZDbVtvQjhBQoWHCe3GQNHgeLgyToPT5SBQjmKY8WF2VdrUJ8
         URVh6z8Qn264rKBl4k5TtZJ+GQNal8ZXV3E5gSBWHEe1e9cyWHSif1Z8uT+B0XxoBpVQ
         Sb0wHD7e92e6DkIT1cMO8bsvWcEQ76wIHcvE6kF2hLNl8A0f8gxJa40Rkfz8g2P3OZFG
         /DiiNYf5Ny5vcCamRezzjdRQaH1BILzIC7+Q9XiDCnBl0PRbzl2A2q7Bl2Wf6WXAofUj
         SkJN09sy/Z038FcZMQgKHtmtb7OVbZKbhyhiPOUXqiU29wKRQjSgclHXUTAKXthocpzq
         /u+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979420; x=1797584220;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1DTxYgJCWNJney8gylZ2cUnDztNalVARjirG5TDq0tE=;
        b=jXVU+R501Kqtyf5izp40OKqL/9SJqmed+/aNNdPG9mUsii+UnjngjLZLIgqyQSfGPC
         lQ7qKE6BihdN/HQvsjfDZM+xRtwegDQeLPNdOyCI77GLFRkTl/SCPhHBk1xTA4YA1DUi
         m24h8D27AcWu1JLlO0IvpLKCx16xEg+IOexys5zpqRqXBizFVXUSr4/Ji5yphjxTI/Hl
         vy9aVMd4x0LI1x5PFqafxXnY8Zu+f5qtF8r9IcurUJE310lhpYwwjd9QFCOF/Wzk5eH+
         chgU0cc6I1ivMQTJcz1eASQ7Rv+dtT8O2Bm2pV1WRP3vdjCVLB5sInFO4hrwnYMmrQnC
         KgFQ==
X-Forwarded-Encrypted: i=1; AL+hErFiKsWbguNuxFYwGijRpO9YYEXteFluDEYuW4RTH1q8hhVFNHvU7O2tXPeSfF37zy+tPYjPSJQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9mxgBW5vh5WqGGK4kCuGng0fENxALLcsrERKLu/NwT8CzuXoAE
	5g2HtUJpC7x49J9WfYbl+oeBZkkYYHGTbPML28jWL/0qp4+ZDRbKA2QoRPAFZUO42YM=
X-Gm-Gg: AZFdTZc7vcdUizwKah1gMU9mqDea65PDb2BBJVX4IX6ipx4knOjF6QXb5StTBPffKFg
	UvW6az0jtldYEgvfOXHqT/8xHAau7hmF7aelqAL7b6boiiSYeIMsa3n8HWIqBGZ7Lctavnasxvv
	wvZYTb6f7J3bvScPqSvcSzwLqDMnHtw6pIRad2XxZr4lu84G1nNDTU1daXl20jE/oekxnZXMJEK
	i1p8qWmdx6yc3bwgmqWFSzu5LENZ3CuYlPtz/uw3w3716CXOc76vBcCm93FHbcaNpuoOxvrLFyx
	LolRmy5xagrj6tKVUi55kAkEnNirKrpIhVFpAIoIymZUTWfaJXr1nwTyzX3KXTLOixsG37zrhaB
	XfgLUM+ie87Sa5VYhR/YbLIBnKlwrQW/uxtb5q1uicte1sxfKr4wywPo5JK02gQW7eoEHIctNew
	4FEyTMZO6kjitMlYHpd8wGSE4EdpLHZCFAzMfo1FCMI3mstVdGkdJnJaeDUm294p/PcCfcr2GTK
	szpsUK//msrT3ZoKWCfj6OxX/WdIGHBGlFpURBsnZzmrjgiwV0FoaT54B+mXmYEsxJKhjkk+yU1
	PLpcKOmGlxT0g+sWK976BLrOjq6GMkoMuLuHYWJDXOfPPWtSWvE=
X-Received: by 2002:a05:600c:64c7:b0:4bb:ddc1:b729 with SMTP id 5b1f17b1804b1-4bc27a20e7cmr32082545e9.16.1796979420150;
        Fri, 11 Dec 2026 00:57:00 -0800 (PST)
Received: from [10.20.0.214] (ivokam.ddns.nbis.net. [109.121.139.111])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79d559sm29794695e9.9.2026.12.11.00.56.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:56:59 -0800 (PST)
Message-ID: <4b945c2a-3d7a-454e-8685-ea3ba2b01aae@suse.com>
Date: Fri, 11 Dec 2026 10:56:58 +0200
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
 "Li, Xiaoyao" <xiaoyao.li@intel.com>, "x86@kernel.org" <x86@kernel.org>
Cc: "kees@kernel.org" <kees@kernel.org>, "mingo@kernel.org"
 <mingo@kernel.org>, "gregkh@linuxfoundation.org"
 <gregkh@linuxfoundation.org>, "Annapurve, Vishal" <vannapurve@google.com>,
 "suzuki.poulose@arm.com" <suzuki.poulose@arm.com>,
 "naveen@kernel.org" <naveen@kernel.org>,
 "dan.j.williams@intel.com" <dan.j.williams@intel.com>,
 "kas@kernel.org" <kas@kernel.org>, "arnd@arndb.de" <arnd@arndb.de>,
 "mpe@ellerman.id.au" <mpe@ellerman.id.au>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>
References: <20261130120003.136771-1-nik.borisov@suse.com>
 <aa236d7c-43b8-48f5-9a2c-ebd6b785c3bc@intel.com>
 <a98cf2ebd857de1c5dd95369c4b23379d48ed07a.camel@intel.com>
From: Nikolay Borisov <nik.borisov@suse.com>
Content-Language: en-US
Autocrypt: addr=nik.borisov@suse.com; keydata=
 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
In-Reply-To: <a98cf2ebd857de1c5dd95369c4b23379d48ed07a.camel@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/10/26 20:24, Edgecombe, Rick P wrote:
> On Thu, 2026-12-10 at 13:50 +0800, Xiaoyao Li wrote:
>>> This means the kernel either needs: a mechanism to ensure consistent
>>> plus accepted "encrypted" mappings of this /dev/mem mmap() hole, close
>>> the hole by mapping the zero page in the mmap(2) path, block only BIOS
>>> data access and let typical STRICT_DEVMEM protect the rest, or disable
>>> /dev/mem altogether.
>>
>> For accesses to the < 1MB addr case, I think it's not a problem for TDX with
>> current kernel. Even if the kernel creates a mapping for the access, it
>> currently maps as private instead of shared. For TDX, the low 1MB addr is
>> always
>> mapped by the kernel as private. So no issue.
>>
>> But for *system RAM* above 1MB, it's possible the kernel maps it as shared
>> which
>> will conflict with the access via /dev/mem. I think STRICT_DEVMEM=y can avoid
>> this case totally.
>>
>> However, the access to iomem or an address without a backend, via /dev/mem is
>> still a problem for TDX. The access via /dev/mem is mapped as private, which
>> will cause EPT_VIOLATION to KVM and then KVM_EXIT_MEMORY_FAULT to userspace,
>> e.g., QEMU. The accessed GPA is not a RAM and cannot be private. QEMU
>> terminates
>> finally. CONFIG_IO_STRICT_DEVMEM cannot help. So I think we still come to same
>> simplest option to disallow /dev/mem entirely.
>>
>> Note, all my analysis is based on TDX. I'm not sure of the SEV-* case.
> 
> Ah, I thought I remembered that STRICT_DEVMEM is auto selected by TDX guest
> config, but that is not actually the case. So yea to your point about shared
> normal memory Xiaoyao. We could expect TDX guest kernels to have STRICT_DEVMEM
> if they care about the issues. So I see it's valid, but lesser justification.
> 
> But for the private MMIO point, it seems we will need something like this patch.
> Because there is no solution for users.
> 
> So, Nikolay, how about we just adjust the reasoning in the log? I do think the
> mmap() reasoning given is wrong from what Dave shared on IRC. The mmap() issue
> is a known gap for the original use case too. It would be better to not confuse
> the history.

How does the following read:

Nikolay reported that accessing BIOS data (first 1MB of the physical
address space) via /dev/mem results in a "crash" / terminated VM
(unhandled SEPT violation). See report [1] for details. This particular
issue was fixed by 81256a50aa0f (x86/mm: Make memremap(MEMREMAP_WB).

Unfortunately this is not the end of the story as the following cases
allow for a CoCo guest to cause a violation:

- devmem access to "unaccepted" confidential memory,

- For *system RAM* above 1MB, it's possible the kernel maps it as shared 
which
   will conflict with the access via /dev/mem

- Accessing an address without a backing memory, as such access via
   /dev/mem is mapped private, which in turn would cause an
   EPT_VIOLATION, which eventually will be propagated to QEMU as
   KVM_EXIT_MEMORY_FAULT and result in guest termination

Additionally SEV-SNP also suffers from crashes when the first megabyte
of memory is accessed via /dev/mem. In summary, it is fraught to allow
uncoordinated userspace mapping of confidential memory.

While there is an existing mitigation to simulate and redirect access to
the BIOS data area with STRICT_DEVMEM=y, it is insufficient.
Specifically, STRICT_DEVMEM=y traps read(2) access to the BIOS data
area, and returns a zeroed buffer.  However, it turns out the kernel
fails to enforce the same via mmap(2), and a direct mapping is
established. This is a hole, and unfortunately userspace has learned to
exploit it [2].

This means the kernel either needs: a mechanism to ensure consistent
plus accepted "encrypted" mappings of this /dev/mem mmap() hole, close
the hole by mapping the zero page in the mmap(2) path, block only BIOS
data access and let typical STRICT_DEVMEM protect the rest, or disable
/dev/mem altogether.

The simplest option for now is to revoke memory access via /dev/mem for
confidential guests. Require confidential guest userspace to jettison
legacy dependencies on /dev/mem similar to how other legacy mechanisms
are jettisoned for confidential operation. Recall that modern methods
for BIOS data access are available like /sys/firmware/dmi/tables.

