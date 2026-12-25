Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798237564;
	b=KaRn01dr/cOxmM8Ig/jXB4vwItrQChrZM3w1ulnBN0oBKWeHh8xWQu0c7mMy8dqBdhMP
	 PRbtzOhyRVJWkKb1QmlYNSSQz35yqutm+Y0ph+U+sK04M/BccnNX30Py0XFAti1TXNtvN
	 /IephloTTyQEELyhF4MWiooaRKqYd7Q8LxUa56ALrI7eDFiQrZIVRiDNSljKRvmgCpY3R
	 kC32cRXOdyDQhLShvwAri2H7sV3NHlBqSbjAQ9c1aceOxoTOpwlKZ1lS43jpvhALlh/q+
	 zqUHzHIXusvBPH4dRvPix8f3O6FGTPDpR4AL/llQElMFhGoe50LTeeFNg7XXAooDiTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798237564;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Lb8dWB7/mIvSXh4zINIv+13GtKD5s6uJmcRf1GqvpVI=;
	b=g02MuzS2GFnYyVKFzFWD87CpvBRpGQu3S1QnsqgnOqLAXHpqIbRLooMDyD0xQuPL8+jI
	 HSJQXYvoeE54wJl3R67zi+j+2f1U3qf/MGVxShUzsscWlvuIcnBGl2HUM9sybdKNp9GM7
	 CjHApv1nc17zw3uZfbdxRkrOo1JD1NPLynCyWmauM04P7byNpwkOpvSAGRqoCxXUGujrg
	 6lryhvSBQJyQ/bJzPqsrbdHQCjHR3FD4c757T16ezmsLAaRhF0G4ze1u5XVybSQBZ5twP
	 7wm303pQFAicvTSIU2T+Gg0bzdV3SodqZOIzapiTtmfK30yeDTXPJgOy1TW+QTKgVrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G8Kt2AmN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 030F9606A31A;
	Fri, 25 Dec 2026 22:26:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G8Kt2AmN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 848C41F000DA;
	Fri, 25 Dec 2026 22:26:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798237563;
	bh=Lb8dWB7/mIvSXh4zINIv+13GtKD5s6uJmcRf1GqvpVI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G8Kt2AmN0KEvIrGzuYSW2Hezjg5wdApg2t49iDbTkzrfPpoB0AoFNkH37aCH/7QjU
	 94h4BpwvP3AaLc74EcvsmwwHerqXDrF4Jw09HI2LxEHJQAiFtWrlhNXihtsG52KiL9
	 uxQnlEmk/BQyB11cq51jZt/+KXJMMPmlEaufpaFBidP0qk1rkT/PpHhmOu3PJ9FMTb
	 oDPReHCqNTuf++9D/eL8+GUN4sq4do7ePBQjFOl3myZIRuT0yHvvgJOZss+b88237X
	 yThgU6zkKRdMH/mseqavzZCnG3ANQu7KVFKNkmDZvO0Bwbbzl09Pz3vOgOPDucJdeh
	 TChszkJ5ACfYg==
From: Sasha Levin <sashal@kernel.org>
To: Suryansh Sijwali <suryanshss1011@gmail.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	regressions@lists.linux.dev,
	linux-media@vger.kernel.org,
	gregkh@linuxfoundation.org,
	niklas.soderlund+renesas@ragnatech.se,
	hverkuil+cisco@kernel.org,
	laurent.pinchart+renesas@ideasonboard.com,
	lars@metafoo.de,
	mchehab@kernel.org
Subject: Re: [REGRESSION] media: adv7180: progressive mode no longer programmed in 6.1.y, 6.6.y and 6.12.y
Date: Fri, 25 Dec 2026 17:25:51 -0500
Message-ID: <2026-12-25-1-daily-reply-r2-0004@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CADM8ODZZZErUQZ1E2f6zawOxaAr-qkEs0rpCqeqUH0Q6_ytjew@mail.gmail.com>
References: <CADM8ODZZZErUQZ1E2f6zawOxaAr-qkEs0rpCqeqUH0Q6_ytjew@mail.gmail.com>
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

On Thu, Dec 24, 2026 at 11:04:36PM -0500, Suryansh Sijwali wrote:
> Reverting both commits, querystd first, is clean on all three releases
> and builds without warnings. The alternative is to backport the
> patches that 46c1e7814d1c relies on, which is a larger change. I can
> send the reverts or the test setup if that helps.

Queued the reverts of both for 6.12, 6.6 and 6.1, thanks.

-- 
Thanks,
Sasha
