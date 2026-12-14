Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.222.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797274769;
	b=Xl7Ehe3XjeuuJfI8UIPSXPgHCjiVIABi65OxOETPo3ZyMNHJgJc3RKgV9GHUtdm3zYyi
	 QMXreZh+mfiiNlHA2v6DXxsf6WnOxKJrHfWcZvVnGNcdmW76QOnriWCBzQbfkUIh9frdE
	 zVvegYTu5PquOPufeMMBGhy7McjJopJ1kKKDXLXbrsNYFJ/r61qCjcRaPewaK2gaUhKYK
	 hlmxuZy5y0WYGPNatPElV+sNiGdphu5YX0b33chhw8o8zTAsBH8OCFtl8H1NXuH0Pf3cd
	 +fG0jfZnW8APciVbJSGdPpZTJ3E7lDkqzLnt1lYLM+rCGU3zX4h3jv2hi5X5yXn3s3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=NDaqPO4XheHmMvrFdaVJsyYnM6OsBTWPQumANiw1VBw=;
	b=X2osMuayDJ4lo6uV+g5+Yf12kGxigLE0Mt7rlr+OxBuzAenMjRjLvDDhYoK+iBw0erAu
	 ODcv2uihC43+qEuuKfjdxEBMaqVTjQp4wvV9Q3hlNELEaEJcgZ7gcFMM7WYKLDQ7qM0KS
	 nQruircffUb0oVbLX81oaBHtS8iI/hTH1vcDcgzZk/b+QOYYLaK9m+pRP+dPtmN+wX2oK
	 VhbnTtTUK2/g2JaX1ZMfzk4fNU/+BEvr56BMmIKcuS75SPUJnW2XTmTxbZft8C2mwdAor
	 MKk7KomA/Wndr/nCrf64E+wG+6SNAtl20R9eLcBa3hJQkjn9B6251UMvsjOapwY7gCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kvz3pFrY;
	arc=fail smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3C3E606A31F
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 18:59:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3C3E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kvz3pFrY
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94b067cc4bdso257125885a.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:59:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797274768; cv=none;
        d=google.com; s=arc-20260327;
        b=dNbyQxUDQSsTHx9RmHRUQ9OWI/iC7dZnWthgrAphLnzRfauqnlXIAaIeA6xDWVZKUn
         A9XJhsJ6V9KKJkcbzbqz8zBmvOwfTT8s2wW5uY8kXBe9iub8H3nE1zoRw4/GYskoYkYl
         cgh/PM7S64oNxCCfzK6KZEkIBOYmxr5xRZHZPuhwMw/rhsRlHsy74QZKMAhLIx7AbO5T
         /t0tI4DG1yrpoQHvxrsNau07OZa6R7ZW6gMbdVs3tQ29Ug/38vFIB4rjAx6UpPlJKism
         M/M0sfBnGKhuApCcZX2SlVJp61uWiOUfHSfBgLTva09nM2vP0voZGIuPS9XKTE4YcZxW
         8+kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=NDaqPO4XheHmMvrFdaVJsyYnM6OsBTWPQumANiw1VBw=;
        fh=/9zGbA4DlCAEyyTw6Lur6N1wa1dLwiEff7J97T2kIy0=;
        b=qRGuOVwOjn8gP9itGfR7bBojNuoaORbRGyZm9sQhbdrgA6q7VmJnxZfV00yPsJsXHR
         loZ+uayBkBPsiFZVUxu1Ksgn+RMixxOAC0ZPS3inJs7aj/eNrHIZiCAeFReQFnpkyttQ
         eyih56ou38DhsGKYX9LQuzFjjTW1p3oWsC0174R6+pLAkL73EXqKc5s1VfZhibHOQHbd
         PmCzvQshjARE7eUNCGCyajG2fe3Be9NFklfaBimmEh90s3zvMdC+OC/pJvhQLSz140JF
         plKGh2F8JItV3WyRDbaC9zK6R3lQmlkBY7JRZa2no7vuhMVxPqU3njyjgYzPrz6GgToj
         tKIg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797274768; x=1797879568; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NDaqPO4XheHmMvrFdaVJsyYnM6OsBTWPQumANiw1VBw=;
        b=Kvz3pFrYCRTzgmZK4l2ziqov09TwVhseWQOrmVA/qzjmck2V3i+yrjBB9LhG1141QH
         WqJLQ3dwiIAoMzFkMhip/S/eWcyT55/lKf21FP1ExEsErl0L5JzO8AZcWyZq5Xkz4a+k
         NbNwszXL/5o2/8fH9Me67kdJ5bJ6MdlsLLSzVABmZK0t1hhAVCv2sBf+ijN2/Iziy8Dw
         4m7e76m9MvEpnl8NjYltvEFThcOqZby4SQSoHv4Nm9NoaVmoaDkEFaMcrwkV/KLtRVYI
         /FY1Cpi1HgY+MqGiFTXV0LDA1UngJKczeSzHoDAFqYMMgjdRG2ac370xC2s89JKlgvNa
         m0mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274768; x=1797879568;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NDaqPO4XheHmMvrFdaVJsyYnM6OsBTWPQumANiw1VBw=;
        b=auAzLIKwSYAOyQnKtgouc4bz4k1Rq8G2zjI97y3jqb3FK753FiIX5m7cOPY5LB5om4
         U+cfzdXmAWXRM7S2tKWiB6RY5q+bTf6cRlRQuJOnThFWKpwIIMRRp2ParLIOOksoBFGg
         phZFMGE7rsdJOmiYtyx9hepvSzTNVMqL9VlgSWbq2tJP43ZFpQ6Qm4RmrgCjDwBlElx0
         hWrkCitYZVmeIvGGPP1ZM8jP+Ba2lTXTU0XQFgC6nLodI+j3H3qXDWki3CgWBYrsFZ4N
         S2nReA6r5zYehdbt1OLbi4iDOkLknZHPn+I14XzAC/VSazVNxP/6Da0IGi+GJAWVZzVs
         jp7Q==
X-Forwarded-Encrypted: i=1; AL+hErEgi5klq8enfbtuogBjbFr/YoOdd5d7zos0xuQOg8ttzZj6MhSbz3yDuM+KdLFIz/LVqJYRZjs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+1TVQZvsXsXDsK/Qu1VGACNpDdTtkxd9g5u9KDWXPVctr9VRUq
	cDpkcf4bjr9Dxgkx2yZLT00yOX3ieizqIM0+Fmlp/ioW7wh3pFSvueU3KNcbSOX7s0J8lbLhpQ9
	zr8O++NhSmWt7UcETJrmy+MmMMaguSDU=
X-Gm-Gg: AZFdTZfJnWNum50f8LoFQMuxJ7Flrnw7Y+nMp/uCFtCTlLj+zMOsZWk8Ko8pWtH9LgL
	iZKiZt8cWeGEyixYddp6JmjyIViEf6OFtb9eK7oI8tyQTPs1GRtDGPd54RiVDXj7MAR1OsyGE2K
	JyclZEfrypnnzbhIuSrMmmdR7fjKWgCGDww8Wx1L/CjScUgruiii+Xz/8yRfKUB1gCZhaFXYVdK
	aEdck+wk5kE3Bhpy5wKkHXVWsDu7nXJNkG4TnWSVchMccLlO9JKsMczkLSdQuu71bfJlmEEQcgQ
	z/eObLmCKtfjxY4TmLoQnAFgvr3BXR0PoK5R7Z8gGyh7mr4U059LWdVtthmD6GBfS/uosg1/d6q
	F4ppxOtMNTOt+7h2nrZvMNdzYbMwUezvM8Ovg5gARiI7jVTINRo4eTjMUIZr5rawMdfafok41cA
	==
X-Received: by 2002:a05:620a:4bc5:b0:94b:e58c:ddfc with SMTP id
 af79cd13be357-94be58cf0bamr730951685a.14.1797274767950; Mon, 14 Dec 2026
 10:59:27 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-camss-clk-bulk-pm-v1-1-97b87738f212@gmail.com> <ce86d792-23df-4294-888f-d27fd92467fc@linaro.org>
In-Reply-To: <ce86d792-23df-4294-888f-d27fd92467fc@linaro.org>
From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Date: Mon, 14 Dec 2026 19:59:17 +0100
X-Gm-Features: Aa3M54pAASRsyRnmBwvuZIiuQAAJJblxgWfcpV6ErmBrDh5hrWUquELf-JTe1AI
Message-ID: <CALemegGAJP=ac149fa5YF6DcWo1YOb1ykBfpQQ4aAWEPOfvO7w@mail.gmail.com>
Subject: Re: [PATCH] media: qcom: camss: Manage shared PM clocks with clk_bulk
To: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>
Cc: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
	Loic Poulain <loic.poulain@oss.qualcomm.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Bryan, Loic,

Ok, so I will drop the clk_bulk conversion.

I tested Loic's pm_clk v2 series on a OnePlus Pad 3 (SM8750) with my
CAMSS patch reverted. The shared CAMSS clocks were unprepared after
each runtime suspend. I'll post the full results on Loic's thread.

I'll follow up separately on the two icc_set_bw() error-path
fixes, one to undo the earlier bandwidth votes and another to
suspend the PM clocks.

Thanks,
Lorenzo
