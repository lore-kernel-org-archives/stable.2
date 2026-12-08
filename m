Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723926;
	b=2UA71emXF3XIyGKFPK451iGpMBjDDjsbp2UQe0m5K2xhopdkKkmFHPJjnnJtsTZOF6fe
	 i5CDJD2oEerxrMiRmp06zVI78ecdLd2ALCDuyqZ/dU9qsbb8/j7YMXHXZaQaCt6eniEmz
	 h/93IgBO3M7dGZaNSwcqhizo1nl/Nogxhl4sq8O4m33liY46vEjnG4ZQEKCZM9D8lVOsL
	 ORqYJpUvhfkCGLWmvlth2Va9q2zpeGVzzKKRaCSYGFrZptSkzNSBbU8uwzx7tCZ4TJmOf
	 lzzmhbr/i1V1Rg2HS/+ygU39kllGF8gExFBBjrZbqyGfH+CbkWYaTlaf++JkgAYV3Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723926;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Y+8/BOjRDfxIQpGy/0U+7loQwIDbJ4fehInxPyklDe0=;
	b=32IDCTbxGUMIxn9YrveqKqNznekgQg9cjRrwn0PtsD50AcZLloCva90AdSMopDDnjJy8
	 u/0UZS9UXOrD8qdXjOx0oqyjZEBaIQaq4pCaWvrGDlWyA+XPIx2Y+fogKctAhcBYRy39k
	 4KighoemF8SMXBhNOufDEEdiH1xoZ5v8ueaoxdtB8q0b38ph8vYriJxbQ3o8hRe2xRpp4
	 pEkfYQQM12aCbs8QQPmb4xdO1mxnpSJzl08UiD4eJ1ZtmWiDDwFE/FoQ448Szcs2y5XUS
	 kKQ6n4iMWnJRd/tIJCftxwlAw3DA0rRQx+y6NXskXwllc4o8Tlrxc+LTFBbXw7s5nNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5h89g0q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 142A9606A32F;
	Tue,  8 Dec 2026 09:58:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5h89g0q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0960F1F0092B;
	Tue,  8 Dec 2026 09:58:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796723925;
	bh=Y+8/BOjRDfxIQpGy/0U+7loQwIDbJ4fehInxPyklDe0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=E5h89g0qDXYwMfIGpL6NH4CxxFhmjt/kMgUM7UbU43mDqNx9Sgs9MZPFWW7t/86Nu
	 hvmxFwL79kpsPcr2wwAORUhPvwcCKFUmijl/iS9Pt23AWXuYFf7voXQmXivRp7sgnv
	 yoWVEcDBwsYE0dY47PWmPP0g9OmT9YjxKhsgq0FB1YRr/efQqN8Uo6JcVuJPWu8A5x
	 wgycM/MXQrw+TDOEukkHIOmdvJlKhcde8b/bVquUPPFCNQQOAJ95LXvjwgqZCz63dr
	 4vTmD0fNyhRlz6d7S8wxXZ+IHTQrU8ECLRPkMP6LokOcE6xgvFTzJTkYRtP3IGYXwd
	 C7Djv6Vmc4cZA==
Date: Tue, 8 Dec 2026 09:58:41 +0000
From: Lee Jones <lee@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: Hannes Reinecke <hare@suse.de>, Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 06/10] nvmet-auth: Reject empty DH value when DH group is
 negotiated
Message-ID: <20261208095841.GR12361@kernel.org>
References: <20261207145416.3697979-1-lee@kernel.org>
 <20261207145416.3697979-7-lee@kernel.org>
 <20261208093926.GE2592@lst.de>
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
Content-Disposition: inline
In-Reply-To: <20261208093926.GE2592@lst.de>

On Tue, 08 Dec 2026, Christoph Hellwig wrote:

> This looks good, but unless I'm mistaken I've recently seen something
> that looked very much like this submitted already?

I'll scan the list again for dups.  Thanks.

-- 
Lee Jones
