Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851288;
	b=zL0eq8FJo/t6lVjq7jRdqpYj1qNzc7OqsCpCo4WqV1zJsbmC8ZLuyYYFNuDcC5qXDRLZ
	 sAr6mG2ASX4Zz3lUTvCQ8GLXntdaJh+ln/oYxRBJ28qlwOklIze5nakAHGPSfGd1+VuCe
	 kvMgW0tFlHd1VfMnyVrWrYYs2l1btx+LoYuIdMeZBRqRQA0qNG2DzQJrzpemgjTy6MElE
	 gzoKrti7c7ZRYzCl7n4Brb4D9ftq1rTz9wZ+y4ApW0hAt8QSlQq6Z3y1aNq6yR6A67n2y
	 OlNOUqT7NtVdIb1aV4++wuEKSs/nps15sGBHXJX2b/VZxliffXN9H+x0fHavKctL2wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851288;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=27J0WqYybzFk+gZxwss4tijnPI9gSHFsf1v8Rox+wfE=;
	b=EzI+sYmQgF0rI/+bx4+nqm6kG+tmXrT0TSIFg+r+6rSuD1HqlM3vDkp3N/rIA01HsL+B
	 XgmaYjdGyD4HveIf4Gr4+over1CC/0jQurb6AIhauGO99UpuO+MEUEfaTrqEXjhrjiyXq
	 TOCfs05if6jqWT6O+OxEUk3jxsKIJwDzlj0kAeWJfDL07AW3M/gN8JuUpniIJ5IyBKBXr
	 l/TdsYRVWOHyZxh5L5ynSu+OtZRn3xEUjeAHEAG7yhGiWwlUeuuH4j4ins4msxIbDDY2I
	 3HNxDI71O8hw60YFLdO0dKhyUxqXD0sv9mBKSxnnWaPFlZwb3ZBYbRdUaw1dUlHFiHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a8lf8y85;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19549606A329
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 21:21:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a8lf8y85
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CC6A1F0092B;
	Wed,  9 Dec 2026 21:21:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796851288;
	bh=27J0WqYybzFk+gZxwss4tijnPI9gSHFsf1v8Rox+wfE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a8lf8y85SeubXMzWAjifvIhbOeC+FM1SSlJBeu9sHGYBut+9TT4WSvCVErfPeGTAB
	 3EXCifO1948MnBmDa52vd4futm7rmvHnUV/yiae9cngRu6X7+ucu5lc7IHTgDOfGdr
	 62c3Cx94FQ9vgujJWQnbbnvWntQIkgeKT8pTawaK5fvQ9+lJWcuPzLJJm/0mthRqaZ
	 oymTLRR4fSIbVC09QjjIKwGcHqfji1V67IMvEdB4EIB4SKvN6ox6CTOmeJk8mhdkS7
	 GHUKXlyC1rDYdXEpcR3h6aKSDjbOFnyQVkgVmshT0N+u+kYvbGWXXP90EbWPQnyfQi
	 K3VFOiU7tGtjg==
From: Sasha Levin <sashal@kernel.org>
To: gregkh@linuxfoundation.org
Cc: Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	kkU1444 <1691565877@qq.com>
Subject: Re: [PATCH] ntfs3: backport 859d777646b5 to 6.18.y and 6.12.y
Date: Wed,  9 Dec 2026 16:21:09 -0500
Message-ID: <2026-12-09-1-daily-reply-0014@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <tencent_18C4483D3E00896F081ECA6E3CAC76F19F06@qq.com>
References: <tencent_18C4483D3E00896F081ECA6E3CAC76F19F06@qq.com>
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

> v2 of both backports: same code as the first version, now with the
> upstream changelog and the original authorship instead of a placeholder.

859d777646b5 ("ntfs3: fix OOB write in attr_wof_frame_info()") is already
queued for 6.18, 6.12, 6.6 and 6.1, so there's nothing more to apply from
these.

-- 
Thanks,
Sasha
