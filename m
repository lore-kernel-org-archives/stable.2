Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.126.93.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796607462;
	b=W4Y10guTTGnSJwuyoUf35lPQAA/1EJbSK4Shyy7a1vrtxk0o/k+AE3zRYlXrD9msM3wl
	 VEfSqGsTarmYnudEYPvNA//+xVwEadNIjkKLG6JQGBBMe9wT+4RK5vs7H4sIDIjKLOcaw
	 8OwG3XYILUtzOSKGhNAG2GWh6C5/PQhjawXyd63MWoxgiUO/NdF7Q4t4vS85z3rLbGtzY
	 WmFXz7CiO1DhYIwt0kmu8xiDBN7U0svyA5KlsjdYcFZCe8M7H7kVuCIY0s/8zBm8guKk0
	 Jq1dGm9vlBRvBX0ZSDtqr/7RbMzKRKmJNWBVlkIlVIog3sB783JLPMbXgvOKR+f0l3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796607462;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=6lfgOQ0QhjD6TBri7qRxhaiAWv+H+tDYQL1LKF3dNYM=;
	b=DKDmBho7PMJ94MORou5dPduLOrQOMNwLB/x0fbXTdg3yvtZ8HGo8XwiPNWLj5D94E/DT
	 bh0p8HFZ9AOzpPrh5e7s/p6f9l11LSVaKsR1XPe7X27Ey4/0JgspWmJZVarue0ScxYFGV
	 uB2tFkNgoyJg5FuY+752XcJ3ZrqoEoskEUrugsi+w6FnEMC5vn081gRz19VN7UObrsRVL
	 Vtny4npmXZJ1pP2iIwDzHVolaJJ9HVpl2ccATibtEw/YnTWleyO+TTZhOKo6rgxFMDaUw
	 Hw5ZKjhHtLRG7f18MUNlGtZat0NopU3tYJca7XmmW3gACLRqsaUQ3j5I9gWJGrHBQPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=CJxf+Oj8;
	arc=none smtp.remote-ip=103.126.93.99
Received: from mail-m9399.xmail.ntesmail.com (mail-m9399.xmail.ntesmail.com [103.126.93.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A7A606A324;
	Mon,  7 Dec 2026 01:37:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41A7A606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=CJxf+Oj8
Received: from [172.16.12.90] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fe9fa295;
	Mon, 7 Dec 2026 09:37:31 +0800 (GMT+08:00)
Message-ID: <8b64b7ae-71db-4df8-9f1d-16321e762ae7@rock-chips.com>
Date: Mon, 7 Dec 2026 09:37:28 +0800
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
Subject: Re: [PATCH 1/5] drm/rockchip: lvds: Do not override the panel bridge
 funcs
To: matemolnar88@gmail.com
Cc: Sandy Huang <hjc@rock-chips.com>, =?UTF-8?Q?Heiko_St=C3=BCbner?=
 <heiko@sntech.de>, Andy Yan <andyshrk@163.com>,
 Damon Ding <damon.ding@rock-chips.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org, Albert Esteve <aesteve@redhat.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261206-rk3128-lvds-v1-0-09543f8e1e9f@gmail.com>
 <20261206-rk3128-lvds-v1-1-09543f8e1e9f@gmail.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <20261206-rk3128-lvds-v1-1-09543f8e1e9f@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa24e26203f03a7kunm8563840b41ed97
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGRkfVkgdQ0pDSh9CGBlIGFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=CJxf+Oj8DMqcG7x4IYBwJZk/BhS97XNeOn4GSDBFHZZuAN6koj72m+ilNFZsiGtGE4ePkINIPve4Z72D9x5UjjTwTl+Ad45l7YdNfkK4RWod0uF7GkNm8+sznrJmbpxQUXL3oDfpAgHjHAY28IsEcaq8HfelRLpb0y7/dLOfoZU=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=6lfgOQ0QhjD6TBri7qRxhaiAWv+H+tDYQL1LKF3dNYM=;
	h=date:mime-version:subject:message-id:from;

On 12/6/2026 11:08 AM, Molnár Máté via B4 Relay wrote:
> From: Molnár Máté <matemolnar88@gmail.com>
> 
> rockchip_lvds_bind() wraps the panel in a panel bridge and then replaces
> that bridge's funcs, ops and driver_private with its own, which only
> implement get_modes() through lvds->panel. Since commit b71a623598d3
> ("drm/panel: of_drm_find_panel() return a counted reference"), lvds->panel
> is cleared right after the panel bridge is created, so:
> 
>  - the panel bridge's own pre_enable/enable/disable/post_disable are
>    gone, and nothing calls the panel's prepare/enable any more;
>  - the drm_panel_prepare()/drm_panel_enable() calls left in the RK3288
>    and PX30 encoder hooks now get a NULL panel and do nothing.
> 
> The panel supply is never enabled and the panel stays dark. On an RK3126
> board with a panel-lvds panel, vcc_lcd is switched off by the regulator
> core's unused-regulator cleanup while the CRTC is active.
> 
> The panel bridge already provides modes, atomic state handling and the
> panel power sequence, so drop the override and the now unused
> rockchip_lvds_bridge_funcs.
> 
> Fixes: b71a623598d3 ("drm/panel: of_drm_find_panel() return a counted reference")
> Cc: stable@vger.kernel.org
> Signed-off-by: Molnár Máté <matemolnar88@gmail.com>
> ---
>  drivers/gpu/drm/rockchip/rockchip_lvds.c | 26 --------------------------
>  1 file changed, 26 deletions(-)
> 
> diff --git a/drivers/gpu/drm/rockchip/rockchip_lvds.c b/drivers/gpu/drm/rockchip/rockchip_lvds.c
> index 6b51fab44..231258974 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_lvds.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_lvds.c
> @@ -60,11 +60,6 @@ struct rockchip_lvds {
>  	struct dev_pin_info *pins;
>  };
>  
> -static inline struct rockchip_lvds *brige_to_lvds(struct drm_bridge *bridge)
> -{
> -	return (struct rockchip_lvds *)bridge->driver_private;
> -}
> -
>  static inline struct rockchip_lvds *encoder_to_lvds(struct drm_encoder *encoder)
>  {
>  	struct rockchip_encoder *rkencoder = to_rockchip_encoder(encoder);
> @@ -105,23 +100,6 @@ static inline int rockchip_lvds_name_to_output(const char *s)
>  	return -EINVAL;
>  }
>  
> -static int
> -rockchip_lvds_bridge_get_modes(struct drm_bridge *bridge, struct drm_connector *connector)
> -{
> -	struct rockchip_lvds *lvds = brige_to_lvds(bridge);
> -	struct drm_panel *panel = lvds->panel;
> -
> -	return drm_panel_get_modes(panel, connector);
> -}
> -
> -static const
> -struct drm_bridge_funcs rockchip_lvds_bridge_funcs = {
> -	.atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
> -	.atomic_destroy_state = drm_atomic_helper_bridge_destroy_state,
> -	.atomic_create_state = drm_atomic_helper_bridge_create_state,
> -	.get_modes = rockchip_lvds_bridge_get_modes,
> -};
> -
>  static int
>  rockchip_lvds_encoder_atomic_check(struct drm_encoder *encoder,
>  				   struct drm_crtc_state *crtc_state,
> @@ -618,10 +596,6 @@ static int rockchip_lvds_bind(struct device *dev, struct device *master,
>  	}
>  
>  	if (lvds->bridge) {
> -		lvds->bridge->driver_private = lvds;
> -		lvds->bridge->ops = DRM_BRIDGE_OP_MODES;
> -		lvds->bridge->funcs = &rockchip_lvds_bridge_funcs;
> -
>  		ret = drm_bridge_attach(encoder, lvds->bridge, NULL, DRM_BRIDGE_ATTACH_NO_CONNECTOR);
>  		if (ret)
>  			goto err_free_bridge;
> 

Reviewed-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>

-- 
Best, 
Chaoyi

