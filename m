Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278978;
	b=WdDOQ6EcHX8vmldlV9YTwY82Osi7g0HnRt+1Oiv546L20nimaQbUc8dyfqQe7wFrlPRK
	 nDCljmrDIF0o29yeTlcauHWCzfL0yc+ItPRsQOB0LFE9HpuWBZQMjdbEVkDJkGojd4V01
	 oqqXsQjoCVFan156u4XWNu63tCZpkr2FG5T/3VKDs1YtrHiZ2u7Tpz4Oh3cvRcAuRTtWk
	 zk45Wh8tVrCoWTchA9BaERkcwujseHl57m3S5ZwxN95mJutsQO6e4+lTURsLDHrwOn8PO
	 rsOrYOoEhg0y209qMf4MVyMXv4R/pzMEGjarGA/KVGevx2pKKBR8EUpC/EmL7pEdIMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278978;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dgxV6wXC5VozonxId7BGkIzke8LyUbyEWstqSTZbrUU=;
	b=DdKfTfDGrpa4FVPmGgvcElFYHc1ZNLd8I07HuXV7ypc8/jiu8dTABFqxAlBmML58m4VN
	 w2oklZxnq+NUWKTehQkvraU39ip2xwdGqR9IH8z8B9L9SJZXyR9xJE3hHAHdBAEtM2IYm
	 JBySLKc5KetgcnWIxREAx8uFMMFBgInzveqapxV1Arg+bPaJ2cvKj/QaAHjOkcLV0Xj45
	 fC6dhuS87J0vEluDDHgfcTcXqmUXptG0g4BI8cYbC95/kLQiAJZ9c2Lck9LLlW5Kb4tJz
	 n6NJazfHNzY1t68VHsBxk4XioikVHxAD0t7CtCufmrvjUWgkSQe2G5o5YUxgUGdIgRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SulSwZvj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C734606A327;
	Mon, 14 Dec 2026 20:09:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SulSwZvj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8F211F01566;
	Mon, 14 Dec 2026 20:09:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278978;
	bh=dgxV6wXC5VozonxId7BGkIzke8LyUbyEWstqSTZbrUU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SulSwZvj/YSAKDaNUVBFzKJm6ut2D0Y1i7jS7xR4rRRnpx1HHH+B8IqBoaZs6Pf20
	 pl90oM6oZlyoHr5qFeY0faZfLRn1kJ4PvUv19jsUq37UZ6886cDqFKi6v2v2P4PcvX
	 eHuloBAvvLQ/OyiFldKhalTpHt3HjK+2WohcAHMb1DgTkv4Sbl3XQlrR7dDtWp0BxR
	 etVSQg4idQ9YuPinMxskz3EJhFvIKS2+fTcM9rHf716T4uGa1MDm7itwgJReIUUKUu
	 RTfKOQ3Kt2+p2+mcVSAq+MVcVgVm1kNKoNL/jDrRpYprZ0mFvWNvNfRTYWEosJN6ZE
	 dlZWck50uZj9A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Sasha Levin <sashal@kernel.org>,
	SJ Park <sj@kernel.org>,
	"Liam R. Howlett" <Liam.Howlett@oracle.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <lorenzo.stoakes@oracle.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@suse.cz>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Subject: Re: [PATCH 6.18.y v2] mm/internal: define mmdrop_async() out of CONFIG_MMU guard
Date: Mon, 14 Dec 2026 15:09:17 -0500
Message-ID: <2026-12-14-1-daily-reply-0016@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213220142.7760-1-sj@kernel.org>
References: <20261213220142.7760-1-sj@kernel.org>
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

> Commit 05ba2b7861c2 ("mm/vma: drop mm asynchronously in
> vma_start_read()") on linux-stable-rc.git fails build when CONFIG_MMU is
> unset, like below:

7.3 has the same link failure, so I've queued this for 7.3 as well,
thanks.

-- 
Thanks,
Sasha
