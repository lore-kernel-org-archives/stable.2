Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798762338;
	b=iUSPwDBuALAzYKX8pYPpxTRTNvdc+akBaUb4dcpdoik4tHSRqASeG+BjDMDwtt/dlUtX
	 Dc3wpmGZsp/kogRN/skojQspImXWmXCNKQWXZHhLIKHN+vYMMUzTZROkbZF7bjf9uljv0
	 roJS6CQvUfnKJfKSJ7mcD0qLA8nPqzSa1ml/12cC+y5FdbbL4GYhgsQrV4KxsME/0Hm1+
	 frfPAlXhggJ2HGoe7EKgczR3mKF1A6OGeipO89Il2gwuhE3DY2J9X5bODAuPSC0/dxAPz
	 gsDdGgovU/8SlRi7/fdzIFjeTtf5fsE0MubbmfL7k1g6Jya+EL8jhELr2JsLx+5m6Sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=MB3Xl3LKTwvgpYLw2BhtOdEMtxgfLjBvH37nqxo2kN8=;
	b=P5pkFRzNzBv4j+CHnUWCtTAxFfQ5SeuEiEuag5n4qPpzm4vqR+anF0iflVjA8ciPfXZ1
	 bEz7oFvWVRq0iB6YOTlAtP06j9Ec2hGQpOck5TY7DE9p/TqXl3NPrWgPSJypu0glqggOJ
	 mobT4j4/RXNJ1PWQzK813nnCGpdPoo4NIZHGGN+5dedK9mc42ZItKzpVY+nwF1MAzzRXN
	 qWIPdkOkVoD2Zp+pTsbVwGZf8YJI7x7uBzIF6PZ3/y4XJasoAeeqR8vMqdrwZH5PHLa/d
	 o+cMF8wrMMBprmuEIz0fFf/sHmoR9EEOlWnfI4n5zN6iQ6HdsGwDeaaFNeuS3eSpzYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flashbots.net;
	spf=pass smtp.mailfrom=flashbots.net;
	dkim=pass header.d=flashbots.net header.i=@flashbots.net header.a=rsa-sha256 header.s=google header.b=HtxTutFw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13574606A697
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 00:12:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13574606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=flashbots.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flashbots.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flashbots.net header.i=@flashbots.net header.a=rsa-sha256 header.s=google header.b=HtxTutFw
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-5864cc3a8beso5185629b6e.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 16:12:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798762337; cv=none;
        d=google.com; s=arc-20260327;
        b=LZrDEYFbKJ7aOP4pZO/Ov0dXQiQBqzZFiTctrgvR8RIwQxlZSBklbEDpBTmD7trag+
         ZA8sekR5oyryvCfRdH4myyYDQcLerAEDG9QMCThL0bxdZjF7PAex4fUIxRGt89dOKq4e
         JLgzJ97wldNNK2FORJ8eifiHDhJGB4WSi8+fAVPmh3oz9wd7umRbPwfUfjQUyOAcvlVD
         eYYTh/Vkj72GECXpRZd8EPjrmYLpJYElk59t5miIOHS/stYCDRThxUW+FLoDey07fyPj
         ILYzoEJmBo1w1pzWfJ8J6CO3cQ/5C9wre65okxALcvYJ5ZldNE4Av1hBbxIoJrypUjZw
         QNNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=MB3Xl3LKTwvgpYLw2BhtOdEMtxgfLjBvH37nqxo2kN8=;
        fh=rD2US3Xd2OUGYF8ipN6PQI6NAgWuS0Lm9xpWPd/EvHo=;
        b=iwQMyPywy3drUjnMzRs6fjqQhC8XNsjI24dVnexmYTaDDqwiCJxzNFLS157Wu4bdam
         ZxE8WtfQzsJmq1LQ+JY4seTpeyFGlIKq0/4iOwWP/2lV6UXIBLIeXmWOpGuqyAxudXZC
         MNJBlWACl6uUvtI0eQeRIBR22w0m7cy3ZZPUejhCTUoLbshkyuINECcPbnu6k43Ggzeg
         eawlr9OBf8ZHjUCbj2IDzgjZ3N/YJz2yrczyERz3zsEcsjjRuIsK4SnY458D5dPZbWNL
         p0hi3IfvAaiY3p8rAOvAldmMxyL7QMgx8cWCBw7N4Su+x0ZdBKuwIx0M95ZLY1GrywK2
         5QMg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flashbots.net; s=google; t=1798762337; x=1799367137; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MB3Xl3LKTwvgpYLw2BhtOdEMtxgfLjBvH37nqxo2kN8=;
        b=HtxTutFwDqjP0CoQSeXX2MuBXioeh+UbUMW9ufZr0k6eJmE8w1hxnDcMjwciQsEj1F
         rl3yYtuY8mPGaj2lP/kyszHsrcyp22xgvrJEohrqSkNVqJoEUAmxCvs/2Kyrdlo/Rtlu
         v6rcRl5hVvlDIXrOFe/+GN3RS1kJVeULz/zo6QSzvYN5z3Zy8pSFOkjqewt7nLtzD1Vm
         Dnscd8y4jyYZo2oLSibaD8RxyNwj+5sOXiZhsDchvnC79fqhSiggGM3r6O6bG9ST4PXr
         KsIHNKG3iUnZkY5sMUVs6lAyIlGpPaRrYbCQmcVe4rdB5gw8wfP+kJFSGld4JwxMvbH0
         UcDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762337; x=1799367137;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MB3Xl3LKTwvgpYLw2BhtOdEMtxgfLjBvH37nqxo2kN8=;
        b=fK5ug7riMnILfMomcZmrzkYMqzxhgqtmb4JtsIUIMigqjJedwcQ2yAQ1NagqGb4vj3
         UcM29vM0/hIubiEaaiMBTSYcTYIZ6TKO+9tuxK1PPeJmg3lFv1voi6meIY6iasC4TqiA
         6/7SJuYUIiblJbCqcpv+2Ttv9pz3ZeQNMk+iZy06VeNffsD1NDOT99DwTP6xFDw6FCOg
         wFlgiQ+O6rmJOlgk63dq3VxebW7JYtZ4s/rUovHpvjMb++mfSXO6nKn1MhTw0pV+3RYH
         8lh4UfmQRFrk2A5GemArZrOe1euaehWMYbbaKVL7ZUUrf9TD+x+aSqDEI0p4eN6Zla42
         N/Vw==
X-Forwarded-Encrypted: i=1; AL+hErFNXb52Y9iAgkZ+oe7tIM8QG9rIFX1fDop4LARM2sqxsdxh0D7jfwPIIaTXkGyg77c6AiXuTRQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+e2pdX69pRNHE36Sq7P3eUK+He0/sWRGLB8NN7f89usNon1qq
	2arqYH8JHxNo5ANbqQ1vFLRKlCxa3eUq7vtdA/T4I83kTtGdOTvnF8gLXbvULYEh9Zl71h2ACZR
	tkPmRg6/KbCPIyBzvbyw+ziVEF63qqIoTFjXkC9NkqA==
X-Gm-Gg: AZFdTZdtCw/H0EUpsbwW3Si9Vjxwv1ZPJVVLLT8s2EXpvnKoqSfEHGUXFCsSzhV0gd5
	MSgAQlf8u2QdKTuvXfWX+cvPWmCHa7vgOt39hBCP9GpAT5xFUS0JUPeC67QE1QCHc3rGApxl7ow
	s1Pk6tct0UbvEJlI7wJnFdYRvCmvUqWSCrdb0CfqHEOeuuh+C57COnL5aSBufyOaWMAqE57XlTj
	S5zgHXLCF2TJsJykmczpPErH/QzciatbOo6wQzjIbswvIEwV3cb2Z5w/XAdJkSDsU2GSkAP1IVz
	qsk4ITBfjSa5iX3DHITu4raH+xzq/Vy9l6oA9I33JL5YkseNm7oDXGES5NKsO6VuLTGBeDXM5Er
	eNwEDs40cPISo0GXFu0xkaBXH+DWhPLEHngMhX4h87sCASjdKBWfbWAhvXofIEZxswXul37Rl3r
	Je2goD58J00JZTA4RDwytL+SKCWGHC6iW3gH9ybVW/5Q84zcXN8hP39Z1oGMQZZLpWT9wgPHkx9
	VXr5Zp+5nEBvFxiNPXJ63Gb+vDs/8J9wOS6fhedE2hEpGWm9DR8r9yq+aF7j+6hd1s98iXDO4Ut
	h+gTzfmmqTfkuPvrim9RxcQ=
X-Received: by 2002:a05:6808:178b:b0:4d6:9283:1dec with SMTP id
 5614622812f47-589a3972706mr27358758b6e.58.1798762337107; Thu, 31 Dec 2026
 16:12:17 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-tdx-guest-quote-poll-v4-0-d89f26854b88@flashbots.net>
 <20261125-tdx-guest-quote-poll-v4-1-d89f26854b88@flashbots.net> <ayybDtiCCcc2OATv@intel.com>
In-Reply-To: <ayybDtiCCcc2OATv@intel.com>
From: Moe Mahhouk <moe@flashbots.net>
Date: Fri, 1 Jan 2027 00:12:06 +0000
X-Gm-Features: Aa3M54rQQaTVePcCKqQSvNb1xfu1bg4OI1Xvl5WKKtCfTWCa3duwOUjG-pOfOK8
Message-ID: <CAKV3HMO0E=svZLoL7PTVHNzMkmyna6nXG_RTNNNLh5XjBhOeOQ@mail.gmail.com>
Subject: =?UTF-8?B?UmU6IFvwn5qoZXh0XSBSZTogW1BBVENIIHY0IDEvMl0gdmlydDogdGR4LWd1ZXN0OiBGaQ==?=
	=?UTF-8?B?eCB0aW1lb3V0IGRldGVjdGlvbiBpbiB3YWl0X2Zvcl9xdW90ZV9jb21wbGV0aW9uKCk=?=
To: Peter Fang <peter.fang@intel.com>
Cc: Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Erdem Aktas <erdemaktas@google.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, Dan Williams <djbw@kernel.org>, 
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, 
	Xiaoyao Li <xiaoyao.li@intel.com>, Jun Miao <jun.miao@intel.com>, x86@kernel.org, 
	linux-coco@lists.linux.dev, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 2026-12-23 at 20:09 -0800, Peter Fang wrote:
> This describes the problem by literally walking through the code and
> requires the reader to dive right into the source code. I wonder if this
> could be described more on a high level?

Yes. Is this better?

  The driver waits up to 30 seconds for a Quote. It returns the wrong
  result in two cases at the end of that wait:

  - The Quote is not ready after 30 seconds. The driver returns -EIO
    instead of -ETIMEDOUT. Before commit 0f409eaea53e ("virt: tdx-guest:
    Return error for GetQuote failures") it returned success with an
    empty Quote.

  - The Quote becomes ready during the last second. The driver returns
    -ETIMEDOUT and discards the Quote.

  The driver uses its loop counter to decide if the request timed out.
  Use the status of the request instead. If the request is still in
  flight when the wait ends, it timed out.
