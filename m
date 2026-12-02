Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245011;
	b=M6y9qnam1iW0oQ0Rza0QiUaqIK61fQQ3zcG3h1NemDK3mKiKjFEZvD8wF29hxuUYhZSs
	 HyWRRoAPdvhQtklW+v1FbW+UzZ0EzGLjvksws5VnAFT5Lr/ADJS3t7zgYFDa8nttJL1Mx
	 fOLCEvqCpUIpmsjKelgGszlWmh6rueQbNRHKtyj+w2ySvjRC3V5WcDFZCr4teOaheAykZ
	 xM3IBAel85ivnasosqjyCoxzsnpSywCmAUGKziG7lr4FM5FfG/n9Cgz8F6HqVW1kyIlX1
	 ArfriSCQZ8NoLmU6c1hvXeTKLkIaio35jm0AbTGnLu6sz4aW/TfX2w4HWvLaDMjAuyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8SIcXLvns6rGhSotsiLZCn2QpT066Ez1geT7Xyn9ebc=;
	b=q/BX/92EDrL7Q6xd5jPhvYHeajAfGrN3iMeFkeb45ee7QNDd1vI4e3G7ARjOMSCyLsWF
	 /EH4tMzQp4Q4DhLdyzFZlSkXpSbAKl75Six6aceIDnCK+pYOiedoXLsrAt1oNssSKb37q
	 RWEczevEl+9bZyEbQfDRPw9tVEG304XMggTAi7OYOU18xBhnwSsxxOiHaT7++VGIYqK/T
	 RPT7kMHZV/ZPTSZneg9urKc82oiUVJcjeJTqw99CJLN9T6Ndhz3TME1iP6hz3HQMrdmUM
	 J0Lq69Q9iukBceAllFl1K8F4wwiRKORwDeHplKQNSNVYS9Jrv5Fg2Gbd78FDvzDdqRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=GhZQ7r8J;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18889606A32C
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 20:56:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18889606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=GhZQ7r8J
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so9185739a12.3
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 12:56:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796245009; x=1796849809; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8SIcXLvns6rGhSotsiLZCn2QpT066Ez1geT7Xyn9ebc=;
        b=GhZQ7r8JeIvPgg2OD7ao7plQcYxlsjbddPrOP8woyfacRMFTHHuBdf0XeEejOAPcZT
         nI/Jz7aZdPVKYfp224u0/Wc3u0K9Y+NTziPB1S1l/OINVrOt9AB+gvQ97wNbm+0Oy4MG
         /oAvTJ89FOVxoCGF9FW2FLrBGWbmMcTI3UCvNH/wtlLdhVsAJFhWtmoZ92SfNm7ktrpF
         /YqljGFQ4MOYOTPJZNPIhd7v7D9wgouBhgifCFd2HBsV+y6j2RW1vnFL+HGUHK0sdNuu
         f4aT5J/Ees5/CV+7LGdEYrX0XtF7NyMK1S2gmhrX4mwZpjGnfGYWmmd6RmyV2ESovH8j
         J2aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245009; x=1796849809;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8SIcXLvns6rGhSotsiLZCn2QpT066Ez1geT7Xyn9ebc=;
        b=OIiF/M342q2X2pqUyXH7RQ+m+pXIIN5k5ZZKqiN0WcSb8N5ceHpBUpmZAqsanxYR1b
         N4K+pM5URJKPsfGZd5jnV8bvUjzYGgdkR1ZP77Ly0JJXrvqtYMx0svQOo+V5q4h01sTo
         JuoVec2q9f9wMbVLTX6915lFoPsD8qAeLPfN7j6z88fVIRDZGvfmOLMysaTd1QgoRsca
         PK3eGowOaFOmgBhjnQIwUi24hNJu8rumUVA3FjqxjMp43R3ey294nuLIP5Y22miT4H6a
         qaJKy8gtGiSkl+9RQZa6NniCaUqt25/H5SyRyCts+b0OM06j95uy63wyEpbfyA608NPF
         Qi6A==
X-Forwarded-Encrypted: i=1; AL+hErEpBRNN7doLej7+UZn/NBjhZJr1fhqGKb9phmez14jB77utLfDmR6oFF4v7YoVJDSToW6Zkvu4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+coLeAeqNBm6LoCgaFDzaKnLBZCTgj/WjqnixF9/woaiGOeNSL
	B6NzdTeDOFFAy2cdNqX5jIbC1WKLVKNUv6yuKsOI030YNmxdG7nOmOwc+F/ToFsa8LE=
X-Gm-Gg: AZFdTZfbGBxz6D6YiMVZhprdm1FErdCB9Ua29d3itC3X8b3HdkBezd6E0m6jB7DVl6I
	tJVyI4SmRMF71BqxvH+MaYcrQaDg8Cdh52z5WJXo8w8rHigAu6nWsnLsQE7/oEYlcB1PQ1/AzFa
	JTS5VXbh0AmhZCQAJRtVALQGdF1UoHScxmXNrWnpI7Fhmdn+uzXratVKHCfOzGv1sXjYej2TDLH
	fyQJytp8dVG0NIliSkGOFeu8l3KrMfm7e8GbF86UusllCXrpkBAick1UOIUvAyKQXNUz2KlwFP1
	Xz8LbohcKeLGz0JlrE5R6c8LTh8qV15v4X8vQyHeqy+ea7eOyvPut1DG68EKwaRrjktFJlnvbZH
	eCKvi7ExXFX7PJgID3D9nsGzXXYKNx49FAMJy9XeNlMmWPNHF+vOnfav+YxNhWplKyN607Qe3Uz
	BzTyuuVeZ+v1lEohDbrEFjEKsvBrcuXzmYY6tV4MCHG1KvgOZ2lTVPwiZsF2NnxLRBUah4T306G
	a9cyaU0jVbmm4eUxt+geCy/wV0nDp7A/1AZKfnCUrQRdZmEig5PYfXOTLd27L3ZZdqPDxb/XsHN
	/o5ZvK9E8MSG1EW4bAUD
X-Received: by 2002:a05:6402:440a:b0:6ba:a799:d9b2 with SMTP id 4fb4d7f45d1cf-6baeb8952e8mr21452627a12.25.1796245009327;
        Wed, 02 Dec 2026 12:56:49 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4d7basm21926157b3a.21.2026.12.02.12.56.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 12:56:48 -0800 (PST)
Message-ID: <bebe3421-ee68-4871-b755-8d3be8a5a658@suse.com>
Date: Thu, 3 Dec 2026 07:26:40 +1030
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
Subject: Re: [PATCH v2] btrfs: fix bytes_may_use underflow after a failed tree
 block allocation
To: Vlad Poenaru <vlad.wing@gmail.com>, dsterba@suse.com,
 linux-btrfs@vger.kernel.org
Cc: mason@kernel.org, osandov@osandov.com, josef@toxicpanda.com,
 fdmanana@suse.com, boris@bur.io, quwenruo.btrfs@gmx.com,
 linux-kernel@vger.kernel.org, kernel-team@meta.com, stable@vger.kernel.org
References: <20261118170332.992625-1-vlad.wing@gmail.com>
 <20261202203656.3429321-1-vlad.wing@gmail.com>
Content-Language: en-US
From: Qu Wenruo <wqu@suse.com>
Autocrypt: addr=wqu@suse.com; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNGFF1IFdlbnJ1byA8d3F1QHN1c2UuY29tPsLAlAQTAQgAPgIbAwULCQgHAgYVCAkKCwIE
 FgIDAQIeAQIXgBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ujyBQkUpLw5AAoJEMI9kfOh
 Jf6o8OIH/0mqW+TQM4m2x3hCsnK+oB4yJH1qnGvIhFF/Lhs48wI02sGh6/4aA0hkCDfd9LHQ
 +ci4FUepZ9y4VS01+oIExbg/8ytzGYTzLtb44jK2GBOBVSJkMiha6jp22XFt7WUkT/tvbreu
 WWdGsaJIRQaZChy7xsMI8lqQ2WdmluZJ4LT0wD3l/l6QU1ZseMGySebdY9sVOQEOJNV7Qj92
 /KOAFNmeZshV/qDI8Iw1RTs6TvLqCcqmlZLCmJkYSVhT1RonWRren8xIRcFEgMe004IDnt7V
 qdQhk/nhTS9x9MBAhMRl0TTE1VKDLvVALsud3iZLrmmtYvwPApzGJk052f0m28vOwE0EWdWB
 rwEIAKpT62HgSzL9zwGe+WIUCMB+nOEjXAfvoUPUwk+YCEDcOdfkkM5FyBoJs8TCEuPXGXBO
 Cl5P5B8OYYnkHkGWutAVlUTV8KESOIm/KJIA7jJA+Ss9VhMjtePfgWexw+P8itFRSRrrwyUf
 E+0WcAevblUi45LjWWZgpg3A80tHP0iToOZ5MbdYk7YFBE29cDSleskfV80ZKxFv6koQocq0
 vXzTfHvXNDELAuH7Ms/WJcdUzmPyBf3Oq6mKBBH8J6XZc9LjjNZwNbyvsHSrV5bgmu/THX2n
 g/3be+iqf6OggCiy3I1NSMJ5KtR0q2H2Nx2Vqb1fYPOID8McMV9Ll6rh8S8AEQEAAcLAfAQY
 AQgAJgIbDBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ukKBQkUzDspAAoJEMI9kfOhJf6o
 SNsH/1ysUWOKmzY0rGS3ZdS61QgqMGhSWD/EJ4UiPw+xO4l4+GtX0fOAqxqsmBKqje3vyhBa
 Z5o/1Y+gNiN+E6RBcSz4b1TAd78sQ2bvT5DWOvBjeeVxHdiuQMIn4S8xk5ZpySBw5ifjoiuL
 0M33UVtJOzM8yfAeL+d/Rp4leJw72SutjkLyZTG/gJIp4pJGD/kFHn24OLL0IxEcO0gOekNZ
 os5e1R6jAJ2ILk7+MDnvU8wXHcCiVzuDhJLI1tih1uUIE50muHQJWbYuVBbdJeu8WlIDDssx
 UOCxLylNG3gDXV5MhLubPTOpp9OiFc/XC37nvkgEcrlmlOFBv4/NJCbECpo=
In-Reply-To: <20261202203656.3429321-1-vlad.wing@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/3 07:06, Vlad Poenaru 写道:
> Hi David,
> 
> Gentle ping on this one. It has Reviewed-by tags from Boris and Qu.
> Is anything else needed before it can go in?

Now merged into for-next.

Thanks for the patch,
Qu

> 
> Thanks,
> Vlad

