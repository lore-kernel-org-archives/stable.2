Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798131770;
	b=1zmz8Xy4XaVMhvU8kGD3H3UH/S5w0Cs+zSay7SDVhAmFVpCo9ox7tP22rMhFTx1+tFDx
	 o46gqBGzHbdbxx/znqqKi6j67bZ7zb0lIM2yEPyKhxX/7hzo2n7dfHH2T6hSUNIJwHtb7
	 PPjxwv2B0+4VqMF4pvRf9AMZFB7Z+nu8iAKFipbT4QIW3dLvT4Pot0ZNlO3Q/QAU3vJpr
	 Yh20urArOyG1Qz0ilEojop2g7MH0Uy/bFrV/nDrHlhiE33oS0Ix2LIqgUmmz/oumbENJr
	 QLRyf28anfack2mkWZTNMVMnlxdrf7M+B9Y3weO38CuNlb1ETf1cO5kBB2B8wh5UPMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798131770;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=b4CNQoMstk2E4Whlumgo08goJbT0yMUDP8Vr++f0nLQ=;
	b=VyyDeQTF4XZxbMlFQSkAZWMrgBRRQ4tQBRuahtDjask+40/MebkMqaBhOPGGMlt1Lnz2
	 rAWktbvakU22ONBq05scaIKX/Kd1ljR36/gZMhtnyKBqaP6Xd4HE6Xmg5LShALbryzhJF
	 cDwCyt4yLMPIjkByjOyebSLh7b4NL4xbVnteVbJ6uH4UCRcTX/G2QeVg2D0EsS29dBfN8
	 BZ3lu4Q6nFyQC2aoGgPV0UsrIx7Snf+thl2dIAM7BcBcWip/9xsCDSKfbBadcsIH4wCAm
	 n8+Vw+/2RGcNTAdl7tRrSYZyx/22XS9LGIk1YT5cFZQ/EmSB45QzwHCDmIeroof9KLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CTRrpFsU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA58606A31A;
	Thu, 24 Dec 2026 17:02:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CTRrpFsU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCF5E1F000DA;
	Thu, 24 Dec 2026 17:02:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798131769;
	bh=b4CNQoMstk2E4Whlumgo08goJbT0yMUDP8Vr++f0nLQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=CTRrpFsU0qWCGdor63NkRL40XNj448Pz6Zg+2msgpBfz/zNConV1TtKBAK34bcheX
	 RCBw1PoOJmYDBHBjBC3sGw1ZRuhUJhlu5dW31j1q+jhxJ8TWpOYGEM/m4ZP/uDUYbm
	 vT/kWMKbXKlBt4/Lkfsa5qc5JTEeYVHHDuQa2/Lk3doioV+LwoGo6XkdERJdrZNHXZ
	 UEUCtFmruRXj4x2skFdRGpVPO26QAdJkLzRrNCaha5V6LJ/iHWJ+xA0G4ri0v3xESV
	 VPGtzue7Kg41Gp5Rsorpl71sI9ERcD/eI2nJSFlfsQVdgu1mLg144Z1WEAxDHgurvF
	 38oxwEzlGnxKg==
From: Lorenzo Stoakes <ljs@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Hugh Dickins <hughd@google.com>, 
 =?utf-8?q?J=C3=A9r=C3=B4me_Glisse?= <jglisse@redhat.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@bacik.io>, 
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261216-some-more-ai-fixes-v2-0-547e9a8dd805@kernel.org>
References: <20261216-some-more-ai-fixes-v2-0-547e9a8dd805@kernel.org>
Subject: Re: [PATCH v2 0/4] mm: yet further AI fixes
Message-Id: <179813176358.757838.16146312744633934583.b4-ty@kernel.org>
Date: Thu, 24 Dec 2026 17:02:43 +0000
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3

On Wed, 16 Dec 2026 17:52:02 +0000, Lorenzo Stoakes (ARM) wrote:
> The usual deal - some more fixes found by our algorithmic overlords,
> filtered and beat into shape for your viewing pleasure.
> 
> I filtered 11 patches down to 4 (!), and we're left with:
> 
> * mlock (~medium priority) - per-CPU mlock batching could race in such
>   a way that folios are left mlock()'d even after being munlock()'d.
> 
> [...]

Applied to mm/vma.git (for-next-fixes), thanks!

[1/4] mm/mlock: cap mlock_count at 1 for batched mlocks
      https://git.kernel.org/mm/vma/c/805e6804ba46
[2/4] mm/mlock: don't mlock ZONE_DEVICE folios
      https://git.kernel.org/mm/vma/c/19c8ccfeb3c6
[3/4] mm/madvise: don't hold zapped pages over a uffd wait
      https://git.kernel.org/mm/vma/c/520fb6978753
[4/4] mm/madvise: stop MADV_GUARD_INSTALL on a fatal signal
      https://git.kernel.org/mm/vma/c/daee94ec8ad5

Cheers,
--
Lorenzo Stoakes (ARM) <ljs@kernel.org>

