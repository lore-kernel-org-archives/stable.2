Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624734;
	b=X8mIFNZ0G20LLEZ44fRR6cCAIjxIC1zMjOICrY3LjDTXK8apSXEE6+pF78F9UQMnlT23
	 hoSVuDGv0Ipi0ALM6s/igsFt1Ej1+CBuxVMU1nDuPpaQNpL1bLl0ynh04muwesDwVIuAN
	 gIfJjP77QvVlqWWAcUZNfjFVeGdiu0c9mxZ1I4k4lhnHqRXd/QDNRat/y24+RiNKK2VFm
	 x+Gw6qq+FnKsRL2b/uIMbEMRSEnh0f/eQewEnCveCLDLcK74jNEe526oj2WuPccYuYY26
	 ri5kakjwM15IO2Ido9oVw46brjmHnfDipsqsSuCE16UwEIa66NxGk9hoMkLJ5UMxxKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624734;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=SQ0qwBRrP4pibS3FfHLwAKLYxDrqMgBG4/T3RLRXlwY=;
	b=1dcwZ7KXZJenIMk74oZj7riS40g3p5Po4g3Qo2cL0boFq/pJo+7vUuU3GnccXwANH3jm
	 1yh2KH28I81GXYEDgN0TKYmZf4qndDnRX9ta9L8hRiSfUIEv6CHi9oWoBYbW/wDsSQfnQ
	 CTq5JJ8pChPMp20cmSDuUAzvmJWirkiuLRmkhhl0Wm9MM6Le5DUjlu4v8YZs8VJu11147
	 F4T6Rd4GIEHdqrF86vX5l4/C+S2YiQoxqQ51BfCjkWC6yTKKVW9aT0/FRNoDn9LJZIQve
	 8zo3sTKsZTlLsULnpZovr+wcKK2F0obKgptQgY7rztHctCcS986A8qwqFCIc9w9ehoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ffYBxqaG;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBE45606A683
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 20:12:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBE45606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ffYBxqaG
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so864322a91.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:12:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624733; x=1798229533;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SQ0qwBRrP4pibS3FfHLwAKLYxDrqMgBG4/T3RLRXlwY=;
        b=aNIdN5qzsy8xz79Q95ikjWLA31AB7d10XtNNfsJeEdRKyRKgOSIiNZJBGD9/1AAa4u
         bUnld8seUQMxtN1xil2YKxJ0BGT2ti0LIfbhbqtkUHJ8/+liS/25p6M4lE9Ix3RxSBkU
         Vk3DqxqLgYH9Z7vhGgO83R0OWv9Pa0Sti7Mno5NvCEcMNNLWfXaoHhuFM0SLUd649R6L
         Yu24iKcHIotiuMyRkjI6+vYmYACeNDousj3GuWSu3wav9jtsaIds0HhIvj954YxErDXJ
         267LJJkShdoYi/pK1OTt4klH4dST/VB/thALadxSIYYWnc0DvjiT2q6ODwEvW+a/TvAh
         AwZA==
X-Gm-Message-State: AB4q+uFOoCZfdglA3swzckpNzUw3Iyr60oye3PslmDibJHsoJRJrMlm9
	DpVstAJNIIn2+DW+Es622btiurBLcpwAeXyrq4gS/JGka0LXL1Qu02gUBjgXcXtI8cNLP2Os7ls
	NihQaPfaaKUVNFbfmKdEeOi5qCMFoZ/mCLwXWG2truGffF/ePum4zQMtzeRKNaPnXj3gO7oPpUl
	W/Uwv8+lIV/zBryCrKB/1ROz2jch0RpXsycFkooMKjSrqdppXkGgnOBHHcMkw5CzoK24Y0mrABZ
	06gDty2y0LsLTYvXg==
X-Gm-Gg: AZFdTZd3AcQHLa59xoPW/CIW+TojmEDsXOuKHYRN9KXYq5oCdkAis/cVS5d+IYfqcxU
	luFa7F8nEkITpRS17l/474fNDKoZTT7Ooo87+iYgI1Wue9YeSzpxXpX1xuqR4qPeJSDM2Bh7DyU
	3LizJpd7jkNxEotItGQoH4zob2Lkjuwq2hufe2rsqmEGJPg18FueoIbbymC1cJMln/YaP6KcFur
	FdZihgWP2uYzOAfaokUMeXbNNn0KmrtfJyduk3tctgPCAkGlp3QXg4FGtpMv9zZf10Tr6tjdqQ+
	MykL71QFTz3Et4+g/R6ugN4xUK4UkyDtDTN8HCKqwuscmNoLjplIVrYUfyLfPHxecEpoP3xXe6R
	qRtwHsMlkl9XV7JiOv+y7G/QsCC4sqN+iFPtt6Je3qXJl1gHgV0s8yUl2VS7/teOtUe6N99jZ4A
	RwVQHXQFBt7oaxQ9V3SUaKnz/mEremRF62ylNNg6Bff0cPkvBaggmy
X-Received: by 2002:a17:90b:1e47:b0:3b8:b72a:f171 with SMTP id 98e67ed59e1d1-3b9a552c118mr535564a91.16.1797624733224;
        Fri, 18 Dec 2026 12:12:13 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9a6a07d12sm323188a91.2.2026.12.18.12.12.12
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 12:12:13 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9243986c04bso16108656d6.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:12:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797624732; x=1798229532; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SQ0qwBRrP4pibS3FfHLwAKLYxDrqMgBG4/T3RLRXlwY=;
        b=ffYBxqaG6w3KSW4WvtSySyNTqRkQwFwQ+/sk2sbkrktEhsbsSNp9H8dMCm1FrKix/s
         r8Rarc4eGx5oOGeyJVBIz8175ndlVhULaZ9cRBHefN8AJ9cbiahzQ47atbBwrN81uduQ
         LGM4z734iUhu7jAsWk8vYNqqMQGcRbIRT5qZs=
X-Received: by 2002:a05:622a:551:b0:55f:6bad:5982 with SMTP id d75a77b69052e-56066934259mr20704371cf.25.1797624732098;
        Fri, 18 Dec 2026 12:12:12 -0800 (PST)
X-Received: by 2002:a05:622a:551:b0:55f:6bad:5982 with SMTP id d75a77b69052e-56066934259mr20703881cf.25.1797624731669;
        Fri, 18 Dec 2026 12:12:11 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09cb26sm78077701cf.13.2026.12.18.12.12.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:12:10 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Ruidong Han <rdhan@smu.edu.sg>
Cc: stable@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	brcm80211-dev-list.pdl@broadcom.com,
	SHA-cyfmac-dev-list@infineon.com,
	aspriel@gmail.com,
	franky.lin@broadcom.com,
	hante.meuleman@broadcom.com,
	duoming@zju.edu.cn,
	rob_garcia@163.com,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH 6.1.y] wifi: brcmfmac: shut down the coexistence timer on detach
Date: Fri, 18 Dec 2026 21:12:05 +0100
Message-ID: <20261218201205.2231986-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206-brcmfmac-6-1-v1-1-f56ad0e483f0@smu.edu.sg>
References: <20261206-brcmfmac-6-1-v1-1-f56ad0e483f0@smu.edu.sg>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On Sun, 06 Dec 2026 23:18:13 +0800, Ruidong Han wrote:
> Use timer_shutdown_sync() before cancel_work_sync(), matching the
> upstream teardown. The timer shutdown API has been available in 6.1.y
> since commit 59b82a2e0c168 ("timers: Provide timer_shutdown[_sync]()").

The code change is correct for 6.1.y. As Sasha noted, please drop the
`[ Upstream commit ... ]` marker when resending this as a stable-only fix.
You may carry my acknowledgement into that resend.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
