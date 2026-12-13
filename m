Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143174;
	b=zJjQXMa8S3nOIoOBHldhVyvcnVCWfS0tsK7p/c0Z5OkcYrRA6CpzudvU+aoliH+89lRc
	 pOPlj1fB52MLh/WPnwe3lJ7+VB583pz4Ag1gEt1RP5QqiyC4Zs/rJksiNkfqxlLGVm1YY
	 7fJ55bOBANN2pCz2vDCKgbPZb48sGRHIvEvKn+SUAs8Wt1pW9gDUR7szhPB/Mrrv+ex24
	 E14huGATKaQ/lX5BWxOj2x9dHE1iLfEgO9Hb6DmJwmqVFyihGQQRwuUELt32a1j8RsjEE
	 7FHPgdIYFIEp6grdeg3Jwj1Ea64hxntYHIhM/83w56OltkL0KgOwdkzOZoMSYvmm+zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ycsqFJ3W0+6YLfIPgshebH9Ew4Jy3TZKkzJ3+n1sdQQ=;
	b=ZTFlMjY5ftvmp623O+RfaFDQwiePEbVRX5BPaYFH6hEbdtH5HKjvzxkBKdjyRxHmp3UI
	 QDE7w0mN+hF3vaN845VpCEVJY++wvaGIcYnSOPWRcySdR/AmoGHfR2UBxqCp08RIADWK9
	 f1fhnCQ1c9Gx3Hp1dGGORrI+G8rukU6Prc0EOWfZq5iKfXMDkC5izNXu+oLyrG5qvHGfI
	 SyX02pu/tOvFlOzEMLUBgQ11zCvZTGnQ8+pZlYfZCOXBvMY73FAcsZ5rPWP2P9OmBea2/
	 EWP6UEIIq1jMLT4fY/ByZF877kuIczLL+RT169+2NG6GjPuAZN8oO4tZb0Dn1jhJcUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F2dsBhCE;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16578606A327
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 06:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16578606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F2dsBhCE
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5836273eec.0
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 22:26:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797143173; x=1797747973; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ycsqFJ3W0+6YLfIPgshebH9Ew4Jy3TZKkzJ3+n1sdQQ=;
        b=F2dsBhCErjhWLY3DDl9FLdfO5JGGx+0Nn59mr67+AKVcyD2dlCtE/KREx1BZ2BTZ/o
         3fOcOytnbwLGxL61TM8BXtfiz8gosE9/r1n6kaitXXFPcGNQG2NO+JBKop3xi4QkWtdw
         cYfdsXEI1wcbdvNXEy7mek62AAr931v1/i0m4vgDxW3dcXdflApAZBvX9JEjqNMBvkze
         n9qLUgUgx+s44VWmxO59pBqikLLocm+6QRgm2cdRQpjyKuFzO3T/oLKKuRUZSGgsw2c1
         OttcdWgzWsTgTzt8mSDJPGLUtllmi/VCd4GkSaGP3aUDcaLVmvRlMgjtu9K55238qNNa
         9SCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797143173; x=1797747973;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ycsqFJ3W0+6YLfIPgshebH9Ew4Jy3TZKkzJ3+n1sdQQ=;
        b=lmvlXKNAYd7en1xpwlBsyqS7HdREi8hyYvDm5hSheuQf+IW0+9DxvI1Fw7LdRKfsrP
         WcNf8qh183sr0gsLufP7VAGVvvjImIdVd4MgUX6lhDzLMzs5vH1s4LcBDYU3yuz3tgZN
         JqafqF3Q6iqJMcKWtROLs1Fv1+NHlMTQJD1xh9jwPPLD/P3ral3xwopItVhYVBxCseTA
         Rq0Tf4/CkLKlp01O/XCK3YxEocApokZthI6cGRG3a0kHRuWyLU7owJA+2aT6gRm1FtdN
         ynwNUsmTJW6ehuP2MMNcZQrtZn3cb7kERHD7CMLnRYSYWPXso1DQF5/vUGqSs3oJ4l4R
         lPmg==
X-Forwarded-Encrypted: i=1; AL+hErH4N9X8ygJYC35p7sCoGjQxhZMuSyYmF+cmxTto1zCKMmHb8MKzDfmuOt2q6qTkZsYxlo8rwOc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmvfA76INkF1onWieAEAEiGUrpFBbq4T+CC2v4rr/QGIhW1Ajd
	vIqm2KmY5+z07X2okw5ghszeygPfoWklt8bABY+/WL/nGGMibVIYE+PY
X-Gm-Gg: AZFdTZcUgOrsesjEJ+GgrCgM3sO4MzgkkQSe+ZYT2X/zYrlV5pt021nb0v1OSg+V8dQ
	IxyRXY+JhCUTlSxGIZczAIUjPtoGAwulX3F76fqC0hkDr8R+Mu3vL17SMGXnHzZCvQ0k0qn5iyL
	Fyy95y3GSHRDNGJyfbVA4r+tuhG8X11o84XUlR0RD4SA580JTo/dGBOBDxHzog4RL9XDCqV0sgU
	NnkrWwHHHRZbO3o9X24Su6Qj9jKQPl/gHDt6SVOLkBJdL5BXlesSX2TuzHEATmbXTmCBALbGHhU
	yLD0RhnEg8DGE9B8H1CT3+R43RyGuDuVrVCCT9VTx+iRH0C3fwFzJDZP5bvA9IZ6PSjNlNeO9HX
	9eUNHBy66P5+GiLC2JMJlSBzUWZ5MAU7+9hFW1bDNL1hhKX8EIayTZiHYxA1OQn+JawcnFHNlpV
	o8m8altdwnLkHkOPpVLz+d6AWFpyRsKtq5kSbtkQUZdnzcLlRESWB0U368kq5RL332C4U0XkXBH
	lURkM5vaFX+q4E4A5Gu6ZM94ffXqNkolYZcH5VigW8MQydK2r4vY2P8a8wZLY0Xcn+w4n1WACj1
	/QBrinDv5OxJw8uw8qinejz1Tpnvi2V03QyKG3PFnsSC8awZSQzuGvsLWSj4eCfs7j+4hFo=
X-Received: by 2002:a05:7300:2d07:b0:386:a915:8b97 with SMTP id 5a478bee46e88-389fc953553mr3483151eec.27.1797143173149;
        Sat, 12 Dec 2026 22:26:13 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d7677sm27295997eec.18.2026.12.12.22.26.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:26:12 -0800 (PST)
Date: Sat, 12 Dec 2026 22:26:10 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Andy Taylor <a.taylor.4086@gmail.com>
Cc: linux-input@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] Input: atkbd: add deactivate on IdeaPad Slim 3 (14IWC11)
Message-ID: <ax46e4-7n0xhyx6q@google.com>
References: <20261212000636.4321-1-a.taylor.4086@gmail.com>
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
In-Reply-To: <20261212000636.4321-1-a.taylor.4086@gmail.com>

On Sat, Dec 12, 2026 at 12:06:36AM +0000, Andy Taylor wrote:
> Without doing this the keyboard on the Slim 3 14IWC11 (83RQ) is
> completely non-functional. The hardware is the same as the 15IWC11 that
> was already in this file.
> 
> Also first patch, so I hope I've done everything correctly.
> 
> Cc: stable@vger.kernel.org
> Signed-off-by: Andy Taylor <a.taylor.4086@gmail.com>

Applied, thank you.

-- 
Dmitry
