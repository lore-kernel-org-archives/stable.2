Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564920;
	b=fpf0vqQYJgXCDc/oNNc1RuoxwekZ3tiPD+fm/lFX93EMfUx6pQP6eJRqUNAqjFYZQahr
	 sLt20Q87K58W1n2xGXl+op4l1F6mtSfAd579QzQDhwKegvgOT5i3l4/YsoU1BkRIybtwc
	 rediB/n3mgTY7Y9RPbtP49GJrfILn7wKBaCDfvcOxtucZAU/YIp8Jze7FMpgn8D46QKuI
	 6kcYHAI6kdIqve5RTyupd/psXw4ZCHEDEUxGgUUpa+EOy2Yk4o13G8Q0eWg4zAkvH+6T9
	 Fk/qjUfj1fNcHlEp8Q1BMzr+kPFdVh+/5DFh6WezIU/LZpWNe7UIo4FAFs2Pjr74pRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=f4vBkeyqmxXWqzaBwi0Pq2x0zfaAXY3cPb4mL/PuQG8=;
	b=Gp7dVyqkxTWT5kKZjoeBxjesGNSQ6z1lZzepIzXfNm40WJK1pCIFqpoZ023Zbfwi8KFh
	 e6pb7sFKsX9AGA4r6LFXDCEP8vP4xTZt6wQ0czmMHpNVJsQa66FQWA+LjqpOA3FgV3vuw
	 aeQje8v/uyTZKFXJiRmBIAIN4MsHIkmREeX/mYM+qQpBo7uQqCA4/sQtPIXBlquoTqC3Y
	 1nE782ja4nAi7fZWAqQQuj2DyF8YGPO6PipSGC4o6tH+8T2CX380ntuL4sfd19rW59Miy
	 iLsSPlzXjCIf2oAiPp4hW7cspjxCBHOqxA9qY6dYOtYm+KpVnClpsISjnvHBFfMIT+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LJCpi151;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D3BE606A31D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 03:35:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D3BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LJCpi151
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso598597f8f.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:35:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797564917; x=1798169717; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f4vBkeyqmxXWqzaBwi0Pq2x0zfaAXY3cPb4mL/PuQG8=;
        b=LJCpi151jp0VWGsXOkCDQv/eE8Hd6RRHpa1zMVN6exoT/d6HJbx4DNLQpfLNV5yN1V
         j5ymNbYZwyEjimOyUcX7kMCFIkbQdxe16g+4jg9O20Cluc1DLXtw4LjfHpFm2tiDKVJt
         VJrBfjz9Rkr8l0TW6jXoCZJSvPUi9HYJ8xFWf7n8aHVBqV5b9pzQP+u+B3VKNoIN/HTn
         jOESIlwvoxdAYwXBbZnESl38BjvugHo8MudhLP90TizdqDJVpKcDGN++76NnexZfFP36
         CLLpeHujQXyhrD3j+4wzZts16r5sX2WkKHP8Dq1YtFDhvRBHTqRFjiA0jAw8BTOdfUyF
         4zcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564917; x=1798169717;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f4vBkeyqmxXWqzaBwi0Pq2x0zfaAXY3cPb4mL/PuQG8=;
        b=hq0EKVQbk+YxWKMer7egcaXPyX5EhXDDrEgclTK1HXIJpEXeyoULKIXYzT+6XlZ3in
         UCMh1mtztr8f8CgOjAT2kcu7F7PZxDdqHvzwVoSdqv9OgF9SH647/kktK3OzfW1BRXrU
         Xl9n13K7nEeYbfS2y6JECD41qnLVP6AwxW12e5nLDcXJAUEti1JcG/2ZhAI78N+DfPsT
         ZAx1w1dBnOh77u0Ku3csFYkgWb5ZIQBxLi7vOdfzwOI3GKj7gDijnmif6pqZPgB4C5BB
         FsKx1ZRoG9DOzKD3bgGWaQm5Fo1ZZm3quuEVxGXpBuBQJZzrRGPgNkFHsk03fIG78p6y
         +t9A==
X-Gm-Message-State: AB4q+uHSmNYHf4lS9d6bpWwMy3ygN1pvtCwVbAIPaglXikcIB3JGqZiH
	j68NNjakTFoh9Nvz48ijewlriO2ubh908ksKJnZnbc3N6pWlsyf40moMu6Xzf3X2o0Q=
X-Gm-Gg: AZFdTZdgo2C+566BeNWuo3vMtdo/6EQPSbIYj26f6SRO2T8aMtRHf2EDEYobLRqL8lk
	B4AQCchwpn2u1Y2BC9WuE9uuVMsxVil+R2MrkujWTbCB8cIZtqrfpGUvRMZOTwZ0MIqvuHlSUi0
	3y9Palzu4zOKwzkR+o10JwispsU1sJId8eQsiFvsShTrkOpboFvr0xwRFwLcHvX4SHlRlpkF1L1
	weuVBFnsCOH04ATJTQf0Afq4bQgm01f99BqfwMThcR9+XN4s5qR6YDOw9t/iDJ5n0PLMyTLEMYH
	5fB4e3BR9zAknOTc+RUf96KqfjP5OfBp7SM0vyJCRbrKMvubrl5deNm7B3du3hdosJZE1iXf+Bp
	ZRwxuyo5VIc6ITSsscQmjydscpdBGbhLhR3pb7az12+qQobo+o4AE3LGzbWV4s2nh4tbprFtPF4
	cEVcFWT5jK8XA0G/tHS/rKjnIdDOpDy4zeVrItxUu3E2dgV5RlBq7JKtXJzIIomIHGN9TIEYXk/
	RaFjnk9osF2QoYzKEOna4Wke5QrV4wihiJToErx7neuYqT/JoAMldMGn0zX/Cb7NAvUPfphkIx3
	41eKbmx7qYeVyRfmrcfjrquI/9dyDNGlQgPmsmqdEBYRXyk9rq4oY31jEe7wRpqWfrm2hAkk2jg
	mzfgyB2CVM4OKr7jirFSexI1v6FKOrhXJ++cDsow=
X-Received: by 2002:a05:600c:5395:b0:4bd:848b:553c with SMTP id 5b1f17b1804b1-4bd9e0b42c7mr68592885e9.8.1797564917509;
        Thu, 17 Dec 2026 19:35:17 -0800 (PST)
Received: from u94a (114-140-112-199.adsl.fetnet.net. [114.140.112.199])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98db5590bsm764155a91.4.2026.12.17.19.35.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:35:16 -0800 (PST)
Date: Fri, 18 Dec 2026 11:35:08 +0800
From: Shung-Hsi Yu <shung-hsi.yu@suse.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev, 
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org, akpm@linux-foundation.org, 
	linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org, 
	lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com, 
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org, hargar@microsoft.com, 
	broonie@kernel.org, achill@achill.org, sr@sladewatkins.com
Subject: Re: [PATCH 7.3 0000/1124] 7.3.10-rc1 review
Message-ID: <aySpeKMo-nG5EtVA@u94a>
References: <20261216145342.712504757@linuxfoundation.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>

On Wed, Dec 16, 2026 at 03:35:41PM +0100, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.10 release.
> There are 1124 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:41 +0000.
> Anything received after that time might be too late.

test_progs, test_progs-no_alu32, test_progs-cpuv4, test_maps, test_verifier
in BPF selftests all passes[1] on x86_64.

Tested-by: Shung-Hsi Yu <shung-hsi.yu@suse.com>

1: https://github.com/shunghsiyu/libbpf/actions/runs/50166282616/job/154702246543
