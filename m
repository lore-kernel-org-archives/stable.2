Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035290;
	b=H1pazMAp87usSD2Ceky1904LxhJydhF5Lg5C5WfV1YTuGsh3CVHfqfSi5IghOEbz0+vD
	 lj+0cG/wuKTqeGZOeJpJfLr7HrM14Jo1dG0TbVSP+FxPFR12d+buFk8iLicY7Mm0Paxd5
	 Z8CpXntI8V/ljBb9ySKqcTKO4RZcHIEda5EOKkKXnj5WTozMeaB5/aMcjUuFZQTPsfg1G
	 gIgCXVBqTIkdfy0SJqvUMc2CPMNv+Xsu5ufHHKRCfXyWvSy3s5wLM1awf5mDpwW9GwDx6
	 +BiURMdIHwKVEBjFQswFoE6STc7tcy0eO8Etpv0xdj2NEeTFcPPdBbX1UrxFd1m3XfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=32e4KiZjzcHNjMMHwk0qVcXc+69xojGx/+V3+/tLxPE=;
	b=T46HzAoRafNopCgRptziNjxey7Xbot8xLLDFpnmo+q+d2ikmg0oIP0gT/BBJcOP4MPT/
	 XbPe5HhhM/h4dYr/aMMJkFSaNzVNwr1lLWprhba1x/T5ymfLsfjh/kU8OxbmfXqFT9Uk3
	 CfrR20m7/JyLxCTzD6Nwmof/GoY0p9B2MuygYSeySDEe4yjsCdINIi3PAVF83sacPatQc
	 K4m8Bxiaa4bq0AVwxM4zLMDOIlTRzN6g4rSJWIzo8B1VaSv+5F8EbIAoGmR5HCrp4r4j8
	 KL0xoSeVfUm/Vd2wzlZIKWtGeB+/jQUMoVdAO6oKDmTBClFal/cVUqFsdpvSp/Yy4DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="IwZ9cT/I";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68E91606A325
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 10:41:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68E91606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=IwZ9cT/I
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48e09aa5264so6029691f8f.2
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 02:41:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796035289; x=1796640089; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=32e4KiZjzcHNjMMHwk0qVcXc+69xojGx/+V3+/tLxPE=;
        b=IwZ9cT/ImuNb8wOY3OVAgSSX5yS4oDye9Rx2cWfaipsFBKZO3774DkzDSSFZ2RSsyy
         1G6a4+gpmToz6BZ3F6mYdsrEDdNh9/nJcUzbbKY1xbvRA+/ClwRaBgrl6u1mrcVoOypP
         RfWwEmv3knvIeXN9k89uUUJubtULeF9uEggnDZKOZKULMtofgaO0oc1PGg9EYVWmvBkN
         YzWqXFC+senSTzFLGZIVLfGfQRSLsWZ5TKMTyzGF2YfrlnBYeyYynYlgaSh+xnDbTNpZ
         gLDOh9plMLanLy6v4RSASh2pF63BPi92YsO/yeygvHJO4VCm95+J4/68XfH/aD9KHlcy
         AKHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035289; x=1796640089;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=32e4KiZjzcHNjMMHwk0qVcXc+69xojGx/+V3+/tLxPE=;
        b=WtMEbhYoWXGJAkxqmsp5gFgT0fMpft9fvhA2eE2yfcxESpw/oM3nXZfhtZM7lsmcdo
         3R2jp22Hd21rOzLhtyAq+RQIinqCBKPeClvi9nv1l54Rzy4yGXD4MLGEpW0xHBTBHqFb
         TYGVkryklTE0YwRHN2DQXnyPG1veC9Y5iDRzlgHeYe49YH9aA71W/4UaLR3xWtLiQoTh
         jbZvutxYucpD8NZa0WvhG7SOIT2DIba+Nr1h19jxlasp59zp123xnrTlRoWyUZ0YRThh
         p7aQNLWtPRYgESsTZK2F+c33SUsfna5Sxj0f9czh+tUAZVk/dfElTgU9qrw42VgfWyvl
         VR2A==
X-Forwarded-Encrypted: i=1; AL+hErH0drw4Xf7erA2iW6hJg3kPg9Ix3SWM1unhcRc1ARFnAlVFTCrBwHc22IU4P0WcRRkHhBz6Y/s=@vger.kernel.org
X-Gm-Message-State: APuU4Z86KI62MC/PjyGjTHQoFptgvbc3MvEB5N3vhtLFPjnKP+rUCK9+
	M25Egh8YCALfbj/ulULnZg//ROjZGKeRvIF57z+abz+ras91sD/mJdWxpqjEILDjgRM=
X-Gm-Gg: AZFdTZcTrXPvcY1+fLFso0A80hkbo5P7YfKgHHNWJ3idIBwhLHewwkWDifkxtQrLfvt
	FgehLgoCV8wCkapdRn2dwSZXKAfscvycSO6DiAqEd4oQbW4AeEJxEtz3UXQGLzaJq2s6deH+Rma
	8RRIOLZXdIKPzUaPNZg6X38RP6nwDIL/wWfRlgzi+aaFH5TYBsVCpR93z0fEbosRQGI0Jl22Cm3
	RahtHHtTD57hGpFgTDnrbtr+EKK9QQDlQsnwnvUOkYZWCcJtQzhjaiZhbASdQzgXN2lhBUThuVb
	VxN6jxb/NZqXvb4uhXUQEvJUAGiBsxlKmu6DxAIe7oKmMMedEF08afDa9RFMOusRYUwEW5O9i76
	5RQo65s3dxxja3Bwz4TNHnQR+swHO9BjBpCFwT+BbWQ0DrQx7KJrXZIitvAnURmcZ26l4PbwWFA
	1XJuPVtM5/7jPdIQhJh4XDMBpkn67QJqMiDrvafBv377WCukBPxYNA8/Xg7i+J63FeqBsjuccBp
	SX0yQEbUwhY8cT51oG2TZBaOE6HM/F7XXRXi1fECpMx7FWNsrLM34cmpaZTHTTdE5SxsB0vWvO5
	y+pKZXy6P6RPa0IHBxcJD2OPyIWTUWZExlfyIVbthcj3pL1usDy3JtHfYtPdrTaPlWnppzVSEOX
	ZvO26EDZyVTU=
X-Received: by 2002:a05:6000:2c13:b0:4a6:4687:233e with SMTP id ffacd0b85a97d-4abaa9773b6mr65764929f8f.7.1796035288684;
        Mon, 30 Nov 2026 02:41:28 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b3415763f7sm36427625f8f.9.2026.11.30.02.41.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 02:41:28 -0800 (PST)
Message-ID: <5893bd60-a943-4360-83ae-2281fe9c21f4@suse.com>
Date: Mon, 30 Nov 2026 11:41:27 +0100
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
Subject: Re: [PATCH] module/decompress: fix kunmap_local() address in gzip
 path
To: markus.rankl@mesutronic.de
Cc: Luis Chamberlain <mcgrof@kernel.org>, Daniel Gomez <da.gomez@kernel.org>,
 Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>,
 "Fabio M. De Francesco" <fabio.m.de.francesco@linux.intel.com>,
 linux-modules@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261129-module-decompress-fix-v1-1-c05da174f5fe@mesutronic.de>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261129-module-decompress-fix-v1-1-c05da174f5fe@mesutronic.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 7:26 PM, Markus Rankl via B4 Relay wrote:
> From: Markus Rankl <markus.rankl@mesutronic.de>
> 
> zlib_inflate() advances s.next_out past the bytes it has written, and
> module_gzip_decompress() then passes that pointer to kunmap_local().
> kunmap_local() rounds the address down to its page, so this works while
> the page is only partly filled. All pages of a module except the last
> one are filled completely, though, and s.next_out then points to the
> start of the following page.
> 
> For a highmem page that address is the neighbouring kmap_local fixmap
> slot. kunmap_local_indexed() warns about the mismatch, clears the wrong
> PTE and leaves the page mapped, and a later kmap_local_page() on that
> slot hits the BUG_ON() in __kmap_local_pfn_prot(). Lowmem pages are not
> affected because kunmap_local() does nothing for them.
> 
> Seen on a 32-bit ARM board (AM437x, 1 GiB RAM, CONFIG_HIGHMEM) loading
> gzip-compressed modules with CONFIG_MODULE_DECOMPRESS:
> 
>   WARNING: CPU: 0 PID: 224 at mm/highmem.c:623 kunmap_local_indexed+0x17c/0x184
>   Call trace:
>    kunmap_local_indexed from module_decompress+0x1ac/0x2d0
>    module_decompress from init_module_from_file+0xc8/0xe4
>    init_module_from_file from sys_finit_module+0x13c/0x304
>    sys_finit_module from ret_fast_syscall+0x0/0x54
>   ...
>   kernel BUG at mm/highmem.c:565!
>   PC is at __kmap_local_pfn_prot+0x164/0x168
> 
> Unmap the address returned by kmap_local_page(), as the xz and zstd
> paths do.
> 
> Fixes: 554694ba120b ("module: Replace kmap() with kmap_local_page()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Markus Rankl <markus.rankl@mesutronic.de>

Looks ok to me. I've queued the patch on modules-next.

-- 
Thanks,
Petr
