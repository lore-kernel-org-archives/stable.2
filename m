Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798585607;
	b=2ypV939yOJWuDsJKCY0aGAsuAUNY0QTudedwunpzOrks5pFx5Im6uYnCZ7u5xZUN3VVj
	 /7gODC1fpdu3tIjBh+YbR5mhf5xGrgtlcnixAkHf63YLlDlUPck683rKpbTSnGREFs19T
	 9CjAFeKWmANGV6D53hD4bOxDbImfzhSgmbGN8ga4FCCfsvJGzpgCaZsXDv25kvyRXhtsU
	 2BIov6U66lJl8lg6zXjAruwsSgu2AFN5TJzcK29GtQg+U3q8rjC2hBUFtcMPS9x+YuBcx
	 336f98UGeyIa3DU1JnUiAPd1aUqbg08JEbYvpQ9GKGJWscAN+ObwTWOxj+T8YvDB0lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798585607;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=G6H6RQrX1/V95rDbGRX73bZWIux3cddJZyT/HVO1oZo=;
	b=IPAQVm+H8gD4F0sobk2x4xz+Vfy/8udH4MFhhXzq0heI2uwbqq6uugBwJE114xlHsbqv
	 x7gje7bF6NpyJR+18wEJ6wOgLHF5uS9HuEsX8JLwhdbBQoW7nGEKlnx2+TxnKUplG0VjU
	 SjrBUGcyubrzfqc3iYbzp2hl+UwF6u4A57eNIScwU26Uwkur1rGU1oQICTObZsvWGQZw+
	 w0Ptk1wSHrQyN1ho5LRwnPvi3Vhr/KL3vB7OtKH/EsuEOd/OM7hdT3JFppAyoNGBq0nRw
	 1zTWmBbWlrG8bIsb1fpiu0hdsCsj3agO9utwpiknyNWj/11sZq0EBPDYxTLfyxM5Ycg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U8tBnqX4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A40D4606A31F;
	Tue, 29 Dec 2026 23:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U8tBnqX4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB7041F000D9;
	Tue, 29 Dec 2026 23:06:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798585607;
	bh=G6H6RQrX1/V95rDbGRX73bZWIux3cddJZyT/HVO1oZo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=U8tBnqX4jJMgGUtrJFXApn/CWxFFMaCIoEETJu+3PQmUmShx7HQr0JWQKoms0Ua74
	 HSRYXnhBM/zsFSW1GqLRSnrA61zt1dkmj3p0J8X2Q0JW6UaMtynkGT+/MqF4NkNlTr
	 Z10qsAzrDAmIjKIzxFLbjbm9nTXZVnEToDD6nFsW3xuiMjsPNQD5HdHG2gfL00ENSU
	 sV2o2MfjTCEqfWoj12YZ+iHOKXcDNfSJys42xxPlAXl5AkAf+o5jTjWQnWRMBoZE18
	 DBl5y24Fq8h37GRX40i/dtSqxUGV16Sb3M78liTpsnuN47mbbnTzG6XrRXkyQv6kyW
	 iqTNWymB8hBOg==
Date: Tue, 29 Dec 2026 15:06:46 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net v2] igc: move MSI fallback into __igc_open() and
 clear tx_buffer_info
Message-ID: <20261229150646.473b03ab@kernel.org>
In-Reply-To: <20261219024331.2242918-1-0xbeac@gmail.com>
References: <20261219024331.2242918-1-0xbeac@gmail.com>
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

On Sat, 19 Dec 2026 10:43:31 +0800 Yuansheng Yang wrote:
> Subject: [PATCH net v2] igc: move MSI fallback into __igc_open() and clear tx_buffer_info

This is now the oldest patch in our queue.

Intel folks please take this via your queue.
-- 
pw-bot: au
