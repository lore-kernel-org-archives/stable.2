Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011015;
	b=uG7MGKi8SwugwvteT7/RzTF/rKgl/bsmcBKr4dF8Oj9J7iTA3o2veQrns1ycgpfeMZwj
	 lMTxQNm5PtCTr5d6yu/7/xV/li1J/TlbbkszwhNBLzBqN2uzsXgeHT23KZPXJ9ZBrMtsq
	 6dL3wAonNg5Vfy5Vjn7/+HbIbZgVAjYzSoVHXsTfiCC7W/83ECAIiyeHdMeFZXEpd1Huw
	 9YyUygIHfcboOvWAlgPptHMsiWaKt0taEioR7e8U+Ka8dEQFi60Ti4RyqaEGzWaMF6LMQ
	 oSf/v2oGMt19vV+KMu/txSpJrwtcrzQZCLXuQrHHJwRK4Mu3PadQpMWCAWBdslo0A3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011015;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hSEjQ56OjDgglcT4/42mztkcRvRm4WZ3Jkbo0NFF1Dc=;
	b=F4WylUJRTA2PVmkDiZXPqxKosSue7JLDkcWgn8ImpZwXOHPnRK4i9CrHYHvro9+0TrdH
	 zBZDHXnwYZbXjefVOA/ZYNFB7lhsKBX12uXxhlmVl/bQdRJbqNfZYttAKbecf+V2AT60H
	 J9/L5pDahC6jhlkpQLGcyrAr9mW6C+Da0jGfRrTAHKMADd6WntBSZHaVW0QZ0zSEggyxg
	 qAxJeJWjUszX3d+ZRWSe2qBeMjZ88LAfLtQfLGAEbtoELlMBb2SOkCMvZrPH5kWIUOGr9
	 /4ZAyQTP1U4KqJaQjIPq0EcUqevs3myacARN5uNfa6GcybSRJ4PhIzrYgI12vCc+TXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GgPiAKmc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF72606A31D;
	Fri, 11 Dec 2026 17:43:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GgPiAKmc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C358B1F01562;
	Fri, 11 Dec 2026 17:43:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011015;
	bh=hSEjQ56OjDgglcT4/42mztkcRvRm4WZ3Jkbo0NFF1Dc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GgPiAKmcUv+t4myhCc1riqyZVsLM0+1YD4p4A71rHsyB3QDpdlwcFrbN/6CBKpPmj
	 eMpVkgTUOdMyG+WWOWoOcq9LCCrjdNEa8io6+/Itz6hfj7K11aiA2MtiC0EaOPmTZW
	 FRKmLK5eT+cbJJzNNlRlqOfbuK+xRKIvgIeGxkQK7GQ0CG95IXd8m+ME+jxOfeTTSf
	 FtMGHZsd/1MzDFMWSeKmW6mCei3yfu/oGWtRISaYx4MroAHe9rQtOMOVt2vkSJp2jp
	 CqXPzFm1332eoZZezsXPyE8mw/GDwfMCrVQp+eUmXyN4pm5gI3jS17SzqC4/IKQMB6
	 VJhXDr/TT+nMw==
From: "Harry Yoo (Meta)" <harry@kernel.org>
To: kernel-team@meta.com,
	"Harry Yoo (Meta)" <harry@kernel.org>
Cc: Sang-Heon Jeon <ekffu200098@gmail.com>,
	stable@vger.kernel.org,
	Vlastimil Babka <vbabka@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Michal Hocko <mhocko@suse.com>,
	Danilo Krummrich <dakr@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] mm/slub: copy only the requested size in kvrealloc()
Date: Fri, 11 Dec 2026 17:43:30 +0000
Message-ID: <179701100621.2696074.15415822543743473254.b4-ty@b4>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211-krealloc-fix-v2-1-5529228a262c@kernel.org>
References: <20261211-krealloc-fix-v2-1-5529228a262c@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Fri, 11 Dec 2026 17:03:17 +0000, Harry Yoo (Meta) wrote:
> If SLAB_STORE_USER is enabled, the requested size is tracked and
> kzalloc() zeroes only the requested size.
> 
> But if kvrealloc() falls back to kvmalloc(), it copies the bytes beyond
> the requested size up to ksize(p), which might be non-zero even if
> __GFP_ZERO is set.
> 
> [...]

Applied to mm/slab.git slab/for-next, thanks!

[1/1] mm/slub: copy only the requested size in kvrealloc()
      commit: d0ec749b1e93afd94b9413f3bd171c1577fcf842

-- 
Cheers,
Harry / Hyeonggon

