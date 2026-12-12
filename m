Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797105755;
	b=5iCfIfSyTXkVQpmWel6mb7lMQNStSBqF7/GQXDEfUfk6kqHr0rCDffWvriTSeCGN+/8h
	 vyv1puFG9Lg93UK0NjmGCprKmMoRoeap9QhvEgvvdMNfgWb0CSmhoyKtePFT1qek7SJZX
	 n1bj99Xa3wdfmzrxbsNPc3oKINVPavb2+rdYfGANrL9h1oAeF8l0zeYhVVwC1poJveFap
	 pNnINa1uWH6z7EGAGgn2BetmN9xB/wJ9L2yJHhAn+zrEN2TRPbhFTdPDIIF7+hEEjl6Tu
	 WOOeFfPUYURSyf8XBQZvPwo7VSld6Qfc6BeqStT9HyQx8ut3AY0o6gwr0qBmrjAVh6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797105755;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tIzRNqPp7mB1dBx5VnkPYiPNx+70ABpWk/e3zT1m3IA=;
	b=buhr3TKaRvYkb0cidFZm3Zuy2deD214jBOuTZN/P7zKlDxw7C5mDWmkOVaRMcScPPcIa
	 IcDuyRKvCPWS6ugYAc3o1anX+UADsPs2lLSnAjTgpX4EG1ECp8h7SoH2f8NaM94fTuC4h
	 FXAyFx7BjnG6BL2CclN2smeMSSoCPnbqVqJe+ijN83oU4DGZIUcoTIxNGmpswsofrm2Nx
	 cmcvrrVKnRT5oxhCuWZ0Vzgy+/S+nu2un/OhG/3u7ZlRxqPG2w82/G08/nMzhPnkisazU
	 e1GRHpu8ikSLnQnDNAsiG/6CbXF35tgQkyHSxug+KpX65zz6eXd3/PFKM/3rXuuaY4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UKxCYCEe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72AF4606A32E;
	Sat, 12 Dec 2026 20:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UKxCYCEe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FBBC1F0156A;
	Sat, 12 Dec 2026 20:02:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797105755;
	bh=tIzRNqPp7mB1dBx5VnkPYiPNx+70ABpWk/e3zT1m3IA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UKxCYCEecCz1HetpTZvSdt6ljmrwv6Vx190TMM3YDxzbX1VGTWiUqrA6HwN5ymPP1
	 OkdA4WjJktaDBfP/COL1n4Lj+AmajP5jSQhMZdZvuJtDTgRhF3JCtJcpFO+QmWBgup
	 PeiWaIUGrNvnazFelOaKXJmlP3+jiI5wddhQD8g5z794BlhUop3NHhIrwYd5KbT/RQ
	 EZGicq6FbrOLEKrIjfmfQBkR7VOWpcQXIH5BDfuaRMLgOJdYD2gZUPzkxygn0omKtM
	 60jGAfgwLacevYi/qX2aIbD+zKQ8MJ/qA8qLYVadP+Tg44aJtsNc3Xpo3CDaM1tCZf
	 byAAKIOSFNeeQ==
From: Sasha Levin <sashal@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Sasha Levin <sashal@kernel.org>,
	SJ Park <sj@kernel.org>,
	"Liam R. Howlett" <Liam.Howlett@oracle.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <lorenzo.stoakes@oracle.com>,
	Michal Hocko <mhocko@suse.com>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@suse.cz>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 6.18.y] mm/internal: implement mmdrop_async() for !CONFIG_MMU
Date: Sat, 12 Dec 2026 15:02:06 -0500
Message-ID: <2026-12-12-1-daily-reply-0022@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212160448.159894-1-sj@kernel.org>
References: <20261212160448.159894-1-sj@kernel.org>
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

> +#ifdef CONFIG_MMU
>  /* mmap_lock.c */
>  void mmdrop_async(struct mm_struct *mm);
> +#else	/* CONFIG_MMU */
> +static inline void mmdrop_async(struct mm_struct *mm)
> +{
> +}
> +#endif	/* CONFIG_MMU */

The empty stub leaks an mm_struct on !MMU. mark_oom_victim() takes a reference
with mmgrab(tsk->signal->oom_mm), and free_signal_struct() -> mmdrop_async() is
the only place that drops it. Before this backport kernel/fork.c had its own
mmdrop_async() that really dropped it on every config, so with the stub every
OOM victim's mm_struct stays allocated on !MMU.

How about moving the mmdrop_async_fn()/mmdrop_async() definitions in
mm/mmap_lock.c out of the #ifdef CONFIG_MMU block instead? The file is obj-y
and already includes internal.h, and mainline has had no such block there since
47e725702b0b ("mm: make per-VMA locks available universally").  I haven't
compiled that here.

7.3 has the same layout and the same link failure (7.3.9-rc1) with its queued
copy of 44926897b6c2 ("mm/vma: drop mm asynchronously in vma_start_read()"), so
it needs the same fix; nothing has been posted for it yet.

-- 
Thanks,
Sasha
