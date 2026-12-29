Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510354;
	b=FcZfN4lFo6u8TnWUqqjWeGRPBsTo6PImFjrX0FYX4w3cBlOOwnyeXGBbKOC5M/YbNmF2
	 lQ2gUxsAII81oRKUhShUaeEPjRzxOkiU/wwQqPq2MD8Xx90aYB1P4bCJA+3ryoxHoFd75
	 bfF1s6I5H5aWcvpUlmqmthS25RxOkjc5wSdFr2iTPSRQIg1B4ahlCjTgGCoLLbxunVK84
	 rfrXZ2bXaYjy9av/oVdU2QQCjnLh/+56jsf3i+I17PreLVP29nRQeijUkcuroV9DkkAsg
	 1cWF/2A8BL4vEH1R6l703s8f7D8Dh8SCzm8jvKskGpLbAMnh1QOpxrl5MzQXqwkFZFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1RyHkK40QUcDoaWGjNcfWAd2A8Up7pmj8J5vznwZx54=;
	b=yOKEzEHW+5QVCd3b3eaupmRStuhjXm4QLOngIghrT+cDZsQO6YnfTwdH/FCgaLjorE1w
	 kdUxwedkCsNacEY9hKQiPUSNJXwMOjNcLZcrME9qKV+HJd5ck7f1eMEXPv0IsEphh/xYj
	 DQxLYv0Z4LiA/xU4R3gQAENsqmH2gg7IfZQAMNQnBhNNu4cfT/L8wQHLS0yhajekY0Hhy
	 9PyGDfpd7NpJkFnMM5S7P512Yygs79/Z0GVUKO9jYyWOBVz5XZ50sOvyestDRs/4evDRx
	 5JHezTz7PFbE6KUHUcVPVxKJto0N+jWqYYqlJW0MuPIGcNN1ADTTDEhgBHvIB0uu0pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xGnUeQOC;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24581606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 02:12:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24581606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xGnUeQOC
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-9264d6f5122so48476786d6.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 18:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798510352; x=1799115152; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1RyHkK40QUcDoaWGjNcfWAd2A8Up7pmj8J5vznwZx54=;
        b=xGnUeQOCnJkD9sRU5t/V1xGbAi7jE4rzH0Vkw4s0gqCcznmGllcl2XM7EJzINrGJ2t
         eV6PAc1aW/v/+oT0WmuPbwoTI5WJ5E+w9bCgXIEaSFkGpNiw0D0UMC9V4AotFy5HXOeG
         FYb1bbV4iBq7csYY/jL5OKK+hzO+9Pj8F/qmsuahCO0MiTHMocg8vmpJ7pi/bqMDUxFB
         mRWoSeXo+a37Af4JVY3QSKbiEV0ZpMSDcfXj6HOj9tWyTgJ2z2bPBIxK31HMBCsvDmGh
         nLXrFInMhDz4kPXPTSAq11wS+rdWKarASvc12Pd0n5r98Zi20gSPODPg5CpQOdOCE8zN
         LBNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798510352; x=1799115152;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1RyHkK40QUcDoaWGjNcfWAd2A8Up7pmj8J5vznwZx54=;
        b=tTCvotv9ODalsu5Lk2Dr4I0PYty3rE+BUnM1Q/pgcob9zroWEKxmFVJPB3GQU87nv0
         Ma9lt3B/3p6hBxZlw8CHgxjfLX+ZGnTx6KtYtbKxjwLZr9d0O/IQT8WEQwsGGjHm8Zke
         Mk67tQHoCMzIq0s0fZrcfyaWtnl4mFlzVkuRnOtaixOMq+0JIOE2Qqqd86pEekchGxzb
         rCZRV7CEXWtHssJBjxi3pjnV4qCB/CrvVXnMFgSbq309m3xa2BovjENS5Ibh+NShFM64
         HmKrtF6tESpqaYJhigJ5dk75aeDP0LhquoJIkiVqJU3XV+x0z2llhbi6jpuEQckO4rax
         qmOg==
X-Forwarded-Encrypted: i=1; AL+hErFzJlbj4vgDbek8GxF3i6Log0CXrvF49haA05XLLNSL+DDm0WSe8q5xqnsBXDFKiwn8xS5O9Vg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFs8/wU+7FQuUEV01UOdtYP/WGj6dN1Y5pKgCw/x7jMx4agLfU+
	s6P9uJf2ZkIBWa3kcR4XNuciJkvaa+z8HtLFsy+Eh2mJgF0YFrohPGfp
X-Gm-Gg: AZFdTZdkqX+by0oEdMyboX0HoQx+d6tGbUQN1zKjZ7uUy8KcilV3i5ckigvur6/AEWN
	kguOEwW/Nf9F0bLb2bDSqj5JqDO1HTNkkfzyT6O5XrAv1KIz3KMSRMeOHZAs7ACTD4bVaCpJF7Z
	89m0eB7/3wdnj1ABOL1EucGuYvKKvwyWS8ndJD7RMx7Nj5dEUB2rdpl5FmkpG8loiGXCkRHR17i
	qXqEhZ05L42tRZa5JvYenMX3VfDVRbTNl1oPi5ro5wFCMoobjHPJajndwDuCpkFy26kJ25Yg7lw
	7Wric/QLwIJ24oNAnFVG8aylH967gghSrFHkW0hXjTkHPXtm4ZlVW2J13/HIa8OYmq+vExUe0cD
	2G6gMZuDQ0/pKvJRAlRS2Z0zpKjXVapFyYoKDkw8bxo6ZRvXQYQoKoZ6lpl+dSB5kGR97er6JmK
	9LeL3DX5INiYDFoUtqDlVgIV6bs/YIPcDHXkCUtknJ7ZioODShsPHJcTLP+OGvisRjo/cnqVfWN
	yD/jsYBIoXWeryIsS3VThZ8pMlzkyk61Lzoh0FtJkDNRSLH1C0HVQMbXhtmLs8u2xRTKAssVGWc
	WmJvgtFE/G0udg5azml0PCQwBEFjqp2bTVFNVUjbTnxYTTmu0uaXp7XhJNIOWLH3WkfeL7P4ZjX
	Jon5gd2PGK0ZbcminbDS3eUdKBE2IOeoDsBICSsXh8cDj28U0MHkHJ8EtX68sZUKogH4FXgwKtQ
	==
X-Received: by 2002:a05:6214:62d:b0:924:9f27:42ed with SMTP id 6a1803df08f44-9249fe40d01mr396165566d6.31.1798510352053;
        Mon, 28 Dec 2026 18:12:32 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f56sm249407716d6.10.2026.12.28.18.12.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 18:12:31 -0800 (PST)
Message-ID: <15c89220-6e89-4877-bacd-621053ff8cf4@gmail.com>
Date: Mon, 28 Dec 2026 21:12:30 -0500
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
Subject: Re: [PATCH] iommu/mediatek: Hold a reference to the cached groups
To: mattcabrices@gmail.com, Yong Wu <yong.wu@mediatek.com>,
 Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: iommu@lists.linux.dev, linux-mediatek@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261226-iommu-mediatek-group-ref-v1-1-d00195c7bf8f@gmail.com>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <20261226-iommu-mediatek-group-ref-v1-1-d00195c7bf8f@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/26/26 11:01 PM, Matt Cabrices via B4 Relay wrote:
> From: Matt Cabrices <mattcabrices@gmail.com>

[...]
> Take a reference for m4u_group[], and drop it when the IOMMU is removed.[...]

Can repro on a Moto Pad (2026) MT6835 using a port kernel
(7.4 + MT6835 patches + out of tree decoder + generic KASAN). 

Without the patch the decoder probe fails once and removes its port
devices which frees their groups. The next modprobe gives the observed
behavior, slab use after free in iommu_group_ref_get() from
mtk_iommu_device_group(). With the patch load/unload works, resume/sus-
pend, no KASAN report or warnings.

Tested-by: Haipeng Lin <jimmie.lin@gmail.com>

[...]
> 	group = data->m4u_group[groupid];
> 	if (!group) {
> 		group = iommu_group_alloc();
> +		/* m4u_group keeps a reference of its own: the devices may go and come back */
>  		if (!IS_ERR(group))
> -			data->m4u_group[groupid] = group;
> +			data->m4u_group[groupid] = iommu_group_ref_get(group);
> 	} else {
> 		iommu_group_ref_get(group);
> 	}
[...]

nit: I think the iommu_group_ref_get() is self-explanatory here since
its symmetrical with the else { below to increment the counter for
the cached copy inside data->m4u_group, so the comment could be dropped.

Best,
Haipeng
