Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798654229;
	b=ZCKiXFdKUnd5V+NCN89kCJAWKCXIhUmg4yL/EqkssIjk9Dl/o9+qiRANx0iam79MpkX6
	 pP0D5dfk6Q6jqdjT769pOoWABUN+nHl18mEfDbyKHaMi/62XdUB/Vqloev/Ncj1b92UvM
	 NWdhbIBMkBWMSCMlYb+/DzSo4lNsBAs7hR1Lde+IcL8NYJ5fDjdRj6WA1QPW7UA+2WSyr
	 TW21R2ApuE+1I31PQ9HDR5CG3OjTcPOGRLcXQIJO9dgNvDbz2nJ1SdSZQAh6ajO9RxC/N
	 DxQjeWbwioM5ZGwv6ca3m+GoUJ0hG4z04eFJC46JmhK5LxcigjF41P+k/sT41+Z1gzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654229;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uBJkbVfV5iC6OUxpoj8HVHgTcB+G/se4zA4ARqEn1bE=;
	b=L7Lck+e59EI8og9AUNkNIrromKRv4rVN1xgiEJHuTjcZ163qUmjgJvDVPcLmLaX+W+b/
	 bW9AyXClAHZpD7ogYnZa48ACBLzvHGc8Ll5bA7w2pkEHSVdgM/kjRJoSHqrWys89cfEdC
	 z6q37C99iTtiQBhw31iLjRxI2zmmeAKS5KPYUSzkHrC8pC1NvJ/FsA5eaZvZ4blcz69xC
	 8ntpvNcKpka/3DEa4TRLmStnf2bYTvNq0HSqtFwRVNaCEkeFKXZtZjj644qD7Ej4Pq+c+
	 6KR9cDu8pwBkCz9td/GoKhWbx5RXC0DR6YLWwVpeIqxaNSPL5CkqMj9kJ6shNsc+kog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lsezmK6X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8AB3606A31F;
	Wed, 30 Dec 2026 18:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lsezmK6X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 173061F0093A;
	Wed, 30 Dec 2026 18:10:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798654229;
	bh=uBJkbVfV5iC6OUxpoj8HVHgTcB+G/se4zA4ARqEn1bE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=lsezmK6XIGIWFOU0lDHL9TJ2Djass8vnAByNoe2+2gQJfPaC2Bh0viU7cDP4GKDck
	 DuVl39jg2vK+qqyqCbTh6AVMzYXYpGdWpP6S88LIlnZhsKwnZ8byi+FjPM03utzqEs
	 Sf4A+486qjkAHrKr3umrzmSkHptH5cnaigZiW4yoChuAXqOtq/YcgFQyRhVtMDtEUQ
	 KrrN6lCRgVMz2kW8TVVa9K13bGWcepploV4LqEkdarBh+2QTWrFp4KwlspKJhGzTiK
	 55ps2FNjaUreIGdndX288W/OTJA6507npDmBvh9JCWcSMpS/LpieoAjDJdwvLOQr7s
	 ogmV3lwseVYiw==
Date: Wed, 30 Dec 2026 10:10:28 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Guo Zihao <guozh23@xiaopeng.com>
Cc: Lino Sanfilippo <LinoSanfilippo@gmx.de>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH net v2] net: slicoss: make the firmware size checks
 match what the loader reads
Message-ID: <20261230101028.7dc3fd48@kernel.org>
In-Reply-To: <20261222034708.2095714-1-guozh23@xiaopeng.com>
References: <20261222034708.2095714-1-guozh23@xiaopeng.com>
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

On Tue, 22 Dec 2026 11:47:08 +0800 Guo Zihao wrote:
> Both firmware loaders read more bytes than the size check they perform
> allows.

Sashiko's comment looks relevant please address
-- 
pw-bot: cr
