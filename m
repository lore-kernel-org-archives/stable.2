Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413799;
	b=eCJN/dglaJLN7Sy64ew85NRDJlxkPFWUqI043PmUo3K2PNMgwMVYHjaCX9/Wf66GeTk/
	 6S7SBHa7c+feArYsjbQUIeEu9V65GQ984B2zkeQX9ELKga7syZWcSyyvAdN/J8kCBi9zh
	 33j+n31/jlTnxFjWQTHxbYYZeYcDpyqeWYqP8EWOiDhHzoLN20ghfukmfHBRSOBfqs0eq
	 v9ZRN0pV+0zqICmrEbmSuQUOu02Fjn3p1pXsBB0ux9/6J6oxzcOwjXOy3VrOhVoRoGs57
	 wLrZPSgIbHPvJ0smv3ZFpO2vXP7ywFtszZxvi0sZJ5Ffm1klhb0rkvK7IsZhWxxPu8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413799;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QFkdA9u6+RSeAhBE18AWE0I9uNv1ZHDQqULm6ytwsCU=;
	b=iyRoMpYeicOqM3e0y2FbT+nEsN6L7mNE1LdrzDfkoAvde9C8lJA97q4G788tE4IFpBUR
	 tJT1aTjKOX9fdzDi7dQ93kGqYu3s2QRKevR3k2h+ni87p+EY2odvx+S1Vrwr2f2QnNA4a
	 ClmPNzyOJmGZNCftoh/h0CknHiFwHQbh7HRUdOtZuJdcnSOW4SvzclSVqsoWxLGTnsvcR
	 ruHgEibIfsQT+Cba10zQv8yGC5r8RWkax2NLuGjzMS/D5Taq/cg703G3xRW6uzRwW3Gxz
	 ovEIBYl6PE1MrVQwc2g6QCRjviDULAHdC4eBE6Hnn++T8c4lsdCrl4Usx38jidatEfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KgG3gpUH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 146E4606A322;
	Fri,  4 Dec 2026 19:49:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KgG3gpUH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7436E1F00A06;
	Fri,  4 Dec 2026 19:49:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413798;
	bh=QFkdA9u6+RSeAhBE18AWE0I9uNv1ZHDQqULm6ytwsCU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KgG3gpUH3cmeUSdQTkJjBLpgxCyWAaJc66pn3hgNYzVBIqw6bIOt3j0K5wBrNQHoQ
	 kgtKyVgit8/JDZCgVt3VFOjZEKsqvhQjJKcj+aDzf08n6tfExi7t4AgJEAirUtEUzj
	 EW5WTtixb6ghND1xfiXLAlkMiKilHkrSRX8DLsi41MldJRiij2FlA/892hP/BfAKjX
	 rYANHOdhz92WWvIfHK8uldFOpBZeN6TMRwISO0aQhBiJBQtTx63KkB6pyHmEndhVzN
	 9EUOFzUE0s7/efgZZmZU9buGVvArj3x/Doja3Fbb+U8Z4GClfsbNGrEAvtO9H64ndL
	 7Shi+jO700V6w==
From: Sasha Levin <sashal@kernel.org>
To: Muchun Song <muchun.song@linux.dev>
Cc: Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	regressions@lists.linux.dev,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Kiryl Shutsemau <kas@kernel.org>,
	Muchun Song <songmuchun@bytedance.com>,
	Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org,
	Jason Baron <jbaron@akamai.com>
Subject: Re: [REGRESSION] 6.18.y: HugeTLB vmemmap restore leaves stale struct pages since v6.18.51
Date: Fri,  4 Dec 2026 14:49:41 -0500
Message-ID: <2026-12-04-1-daily-reply-0001@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <9F38E45B-A549-43CE-9A17-092603573F87@linux.dev>
References: <9F38E45B-A549-43CE-9A17-092603573F87@linux.dev>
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

> Therefore, we do not need c0b495b91a47 or its fix, c7bde43f6daf ("mm/hugetlb_vmemmap:
> fix incorrect vmemmap restore in rollback"). Commit b1b7c045e808 does not need any
> additional adaptation after the reverts. Thus, all we need to do is revert the
> latter two commits.

Queued the reverts for 6.18 and 6.12, thanks.

-- 
Thanks,
Sasha
