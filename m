Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798332524;
	b=hTkgNgPjHY3ufoA98RzRjh+OOF/EF6FZ4N5aZB8m5HHsmdesOvYHE0CSb3FIl0YBBUSx
	 jiM+zudCIxWKJR40QFXSb962bWSbFjGP/69ym5rfcYL/euAghHHVTwX2XEVZBpPFT8HzF
	 iCk3VfaGyHnig7NAkuvYHIphw9SNrkFcC73o+JGVVo3Q8oGgaVGtUhiBd+hRxBILZdzNP
	 j3oXlWym9kYH9OeW+sN6aWnrpjsB1DvmJAnNd4liPNYuNBmNnksjDGatl0H+sYTGj8zmx
	 ZKU9PoiyLjoeufK2fTtg+eSIUsODWrCSOCCYgXXUw+I81zlNCBAzoyBxtQmsqxtBj1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798332524;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sf5/s5Oibvxpm/CzGUbvqxvVjDcIlpMmWijWPImgJdk=;
	b=cSDledgRLsFdBEIOoS5onWplMsC5n1xrA5V/lXIOniq8kn3N2vwm0Rfh29HnjL34T06P
	 jzIGaRpHwySzMzToDVeye4c1EdPXNp0r5bbuHQ5Jm6TRO6ZquyPXuIAob9nOUA/ifYXby
	 9ggljBG1DCENmYPkk/oxjIP6ZJVHYAd5jMu7KG6+lRu1MfRmFZPaZ8WynTU2+FBKs8ZZ0
	 J7CGRLhSFk1u4fkLPfbo92F+QGo9cw7E+GT/uBaWmfA04jVfWEOlgDJeBclxUXLvrf4p/
	 FFuWJDVnXXTFtocOSzfih2weQdPRTFxEVlljTM7cGP9eNuEjtLc7ZH0DQab/aY353Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VaVBMUTe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BABE7606A322
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 00:48:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VaVBMUTe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D22A51F000D9;
	Sun, 27 Dec 2026 00:48:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798332524;
	bh=sf5/s5Oibvxpm/CzGUbvqxvVjDcIlpMmWijWPImgJdk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VaVBMUTe1Q1JJI0B+bnARwicBJn2B976R7lUNjcnKkXvgAuSGFzmCfbKaqTN/C8r8
	 FBQt+jbOPYclMt88OpO+ZqebFyE14YVfVUybZSoH7JXHJKWmvWhNlbbgX0pm2tYeZE
	 Bl6Eu+3Tzlv9OTbimBwE6lbOy+/0C44vXZSQSzo3CBe7UYNWz7Y/f+zB28kWgHI0hI
	 uAvMRgR+ThmVwwknYsKo/2ua0L0A1JyuWHs+9ZdsUwCJKD+7oQgZyYt4WMPOR2st1t
	 9cGOZaKK2Cw1Vqj7WtT1VSmFn/eKVLeUw6D94miyGbBUWYJVjTq64ETT8ZK0jrmyKz
	 FnuPfxfVj+TXQ==
From: Sasha Levin <sashal@kernel.org>
To: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	mst@redhat.com,
	jasowangio@gmail.com,
	eperezma@redhat.com,
	jon@nutanix.com
Subject: Re: Please apply 3b34d6324d1f to 6.18.y, 6.12.y, 6.6.y and 6.1.y
Date: Sat, 26 Dec 2026 19:48:31 -0500
Message-ID: <2026-12-26-1-daily-reply-0006@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <010001a2b177b6a2-491c2f7f-e70a-478b-816b-891c826702ec-000000@email.amazonses.com>
References: <010001a2b177b6a2-491c2f7f-e70a-478b-816b-891c826702ec-000000@email.amazonses.com>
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

On Sat, Dec 26, 2026 at 08:29:02AM +0000, Ahmed Abdelfattah wrote:
> please apply this mainline commit to 6.18.y, 6.12.y, 6.6.y and 6.1.y:
>
>   3b34d6324d1f ("vhost: use "checked" versions of get_user() and
>   put_user()")
>
> It was sent as a speed-up, but it also adds a missing range check. The
> tag would have been:
>
>   Fixes: 030881372460 ("vhost_net: basic polling support")

Upstream the commit is described as a speed-up and has no Fixes: or Cc:
stable tag, so I'd like a vhost maintainer to confirm it before it goes
to stable.

The reason given here is the range check that has been missing since
030881372460 ("vhost_net: basic polling support"):
vhost_vring_set_addr() verifies the ring addresses only when the queue
has a backend, and vhost_net_busy_poll() uses the paired queue's
used->flags and avail->idx without checking that it has one.

Michael, Jason, Eugenio: do you want it in 6.18.y, 6.12.y, 6.6.y and
6.1.y for that reason?

-- 
Thanks,
Sasha
