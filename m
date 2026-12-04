Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=50.187.222.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354320;
	b=kGF8k5z+jS7uWsufcFwqLSDW1bIlxQO4H7lVxeyGeNlOnsMOXSTLQLNFhHgLnGmsvOys
	 3fyQakrqNuWPjyQMjUIYSDRyaytbNViF5cmKVXRqlnRIp6wZHniEkr3aRHvdvwJjuWl9g
	 Vi3EFrgwxY3iKKTQ7cYzLU42Xr/ObHBzSOFBK3UjvF5nqM5QDHDWgB/KsTwZfOrKnyFQS
	 8a/LLKMOI5xHk+gm4j40b36Y0fvnTVagX3Hq4PdR+ZFSOU+1+8QV3NPT6tHPdasHbGFBV
	 zEiP2foaVqDyiWw/bfPDtCENKGxJ5Atxq46WiOaVhL4mA5QJHGAz1UG45wbHY4rxpsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354320;
	h=DMARC-Filter:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=l/zb8MqAbLq3wxJfNj+7jQzyd/rsAbxiNiYrQ3ROVfI=;
	b=BIX3eDZC0mYIKDY9B4jvXRkY7YGrB/wiTV19KGukecWeGA/QOGaJseaqF3eWcx71diLT
	 B7es6WE92jPqnMl+iHGnppPZojE1WDX1v0M56rZklGS1b6Dhl0DSk7nChv9yarRGcuGJa
	 qTvsvN8w9wKuqByzMPAFi5aS0dEHPdm2Z7zip0uBllJNErN+sX7YNT9K4jjQjN5wJqxEu
	 vKS0o2mnUNnWWo5EOBZh3uF/gdE3Hrp3q+55uOBNXl8zd6i/Oa5Omw9UGslFMrDlhYJYX
	 WibNDm0AJkWdG74EHhPdMm7SZbdnYjFQR6NmnVE6awc6AzEl8QEj3C5Aw5PHg8pyiRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netris.org;
	spf=pass smtp.mailfrom=netris.org;
	arc=none smtp.remote-ip=50.187.222.44
Received: from world.peace.net (world.peace.net [50.187.222.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 159AC606A33F;
	Fri,  4 Dec 2026 03:18:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 159AC606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netris.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netris.org
Received: from mhw by world.peace.net with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <mhw@netris.org>)
	id 1xZJoi-00000000fZ3-3Qse;
	Thu, 03 Dec 2026 22:18:36 -0500
From: Mark H Weaver <mhw@netris.org>
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
Cc: regressions@lists.linux.dev, "Rafael J. Wysocki"
 <rafael.j.wysocki@intel.com>
Subject: Re: [REGRESSION] 6.12.y: broken USB since "ACPI: scan: Stop calling
 acpi_bus_init_power() early"
In-Reply-To: <2026-12-03-1-daily-reply-0008@kernel.org>
References: <874icvjqzl.fsf@netris.org>
 <2026-12-03-1-daily-reply-0008@kernel.org>
Date: Thu, 03 Dec 2026 22:21:17 -0500
Message-ID: <87wlppivcn.fsf@netris.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Sasha Levin <sashal@kernel.org> writes:

>> Git bisect between v6.12.118 and v6.12.119 indicates commit 4c20b872f666
>> "ACPI: scan: Stop calling acpi_bus_init_power() early" as the first bad
>> commit.  Reverting that commit on top of v6.12.119 or v6.12.120 fixes
>> the problem.
>
> b91ad39f29ce ("ACPI: PM: Avoid initializing power management for absent
> devices") fixes that commit and is queued for the next 6.12.y release.
> Could you test v6.12.120 with that fix applied, and current mainline as
> well?

Interestingly, unpatched v6.18.66 works correctly on my Thinkpad X230,
although it contains (a variant of) the commit that broke USB for me on
6.12.y, and does not include the proposed fix.

      Thanks,
        Mark
