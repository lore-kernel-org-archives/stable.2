Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798332521;
	b=vp/9ri/bz2kSlJJjFe3BlOGip2oaD+eMryrmy76hY+az56tWK3NRFQc4XXuemq7oPZZS
	 fqgfdmTIKjlGNILRkNP0APtoOguHAOh/PQW/vw4bEntqzLn+OSG5XiDevkLA1pwsxF+Kv
	 YkI10csZ+mMKtpACIaPf0CO7vjGDvxPFRjAd7lD3PlbDZa2vBF4y19pCXC8N5HyozOtOO
	 kSrABaHLl/1WFIkCW48xlMS+0bIpJj9lBlfgtCJdeklaB7cEmdAm4l20gtmoqLh32fEue
	 KtleO6dZYjLWgDJ8fkwC72HGVjwbRlONWzZhVHTA/8wM3Ttfn0SrGEs6M42BEMH+aAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798332521;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VNJ51eoDl1JXsijt0S+QZ3x5cTj26h1IYXeTFt3bOgc=;
	b=efTG4uhD4Dc0WIlBuB4ms1Lmy0+IhBuWzlqe//O2DnEQG0MeLx1HRdhjfZ3rKqHNuZUV
	 PIlPkYmkLbtpSZuixuKGq9wL4m/USQXWB6TQ2FDMoqvjF+vbX0vQTrXHn4QOBxKcxY4Qr
	 dUDhWUYhQuYes3VR7DrXxU41RugmKgv64MZguf0MIWeygxFzCSAPNaCg5Oc796WF1md4E
	 KONPyJsk4ZcI1HxLuszAF5lu96OI23Tza04cvsgtLUMPMntuQeza+v5bUIGIHWo5avoca
	 796T4IMD95cgpjwgDZttOj6ablXauQQSxnlMc+lRpZWfhudzr8DZDhgsP7jTDDgF8zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U6Jey1yw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31459606A327;
	Sun, 27 Dec 2026 00:48:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U6Jey1yw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A20F1F000D9;
	Sun, 27 Dec 2026 00:48:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798332520;
	bh=VNJ51eoDl1JXsijt0S+QZ3x5cTj26h1IYXeTFt3bOgc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U6Jey1ywBDpQv9UkDznNz0s49l10KaT/whrhGIy69mr0Ed8hu3JCCiuGMrF5Gzjf/
	 ZL1YQJnT/YJI0hAJIDX5VuOOjMjiVVaAmMufU/N+tp+tN4aPfgH4ye4AIXBb/xI6lz
	 SgFqWm0xkda5lt4nHfv5nXPQwnevkAcN8K/X/jWRTkIpZ9fsx+oVjbIwInr2SWwtTX
	 MGLY6gPE6quFyMFT7D3IZi7dPF2GKU998JARiMphvOpXxCPghViprLe8o9HlHcqg5v
	 qA9sVd9of9ORFxEEyxfd7zDDkETO7FhknkHg0wFnSBnbLC+gsl8GRfvpUYGHLkmiPn
	 ClMzKxJfPwoag==
From: Sasha Levin <sashal@kernel.org>
To: Jens Axboe <axboe@kernel.dk>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: Re: [PATCH 7.3.y 00/21] io_uring fixes for 7.3-stable
Date: Sat, 26 Dec 2026 19:48:27 -0500
Message-ID: <2026-12-26-1-daily-reply-0002@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226031434.3144574-1-axboe@kernel.dk>
References: <20261226031434.3144574-1-axboe@kernel.dk>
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

On Sat, Dec 26, 2026 at 03:14:12AM +0000, Jens Axboe wrote:
> Here are 21 io_uring patches for 7.3-stable.

Queued the series for 7.3, thanks.

-- 
Thanks,
Sasha
