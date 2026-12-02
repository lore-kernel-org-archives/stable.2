Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229255;
	b=XvAgV9e4MPv3BTma+I2qFRLcIdRHN3EmGdotctlxcs9F0RHbcMpO3mQm1yNa2fOLo/8u
	 00n0AT4nEUu/aVwmGX2bwER4TvCK1Hi/UY6Ulg1HpTKQ4Ci+BrcnuMGreHjyxaFlzZzrb
	 aH4liI/IJdw/cn9fVoLz8g7FUHcMPLg3AQeu3OHBJB4dA0JSePGHPRF8XHU8FiVp9CrHl
	 PbQeHL7ahU4bJx7UN+60zCddhdq20VZxcZm2kMRtFBpvrHT7NDefYYRePP5n44J3zVMrF
	 rCJt5NWdJJ/rG1GqWqACb2tWGWlrGzXuoPuQV4TkuFsOIvCN6kqr7N6Wf2Y13uF8Zow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229255;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sDZ+qeVwhSDf2zfMIXGPKor00aqWOd0FaNfGLyQ7JNg=;
	b=YPfx3HMINY59X/mIkxGomaVCSSTB48ygbvwVyWCnTno8VdKXAkpCErgyIGwY0V/f3ej0
	 a0JQZcocul/0BacOO4sV7/vfCGwd/sxaBo/CNWMvQsqXKUC/GNFD6FADouEc7wfvKXCVJ
	 DuHm2EXk/53+26cfi6Dmtr4ZQmDtmskG77K+FlnTNO2tq8x1rGBm+Ukzf3R4PWfNv4VHC
	 iOtNU0JfNriiG4XHCxyZIk/WDAWtkYAeXFrZ1tRI7HpJ4X9QWGDqIuNiFbmlxbYQVJYKM
	 3ILHEYyZ5Uee5rq2cbwHHDahTj2GTGaudd6DlN8G3SjmqGQVlCQDjU1I03hEW57pmRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRXarSXi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92FB5606A31A;
	Wed,  2 Dec 2026 16:34:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRXarSXi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D76B1F00893;
	Wed,  2 Dec 2026 16:34:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796229255;
	bh=sDZ+qeVwhSDf2zfMIXGPKor00aqWOd0FaNfGLyQ7JNg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PRXarSXirfERhmHBoqLRKJ96WqMxcsYzfceUGbIviMMVnRoF6AIZBiBkZhq7o0qMn
	 GkGnVXE3W5foVnllXoTJCBjWbUHuPnHpHnqvcUlhwdKwHLsppY0KBZQdPjG5/fGaC2
	 7LlrMQomL6pQ5q0L8OrlILuZb2ygCdjffLnkwmujOlnbroM35alethxwq6UruIl1oS
	 sTsvssvAh2q9i3KJLra6enz4XInpfFcuMKsqpCWcSJ4WPpiXXNc2UIvPtT+j3IWCCb
	 Jhlz4xSMYdT3Dxik3G2z8aW15Ortv7B1i3CrTxyK73DuI+Pi3U67XuOlFZG/BOKgxc
	 GABvNxM5O3IIw==
From: "Harry Yoo (Meta)" <harry@kernel.org>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: kernel-team@meta.com,
	Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Chris Mason <mason@kernel.org>,
	stable@vger.kernel.org,
	stable@vger.kernel.orG
Subject: Re: [PATCH v2 0/4] slab AI fixes
Date: Wed,  2 Dec 2026 16:34:09 +0000
Message-ID: <179622917029.4001125.17453149993917883374.b4-ty@b4>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201-slab-ai-fixes-v2-0-7419dfbd3bac@kernel.org>
References: <20261201-slab-ai-fixes-v2-0-7419dfbd3bac@kernel.org>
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

On Tue, 01 Dec 2026 19:16:01 +0100, Vlastimil Babka (SUSE) wrote:
> A bunch of fixes that are marked for stable but not really urgent, based
> on patches from Chris Mason, dispatched to slab maintainers by David.
> 
> This batch is based on (and intended for) slab/for-7.5/misc
> 
> Two fixes for sheaf refill with __GFP_NOFAIL allocations and sheaf
> preallocation. Those I've rewritten completely compared to the original
> proposals. May improve slab behavior a bit under low memory conditions.
> 
> [...]

Applied to mm/slab.git slab/for-next, thanks!

[1/4] mm/slab: drop __GFP_NOFAIL when refilling sheaves
      commit: 7226265425e7662dfdfc6b452fd939a1b7ea037a
[2/4] mm/slab: handle __GFP_NOFAIL better with prefilled sheaves
      commit: 73eccf8075ca5391a596d5aa44de9cf80fe83644
[3/4] mm/slab: keep caches that drop debug flags unmergeable
      commit: 44afe4bbf49e7634319db6eccdd36245bcddb32b
[4/4] mm/slab: clear stale layout values in calculate_sizes()
      commit: 4e0c97438c4379ce2bef5388ee600dc3f88e4e9d

In patch 2 I fixed two typos

Cc: stable@vger.kernel.orG -> Cc: stable@vger.kernel.org

and

__GFP_NOMEMALOC -> __GFP_NOMEMALLOC

-- 
Cheers,
Harry / Hyeonggon

