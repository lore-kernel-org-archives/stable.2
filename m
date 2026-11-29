Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978824;
	b=UPtglOvrY1b8rMsxm7fQrfp8vOd52EA20xDBHzSLgDUyJbn4MNVlKEUgcepaUL3w5Qt1
	 2LCCOaP6NlVkbzMgbdTspUjttjxdd2AlAFwpkYinSdKWr9+leeNbCuverMA3Okl7oXWWF
	 nXyPn3zrOXzu23ApZAR1u38ljFoMsepmDX8fzq6wIa8jItzeE40zT+RbzzltJleN3MU8V
	 t3zad51JRiywFuxktBhawe9IzeNyo5Bqr1AKyWOOaRIQmk2tyUxYa9Ii5XuDHuV2mi7h3
	 0yGh3m05sYvT0YcEMG5gISX6Eo5VNFCjn4Q3zlRseDFJkH+qlkBN7MJlvaVZ7wdeLbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978824;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qTxSF9imNP1TEXcQ09pPLpfCv6YorGEmjPLWNej+9zM=;
	b=Dpt2P6MJ/rv26x/lFn9ZLh9jSC7WjCg/FE8qqHfVcsUjjJZE4riNQjn/8ZGZaIz5Sy4J
	 /LRYtSyaIbEzeST/txDfqW/7vnflbn0kTxjX4UkhkJnWfB8mvSapjUcbgfpDxynNkzw1y
	 Z0+KHAbHL3pEUJlotBS2jsOXIegmyEsO+xAya8v0ugz0PNB/I9viEEyxHuga3wT3oZrA6
	 w/v3PoAKW8snFQwdTeUfsK9OjpU5lZpRw5d/5JrzJhYTeqytYdTXq3RlDuREMyCEi09gv
	 azQYi7QTST7Gumd5bXB+oPINx3aPGP0Mp+rSUoQofmJ/mVeK1n1H8rZ0p5ib+DOv+ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R832IGjN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C01F8606A32C
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 19:00:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R832IGjN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C82F71F0089F;
	Sun, 29 Nov 2026 19:00:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978824;
	bh=qTxSF9imNP1TEXcQ09pPLpfCv6YorGEmjPLWNej+9zM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R832IGjN5H6bhdg9ayn1rb4RChuG9dmEmj/C9QMdpCkzkBSJcaIowsJZVJRa0pr7w
	 BUp2tqmEtPxZmsIcliD98VGE/m4cn0PfarBIlkXh+GqCefSFFaCqSS8m1tcN+KQM83
	 YpWQq7ZqKQHVaT5G7dVPZ/ShnqR8paE/k0KCYow2UB1K/p6eYUtpF3XhWDBBRCLxNR
	 1gcBEv4lORJr//VFvWOJxvQm4hj3Qm0e63n/AK2blhsU5DTEg3e0ODK60EdqnD3pb6
	 EzG0LhEr62kyO1tzwwSSUDU0bIxFJPy52IsByNz5GcJjR5/BQCrIAOOLUT4ePBbXf/
	 y+SSYgfZrhcWg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Dust Li <dust.li@linux.alibaba.com>
Subject: Re: [linux-6.6.y] please pick "31d90deb653a SUNRPC: Don't retry using the same source port if connection failed"
Date: Sun, 29 Nov 2026 13:59:43 -0500
Message-ID: <2026-11-28-1-daily-reply-0016@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <awlW6x7u9T8bfG0i@linux.alibaba.com>
References: <awlW6x7u9T8bfG0i@linux.alibaba.com>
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

> Can you please pick the following upstream patch to linux-6.6 ?
>
> 31d90deb653a5c34d8d648b8a1b459b929be1a73,
> SUNRPC: Don't retry using the same source port if connection failed

Queued for 6.6, thanks.

-- 
Thanks,
Sasha
