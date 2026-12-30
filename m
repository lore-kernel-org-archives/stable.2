Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=63.250.43.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618217;
	b=bQ0435xlnISuwfEsP1W1K3SSU/BCJi6LqGh92KEf9qPfDzr1FiIh4QsmcneZDeuQxoQ7
	 3la8SY9v0KNL8Jrqj1EZYJzZFGm9w37+tsP13ZNgiiK25GClK7OAEbPtBzDNfyYml2B8e
	 t0pUnb+JZzuZ/LqAVt/6oye+FFr2YVOquqzhwhINWMl5GTQOoeajRDmZekz6LoSojXD48
	 mzu00sP08EgjxvbIw+rPdzn+0c5K5NIf5KM3InkLWWlwrlvCYo8TFSSRYljjVflloz1sG
	 NHoTeUMgStEsG3JWDHZrPL9GzfaRLEqHXsm2elEjcDLpSxVuNc67Ys2Um3HDUtQu0gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618217;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=iSdNZKVGpEXA3wy2jGdObmi1ThNXdfsPqp3YV+WxXXA=;
	b=c3NEN5UIDDTin3CP4uH2xKqsPEL+41CvI4zxxlKZsX/+lTvriyKcr29llv+B8MV3HOqO
	 yT9dXuIjH21vzMgJsBC1UGmC4jxcf5/x/F0E96NR4MkqHMxejzVh8AqlVmtFdK9eYb5J1
	 DiVF11Y/1d7/ATR7pdqikh+1ifw1/UsjXNp7E+rVdC60z5B/oVUddc2ou/WyY9pl1p7LA
	 C2rykuWNAGqH8OQMnOgd25/x3ocEMqwqlcnlMds6yEzo2pwIENkUzJbfHC38P+L7yuJ88
	 mXAR0AyxAm3P7/u0K5WfWhJxqih+L9hsH+ezs4/asGNTFtYtkl+4+iu8QuZ49GljBBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eltavine.com;
	spf=pass smtp.mailfrom=eltavine.com;
	arc=none smtp.remote-ip=63.250.43.97
Received: from out-2uec-a97.jellyfish.systems (out-2uec-a97.jellyfish.systems [63.250.43.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2D78606A691
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 08:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2D78606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eltavine.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eltavine.com
Received: from localhost.localdomain (unknown [185.220.236.198])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA512)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jzjRR4LDtz8sWP;
	Wed, 30 Dec 2026 08:09:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eltavine.com;
	s=spacemail; t=1798618200;
	bh=iSdNZKVGpEXA3wy2jGdObmi1ThNXdfsPqp3YV+WxXXA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=vIP8pUYjiMp1LMNgDy5d7fleqOxusXRT7KCTmPUo3xAIxKKNA9fi7o7hpdin+U1dk
	 ZPXS3NmrQUAiGHvxxtizmqh/21OwxIIS6F7+yfiLr/nxZELvi3SkxE4NQRO4A+ydwd
	 aTPaDaYhjaoe3oYDPDpbVIoZlxkniEdpHnq8z3ZaaxsyYsJ7ERoSy/3+a4B74mrGjs
	 zT+OfkzNjZTBNUCkx3BUfggNPouUT8AJXhjz8xOzMukBkrZC0pjzZuRacVlXbFgZZv
	 PCQUZzf0yMs4dqyObN74/bDDb/X1IKzgaEaPi+ZYxiEDApl/Rf3A4Uv/7HrbixZ5d6
	 g3MUsbnYyt+3g==
From: eltavine <me@eltavine.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] iommufd: Use wake_up_all() for destroy_wait in iommufd_put_object()
Date: Wed, 30 Dec 2026 16:09:49 +0800
Message-ID: <179861789060.49394.18408061424480460261@eltavine.com>
In-Reply-To: <20261214031547.26538-1-me@eltavine.com>
References: <20261214031547.26538-1-me@eltavine.com>
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-Envelope-From: me@eltavine.com

Hi Jason and Kevin,

I'm following up on the destroy_wait wakeup fix. Does using
wake_up_all() here look right to you? Please let me know if any
additional testing would help.

Thanks,
eltavine
