Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305696;
	b=bO9WVEM3mUaDXlZcZELeFc/ggeifroND3B/Lf5FqBskNGsBGotO7vz11SlnsMdyGNm/O
	 tdmR3rVGdA6AFAl8cHCX0uadFYyhyJQ5zkGCcQRUROYxm0DBUw+NrCG6uvGeoaWa+ZjzM
	 hFjgCs6UmoBAWhjTg6tT7wgI84lmn8iRyiEtQ4QRoImr45d3+eOEQPnV1KwGAJhmwcU9l
	 cInFmuR7xxmVfpQlgqOPeZQKWDtkx/O351UzUtz3FywnJBoQlP1awcLd6CiNDTqfrPVNZ
	 kuHpYjwOSS41KDMHTQ//+sXhYyOFJmittjseyKOQcKA7gvenz0runcL7OM5h2MMcS8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305696;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ggGTWE2G/QEbvwWEBMuvxBxdbUhYTFAS2zFYnP2+JR8=;
	b=sMhUfk9c3vc9mlbhbt1T9wzj2hcfBZJPUSA+c/8M+hKHpm38+gITkdIML/X1HdAoVlcL
	 0eLJoFZZTSMuZZ/Qiz7XqyWY7WIJb5o4Gp0KhQNZYkNS7mxEmKI6jSU6qRlx/vGF3or+n
	 edXQ5bPbMHX57cpnSytpck1LBzHt+zlv0CDbtmuIOeYWyob5kcpG3BFvNbW7pdjf0+k89
	 c/5RF9tF+5gbrBCUX0oRrR3StFrkge1ySMs2aR5dLEM4BUjX5/xurc1aLlxvCDLhJcxPK
	 B6bdyY2Kb3gK+yiGs6JIVKcqzGyLV884O9Ol3WQ6BoorzZaCHEJIVT2K/bdlMb23S7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fGLoD99r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C5A8606A32F;
	Thu,  3 Dec 2026 13:48:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fGLoD99r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D957F1F00896;
	Thu,  3 Dec 2026 13:48:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305696;
	bh=ggGTWE2G/QEbvwWEBMuvxBxdbUhYTFAS2zFYnP2+JR8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fGLoD99rZVW0z9hIafXbpsy2PefuaW3mROnhCJmXXYMyGDG7D/QbNHrTOuTq5RlvM
	 P4fSoM49mdtKkGA8NrW0XcTn9LrFEs/MhLMNBHA0gcYM7HUAWS5o8PI6/cvR6tqe17
	 OoE5Fytr7hU6w7cafBSgAm4VLWdJnJImF3Np4uVgj1kH+Z7t6Cv/I+1yDkykXG6vYG
	 ObHDT5QTtL7JYuDbW1K3cCCLIn8bjOxtwY0DHaahDxQb7Ax2KCNoEH/7xXZIxNbVyb
	 xDLbeAwFBAa2QfLh3UlqnNIDFeKIMy1Ms1tvqTzlsZiqgMqMDD2n7x2VL6/AmAUYCa
	 V94yPo2hx1Vug==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Andy Yan <andy.yan@rock-chips.com>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	=?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	Sandy Huang <hjc@rock-chips.com>,
	Maxime Ripard <mripard@kernel.org>,
	Samuel Holland <samuel@sholland.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 6.18] Revert "drm/rockchip: dw_hdmi_qp: remove now-redundant call to drm_connector_attach_encoder()"
Date: Thu,  3 Dec 2026 08:47:45 -0500
Message-ID: <2026-12-03-1-daily-reply-0017@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <DNAJJ36A1DGA.1NG018837Z919@bootlin.com>
References: <DNAJJ36A1DGA.1NG018837Z919@bootlin.com>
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

> So an alternative option would be instead taking patch 1, aka commit
> dcad6dd16e87 ("drm/display: bridge-connector: attach the encoder to the
> created connector"), so that any of patches 2-41 won't regress, if applied
> to sable branches.

Queued patch 1 for 6.18 as well, and kept the revert, thanks.

-- 
Thanks,
Sasha
