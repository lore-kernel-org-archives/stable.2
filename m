Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636227;
	b=0PrgZvgGPXh3FBkx8boaD8Rw2Jg4B239apoFzpGBUiSzn79dwN8/zN9IeXKVRMfv6kA9
	 4VkIImatC5P6VvN2FNa4s+qBHW7z1DNejo3NuPSxo9hkv0jBggHdDkMQ0oJSlJjQmA650
	 KMNISFzS3ErB3zbkpuBQANpAjsYzwwXEjFBCmI4y3vlrEBl4VsStHzArKDRBl5GMny3Z5
	 DJN8fA9TviOWRSvWjzi3wDOgEo91K+UnjkpfpgRH/BfHPCn1+iQ+a+yzZfWyn/7xcNIbg
	 0HTcB0mElfgFjs20xFD3wDMGB8nfowRzy2AVtAmmhnVg0Jc8yu3Q5deIFAJcAF8ugWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=MFSJmgzlilS301Lws5+nJd2DxqT5Rrt5+d8yy6+Fl3c=;
	b=u0Tylhfdpc1gcOGGOVyG3IJEgFqsW77j8Jda4Yg/3sLA7l1I5kujQe7RiTxTlzzLObEn
	 wCXVC5yF0k1Dx2JWMp/BcCWCoCI1MmRkeO/7kd+QiyjyC4aN3+AkIHWoDUO0R/VChlQ9n
	 LOHePsj5GtBspk/eSfXZcta+zzvvxzyT2qB8MjOBtV9ZRLGMUaF/W1jQYd+ffDnxnrGLK
	 jOfDPEP1onah/LV9JIpwOUGSNNdN9FsMGREsJ3eHO6/5Rm8eOUT94vRVQAfbbnDpo7flZ
	 TucdUGD2va+e5eEKiF5n/p4xfdGcHiX0P8OfKx/Z6UMvJ90hvI+O36HP9/KsF2shYAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gByaD0yl;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B816606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 09:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B816606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gByaD0yl
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1878461f8f.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 01:37:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796636225; x=1797241025; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MFSJmgzlilS301Lws5+nJd2DxqT5Rrt5+d8yy6+Fl3c=;
        b=gByaD0ylWrFCRr3upPK5tiM+gl6CzpXVbDqEyOiK2nGiEMEctJBiCkjoMvTTYxKCn9
         id0kOSkHXklPLOdBS5C2NdziGSSI6GpapYB9j+b+OiTZXQvJWGczlFfO5547/vjox3S6
         9+P052ZU3+c0th2OI3cq+rBwgPACgHM5PLjUdhDmct09wDg9DMwUeVXmm2JAUQk7Xmcr
         xDCnnvTRDWdhsIudS0OebJli82qKKWf6y3A+559M7bzUr2Qf33HNh0gho/NPYiIILgR5
         7nWlykMUbKVgvCwjkHLR/bq22KMgCO9d/5xV+Gz49FxvGZPyG8fyHuBkfo9r5rCWOFHG
         QcOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796636225; x=1797241025;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MFSJmgzlilS301Lws5+nJd2DxqT5Rrt5+d8yy6+Fl3c=;
        b=xJYloOIqLVpqjTosiQ1QkvhSmnh2EsfnSoSBdEnQ91cnFAxuhxF3K/wnvBCODJYWWQ
         bv/jj+09oLqpPnG9bR7Z2bL59kNEMcFnAnIgBlVvNcsHgVG3r93nZet7Cf6eCXp7FEVN
         2RkkTDAOtbFbkz3LSE9NKm+ajQo/aHlWhUO8NiB0AoPgmAX4grbnM2eRinMHCVPPeS1/
         0v0aLpk1Xn9Kxdy0wwffIJkv8ro6oFy9fDuvn5LmTYovL/5HNOF4yTwJkN7rvg/Spdf3
         N7B3rAM9XdW+BUq0BO6boCBkZMYnc/fRXTDHJKMMlsoSAc8jw51sGp8otqtShAFGzLIH
         6XwQ==
X-Forwarded-Encrypted: i=1; AL+hErHtWX49Hm3eoqX14Tsxl+ThoVdyPq8QtkQZ72r+UMkY9dOhyrZKPbGj9c0Pimt/uFfXznXTTaU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3TjNVuozLgSLSIuEZqM/5vZbCy5SfF9U/p9F7wAbA14SioBXr
	1Rdnhbb2+A5d8LLKE9Xu48P30YrcmrjflVpLwQApn9MikgsGiMw0fmm+YSi4VUtvpO8=
X-Gm-Gg: AZFdTZcG7wg8lrFFBlG3/RStQO32cJJXj3PiTtG3ifrJHhcEyt2HPrusgnoUWgeXGDd
	EwZ9IRoKYjm6y0I6d/GcMA4pfyQKjUkWeaX45KVbVnrg72Hr/2K8zj0KFDRHZrkcloWg2LNAkde
	3++gXrzvdiWPhAau45EnjiO/HU91OsPR+Tolw30D/59Re+DlReBFhbCHfvYpD33gBovw8dJrNFF
	IwARa2jhXvLzIG+2E97ODkxqAqaNjePoybIZS8MLZTr3QvOAkoM0ZKV+wXmbRpK8J7wKs8ZvgN+
	bb9ynhB8e+PTzvEwR4ebvlIf4BCbliivJkKeyp/xoTuz0eYEyT6lBvzcLlAAiTNZmhFj5+dyv/v
	6QPA85e8nmWk+nVsgKyqCKWzqshofLAzk+QAN2Vi58Ek/LK6OEpsSwkx+t/0PYDIl++2jWHTep8
	iw4VnCeRszugHea1IQvwCsh7oFa8dpuE3K2/ByCQeqMg3T6WllZz97ONYPQf2503MkhcXLsNHEU
	c/QGyluphsjt/movTmv/VKT4favfZG2n4U9Ho4G13W06L7hgt173gvd9pnT17WbvTdftr1aHNAe
	NdHQSCiG6ztLDgjbrAfOZmlNgnG6+Kv0JOztnwI7gUbyD2xK933v
X-Received: by 2002:a05:6000:2313:b0:4a7:ed95:7c9f with SMTP id ffacd0b85a97d-4d1e909a62bmr17522345f8f.22.1796636225085;
        Mon, 07 Dec 2026 01:37:05 -0800 (PST)
Received: from [192.168.0.20] (nborisov.ddns.nbis.net. [85.187.216.251])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm24970049f8f.41.2026.12.07.01.37.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 01:37:04 -0800 (PST)
Message-ID: <56acde72-5432-463a-ac88-e8ccb9630c2a@suse.com>
Date: Mon, 7 Dec 2026 11:37:03 +0200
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
Cc: "kees@kernel.org" <kees@kernel.org>, "mingo@kernel.org"
 <mingo@kernel.org>, "gregkh@linuxfoundation.org"
 <gregkh@linuxfoundation.org>, "Annapurve, Vishal" <vannapurve@google.com>,
 "suzuki.poulose@arm.com" <suzuki.poulose@arm.com>,
 "naveen@kernel.org" <naveen@kernel.org>, "arnd@arndb.de" <arnd@arndb.de>,
 "mpe@ellerman.id.au" <mpe@ellerman.id.au>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>
References: <20261130120003.136771-1-nik.borisov@suse.com>
 <72e1cc61ffc87dbae62a56681803af0b6c1ccc4a.camel@intel.com>
From: Nikolay Borisov <nik.borisov@suse.com>
Content-Language: en-US
Autocrypt: addr=nik.borisov@suse.com; keydata=
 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
In-Reply-To: <72e1cc61ffc87dbae62a56681803af0b6c1ccc4a.camel@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 4.12.26 г. 1:08 ч., Edgecombe, Rick P wrote:
<snip>

> 
> At a high level the history of /dev/mem, is that various issues were found. To
> prevent breaking userspace they were fixed behind optional Kconfig options,
> which became kind of the default config over time. Right? Now another issue was
> found with the BIOS range and mmap(). The proposal here is to remove the
> /dev/mem altogether for coco VMs, in a potentially backward incompatible way
> (offline Nikolay suggested this is not likely. I can see it). But this makes
> coco special mandated behavior, removes possibly working cases, and doesn't fix
> the issue for non-coco VMs.
> 
> Why not fix the mmap issue in the same way as the other /dev/mem lockdowns?
> 

Actually, the issue being fixed with this patch applies only to CoCo so 
I don't see what non-coco problems are being left on the table?


>><snip>
