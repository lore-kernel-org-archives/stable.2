Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203878;
	b=TQ5ZWkAo5qVZnz/vr8yry0rKEKvVqEeHLCzvqdB0HqGl1uwOiGF2HPI5molsnw+xTgiE
	 4OuHF/o4bPA79nFxry9RgkLSOZGgbZi5qLnrLEIlBgqJN5LoxjLlYWy40l/PNH5rAWt/z
	 +/+W97BK1CDzxQIfAIs4v7QNWtm8k+9TpwsgFvDq4Gpe460s4GQoHPYWMrF011gPJjZH9
	 bHLHDtmIsHUZwWymjIbUvCV2rdFrPBOGf4JK8NM/4QZL8Nx1p4km5qfQELELNO0oIwJzA
	 Y/mMuFZATKGwc4QiLRmD/ZNNMNYFPiUmQwMToAsScedlIU/tW82Ma7FjTCNqVDAXkIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203878;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bIDs8nDQvW5XyC+vvsLXM6ZPbsaWr/AiNu29fF+606Q=;
	b=3/oYAkxlLQXUBuPp5ED8xtlF3F9PKSzMcZ+WXsNNI1aZhVwI9LWi9WjIvCZJ7nYptXmC
	 c7F2mcP6W1bIlDQPSLLJZ6lnj4VCYya4zAFiRobqicK1cjnfWPCAE25Q7PJTJ9NWtzGD9
	 yxdMyBrg//mucqMEll6dQiJCZOHPWrehceQMU5FrirsySc/tOMnto9ouYa5iU65UXR2sr
	 PPdXz/3SAKxDxWRqjoFvOKYivl3Wul/PvFKVOQ9HzUe/TtIdjahTUrDQ3DDHQwZ1XNrfC
	 D/adS/YaaVzaQLiqPPmx3bhuI5QYmmoV5V9WGbH9cWISiurUfg4Fu2AXq5ZVedX4lZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ivbn5bWm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66235606A31A;
	Wed,  2 Dec 2026 09:31:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ivbn5bWm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 599D71F00899;
	Wed,  2 Dec 2026 09:31:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796203877;
	bh=bIDs8nDQvW5XyC+vvsLXM6ZPbsaWr/AiNu29fF+606Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ivbn5bWm3OW5X5l5IK+/m+/OmzMOSvmi2lX34OLnXoefDCe4pkSGqfXJS4JOPbESN
	 nPiyxYTQERPVN97G2L9kWNVcGRA32tLtggT5OXVEf2FbTcmqHn0eUf4I+Ng7JOse49
	 j6ju4pmbqkYI1+bUbq48izYcmTl843SP3SuKsi9A=
Date: Wed, 2 Dec 2026 10:31:15 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: srini@kernel.org
Cc: linux-kernel@vger.kernel.org,
	Zhengping Zhang <zhengping.zhang@airoha.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH 07/10] nvmem: airoha-smc-efuses: Fix the SMC function ID
 for eFuse read
Message-ID: <2026120201-appliance-freeway-14b8@gregkh>
References: <20261201232657.537736-1-srini@kernel.org>
 <20261201232657.537736-8-srini@kernel.org>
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
In-Reply-To: <20261201232657.537736-8-srini@kernel.org>

On Tue, Dec 01, 2026 at 11:26:54PM +0000, srini@kernel.org wrote:
> From: Zhengping Zhang <zhengping.zhang@airoha.com>
> 
> The Airoha firmware uses SMC function ID 0x82000005 for the eFuse
> word-read service. The driver currently uses 0x82000001, which does
> not select this service and prevents eFuse read from working
> correctly.
> 
> Use the correct function ID and rename the constant to
> AIROHA_SMC_EFUSE_READ_WORD_FID to make the selected operation explicit.
> 
> Fixes: b7846af2e6ca ("nvmem: airoha: Add support for SMC eFUSE")
> 
> Signed-off-by: Zhengping Zhang <zhengping.zhang@airoha.com>
> Cc: stable@vger.kernel.org
> Signed-off-by: Srinivas Kandagatla <srini@kernel.org>

No blank line is allowed after "Fixes:", I'll go fix this up...
