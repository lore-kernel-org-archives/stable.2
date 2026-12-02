Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213465;
	b=QM8GD+cAcFyHJLU8JDUP1XgimBJ+nhkGctSbEwiNVLcBETW4yx6nAmXeFwbBFjSh98lq
	 aufVUsYcvjfAwjir5Ye6JjbUyPnnwtVqGoOpZN8d6wAuRxZ4inRuOet1h5aOc41LmTRZq
	 wpDXOGOfA57jgQX/eo4g9B3pkIr9vfj1biTN9B9bLX4wsed7zV7VvGwOCQw2GVIDgRGGR
	 96oLtxwpJknCEAL7a3kOg32skzzBKYijcFQNHmlzNNn9seczB+uEy4ruutVNNDiiO6q8V
	 kmgaHewgTvFcbAEJkT8KMxKnL5bhj67g/ajO1p+Hjw49DBetphfsRtFMBrSLViO4W7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ehO+7WTY1zUC/isc6D9GXDNRugnJPffnRDL7Y3Ff+JU=;
	b=JnkcHa7JT3aP4sW8qvsK4MNG718WnIzOpahcBotG9MKfxEj/RKpUI6rOOMWQWQJMzk50
	 +kaIxJfSTszgO5nLJOsra8rgKz6j+mO/e21MkNR/UIxrq/J5U2HnVRWsge4Dhy78QbO10
	 L9lXDg9dtSCoz3CgwuEBVSYhciUccTpfAjV2gfIWUlQSi3tnMafF/XsCDJ6NOJf9kQUQN
	 Eth/Cu/2/KhFlEb0/2X3LYiBhtwkavJpWY8QcPek1u6y8cued3/FYzDzIhWHf42jukv+N
	 BkSBtRbCf4e99WqoJL+i8dFR6AwoB4iMAHIF4m9wZjYI30O6xYUc3c2r2dntseBh6NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lZMEiKTX;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 885E4606A331
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 12:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 885E4606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lZMEiKTX
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38644aedba1so21831513eec.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 04:11:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796213464; x=1796818264; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ehO+7WTY1zUC/isc6D9GXDNRugnJPffnRDL7Y3Ff+JU=;
        b=lZMEiKTXnXJqYgWlkURDBSiq3tuegWZtArNMF3m6vEle4sWuEZyUBCNX807AnVsf1N
         Hz4+SK/mBoxajlNkSuEH5IOAY/BaXGXKdwPj52+HygZw0/0zDWonnvXKQyoiW5Sz6Qh5
         zfqTRep/KOczmfEuix8rjFwgEHrFZcv4Q7hvYA7/9LYcFJLMdUGvw5KVVVQNcpk9PfA6
         kZp5eaCwOoMMdsfKSlWMy9hC0dMeG0CMjkz29UtWctWvP6cqxAa1GtzHNx7peBxaK/Qg
         TthOX+R+GmaF7yxmlVbEq0zWA8AzQUVwwkjVk6hWxoNlvPTlPmkI9yxmJJEkThBVYC7f
         QMYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213464; x=1796818264;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ehO+7WTY1zUC/isc6D9GXDNRugnJPffnRDL7Y3Ff+JU=;
        b=TgrOCDUVlflr0RTQrJSo6ushqrko6CLum59IuKDl7/3Om85S+y6qy4vESzgkcBHsOM
         6R8M3StcBbZZPIEH9HS5Xar+XEant8uygZ4YQjzfy6iS8Yv8d5ftwbMJYiQXIL4pPask
         nZzUye104tqxVuFLVteDux8FLdLaa0r2JlTWmXH7f3FaTYKDTmzKWQvWk86OZVEzxZxQ
         m/duHnZ+4c3JtlcEuDC3wMWypZlyXt8nryyheqJLRKmLjjlgrOAVKKd1N42Essvsac3P
         x3HO12wmDmKKj3wHoQbPoFCOcDFt62JGwZt8VpkyPLsE1l9X7CfIJ2cIjfG/wZ9sRkOB
         sAOw==
X-Forwarded-Encrypted: i=1; AL+hErEjbXY6CL089S6p2pRY9HnCm7CptrWgplamVXKz21kUZdornusEOhhvSLXvgrg5LIBUE1hxPgM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9p9FBzKNdfHxIRAJNTaeynmQOSWxnCO52F14t0BODIzvlnYXEt
	efpy51+JHDrnJ1Trq/PTZPl09ZTtMkNuR/qFYFyiacQApWEIBdMtDVp5
X-Gm-Gg: AZFdTZdth/FDs0pNcjZzMQ342ee6tHEJHxbaowvzayzvE/Xg739U+HlidRu04UiPmzR
	/eo/X2dakJcHCDgSF1rM9qbGB0oyNbWqo3BzSKzp8GndZShj44nue0aTxrBPaYh/9fH+fhOKGo8
	jq765B5o5VXAcKBPzOfk2IFqE1lFBgJ3Qad1Ru3IqHTfQK3oWhCVuU0mbPtmSjoDzgOxmOKKp3J
	dsQnqwuMGxa7B+RG74MmcNeDm8qSAejBJVpfy3yBIC01GnmxxGbVDiZwBTH4lf231Pn4lSbHSF8
	+cTGeV3kTOgpVXsMXm39ezSXSn/hPIyiu6A++MK64fLccM7KNDdU1h/Gkwp7vCB90i/wjZ/0SAI
	aAjEpL2PPb6yKIwzLv2cwFydGBP0ev2bL5reikSSDNoQii8IhT9jU0Gevq/UTMAfj7RbQ0qmccU
	0fmex6i9UT/m/zeNAtejL3CvB78f+rw5/YCcKr4obGOynk+F9j+R5kxJnTLwIaaUU5nQt/7KZEA
	PEqcG0DJDDwm7mL632HduBImyxu46Uk6IQATfLXGpBUI9NkoA4UWAbhMKEByXFqcNsVf8PfdSbC
	ouRc0yqY8cBsi02/F3PH+C5zE/0LILU92OHT8bZxKtVpw6xCD/d+/ulu
X-Received: by 2002:a05:7301:f02:b0:386:a3a1:6f24 with SMTP id 5a478bee46e88-386a3a17d5fmr33113630eec.24.1796213464441;
        Wed, 02 Dec 2026 04:11:04 -0800 (PST)
Received: from Desktop ([182.161.246.158])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e96bdsm110542594eec.7.2026.12.02.04.11.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:11:03 -0800 (PST)
From: JunYoung Lee <ljyoung04@gmail.com>
To: peterz@infradead.org
Cc: acme@kernel.org,
	adrian.hunter@intel.com,
	alexander.shishkin@linux.intel.com,
	irogers@google.com,
	james.clark@linaro.org,
	jolsa@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	ljyoung04@gmail.com,
	mark.rutland@arm.com,
	mingo@redhat.com,
	namhyung@kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] perf/core: Don't expose kernel page sizes to exclude_kernel events
Date: Wed,  2 Dec 2026 21:10:59 +0900
Message-ID: <20261202121059.589515-1-ljyoung04@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202104456.GH2883950@noisy.programming.kicks-ass.net>
References: <20261202104456.GH2883950@noisy.programming.kicks-ass.net>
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

On Wed, Dec 02, 2026, Peter Zijlstra wrote:
> This is a cumbersome long Changelog for what is essentially a simple
> patch.

[...]

> This is a separate issue and should therefore be a separate patch.

[...]

> I'm thinking this is doing things at the wrong level. If exclude_kernel
> then neither data->addr nor data->ip should be kernel to begin with.
> You're now randomly fixing up one consumer of that data.

Thanks. v2 filters the IP in perf_instruction_pointer(), where data->ip
is set, splits out the pmd_bad fix and has a shorter changelog:

https://lore.kernel.org/all/20261202115902.586760-1-ljyoung04@gmail.com/

The cover letter has a question about data->addr.
