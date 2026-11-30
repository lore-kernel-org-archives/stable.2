Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063475;
	b=gvbm0unlc5U12ZMljaVi40bluyPFgq6WgZ9iWOTEIMoA+SblK8aEHBHONm1Ybzq9aWrF
	 9TkOGsIdLBJpFAfTS+OVTk7F8ET5QBs+zlqN5c3jiik1YI7IRXqd1Hl+HDZgi/w5JThzx
	 KNpOUO2sL5OwOREjO9I3CplMqtAh2GWJENGj4i/HmYdps8d1GLex9sXGn/MBX+v40G6Nh
	 JBkBF8rfnwQ3WmMZY77K0NNN2TRmy2bg6Rml48UBcJ60sLiIZ3vCxBU/BN3PebUe94wN+
	 mNEEgBpgt5XvQtr3xOH2w5uNNhzu96MqZ/x/FW2SuVMJ7r3EljpPvv59nOGCRIfMTFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063475;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=illm+6vqjdsoofhCL6iI549PzBaeafsJTYue0ZXC0lo=;
	b=4xC4V8aJBgW2JzV6SG8MqBlHAxreGes0nWZNlFrgUrRd95XpWTnqIMttxuA67mtxnJaS
	 bCleePV0sTLD4CelFdIZvNrP2wUXWdglkCKK4iwFp+CNLNKy/SHOsAQx+G3DpKxL4Mg/g
	 8/8qFe1Dl6JBDP95oUQPqWWmT11qw+80xBO0GBUXHAmGrsJs8uKidJl14+WGYTDSuf0qp
	 JT4x85GQQ6NlxBWZ438yo2Gp7pjSr/wMCJ0nhadZ6eMFDct1pvqM9BhXnyQMJvXuIZsEZ
	 IvVvNduNAvl7BGWM1u40RKvxr0tIS20Ehl93Gp9pb6/1tdKnSTTdfhJZgLpWJwVGypg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=UL34Cs4D;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A9D60A5BDE;
	Mon, 30 Nov 2026 18:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06A9D60A5BDE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=UL34Cs4D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063473;
	bh=F2JJPADheEZQgglyoCrbBsrAEiD30P+7PeeRgmg37G8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=UL34Cs4Dr5sR1DW4jVc3e9Z3eqYrbjsN9yeMEFUPkERCysZsaIKRG3BgMC1Q5FwDa
	 zN2v9+bfXfMlLjhQeWLspFVZof+sbf6hBLdD1qoMNJpQvM0jTGcZWFQfZZmflJn9CJ
	 vtFl4L9kF5IwR52ikJPLLQmiE4NparKWdmwXOhRiLL8mAV0WvsZD2vf3lowbgyjWd5
	 ACKNXvxHk8ZGj9JlmT1pN6AmyFxb1bQdvvMGmQ/C1GUqFFcUgFRXMEvU7fLBTlYfT7
	 /fe60TOrnQ5aRwULYqc1dirEIDZsu0ZKqQxW47Kjy9eb5IUDjuu2hobDfGO2KPJ9l5
	 kdNQDSsza+7xA==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 4918917E0048;
	Mon, 30 Nov 2026 19:31:11 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Tiffany Lin <tiffany.lin@mediatek.com>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Andrew-CT Chen <andrew-ct.chen@mediatek.com>,
	Yunfei Dong <yunfei.dong@mediatek.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Nicolas Dufresne <nicolas@ndufresne.ca>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org,
	Jianhao Xu <jianhao.xu@seu.edu.cn>
Subject: Re: [PATCH v2] media: mediatek: vcodec: Initialize context lock before firmware setup
Date: Mon, 30 Nov 2026 13:29:47 -0500
Message-ID: <179606297697.348956.695998028656727162.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261008121434.946927-1-runyu.xiao@seu.edu.cn>
References: <20260830144827.2701887-1-runyu.xiao@seu.edu.cn> <20261008121434.946927-1-runyu.xiao@seu.edu.cn>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit


On Thu, 08 Oct 2026 20:14:34 +0800, Runyu Xiao wrote:
> The normal encoder open path cannot take dev_ctx_lock before
> video_register_device(), but there is another path during probe.
> 
> On VPU-backed devices, mtk_vcodec_probe() selects firmware before it
> initializes dev_ctx_lock. VPU firmware setup registers the encoder watchdog
> callback during this selection. A watchdog timeout on the shared VPU
> queues reset work, which invokes the registered callbacks. If it runs
> before spin_lock_init(), the encoder callback takes the uninitialized lock.
> 
> [...]

Applied, thanks!

[1/1] media: mediatek: vcodec: Initialize context lock before firmware setup
      commit: 93370ecf52465e942df9199b06c5b283eed6b30f

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>
