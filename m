Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797639194;
	b=djRW9qcE5UrJ/nCBVXom3hDZDgU0KCD0kEGoyGFybyPKAIfzVhdQ/3xuJHYJfXkKlOin
	 8u/BeyrDYxLC3KaFbJXO1O86qPuS60EFed5ulVBYG9x8YfSYZ90HbxShPbE3juvySbfTv
	 2PNpryuvRJJ8SHA/WE4GVGqmwZ74TIXcJojWo2YEhGAh1fvGLn4sdy1YGjOYpDgkMYvmI
	 4COtzXYLY2LaqfFgIRazcXd7A43lu0gKqVu9ffR1UBGDVC9K9Soh+ftP9QW38uwcMWJSn
	 EyB2Z1CNqB6iQ+HP6v0SsUGttLKH8sgLW+5Dc/GOFAq367NHZAaY7hRH3xMsaZgDPIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797639194;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OC6mOux0h47fAp2u0EIu2z0g5j8y6LzfonrYahrpnSw=;
	b=4NRi3qaqzvvaOSGslsDrgHrBjZzIBLgQSI5FRSSsb3X6JEfqIoVCfGiGZUCBLCs4TPaB
	 W9bFf9kwjdz0vgHKmHXsmNAmRwIvIgEdfEh/o76AfuJrKf6alQs/3QbC9h+skIXYvo8FN
	 vJV6B3FwawYk789vgcb4M/aAF3tVoHF2wfpG3Rw1z0pM8PSij7h3GqK4NZ8ZxN9W7lgqI
	 eFLCz6Uj5XwIZ0DFH/qq1hmvuTxqT5usRme83q50ug+aTJt2gdJmLMD4inckzln1AZ9UC
	 1TlZutX2BJpGrGrL0QsHwzFA81LDhgaQk3QKSfVLWShaMvsQ4fpKFqnJcrfhD5cphIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P4AWrbHS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA627606A32D;
	Sat, 19 Dec 2026 00:13:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P4AWrbHS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34C2C1F000D9;
	Sat, 19 Dec 2026 00:13:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797639194;
	bh=OC6mOux0h47fAp2u0EIu2z0g5j8y6LzfonrYahrpnSw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=P4AWrbHSZ/68+5Gle7AW+9vId1d1SG/coN9rOQPolKxS+aprFPbhPg7ZJ3KOtjJ0y
	 nTlZq71TN3HCbEb4hinkMqfOP72Eq8IJ5WFcac0WAHtzPXea+Qi4iz+lloOp0VZY3L
	 sJ7PlO98hKGJZB8bzE6YDQfg+bAox4+EtkZUbMYlE+k0kFMe2N0zYg/XHOp5iWTTrN
	 QkAGFdN213RK4GIcIJbzWlgBdNoavE0IwTDymd5oh44eBvfjv9BD516SbSrD38CoJh
	 96W5BeX9rJCbWvnTJxp5HqPS9Ryw9ny7IZlkN4l+mXuGDAS+I3A8pnV9i7EhZcP5bm
	 aoE0QoefTAbcA==
Date: Fri, 18 Dec 2026 16:13:13 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: khai.wen.tan@linux.intel.com, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, kuniyu@google.com,
 gerhard@engleder-embedded.com, richardcochran@gmail.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, vinicius.gomes@intel.com,
 yoong.siang.song@intel.com, hong.aun.looi@intel.com, khai.wen.tan@intel.com
Subject: Re: [PATCH net v2 1/2] net: introduce helper to resolve hardware
 timestamps from skb
Message-ID: <20261218161313.32cade2c@kernel.org>
In-Reply-To: <179723489538.3136.13792339446721464993@kernel.org>
References: <20261210072314.3450417-2-khai.wen.tan@linux.intel.com>
	<179723489538.3136.13792339446721464993@kernel.org>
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

On Mon, 14 Dec 2026 07:54:55 +0000 netdev-bot+sashiko@kernel.org wrote:
> - [High] The fix is incomplete: TCP still exposes the netdev_data kernel
>   pointer as a hardware timestamp.

Looks legit, let's try to cover all cases.

Please try to proactively reply to all Medium+ AI review comments.
