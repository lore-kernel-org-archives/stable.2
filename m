Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797105745;
	b=snT0iYaH/xYxGQjsibYfHnCtwgM76qN+5HgQco0k3w6SFi3c9gmPyEi4lItOPAXCGUOk
	 M6FkZzztrkBptnC3PFd7dX3/xG4LDONxRWZMOkdVnLhfjqtJ4SD7b+OC2uq95iZ9KWebs
	 O4v8xA5/I6hHHTZ5X0mpxNBg2tqmNjJZh87sQ5ozEcxGwShLQEfV4+4MRyMmXtWDEIZ9q
	 EPP4JiGpVjCRdUiGNw9P7lY21mXG5JJkLRZnfCXjBrMgHA0NsgTxSF3BRGHBShggc3b11
	 PGQuFuQ1du70CGSRkrkRPGT+yLGI3Qo7wqvDAkpP8Qwlq8gjSTYfm5QOqFAfngHpfTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797105745;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XQESKaDPSBDYrpmzHQYlwHsI8HEXl7IeoaUVH6+5VaE=;
	b=ZUPb7Y/BoD9eMD9CPH6FFBzGPtgDv82GKCKTlXvpLRXNAhc5ypj/Bx31CaXg63yxzap6
	 1Hh/omPDf0Tu3wqTehx8US3I//pkMBBpOLCvPjCERS+Rq0M8sOssxN8gDNX6HWArTSf3F
	 FNYW6ioYuHnugckeAxCVfd/LNoKhTu5t7jfAYbz2gX8H3wCFcOnfqFUDxxG8T24WFXGDT
	 0CDdfIk//DURvVeYzWFxfCS3A66XIjHcPTUiVHK2dx+CPU/JuQMRSOQTEaAy6fgSSR3mU
	 xEwXYd538EUgyn8Gl3f3cCEw6iYSNUo/Ytpu8x9BMytj9jOSlTJunbY1j/paS3dURXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZ6cCFLc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 232D5606A687
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 20:02:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZ6cCFLc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4BC31F01567;
	Sat, 12 Dec 2026 20:02:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797105744;
	bh=XQESKaDPSBDYrpmzHQYlwHsI8HEXl7IeoaUVH6+5VaE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GZ6cCFLcUeLdVShqBFeNm6iZTzUUF894eT6svt4lZEb1e3fq8VD0xBsUjLo96Y+pF
	 JnHUcZN6UUkSIDnOOi258JRAPuIiNsICQFecdETImpOaYkdNvQMFF1rSZ4CAWl4Hbx
	 VndMed+VfNSHzY3FXqjGHq/vK9BOnW5gLYbzM6yTG6c6tjgO/hvqQ5zqjz2MhkSfII
	 praHQQNfTJYn+1ExjuYHBkts2K5djrFdhp1Xo5YhbvE013AUhtb5kd/au9yKKb5MOF
	 wyA+Rr4So6zWFkLkPHpmzllXLtCLqqgBCvXuIEPYGziYVjnd3OoucU4a5kLQYVae7K
	 Ru+LJJEm/sZVA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Huan Yang <link@vivo.com>,
	Vivek Kasireddy <vivek.kasireddy@intel.com>,
	Christian Koenig <christian.koenig@amd.com>,
	Gerd Hoffmann <kraxel@redhat.com>,
	dri-devel@lists.freedesktop.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.1.y] udmabuf: change folios array from kmalloc to kvmalloc
Date: Sat, 12 Dec 2026 15:01:57 -0500
Message-ID: <2026-12-12-1-daily-reply-0013@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211-udmabuf-61-v1-1-b48743a6657b@certik.com>
References: <20261211-udmabuf-61-v1-1-b48743a6657b@certik.com>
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

> [PATCH 6.1.y] udmabuf: change folios array from kmalloc to kvmalloc
>
> commit 1c0844c6184e658064e14c4335885785ad3bf84b upstream.

Queued for 6.1, thanks.

-- 
Thanks,
Sasha
