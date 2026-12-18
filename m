Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598402;
	b=AngP4Gb5rEOAbR4g0vP0rgYNiap/a6oCs9KD5mipZzgzwT+a5ZivXWj/Fm3IaXpPp3Yz
	 C0cXYbiYCjzh3xCmQ8RstposLkcgUwslnD/uESVXf2pK74zyoBEVBDlIAm3fdnEmrUEy+
	 PqKN8o8pWj94rZFOsgWpNuHD1PqbyZX2wDshjpfQ4OXfSJbDqu19mg6Fe4deHfDS+FLx/
	 /E9oI88vLG/JQ0Pa8qTlDPEp25PflEqoLXBEcCblR3DKc/6+49PLzsuzSCMvyszidlqwY
	 D49CNnH9uK7r5QlqW0OdPowyVCQgYFNEXLC0s77a9n6jO6PpsPR72+F6x7Jmk88q54w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598402;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BJ9mKINBqtybacH4FXFS4hW/s3utr8DGP+Ze4MlzHfk=;
	b=qGuURWiLN8aXowxdyW9renWCOt7EDF75qXtUOPiFJ/Q256pSx1AhTfg8yaIOc+0CxQWK
	 kkAP2tC2gie/h5ENFOOExxUX5UqqEPv4rj05rbxjTmnVPadMV/r1Fxw56t5hw9mhBV+Oc
	 vqZXEJtFjUQk7ZfzHpRwepSuFYHJ0hFLyjnm+flnSp4ej06n4iP420jLFG/NEaDM5h6ai
	 0gmI5lpEKB5PLrrLbpAhzBGE2WrByDQWugX/5+w5k1T/Pg4w2xRjdleTFjZrog/Bv3qgr
	 NwZvmnx11v3o85gAIXvJmW9WCweU3+YH/Evku+4SDUmDpANgg0LoS6wyAHng24xsEjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gt380naO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3302B606A338
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:53:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gt380naO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89A2A1F000DA;
	Fri, 18 Dec 2026 12:53:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598402;
	bh=BJ9mKINBqtybacH4FXFS4hW/s3utr8DGP+Ze4MlzHfk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gt380naOHlKnc4c0MMmo3c6U5sK/acXuvWb165DxDxOXAsqzJVgkH2pQIa3dUKNiW
	 TWgFWUA7XXCBKL20nWSUoR/+yDbe2gbQClHn5CaoaNF4J31dpGAx6jdOj1IgqFSmWU
	 RbTC+oXEvdb5c2lNYJPYjKQRyiTcSLXllFmXofk8jx11cy5mNodAeL71FEnAMr/e1i
	 L4g2rGhLzzyfjNOzuBjafM47D2w4SCVJs/OZp4EQOWXuGCGA73eHH35bRBC4fUH5UO
	 sAZS872LPfW4c/HiaoZ4nrTGeEU83YNysk9ues2eKvdt/hSEil4SF4zlL9c2Z0OFU4
	 tglX8qobcVbMw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	gregkh@linuxfoundation.org,
	Fil Dunsky <filipp.dunsky@gmail.com>
Subject: Re: [PATCH 6.1.y] Input: sx8654 - check SX8650 status read errors
Date: Fri, 18 Dec 2026 07:52:37 -0500
Message-ID: <2026-12-17-1-daily-reply-0019@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179741540336.39.15153752601397117839.sx8650-6-1-stable@gmail.com>
References: <179741540336.39.15153752601397117839.sx8650-6-1-stable@gmail.com>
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

> [PATCH 6.1.y] Input: sx8654 - check SX8650 status read errors

Queued for 6.1, thanks.

-- 
Thanks,
Sasha
