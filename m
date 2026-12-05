Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796429412;
	b=GlMXnaQnmycn8tB+hlO3DfkHVE3gMwG+th2pK2wwR407/XhXBJg7aCULkRKhvuycQVAC
	 IIgxNTjyovObOA8AEd1yYyFqnp/jWxHNxYeJtmZDjeF9QdJ57bDAmOEJ6HFWBxeJK7Jhp
	 PBYy06Ssnbs4H1yAQsO5tl6eD0WBLiWcdowF/l0CJFyqCC6cJEHRoeDGsdrC7gs/hPBqq
	 TQJEf6/0iqZ0y6E1Dw4k7KbcoekFEapl6wbsRaV0CWSN2NAC0zbUKcp66r2D+Ql1oynWl
	 OP6E2xgHLm8XSoub4zKOelMJ+iXmtxJFmmWLqkiJ7phYd1h/nJOVGCHMSXbDzV/8k+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796429412;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=EBXaa28wgnfJ3VU2ddqDGNhhYgW2UzqMN6emYD8irTc=;
	b=GGzfsjguwtHfcz3BIG67a7GoYyzpWp19DYJMC2E6mqAXIpk1/YWZbhJLaWh0biUEtJsy
	 1XSBmV/20GfoZCGbMvpG9HnX5z+GOyXW4weecLueQPqxiDqxeUHbT2Ke+6JtYqogyccfK
	 big1vidlY5KivgYHaQTPsVnllvEJY0HAZQ0z9XcrFKx17DArkEEne6Cb5vQm5w9wpnj2W
	 Q5pNlCJWaHWsUGvd3ZYyAPtKAInrzIKzPnJhi6SXNgy/PxlLiChAxtLRLIHmT3PLN8gKH
	 uisd6nXuzOZka2ykB7AYXA8HSsrXf/hp9jfQvMETF8aVT2uM/5YA7T6fLF8BVm6u5vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=esDw1coR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF2AB606A322;
	Sat,  5 Dec 2026 00:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=esDw1coR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4495F1F0092B;
	Sat,  5 Dec 2026 00:10:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796429412;
	bh=EBXaa28wgnfJ3VU2ddqDGNhhYgW2UzqMN6emYD8irTc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=esDw1coR7wzO4rvZs7dLf8VEiB5Rf5EkSZHCdE3CXXmdktfcDRnygklXNUW+qt/vL
	 R444oaRDGT6Vi+GntvAWtfUF4Vy0LH8oFPhq7oQAxyQ9QBObY8j50eNhM2+anuupNM
	 BXQ/B5HpC+T2kb4Mf6FAo1qdDITGVgDCypGNU4Nv6pnp15/eGdUGA2WfyOQoaCITDb
	 T9TVuGoU0dpKZNK1gDg3fu3ahxJyVg/r+6HTvw0OozCj5AaPBjnS1Be4pm3Wp7XfOE
	 Ps8HUa/MB/kP6QfQQ+XBSmScaOCWx1A0P7Tqdcue3ff1+nDHh54mdjEO7A9PB4ltiw
	 2gw7EIbg8JWYA==
Message-ID: <2f0f7621-3f38-4836-82a1-1340f59224ec@kernel.org>
Date: Sat, 5 Dec 2026 00:10:08 +0000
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
Subject: Re: [PATCH 1/2] media: iris: Skip the IOVA reservation when the range
 is already reserved
To: Kel Modderman <kelvmod@gmail.com>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261204235141.1264368-1-kelvmod@gmail.com>
 <p0Y8QxcKC-gxVlneR1jKaKMPDog5OPuZQ2r653WspVHIiwH01XYPNyReG_nC-4u7BLxCC85vUf41d-5UMYdBdg==@protonmail.internalid>
 <20261204235141.1264368-2-kelvmod@gmail.com>
From: Bryan O'Donoghue <bod@kernel.org>
Content-Language: en-GB
Autocrypt: addr=bod@kernel.org; keydata=
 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
In-Reply-To: <20261204235141.1264368-2-kelvmod@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 04/12/2026 23:51, Kel Modderman wrote:
> "iommu-addresses" reserved-memory node, as the firmware device tree of
> the Radxa Dragon Q6A does. 

Not in upstream.

grep iommu-addresses * -r

arch/arm64/boot/dts/exynos/exynos7870-on7xelte.dts:			iommu-addresses = 
<&decon 0x67000000 (1080 * 1920 * 4)>;
arch/arm64/boot/dts/exynos/exynos7870-a2corelte.dts:			iommu-addresses = 
<&decon 0x67000000 (540 * 960 * 4)>;
arch/arm64/boot/dts/exynos/exynos7870-j6lte.dts:			iommu-addresses = 
<&decon 0x67000000 (720 * 1480 * 4)>;
drivers/iommu/of_iommu.c:		maps = of_get_property(it.node, 
"iommu-addresses", &size);

#( 12/05/26@12:08 )( deckard@sagittarius-a 
):~/Development/qualcomm/qlt-kernel@linux-7.4-rc1-ife-v2✗✗✗
    git show HEAD~9
commit fd568e1139cc43b39fad1108463d1f7681d82ce2 (media-committers/next, 
media-committers/HEAD, bod-media-committers/next, bod-media-committers/HEAD)
Author: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date:   Thu Dec 3 21:51:50 2026 +0530

     media: qcom: camss: Add Glymur-specific resources

Fix your downstream DTS

---
bod
