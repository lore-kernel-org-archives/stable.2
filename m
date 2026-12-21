Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877102;
	b=apLk00NWcrqvxIhW9wTJ/w/x47mqAfzA5LEqRwJS/O0jfNIDomtyRiYSCzdtrn+iFGgf
	 r7V0rixTedxK5B+4GLd/EnJLTzw+DXhcxE+lqDoHIeiWQlTRG79kmG49ViywZYsn4C7SA
	 BhBrHbPn9cJHWAhFFwmMUJh/ZIiHQPdpYaKUios9RaLiEvCAtNKTdKWZLMZMm4Oan1t0/
	 sousniVmezUYnCbp6ut7U/WfiUkeQzcIJXd0BHCk1cxkkHJke4zCm9U21U+24UgnTTgVi
	 xPUaoP4c26157rc3fsJTPdnaXb9SSFct0VlsRw6y2kCmpoEUa5ZGlJ5bvuxzLb1Y9QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=sut8fxs2dhXYQ0BhQtu1URtOHnNarlhs5lxx1cYVFbc=;
	b=zJHV+F8jtDwjpplx1HAghIrxU3AVR+RBFMPfC5leyXTIefUFRr4+R4jh7no+h9Du1tJb
	 6fjprnVX/TN7hnuEzMd22EiqmS0W8chZaiXP/+ck0rWjQ0B+yD3Cd12pAvSkfxHGFJTc1
	 pC5gMXFnkY4x3voP2MgfKJ6+u8lITeRwD4kkeZ8b5pa+/p3ELj1goDSrV9JXjnkdS+/ic
	 YCp7dj14vmqX6f0ZALwcTFqm3LWBBgzDyuval+Aa2OtdRGQb/6gCK7H5VeYCsotPSllnr
	 xn0Lv7Tyy97JAL47VcJ2ENyAQ9DmxCESTfTxW8AB9hKbfs/apK84ZUH17SUnOM3KiDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zEwqkm7a;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDCEC606EB31
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 18:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDCEC606EB31
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zEwqkm7a
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1a3c08d6928so6522036c88.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 10:18:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797877101; x=1798481901; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sut8fxs2dhXYQ0BhQtu1URtOHnNarlhs5lxx1cYVFbc=;
        b=zEwqkm7aGvAt9cWDn4li7ayo+iWayrkwn9nPWDXlIKRByuSQd18c1kqGBlQ2gfzEwu
         5McxttT89c+K3U9MTLrlc4rnpNwHNEETlsJmh2+vtxSOGoEfan+WdA03ArPgarKyyFoQ
         Joct3Zab9a4xe4S3Zg4NQv0cbHYNEkBb2e6T3d/LmfXAat7ulTwNgC7k0FBCVhQYrc4Q
         gMyAH1j2s0jYc2rTUXuxNH49q54gcRhb2ocVfWVFPOAJ9Qrz8Dvgv5yhr68HBQ7UJrKT
         vVfAdOq/kqjF8rXG7TqRnw3FYLRPvHNE2B6JY/GiGXcdFeIqDbC6izGv+z4FPWL/bwp9
         0Spg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797877101; x=1798481901;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sut8fxs2dhXYQ0BhQtu1URtOHnNarlhs5lxx1cYVFbc=;
        b=hP7yuXClQ3xSfs48TurLU1UhbwbhzfhqDJU/+ROQN2kQMRRWGIpT/xrWEc8K1lHQi7
         OjofH4logeTd59lGfN0gLWHp7PBhoyb76becztF+9FpPf6oWJXwKPYayVWJF5YGU+fqd
         BHrYbiAm9SC0GiBPCqORXzeCZs8hoa8wKKvBpQCeo6ejmMIJcH7Dyxp8Zu3q1e6aYcXq
         bRktO/9GWZEakCaWsTrt0HCA0Vitpn51j+R5S99NYTZT+ozBdTx+/ZdCKl+fmIt7vtIJ
         0V+LKrbCsPfi1HsAbeTOn7sRRJ0XK6QQ6odF1wgeJmEYTj1nGGflCau1pduU+qb3VTup
         j0bA==
X-Forwarded-Encrypted: i=1; AL+hErFPA201oyrS3JD5N2m/zD1ONiUqOAToiH/F5zk8NgeVSuqWGHac0ca7YN7jiVYOAMEsZhmE1iM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGW5MXBEu9L+wAVYYXm5fHtyMFxjY79PpnECg/hiR0NbFJHpwy3
	tG30/tyzng8lRCC3wzp9nADjuOVg3Gz7ZR9fvt1DeKUOT/gCfT1rmUsQ
X-Gm-Gg: AZFdTZdr6D6u8pmwFWe5tsfXi+0ojAENZiENHoBrNzHhsnNHFKAtlJTlJQGIgeriZ6k
	YCSJ8TIOaODf4ekwEyPWaYmsS3SNBS3DjTXx/1sHHMZmTIaop8kahAUv3gpoVBIlKU2D+Q3kp9n
	47fmtMND71aSMPKp3+TqTIAmhPN75nACmbGf0Caw4AOjcfAMB6OJua4w/YMddZDihc62D4YDg/K
	S0UknibnSzZQ3/Peovej9KbvA7vzDD7H2z2jwT2QJl8EwDFL5lM+pmtdbIzJQ00uHMTif8XDY7X
	Oh5FIscP57fH6jCDdXpr1qPIyCTud1Ck7FMQSfOgzRgsq++g4Z1nyGkq5UQJyoliPb7gBHTTkjt
	WzaQhvnLL3nwbQ9qjgx4lRBIJXR1WByBDCFkbV/fOgwAiqMXPgIBh328zF7gbLPj7R59ZBuO0so
	pX7/+0//vMOZJ8qr9/sNbNhQac7NQIvdTR/3w6az6naVSPyQpt4IE5Yq2RAPFJGzAqMNsGqgqyW
	zYC5JKSXuwtXEvARecx+XWq5w/3VSduTmxkKNOJUc7z3kf7k7T1eLUk4Cqbb4dTFdvjC9uuIJwa
	q4vyO5zbEzN+PMeUNGPmnL2aIiHMxS4jvje0GBEG1f/bOsqSLwc+Z91y0CobrtbygdBGRa33SMM
	Ak6sltR16L6eytQEp
X-Received: by 2002:a05:7022:e886:b0:1bb:1c51:64d9 with SMTP id a92af1059eb24-1c1506b6a39mr9523529c88.20.1797877100838;
        Mon, 21 Dec 2026 10:18:20 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:2160:8954:6bc2:ce8c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm25273426c88.12.2026.12.21.10.18.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:18:20 -0800 (PST)
Date: Mon, 21 Dec 2026 10:18:17 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Sasha Levin <sashal@kernel.org>
Cc: patches@lists.linux.dev, stable@vger.kernel.org, 
	Manuel Ebner <manuelebnerli@mailbox.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Jonathan Corbet <corbet@lwn.net>, usbb2k-api-dev@nongnu.org, linux-input@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] Input: yealink.rst: Fix wording,
 quotation and typo
Message-ID: <aylspqP1QxkJMR3d@google.com>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-359-sashal@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221171316.1184659-359-sashal@kernel.org>

On Mon, Dec 21, 2026 at 11:54:34AM -0500, Sasha Levin wrote:
> From: Manuel Ebner <manuelebnerli@mailbox.org>
> 
> [ Upstream commit e0e7f6cc8d81ef39293fbe0d19141680ec414599 ]
> 
> Improve readability.
> 
> Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>
> Reviewed-by: Randy Dunlap <rdunlap@infradead.org>
> Tested-by: Randy Dunlap <rdunlap@infradead.org>
> Signed-off-by: Jonathan Corbet <corbet@lwn.net>
> Message-ID: <20260908115551.1345764-2-manuelebnerli@mailbox.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
> 
> LLM Generated explanations, may be completely bogus:
> 
> I recommend backporting `e0e7f6cc8d81` to the checked-out **Linux
> v7.3.6** tree.

Yes, that will undoubtedly be the most important stable fix ever.

Sasha, you may pull whatever you want into stable trees you run, but can
I be please left out and not CC-ed on this crap? It is not good for my
blood pressure.

Thanks.

-- 
Dmitry
