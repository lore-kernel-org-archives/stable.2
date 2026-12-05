Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796506778;
	b=I9rgGk3KePGrHbv+kfD51MO+AnTpfQ/OhndY+AsZlH287LntsSE3kHs6GUHhrdcHhMzH
	 OpNOglbqlppSegxN7s/NBVPoN1h8jjV7MyHy33VfqhL7aQOyhBF91w1lAy6oHeQ1Zqdzt
	 wUAoT9ueooe3AdnLvSFs3GaZX8puPaf+f6xv5Jgq35+Lpq4+rMLacSVlgg7Iol1FA4hLj
	 dVWmUxo6DJoiV4zD0Ru4Jlbv7iWehNxcw07xHEFr7nlFsydJNwVK/T09nRF1mU4PuSRR7
	 ymkn/d31SWbUZGfKpYMgz25erzVmk/o4pv4Fg3kQmLW6vnulDWBPc7JqbCxfwv0SG9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796506778;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-Patch-Reply:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JNJ7LUYv/rx1BWHTw2HuRq2g/N0V+FHG+i1+cDBPjaE=;
	b=P5FW8eQ2B6Ihrim3k2mHRkMEpBbDFZIQ5yqSkXC0HSLwdI0ckbK4wvuC8cVoyWIub2SK
	 +DrmmMrve9EmtMVLpjK4Br7E561atcUHyMaTGdtCbd+qmLpcwZ0OrJqamuUXes57D9x7f
	 VmOEa1r2ccMT/tVVMzN9BN+B41eMdQ8DWOCAr75L4qsMNwZKDh+KYFfNc91RqUyoAjMbI
	 nL0i829f4jK4ze+kewT2YSYmYGrV3vP6adtyewxmfJWslZnXNeAQ/GjnpvIgyVGe4SkTG
	 qPsZYrhRQmbGy7grBBXJ1IaJAz2+/jfseI1+D6WmUI4kFEjqi5lJ5CmNCHmBqUZ+fbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rpf51wvz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A2B606A31F;
	Sat,  5 Dec 2026 21:39:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rpf51wvz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2464A1F0092B;
	Sat,  5 Dec 2026 21:39:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796506777;
	bh=JNJ7LUYv/rx1BWHTw2HuRq2g/N0V+FHG+i1+cDBPjaE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Rpf51wvzCGvQOXbK0+A/iwV/yoheP0YMuf2J/DJTGPIvu/Xb1VO05kzFEZ9D1V4H7
	 V8Y893btve7Przf1h66GUErR8JwKHebIChk8w5Nb+WPsJsvhd/lGKL5wymqrAOkkXT
	 gMt+Hx4iypD5jFxwXiGNFo+YFb3bVwBdZjCFJJaHJzdyaGxnkiBXH7yjfXFTKRj6WO
	 srmmniifvFP/kZruVBOfFzb0bP7iIBo/omARGA0IxbyWKvhoG5MgR8fUMFbOJ9b+aO
	 oJYhhd0qPPUo1qJviRyKrSuCTa70Q/qRmXzOwLJUmf3Qqwnch6ILyGQjZF1sCmxcXd
	 rSzdP+Os+DI0w==
From: Danilo Krummrich <dakr@kernel.org>
To: Beomseok Kim <dilddream31@gmail.com>
Cc: nouveau@lists.freedesktop.org,
	lyude@redhat.com,
	dakr@kernel.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] drm/nouveau: Clear fence channel in no-signaling path
Date: Sat,  5 Dec 2026 22:39:31 +0100
Message-ID: <20261205213931.7581-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260928081450.19340-1-dilddream31@gmail.com>
References: <20260928081450.19340-1-dilddream31@gmail.com>
X-Patch-Reply: applied
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, 28 Sep 2026 17:14:50 +0900, Beomseok Kim wrote:
> [PATCH] drm/nouveau: Clear fence channel in no-signaling path

Applied, thanks!

  Branch: drm-misc-fixes
  Tree:   https://gitlab.freedesktop.org/drm/misc/kernel.git

[1/1] drm/nouveau: Clear fence channel in no-signaling path
      commit: 91b0c2dc7d3b

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is queued up for Linus's tree and should land in the next -rc release.
