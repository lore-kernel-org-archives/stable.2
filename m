Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797722465;
	b=DEy+/qRNChsdyu2TRzunOtVI90Sm+/sVze//Wa/aMKAaJi9j0QB7OLz+3pc/GOmkyy8q
	 UgsX01PXwFSdc/mMZCKbSqSokchmDjwHlj4NfOHXWOLPJfyeQ4VT1x29wllPYrrulwDc/
	 EBaUq8lp0VHjK4LGevUubaEnd1ONwd06wIY38KMora3ZoL2pr1ls0mnKfQxBUgLjer5C/
	 BlAZ83buPlz4tBwMzkddrXdMIm/BmVinw69JmblnKtp0um6bk2lt6/c15jZ5+FpQognY3
	 pC7Wlu4z1EJrp9CqrizPyaPJPnk9rnur5s8+Eyzd7jTMs8MQgugSLBOT2JbDP8y5rOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797722465;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lfHHjEAJ+w3TrERBDVWiKMeX+MCc4D3thZcKTlnjFjA=;
	b=R+iH98MEQG1WflIyfQ1RPHw4LakI28YRFcrYHaD0a4ibYBmvh2X0vqr9ITeYTS6EejGn
	 4QnCRrsX9yvRJexAdPNjrYDiMbMDH2tHzpNsod2pAd0S5MEAI9H2rKsiobl5fAThza0dg
	 Z+7XCYWtbm5hADWuZ1RJmFowU/x0i6bTFGFtaKtbvMzyx2wOFCojK0ucdfklultbl0rIc
	 rcJFuV9qLg74ofvDVyk6nExdMu3ZUJX8AlAcAtqp5m0iNxAtyyntiU1K8HE6fopKNFJJP
	 w5iOnysRdO9vI0O2Xa4tqepmcJI/MbXbX+eeJGq+Yvow3wp5FusK3R9N4+bkqMau+Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DnjPaGS9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1FDE606A686;
	Sat, 19 Dec 2026 23:21:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DnjPaGS9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6BF21F000D9;
	Sat, 19 Dec 2026 23:21:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797722465;
	bh=lfHHjEAJ+w3TrERBDVWiKMeX+MCc4D3thZcKTlnjFjA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=DnjPaGS9Wli06dV0kA0NLxD6TpP/cTt47redaPnidakmpuHbaBfocMvbbGeWH2Lar
	 KSd1jd7m2JeVu/aDVTw97ce//GC0QjIVawqbDRCBlhPaE2S3gcPW1QrF8Kfds7CR0Z
	 5Qc581KoV6V+Z+NyFCbwq762/dSYldWuGwQXImgJC1/KmxSk8iEfh5akS2lnz9JQGr
	 tFMDRLG3MXYdsmXaXfqqUfjqLPn8fCaTTgg7VYVRhphEU0otbNPkfP/upJUU9z0ERp
	 tofBgWH8kaRP8MDEW45W9gMLinULvHQKbln/u5qANqXtVgZxXd0Hk21VonZisXOgUq
	 a8t/HaxsWklAA==
Date: Sat, 19 Dec 2026 15:21:04 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Shuo Qin <23159100078@stu.xidian.edu.cn>
Cc: Elad Nachman <eladv6@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org, Bin Yu <byu@xidian.edu.cn>, XinCheng Wang
 <26031212453@stu.xidian.edu.cn>
Subject: Re: [PATCH] net: marvell: prestera: Destroy the software FIB cache
 only once
Message-ID: <20261219152104.655de51a@kernel.org>
In-Reply-To: <20261216062550.2959-1-23159100078@stu.xidian.edu.cn>
References: <20261216062550.2959-1-23159100078@stu.xidian.edu.cn>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 16 Dec 2026 14:25:49 +0800 Shuo Qin wrote:
> KASAN reported a use-after-free in prestera_router_fini() during
> QEMU fuzzing. The free trace points to prestera_k_arb_abort(), which
> already frees the entries and destroys kern_fib_cache_ht.

sashiko says this is not a complete fix so
pw-bot: cr
