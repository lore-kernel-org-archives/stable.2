Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534972;
	b=U6JCsVkTCXCZ7fwj5oyYXlT3O2Ild6ZnoB7YQFiGtfL2ZiNC4ctfBzxTp0XDSadHAQ06
	 KALGVQrfwkSpZ1gCoMNEvLYntBk8PaUzev3GzOUIz/r5Nkr5rU5/AU50BgQ2tuA26hbDw
	 GPggDSIisgB3Sa0SeJ3n8qm7wgthBfLqdBrbVWpKy6qdgB6CmhHtDl7r225pjpjeiqRzO
	 E6mf2bMGfTTgc7KTk+5iH7cNItDE2alWj+TOgJKEA+tk5W8Pvse4ZZwUFHsZpPBBKjJty
	 jJQK1sE8BmRDx5HaZnakpGhSHOe6FeTJUElsDB8lYEXjpZhHD0pGsGVKgc4M72TVMgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=33u5J41O93/d6gyhXrMrCim79SYEG1RW/rI+bJbXr5g=;
	b=Ks+tAEKenxQgcoCAXRrRA3qmKRAjvmDCOplh9ptI0CoF2DduatrCkoEh+y8xwxNhGn0s
	 QrRTUfPibyfFA6yeSTnU54Ng5kTbdVvTdN4wRhhls6dr6bHyFIxOTjC0OepWYUm2tVkNf
	 eRZR8jyv9XcasMirdcX6VIoKg6MNIR5XwrF//akKk6wfGv+TjEV4G0zUhbhwKlsVJd8QX
	 KJ6+5ztRbFR6uBX2Kkz+/IUVAgK8mCHucucf9PtANprT4QrsDqA0vvepiPfNEehf77CWu
	 uWKFiKAe+KqxbfwnwOLNHQYSSlX9m6cU7if9AIxXlHbs061n0KZ4JVhRaWCY+2Dm9Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GdV2VeWr;
	arc=none smtp.remote-ip=209.85.210.200
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE3E0606A690
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:16:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE3E0606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GdV2VeWr
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e2f375c5ecso798499b3a.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:16:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797534971; x=1798139771; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=33u5J41O93/d6gyhXrMrCim79SYEG1RW/rI+bJbXr5g=;
        b=GdV2VeWrWZ7hTDA5Xg7GJb7dGr6FpNbSoZeiEuzdixWpVz7Xj4rSXUYdyXgxBEO9bT
         pLra2K8QDJuyKlzP5acrKFMXv0HI4b1+uT8MrH+Hq9C2P3FdFrY5PFaroZJf+V2EZVo1
         VepZOYVkGqy6cLBFNCC0IFoV+/bOO5Z+8suSu3BVjIbKPjhoJ74Cqq1h//VjKUfBEj67
         y6aWJDbpQerSS2Pi9KKEWucseuwjH7xx6OCrylQk4lqO8dF6/huVfhO+Akq8bRs+hXkZ
         ZwW4GF7iiUc9TUQFdeICsJRk4F4146/e0J4VciF7nhzDL8ahO+BD9Q4dXD6HTkrqCmR5
         Qm+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534971; x=1798139771;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=33u5J41O93/d6gyhXrMrCim79SYEG1RW/rI+bJbXr5g=;
        b=OGr9k+lpI/yskJz+0USHdfLqctuBu5trFFggvubY3rBF2iHflApShXZCuZK7urwq+l
         0ox6HQ4Co5zhoyMYZa6yJoLglprWEUoA5z5wO6mD2eICKmlwIZVMrPwyfZ5ivmmZThbI
         +7tELfE4g9izubLzr2ZAAkKqqT0Fafrt1iu836fgYl0uqe6WGKkcrjpo8h/ROaJVbsE5
         jamqWAe59v3Ykn2C6hPKZ3PHJhtDZlVTb63C9kZ7JSTIA9pTOCboPwhljZXLFcR10/NV
         IDvpkSOkp8e7viW8YEvq777IroLwzAUi/wI+ZykPKmke9i2UsLjk3L83bcc/GcX7Q/+T
         v4qQ==
X-Forwarded-Encrypted: i=1; AL+hErFayvK7nRqBu/XRuICAI8JW29quKtuIL15bJn4QtxAFa5kAZaolN2TT8RUvVtfyJCQdmBJ08Fo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEE/wCl4imkEWbf6YYOLRGAf4ZmS7Cv7vzSsDiJiGwwn+upVGo3
	x4v3d9W/H54U/RqRAep/G+GS7+6N2xqlTFZySTv1zV2vFW3Dig/lb6jrR8L9smc1Cu9MkbPNk00
	oQ1rGcWp2ht4vFMaJeo18GrfTVWOd+gNKjg==
X-Received: from pfbig2.prod.google.com ([2002:a05:6a00:8b82:b0:8e0:a61:6ec7])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:1898:b0:8e3:671d:c37b with SMTP id d2e1a72fcca58-8f210ef0a24mr2195157b3a.34.1797534970873;
 Thu, 17 Dec 2026 11:16:10 -0800 (PST)
Date: Thu, 17 Dec 2026 19:16:10 +0000
In-Reply-To: <20261217092430.1332832-1-huanggaobin23@semi.ac.cn>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217092430.1332832-1-huanggaobin23@semi.ac.cn>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217191610.1479025-1-rathodpriyank@google.com>
Subject: Re: [PATCH] cxl/pmem: release device locks before put_device() in devm_cxl_add_nvdimm()
From: Priyank Rathod <rathodpriyank@google.com>
To: Gaobin Huang <huanggaobin23@semi.ac.cn>
Cc: linux-cxl@vger.kernel.org, dave@stgolabs.net, jic23@kernel.org, 
	dave.jiang@intel.com, alison.schofield@intel.com, vishal@kernel.org, 
	djbw@kernel.org, iweiny@kernel.org, ming.li@zohomail.com, icheng@nvidia.com, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Gaobin,

On Thu, 17 Dec 2026 17:24:30 +0800, Gaobin Huang wrote:
> Commit 96a1fd0d84b1 ("cxl: Fix race of nvdimm_bus object when creating
> nvdimm objects") added two function-scoped guard(device) declarations
> in devm_cxl_add_nvdimm():

Tightening the lock scope fixes the put_device(&cxl_nvb->dev)
unlock-after-free, though keeping `goto err_alloc` / `goto err` inside
`scoped_guard()` still mixes `goto` with cleanup.h guards, which
include/linux/cleanup.h explicitly advises against. Factoring the
locked registration block into a small helper (or dropping the gotos)
would keep the cleanup order clean and avoid repeating the 96a1fd0d84b1
pattern.

Thanks,
Priyank
