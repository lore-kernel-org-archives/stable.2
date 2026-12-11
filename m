Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796968339;
	b=IzGL0WHxabqfjdAP3zz5vLrLmE5EYmQiFLnh6aIiD8VxEGAIJ0qvcmSFs/xgWTyx/78N
	 ooTVfBVatUmsNUq05/MZXvYSO+xP1blgwzVZG29UyZfAP0OQ82aCoDensgp5QlwzOSxEo
	 1zdigONJ73r7+gZ6UJo2uZmSiJH/eczzA+0M4Ufx/m7NRefzp4CXDGu5GpcCxSJCnnyKm
	 isQPXcwGXEQn/Gy0fU7CAPJHEjBkkeABpF0XNeOc6m2M7Kjtb0qlwU99KI/E0hARZBiY1
	 aKveXk9TgyiEvjxnPQyj+uJsQfDAEDbQeImONZm0FGhz0f1hB4AeGgmkiQCPmVEO8Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jApccuAtszb8bRdsY2cKNey0uyzyRN9tcprsGiJzWHs=;
	b=ou6nPCJv3HFW5S+uSrhP4+8U7uShImKnROyNbX7xN8My/H+YMCeRVl7QIXvZ+1NAfvB6
	 Sq5z+C78OImF90TFnYMe6acTpSpnuOFp9P0VSId5KlrD6BTgVYxGK8tWREqWvSu1xP5va
	 MO1Oxw3xS1IActXfOBBgCwN13SG4t0blZv3NozmSROLOoryIKt4RzYEjD1Q+b46vrR5T1
	 fQKmInPCHKuUv66RmsXb52zCGCx6PzX1JX1rQhPOh8tHvqvrphfRKvxIedDuYMWgzVypb
	 virVestTPR6PJU6+2uT5l0vyipLiCohswu5+Gn8QaPnByYARNYpkAv/kjK2TeeoMcnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WT/vvP+A";
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41668606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 05:52:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41668606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WT/vvP+A
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a2761c69fbso495695c88.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 21:52:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796968338; x=1797573138; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jApccuAtszb8bRdsY2cKNey0uyzyRN9tcprsGiJzWHs=;
        b=WT/vvP+AjWoPPPzMZXgLeYA32Wn71tQzikmVULxw/glUrfsl9e1QETNuHtfNFibrMh
         NTxqw5QZBXm0pigJYdRsIXFVqja/x8HPA1zv18Ocva9Ywnndr7supVXqSjs9lpdo7mAx
         f9TQ36YjBrveH/92oCIKpH+akOoAYRLoSH5s+d9MP4mGSswdiYQcYZj+X30tF6i6nR2q
         OV0UHHrAf4ljor14JC4q+zBugyEv6hrXoIbdE4vAvR45UfMxLsBipnHy66BYrJa1v6p2
         m1RUwSvpIiSZFvCQrgvY476GKFaqUCKvtGZUDStSefK/qflpEW/qarYhDYDSmA5pYxus
         0iyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796968338; x=1797573138;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jApccuAtszb8bRdsY2cKNey0uyzyRN9tcprsGiJzWHs=;
        b=EDkUu6oziuDJyZ8RcF1tyTa+Hdn71lTykS8oLVosGgoeHBaziswCot12QoO3/OnF33
         iNAxXHFwE2oueqaFnFBKJLvOi3RWuOZwmK338EcwujQu6cRjrnvGGRe5v/5AOvR1YWXM
         ZoejO3U2QEaTVj414mBJNvpgAopOQMC60aa4SAydjRwoSb3iH2ORjkmyCpi28TuOnGSv
         o7bveOY+TlIS8jR6EO1gPOGS0B7QUToH2NAWac+0FE0+TzIrhoShyaEi0tg5kk2t94pb
         vFe9T/7Ve4Lsr840uyrQz290OJRgacyLfCc77i2OUMONlg/zZdCrcTWEHvuy1ZvqMYhX
         puAg==
X-Forwarded-Encrypted: i=1; AL+hErE+/+kNsjpLUQNzv79DB9quxK1Jf8CIBUEPQXFUuEP4vmVK/diFNjkgHx5Nxp2i6HBDXB277N0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFd9lUcijjI205iE7GYnrgckEBZBmXziaNMeegGJKC/hJHGI97R
	r9p4afCiGaTbqMu0VRLpj6zeFVnF+q5XDSl2/pjxPbL9quxoJu6rBF/b
X-Gm-Gg: AZFdTZfJfTD4n632tCeCaRWvfpzNg7LbPndEsgbe6oMipjnIedPBhSeDXVSazhQrViL
	fN1Ml0So1afy9zL2vMGgFxF2rBZpNEFk+Pc5CM/8Q6Mq3XyP9lBM7vGu9vmMe6/GU7SnJhcm+Ko
	e0jM6RrhzHbdXIBCBJqPeBEdAS6Ex6nuD4n1l7E79LEf1DfTrMlREtM+7rxsmpXlevRLgFVfZRB
	ZkWuA7XHX6M8AnEsxqKafwi0D/Kn+Ep3JQC9L/NUrFxws7sy+fCGT+Ll5JX90KxEDk5WnrYFtXo
	19jvOyNVw75HssweSnahttE6yHaRVjrcjsYtsiZIL61EZyZmVF5Du0mdIkhwWU1Y+DyX1fmetOP
	1PXdkps7Uo4DraKaNBbN8nSR84o88+R/tyqGLeBXQg6HuVNXAXle9ERJ9WfTsuZi75tMPlNpFnF
	MkJ8FpBQ5rcWcI57LoTS3yddR9T5JqXhcqhyDynWJhtZJLVQdXgMr8HxUDCXkgC7fdJC/LlcZDL
	NjzlmeW5simGhzYCLQ6uX2fU/UrWT68Bu0yx4vu9/SdwOkd81TfBKfPbOJzinLeoaMdh3CZegMb
	RyuIqMOazcC/TsOoNsiLT3B+9lJL4MlnRRpVODg0m9tn3egFnM+fEgA=
X-Received: by 2002:a05:7300:640a:b0:386:119b:731c with SMTP id 5a478bee46e88-389e369e73cmr1638509eec.35.1796968338272;
        Thu, 10 Dec 2026 21:52:18 -0800 (PST)
Received: from localhost ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e776a346sm2418401eec.14.2026.12.10.21.52.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:52:17 -0800 (PST)
Date: Fri, 11 Dec 2026 14:52:14 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: ernest.borowski.git@proton.me
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Baolin Liu <liubaolin12138@163.com>, ntfs@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH 5/5] ntfs: keep the old compression block until the new
 one is in place
Message-ID: <axuPjhwroYAeYTBy@hyunchul-PC02>
References: <20261210-b4-ntfs-compress-fix-v1-0-e47c6b90a93d@proton.me>
 <20261210-b4-ntfs-compress-fix-v1-5-e47c6b90a93d@proton.me>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261210-b4-ntfs-compress-fix-v1-5-e47c6b90a93d@proton.me>

Hi Ernest,

> +
> +	old_count = ni->runlist.count;
> +	old_rl = kvmemdup(ni->runlist.rl, old_count * sizeof(*old_rl),
> +			  GFP_NOFS);
> +	if (!old_rl) {
> +		err = -ENOMEM;
> +		goto unlock;
> +	}
> +
> +	for (cnt = 0; ni->runlist.rl[cnt].length; cnt++)
> +		;
> +	rl = ntfs_rl_punch_hole(ni->runlist.rl, cnt + 1, vcn, len, &punch_rl,
> +				&new_count);

Could you introduce a variant of ntfs_rl_punch_hole that leaves the input
to the caller? This would eliminate the need to duplicate ni->runlist as
old_rl by kvmemdup(). 

The cnt loop can also be dropped, because ntfs_rl_punch_hole() validate
it, and this function reuse old_count to restore runlist.

And we can extract this into a helper and use the helper in
ntfs_non_resident_attr_punch_hole().

-- 
Thanks,
Hyunchul
