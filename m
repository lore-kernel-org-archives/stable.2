Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796663831;
	b=KUoLuSC3lhpBCcKf7vOvWDllkaHNE9VWJUtFUxd+GGYsKQqa8EcCTCY+CmMmn8vDYRrm
	 42jaZH6Ubin8qE4LCzTHdlVIeSHUtKe8qrAlcBLw2iloGwtC9AoCkbFbH6k5WFxl4zXup
	 /+SDxf9C/+FZONJ+pu2x92D3rej3Q1lkpeyo3ycXSA9vCXncGrgkieKtkpWOy5KXzCPQB
	 T3IlCy3MG6VENIUPKArosQqm3b+k+feAtAHfMa01zeE377Gy8hD+oIaJnnqoVEpsVmP3W
	 rVoaWvEFhhN07zQwW9F43iNOXI/Rd5iTuMEeQbUAqm23OKfKMDtZkp5F4ND9kjk+3bw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
	b=ZCcNKJ52kgU1HYfy+seGzEToYcoztKrVQ3Er5R3gXMEMZFeFy2MOUeufG8berokc2i+l
	 0tIN9aeEzirN1wlwW4t0ZiOHQHDRirvHffgOIDrjz7jsZUCIk8Tn6eSt4qBixgI5UzNck
	 rH7NmVat5cwzWdhhzBa2xRqFD7RDKQvYqyQUEpSm3NQRiGOE3mId/ETK8ZV79mhfTUbDP
	 ou6rVYtifWD6P3oXojz68fSU2v9VNWXEfFM51IrOTR13wBcE2EbbEun9VfCYpC9x5uEfM
	 4Alkwr6SWP3UigjUcMWTcNH6TrG9TuLP2oD6DR6guI0Snf5vDSeXp2PHPnan+HuVsPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="qFz/4w6G";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF2D606A322
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 17:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDF2D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qFz/4w6G
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-4d3796f9f13so2039814fac.2
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 09:17:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796663830; cv=none;
        d=google.com; s=arc-20260327;
        b=VwoXAaCurTunT+ojTOmLrMwYgZvtVxNypseDZ0ZTMv+rzLAau+m1WpB6Opthu887Eu
         p47XHibVAw8xAQVlzZR1x/n57Bh0bHPLUlpaZYuH+E2o/LicUoTCsv9P6BfhXqutWhGI
         G+dqvf2uauSe5KO5dT86JP1fKEyH8Ny7ghPKz9OMMVsshi9V0ItzoWepBbyuolaDCew1
         jhYTP/p8D+xgP6k6/IsJJAmG898DGDsibj/sETOG9LAuK+WyHzfRe168KUL7QupMWPiY
         ZuL6B13P3Bd3YgOTDwNZUfm1nux2hRyQVPZdUnl5BhCz+kM3ig34xbtVtUF7vzn4YihG
         +4rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
        fh=mOgaC4PCv189nn7uX95oZLajhgtLu4E8LBDglePqFx4=;
        b=a0CDIFQelYEQ6DuNuFd0uoHpa2UwVeXDkLGvYbVzcBT4KDFHnFjMwbD7qpLEjoai8U
         sE4MXtbMRIW7qT73c1xKvVlvC/NwaE6+NdubgKn4LBx7MX+scaYmQikdOC/9vAUYbpr3
         +i8+OxBPO7N65EaHXDR1jO5YZxnvspMMkvWVNDF/lnGublnlb/QS9yQ2zRu2f4r4jq0o
         JW5duzdBTyNecFtaPm+7qxkCRbhmRD48l0yNZKwFqf+AvjRPOJBIGqqOw2Sb7ypstQ+J
         WKv5iCFCJQLIZkiminezCw61n7m0sNxXNMp2ajcJWPWnVsP2MdFHji7oE4yR1AZA3zyG
         NhhA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796663830; x=1797268630; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
        b=qFz/4w6GWe7HUp0XwOEjM2G1dtMm8eZ2LdceEyRh+Nh0uTPVtsrc7+6tlR+tEZ5y2a
         Qyi1bhSCYvDAwFHcHTiPGKmWIXhI6zFz//PNHnzRMOzcQ70w9wiIGr4dxL2upeCXKf3q
         MmDPMMoiC5RKY8JzN1NpL9F9cAA+Fd71nvo3SX59TYxe4y0jdSxeMfonjNvVc60Z1hCT
         vfh4jdQzuHaVXvNSyC56JJpzHIg4IN/ZKJ9i06O11xa/dAY5WqnoUbzEjPJM3QmyqfcD
         hjojJteDJndlvtmcktkzGcu8HZpyiyD37FrDfMrv2kbku6dWn0eyp/i5WO1fPNLq8bAo
         dfUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663830; x=1797268630;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
        b=lmJ2XnzzF1zddFAIrAeoKubWNltqHBfakqoSELr2mimX2w26QlyGZETcj7OGrpLt/+
         5VaQHPGXEwlAcqWM2qEZlPJgQFZio9fZEr9Fw56uh4HB9CUkLoQazBkNbM9/nJq3lULZ
         ESXUwutJCJ5S0k9ofLUOgPhAs4SR7IOhAVjHLOxt+goSx46J+TrbOZ+xn0NM5lmrn4Ye
         iHCjP7mbQphsvrfXnxl9WQYUBW2HealtGymbM38ThI4ISW2ASRYQWlzde72eXltnEbwB
         4YmXQC2y74kKU947k6Nkj+tpHaYvLnXEUaU5gBTenmaiw0TlR+gvue3bjctBd4nlkUx3
         GrgQ==
X-Forwarded-Encrypted: i=1; AL+hErG/S6QEPAS1pZ6yMYj9OqrXmgtbcgKgmXyVyzfqWHYxjO+PbRE3x8UFhApzofIiHrpyDfzHTPE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEauSHHXeU3kdGeLE5Q9XLLTh/SeA3tjSwb+wZcRsd/TvRPJ+b6
	TJY8S7YBkDuY+xgOnzfty9zyjYqDWvWY0gzBKt5Asrc8f+NbIFDERFWLZ3zVqbVNyjKub3My88b
	osS8/g0LwxqKqcpW182tE5K8xCEdc5v/gwSNkuO+f
X-Gm-Gg: AZFdTZdqrnolg4dvXQNLUBWprp5uZRbv9Q28/xMQbuJX9glMi1FpRUdAHNYh6ceJtKa
	lKvitSvxjL5VKqV1JQ692Bu4qclamrxKaBpK18v+QSEKlsnQBaGWfi+wI0UEJ+OlOubmh23VeWc
	1y4/oPVLypPrEz6YUggdYiwOdFojgg59YEZ1IWGzev0AiRnfMEEdA78YA2JRmcIj5jkarb3uIr8
	WGP3UrN8sQ9YClowRp2u/IgRvIyMJh49lSruRqSFR63G1DDyRyWIjeYifFxdlkfdoAmC+4uJTl+
	enkrqXCqtI2J5DjymGTn5wL71oMbVojYDVIXUcgpeuKmxn2zQTeQpxgL1aPLJPVa9j6BR/K3eyx
	/YdUqCVa2AoM2CKPQ4hnd/fQyrDneSsiVORDbvpn/+6JPV80KKWx4wU8pkjycmep2msDb/SQBb+
	8hjmmFrHIxk1ecXXK0gEfEIxlg1TA=
X-Received: by 2002:a05:6870:5d8a:b0:4b6:d9cb:d260 with SMTP id
 586e51a60fabf-4e3d7dba12fmr8949342fac.56.1796663829378; Mon, 07 Dec 2026
 09:17:09 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207115153.2995616-1-lee@kernel.org> <20261207115153.2995616-10-lee@kernel.org>
In-Reply-To: <20261207115153.2995616-10-lee@kernel.org>
From: Jacob Moroni <jmoroni@google.com>
Date: Mon, 7 Dec 2026 12:16:57 -0500
X-Gm-Features: Aa3M54p29XPI5uX-iy2dOkekhq9Q-3FrO7MysHTfnrqjjlKgnEyiv-UDT_UfsMY
Message-ID: <CAHYDg1RQuVnXy+UwsqT6fqk8fctT=K2DnZpYqF3cfyqy85=m-g@mail.gmail.com>
Subject: Re: [PATCH 09/10] RDMA/irdma: Clear pbl_allocated after freeing PBLE
 on registration error
To: Lee Jones <lee@kernel.org>
Cc: Tatyana Nikolova <tatyana.e.nikolova@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Leon Romanovsky <leon@kernel.org>, Shiraz Saleem <shiraz.saleem@intel.com>, 
	Sindhu Devale <sindhu.devale@intel.com>, linux-rdma@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Reviewed-by: Jacob Moroni <jmoroni@google.com>
