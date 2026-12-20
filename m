Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797733147;
	b=hVkJnEK/WLCn75UCX4Ux4KWYyX9WmgPC5pBvU1Dv73trvFdxha/ThGs+YhT6zptc4zo9
	 779pDnAX1TIU/Y7WX/3ZOscHlBnpnpSn0P0ZXFrRIOmC223l0hFP9b1sGptDpzQjZnsGT
	 +rVDy8arYC3st4F+tZa8qhL6X7SX5G8+0V+VjJQ3Oy9RBRlXIF6mFGJ8Lk2UkUinPyk31
	 y0tFVTYTyasquRlkWUAFOU24o36/DjyNwWSbCVF1VwLpQj5cYZyP20w5TbYqvUzT18UpE
	 hjCeMtxTlVL7vyUgy08gkVLutiiIGsV5RRYiOb/h3nI2oJcTvQWj3ZXiy6GWtMpb6eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797733147;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nPuD2n4hcTMo5IbWiSJC+CF6FiLRLElWr4noO+slcWI=;
	b=Wl/o8mweBikTx7XoVJ5hFqM5ETgF5Arj5FvYjsNE6PaTmKCcxBiyOFH2MWhQO8OVVUzh
	 TSqu9cpFolKJhwb5HBtc1pl+vgcs8c/JG2Lv89I+VSo0UJ2+Bj+D3uYar7kU31QDMDmY1
	 yMCshpRXejGyHz1bmBfVfJXxlQ2ZH1PP/jyhKieTx0hJZNdzY9ButNiMDn+uSKnQC2DSE
	 UEpciQ5V3ZLOscL3vzteGWBK8+Tlrpnl7optV6hdfAkIBoVsvlA1g5kfigEWYaDYl12Rq
	 QftFNVbi6bTCWYDXuw7G9v2zIycivaPH28ptF0MZQLkWWxwndn24Dyu36tXs9tvzEXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C2a24jgl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9E3D606A339;
	Sun, 20 Dec 2026 02:19:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C2a24jgl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E60571F000DB;
	Sun, 20 Dec 2026 02:19:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797733147;
	bh=nPuD2n4hcTMo5IbWiSJC+CF6FiLRLElWr4noO+slcWI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C2a24jgl1vJtg4Ewmcqk2KFQ5KDZIIFDFSr3trZkdCVu7coNEgooKGNefHksO9jOo
	 FGGkFfDxdCvkyy8z0x5VXPynudp+3sXrcrKYz/lMKd36aet6KSFBrxc3RFn+5EOCoN
	 vq8hmuOmALvviNPcBoN4aZawyuzIGRmousIGUjBRDOzIrSjHeDi6W7FT6sNcvBFHmu
	 4141sjAjWb9a9CV4SktST/Hbo1NpCu+ooqLRbU8OdZPdUzNV7nJzA1i1iBFYNxWPqa
	 1KsH+4QUJjrw1f0rXKllQ5ioiUFqJK9C9fsO2i4z5CENa8k98AOUFfvaafunqHXMt8
	 LZ23neQqO7fGg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org,
	Jens Axboe <axboe@kernel.dk>
Subject: Re: [PATCH 6.18.y 0/7] io_uring fixes for 6.18-stable
Date: Sat, 19 Dec 2026 21:18:34 -0500
Message-ID: <2026-12-19-1-daily-reply-0021@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218165821.1683067-1-axboe@kernel.dk>
References: <20261218165821.1683067-1-axboe@kernel.dk>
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

On Fri, Dec 18, 2026 at 04:58:14PM +0000, Jens Axboe wrote:
> Here are 7 io_uring patches for 6.18-stable, all older mainline commits
> that 6.18 is missing:

Queued the series for 6.18, thanks.

-- 
Thanks,
Sasha
