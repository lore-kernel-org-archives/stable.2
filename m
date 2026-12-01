Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156107;
	b=jnNp57CF7huscbvO0owT5xyLZgQ5YFilwzckay9LRTbBnte5junD8Qotv54xN/yw+jTw
	 NcEZQ7MsLXDuAGZytxJS+rsCWD+j+7QcGzBFU0aoot177hi2iWgWQXyeVIPyMjsZoQ6Qo
	 DgZePNmUpq975Iwd8CVK7iwG3J43QCtqd+n0RwqCpj5Mtw0rmYD9M6xQ1xOWVZ3HYS1sV
	 8Bkm/tTJyKpG1lHMP7wcWRzO1XGo8ZMeuXamIjv1wLZLEBplCvlZmA4JDQ7gl00FvBF1i
	 zURPehQwTczURtB3gb+Q4hTEQG/9qUFE0ytElcAPUITPElSOcih1PGolV8mQ+eSn35A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156107;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=grFAmn4OyMsmVr7/CFRDUrEyds+ZEYDFkscRxxwL9BA=;
	b=ZG+X61LREp7dMvFB2nmWqzPyOJcG+gB3k4yFdBqTUo8N2gIXqQJOMFB9xC9TzfjLI6VA
	 ox9P2NgKvsuWZE0IvOD4f4RxKzExnzd9uUbAwX/BWgip/BsVFeLFxx7paa2DVAZnn+2NY
	 HRrPtOLkJIuVuCLOz+TAF+iBlWirF2sWcbd5yFgahPdHvW5ijAZDP49ljDUfVJWxgrzsK
	 jS0aW/9Km74rcUpsFyOsVP6931lYHxnNXLePENQtcJ7SJaGF86JfWymJRVzPxZQTzCz61
	 B7hdfnxHHfJH+41bh/4GoL5IpD8jsSB5hAzUN0Ko0jLIi4LqZ1O4CzPqvWWS6yQkNQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=illinois.edu;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.231.136
Received: from mail-oo2-f8.google.com (mail-oo2-f8.google.com [74.125.231.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6CAB606A332
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 20:15:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6CAB606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=illinois.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oo2-f8.google.com with SMTP id 006d021491bc7-71702e8143cso3003218eaf.0
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 12:15:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796156106; x=1796760906;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=grFAmn4OyMsmVr7/CFRDUrEyds+ZEYDFkscRxxwL9BA=;
        b=UGLkkFW9ne8yQ1tQhXHU+pZ5cWSUiZHMiop5RmgVJ2WUJbA5zBjxMLZQbKAMmw2UP9
         JZGKyAgki2IXuSs4KZK8IVR038oU9HGzCty+WWtnCnSDrAESd/uv1q0atkYb9qqAy6N0
         Ey4lVyt752UynhC9/FeVUDwnoudPqFHEGKBkqT6P7zbxL2+OZghaPyf+3e2J5+y//0Bh
         hpSWGGANmTbI5yuJg4albcAQzZFU0W01pFA+YDXiCCIcO0xkaA9BXgf6K9xoCX2tq96p
         RaRAw7Z8kEgrwZPBb/t/B+AcLwxGX0rWI8e43RGBjQU9Jpd+X+SH7s0VolDjqP4AbfIh
         Ia1A==
X-Forwarded-Encrypted: i=1; AL+hErGP6/1aEwzperP84Lpwideef0MLgtYyevDxEmXZxUS7gyCC/WMppQL+3bHExXr51pRiBBY9xuo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8q5UrorAUfWZRHhzYQxwI+Mnt35mGa/tt4w1hHy7htjlrxS0FN
	7CrZMqSYlmT12YX4NC6l7us8EZLDveXtmEUaXbI9VmIND5Lp9jiG9jUc
X-Gm-Gg: AZFdTZdm2CmOg7C5XZScwEcFuFaW7T8yqy4JlLSjHACVAPenovbrBO4nmsHQQ4PZaiE
	ZRRlP1KHiOB8OQbsY3FdvU7LLWqV9gSb+6gR891nh8usRYGQObktLC1T5gWKEP4eB1bBwHsr+SQ
	6thfnNxTkXVyqFuefGsVGfGWtb/uG/wwBHbB3PxdKqOivR4FmHNl0IiH8oSsIXmw6liH8rHjxrq
	TpPMCzMwBoekUE0JnXdUoVML4H0N+VsouL2Td9LmR/Sy8oLEY6oYWIELFGcFGjqN53BlzrbBB/1
	cSAYqnzM/ihq1II2IjfeYcwM74l0FdqryPM3G7atD8GwZ62NQW7IccfkCvZRW9MC5h/2sRyPwXv
	bY/3bp3d4/V08O9ikycyB8SQeg1TjqR5sjSk6xqijOSnjjy+tB6qgSk9dYjby/guARP5l16zB3b
	OsspQxhzt8S4ITvMc1w5skZNe9kUf4rw+Mo2d9Cf/87uzxrbriwa/EqowS7v3l/QpKArLPxzCcg
	/Hblhj9UBRXbES7FVpECHayCXbbbjGljYr7w7Ubx7B0K7Dss2/yiFW/NvOg24GpHCY5qIMkutty
	UbOppmPdHGwSD57Jddsy3nY4
X-Received: by 2002:a05:6820:55d8:10b0:71b:85a5:c1c9 with SMTP id 006d021491bc7-71b85a5cd11mr13215180eaf.48.1796156105717;
        Tue, 01 Dec 2026 12:15:05 -0800 (PST)
Received: from ise-boba ([2620:0:e00:550a:866:d34c:147f:96d5])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863169105b7sm28575155a34.22.2026.12.01.12.15.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:15:05 -0800 (PST)
From: Weidong Wang <weidongw@illinois.edu>
To: "pstanner@redhat.com" <pstanner@redhat.com>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	linux-ide@vger.kernel.org,
	Bjorn Helgaas <bhelgaas@google.com>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ata: libata-core: Do not use pcim_enable_device() on PCI resume
Date: Tue,  1 Dec 2026 14:15:04 -0600
Message-ID: <20261201201504.1308278-1-weidongw@illinois.edu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <022e98e0c153e1e306fd06bf9198c25f32645389.camel@redhat.com>
References: <022e98e0c153e1e306fd06bf9198c25f32645389.camel@redhat.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, 2026-11-30 at 14:00 +0100, Philipp Stanner wrote:
> That's evident from the *very* verbose commit message, which I think
> should be slimmed down a bit  :)

Fair point, thanks for the review. v2 will have a much shorter one.

>> it would need a pci_is_enabled()
>> check in pcim_disable_device(). I can send that as a separate patch
>
> That's not a good idea. This intertwining makes the API inconsistent.

Understood, I will drop that idea.

> So will pcim_enable_device() still be called somewhere else?

Yes. The probe-time enable stays managed: ata_pci_init_one() in
libata-sff.c (used through ata_pci_bmdma_init_one() and
ata_pci_sff_init_one()) and the probe functions of the other drivers
still call pcim_enable_device(). Only the re-enable on resume changes,
so that it balances the pci_disable_device() in
ata_pci_device_do_suspend().

> ata_pci_device_do_resume() is used in 28 files. Will the parties other
> than cs5520 be affected by this change? That seems quite likely.

Most of them suspend through ata_pci_device_suspend(), which disables
the device, so the enable on resume matches it. The exceptions are
drivers whose suspend leaves the device enabled: pata_cs5520,
pata_triflex, and the broken-suspend path of ata_piix. ata_piix already
skips ata_pci_device_do_resume() there and uses pci_reenable_device().
I missed pata_triflex (sashiko pointed it out); v2 will handle it the
same way as pata_cs5520.

> That change looks suspicious. I would expect it to be unnecessary if
> all that were changed in ATA were replacing the pcim_ functions with
> the pci_ ones.

pata_cs5520 does not disable the device on suspend, so any resume path
that calls pci_enable_device() raises the enable count without a
matching disable, whether probe used pcim_ or pci_. That is why its
resume must not go through ata_pci_device_do_resume().

Moving all of libata to the unmanaged API would touch the probe and
remove paths of every PCI ATA driver, so I kept the fix to the resume
path. Damien, Niklas, let me know if you would prefer that instead.

Weidong
