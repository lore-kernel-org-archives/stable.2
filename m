Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278961;
	b=jq2ed6juXdIkQnWX3AIlUj6TZI3l+8Eq8lsU8MFCWqYlj7369hHvpr1uwva4Wm4XGU9X
	 oTtOZX1ArSeSaBPukZOeZ3i5C3SuH9EY1qSnFSOFVu2YEM+w7/g8gaCQfl9OMws5v28C7
	 4BlHAF+brSG3u+63uzpbwRrzmv5fix+4o+btxmZ1vNDOKqrfdQzXjcE5fDyIDUiwxKCA/
	 GMPpGll0fOH4M+OR8dexNjVuB0m+LGrR/6Lb0OQ0c6W9QENSpZmduvCF3M99n3DUL/FGQ
	 eYQdYCOzeuPfRaS8YlXakdre83EEbF7Gqv8sUi/NFE9QsnmtOLGCiWeTqYsr+gQPmlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278961;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fhgAf64eY+AM6KUOzlTTYPybEbCdC1AHlMmMqIRFu0M=;
	b=qGgt73GlPmMxSGdVCG6+cFG/0p4lGT/K3CiiON+SirCmwfsxqJIR0wfgmbGVHrP1h6aw
	 VaoUtdEsHOvl2Kj0GIiyhkPnk5jQrijOO250UYtOmf+I1uUymaFl2Lm+4TgE1CmrlCbRu
	 c9x7FpQVP/6YTHZSaPZ0ytyhmyQok7X8xI/DBWbwHIW3NYXh8PX7WNCmA1zBJFQ7axmS5
	 0l0aa6KCcTLsx7e1Jl0gAZRgbcT79NUDFzrjaqQxp3kisuHp1uo2/sck1kWjdl1QEUnkf
	 hoiu/xJZEzn3BFGoCHxpCAJYEnISDfFrS7YCZTgFzLplgWRTjRtwdpVC3hbQ9WtAv+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XSfhhM6f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 856AA606A32E
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 20:09:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XSfhhM6f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A0641F00936;
	Mon, 14 Dec 2026 20:09:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278961;
	bh=fhgAf64eY+AM6KUOzlTTYPybEbCdC1AHlMmMqIRFu0M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XSfhhM6fvNj/zRnhSkkgpkz/lNZXWNlqigVtXprk2STcvVec8o4PKH3cnv8Fbmwmm
	 oh9RbQScd6A6zN7bW6k7Dx9bS756PZApfJYrNyyneHvM2sRTNs4Pz8bOo9NqjcHzIe
	 dVq546pC/2L5opgx0GDiIHXyc7WYFQ0UUnv4cNlvIMdHY2/ni0rnZrRxA0Yr6VFH/2
	 FaWMlAYyX+6HHopIAeVh6+6kN9Hvvop0icLwkmk2zKop6PDFFnr2m2xIeWvH+v5Fbu
	 gs/zByPk/2DFsfcgIIKXRckmKEFCVL7I0qIPnWMCvCp2+rwHfzuL+jcOtSAFi466Qg
	 zN2ZEAHJEDEkA==
From: Sasha Levin <sashal@kernel.org>
To: thamrinjonathan@gmail.com
Cc: Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Pedro Falcato <pfalcato@suse.de>,
	Jann Horn <jannh@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-mm@kvack.org,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: Re: [PATCH 6.12.y] mm/mmap: fix VMA iterator range after a failed retry merge in __mmap_region()
Date: Mon, 14 Dec 2026 15:09:03 -0500
Message-ID: <2026-12-14-1-daily-reply-0002@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ax_ABGlLnMbfTdoq@gremlin>
References: <ax_ABGlLnMbfTdoq@gremlin>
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

> Ahh damn yeah, it's the merge retry we got rid of in mainline.
>
> LGTM so:
>
> Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Thanks Lorenzo. Queued for 6.12 with your tag.

-- 
Thanks,
Sasha
