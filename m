Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759838;
	b=HgkKpo+bmkyWKAuy+jHXvXTlNX/Frad58s/W6fetWCHaAQMevkH1zKXvwB3zx8fNaJKz
	 l33SoM10vdgu1aInBGmCDUfiAi/iLbeJ+xmhrGQSzHqZZrRTDEASJ+ILLA+GHivkpJCYc
	 KW/qWd6O0x/hpM2IreWV5MERrWjMK3pxwe8DC8KKZgu/ZLNlyIMyl13Z3fTo1WCaqGioW
	 UrNAxp17BLjrj+8KKJOWoIGdDRPjhin1AZOs17Zl/cXwkW9TvPWLjPEMkBtzNCAUXnDFa
	 UzAIrGUpka6hr2GRJkmWjUE0mHlWen2wjrzLozhpQ9+23kz8lG6eX9H1DxVF/RuD5jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759838;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1OQ2sKq5GfYFTyiDaxF6IP+kFqSR5Futwov0L5qWbQs=;
	b=zCFJSazZXSiKBtltj3iz8h/DSsjWc8k3QAf7vZE3GEGr+lJxAYOuZqMBgl7w/MUMTUPq
	 kctSCbo+SIPna9PaorZFBsWB2a6wpz0mHu5H6HGqsNzEroFG0M9tGTiyzdYbQ2swUGuNT
	 PD2NvtjT/w48ED7khDpKOBWB4Fn1BV3K8k90ylCgukk0VlxuXum/I4ZKnF3745htz/n30
	 tGZ57gUPUZ77+cTaFF5Z2eDMVdhLJlAYIvVmasbfiBP1PKIzMnuUnRgQJw11qFqj5aVZ+
	 6ncvEt/SAJe+bR3eyHbaLjVC2jSrA8N/zM9ETisRPdyj21j91Owc0L+9ZoSEQbSilyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q11+V4p9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D449606A31D;
	Tue,  8 Dec 2026 19:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q11+V4p9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 733FB1F0092B;
	Tue,  8 Dec 2026 19:57:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796759837;
	bh=1OQ2sKq5GfYFTyiDaxF6IP+kFqSR5Futwov0L5qWbQs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Q11+V4p9GZpEiwb1JZwn2P1JZSbdeAgIQel9GXbuUg6T4frLA7/M2uKVZ8IQ8DlYc
	 PiWP2metx71WxTcSJBoC2L60Q0QrV0XGgJAMPvym5OOVrBMQFQwW4BI2bXBKXCXxiv
	 EtOV4O9H2Ruhg2HUsj0yJHJO/HBx33CTMlNGyDkD1ZlVJV646XuI/j+PZ9TjYGYYTe
	 pknOlVDuNlx/DneJXZOlNUXg5H3aft57HPWHFzHVIOVYvkx2ABDKW0AuH4MHJLKzhD
	 9LkH6uI6c2FEvvLhUGhso+f8qvqvtP5StUhyEW3jeCKaEwjU63LZvVtb0B1Iq8eCeF
	 ee66f17+5KGEA==
Date: Tue, 08 Dec 2026 09:57:16 -1000
Message-ID: <dabdebb6f3b88a0665ddbdfceaa49f2f@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Pengfei Zhang <zhangfeionline@gmail.com>
Cc: Lai Jiangshan <jiangshanlai@gmail.com>, linux-kernel@vger.kernel.org, zhangpengfei16@xiaomi.com, stable@vger.kernel.org
Subject: Re: [PATCH] workqueue: Fix stall on pending pwq with no inactive work items
In-Reply-To: <20261208101959.2437317-1-zhangfeionline@gmail.com>
References: <20261208101959.2437317-1-zhangfeionline@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

Applied to wq/for-7.4-fixes.

Thanks.

--
tejun
