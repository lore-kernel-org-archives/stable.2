Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351064;
	b=N8S4s4fu4MpywiSgUXmJeCgVZwyKmrPGwTYinX7JWwk4OFWF/wBl3OPpwTnnSDc+ditt
	 YMvuzg1l4foL143TG6NsJ4O5M7ZljPdn689S5hvADthMgrRSZC9zobpmsgkeERkgNTLvK
	 VkXkChXxTNqQ5a7ypMOsYYaXIPNjfus82HFysXVTCfL4xZ27n2Mg4Ob81JR8dTpJh2Jlo
	 zd68mbwxciOHRMYoECH7NpXCuAXax/HlWH9IvXgt7QKM/lLnAKGMwSfQW1IUMMH576JEb
	 p7H2icd+DPX3ix2RQ7C2qcnOLUNDnlZS52dbHiepzHJB5X212ORNNiV5qUEWeLZZACg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J6xIoW7YjxReQWkLL78Ng3LcP6kgTmTXrhPQzgbsp7U=;
	b=VwRQrG8rZsyQp8YZkTNViznv4y0C+GcmMhRH9vYD6TFQ11ZH/bOm0eJq9y1ejmQjFLfr
	 ZsYSRHStjGAHTkw9FuorJgEWbeq60fWltCbcNjDrTfYZT4KZsjw99/QQIP3Jq/ba1ag0z
	 4/6n3DH/WUDUzJL+kEmI5lvyUDtvc47KiES6WtT+qFUAKd9b8S0uhs6tIhxgVkwI2woBa
	 BTF35rRB3VanIFTG4sESY95S/kdSGGryjNs1XGStld9R5RQ7pIUfqTT91QiITjBE1l50z
	 bN7sv6Bu2agZVjReBAoctTZSgDzAko/ODLQzE/w2bqD1tEdLatLMjI99FCQGEltW37Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MaPR6dC5;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D5E606A687
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:11:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27D5E606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MaPR6dC5
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso2099935eec.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:11:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797351063; x=1797955863; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J6xIoW7YjxReQWkLL78Ng3LcP6kgTmTXrhPQzgbsp7U=;
        b=MaPR6dC5UXYcHg9JWEhApaKqx3S18D38PeR/PiaaeTZLymegvnk43DFp6E8l+wQ3H3
         jI6Jx8RqacBB4pdEBGpQxlOnH+vJcGRGjTuU/A8gkTVkn3HlZ1ElH51aLWB3pE71q+i6
         nilDoifSGbL04yGOrz36S/ehWs+Ar9Qu13pUS+AbDUT2SIgLBLjvC6FhEVydsV3RHBTM
         XVo50wHbRPtYIgwo/lY5k1ws2lhAfI6l8Xgsy2IYMqtfYZnNZ+QL+YV38KyRjH5hgAWB
         nRiZqMApAiDcpaRYi4QmWpAuaYZdh4w+qXoN8JaCIw1QLo6FxtL7uID54XRSCultrx9K
         eMcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351063; x=1797955863;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J6xIoW7YjxReQWkLL78Ng3LcP6kgTmTXrhPQzgbsp7U=;
        b=k6wnlSOk4earmAzT+65EDuu3KTV92TB5Hrr2RsgT5rdJ3nH2mcM1cIxrV+PtkimwOq
         SQWXNE2GANJHSBFLvHGZK+gTDFTG279QY+L7/HGonfa8KSvY3nhq1kvNJzurT1d8qfIv
         day94kkzFL6jg8SoyE5jtC63E6IaqBh3Zbw6SziBemdUyjMSBwt0IWPQslfPDVTUC+ca
         MdLBlhS3A5MyztjknDgU3cQnpoaXsqGfKf1GmI4hjFCoxjDK9skO+SmkkwQkHkgnsocC
         gJ8bHSgkU1G6Buf7brfCti/1c2aMCiG07WkuaSvyRZC4EFxFpszvGicEeGgeMSV6hjEq
         xDQA==
X-Forwarded-Encrypted: i=1; AL+hErGT8pcxstZnZRvMDLk+S/ldhVV8styyr9OUKje2BfKDDkvkNZmGs+yZsfBX82HKpIVoNRIp9Yw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtaDm4uhnudgLDmo2GcAfX/ZDNMHmSIRf4nDT0tGXTdZOX89P4
	2tF3ogt2xM7KYkuC6y6yPR6hbK8vArYVYhUgOkK4xmPqrY+4gW56U7gx
X-Gm-Gg: AZFdTZfeQ9ErAVViX7oBiSrmrFUBmzZnD5pXjkFTbB6HznZptfhLpF0gHSKlH/x38SD
	s7PENfDsSfGmWm+Mh+wXsIpM27MPkk51owlkLYEvz4F5A2coylJe7SjlBRp4fMSUGXkhXVKx6Wb
	mrbwq3ARNpgxhFA5oOgaOj+V/bYRlTRg3wF3aEZFXpTshXGlgiL5tZbvTmyl2H6bQOEnPkzJTPy
	OWtfChzDmEnD145g3D/DywlzL/IBZ02sFzMX48Z2KLafuoekFVnLm3S/awZEall3GzT+HhWHG48
	QMn4J7NU+ZgadtQCybzM3giboP8u+s1L5esEEgsJ9aXwvR1cAKiqrHPzc3DN7vO/Yr2MVAYAG2G
	bls74dbRLacEE/Yv/FuUI3+Xv1sb+kTWFcs0GwC3U/TijTmCe3Ty8K6Pn3/cN57w6MY93lb7MQo
	CpqwD3Ap2NuSHEXNXG0/qWtAwHNili/ClsDf9L7INlaQ5KxB/V182BAlu+m4vDfi7RzWLH8TpHZ
	J2rfOK3SEBgMnSS6Gn0A61lCREI5ocUA973Z7WsJHqf7rFQt/1B0uYsNnCCIFl8AYJfVk3N5RyC
	IXdfuqnixmQEbT+lJLCma4ryJfCU8udBMIwZSWiVYmci1v6LuUjgjezsmlayPDJ481dLiXRPbXo
	=
X-Received: by 2002:a05:7300:2215:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-389fc803c93mr13903524eec.3.1797351063112;
        Tue, 15 Dec 2026 08:11:03 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm2060113eec.15.2026.12.15.08.11.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:11:01 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 8/8] regulator: bq257xx: Add platform device ID table
Date: Tue, 15 Dec 2026 16:10:19 +0000
Message-ID: <20261215161023.2055073-5-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215141210.617139-9-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com> <20261215141210.617139-9-jerrysteve1101@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Jun,

bq257xx_regulator autoloads on the RK3588 laptop, with both
"southchip,sc8886" and "ti,bq25703a". The devicetree has no regulators
node, so only the load and the probe were tested.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # SC8886, RK3588 laptop

Thanks,
Weihong
