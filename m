Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749297;
	b=2fRhVRXDHEvdhoHVjuNO0xIWib1aOcAbNcHV2LATlC83I4V+7MRHOZISILipWBY8Io4Y
	 Ztfi9z/OuOBHJTtq6IUDKT7cDdNwsD1yWERdOM8/fdhMWSOIxbaQEneS6GMDRx4VPzpL7
	 eIeAMwebwy948ORGAjPUi5m7TXFyuWSNBlX1UgUYd6zDk9wumQF4cWWPYHLxImTTRXQdK
	 lz4NyC/phTjlA7AAMHUIS5zAB4SKawEB6TongJubJQmScGWBWJvj32n6/vGZS62dmCQUt
	 hKJXkKNJ5+CHL8WLn6rhcKubC83NQ6eR8RvxXMmONsUThr8/9mJk7enPFBdLbbHwpXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749297;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CXG6mJ3r8z2RCaZw6drN6LczJGc9iJOzGKhoax87fA8=;
	b=YIiK6F/B/rjljq402rWysfxl6PXFgxVtr44xhgBuTnldyBauYFx1yB5GuuZJJa3hL6Q0
	 w/jFc0nrLi0gykFiTyML3pBBJGihZJPOGJQk/Ni8aJMhavxeD9RNP6ELtuL9XVI/FqoiU
	 DqsVWWsTV9+UP9pRAV4nF1oN/Hiq4/f/vplhb1HzH2KPFJqA+pGdtzyw3zVZqPNA5cGUS
	 P9UHfZgseCcFwmyvODBtd9NlAwImKnLpLt4uxuDL3Y0NNRlH9WhoUm2dIfDbNW2v5wHOS
	 C2ZOS8RMry/cm4arhCNosyw4DbEhF5uNROelaMTaK6Oa29yLXWDDedRXuLqS3Xb9j1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ezau8qha;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3F8B606A339;
	Tue,  8 Dec 2026 17:01:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ezau8qha
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 647F81F00A13;
	Tue,  8 Dec 2026 17:01:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749297;
	bh=CXG6mJ3r8z2RCaZw6drN6LczJGc9iJOzGKhoax87fA8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ezau8qhaqxxQHDvs9z420LJReiWg3SsWYONst2I0O16KjhjeDzG6la9nbd3Bq6JyG
	 oI2QzRP+yoqlK8V0COPL6oQPSQQJ9y4/8vs/q4HhT56aEd828Eh9EP13Kho6pESHMw
	 19/L0Wse9B3sziENMU7RC+NMWi4M9+DrojHgvK70meZVVUBRSIydfac9PFMRRv0MDP
	 bJE0TE5xMDASd9dJgc9CS2uD3isZaX2AuUyEemF3Z6p5qos0DC3lq/v67hW4of1dvh
	 cPndGcbkKtwoe616y7cMw5hXzILT75T5bDk+Z/RQdI70hV76wtOc8SxUIr4OezOUJr
	 txy4XmZ36jI3g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin@kylinos.cn,
	ntfs@lists.linux.dev,
	Yue Yang <xkeyc@qq.com>
Subject: Re: [PATCH 7.3.y] ntfs: don't let a fatal signal interrupt metadata reads
Date: Tue,  8 Dec 2026 12:01:09 -0500
Message-ID: <2026-12-08-1-daily-reply-0006@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <tencent_0065434C62D14462BAC9C03174415B09810A@qq.com>
References: <tencent_0065434C62D14462BAC9C03174415B09810A@qq.com>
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

> [ Yue Yang: 7.3.y has neither named streams nor ntfs_bitmap_check_used().
>   Drop the ntfs_bitmap_check_used() hunk, and call
>   ntfs_read_metadata_folio() unconditionally in ntfs_inode_attr_pread()
>   and __ntfs_inode_non_resident_attr_pwrite(), whose 7.3.y callers only
>   read metadata. ]

The 7.3 queue has ntfs_bitmap_check_used() now: 8506a8031ebf ("ntfs: validate
and reserve bad clusters at mount") was queued for 7.3 today, before this patch
was sent. Without the bitmap.c hunk, ntfs_bitmap_check_used() still reads
$Bitmap with the interruptible read_mapping_folio(), so killing a mount can
still fail with the bogus $BadClus error the commit message says is fixed.

Could you send a v2 against the current 7.3 queue that keeps upstream's
bitmap.c hunk and updates the backport note? The rest of the patch is fine.

-- 
Thanks,
Sasha
