Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746365;
	b=TxZq8h97TJVRiIMXyNiUdaNviB/Zfs2ui4CfKY5Uj2A9z3zQsIeQ/4nPcHBAODFBrBZj
	 yfWsxn+HlC3ef8ScJHZZXolC4k37kc7xaX25qt6FV2qadAZMPlvNZPOCzMbKpa2mqVDxr
	 UQDx1arXNz4M5bw754bPbfI2zlpskaV5an2fPW6qRxH+RkNmx3RkWVmFm9TnKF9hpq2WZ
	 eL4tajEy+ysmqD31FCd05S9kndh+R7mG79aG2TgK8FzaM8rZh+p/D74d3NCAzUjHE4A6+
	 jt7VWDNoFp/UeSfyefbCr5kauPsUmRdgTqhvHtmAbNLfpXLrE47HvzBLdKSYyeac6gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746365;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-Patch-Reply:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BRQCurC5SxO6DAiR7IIM5oPURcm3eZ6q1nLl+S4vBWY=;
	b=uFHX24LbHciLRQ3Y+vTXV6fPeF/yQtRTb1AlB6vWbW87gN79smAh+9WlvZ0mhK4AKi4/
	 j5Rd+jj8fgahul8u7fu0ZN6+eVPMHP2G1AsnUJqXy/wymxAYoT1Yk11BS388ei57OaNfQ
	 xZWbDC3B0aKvXVWg6x/gqsD2BlKqNNEwlBruSXOrasvHy/dEqtERoudPbzDo7EAH2e+bo
	 lRcoAqx6EVUbukcTk3P0cXk6A8Oqdd4e59rp8bkhF3NRU8QJDjEm3styDuzZpwUuxFkff
	 wIP0AdS4VUeaq/vDVS/hNVRF0M0vb+5kyPwUuumhzjfZ3sycExLxp5ilRYK5leM9TXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZihOHVM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C3B606A31F;
	Thu, 31 Dec 2026 19:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZihOHVM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E1511F000C4;
	Thu, 31 Dec 2026 19:46:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798746365;
	bh=BRQCurC5SxO6DAiR7IIM5oPURcm3eZ6q1nLl+S4vBWY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VZihOHVMPJGtwjc40iKT9A3mnxWW1Ib9rp/X9i4f60JWGw+aHOnbFVgnZRt1gn1Av
	 m4x8BRZ07h5hxf9eu3RYbd2L1rNhqQ6rjJ9O6WuiI/FtnmPTLCkHY30Ljr/jrHlDK6
	 ZP8wUQuIgwkhZNbwQ8a073D3PAn+QkpBJGg3l8dPLc+G4eFdGJ63jRee85LomcpPh8
	 2JrS2sQE2dBToKu/Nk/zrHoavxGnB0boGzK77HjZ8PgL2qwr+pOIgFlnOgX7UJ+fEU
	 6zwNPtkW977C5wp0XxLy7ptmaWzFCy7qPFeqMYJusYSmNpxjXR6dvBgbsLFdba+5zB
	 yfDpuOPpfk3Qg==
From: Danilo Krummrich <dakr@kernel.org>
To: liupeng <liupeng01@kylinos.cn>
Cc: lyude@redhat.com,
	dakr@kernel.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	linux@roeck-us.net,
	nouveau@karolherbst.de,
	dri-devel@lists.freedesktop.org,
	nouveau@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: (subset) [PATCH v4 1/2] drm/nouveau: Fix memory leak in debugfs init error path
Date: Thu, 31 Dec 2026 20:45:59 +0100
Message-ID: <20261231194559.2616530-1-dakr@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261010022006.28263-1-liupeng01@kylinos.cn>
References: <20261010022006.28263-1-liupeng01@kylinos.cn>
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

On Sat, 10 Oct 2026 10:20:05 +0800, liupeng wrote:
> [PATCH v4 1/2] drm/nouveau: Fix memory leak in debugfs init error path

Applied, thanks!

  Branch: drm-misc-next
  Tree:   https://gitlab.freedesktop.org/drm/misc/kernel.git

[1/2] drm/nouveau: Fix NULL dereference on pstate access
      commit: 73e21dbb0e09

      [ Reword the subject and commit message. - Danilo ]

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is queued up for the upcoming merge window for the next major kernel
release.
