Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858598;
	b=gDyTbP6alKoxIJO6dXtZqH0K4oPAhWAyXlKdN6vPVLDDQoNyG4zwPYynMlca0VpjQvER
	 xKeKW102DAD9//Jj/R+8P+Y1RjxFZf+peixxT8lV+HTJBj/HoJjh2A5DlrkaZSJ2s3Dne
	 tDVoqMkWefeAUIq1f3VaGlFNH+wfo5U57EXu8VM4Zjsq2kldLrd797rQmQ1+/cc+bftGs
	 j2SlaNR1GPPR1/XyvoPHQn7slBObFe26GFpYI8gQR0WyVWrshF31td9DGHtznC56pmyY8
	 ZG5zu+KkSiFXkkfGMy0WdfHMj9pf2Rmu/Vn1CgHpXY88UtM3P74Ch2qYennK9dhP36g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=araiCBhEha6neqH+u2eSWCIUgBeb1Ga/rzhCh/3Vio8=;
	b=E5MLO9jxMUPc/LwE1NqYLpzmH2gFEBPg5uFVgy5pe+aQYkOKkPV1mKwuaTMYJ7FvdT75
	 i5n519tyqKDBxt8tajFElVIeD/PaP0A0Unu3YLmzSRaorBfpyHW6juhvurR1cuIw1LyJM
	 VqVSCSnae5+6uW1ktrsyV98eOUkxMqhQw7TTlFAOF2jcIoPpb3jFJ7VBXPOHBd44FyFBw
	 4XqgPI+HmQf3M1QRyIf0qJiylFwQf7Sgnnsjoq6cN6wq8pOaVl1KaxKXntK1TCmAMhkCN
	 Cthv27H4iA58tvOsf3jenEo+OABjgXLqTnWrue9HaqsctBv2CTxNUY2fFhhRZQ6us8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Td0pXygK;
	arc=none smtp.remote-ip=74.125.224.139
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com [74.125.224.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F77E606A325
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 23:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F77E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Td0pXygK
Received: by mail-yx2-f11.google.com with SMTP id 956f58d0204a3-67a51292ce3so372395d50.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 15:23:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796858597; x=1797463397; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=araiCBhEha6neqH+u2eSWCIUgBeb1Ga/rzhCh/3Vio8=;
        b=Td0pXygKuhbYccvFWPW+Ao6J0lu1WPmZQ6JGZ10gYZt9UdNWU1uGfGNcGh3Jy6Z8hW
         ctPsNO1GTfTEonYZ9RletZ3FdnuPJUVRVkyyAjX7D0FXVFltvf1RZdMnjDdy/DPXhcsn
         shPjD+3Z0GE3hbMjuCG9WTYsDtxj9oMwcmwMJgXgOCNxP2eilU2ncBIpJ0pTXm9kJsDc
         M8NJXFwlv46m0tytq/sXSXmr2+Z6IYigpvrPQbncwmqRjaSHRbcSS3iGgAgEk6M5ER7Y
         ekA+C5ociplT80w//HZbOw3EbBh8GFhAoAxxgaD60ROPclFaVtNtM83LAwqMFsWaFOM2
         QR5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858597; x=1797463397;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=araiCBhEha6neqH+u2eSWCIUgBeb1Ga/rzhCh/3Vio8=;
        b=xeTv2TWH+5cqxCEtG3qQfJsb1PXJapqcqL/4ilKzNOeXFBy3QdHjpdBQ2YGxs3CE9w
         IagaVXBOJjCi3ZODOH/yi1PkN/sT16Nqgqh90GM+ShfG1Rg8U1tWLyKDvPsMZxAeviYJ
         5kQZeGtW/qgLZkKZvQtE6OP6TdbrVHrM61FhGBeZKIpY0EmOYLBraIHSdI2ZMQj/Tyvw
         9n/KqhTweAALbBrzHEQvSycf/UmuM+OHYeZOF/pndcL/1IV+qpmXxjeKeUyCnajABJuf
         ZzRk0LrXZF4YukKKaJD6jv9tsJBYH0r2mqkcWeWRZX62fIdqOf0GlKjldxTwJOd2CQvn
         pSbQ==
X-Gm-Message-State: APuU4Z8zPjSD51QvWvfcIYFFk4p581yd3yw9hgwnMONqCB2+j7yzJblV
	7nosomdNj+LKJRyYBQM1yywwR4oYZnkcaKoIf/HJ2jJwI3x1Uk1LlX0=
X-Gm-Gg: AZFdTZcVDGlDvWcXy/r+iHx68trQmxYFHO8EWkDMKW1s+9Oul5Z/N/4S9FWVRpn0w3Y
	SzigJEGo72nv6w2Jys6mnKG4QB1F2tCz4/ehTzLc+kXsdThHq6pLu+E4ZRmzqMvwX5HEw6hhKwP
	GzxR1jR2ec4goh52LSiAbFqKS6wM6eAp4mcSlfqzy1lg+N0U1lezc8WNv7SUjr49fQu3/ocVgbr
	GMgC5JopKBQNac4UVo3JB1TOi30L6FNtU4PvocsGV8H6hVIFZQXL5hY+Xf41ZhRgSLueqcb1kPH
	Ng6X47ISZzE5I2WgDs8M4SNpBtMHVpoRCWuZ05Y7HuMUJXN+PTicgjz9Cnj/+vjX0b2dS6Z8pmp
	+TfEUM+5IJQnA4BNO96KPsdE4X3ovkF1hNJfLx0GzrE+kFgOWP68L9xgWOuNBzFMv9mXX9nM94Y
	cguL8bCym327BUE17sxAJgyO38m+MzXnhCoaCYYqXIZwJS5pC0+KC9AbALuo8KiVrBqfYnN11Bi
	J+ZRL6e6l+EDAW6XB+UVG/yDmK+iule6dxkR7wys8yCFvOpzycfajeVRa6hxQnCP+HMsje3Juft
	/AEHDATJ0rZC0rYcpPpV8FeowAoDb4ZVFKK7XfY50blZfOmHhmSABfobdsaGvqqICnuidA==
X-Received: by 2002:a05:690e:bc1:b0:67d:ea17:7b19 with SMTP id 956f58d0204a3-6802dad8269mr1862522d50.33.1796858597416;
        Wed, 09 Dec 2026 15:23:17 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:9881:7b8:66b4:e3c])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cb14e8csm2034134d50.23.2026.12.09.15.23.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 15:23:16 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: stable@vger.kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH mm-hotfixes-unstable 0/2] mm/damon: fix infinite folio walk loops from PHYS_PFN() info loss
Date: Wed,  9 Dec 2026 15:23:15 -0800
Message-ID: <20261209232315.96620-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209142639.87202-1-sj@kernel.org>
References: <20261209142639.87202-1-sj@kernel.org>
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

Hi SJ,

The fix for node_eligible_mem_bp reads correctly, and the sibling
damon_pa_phys_addr() fix is the same shape.

Reviewed-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>

Thanks,
Ravi
