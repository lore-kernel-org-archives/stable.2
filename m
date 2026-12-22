Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969228;
	b=YcrtZlo/DOSh3O9MP9ypU86nICsZT1nfQqroGGaKSMuaGSZOnC783nCv7gDyAs5UcrNr
	 JLeTHZ+5Fra843OUzIFgOcAvIpRMcW6+1PLTCTmI0yD7d5abj9FmJB4t3m8+bbx2ISg8J
	 v81tOsbbtG4g76Yaz9zc1RmKaiYFADaRTrQ505Ph5qByAHC8iV/zwaW1ExblFpVVVncuO
	 9z2wpwToSha9mjy5vlCu5bHul7N7H9iUiMxVahY53A/pKDs6NAA5sby74fYCj6oyrSbXs
	 PBOIXQszMKek4pBGBZ1aH6ohjXVPQSCY8QiMS1p0dtbqL6q185Yl1BVmWzBwlJwn/Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969228;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:DKIM-Signature;
	bh=qUo/SjqcuN7iaCZ8fr+c2ONYJOdxyfhFTT8rQXwZ0g4=;
	b=CoLQ6ohQunfg7MrLSwtOAltlu3lPqNzde7pghrmSYTJtM3VuxC3r3Z7wUTQddfyAuvLu
	 mkakX+87e/SaEmuDixbRBXoAzUgngRerrlMUt6RJdJZIuN8EG2iWSQdl4abk5CEIIbikD
	 j5PZm/VOdDgHrVfOUqgCOqO1CGrfTj14TfKvJ5yd07dSoNaAF8/hkRkwi2U6y1daMuDjQ
	 W6ii9fa1KxRDXTJT9kyzQuOqwEOlgPhXfJlNo3w8oJlK0U1L++hQjy6Mr9jOvg0wG3jp7
	 CQ/sBquWB331XKA7I97buuWydTnVvWUOauAgY9Udx1JMfJXHSlz2vAQWOELShrL94Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=SkGJ4yOz;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1ECD606A31A;
	Tue, 22 Dec 2026 19:53:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1ECD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=SkGJ4yOz
Received: from [192.168.2.219] (p57bd9e86.dip0.t-ipconnect.de [87.189.158.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id EAF0A4C5E4F28D;
	Tue, 22 Dec 2026 20:52:37 +0100 (CET)
Message-ID: <a515faa0-c659-408f-8ee9-9b0ba57f2efa@molgen.mpg.de>
Date: Tue, 22 Dec 2026 20:52:36 +0100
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
Subject: Re: [PATCH net 3/6] e1000e: Add additional systems to disable K1 list
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Dima Ruinskiy <dima.ruinskiy@intel.com>
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, andrew+netdev@lunn.ch, willemb@google.com,
 netdev@vger.kernel.org, tactii@gmail.com, andrebrait@gmail.com,
 ivan.fedyunin@gmail.com, stable@vger.kernel.org,
 Christoph Groth <christoph@grothesque.org>, ghrafn@proton.me,
 Mark Pearson <mpearson@squebb.ca>, Mark Pearson <markpearson@lenovo.com>
References: <20261222190954.3459950-1-anthony.l.nguyen@intel.com>
 <20261222190954.3459950-4-anthony.l.nguyen@intel.com>
Content-Language: en-US
From: Paul Menzel <pmenzel@molgen.mpg.de>
In-Reply-To: <20261222190954.3459950-4-anthony.l.nguyen@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1797969159; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=qUo/SjqcuN7iaCZ8fr+c2ONYJOdxyfhFTT8rQXwZ0g4=; 
	b=SkGJ4yOzKQB8qJBgim2S3IBMCFyXSE0t5yk+4JhS41krrnCZTsTOqyOjXNLtP4YRQLJFetrRxKDP
	Jp9SrqaHwlfNQ8WrERS308qLvR7S/cvpbnP3aKq2HFFfHn+KHyS32B9mdjVgouemOiCI2udYz8hGOF
	O5nMGAM/a8GlVukndjyvK2Xd/RKcs2IZdsoO+mPJR+nSlagJVvb0YqPD30nuFV91RKC0O6ppMdEqDE
	uYlqsyPHU4DE2gCfpv+1pI9655cdjg2mtEDz7zrxsyowCo9SjINiod4LAuBQw9eNDkfo+tP5qvaYBR
	9uNoQkKee4huZWG6e2GmMvgd8LH/eGfg==

[Cc: +Mark]

Dear Dima, dear Tony,


Am 22.12.26 um 20:09 schrieb Tony Nguyen:
> From: Dima Ruinskiy <dima.ruinskiy@intel.com>

The commit message summary is too general. Maybe

Disable K1 on 2 Lenovo ThinkPad T14 Gen 6

> On some Lenovo laptops performance issues were reported with K1 enabled.

What kind of performance issues? Commit messages should be 
self-contained and a summary of the reports should be included.

> Add them to the list of systems where K1 is disabled by default.

Also the systems should be mentioned in the commit message body.

> Cc: stable@vger.kernel.org
> Fixes: 578294b8b60d ("e1000e: Reconfigure PLL clock gate timeout and re-enable K1 on Meteor Lake")
> Reported-by: Christoph Groth <christoph@grothesque.org>
> Link: https://lore.kernel.org/intel-wired-lan/87v77ial45.fsf@grothesque.org/
> Reported-by: ghrafn <ghrafn@proton.me>
> Link: https://lore.kernel.org/intel-wired-lan/_kB6DUeC6oOmJnK0FobVVJHADewewO3wzeFw_GrempgMu6s5CUwHpkT16Bwn8tXRq0k_CN4b2NY6API37M6mVciEpH6DKbTqK7f13KMpmgI=@proton.me/
> Signed-off-by: Dima Ruinskiy <dima.ruinskiy@intel.com>
> Reviewed-by: Paul Menzel <pmenzel@molgen.mpg.de>
> Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
> ---
>   drivers/net/ethernet/intel/e1000e/netdev.c | 14 ++++++++++++++
>   1 file changed, 14 insertions(+)
> 
> diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
> index 59c813a5bab9..5df8d88ce844 100644
> --- a/drivers/net/ethernet/intel/e1000e/netdev.c
> +++ b/drivers/net/ethernet/intel/e1000e/netdev.c
> @@ -74,6 +74,20 @@ static const struct dmi_system_id disable_k1_list[] = {
>   			DMI_MATCH(DMI_PRODUCT_VERSION, "ThinkPad P14s Gen 5"),
>   		},
>   	},
> +	{
> +		.ident = "Lenovo ThinkPad P14s Gen 6",
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
> +			DMI_MATCH(DMI_PRODUCT_VERSION, "ThinkPad P14s Gen 6"),
> +		},
> +	},
> +	{
> +		.ident = "Lenovo ThinkPad T14 Gen 6",
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
> +			DMI_MATCH(DMI_PRODUCT_VERSION, "ThinkPad T14 Gen 6"),
> +		},
> +	},
>   	{}
>   };
>   


Kind regards,

Paul
