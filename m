Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749309;
	b=gQXJDjHuaCTwfbq86R8e6ynvbC+fi3LTAA+Ki9qQxG9ws49VILDbz5f7bYVq4yNNeIPv
	 u/pqKPy9HE/c1+m350BjlFGpkZbnvFXtscmJXTlpiAVjjUi0wH7KXiX0QeVgcdLahZVs/
	 0C4xc+sMvsXxx5JnRm12nv5lZS5E3GbwFtx4xiKro/a7qmxyX45B7Q1iX8mfTNIoBrh8O
	 zERM1jyt51v2LhyyXnrpNibPB0pF/l25fS84xd+wh44D1GqpasDREyAOiV1GS36JpDP6T
	 7dQpFOj6BqWlzl38d+KTo15KPBcRpUJI8ODe0SuLIzldLQGisOhX9DMB++xEortLcdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749309;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4LPeOcXDf2i2bKkCKgBP0/nIWn1F5PvLvSNcI1coTGs=;
	b=OheVG1bNun5ETACBAlNJlnE2A1UIWXBqkMGxRFSnLdrqKshBjZO9XHKStYjGmvgM3dj8
	 altCyUMIrqV7aDXhdF7TNAAhv2tc2MJ3O7lg5Entwp7lkcAkzi+7YfoyQSSfvj20Y10qP
	 fxTij820nlf5gQsxwpzFXgpjOg90GevUfi1P3HkeH7uLUpbuV6F9gDlHuqzbW0ZfmXHlX
	 v1ReIRm3s5pW0Jfe8e7PckUODSz5gBx538P5Uwn2+Xbi3Xn7WEMFxjuNIxLFM1vVZ1mbQ
	 5t6epDrjthGoSJUW6GnpHNXfesLD1h9U5qe8vfaMJuEwyP8MNuvB5wO+HIkYH46gpnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=USrUr7Qj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 630A6606A333
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=USrUr7Qj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F8A81F00A13;
	Tue,  8 Dec 2026 17:01:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749309;
	bh=4LPeOcXDf2i2bKkCKgBP0/nIWn1F5PvLvSNcI1coTGs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=USrUr7Qj4g515n9YUL3Bzp88+YmrO2XixW0+3KZPgHJ+D+Sk9hKZoCUMnnUmdFvBT
	 wVV+Em2kkaujwFTetzGYLSOVFMkzfKgWuxelY1f8TyTnm2Yb0Vn28ZMsKf3hknaKhC
	 pAWNctjclHVToR5+YboOu0WxeX/ivT1rTB6SM1qb1PR+ya3coFt/c7QyjQmHZNTwtW
	 1th0w6d3VjmHW8tk4DyjZ6oYYrxg9VVF6g0azwshvrMKIHvhVOu41hvRogW2VnR3Q9
	 wo7Vu5ptjqma9K3inxe+7BM+CClknRqUyPIB/IUMYpBTk8P2Wid5cmQyU/jfbfwvs3
	 Ty0ooRzvav+Kg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Hui Zhu <zhuhui@kylinos.cn>,
	Andrew Morton <akpm@linux-foundation.org>,
	Barry Song <baohua@kernel.org>,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Yu Zhao <yuzhao@google.com>,
	Kairui Song <kasong@tencent.com>,
	Hui Zhu <hui.zhu@linux.dev>
Subject: Re: [PATCH 6.18.y] mm/mglru: fix a no-op lru_gen_clear_refs() call in lru_lazyfree()
Date: Tue,  8 Dec 2026 12:01:19 -0500
Message-ID: <2026-12-08-1-daily-reply-0016@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208101853.17381-1-hui.zhu@linux.dev>
References: <20261208101853.17381-1-hui.zhu@linux.dev>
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

> lru_lazyfree() calls lru_gen_clear_refs() after lruvec_del_folio(), but
> lru_gen_del_folio() has already cleared LRU_GEN_MASK, so folio_lru_gen()
> returns -1 and lru_gen_clear_refs() exits at its "gen < 0" check without

Queued for 6.18, thanks.

-- 
Thanks,
Sasha
