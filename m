Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797834443;
	b=4w0AQQXtKTsr2G+Ovi9hwZykZbKCfQKL7X+uWpAN7rDATxPi97clJ3IWLeAjc2McFDSM
	 2QYczD2zZwTo2ppbRJKW9eD+bH5ZDpAHkCMGUKXU4wzV5G8Q5lTru3nrbXX2vx4Da0gW8
	 JITEWdeT75gBKK3xr3mupoJ3zWbUBEyEwK/2DitDNycnLh/m+e5N4WaJHZLZjX6znLKhf
	 N+P3T+j3+02C04yM+MgK160SEZZp+B6G90RNTznZHzW+egkcnNffBz8brSvjq+sqhmiAK
	 /8r5OBlEKXvZHK+faLmI7dAxDlvVZ3QzFw6CnS/sO3PZUWoozBniy6IL7ItnvO917Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797834443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Nn5oAuqILSwcT3+e/0JAIbzgszFyvfTi7A+Cr9OFnL4=;
	b=5bMbXDu3GvQ5bM2I3afoo1IyhHRo2LU19+KaM19CFmmU3G46aOyzUHkLIJjy2oDz9ekr
	 IQSA798YiFCe4klnDh2tJOXx9tk6/b2kWx2gNteA4gf+y7EtKZe1dKow5GUDvc/tRZsld
	 vccK0bsddj9Fcq2gcOaprTS+SANpWy/umVh6Ap2Rf5tQMvScgYSwDCWN1lpMKIPzEflX9
	 eItTjdpkMmcgC4OeIjMvrWdJBmpQJqBGom38XS8We4dSt4ThkTHrhbKOm528W9Rrk5dit
	 abW/imIyObVl6+EzWJG9mJxqJXMmEIhIEWLzFQOgR2s1q1xfwuf6VYODJgsU5j86v/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qE6drIbd;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED004606A33B
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 06:27:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED004606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qE6drIbd
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f1426c0ee8so66342155ad.2
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 22:27:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797834442; x=1798439242; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nn5oAuqILSwcT3+e/0JAIbzgszFyvfTi7A+Cr9OFnL4=;
        b=qE6drIbdSm+NvpdUy0uVcT7NHaxp2ExcJXH2sWmGuizwyROUBFnO1jm5XtJcKL3A6X
         HhF8xSw2zQVR5uBTyW7fH4L2txqHXQoBAhltbetGuK1X4SDz5RgcY8NxdUjMDHbFu0a9
         RnSmBCgoJERhc1ZRY4ySyHA/bMxfDQVhHuvaaHbmP0ZfkdzHiv49qZfwy4eMTFvk55sj
         v46YbYe9OzIPvCLv47Jo6k79I3brvLuYtgZPzzf2YUCJ8g+GCTPK/ZZ3jYAlQ/M7BlCg
         J9f7g1EsqEJlRX3OWNWKfd81uSslvmS+U97+g0OY7dnCNpiINRhsy1ezOutXsLdWF3HP
         VACA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797834442; x=1798439242;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nn5oAuqILSwcT3+e/0JAIbzgszFyvfTi7A+Cr9OFnL4=;
        b=dOGJ9qGFnXKm1D48q7nBBZW76VSWkgA4qGEpvERfjtWv8MsevUg6WDZ5TnK1o7aoib
         t9CUP3SpJzW5ZxBI8lHFsbZDGXECsvRWZOUcNdopb5C2VdHhcUWT1/bSGOfK/MXLEpzJ
         VOUt4sSVANRy7D//skmSQ6mgLNfP+7NtaDqAFgAOBMQ9WfVb8BA+ycaxpQcxaMdpz6zX
         PFdvwrieorFqgDoLjZJLVj5rH/BDLaENg7tPv8C2GjsnxbxEdVEs2F3J0+hE2kGgV9dI
         yrqvTD8R3MiLjAasxZR+UQ0vEe9t6ylWYrdG1d2hdJc8fhCpjGVHRzqY7KdgoutTXeqw
         btlA==
X-Forwarded-Encrypted: i=1; AL+hErHYG92hzd+ApQcq0y4SDW27W4YFLqJM27EZw5/Q3T4XC4rrjzicqTOt71RYR65JVIBLBQrVOhc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1QHsXAQnO9rBKrgdtfBAzA0Y30bIdlwy5xaFMeOHhZSzx33Vl
	od3Bsry5x2BbCI5VNJO0ik2o+HFyW2wdibjTKng9G6CC4K/P0QagliZGNRYptqR6eGfuQIllboz
	mQcYDeZVYYP7G1wSQsLjZ49YBUlRWNAJBrg==
X-Received: from pjhk93.prod.google.com ([2002:a17:90a:4ce6:b0:3bb:7778:db05])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2704:b0:3b3:ec88:72a6 with SMTP id 98e67ed59e1d1-3b9b6540e30mr4380153a91.3.1797834442199;
 Sun, 20 Dec 2026 22:27:22 -0800 (PST)
Date: Mon, 21 Dec 2026 06:27:21 +0000
In-Reply-To: <20261220145252.12310-1-runyu.xiao@seu.edu.cn>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261220145252.12310-1-runyu.xiao@seu.edu.cn>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221062721.3267342-1-rathodpriyank@google.com>
Subject: Re: [PATCH v4] PCI: shpchp: Fix poll timer teardown and cleanup ordering
From: Priyank Rathod <rathodpriyank@google.com>
To: Runyu Xiao <runyu.xiao@seu.edu.cn>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Jianhao Xu <jianhao.xu@seu.edu.cn>, 
	Ziwen Wang <ziwenwang@seu.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Runyu,

The two-pass cleanup_slots() split (pci_hp_del() before draining
slot->wq and pci_hp_destroy() after) and serializing the SLOT_REG(i)
masking look good.

One thing I'd fix before adding Reviewed-by (matching Sashiko's note):
taking ctrl->irq_lock unconditionally at the top of shpc_isr() puts the
spinlock on the shared-INTx IRQ_NONE fast path and lets shpchp_release_ctlr()
hold it across up to 31 MMIO read-modify-writes to SLOT_REG(i).

Since ctrl->creg stays mapped until after free_irq() and INTR_LOC is a
side-effect-free read, checking `!shpc_readl(ctrl, INTR_LOC)` locklessly
first and only taking ctrl->irq_lock (then re-checking ctrl->irq_disabled
and re-reading INTR_LOC) when non-zero avoids that overhead.

Thanks,
Priyank
