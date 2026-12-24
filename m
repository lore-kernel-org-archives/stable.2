Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119956;
	b=uZSouN1/DXuSRkrrngSGj34EHINezNyEX5TwyGg/FAdPeUvwN1O3V4nJi9bVPo6LIgBs
	 2DktFBJ8T6clPi4T+DPHUu8G0GaOqDskvdEMz73+O5RFjB/jQ8CAEnWLSc3n6lydRGlev
	 FpmSm8jXm1YQJcRpOJWZSFFbWozgZlZGRzfWAO0U4Hdy+KkVLIC4xaJLBf+h3DeiXTCVJ
	 e/2fc9XR+D9n1Dz2Ry5cg7DqwPu0PBG9ewLbV1qm+Wc8kuOf3dQNa3uqGAoL8p10rI4YJ
	 iECawhvOFR6I/RorYyDVtVXWvx25slg4fkkzIYdHtQ3ftZd8ygVDNyiDQMI/Rzv8Tmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RGkbEToTv5dvQRSXKwnPkceGh43WHP+sdhtgcGa0L+4=;
	b=VWjoE05ca2Cu7eg9OsLjCKwLD3x7v/GR82sJihZzR/kLL4B27YIZrQotqq90YjFCsW+4
	 SfXGDewIFV1y64lPTWrspz6isjPsT+iE7bYyoZEOuTmDpNaORxWwbyzFXUSOMR32+3JXE
	 46E80+eSnRLvMRaM2swzfPC6BhMPq2a65FxUwDVrqYjMawx6CHU1sQ7yRWuDUbyPa4tMf
	 g3d3oXdKdzzUZ31cFWYF1fj44thDCYJmgOAAblCDmBkNucmSYxffj70UwS8sSSCImKSAX
	 DDJRIkPZAlHnoEPLlBAw0tuXGJbSIE5a/qCAqxtG06Yjj9f9CGFnaP+oJCpSf5fDvpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rOyHn1FT;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A5E7606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 13:45:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A5E7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rOyHn1FT
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so22286955e9.0
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 05:45:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798119954; x=1798724754; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RGkbEToTv5dvQRSXKwnPkceGh43WHP+sdhtgcGa0L+4=;
        b=rOyHn1FTMqnlvQjzt9QniQte46rjdbl15vVcioBVxGg+R27nCUO5FRVFMlTIrFXX65
         I/xlJY6G7f5Nd2KYFqzQ2nBDuBbkSDg4xrtIfQbwg3JOAXbdF6O3u6zNTsdXguhOnxZ0
         lfT+2OodIPSnfqBNKxrvk9C1a1lsGZkD0RA65YcoUIVo3165Ab6VBtmX29ccoV2WlOyv
         /O+mo8s1DsJc5lCH5RBiy6HCyNU4MZ+cgxiPtGB0q4eb46JTzilu5qv6odj/SeyU4twf
         aJo8X19haR9HTrf7ATqNLEuJQiHRdhRjXbAAcc2fE6G3ewj/R4hu0irRgWR0pFWEC/m1
         B+Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798119954; x=1798724754;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RGkbEToTv5dvQRSXKwnPkceGh43WHP+sdhtgcGa0L+4=;
        b=rHfhiebH1P5KXKPbqKKWO+zJ8e8Yo4GjzbQifxfewyzCftkTOSIHvVhdQedQQp0kdF
         p3TTKxEqB9OGHdjHryd2IyiknmRj2sRO1M2B69jrWtSonkirkwmw5K4+FszKvFpzUtGo
         7HRdAFjrvGwke+IRM4bzVqaxJUjyf8jmtDRWWyEuQOgM4sRtbmxx5nJSxAPYRgIxXyIi
         vkRajxLYfs9l0Min1HT+UiRWq+iNBNyw8MsNaLiD7HJNEUzfg11qkzCAXZf7uvQ1Io18
         yZK+oynvxWngnDuUtL4Ecl/yYLqdbMp6YG7kf+HPP+/aI9RV6xkQ4we9rVNqXTT9bJfX
         MoSg==
X-Forwarded-Encrypted: i=1; AL+hErHa10GbuW+NMqBNTYpfaAjhYrT7oSsWMPNI4H9lm4zFtXcRGSb2pVHfLtJguLIgZUizanIjYro=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGIxjEFMVLZ0QLIq960DBrpFwLJ7nj2Ffs0GVnAoTZpg12zmUi
	bnZJKpk5TyQm+JA4Y6Z5ye1UqQR7hb/YubqP9cNMZ6fBchQN1uPMXvsY
X-Gm-Gg: AZFdTZfh4xj75m9NErYEgfxX3rIfugOuGuVMpoHEFJaLf5P8Du1TUQoz5olGmUkydhA
	HXHytbAABIL1Etjok7RP+wICfclxQz7pB9xqfJhQHZikhwmGclK8w797p/S/01+kEeimJj3gyQ6
	YYygDHL1bZ2SOWPbQdr9vHhhSmkQWN3rULr01EjFOtfp8GoD/oT58I0q5EnwThPIjM571z2jj2T
	sCPFAYNR2Beor733/gLT5pxBrRLTLUaLPvu9ZrlPn3QoCrFdw3ZVPG612LfprUtp8mGvSJ5CzoO
	UfcsQkSBxYBczC3dX8LLW6QSmWqqAxiVxI2D7qeG7MQViNO9leb5mGZBZW7E91LkZZyrp5/Um6n
	wATv8OlF8cBjmDJ8/GnHIQIE/4EHA76ypMAyRqRIfw6GaeiqaHIHv2D76YjMztyg2rjmMt8TgeI
	b7sptxiqi1DXs94wzlqZxLTjiiMmP8jAo1CtGQQwI9YPxDWRGUrlBwkIPrsjvL9vH3/SUnewwBZ
	DYBGKdK1eVLoxfm+NTgCMuQvopY0YrKSdrH10KJm5DuUErYU/BMJK7a0gcz6WFNhq3XbzKNT6au
	2m15pGQC9aYDO8EOoT11pX0U5ndj4P62ZHfzgi1zNLl7QFsVDeGwAZPFoiX4yonFZnaZLJcdc++
	ijmagvyb7JQFRNJVU/W3sg/8r1i8aaQsMVzMMZEKFi7Q/OtzevQ==
X-Received: by 2002:a05:600c:4ecc:b0:4bd:b9c9:557 with SMTP id 5b1f17b1804b1-4bdcf8d71damr167290515e9.23.1798119953536;
        Thu, 24 Dec 2026 05:45:53 -0800 (PST)
Received: from ?IPV6:2a02:a03f:a75e:9a00:2a5e:b8f5:bf1c:cb27? ([2a02:a03f:a75e:9a00:2a5e:b8f5:bf1c:cb27])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm429378095e9.14.2026.12.24.05.45.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 05:45:53 -0800 (PST)
Message-ID: <ad13570e-f560-4312-ab80-135707daa7b9@gmail.com>
Date: Thu, 24 Dec 2026 14:45:52 +0100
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
Subject: Re: [PATCH net 1/2] ipv6: ioam6: fix entries missing from namespace
 and schema dumps
To: Luciano Nery <luciano@lucianonery.dev>, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Cc: andrea.mayer@uniroma2.it, willemb@google.com, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261224103316.1996102-1-luciano@lucianonery.dev>
 <20261224103316.1996102-2-luciano@lucianonery.dev>
Content-Language: en-US
From: Justin Iurman <justin.iurman@gmail.com>
In-Reply-To: <20261224103316.1996102-2-luciano@lucianonery.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/24/26 11:33, Luciano Nery wrote:
> ioam6_genl_dumpns() and ioam6_genl_dumpsc() take the next entry from the
> hash table walk before they know that it fits in the skb. When it does
> not fit, the walk has already moved past it, so the next call continues
> with the entry after it. One entry is lost at every skb boundary, and the
> dump still reports success.
> 
> Peek at the entry instead, and only advance the walk once the entry is in
> the skb.
> 
> Also return -EMSGSIZE when genlmsg_put() fails, as that only means that
> the skb is full. The current -ENOMEM ends the whole dump with an error.
> 
> The bug was found with the help of an AI coding assistant, which also
> helped write the fix. More exactly, I used an Opus 5.6 orchestrator with
> Mythos 5.2 subagents.
> 
> It was validated on an unmodified kernel in QEMU, with a script that
> adds entries over generic netlink in a new network namespace, dumps them
> and compares the IDs:
> 
>    entries                 receive buffer   dumped before   after
>    1500 namespaces         32 KB            1499            1500
>    1500 namespaces         4 KB             146, -ENOMEM    1500
>    100 1020-byte schemas   32 KB            97              100
>    100 1020-byte schemas   8 KB             88              100
> 
> Fixes: 8c6f6fa67726 ("ipv6: ioam: IOAM Generic Netlink API")
> Cc: stable@vger.kernel.org
> Signed-off-by: Luciano Nery <luciano@lucianonery.dev>

Reviewed-by: Justin Iurman <justin.iurman@gmail.com>

You beat me to it, had this one in my queue for a few weeks. Thanks!
