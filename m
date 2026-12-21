Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797834442;
	b=zC8MKWwKLbl3dkUB7OQqfO10y05GyR3eJrFgiYQYxOds8ORdCNqP+8ChHpbC0+GENlkZ
	 DuRzq7ys5SLjPgiawHrtXPb9prFuiJTFuMTuEuztEdtiMNldxEOTwF4eIYmJpGmtEkkmu
	 nSVg1XNwlTj4SyArC86Vp72eQ7leQFkEfLoApOun+sKAdG4S7neFwjpAMYawYl6JXPMpH
	 dlFgV1RtJIjp42Cv1ksBMVtDvaYHIsEE4iVoFevuuW/ECE8qFmr8Wdv/XYHv+Tqlv7ezj
	 bpVfbbLqXfKglAxH6T5MNvUDqEzFNEoFci0EUEQ975/yDFYJRF8a5v5cnravDEeOyng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797834442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=3lINUuXrVz+YXXgtsKpVkZo2iTEDgD9TDvw7UewR+Jo=;
	b=nxWENZgwtSSvUWueMuCPosvkIjj9ox7CEza3JjSyDTgwYeSUplsDr6Ij0ZNrGH7Zo/uX
	 kh6khdVltVAGP4O8qev296yAq0f3O5lCGhN6+VaLykpglqS/6aSqUJHDIPlqQry4C/Ymm
	 IuRFM8yDSDUPLQczreWzYQiU1dQwbiIUdDJHlkPVeOzewQ0qXLWQ4pjXOdFEwNhfUs65f
	 TwH+DeeJIuQXdqjM8jmNVsbk6S4ruYMDmYn7GzPOGUGQvqMuDyV7uVqI0V/dhkXHVdfYR
	 miEoxXtBy7n+2g9rFTR5JP5dL8B0aqp8WR/0z7dSBQ8s7+3pEJOUZqIqKzE4n7Rzd8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LZgtXbGT;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F093606A333
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 06:27:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F093606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LZgtXbGT
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f731a544d6so7474845ad.2
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 22:27:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797834441; x=1798439241; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3lINUuXrVz+YXXgtsKpVkZo2iTEDgD9TDvw7UewR+Jo=;
        b=LZgtXbGTTJRiNBvLqN2n1ZTIUKB2Q8Ij4wzAz6qhiMCIeAv7wdhc+QxSNUkVoe2z5f
         vFs1PX8XhgmDGiR8lR2bQfZN4U1VmNgNaS3qLZ0kmHiy+cX5i48Vg675IdzNZKHENenl
         D+DVn4gAk2xY3xtdXEel8vp39jf5q51Iqgak4yrer4q3Si/7R+wjDf5a2nDfVaLQc4Xu
         Bbm20Lm+SyoxtGF7kebB20tLJeIjP+MBWp1t1OiKBMpdBpudmxwKA9ssT2wFtWeSbT9P
         KNMPEfjHeEQSreNpW4yatDqMvdEG90Ik0VSvlGkOpcWV4K7IeplDLN/027S+GG3wgdgV
         PusA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797834441; x=1798439241;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3lINUuXrVz+YXXgtsKpVkZo2iTEDgD9TDvw7UewR+Jo=;
        b=COoJ3GmUBl7xecqCw71X+i0u+CHj63JM3OjJYzv0GMLTFYrGrgCQS2gyfOmOx5TK0V
         I5ygGUiv+Wg8ee4Mlm1pE9B4e5GBBM9xY+1eOvOvn6cMI1SqvS3ciWlwcU2+1UCQB901
         FgEg6f87H5azDSeRIZ7Kwf3acUj2zO2TEDdELyeOb92j/GfUYJfdxFa7txCHzAo8xgBs
         hp2b12ujDSlOA+BoWCoWh6rPA9FZQk24a4N/6OOiSM+4oLb9w7NbZ0wdyvwgw57MhoO7
         uMzNv8tUbb81zuHriqmYlZKqavHVc3KRPSGjg55EsKq8DKTJrzodqP8OeoYjK2qFb0rv
         fBDg==
X-Forwarded-Encrypted: i=1; AL+hErGf7Y+dfe4MpIeEnfIS32ExmSOGoulf1AW8WgeLS0nqKIHFi5zJCIj5CW9y3MDRQb7/sDX70CI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgBgkjkbAzsHcFGeRHHREOOOgRCyhII2Kgg5p36B55ZE4n0DNH
	Ey0TfsO4CGs9zRxWkU/LKFpbKtnOB+IiKWRMGwG5oJWEVHRQGrus0T+o9X580Va8vaJh8MWfwV8
	uhM9nCaLd6rjuQws/rrOgI7fRJvp8Tl7uPw==
X-Received: from plbla14.prod.google.com ([2002:a17:902:fa0e:b0:2ed:e740:3702])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:ce0b:b0:2f0:4f8d:376d with SMTP id d9443c01a7336-2f58cffb89dmr46772265ad.37.1797834441284;
 Sun, 20 Dec 2026 22:27:21 -0800 (PST)
Date: Mon, 21 Dec 2026 06:27:20 +0000
In-Reply-To: <20261220055753.336779-1-huanggaobin23@semi.ac.cn>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261220055753.336779-1-huanggaobin23@semi.ac.cn>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221062720.3267041-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2] cxl/pmem: release device locks before put_device() in devm_cxl_add_nvdimm()
From: Priyank Rathod <rathodpriyank@google.com>
To: Gaobin Huang <huanggaobin23@semi.ac.cn>
Cc: linux-cxl@vger.kernel.org, dave@stgolabs.net, jic23@kernel.org, 
	dave.jiang@intel.com, alison.schofield@intel.com, vishal@kernel.org, 
	djbw@kernel.org, iweiny@kernel.org, ming.li@zohomail.com, icheng@nvidia.com, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hey Gaobin,

v2 looks clean =E2=80=94 factoring cxl_register_nvdimm() removes all gotos =
from
the guarded section and ensures both device locks are dropped before
either the put_device(&cxl_nvb->dev) error path or
devm_add_action_or_reset().

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
