Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874187;
	b=UCLsXikTcaqqNkDJwMJc4cPrXzOP20mdNVQZzTekXmFevFObuTJfWWvQzNQ5DarLMXCA
	 3OLkCvzvN/GkMULHBNQi78SyR+08eb1FCQGuV5g3+xW6Bsuoje22WDwaqmmdpiJmsXECn
	 LvI/nYzAk+0L7FAvrmMEsnCVFUdDyaiqjzxyoAJ6S3QJHoW6fB63xXhgnhZ0PZDKP8YHE
	 1XvQrE3bDWYuQ96ogfPmnBC8Hnjuhyp4OQtIi8F4x/lDeogT8s7akt8KP5SST2KxzuJi0
	 v6CavlG9PO/RmUKNqZtwAZ3pSFaErkPFJF65+kqyr/GHC8VGBf1QWKQQ4K/ZjS8tz9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874187;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ddAngysM1Jk6rKmC8UD20gc4WF9Aqt3tPDpuPLuaC5E=;
	b=uQNx+3pe5G4K6jEBIK8RBqdxrXD86TCi5TgtSYGcvUGF9i4wlFwRkfCVL6q+4XjRUsiT
	 0oPXnUGVWP7QtweqB2C64K5Q1kenxMwlv0Qv7Vj8+F8FGkD+PXzUa6QAqh4fy1sZKZ063
	 pz8dp7AbG1OEWw24tS/iOW3vpyDPiYnB7J6/8/j5nUC5r3wF7p6118W5LldAIkfrygGIm
	 WsO0AM9t8Qz2J18gifo57ObbN2yDGY6TXSdY1azLEP2YxIGtu69tRNhmbXbiQJdWtkaXb
	 scRzGGiOWt5/3J9s4UY/RyLpV3xcQ3qiIM8gxdK3yPTqUiHu2xmlURnzvqIuuWJgC0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=qQwrIAYF;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE1460F274E;
	Mon, 21 Dec 2026 17:29:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CE1460F274E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=qQwrIAYF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797874185;
	bh=7FOPNAqFWLO9abrJWSb3g+s+duvWklH5IY0+dgGs4ts=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=qQwrIAYF7AsNfFH9ZItaip6asgIJe2eEMVfTNVeqUhkE0IMFZFWmn6DjRAfO1vt8F
	 Z/dJyKfq8vcgs5wUJuu65x3VpWm22cf2eK8o6jaLRdts1zQH/ww5FGCGAWViV3ud0T
	 LlYPkPRw0shifEBEJxY99Kk/hDfhWisrJrjuFOYiOiSpB/KbMLSbGfbjNd7rRp3khP
	 T8pykWzq3Sa9S1AHCslkH2U1bwZKBGKcy9SvqT+ZM7hOHkmkSqBsS3rv3j09xe9L/r
	 APT+Z1LleJoCg1xDNV2JmgXJsO8f3qsoQDuNYuGE5qvODCJz3kre7seU3AwXwu0evo
	 XCvvh93p+hK4A==
Received: from [100.64.0.241] (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 3744A17E0311;
	Mon, 21 Dec 2026 18:29:45 +0100 (CET)
Message-ID: <e1d59162-0f6f-41b7-8d83-b828e4ef5e6c@collabora.com>
Date: Mon, 21 Dec 2026 19:29:44 +0200
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] drm/display: hdmi-state-helper: Reject scrambled
 rates without sink SCDC
To: Alexey Charkov <alchark@flipper.net>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261221-hdmi-scdc-max-rate-v1-0-d0c2a13cb690@flipper.net>
 <20261221-hdmi-scdc-max-rate-v1-1-d0c2a13cb690@flipper.net>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <20261221-hdmi-scdc-max-rate-v1-1-d0c2a13cb690@flipper.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/21/26 12:50 PM, Alexey Charkov wrote:
> Above 340MHz the TMDS link must be scrambled, and the sink is told to
> expect that over SCDC. Some sinks advertise a Max_TMDS_Character_Rate
> above 340MHz in their HF-VSDB while leaving SCDC_Present clear, e.g. the
> Acer V277U, which claims 600MHz. Such a rate then passes the atomic
> check, and only drm_connector_hdmi_enable_scrambling() notices the sink
> doesn't advertise scrambling, failing with -EINVAL at enable time. The
> source carries on unscrambled and the sink shows a black screen: on the
> V277U this hits its preferred 2560x1440@75Hz mode at 10 bpc (371MHz).
> 
> Treat rates above 340MHz as too high for sinks without SCDC scrambling,
> so that mode validation prunes them and the output format selection
> falls back to a lower bpc that fits.
> 
> Fixes: 23eef7a1c5f3 ("drm/display: hdmi-state-helper: Set HDMI scrambling requirement")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/all/20260901193938.547E11F000E9@smtp.kernel.org/
> Signed-off-by: Alexey Charkov <alchark@flipper.net>

Reviewed-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
