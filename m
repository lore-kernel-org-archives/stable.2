Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063429;
	b=rr0AXEUGe3/VMq+aodInsEjMkkMMBDBBKyMqA0ajiNV06nUc3neDZyrF7RbrLNqmHdMH
	 4einsUfJN95AiBzqWc4osmbkUn+O7mD0ay2W+yHWzWy2B3MuOaCVM1x1aGBwwSd//wrb/
	 XT5O3s8aMwtT/+GZVl9beiyDCSl7tZNVnC7omBukoY7AeEbw0XuvGfJsdmVKH8+yCsxo3
	 xfW8fWA1v9lI39VjiP6LQrvfgH+0sGng6/jqYtxJNkc4fp6kYqLHdCzre74ZjwNFX3Jtx
	 je3NZcolVZwExn5mnBaCuQkPIvY+BNv4/P0QRZyPfkU14FpQ0Tk4BhRzIBeBGYP847Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063429;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pr7jBE97Ia0ZDEf015RpWg1d1nYTvHzCbOWpsVlGlL8=;
	b=uAnunxbiGfpc22K9fLCiy0HHDwt73oaiTEIjFqpOx/pfuCORxW0qGIavZbxMF4h3065+
	 S0/46rKSfzT2uv21LpVKQIQKfE5HAqAj7FNmlrbJP7i/CxGKNwzgjJWNT2b0zzXqRcH3I
	 fvIMe6vf7GdaZSfa2/h1LQbIg8i8EjATNqpU/sLpoqJUoS7QrjcLde795mxkTx1R4zmMe
	 jkhiaQjfF61xf//MWTo6xMhU3JoJzDuPOw/6YUQLtdws+vUAi9hr0jP7RGITJNwtOfC3S
	 yPuy4cSIdqJWZCvnCY2wfhHb/v0OXqrhhMF27hqoj4VTGxISQ9pllQRtNpl6z2mfx9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=lAcX7nMs;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16B31606A330;
	Mon, 30 Nov 2026 18:30:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16B31606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=lAcX7nMs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063426;
	bh=I2ZvzbNQ1AUbxhUolKoCgsj7D+pwPmnaxm6GcdlIncw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=lAcX7nMsVe5qwk3zvFErDIV/rfSLz5pJHARmbH/SIxkS62MA+F8CJYOO/2YPeTuJn
	 SVKUBFQGz9yZMZskIitWvmjyYM49drrkiIIE0eWBA84PrDEkff9Fc+XxjUNzY275A3
	 Aeo4NqNqwb9iAOw6Difc31DmOHiWHgV/1CCA2lxmSVM9QqC4s/ANY6GyPH8XIqORR/
	 7SWjccLWNDmWBwfsQhWWgwetyPF+Hb5Tcwbnc+kK3B9La2/OzR1bpSmqyLHyZOQaWN
	 0LCRYGjcFjsLvhEnf1VtrBpHoF7xWmlgUzfNVp1alFhvnISEi0Rv3/5J2rvh3yBbcl
	 HgIcdZ1g5ahug==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id EFA4117E0B36;
	Mon, 30 Nov 2026 19:30:24 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: nas.chung@chipsnmedia.com,
	jackson.lee@chipsnmedia.com,
	mchehab@kernel.org,
	hverkuil@kernel.org,
	heiko@sntech.de,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Brandon Brnich <b-brnich@ti.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	devarsht@ti.com,
	stable@vger.kernel.org
Subject: Re: [PATCH] media: chips-media: wave5: Account for sizeimage 0 case
Date: Mon, 30 Nov 2026 13:29:27 -0500
Message-ID: <179606297695.348956.3807904301438209645.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261019160003.2375198-1-b-brnich@ti.com>
References: <20261019160003.2375198-1-b-brnich@ti.com>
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


On Mon, 19 Oct 2026 11:00:03 -0500, Brandon Brnich wrote:
> V4L2 uAPI states that sizeimage can be set to 0 in struct
> v4l2_pix_format_mplane if client wants the driver to configure a proper
> sizeimage. If client leaves this field unset and configures an encode with
> high bitrate, low QP, or any other parameters resulting in high quality
> encode, then the driver-calculated bitstream buffer size (MIN_BS_SIZE) will
> be too small resulting in undetermined behavior.
> 
> [...]

Applied, thanks!

[1/1] media: chips-media: wave5: Account for sizeimage 0 case
      commit: d82b6e16ded96fed680eb0bf511891e3aee3bed5

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>
