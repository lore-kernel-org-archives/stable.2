Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798007601;
	b=EdJR95iazG+wgp9sq2vy+cmelRCU3pSgfGvyN40quNvMCnzacgMBvnUngsaGbApK9MiO
	 25C+YZfS/vMi1vme5CxLAFtqDdV/EHEy1cAoMWzHVNfDLLJ/bD2pd+WEqXLe4Vxv8xXxv
	 YCIVHnhQGyaXlT2R8Ms+fZkaThaXH1pYCYFkN7hfZ2aoh68/Zg2IrbB9mUjpu8T05tFUo
	 k7/jPD85yG6WOX0r5ASrf/qT+WvkOXvM6OhxF9h1t+F7NChmduaBZKeLg5svcwrY6zrAf
	 2TVnnhvd147/cM/t8tHmeN/gBMkDu4UvlbcDWS3XGgb+pvFEXb7UA3kr7K5FhzNrU/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007601;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uoQ2jK03gKl+5dL0lCaYMbr8SlKu4bJoKZ98KvJsllo=;
	b=nGj9ZDWlV8o7F4lRc3BBVtmHY/WSDQWfcopUKKI0GSe+hCK/VfdCxA06k/GTJEAQVhRR
	 X3guqGp1jvk0WfdilCG2XM7mNbrzfr0SeSw8QhkaWlOtulUyvEk0cDKhP5Enou0P1VDYx
	 sCt30ZGyI+tJhBaps8MQKY7Dy6dq+H/c/9H+KFYeqdA7DjN2WgXycDebnLTKhPhis5xFF
	 1cw29LpUhEYLKDT7qPcYswY9wuyadQiyw8rb0TYQIn4X5MknOJdCiI5X7hA0cwwkqPmsn
	 0mz7Dh3XLePCzlJnXHy3rm65bCS/+lP9U4kWl32bJ9CWVMcfhGOqt36s8FG8VMBqcqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UzN2BGmV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1263606A33A;
	Wed, 23 Dec 2026 06:33:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UzN2BGmV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 461BC1F000DA;
	Wed, 23 Dec 2026 06:33:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798007600;
	bh=uoQ2jK03gKl+5dL0lCaYMbr8SlKu4bJoKZ98KvJsllo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UzN2BGmV33SbmR5T2ItM+FysfobysW4FM4GHQ2gHGovEMkcpW2G94l8cVrxIamEmJ
	 VPf5pWsutCpWaJGqeKi9RsyLIPyyaYxpRNaKGq00fK1es54NRbmQdTZt+QS1IaoT75
	 q2DqkEnztvG8xYZyotEbKxoVYK6SK3lpyowJP/OuyF6OllHnqXx8wSYXhSwQyk0ih4
	 gKt7b7xRg/KC0ZL1wp/v/Fv8l8g10VZxJ+RoTqAl4BnqYdjhWPGJaoDhV0YHsF+bJy
	 UQPCXbZrBI52T8WdPQ7CVjlcFC4Zn6ff1dNsW2e9EYW9X7Wb7NPDPMtwFqU6k0B/A0
	 qsWbOcFb7/Kgw==
Date: Wed, 23 Dec 2026 07:33:15 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Robert Foss <rfoss@kernel.org>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Wolfram Sang <wsa@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
	Todor Tomov <todor.too@gmail.com>, Bjorn Andersson <andersson@kernel.org>, 
	Guangshuo Li <lgs201920130244@gmail.com>, linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
	Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>, stable@vger.kernel.org, 
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Subject: Re: [PATCH v10 0/9] i2c: qcom-cci: Runtime capability detection and
 improved read/write
Message-ID: <aytq9oX_KjdWrh7p@zenone.zhora.eu>
References: <20261218-cci-imp-v10-0-a84394fc76ee@oss.qualcomm.com>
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
In-Reply-To: <20261218-cci-imp-v10-0-a84394fc76ee@oss.qualcomm.com>

Hi Loic,

> Loic Poulain (9):
>       i2c: qcom-cci: Hold a runtime PM reference while halting in remove()
>       i2c: qcom-cci: Free the interrupt before disabling the clocks on probe error

I pushed the first two patches to i2c/i2c.

Thanks,
Andi
