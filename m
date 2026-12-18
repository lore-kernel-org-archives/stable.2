Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598416;
	b=i7BxYpUHAjZUlxNtMeDllYuj7WeeXunlV5evs1BZqNdFFR/cshdfQTGGqRl7EMSZKsFg
	 xQiyfApPRUjtLA5NOAPeSlZ+pHYtFQ3eVyTrMlgtXAQfy5nW2IdzfCWpA/4vmv41GC5aq
	 nE9ZFPKAPYHGf4Npsy2ueT9kBZiBmMOHs/PWjDxhwqXYdID1Ap/JF39mmsVnLaPJgcqVJ
	 DlbjAijgdmKC2jjqWeQcmBF05krlWY+4GrbaUSpP+wBn/b9ek+ffj5atBXLQLIrbsPBLa
	 Rmq8GLjyVT4vrNyeuOAOFH1EbdBjCyte88CvI9k27KbhOAX+N8jmyDEGaCc480vCUQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598416;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7EctT7G28Yyv49OFCDNoraFrzC86OwRwfK5fh18KIfA=;
	b=Y10Zo11I2UrH8JyNnZNJ1hgJc5TY39mtfDSSb3ARlkNY2eAIcyl0KAC/OkNneSd98iF2
	 tkVa4v8e75yU2BhQLRJG4uspBhpvYYGuZymQlNTBxvDn5Uzzr3Wfhd+fcBydDL/iFkroK
	 WxxjAb+KUe7WtO4O5fFIfM4Z7N5MwCqr81f6U5LFFd4ITyfHCuaqNBZ3AsFgiZp2lXsZg
	 gsQ6Ww8TbrwiDPwpnczDVegSPKavBCyvoQRaNSIkebZg3CZwQwf95RI6y4Vp68loeilTw
	 h0oO/fMT7vqhdlu/hO5UbM+jonyg2+Lwq83HFlfu8tssFA6QXIzRX/I/oFpiEYDbOEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JWEd/xaE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83EA7606A682
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:53:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JWEd/xaE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48EF91F008B0;
	Fri, 18 Dec 2026 12:53:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598416;
	bh=7EctT7G28Yyv49OFCDNoraFrzC86OwRwfK5fh18KIfA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JWEd/xaE8D5ltJSFeNLA3Y47IGegaRXeQgzzs7QnyQC6HBc8vaRfW00rWCA9loZqZ
	 aiJeQCs9ws8UImiEHVpoMIYBtiBpg3Ifbr9zhu3EPn3+ow/jvtvjDw6AbGcxAjtYjz
	 xozNaZkyBDcvu6Zai3y8kERqEmwDsFpqNXwyLsxJAj+gfWonhA1Fmgn3yjd53BAm4M
	 RrrczbDHCFeY3/TqRfKBwM5gWhz7pbhMSU+xwv955ScfZqK+Evj37yu6DbNkUkW2Si
	 mZmuklY0wUWu4dDza07wOiblvfjeegHrd9QMN/dKriZ5+nPaaz9I/XcxK6yovkm1fw
	 XTT6ZTdqRih3A==
From: Sasha Levin <sashal@kernel.org>
To: gregkh@linuxfoundation.org
Cc: Sasha Levin <sashal@kernel.org>,
	hang.zhengyang1010@gmail.com,
	stable@vger.kernel.org,
	tj@kernel.org,
	jserv@ccns.ncku.edu.tw,
	chia7712@gmail.com,
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Subject: Re: [PATCH 6.12.y] sched_ext: Don't enable or disable a task being forked on class changes
Date: Fri, 18 Dec 2026 07:52:50 -0500
Message-ID: <2026-12-17-1-daily-reply-0032@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215170841.27590-2-cheng-yang.chou@linux.dev>
References: <20261215170841.27590-2-cheng-yang.chou@linux.dev>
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

> [PATCH 6.12.y] sched_ext: Don't enable or disable a task being forked on class changes

Queued for 6.12, thanks.

-- 
Thanks,
Sasha
