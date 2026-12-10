Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901513;
	b=bAHZZO2xsbzjvT8xyErSAEjvp61RiO6RFW7ARa4NpDehmWOy0FONLqwqvv0Sc6g/Fdr6
	 Mnsy9yE9fYPep48OiePfVF7D+pHEWq+nbyLTVQArhRQJMvx2ExYQoqk4Hv0H5njjhxlco
	 V1I90kZKVMx9UNFqwzavQDrugbUJJSNnQNiMeFYuSfxx3w+9nZOqG6icfuJicW5uHDQ4g
	 HU6y1h5zweglWefKshkS9QOzL1zC2TWNcLAQvHAJjV7T6zNSe++7fW40/KW6fiRcTIK7S
	 kMXHDPsCYtihRSLNMGacxsrd/B1mfzp/wir64ZkROLJhSqD6vlx/VnG+T/ebn+hilgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901513;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=IFnC78lkg4gXKHSUgIFjcUZh7jHxuUIYbxinV4gzrUY=;
	b=SlxMs52cK/ZrZ0rqDhKD3ZfPSr+nBh8WsCbdxL9jH7zkkkyFGJ0sCCoRJlfmaDZ5qbNX
	 q6mLkez3Zp0J4NBijCiW6vG+jpxFI3qvISHy+VaCL9WBjxxYftlVJCPWcW+OElRGDlVfr
	 uTbDdS9QHQz1GuXf4AAyY5J3nwRT0yKvusk2bld+R3DBBM3PQEDJA7V/OvlnwuqzYAK1U
	 TYL29rZ3iqbZ+d59iHFui29jIr9pUq21q0MANldvNEohpZs2Zffs2YwmSahKzYY8MNsA2
	 jiwP1hNdlcBVESLIEOVZfuXDWosxrVPh/yotT4njzEeNnJLAOI4qHEYY57mWBMaoImQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OT51yIf8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59050606A336;
	Thu, 10 Dec 2026 11:18:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OT51yIf8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E04E91F00936;
	Thu, 10 Dec 2026 11:18:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796901513;
	bh=IFnC78lkg4gXKHSUgIFjcUZh7jHxuUIYbxinV4gzrUY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OT51yIf8852eTiY9M2CTOW1wUPDAR12LGJy8zJBKGhrW7OVY0T/Xtgr3IWjIfbqiD
	 +G4+uSAHFu03cqGRkFj0CLgjx7D0Wbwu5+UuaqliPyFMLTZ8IfsWd7Tex8li4Zmqcf
	 tH5PIHvOKAHGrebz5b5yaMVFuE7Wvq/O8Q8G95Y7e9quZ+jupY3r+VG5gTduZiwetF
	 +1JxKdV1n07QcPrM5ELGdhpnCiWNsVZaT4y+ukFrYcv5tBS4ntcdi6HFlVZA6R1X20
	 5fFStt1gH4VGxURdkFUtsqmMY5b0hYBwKvGKghNYIVyuacPdEW7073BeMlwE0evthp
	 Dap8tcheqvOIA==
Date: Thu, 10 Dec 2026 12:18:29 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: Robert Richter <rric@kernel.org>, linux-i2c@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
	Sunil Kovvuri Goutham <sgoutham@marvell.com>, Umesh Kumar <ukumar@marvell.com>, 
	Shashank Gupta <shashankg@marvell.com>, Tanmay Jagdale <tanmay@marvell.com>, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/4] i2c: octeon: Fix infinite loop in clock divisor
 calculation
Message-ID: <axqKUZAGfjOoCjZX@zenone.zhora.eu>
References: <20261113134128.58826-1-paul.cercueil@bootlin.com>
 <20261113134128.58826-2-paul.cercueil@bootlin.com>
 <5879612808355316fb7ac7a0a7749f6ea96484cd.camel@bootlin.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-15
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <5879612808355316fb7ac7a0a7749f6ea96484cd.camel@bootlin.com>

Hi Paul,

On Mon, Nov 23, 2026 at 01:58:14PM +0100, Paul Cercueil wrote:
> Hi Robert, Andi,
> 
> Le vendredi 13 novembre 2026 à 14:41 +0100, Paul Cercueil a écrit :
> > From: Tanmay Jagdale <tanmay@marvell.com>
> > 
> > When mdiv_min is unsigned, the signed mdiv_idx variable is cast to
> > unsigned as well in the inner loop condition comparison, leading to an
> > infinite loop.
> > 
> > Fixes: 03240f826b02 ("i2c: thunderx: Support for High speed mode")
> 
> I get only one complaint from Sashiko on this patchset, which is that the Fixes:
> tag should actually point to 114c69f4be3f ("i2c: thunderx: Clock
> divisor logic changes").
> 
> Do you want a v3 with that addressed?

No, no worries! Normally I check the Fixes tag myself before
applying and I fix it before merging.

Thanks,
Andi
