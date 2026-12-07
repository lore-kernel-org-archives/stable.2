Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670949;
	b=JgbeL+i4kncD7dsC/ZcG9rZeNTnArF09w5MNgJqRuQx2RNpcv81xg5GC+ikrNNlvwmdz
	 TlRqB37c/CgPdLLW5VmMpnzlxJoIUHKnNgvbPqUmb8w6VGfY13CCO62GKPAAzpjV951QM
	 9T7CWQ8X9Qrm8ENtiiWkZoM1WtVdEoLCvgNE6DTrCJrpZd78M24ZX51KWF0QFPL6OmLW5
	 MIi9dBGDjsyRGGMLwAYd0XAUJnx0v3RoNzXf8n2xqTvC6Lbvc5V6Ob3/sx8DZYgjaNalU
	 Jqg9F5Drwj6ePCJiGs8oWFmgj/YkjKxudUJuXcQqP1rs6zDw5x1lfvFClFm10LguICQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=J4u5Yi/BTZJ8j1gnilWcIzyfDpZpqraWdVq5zsgIFZE=;
	b=kXJm4vvT/Lz8VcXf9FEBbrmImeB9Jivp/+140El9W3f6PNgVIvI7Ae0rlbx93ybuFC2H
	 vFiHvFhD2B8wyk3VPUgj0rQH0cYRCYbLLTETvoBI4qP8rs1KeJd8M8MOdLYXgF7ChF/bl
	 oB8chfz9+xVtQOsPav0ecOfOmQ/Dm63/C+mA9YvETNHADR0awL4UYxT/Zkiej0NSivvgo
	 rrMEjVtKrem3qCYgeH3FwJkelLKJKk3m00wvr4VcY8rZG9dbJzXO3sCgceTEbphsMMB2w
	 RkKZiFtsmIAxLVIkQq9AiHM5SAgK56VkGyLpHVoRy8SqsqNT9p10hMZknxV/wihQ1tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=emMGCmJK;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F03C606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 19:15:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F03C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=emMGCmJK
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so24230305e9.3
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 11:15:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796670948; x=1797275748; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J4u5Yi/BTZJ8j1gnilWcIzyfDpZpqraWdVq5zsgIFZE=;
        b=emMGCmJKLIeg1rHbte6HFShhhK6hCSZ6fQKKJl54R7rLZ/yhqZW7dI2FAkKBXZIvFU
         2iE994OR9FbjfACP/k5uhhSpoiNigit+Vf3PBhGAR9n/i43DM9LioVxsQ+m7VZ5E4WJF
         BELFWwLnGXsUQgZWQJwbdQYEo5rPvW2P1bKCUOPG/Zfu7zFZWoodHfUt8sJhBRFSEHkQ
         GN3UtSk7fhKv6vLVsrMlX+vnAKrD+hsJs8cyQiCWWh6nYkDhnHeQ6bq6Z1uKk6zclS+S
         tX/Jpm3pljhUzPvv/b+LSCd3mJCOZn7owLYyD8f+QpzsXZzDlZPNj4JZYgBRAIYX2ori
         tx7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670948; x=1797275748;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J4u5Yi/BTZJ8j1gnilWcIzyfDpZpqraWdVq5zsgIFZE=;
        b=zJBGhp2v8/s9fSZVx01zatr3O27Ps+8B9YuAxICNGDRa5bO5ac8VG9l9euvgRGbU3N
         mzfXt9sV8O/wg+XmVGuJAUFa1SWqHmoAyCwpw3rxYEUyXD3zjlwFM630A5wBoBRcy9dP
         03sWRq3BKTqwaaPpNwKwlCkt7L3hogXtpDsFn93YUnoiBqvBLwgx9HwIoLRk+QHTN+tQ
         NZcJl5MUJeOZMGHCRu0T63C1U/6cPD2/kwdjtxDUfUPs6aa6lEZUDIv45ALj2Spccbtf
         hkxy6EKgBdpKxB6aECtJBGaNonsqW8LpcETSLn3lSDuzAvqLvG74PRS6wwnvh8wggHQl
         wWrA==
X-Forwarded-Encrypted: i=1; AL+hErHEhBE1qpnnbTHpotpvV6EHX/xyj7rGlcKpsfEFrGsbFho1clHr5o2kOVCFqyRK5wM6BLLPOpY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+EnPa29in1TX/WGsYomQIf3aZsEElCl5LcYzoK7vzAINkP1EVR
	qVNCMIYcav5+hJY7W0mS2eJ9KoDpmYoLhzWaoHHLkP8Z4zKRbOsemLTGzhjcTFkX1W0=
X-Gm-Gg: AZFdTZcoKaIwuKdP8TW2/rSE/ryxUgcBvedE/KrZqdinf4+hGgRS51Mbmy8PKVMvv+l
	xpKjMkSvdABjsvxtVUwGxqPek7tV1dLoEw5g3el2ImFLGjPcYaw123xXzZq/EGk2q98fzcb54hd
	IgVb5Rn5828HfBTTPDNSfx90S92af1SJTYLQArZFT0Fi2x/6kkUfZuQ7g0cjhsFPAJaDTsQ2QA0
	hTq1siRvZPGeFAO8TFsetIyDMNSC1aFgZvcqlrsbIifmEZ+wNjBtK6Mi5LTj/bum4aJImpywLEQ
	lKOfggUcHD9GCrzDH48twnwWaIjMLxuJNkbTxyV53U32CE5nS0SHM0GaJdellF6ORNaRda+7zZh
	f+PF4dY1wXBJhPUV093cP31L1ogVU6uqd8ZxSko4DpXXd3hLj6MRsJ0n79tjioblS8dt3z3K1HU
	nJRXVcuh7YryzhXueue+Ed78kxMmMhAGtINn8yrTYyoAXp4ARsW66fTz811t061fwtIMXRFMvfW
	sqiuyVS05wfOILusi7FiA0Xh9Ef9qqhibv10M3lpWfkdqVEuDHM9IaWUnsidEqjiKUQVrxu8HsA
	S0TPWOq0Hx5N7hLnWX3vxJkYzb6xckWQWltcyJX4Z3YfuzmiUnF/
X-Received: by 2002:a05:600c:e551:b0:4bb:fb24:c508 with SMTP id 5b1f17b1804b1-4bbfb24c6dcmr79766655e9.11.1796670947680;
        Mon, 07 Dec 2026 11:15:47 -0800 (PST)
Received: from [192.168.0.20] (nborisov.ddns.nbis.net. [85.187.216.251])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07467b19sm1970275e9.4.2026.12.07.11.15.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 11:15:47 -0800 (PST)
Message-ID: <ff3549e6-7a36-4806-99c3-ffb6310e1445@suse.com>
Date: Mon, 7 Dec 2026 21:15:46 +0200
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
 "x86@kernel.org" <x86@kernel.org>
Cc: "mingo@kernel.org" <mingo@kernel.org>, "kees@kernel.org"
 <kees@kernel.org>, "gregkh@linuxfoundation.org"
 <gregkh@linuxfoundation.org>, "Annapurve, Vishal" <vannapurve@google.com>,
 "suzuki.poulose@arm.com" <suzuki.poulose@arm.com>,
 "naveen@kernel.org" <naveen@kernel.org>, "arnd@arndb.de" <arnd@arndb.de>,
 "mpe@ellerman.id.au" <mpe@ellerman.id.au>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>
References: <20261130120003.136771-1-nik.borisov@suse.com>
 <72e1cc61ffc87dbae62a56681803af0b6c1ccc4a.camel@intel.com>
 <56acde72-5432-463a-ac88-e8ccb9630c2a@suse.com>
 <b5704f54b9bc9e2e7c5222b37a045f127e5a093f.camel@intel.com>
Content-Language: en-US
From: Nikolay Borisov <nik.borisov@suse.com>
Autocrypt: addr=nik.borisov@suse.com; keydata=
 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
In-Reply-To: <b5704f54b9bc9e2e7c5222b37a045f127e5a093f.camel@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 7.12.26 г. 20:03 ч., Edgecombe, Rick P wrote:
> On Mon, 2026-12-07 at 11:37 +0200, Nikolay Borisov wrote:
>>
>> On 4.12.26 г. 1:08 ч., Edgecombe, Rick P wrote:
>> <snip>
>>
>>>
>>> At a high level the history of /dev/mem, is that various issues were found. To
>>> prevent breaking userspace they were fixed behind optional Kconfig options,
>>> which became kind of the default config over time. Right? Now another issue was
>>> found with the BIOS range and mmap(). The proposal here is to remove the
>>> /dev/mem altogether for coco VMs, in a potentially backward incompatible way
>>> (offline Nikolay suggested this is not likely. I can see it). But this makes
>>> coco special mandated behavior, removes possibly working cases, and doesn't fix
>>> the issue for non-coco VMs.
>>>
>>> Why not fix the mmap issue in the same way as the other /dev/mem lockdowns?
>>>
>>
>> Actually, the issue being fixed with this patch applies only to CoCo so
>> I don't see what non-coco problems are being left on the table?
> 
> I got that from this paragraph:
>     While there is an existing mitigation to simulate and redirect access to
>     the BIOS data area with STRICT_DEVMEM=y, it is insufficient.
>     Specifically, STRICT_DEVMEM=y traps read(2) access to the BIOS data
>     area, and returns a zeroed buffer.  However, it turns out the kernel
>     fails to enforce the same via mmap(2), and a direct mapping is
>     established. This is a hole, and unfortunately userspace has learned to
>     exploit it [2].
>     
> Did I misunderstand?

So this paragraph explains the situation before this fix. Because for 
the read case (handled in read_mem()) if STRICT_DEVMEM causes 
page_is_allowed/devmem_is_allowed to return 2, which in turn causes the 
code in read_mem to return 0. However, for mmap if devmem_is_allowed 
returns non-zero then range_is_allowed() proceeds as normal which in 
turn causes mmap to succeed.

Basically STRICT_DEVMEM works only for the read() case, and not for 
mmap(). Whereas the proposed fix here works the same for both interfaces 
(and everyone else using devmem_is_allowed).


Sidenote: I just realized how ugly the semantics of devmem_is_allowed 
returning 2 is, where there are checked by a single call site, namely 
read().
