Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608604;
	b=rHIzfXYHg2zX9gtu0J9hPcwwUlGl0GfdSnL9L5Q0FflRA3xrgpHZvvmlOYVpRMGiW6JW
	 GLdOIb2NaAoJGpGxvFvrMdLLN1LdSVjliDb0uRgone254c3iinx84Lsh0hnvT+ajzvdzT
	 tXjQYJMlwYA8y8qm4VGeVsGVP/sJPnPL3LwcHRsnGBhZlLgIKkhFXACwjYYjNXGh6xZ/h
	 +9HrZ3hpVz8+MY5vK/ykH0cgkm+uQJDsuDtUSRA1at6eY6VK4uG1Md0HRBgxH536VqyqB
	 xZXh0jhZGDgOyfY11izmHlIvvb6KX8RC3nBGWYMZe2zKU8662bkHw1jxzpnA1tqpdOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VmwqMXE7IifR2pl5fOCpBNRUhuMv5UEEy91DgJ+xUSA=;
	b=ZHyDxHMUaUVM98ewFNFt20Nh7oT2tVEsz7S8P9+aaq4Q/h6In/NDnDbL639va8NZ+H1X
	 vFvprumRLqTuPrXkq1Zzt8by9WWVG4v97dWPgPqMnaIfGOojZBnwjWHNQ21Kl7D9cDEVB
	 AkhrpP7C/o0UTg/XmGW+SC3IpVM38hiaL+zDLrqBuaIr7ztAog33JyIPZKtzTKSTLcRl7
	 0JEHKEsKEIdiRLRw1ryYL7oF4UeBg5FJ1Ih5gNH0JJ7d1Xjll5Lp5WKE+oMn0neChVw2P
	 ZKuYn3cB7oEifYDIT3kIaJ5rkyaQCv6DnH8/Z8GM7ScgDT6i3uSD89G4uCDxUND0+Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=BCNmTf4O;
	arc=none smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C4FF606A32E
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 15:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C4FF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=BCNmTf4O
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-4d3dc583029so1263846fac.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 07:43:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797608603; x=1798213403; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VmwqMXE7IifR2pl5fOCpBNRUhuMv5UEEy91DgJ+xUSA=;
        b=BCNmTf4OraIgcb73DmI7w5fhaMnQhHN9uvhfZHpkQRyoMKABC0LSE9kT/e7i0utyD9
         gyn+jXJ24Le8+NcCupUw1qBlVK8nhcugClGCb2mFLVv41H5Ldr3Ax755Gz8+VXrGChlz
         DyJcZ7b9SKN05psJ69BuQP1Hhw4UUBI5v5gxNgSZJTn85HqOA/LAzLmhhjb37NL+91AE
         8Js/Fkw3DwG50023TxwwFc4e58l9Z2JH1BkyZRKin3Tw07CRmxpJ0p9+g4gUpiiyP3K6
         d4E64VRa3tFVAeKa82fsL8E2xcUqWsR3Oc4njXzUR4NXygVx66tFJ6strTNtB9hBRe40
         WOxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608603; x=1798213403;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VmwqMXE7IifR2pl5fOCpBNRUhuMv5UEEy91DgJ+xUSA=;
        b=vNc9fFvLHYX4aSQkQDOUsv36pC6FEP+nv2WssIurQxLZH4tsbDTVgWmVrWAAP7cN11
         4/xwcGZZvv9qyDaOMn1adRx35dU0H6yoao0Xo8oKdW2uBP9ciCLyEzUinMDSbKTiY7MB
         1YyEcOJ3zpfSkbJeE57pA/v4xvq4mS0fFtayWAGIfDTYma/v584a4G+FX/J0TWGEvL+k
         KL8Ljty08mnKtJz1QSod37TvyJfDIe8JxNV0LYoqTNbYqUqW3tOVoCWb0439z6+yF61v
         AJpbq6EfgxPCkNomdTlLdryjCKQqE4C6SxKORKbkT4pgaib0txhuf3bCOFOQhPP+UiA4
         zhuQ==
X-Forwarded-Encrypted: i=1; AL+hErHuvG0m/e+iTqFIKBYtoFhp2gsXePqa9TKeLAfOdITukE6+oTQloz8IFSWnlK8WeUNbTpbzfM4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYPzaIFdCK89XX00BHVuuBYWKm/+sIYyTfSyz6OnykFVsWxt6/
	E7g0JQIBPNUd88BOhFUCLcRwbSJkxxZdOtyIsr/xjz+gkOP++LwIXW2OtlknR7WG/Ak=
X-Gm-Gg: AZFdTZe3r9XqKXKwXhZ/jnEIzwqJPEXKGio8Js2nzAlO3+Dgk1IaQhq8PbXBAGzoWxa
	lu0rBT82JWfRRhw8CrXC50hyCKfO2YjsHzxD9RF179fZLwzW9ilDIt2FjmXlJg8B0rQy0K+7ZXK
	bORtto9vthyRgwDfb7OjrJjXw2heUq+cUy2tQ1MfacZgE+0Eczqb1/XiHWjjH61j9U/J+159Nh0
	zqmn6HW7sBHZnaxFtfVCt8s1yYECjfZ8fA4L/qqwFVa+8mfja4KxPLzCZ9a+AzIGVF5bwm32/jA
	zd7M4nyvUJuJPHxZX2rvEikb9fo2rikGAhOfHXBNwEdTXaYCC+M6dN0+B2285POf/1kB4pVZbT4
	P8i4KguaceYYPaWLn6BOB527zr6LywUyC9sUO3qE0CIvikGWm3nJJ8Vl2rjyL1yeMWrsVGKSgkF
	3s/ZzWJFulExA2an5vWB6OF+11HH+q32uSyhBVycSqxRgViis91NMaNggsXytTY3PJqvWehgvnt
	NUA6oj9IT1VhXeEF1SB9cRsPXOaSxif+4Rd3qSCHJrl+9eltjplnH1yJKl8piUCrlwLYdR/PvLN
	uES669BtYjdHkmz382a5EmiwUCZWGp+K8Z0u0x5aqX30bBFJ+6xJg3nndQY26i+ahjasOq4hfAC
	xAkSZJ/ukAv0c8ZfsFx/9lSPo4PeLHq3nWv2K+lPzgng79zvqOV5+p1D/Bk11f8XcbGWI
X-Received: by 2002:a05:6808:3082:b0:4c4:c7cc:f8ee with SMTP id 5614622812f47-5827266c0e5mr3780226b6e.13.1797608603532;
        Fri, 18 Dec 2026 07:43:23 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043d496c0sm8732886b6e.7.2026.12.18.07.43.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 07:43:22 -0800 (PST)
Message-ID: <bb4e86fb-4c78-4087-a6a7-915e0c44f1cc@kernel.dk>
Date: Fri, 18 Dec 2026 08:43:20 -0700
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
Subject: Re: [PATCH v2] block: don't take i_rwsem in blkdev_llseek()
To: =?UTF-8?B?RnLDqWTDqXJpYyBOYXNz?= <frederic.nass@clyso.com>,
 Bart Van Assche <bvanassche@acm.org>
Cc: linux-block@vger.kernel.org, Ming Lei <tom.leiming@gmail.com>,
 "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>,
 Luis Chamberlain <mcgrof@kernel.org>, Tal Zussman <tz2294@columbia.edu>,
 Ng Tian Xun <luckilystar08@gmail.com>, =?UTF-8?Q?Th=C3=A9ophile_Bastian?=
 <contact@tobast.fr>, Ilya Dryomov <idryomov@gmail.com>,
 ceph-devel@vger.kernel.org, regressions@lists.linux.dev,
 stable@vger.kernel.org
References: <20261218150519.74965-1-frederic.nass@clyso.com>
 <964d3499-8657-4a7c-a7f5-f6e7abab8ae3@acm.org>
 <CAFgQXt-ANmQ+1iToE_xsmVGx_mTHqX+c8-hSFfFUA2VX5M+NBQ@mail.gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <CAFgQXt-ANmQ+1iToE_xsmVGx_mTHqX+c8-hSFfFUA2VX5M+NBQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/18/26 8:35 AM, Fr?d?ric Nass wrote:
> On Fri, Dec 18, 2026 at 07:20:58AM -0800, Bart Van Assche wrote:
>> According to Documentation/process/handling-regressions.rst, Closes:
>> is preferred over Link: for a regression report that the patch resolves
>> completely (though regzbot currently treats both equivalently).
> 
> You are right, that one should have been a second Closes:. Thanks for
> the review.
> 
> Jens, if you take this version, could you change that Link: to Closes:
> when applying? Otherwise I will fix it in a v3, with Bart's tag added.

Done, and I also axed whatever LLM blurb you had at the end, please stop
adding that, it's useless noise.

-- 
Jens Axboe
