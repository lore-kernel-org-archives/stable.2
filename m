Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795956166;
	b=T2+OBpt8KnNemTw0iwiYjFTucqXv3qGSZqnj0D54alOf41i3Ro/qn/EPjzwyvwDh7guW
	 rHUqc1hZRn194+LZU5BnDe+hdQart8+lQyEL+ER/HwVrBI07CykHYJvjhjL8nodwPPCrt
	 w5nAElaVS44N/Wpv4RECO+ohZ08Sm35KnWE1Qzzx22CeEV4lBn0DoCu0IgkYKTp/JohWN
	 WNJ3tTksBTsRG9juwJZnehxUX8pQum50C4U5yjPKon/YBQk4nZFcqsl5SH8KBhMHCwvSd
	 QP9OCD+BBukr/de+6bD4bEaUbmzBS0zQAeUzUsefZuVaKHaaMj9vJ3tGUHMO+vAzl0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795956166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:To:Cc:References:From:Message-ID:Date:User-Agent:MIME-Version:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=9STeEX8jKCRCoFL5xCoEMvdqWWuvwnRE6Z81wgG+JgA=;
	b=uGEQs8aqnfyz0ktK4knd9fLMJQ+XhYw5Fp02lwjHwhw6BJR0gWCe11lpj14nfLHDl8aJ
	 sDOxlM8iG3Lc8yCOUQkCCjA6Wtioj/sjY4mZrP9Arbv+GoTB4jxXmZqTnxBSOOw0tvMop
	 SCWrKCsWLBwY7VoXYLF4ATuFqFoOeb6OWOYvbhxvqXHlSzFZENNwVcN8wZHpRQ0Tv/Y2q
	 AHxAa6Y5WBAKn0woe9CCX1AYjfJtzuWiGXGK7Pl/0FwWJ7JzAuwJEnCmSTZfKwtEL/x8z
	 URbZY7pMS8Lx/zX6tS/FzQ2FZrHzlXah1WTBCyaC0ItPEtfCI5aTnBThF1zuy8sO1XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V9EUVhiE;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EED8606A31C
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 12:42:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EED8606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V9EUVhiE
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-536717a4d83so80472171cf.2
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 04:42:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795956165; x=1796560965; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:mime-version
         :user-agent:date:message-id:from:references:cc:to:subject:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9STeEX8jKCRCoFL5xCoEMvdqWWuvwnRE6Z81wgG+JgA=;
        b=V9EUVhiEPdaIraXNO7DM1lv/BYFkFpNt4qW2oJ70moFr3Bx+RFkfv4sm5+Q7odlcM8
         HkazKHH9iWKZOGyqCsNYel8ia4cpz1KBY6IGhISE4uPw3ZyUCLVyFn22jEkKxraXRoi6
         no9Um6YhdhDDx0lqyEnNjrw0Ub3KrvR+9/fwupDIvyR9rabGJYtk8TS8C6VHVI2qGarL
         E36e6sZvbc+C03ZP+dl8yhN94ksDuzLFjSFYbz65sTV7cNnmJET3CGgUe7dzcqqPAjet
         ydexnFD2yTvpKcFp8mjheA4kyPG3kar2Dr9ggoHWwnYeh8SwciietHXr85AQNWe7AmPr
         NjQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795956165; x=1796560965;
        h=content-transfer-encoding:content-type:in-reply-to:mime-version
         :user-agent:date:message-id:from:references:cc:to:subject:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9STeEX8jKCRCoFL5xCoEMvdqWWuvwnRE6Z81wgG+JgA=;
        b=iRkCzT1TNiBQPuyXbaPZ2VRAPRi5GUIhCD/ToufXo9Yk0xSsNMTHA9UPyutv5Y6x4V
         y6HccowbHzuIMXvbQjFnVozsIopkMhajgCyKTs+1cFXJl8dzOwum0Tn9Wu5b6L6IuLoT
         +/EdJxN9VHZFhKodRpdd3MOgzbPoJLsXHVym4AsDCkLXuQEHUe2EHKIOSaiQFC6zT9AO
         8W0BFflE2rCFhLTwITSfDVOOnqVCExvXvHhDaG/UiqWmunFha7q/4rBNfLMygDMOzt1M
         NuHPJBZ1n3LiRiPk8d0p7JqgKiNQlYT8cD3gzfgkLFcdKivaa/PHUYWrgbx4Otk6x/4l
         g2hA==
X-Forwarded-Encrypted: i=1; AL+hErFYWPcg/Cqbikgs/nimlmDBpyJdtGt3fdrzQUAzO8ZN60jlksNv4EuwKjidg6sqryOwgqhv/2Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z9nm9qk454hj0SiLKis5q+6DPc2z/CA06IJtThGbwyNDTL4jGg8
	l/FD3/c8JvxMn3W2OXw3X//p5rRdZyN5TXTY05+wwUXjgCkobvCRxfs=
X-Gm-Gg: AZFdTZeqphs42P6/f6KUCspsZvtfm87RY0wKYoZlrhsaCBOsFjBHS0Hm81mGJ4u8NZ4
	BfnJScOLorIQE5dX9oJYqV5QUZQeaPwqkbq4tTq+hUxd2sfG6+AeTcx+Wpm1L6wMifK0B2uY6M2
	kSbk7Q0nF2sjArWHMLh7HG9LGLI4Yi1EKLbA1wFiO/lH60PwkcXECuvu0l4CRKyH9hIrf1QwY/J
	SNjFI4as3HVP8SB23FEjkBMvzH5OaHdDi2gBpXqmWH7skuyNUv0Y8/Ai8dfbxEOb+th8VOHvx28
	xk53AGGmH8DRb+Haj9VGCTJKyifmx8dqpIFPqc4jx/RaBDFNpHj4hZbBTtpoQUEWPxE7lkLGAxi
	qccIRubZGmXlQXeVs9DQwIq2JR6mw0gpRHHvNgAFJ1d3PKTJrBXzRe1BwHS6kDH2X+eHpBoKO7x
	OgAv38oPSiwnRn4CQJWwRUOtRMFYKMPLL/3rLR313B0GVsPqCh3UBCVoI+JWVdYsDA4Y1qOc87J
	sDQaoyBUfVZhnfhWioxbVbBJajIE/DGaeDCiWSboKESfnmV5ywbCXW16KhRL+UQMSqJgKiTfEoq
	QEXYhbwemwwrJGP3Qe3OPodLNQZj0GgfSKBb28kgXbMnqerrdQzTIIYC7EXwhLU=
X-Received: by 2002:a05:622a:1386:b0:536:6ee1:a106 with SMTP id d75a77b69052e-55d76ad3f7amr577889881cf.64.1795956165192;
        Sun, 29 Nov 2026 04:42:45 -0800 (PST)
Received: from [120.7.1.23] (198-84-204-175.cpe.teksavvy.com. [198.84.204.175])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d788506b0sm252020131cf.17.2026.11.29.04.42.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 04:42:44 -0800 (PST)
Subject: Re: [PATCH 5.10 000/264] 5.10.276-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261127052100.671985356@linuxfoundation.org>
From: Woody Suwalski <terraluna977@gmail.com>
Message-ID: <6d53c85c-480d-7d5e-673d-b66938693f6a@gmail.com>
Date: Sun, 29 Nov 2026 07:43:12 -0500
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:140.0) Gecko/20100101
 Firefox/140.0 SeaMonkey/2.53.25
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261127052100.671985356@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 5.10.276 release.
> There are 264 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
>
Built for i386 OK, installed on a 32-bit EeePC, booting fine, no 
problems noticed.

Tested-by: Woody Suwalski <terraluna977@gmail.com>

