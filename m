Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798195351;
	b=GNLkgPIXNAjKDsphVXzRC6rc1LiHp+iGz0t3u9vGR/W5D5aqL2uf8hBXvaCrdNdiKTwn
	 1jJiB6D1Ec/rv0cGyTRhv1i32UrlLil1QClze/a3n45ul3CcXvnOxyVQElOFe/Y/MY+wY
	 m7EuNHI1gAgfOMWw7LwFGix8Y3uo/GpQA85g+LqE1PrLApa4ioHL/TgxfE7/46XdplThy
	 7yWr4adNBjtXrtgVqXLbT+wkuV+rGdmW9uZ6paqstQ6oKxOFlNjnC9xUu7tEKAGtNOyhQ
	 HF5m7lVBzaYXe6pSPsoPhyI9FkOyKHWk+180DthU06iv2qVuNlkSIHIqdtuF6eYBfVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=sjDzlIN3b/URvHVWPhQ+G6L5KFN1VXcU4MnctxSw1Rw=;
	b=eh4uNDR7y5TzDK9UEMA1pG1ebFCEpiReyBKcpiF4hoX8sUtb0dASA6w6OZaIBFwj5inc
	 WxNF6JOwe2Zd4cQx+Kjfd+F43CZHTbWUgzlSvy4Klojc//isM2wkUZI4mT32gSNNX6AE8
	 XG3ZX+Fd+3uQBJhvGK1ceylaapIGAhw4KGZWQ5AHHxV4HEbNmHTZcnJClQxBLwDDpHZcY
	 l+L4tG2X1jVWUr2umq/X1vKZKyarvR84N/VWky2osfe2EgzaHzu43JCdnDECi7AmqlsYf
	 AyQ4odwFWdO6WRB4syVYoMEO7xi3SrDbPH25ZhiMT202rp7MY7XvPAN1bgoJCmV3I9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vq7Z6lHn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 926B4606A321
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 10:42:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 926B4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vq7Z6lHn
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f76bb5e893so26618855ad.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 02:42:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798195351; cv=none;
        d=google.com; s=arc-20260327;
        b=WT3YbQM+BRvAzuzOMu0EtuYoCy6rY3/8n8Qfh2nL2NsAowGAqIyOwQEwHK/QD8EShi
         k11yWj7p4pe4hMdinQrlv8hP2gHk3iWxRnnYOxf6rG5HLDdIlsUrvvvRCZTM/T+5xkiA
         RYRmyTCir/qbwTiof1PWGl2FqZzRJDW8lbx9fKt6c40Jw6G81oZehw8mIRgR1fSE1mxR
         +PsKAXzp2HtHVmN4sQdLc89R5bdPkoHMMOxGlxAZeqm+ZDh+3Pb5RZXl7Tvf8k97YxD9
         0bsGFRS/B3YmRHYCjOD9kgF0AWqjLknDlZ/B9gqBR2qZcXHQY2o8uwqz6TfEN6YE6Y02
         BilA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=sjDzlIN3b/URvHVWPhQ+G6L5KFN1VXcU4MnctxSw1Rw=;
        fh=nqWA2mhaxAtzLSdzh2vAfL9ctuWKHa41pNIqM3SYfOI=;
        b=PqFQzuw5gRl4kEL+inU/B9zc7fXHBU9Nde8Z3r6svrmBrZJl6srDZ+kIm+SKuahic6
         BHcxEDGi0w2CunBaLddpCLdqMWkh/ipXmzoSEad21YZ46PWZ+W8PM2tCzhdgknJ4xrHj
         7qDdnM6eUnujbQ0qeDAuKoteMM+Q/w3GsvNefCKKszO/zI/kQrNt4RFNq9IrXm4zleYp
         EprW1cBvPMos7veJu1b8ZhCjdc+YXm5ZStBUYR79dJw9pzQrD1mUiBYIIf54DlD2hR38
         7VdUzuX9YbPvtv+wUZ7tlxjer2/4bmRIpmpqshdT+5kZkPILc5dc7Hd8ki2x/Zq+877D
         JXDA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798195351; x=1798800151; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sjDzlIN3b/URvHVWPhQ+G6L5KFN1VXcU4MnctxSw1Rw=;
        b=Vq7Z6lHnvYuz64xijRdIMcxPicPSD/y7R/DWH7ZRZPkwLJYdYoIXfDc98NSFafjv10
         KypEr0dS9gfeMEypGSXt+CJaRJ+PmRKsdQWtU+GCJw//v5XQ2sLFXCb7nRAhBDTnLqPh
         Y3e80QxHxUGb1iR9WQn+xiIib62Nj+jUetWVYFu3+a3NMXRhSPHXgE2uvA46GuvuGxGD
         0+TA3AUcYQauEW88oifnKoyXcZC4+g9dj1gk8acq5sLhvfjI9tYcTMWw9sLy+chhyJ7m
         1P0RGkIInhSugIi9ek9IAKVxi3iEk9EVwL+uH4g79tf/eVPWrdf+i4GN9j8Q5y0OqVS1
         4x+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798195351; x=1798800151;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sjDzlIN3b/URvHVWPhQ+G6L5KFN1VXcU4MnctxSw1Rw=;
        b=xXXir9KBWET6IePH2sIN/ibiuk+shyjLB//FD1zZSyW5QtK4JDwSJ4YWM7t437hf5x
         ZHSJ9pxmsxilRLCEtKchnb9ArZV8T/wox0z5Pxhz+ZZ0yOW+KwNCIkyUKbExCIzj6vz8
         wt2pNDYgoqRM43nexe1bPdOhVj1oQovpFVZtR1/sT+o32dHSOzsUN0vWOf9tK4UjF79R
         7cSIebAOBBlztRcl9gX31NN3wyCpNlo20TfUtg0fDK0MiE92WUDioE6ozPRMQ92vuQ5X
         YzVGxse3660KAQnfAy2SM/Z5akizdZ/dwZsoxGwKkwnGjESTRaq3X+dnccnr9PFLvrpx
         p7YQ==
X-Gm-Message-State: AB4q+uH5xhqufBb/5lx9WF7I8tGMzJz+5AqGaPs0IIe1HHigxjzoPX8t
	sX8qprm89f9YXCVTRaRA5yzvgElBi7cmpV887aPTDwlrr9pY7TnwSgx7xtEtJ/8Tv63q+bDJJji
	REBoK+rFLMQoKPkFpM2wabWosAZEOZCTCbSC5iQ5YzYLe
X-Gm-Gg: AZFdTZdryqiLScoZMXB/W7hrQDIlkv+rcH13OmGmDSDPdw1YAUXXNVDeQT3NoCzBwgD
	RZS38Wglk6dzoFbTviDANdmFulj0GLL7TI81OXzxr0JRgjHgoBu0uJR2rX66p5VdmfQI6qkFmgw
	mBK+bTOVWcpbdF3/SyNnogGONcmqatdhCcIZVfmwbEkGsMI+UsAV9vIf50srFOL0pH/FND728Q+
	maOi4MtLydmHCCywvZbJMuBNOhZazX3N+ozyEzYI+58bGxPIZ3jxamEmIG4No6Z/3oW4roMXDtn
	7ZWsuInuerD6LCPJKdYLgR6X4H+x3GL9No6bk4253g4aGbRjEHkLS6AbBjWdC6jJoFpU3O4DZtC
	7JMhrajHLajwzRRnx4bYzDwcaRpN7uK1gXJlAqDN4xHZSE79F2AAzzdSwKTiRX/5xShyyEvkFdk
	N/xJgo4Ud34kJX7AVfqXS+4+b0FY5uEII0fA==
X-Received: by 2002:a17:902:ea0e:b0:2f0:3c38:9133 with SMTP id
 d9443c01a7336-2f77236efa2mr96059565ad.43.1798195350832; Fri, 25 Dec 2026
 02:42:30 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <6b9ab8fa-b483-46fa-bb93-6940b4b578f7@floating-gate.com>
In-Reply-To: <6b9ab8fa-b483-46fa-bb93-6940b4b578f7@floating-gate.com>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Fri, 25 Dec 2026 10:42:03 +0000
X-Gm-Features: Aa3M54pJkzZnIFTCzFylSaz0MTqLRHDtLeX_s-GCGkJTIhgrBe9vg5fmhdi3-GY
Message-ID: <CAAxh=jvMzahSh-jYtq942aigQ-JCJwD5c2KFPoHo3UDew+Sj4w@mail.gmail.com>
Subject: Re: [REGRESSION] Linux 7.3.11 boot failure on Radxa Cubie A5E due to
 missing pinctrl fix
To: Kanta Imai <work@floating-gate.com>
Cc: stable@vger.kernel.org, gregkh@linuxfoundation.org, 
	regressions@lists.linux.dev, linux-sunxi@lists.linux.dev, 
	linux-gpio@vger.kernel.org, linusw@kernel.org, sashal@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 25, 2026 at 5:36 AM Kanta Imai <work@floating-gate.com> wrote:
> Could e7876aaca263 be reverted in 7.3.y until the corresponding
> pinctrl fix can be backported?

Yes. The three patches of the series need to go together, but only
the DT one was picked for stable, so it is better to revert it.
6.18.y has the same problem (123a453356bc), please revert it there
too.

Thanks for the report and the bisection.
