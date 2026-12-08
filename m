Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749300;
	b=SncvHcsv7Mevz9AHd2j9e+cnx2Rz1SVdLLx42zmGBNN3obup7+iM/3DjNs2+GEk/1vtz
	 j8ok4DaJFR44gCf9yoTUMD0UTwRsVgHiSMrsFi02XSVpAYV9DyuzAca52BDpq2lOZHfuB
	 sck4tO6AB3a3wDklOSRAOnlTtmH2vLkUQGG8UyATsmQ4Z3lcjBqDxvwuJO5GiyjzdQTTC
	 DLZVXu7mSBm2c25t1+Ik9AW/8G+OdYdT3o6MN2NHhufiWgk+u3tQZNyZSGaUSrmErtavY
	 oAYk9CslZVzEvPqEBD5ZicSSVxNO/gfzdF4cjrOS59qqf1+06fr82uDXz4O2i+tJW2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749300;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Uxo0jNqxTB+WzYqkM3a1LkkdcC80//5YVQ6JNZ9Epuc=;
	b=pkaPdu+l5hLY5+Pi3WgQwocAiivt0eAYuWzBC5doKPdDJcReHISAT/qH3rMChoyb82bs
	 miggzp+Sq5k5MiCbYy1Zx6MQ4wNk1rqfktLI0LHVnSZe7dvGDBlEVA4mEValzw64rHPFw
	 DZ5J0k0WKGTXCWYsifNEp+R8LewEfHaAgFYgJ4f2+XoweyfD0nKGw1doQYt4VS07GYptU
	 VO7N9uA6hwCWBXAHIojcHCD/AryNypzQFKW0NxVFZcCwoX0Sy8ff8ci+rxADPScJssDKR
	 YCPSJ7YaSSh/z5Bu4IebuhU/lJqFB+FVod+cWIhdIfOKkJjyKrTZl0ABR9plhIzvzaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5IHehaO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1014C606A681;
	Tue,  8 Dec 2026 17:01:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5IHehaO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C1721F00936;
	Tue,  8 Dec 2026 17:01:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749299;
	bh=Uxo0jNqxTB+WzYqkM3a1LkkdcC80//5YVQ6JNZ9Epuc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M5IHehaOabDoBGp7zO7rQRPVcjtxzIFMFDEBqt3+K8y3NDbb76TjifrdBnfZvrtnM
	 pFRX43NUHSzJUPDPZttEyqr9x6bVRFiy77i96L0WlYil+xHi0J6YP88BUwaWzKYX74
	 x4eWPDzu6IXi+SEy/fjyY0ckblDh3L0O1r6rXgyiD5h5Q+ul7pP+jQH1KstMg3Ppez
	 /lQWjYTkN03G4y8cyrOHLMg4JJP86yLhbzvfguTbMSAclYdXfgrB2GqSKjYN8j9GGL
	 k67IU3upgLTy8/EFigxfDe/Aomn5FOjATEzKMwJqKYdn5oTMF8RtGcjmQQZs8D4wOO
	 K6BM6peECYeAQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	linux-wireless@vger.kernel.org,
	brcm80211-dev-list.pdl@broadcom.com,
	SHA-cyfmac-dev-list@infineon.com,
	aspriel@gmail.com,
	franky.lin@broadcom.com,
	hante.meuleman@broadcom.com,
	duoming@zju.edu.cn,
	rob_garcia@163.com,
	Ruidong Han <rdhan@smu.edu.sg>,
	Ruidong Han via B4 Relay <devnull+rdhan.smu.edu.sg@kernel.org>
Subject: Re: [PATCH 6.1.y] wifi: brcmfmac: shut down the coexistence timer on detach
Date: Tue,  8 Dec 2026 12:01:11 -0500
Message-ID: <2026-12-08-1-daily-reply-0008@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206-brcmfmac-6-1-v1-1-f56ad0e483f0@smu.edu.sg>
References: <20261206-brcmfmac-6-1-v1-1-f56ad0e483f0@smu.edu.sg>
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

> [ Upstream commit 9cb83d4be0b9b697eae93d321e0da999f9cdfcfc ]

That commit is already in 6.1:
9cb83d4be0b9 ("wifi: brcmfmac: fix use-after-free when rescheduling brcmf_btcoex_info work")
was backported as
ae58f70bde04 ("wifi: brcmfmac: fix use-after-free when rescheduling brcmf_btcoex_info work"),
so with this tag two 6.1 commits would claim to be the same upstream
commit.

Could you drop the tag and resend it as a stable-only fix, with an ack from a
maintainer?

-- 
Thanks,
Sasha
