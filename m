Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182766;
	b=y4n26pAnGWu9OXh/kKIw9Qb87bwU0kkNYJ+kyYOUWI0Hxawyr4H1GfLs//mP9oeqoWXQ
	 jinQP2/BivNhb4tPMfRmSikmGoRWXM8vHyx0C9w69XDt36sKr8jARl/pN/SiMSG/Sxdqg
	 9axE5MgTTsre2OvY5VOab1K5ELbkKT0FyjoV/L5OVDY9lUTJE7KtjIM3GOPU5UOxSMnp6
	 xaNO0gHaRIdYQ/UatWB377Bt7b+i/y+atZxQVgBna3HywywVydsEUvN0QFPtmySHxRY80
	 /qJU1s+ghIXEPIEeAI5WncGa1PRjc/uhUFuQDTHc7gJu4lDDMbsusAL7EUmWmmldiiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182766;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6Vw31SddWVrrTqfgi1Ymqdx2Bt4BYzq6fX/XnC1hdYw=;
	b=InCqMtKaaVYfoHqoSoXCHf0mTa8lBA10uTookU84R2e4vz8KmuBjlf0JOm8ww36l45Gz
	 iR42VAxZAMx/JaQG45G+XpZnmornCX1md5yG+53GmFI27DxkwlXnqhVHPtOdtnc/DxYRN
	 kiUIBq5qGzVGBqwfp0eXzCUrvF+PPJ1em5M+NE0jImFAXCAz2DtBR+An6rD2o49m0chDx
	 tqTCqTCVK4ReiTO3DKciXEHh3muuM7b9AVrO1WYn+R6aKoJoWWYwcSaCt21NH+i3FT3wO
	 DP1jOLEtuXnKpEuKUh7Q8HyMZPAsvdmieqEqC0438eed+WFNASOzgnLdfEu+aZzF1CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bWeH9vv/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EC92606A329;
	Sun, 13 Dec 2026 17:26:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bWeH9vv/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C6871F01563;
	Sun, 13 Dec 2026 17:26:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182766;
	bh=6Vw31SddWVrrTqfgi1Ymqdx2Bt4BYzq6fX/XnC1hdYw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bWeH9vv/+HXoIXPW/64jweBfgbMHIsi2vd8IJxpPt20ATpYgEEcK81wagY9Wif2G6
	 r6k2d55kQpcxPZoBr/jK68ZZMnrm9xILU2qd1s3PfhXbU/Ilkl/6yIc1F2zTmM/T+W
	 yYCNuU5tgPhWG2JLfiDDUd/GpLoJeCPFQSSj49e7WpmQUQ9CCVhmNfUebwuWrIJ4Da
	 +GLqs9S5weKf059YzTnunb5EFnoW+kU74+axuM2BIolbSWfIjK37fYb62vgMgCjUus
	 it9m+NQpv8JD5plt8ZuEQaHIBYIpK65o4YNRFAEO0JLDoMxADEnuGBomi8FnC3o0Yb
	 qPrzdCYmvDX8A==
From: Sasha Levin <sashal@kernel.org>
To: Salvatore Bonaccorso <carnil@debian.org>,
	Vivek Goutam <vivekgoutam2003@gmail.com>,
	1155086@bugs.debian.org,
	Yangtao Li <frank.li@vivo.com>,
	Chao Yu <chao@kernel.org>,
	Jaegeuk Kim <jaegeuk@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
	Julian Lorentz <zsiamion@hotmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	"Barry K. Nathan" <barryn@pobox.com>
Subject: Re: [regression 6.1.y] Linux kernel Oops in f2fs_issue_flush() when booting kernel 6.1.191 and later
Date: Sun, 13 Dec 2026 12:25:44 -0500
Message-ID: <2026-12-13-1-daily-reply-0002@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ba94d173-a6e0-46d9-9336-77f0a50d9c07@pobox.com>
References: <ba94d173-a6e0-46d9-9336-77f0a50d9c07@pobox.com>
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

> 6.1.190 works for me, but 6.1.191-rc2, 6.1.194, and 6.1.195-rc2 all
> oops when booting.

6.1.191 got 967eaad1fed5 ("f2fs: fix to set flush_merge opt and show
noflush_merge") and 458c15dfbce6 ("f2fs: don't reset unchangable mount option
in f2fs_remount()") without b3d83066cbeb ("f2fs: fix to avoid NULL pointer
dereference in f2fs_issue_flush()"), which fixes this ro to rw remount case.
Every newer tree has it. I've queued it for 6.1 rather than reverting the two.

-- 
Thanks,
Sasha
