Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797733148;
	b=0ltNMokO0/nKRTuw4BKNGovzQRCkv8XUWhUIsVYnE/D/FKtnmdPzDEUr//J+v8g7tKBt
	 J991khFQUExxPe6qI4+UcfZgabOKZ0yvtOdNwpwykHF15Mj5hrCxe3FO95VybFnYLzCDa
	 ga9C8r5n8/2haFxU3e+uPxaNMm+vsgNelTjWpQifI4B6Oc1Ly4EomP3VNsRnPJgKLN23m
	 K4FsXS60lTHYuVthVn9aEcmUauQJbKOB5REpqKAufeLGMbfVQmP+zHLYvR2pTemN+RsNI
	 zVp9RfoyhltFCwjulAR7AeesnObT9B9dkiLyBe8JfLaEKo7cHOmprWOeLQPLyHgGfkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797733148;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=l1zTQsCHbAksmeDJl3YrGAyXbdgPs1t99N2r4x/N+uE=;
	b=ExW4CJyNI+7mQSlDtJSxTpEwr/ta4R6D+VLQzSviz4OwS7DT03H5cutNmAkDFQdzAk3q
	 r7eiFUiv69LdWxRQSKoRyyB4fga4+0wQoN9NtU2PVE2n6W7PVZdLHy59EMQP7Q/dgcm0o
	 kBdFOFTiPj0vCLkLvNNT91Ck7FzCjdQwMMMJBKDdsko6OiE+E+D5xHDVMKbRtCzNJS+dk
	 Bv4XA+i78ELCRdkVnEjTR/mcg9qpyB3QMZIxHiiDw/tS1yQ8+OQ84lAWaSdkUIUUcB5Q0
	 Bzq84hEPgS6xH2ECqA+3szA8ZwPtQLLCGpqh9xl6gMkroa0a5wGLEAOJDnfkkFRns3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HfNqalYK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA0D1606A339;
	Sun, 20 Dec 2026 02:19:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HfNqalYK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C799D1F000DC;
	Sun, 20 Dec 2026 02:19:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797733148;
	bh=l1zTQsCHbAksmeDJl3YrGAyXbdgPs1t99N2r4x/N+uE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HfNqalYKbO4UQ277dYZTaKcs8nFbZf4gtUftN0xPDN3z2x0pW4IVDL4QVODPBTwCH
	 DyHQ9U0oKnbqK0LtP3GjG4cGwEG6REiuP4pLqFrq4pdqenczVJpybrFmPPEO+BzzOX
	 0Fe2g5E8WuHcpd5dCVaDIzo6XG/bKhxfIiTSpKApdZ27n6xir2G5Yn9m+tuFB+6jWo
	 d1iQZP/d9yqK6WB6CXbTDZOp63omEl8SOtYLlEZrpoDEm0OcSUWlw4cjrYu9VlRU1J
	 RsskknmPsQOvEh9QWXYl4LVzo/SX019srWx1xWuESRUf8rrG3HKRcwFitLPS7BcNZm
	 IbQ5KoyM1TQsA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	linux-sound@vger.kernel.org,
	broonie@kernel.org,
	dragan arsic <draganarsic1999012@gmail.com>
Subject: Re: [PATCH 6.18/6.12/6.6] Backport request: ASoC: amd: yc: Add DMI quirk for MSI Bravo 15 C7VE
Date: Sat, 19 Dec 2026 21:18:35 -0500
Message-ID: <2026-12-19-1-daily-reply-0022@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAPMshkBSYPMRVuTfXvMwi5dFrKsBOKK5XbSPjbU4QVzTC47G6g@mail.gmail.com>
References: <CAPMshkBSYPMRVuTfXvMwi5dFrKsBOKK5XbSPjbU4QVzTC47G6g@mail.gmail.com>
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

On Fri, Dec 18, 2026 at 05:14:06PM +0000, dragan arsic wrote:
> Please consider backporting the following upstream commit to the 6.18.y,
> 6.12.y, and 6.6.y LTS branches:
>
> 0e60d9661664 ("ASoC: amd: yc: Add DMI quirk for MSI Bravo 15 C7VE")

Queued for 6.18, 6.12 and 6.6, thanks.

-- 
Thanks,
Sasha
