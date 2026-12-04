Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=50.187.222.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360356;
	b=aHLxeThd1yjuO1smmaDVyxcE9lHS7aiO49lMexEBww6WFF07pLa8I09WQCaaRzfDwkR3
	 +rhE014R/1A4Xrce29NRjhpdGNOat3QijGIrT/qmhR3RAGEuRFgg9b6MEljWe2AH+I7MR
	 yDvk+Gc+r+ikxVH1bQgkxca0nqEsma4XOZTidACurYuXFw3fT38jANUZe86qM1MoE/4Cl
	 Rqf0CxyNyfv0VkBgbryK/GEWFzOZq7UHZeQjNnYBadpUtELtYTWB0tZY8933I/3bsp2Bx
	 m3c4rLLm6p80yIKZ/FaFL0TMoXaVKNnrUQpII3qCkDwdfYKflT01ssFfhHlwOSQfrIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360356;
	h=DMARC-Filter:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=yPkScPSaSLGCfLMGaLzR4YLtnL77T0EVczFHQMdLxqk=;
	b=JFuRbFgR/W9IR5WoooV8OuIVQVDlqyB8xIeypSsxOjJR8fIFmklY9KdbsClG3BjL3yrK
	 Hmzr8b9mJOhmI4/Z3AeKuBaWVowDgwNNhi6yRbTl4q4D5gR2ptVukMIlLlFZmjVYRCYtU
	 JLE7O5mUwnvgaUlw7C/smYW/s9d2RrSilIhlyxkYj6SHTLfldPyqkERcGndsjVsrhD9Jt
	 QPwSkM95IWG9UAmptb0KBMFm8hNx2t6zKsEnsYb0Qsm5Yy/leIqxsnnKp/qpkyoBUlp8n
	 0ABVK37Oj+octg9OiJjDB8E9Pq8KkCvHB9i04fzoO2U02nCdH+Uft4zWEYL8UTY8rbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netris.org;
	spf=pass smtp.mailfrom=netris.org;
	arc=none smtp.remote-ip=50.187.222.44
Received: from world.peace.net (world.peace.net [50.187.222.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AF4A606A322;
	Fri,  4 Dec 2026 04:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AF4A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netris.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netris.org
Received: from mhw by world.peace.net with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <mhw@netris.org>)
	id 1xZLO4-00000000gRx-2Twi;
	Thu, 03 Dec 2026 23:59:12 -0500
From: Mark H Weaver <mhw@netris.org>
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
Cc: regressions@lists.linux.dev, "Rafael J. Wysocki"
 <rafael.j.wysocki@intel.com>
Subject: Re: [REGRESSION] 6.12.y: broken USB since "ACPI: scan: Stop calling
 acpi_bus_init_power() early"
In-Reply-To: <2026-12-03-1-daily-reply-0008@kernel.org>
References: <874icvjqzl.fsf@netris.org>
 <2026-12-03-1-daily-reply-0008@kernel.org>
Date: Fri, 04 Dec 2026 00:01:52 -0500
Message-ID: <87tsktiqp0.fsf@netris.org>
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

Current mainline (commit 007722b8211f) works correctly on my X230.

     Mark
