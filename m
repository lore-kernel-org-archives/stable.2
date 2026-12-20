Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797733142;
	b=WeAjKPcrZhXgKhkdj2h9flLqAGYUdPtuE9PEkF+X22G+XTBBm0yRUae4eM8A2wx3GVyP
	 A9Ng0h/E5C7rndU0fjhfARo4O6o72a4wf4fU6WXlzgnfgurEEaBK7s5nTzjYL4dPsQJVL
	 l/+PyknDkms5Qz0aJwF1WwjnJV3ELaDELi5W3BaUEXf/aNlt0S1O69xFAHJoQSzteuBQ3
	 uKioiOANozQLUjuKAqos7Ub3U05CCT1AZWaFpE/gj1DBPK6iCurLpmMLul8sYHUEeMcRe
	 vZ4o6JAlGRlVys8AUIyinCMpCr8g5mr7aWjnsvuwywpoUV9BWBcLvdH5KtdRVBy6TVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797733142;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=scY0e4BkYxFkDmaZtyzzv+smNC3uWZjrLJpwVzDUWjo=;
	b=vOQj9ZvfKjGzSPHPO+nDGCGrYnTQLWmbnXrWR0hT39vsAsJp0UmSi8/2yfmkpJPnkLji
	 9UWjha2z/CSALjkTp9IeoToeTojJh64GMSiVGUipEcR21azLys80FFN79NZSzrbCOf2Ar
	 I4YKzM3QTDLdau/G+1wIQH87F4yeJuYDdnJiti6lib1hq17MABUOGXNXGY6heNc5QYWMM
	 ZCHbJQWQy6tKT8DS5UXRL9RbZ/IPMkvU7m3WjqQ0Vl+i3odZ8D9sBd4GojwrbtF8ablwx
	 6C7V35T5UT6jVbQeKxrG2iQdeKmrNlCrlVouJ5Mkx3/V7CcMw/QU7fS/UGRG9QSRBgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCUsr+Xz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C535B606A32F
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 02:19:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCUsr+Xz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5A251F000DD;
	Sun, 20 Dec 2026 02:19:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797733142;
	bh=scY0e4BkYxFkDmaZtyzzv+smNC3uWZjrLJpwVzDUWjo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CCUsr+Xzi560gl+HckhBgcTNTCobgLkuqyDbNYZ5Fpqf9ZxG4profQ3PrmF0tndCz
	 RPQVPYpFV2q9yQvc8n+xp8/STOcoxtqI8XY0Yek55nJVSTF8WT/fk25lBjp+zBCLwu
	 4DQT0mCIRgWgsJzyIb16KZWEs+qCvSg3fcGqZfrlUZiPhbRaR63wQXfxcEwmkptfXX
	 13uljcias9ZsKfm+zfkq7KYiRfVMugO7AnFEeSw/QrQl9BTmO7N/UR4DvRqduXAlKJ
	 2j5VXU/XoXP1HTgCchOOOGWsOyzazx+D0uBppjkoECGWYS49VkBHaGPb7xSimVrpd2
	 e2RRl11B3zPqA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Daniel Vacek <neelx@suse.com>,
	"Naulls, Peter" <PeterNaulls@eaton.com>,
	Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>
Subject: Re: [PATCH 6.1.y v2] btrfs: fix a livelock in wait_for_commit() on PREEMPT_RT
Date: Sat, 19 Dec 2026 21:18:29 -0500
Message-ID: <2026-12-19-1-daily-reply-0016@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218154618.1623386-1-neelx@suse.com>
References: <20261218154618.1623386-1-neelx@suse.com>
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

On Fri, Dec 18, 2026 at 03:46:18PM +0000, Daniel Vacek wrote:
> commit 6b456f4640f5319f1f3223cba5faddb5970ae809 upstream.
>
> Peter reported [1] that running multiple RR tasks doing sync() on fully
> preemptible kernel may starve other/normal sync() tasks due to
> fs_info::trans_lock turned into rt_mutex.

Queued for 6.1, thanks.

-- 
Thanks,
Sasha
