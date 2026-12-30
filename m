Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.220.129.60
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624778;
	b=viyuD6UItFmuapXkI8PrJIHtttprstmdqi+zMpI6A9p0cQmzsnocCuJFdkp5vUkEIm7/
	 bxu+Fasb6R6mwMIy5zKTUCf+0+LD3fcm6+sqVnWKndHQPCQ6RqM6CN+GZh8pBgaVkR9M8
	 7tRDOlinTcqhkw2FPoShCjlfm86V2ZcnMT04Vwz1A0MwGxeFf3kanCrNzOjHeU1CN/y7w
	 6QpnfdNDefEl8F8Zz6zVi0sRdJS/l6Nh1UTFOOtHXF1nxc9Av7ziiPVClywP5m86EJyeh
	 bF32iwGs6luzINIftcFQSR2G6JhoQ5FgyQ3QsJvefldS988AgXscT0+DXrqZ6t3OjNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624778;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:Content-Language:To:Cc:
	 References:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-UID:X-Rspamd-UID;
	bh=3vO/AOEub5+UcZ4ipSPRFWMNPMGw4WVon6SiD1Qxphk=;
	b=iDZIl+/XFzqPysCGLaz4yYUCAu/WtZemnPody71pQsyQ1jObQPdeI7Gl0PMXg9Cw0wDI
	 Yzqd01MT5AWbdLgqBHQjMWt3+N41u5a/P7XD3IDD98W4uk80+sg2J7X/zJ/E9Gk4dCRjj
	 abxGw4CSiqoYQekHmIvpwM6Wj+k7ryE7flynivefWGtAGh9jV+agJ8Ov7b3PWSDngaIAg
	 yNCoTV+wrVHVADn/KfSK4gsch7H5c0oUtNZ+hU6eU5DWEMGmpJoskP+xpsGF7JnGYbsbC
	 j28qwkVfNNNl3CD9F8JB2OMIe5Ib9OSheJzGjPEhkTZC+l+GAqJ5df5K7k7wU1L67KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=f-seidel.de;
	spf=pass smtp.mailfrom=f-seidel.de;
	dkim=pass header.d=f-seidel.de header.i=@f-seidel.de header.a=rsa-sha256 header.s=DKIM001 header.b=KARDTTS5;
	arc=none smtp.remote-ip=85.220.129.60
Received: from smtp052.goneo.de (smtp052.goneo.de [85.220.129.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AC1D606A31F;
	Wed, 30 Dec 2026 09:59:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AC1D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=f-seidel.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=f-seidel.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=f-seidel.de header.i=@f-seidel.de header.a=rsa-sha256 header.s=DKIM001 header.b=KARDTTS5
Received: from hub1.goneo.de (hub1.goneo.de [85.220.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by smtp5.goneo.de (Postfix) with ESMTPS id 35DF624097E;
	Wed, 30 Dec 2026 10:59:28 +0100 (CET)
Received: from hub1.goneo.de (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by hub1.goneo.de (Postfix) with ESMTPS id 9AA0C240307;
	Wed, 30 Dec 2026 10:59:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=f-seidel.de; s=DKIM001;
	t=1798624766;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=3vO/AOEub5+UcZ4ipSPRFWMNPMGw4WVon6SiD1Qxphk=;
	b=KARDTTS5JIm3wb5fV+Fjkeq9qXSOLC16ic3gY7qWp2C/idcUK83KPj6PJL7D2aeEcfS6nv
	pezCmPStuyU0kU2uM/QzvLkNMhfaswNg2DgQwLCaLQRQ8rW+/c9KtZZoel/YLfmBn/4sc7
	seru6Fmc3Lx4mJeH5bIqDbnpM+k8hfiK4Qjv/dUrKey6VMYd/MQ1ZBD1adV/lSccG4i8F0
	p7Doq0crskJLUxoJWo7u64vEgoRcLGlFlRouEtWGVAYLYQn9/tN1g9tQE5kE8prttAU00q
	E6pIQ3rDlSSoOKOVJfgBLUScvg+nIT5eThKh/IsYwMMk1SGEfPfZLr2kRN+xEg==
Received: from [192.168.0.208] (business-090-187-000-221.90.187.pools.vodafone-ip.de [90.187.0.221])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by hub1.goneo.de (Postfix) with ESMTPSA id 5A1D22401DE;
	Wed, 30 Dec 2026 10:59:26 +0100 (CET)
Message-ID: <39abcbde-789a-4f5f-8601-bb0b13b95e9f@f-seidel.de>
Date: Wed, 30 Dec 2026 10:59:25 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] platform/x86: hdaps: Hold hdaps_mtx when changing the
 axis inversion
Content-Language: de-DE
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Praneeth Balasubramanian <praneethb2002@gmail.com>
Cc: Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org,
 LKML <linux-kernel@vger.kernel.org>, stable@vger.kernel.org
References: <20261204184825.1686301-1-praneethb2002@gmail.com>
 <a4db767f-0df1-afaf-f63e-f5e831634fa6@linux.intel.com>
From: Frank Seidel <frank@f-seidel.de>
Autocrypt: addr=frank@f-seidel.de; keydata=
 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
In-Reply-To: <a4db767f-0df1-afaf-f63e-f5e831634fa6@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-UID: da4a8a
X-Rspamd-UID: d76f86

On Fri, Dec 11, 2026 at 04:53:16PM +0200, Ilpo Järvinen wrote:
> Hi,
> 
> Thanks for the patch. I've now applied this to the review-ilpo-next 
> branch.

Thanks Praneeth, and thanks Ilpo for picking it up.

I've reviewed the change: hdaps_invert_store() was the only caller of
hdaps_calibrate() that did not hold hdaps_mtx, unlike
hdaps_calibrate_store() and hdaps_mousedev_poll(). Taking the mutex
around the update and the recalibration matches the documented locking
rule and closes the race. No objections from my side; I did not
runtime-test the patch, so no Tested-by.

> It would be also useful, in addition to this, add lockdep_assert() calls 
> to functions that explain their context only in a comment, so any other 
> violation can be caught by lockdep.

Agreed. Making the locking rule enforceable as
lockdep_assert_held(&hdaps_mtx) in hdaps_calibrate() and the internal __*
helpers would let lockdep catch any other violation.

Acked-by: Frank Seidel <frank@f-seidel.de>

--
Frank
