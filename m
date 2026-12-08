Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749303;
	b=HctocFadwX2CLC9jGXLdf2uKrnvKe4Z7yfUBH8dH8PcgN5ddKYk/SJ0wBbgKAXo+9896
	 Zskg1QK1tC4K8O0EZj38rGa9aI3XwT068D3VAQelmpY+BXSV3eVudkm7JJzK+va3J2HL7
	 hbzD91z0FEE5+xba4sLyMIKWdJ6+2U6xFe11Cjbro5mch85mJYor1aUOJLvfC752SWrVP
	 MSOE1dmIv1wOEdz93yxrsfKbpufKGGPAvizaHji12h4+V0bBYiiY9hzRE5wT+k/AejmRV
	 OCwSlTppjrZGFldLAASqHJm1HZZ88JSUmXWYcgLUN1qfGgN3L9KGwy0e4SLy1kYeDTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749303;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OnV8fWQhYAOq5Vq6LwMf1ohX+GUPXq0idpAiOLx+Pp0=;
	b=sVJ7dMD+pSNWxsoY8U9cYChrVHa9Q/w9NOeNTnxCvg69qcKNjS0wxnGNBzIA1WLM7xAJ
	 LUeLQRLw47pF0Mkb6rcVN1o5PIgggzxL6RagI2ivITd3GQv/2UMCEB2eUetj750DxjOyz
	 bDMlizmrDQyvjqV8RmQiuKENPdJkxneHpBSwe4FfNJB49OdcOYI1zoO2or8Fnh2/s6b2p
	 ZO9pbMl8JdqG0O39HeL8T26w1kR/Of+J0GW16q4zpVh0wb6+/G1mSj3RsHc423h+RD1MJ
	 soeN3AHjDsoAY5yR+ivZ7/xbYb0o8jMPKENDjUOpuZ6TsEgPRDvwgaEn4sjGms6JgVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cA7x1h7K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6F18606A33C;
	Tue,  8 Dec 2026 17:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cA7x1h7K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A731F1F00A10;
	Tue,  8 Dec 2026 17:01:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749303;
	bh=OnV8fWQhYAOq5Vq6LwMf1ohX+GUPXq0idpAiOLx+Pp0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cA7x1h7KrT9q2sJShIkU9COkS3fjYZQTdRlZV2bXdiTXp8HiRSVnJkYNy/nFq6k3/
	 7YJnFhe8c6+RJg76oMa2/NyGao06UTdlCPM48EA0Vq/fHeRz2Hv1zz4UIpcL/XZXxK
	 bELDOEfRGYEfwaJVcR09o2o5BVzCO2M3HlAX45VOI8+0xy7K1yrPKeA5xnnT28OOyv
	 ivMp6rOXCQ33p3fqzk2Te4NF5ii4ae3P0LKBwmlGvwoLfGZbc5B7Ds/qgkm33IYCmr
	 upttTvjIdEdgsVQMy6XwOJUp141sUbo7whQwQC/WGvwy+oSs4XoMX5myRLNb6BO0va
	 /VeFIKG52ddGw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Greg KH <gregkh@linuxfoundation.org>,
	Johannes Berg <johannes@sipsolutions.net>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhao Li <enderaoelyther@gmail.com>
Subject: Re: [PATCH 6.1.y v2] wifi: mac80211: fix use-after-free when MLO link setup is rolled back
Date: Tue,  8 Dec 2026 12:01:14 -0500
Message-ID: <2026-12-08-1-daily-reply-0011@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207143544.51890-1-enderaoelyther@gmail.com>
References: <20261207143544.51890-1-enderaoelyther@gmail.com>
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

> commit a155ef2ef79531c139244289c5b8f15c05d16a0e upstream.

Queued for 6.1, thanks.

-- 
Thanks,
Sasha
