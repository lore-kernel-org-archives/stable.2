Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036090;
	b=N3Hq4jp8foqwNamVpyZr3qIUwIXRC1H4wvyMuLzyG7o6AKMcoCcw+bPmQvB3nTgPcQCF
	 C4RG7yoVY99O+AaYDYQcHKKuAvYqnohvM0YBP8Uiq67Zp9ezoLcHMGTa+wDGNJvHaz1J5
	 WfES95yt4AG2+QgC+l7BmfkODryJd/IIUgidmooIYZ2Re0FIqNEt3fJJANn8pY2OHE7xy
	 Jx0eErkAXHyHuDUoQDeifUB9vdz24LFUgBtV5P6bv8AYxqE8D2CFICdWWvFLKFVJJcBxq
	 aCcNdP/scNY7IiVUEndWDfnP/QoKltZvYCuaSYz4EHnIxSmUBpw7WL81OXHDhfZBSZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036090;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=eM0CaXDCnHQxoW90JoXGQ2RfCANKDSxTPnxYoNnqzJ8=;
	b=0QydTfFNVpWCPALQ45YNJRyXwfIjSRR/4ldqkPe3L1JCHs+v7ixpaKCIOHo3YtLuNpaY
	 SAdSQsYQS/zI7BeDc6XTyfOZGtBxu/QWbU66xGkuZRBitb5qDbPMh3v3hP1t06SkzrR8B
	 V5nJprc9VFn7upF1U+m94LMxvP0lC9YXL/zC1d/LYKhJa5uqK/hBRCme4S5FBG4D1m90F
	 KkDvWmz7x8yyS5IeVxmj9pCEM7pewMi3J40d99xtcE50jLoVaj6eqLasO7X3KjUOO0lHF
	 16FOFzMXtXcU/BYNEohB4reWJDPMiE4lVD0YpUkan5oLCo7otsBaisaZ6xhVl3ZUp2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIPXKb+q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F05606A31A;
	Wed, 23 Dec 2026 14:28:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIPXKb+q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B1A71F000D9;
	Wed, 23 Dec 2026 14:28:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798036090;
	bh=eM0CaXDCnHQxoW90JoXGQ2RfCANKDSxTPnxYoNnqzJ8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GIPXKb+qesi9noFnv2mJ6k6E3I/6BoI8dH+qI07Szp0YMxzeL6ef4lodOvh3nh8jc
	 Ks2+sdKH+3eZDWC286/X2yHKIRvKt802yJGnOicMhoAL97eIuUTrAp01Oxc6gpKahm
	 txxhHUNoedgWJwNq0yyYGoCORX8sO6pKPJl1+58Zjv6KaecY278uKMaFGkVnb8f/vl
	 i9s2gWz4DbPgzHR/inuARX5faACsJ+/s0RD/hOr94zTg+aQOEX2QU7f98A4odRGP1z
	 bhZX0Xjm8QoRdANsJjYJ7EDIK7P+DhD0pjQcGPxJhJqlZRFpGGa0OJz5gbwXik1C6p
	 WLICoEWFaA99w==
Date: Wed, 23 Dec 2026 19:58:02 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Elson Serrao <elson.serrao@oss.qualcomm.com>
Cc: vkoul@kernel.org, neil.armstrong@linaro.org, abelvesa@kernel.org, 
	konrad.dybcio@oss.qualcomm.com, dmitry.baryshkov@oss.qualcomm.com, linux-arm-msm@vger.kernel.org, 
	linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] phy: qcom: qmp-combo: Fix AON toggle register presence
 check
Message-ID: <ayvaC8JulouWWFUS@debian>
References: <20261202044831.3528405-1-elson.serrao@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261202044831.3528405-1-elson.serrao@oss.qualcomm.com>

On Tue, Dec 01, 2026 at 08:48:31PM -0800, Elson Serrao wrote:
> The driver decides whether to clear the AON toggle enable bits by using
> the USB AON toggle enable register offset as a presence indicator. On V10
> PHYs, that register resides at offset 0x00 in the COM AON register space,
> causing the check to evaluate false. As a result, the AON toggle bits are
> never cleared.
> 
> Add a dedicated flag to indicate the presence of AON toggle registers and
> use it to guard the corresponding register accesses. Also rename the
> aon_toggle mapping and offsets to com_aon, as they represent the COM AON
> register space rather than a single toggle register.
> 
> Fixes: eca0e717aab1 ("phy: qualcomm: qmp-combo: Add support for Hawi SoC")
> Cc: stable@vger.kernel.org
> Signed-off-by: Elson Serrao <elson.serrao@oss.qualcomm.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
