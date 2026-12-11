Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983578;
	b=arfupGl59Boq3nS/vLoG3SzxlUNxCswxygrb1oDZFWaXF6R8AEKTi1Tw0zis8f9t3ThV
	 /2spxwWN9Vh30Yb6U/1ok5jXFPMAwlHfR11DlGKYvxoilOzOo3cMMx6Mlq2u4tu1COH0Y
	 sHjk0WuMqMXq1tOzdWLycn7lLkiIuTwqlVDZtB9QvKo5hPeGvcZ/X0guozGqu68HBY9Nz
	 ee9D2VtVDqAwUhNzsJ1R0YMa6kXjgFqIfzxnRTHfV1Ct86eAZMWoJNxJIEfmb4GMdKi+M
	 qOctsNCfVguZYc/82DNnsArSA4kJdasi8OSWML9B3BC+50pZ06gAZenCwE7pSaMXYEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983578;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=OlKb5FlFdKWGdnk1EYtil7s68wJwLfs4gLLUCz+TE6s=;
	b=tSr7oLOZtCQYYWyRXCNjRGDPvkBTTr+xe9EZhB0B8Dcx1IPw3WIk8JR0OXKM8bG6J9bf
	 97Cu+3jFA6TH4uDcvTq3mFZJ0Wu6gSMDpwMJAqMHNvZnsNcWuVWAjXg135mPDbV7nVJca
	 /QvK1s+Yicyuv+OcAxRNMEqXZNeAPcz6K5ie1WBvSREegaYlELt7064yYcH86ozSw+A4f
	 8SzR/Em2typCQZzVSiiG3sAJGGqPkvmmr6gUkXAdlTlTR+TgM8uFjaTlB5u/4d6keaa1G
	 aysjhvcx7ClKsLy/j77zZSswJonN5CLu1dFAENEbxDjlLFux1IsB4gz/MBUU4yzdumw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kss6vtrj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86082606A31A;
	Fri, 11 Dec 2026 10:06:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kss6vtrj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0E5C1F00A04;
	Fri, 11 Dec 2026 10:06:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796983578;
	bh=OlKb5FlFdKWGdnk1EYtil7s68wJwLfs4gLLUCz+TE6s=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=kss6vtrjbATFfz3BRoexqK1jUwg1t9jAyHas3Kk/ODvLiS7kJiPnWW4xibN/TrIgJ
	 VtBWnPtViIAwcAK/6xC+QyPs9VXnugFAQcDfo/x6+8x3h+iDAgcbLsSmbGNpZXkwHg
	 SdtBc8pEc9wAxcLxZfao4oQ+KvnhF5AgvG/sTBe6dyjW45gsZPAeiNiv0QjxqtlGNN
	 Vf7ClowhX5DOMQa3WcRLP6WgylOLh4JQZaImt5wvPo0JsdZbnXXWO3ak8JiovCM8vN
	 nkPHEb+xcobuJM1yEcggtTJ+qTFSOkcXl2AHSPdcrR4zLvgfkEIg0NRb/WWrOuSFiz
	 vQv9ihjGmIfjw==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 00BFE198003A;
	Fri, 11 Dec 2026 05:06:16 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Fri, 11 Dec 2026 05:06:16 -0500
X-ME-Sender: <xms:Fssba2oz_XBn-YZVuah7h5DVaK5EqndhvaYWGtWmZ-hn8ONECxA89g>
    <xme:Fssba_fzRsWsQtNBIjgug5RmlUcAXP6TP7dxld1OopSPbOXGXWQ-9ZQPcBDO0r6Y2
    7KuMAGiGWWGQIbOhm9WTT46TayXAOdIcQwVFvWYX_GYzGb2JVGDZ5bS>
X-ME-Proxy-Cause: dmFkZTFOXp0ox3NuTcBNPG0PzO4CVcOrQSe4BeeNQ0rjDKdtTDj/yNTwgowJF2VEpT5Vgg
    wsB4tHymTTauzqMgMdhaYHf53X+mww7AqYX6hxdlKTfZxsc/pSnBSMe/SDenjJVphNfwDL
    VvrM55zIMpLwlAr7zVL/s4AdOj+GRTJOlLU6p+ueH31yLsCRs3vu14vjbE1XFGzI/LG/yQ
    yk3YAlr3iUadW3FZeEVf/XUY0xxqJXxaad0fZVK4CMK4AdYOMjC92hMgyfWwqh3JgTkc79
    CVMQ1ch+LpGEeUc4uiomSeFlLERgWSKJS3Pl7EzUPIzdGkrmVnSAb6avR16JI74vZK51jC
    2YDWpFIW/md7d1glnVB93Gz2A6XQYjCEcUuej2CqNPMU/CisoEeDIvqBVc+yfg7ttflSFB
    cJx+abWdoCeVOZanCZHmeu1B+XWXnQ7oL97zcnvInH57eAeX3BlbAq/QcjhAxipZIqZZzz
    DzYkJoaFjvdxMAOhnle6Vg5fApdmhBuP9jEgXVk4yR7YXvbf5JA7dLdJeL51JdYgZcDADy
    o1tfkrLF41oPUXH5VDiYy2bqiUDSzo+XhHcxx+Q+2vQyaIOmtD1vRPEdCID6mvDdp7qLYM
    8dHxE6yuxmgZOdFXkgQQc6qjPhnRWqL95CiI3yPXicGOYX7jWw8Hmr0kWVBw
X-ME-Proxy: <xmx:F8sba9M0_-M0IpWR4cu-6pAqeu8SWWL_5j9tuPB59asvDdIrvLMJWQ>
    <xmx:F8sbayMUcQhaUaJFASyIMygBN6a4WnUdA8gE1dT-GRs0S5sB8JX15A>
    <xmx:F8sba-jgxAX5X37P4e-xk4Yf1bujCPwWRry9KSz9ka7VrSTbvfRkBg>
    <xmx:F8sba_ugc2skgGd1c4__ZmeTM7H_DU-k-adGLzdNIOx5lgvxAEer0A>
    <xmx:F8sba0Th9fsE0_wcJqfcka-EptWvwmbsT2o6HXzluqqQI0KYBPCHzwWC>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id DA5D5F800A0; Fri, 11 Dec 2026 05:06:14 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 11:05:54 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Guanglei Zhu" <zhugl3@xiaopeng.com>
Cc: linux-efi@vger.kernel.org, linux-kernel@vger.kernel.org,
 "Guo Zihao" <guozh23@xiaopeng.com>, "Liu Chao" <liuc63@xiaopeng.com>,
 stable@vger.kernel.org
Message-Id: <9c195e07-4aa8-43b8-a697-d651d7d7b6f5@app.fastmail.com>
In-Reply-To: <20261211090610.1807210-1-zhugl3@xiaopeng.com>
References: <20261211090610.1807210-1-zhugl3@xiaopeng.com>
Subject: Re: [PATCH] efi: memattr: compare the region sizes without adding the
 addresses
Content-Type: text/plain
Content-Transfer-Encoding: 7bit


On Fri, 11 Dec 2026, at 10:06, Guanglei Zhu wrote:
> From: Liu Chao <liuc63@xiaopeng.com>
>
> entry_is_valid() looks for the EFI memory map region that contains the
> start of the entry that is being validated, and then checks that the
> region also contains its end:
>
>     if (md_paddr > in_paddr || (in_paddr - md_paddr) >= md_size)
>             continue;
>     ...
>     if (md_paddr + md_size < in_paddr + in_size) {
>             pr_warn("Entry covers multiple EFI memory map regions\n");
>             return false;
>     }
>
> Both ends are computed by adding a size to a start address, and either
> addition wraps around at the top of the physical address space, so the
> comparison can be wrong in both directions:
>
>  - a region that ends at the top, where md_paddr + md_size becomes 0, is
>    smaller than the end of any entry that stays below the top, so an
>    entry that the region covers is rejected and the permissions of the
>    Memory Attributes Table are not applied to it;
>
>  - an entry that ends at the top, where in_paddr + in_size becomes small,
>    is compared with the end of a region that stays below the top, so an
>    entry that sticks out of its region is accepted and the permissions of
>    the table are applied to pages outside the region the entry matched.
>
> The distance between the two start addresses is known to be smaller than
> the size of the region at this point, so compare what is left of the
> region with the size of the entry instead; neither value can wrap.
>
> This changes the comparison only.  It is not claimed that firmware
> produces either layout, nor that a wrong verdict has any consequence
> beyond the permissions of the affected pages.
>

Can you give a concrete example of how this wraparound might occur?

