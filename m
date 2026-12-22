Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962395;
	b=VLNC7hRECk8o1HbfqP60a222i5/0yF7jIAC70ukL4joFa22PeUOeapCLPlnXJPQArRou
	 62c7FT+Mdm3oZMqGCpJD0mCEOYiCFheisYPdErrhEV8EPiuzg+JUeNHiWta+Lb+y1mQxj
	 NLbv/6R1PA8+OCKTP6StH37OFHIve2W98No/4ygWFbCzT1bUebjv4mrBbVNDKBFpJpqbj
	 EnCMgr+CJlNxkKMw1MWvPo8n4PQ5jgv1AYQdLCNviDx+X5H1lKnCSKMn3P0P/0XDQbnoH
	 X3Y6+1NAf59WtN9Xr7IWqqTQdmIqAW1sfq28CM5pmfyMjOl05OCqino1D+ew/k1psFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962395;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=PoK8DXS/O9RRr4JLi5WjOF2MzcFnOZCJ7nd3Wjvj6Lc=;
	b=umeMVsXH6cIxkjCwcx0TQSiAr6jDC+LspIc88cH569QkTrVaXd5TvmWJBwyrgs/MkEFf
	 Z8Is2zDyt42A4rvRhXEoHom9OQOspXQs8qDDWwLbGD6L1Lt3UqDbVEEczkLBMyjJVTDa7
	 5bX/Yh+Zb9V/KweYOLK/3LaBiqydAyLY9amr2u4YJ50nQYI62L2N33izjfDiZLpvkUkRJ
	 Vrvay65GT34FOVqseUJU6Zeu0vK6F0O3zGDAwFrDrc6G6FBO6G6uN0cOidCYSmr7gRZaZ
	 A0DpWy8cPDuwFavy2np+4KneNzmJUq3oIpzb2CFKYCAooyGCsvY/ZXcwdq6IwxHD2rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cftJ6g8I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DACF5606A33C
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 17:59:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cftJ6g8I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35B531F000D9;
	Tue, 22 Dec 2026 17:59:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962395;
	bh=PoK8DXS/O9RRr4JLi5WjOF2MzcFnOZCJ7nd3Wjvj6Lc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cftJ6g8IjC6uNX6SIrWUuAcFcgJp4Rn4QiL9eOHnB0t3/pev6ddaZgKeYmBqDmTxJ
	 LsW7FDaaR8FK8jNpR/43Ik7oruW3AtNaDhyPZ8OPhSRLhg9bVpHdxA0z+vsW/Xjlf8
	 5Job1nt8qIg8iYoScCMKITWR9gs1/oznmSdnOTM9P7G7LgXxcOXdU5Tf0tUUVuhXrz
	 UAIEiLpin0NoNcHkN1CAW1YiwdUF0XrX3SioL6tqtmp+kyKnrPuceCSk0rKTezc7Rg
	 +9UkNrOL6A3uvgU6L4C50y/fZNeXywe+B3+1BmfDiIx4Ne0DMtLj3yCi42Xc4SZdko
	 dQHQ/TG99+EZQ==
From: Sasha Levin <sashal@kernel.org>
To: Tamir Duberstein <tamird@gmail.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Christian Brauner <brauner@kernel.org>
Subject: Re: [6.18.y] regression: mount namespace files can't be bind mounted into older namespaces; please backport 3760342fd631
Date: Tue, 22 Dec 2026 12:59:39 -0500
Message-ID: <2026-12-22-1-daily-reply-0002@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAJ-ks9n_fxUs+rEDze9Wi-DAz_1ZtvDGYQX1Rkyz_RT3d2tv=w@mail.gmail.com>
References: <CAJ-ks9n_fxUs+rEDze9Wi-DAz_1ZtvDGYQX1Rkyz_RT3d2tv=w@mail.gmail.com>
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

On Sun, Dec 20, 2026 at 01:59:23PM +0000, Tamir Duberstein wrote:
> 6.18 has a regression in mount namespace ordering that 6.19 fixed. Please
> consider 3760342fd631 ("nstree: assign fixed ids to the initial
> namespaces") for 6.18.y.

Queued for 6.18, thanks. I took the whole commit, uapi part included, as
6.19 has it.

-- 
Thanks,
Sasha
