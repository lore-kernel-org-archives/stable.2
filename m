Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366950;
	b=fmFESCv3JbQFd7bcLesR5562VNjaPDFCivoeKPfBa+Eq8cLHbaqiKFGE5566z0HPI0KG
	 /Q7ffXRkerXWo5qTDWq+1sq/HqfBH1d+HrxH6vdlT1qj4psg3baMHh5LR5FGTuZC20uq1
	 BnKhBwxUBvnv27dh1Io7IjSqpPYstJ/F4fZpi4GKRSwO8HgUWhl8vruqda/r9lBogJkPZ
	 kDHgMw3CIfY7ajPM4nX682o+GaxhbCkFC3yWNLl0YYK80vefYm/Ry5IycgI3eR8nUpneq
	 J/ZkX+yq9XjoDxk41TavDMPgkWTXoOIm61pEKjfnQbS0qzZ2t9QKxghSHBBKC6Jh5ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366950;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=svN3a7Wi2UEKXcP4bcZdu+5k7AGRRWSOoRYH2LQaBic=;
	b=por/634Mrg5HZzkfQ2Stp3dpFxxv6H6zalDrj405eYpQyttgDG9L7/gsiBMaXeT/qj3L
	 beuv23PK8UTyNnknuebMFR1Q06uL/9EgrPzYBw/Yj5YDOwToy5n3bYAHQeABgbPhoOB/2
	 JlGKB59fGI1vfl/Eh9HdTGFHmIM5lWYHV4eyqFx2ViY5fKTnL58ngKuCSvoe4oSATQA6s
	 z2Gp8njfVQqDk4KYK5rdK99lHePLSKWsqBcd6Aebr+VWOWDLo0/7D5ZT1CwYVqnjRk9a1
	 ZoPP1Kv45LCa1FHZ5fKSpp8jUIYOkxT7/AEc9KoxhHcA1lySCn04F+YQI6PuGJmFo3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n2fez307;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC535606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 20:35:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n2fez307
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27EBD1F0156E;
	Tue, 15 Dec 2026 20:35:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797366950;
	bh=svN3a7Wi2UEKXcP4bcZdu+5k7AGRRWSOoRYH2LQaBic=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n2fez307C4oZHiG0Gwv4prNn1yAGgdlE4hsP/kFRSvnJLIlYpe4fclWJoFOP6zsFg
	 jk5Dvn1ufnutxAHXPYO/SxSJBjMaEKRPDY4GmUEfo9HZCxt9Jgke818tbXyUGwap3U
	 ZAsPLt1kPUcxaImQZivtbYSBqselPFr+s+dor8sPCXrkm5YuUYmAeR/2b86MZRPRks
	 RElmpV7HCjMQ4FMpcI4dU9wxTQfFasYNQPSbPfkw3UC6qh+FbEzQ5mw7PYtv5lnc2W
	 3m/YAQKISxhjaLhuZvUhG5JD9/AXBZK2IovNGxd/h9JjmQDBWLUhCKiQWUBfxOX9PX
	 5rITM1yrIMs1Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	gregkh@linuxfoundation.org
Subject: Re: [PATCH 6.18.y] rust_binder: align scatter-gather buffers to u64
Date: Tue, 15 Dec 2026 15:35:28 -0500
Message-ID: <2026-12-15-1-daily-reply-0010@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215142527.3132666-1-aliceryhl@google.com>
References: <20261215142527.3132666-1-aliceryhl@google.com>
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

> [PATCH 6.18.y] rust_binder: align scatter-gather buffers to u64

Queued for 6.18, thanks.

-- 
Thanks,
Sasha
