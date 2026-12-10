Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939640;
	b=rdJxQA2J+Pw19yY8KeLUkgkMAiu4FlIG01nU0E1l/hrqXVcy+6jLVePmF6KGUswayW/X
	 8WIJ6Lew7k2ewka0Wxvlgr3L9NcoYvjrSmblxjo2zSUnqPHR336ywFvwy+6K5VAL3cT+p
	 75Ej8yZTlJsdIjb/DFfnnl9ckt7JBmSclFK7IVf5VBTyFM6gOvl80pICaYuZcYRgK/k3E
	 WZqqIYK53Bq7enxtfp1WnBOUDGSi6z0PAfX3/BZKMmNQR7YysZfRU36bAKI/TTdE5MKkH
	 WJWylbrZX/7a3ZhjEOm243G0B687bjGLkxxVAzkHZo4XH87wMNqHBK2aWuEE4noWVeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939640;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=FtRl3Kx7AIA72O60AqhUhWXm4p+kaLBuhBL/vZTvdkk=;
	b=KciugRfaJ5jLdAa0F45z+wi7Qvp8dJXlMJRsCa7/WwGhkpsN55blMP57tPwRF/q1kb3A
	 LAUU3BHdJZpjXIW/fsOcumGpdk1FxdhxB9aExcb3iwUaRKesbxPsda8NAuVt93G4cMEgL
	 I1jAzpzlmjoSX/U/N7H4gaAvRxOvPptgBELuMIZIcypDUqAauQvaBGRnR0tPa39ieZsWG
	 HwGewufQSMadBavyLU4EY9Ms7b/Idvf0VuqKTmfUYWdwYmBKA1kIgjKDmKMbeTJxceQZx
	 MpMre0FTBzCugycIulrsywf88yQ1qhel2iGJadLnx3zhvwDPkPskMEwykWTEO7m0ebg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=lLmybx9M;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16667606A31A;
	Thu, 10 Dec 2026 21:53:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16667606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=lLmybx9M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796939632;
	bh=HlDUXqTe/yO2neGByDiV5ZhpgWaEGMdjlw6BgI/zico=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=lLmybx9MFPscZObPxURtBAQfAM7Kbi6XG2uYhOI7w9ZCW3EZ6chO6CaivgvS1FW/+
	 biZNxz2qeygFv1fd4xhHCBISl/i75QK1IrJ0F1k2wlyzRdfArYfLhrTQQj99w4nXb0
	 7lmcnUagQaji4rmdE7Yfxk4HsEW5IssFdSBzpSen3ihmfygbD60eSsXwzu+tCXUvxd
	 wJIMoTKFVt1sb3rcn6vUj9kaIFqaKgo1dh4I/Zi2cmdfZQsCHcvy/ePTLIlkWvWqwY
	 VQHz5wevm6kxJvDiUUhVsbUe/eRjasZufUMJeJ3N0F49T5seWpfDIRJHCAZvoZbcXe
	 x1u5fvaIFifGA==
Received: from [100.64.0.241] (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 36A0317E0183;
	Thu, 10 Dec 2026 22:53:51 +0100 (CET)
Message-ID: <d6313f5c-5e5c-4194-9f1c-4590fa2106a1@collabora.com>
Date: Thu, 10 Dec 2026 23:53:50 +0200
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
Subject: Re: [PATCH v8] drm/bridge: dw-hdmi-qp: serialize HDMI audio callbacks
 with PHY enable/disable
To: Frank Zhang <rmxpzlb@gmail.com>, hjc@rock-chips.com, heiko@sntech.de,
 andyshrk@163.com, andrzej.hajda@intel.com, neil.armstrong@linaro.org,
 rfoss@kernel.org, Laurent.pinchart@ideasonboard.com, jonas@kwiboo.se,
 luca.ceresoli@bootlin.com, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
 royalnet026@gmail.com, me@timsurber.de
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 linux-rockchip@lists.infradead.org, stable@vger.kernel.org
References: <20261207102634.179537-1-rmxpzlb@gmail.com>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <20261207102634.179537-1-rmxpzlb@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 12:26 PM, Frank Zhang wrote:
> The following panic was observed during system reboot, it can also be
> triggered by the following sequences:
> 
> - Disable the HDMI drm display, open and close the HDMI PCM device.
> - Enable the HDMI drm display and start audio stream on the HDMI PCM
>   device, then switch the HDMI drm display to disable, stop and close
>   audio stream.

I don't think the first trigger case is valid anymore, at least I wasn't able to
reproduce since fd0141d1a8a2 ("drm/bridge: synopsys: Add audio support for
dw-hdmi-qp").  Please confirm and drop it from the list.

[...]

> Use `tmds_char_rate` as PHY state indicator, and use mutex lock to
> serialize PHY state transitions with HDMI audio callbacks, ensuring
> registers are only accessed while the PHY is enabled.
> 
> Fixes: fd0141d1a8a2 ("drm/bridge: synopsys: Add audio support for dw-hdmi-qp")

Backporting is not possible without picking the dependent commit, so maybe add

Depends-on: 247695b19afc ("drm/bridge: dw-hdmi-qp: Return -EOPNOTSUPP in HDMI audio functions")

Note this is not an official kernel trailer, though it has been used occasionally
for quite some time.

Probably a better alternative would be to append the info to the Cc line:

Cc: stable@vger.kernel.org # 247695b19afc ("drm/bridge: dw-hdmi-qp: Return -EOPNOTSUPP in HDMI audio functions")

Also drop the empty lines between the trailers.

> Cc: stable@vger.kernel.org
> 
> Tested-by: Igor Paunovic <royalnet026@gmail.com> # Orange Pi 5 Plus (RK3588)
> Tested-by: Tim Surber <me@timsurber.de> # FriendlyElec CM3588 NAS (RK3588)

Normally you should consider removing previous T-b/R-b tags when non-trivial
changes were implied.  Also, when doing this, document it in the changelog and
request a new round of testing/reviews.

The code changes LGTM - there are still a few nitpicks below.  With all those
addressed, you may add:

Reviewed-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

I was able to verify this using the 2nd reproducer, hence:

Tested-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com> # Radxa ROCK 5B (RK3588)

[...]

> @@ -82,7 +82,10 @@ struct dw_hdmi_qp {
>  	struct regmap *regm;
>  	int main_irq;
>  
> -	/* Guards curr_conn between atomic hooks and HPD notify readers */
> +	/*
> +	 * Guards curr_conn between atomic hooks and HPD notify readers
> +	 * Guards tmds_char_rate between atomic enable/disable and audio callbacks
> +	 */

Please make it a single sentence, e.g.:

    /*
     * Guards curr_conn and tmds_char_rate, which are updated by the atomic
     * hooks and read from the HPD notify and HDMI audio paths.
     */

>  	struct mutex mutex;
>  	struct drm_connector *curr_conn;
>  	unsigned long tmds_char_rate;

[...]

> @@ -578,12 +583,13 @@ static void dw_hdmi_qp_bridge_atomic_enable(struct drm_bridge *bridge,
>  		dev_dbg(hdmi->dev, "%s mode=DVI\n", __func__);
>  	}
>  
> -	drm_connector_get(connector);
> -	scoped_guard(mutex, &hdmi->mutex)
> -		hdmi->curr_conn = connector;
> -
>  	hdmi->phy.ops->init(hdmi, hdmi->phy.data);
>  
> +	drm_connector_get(connector);
> +	scoped_guard(mutex, &hdmi->mutex) {
> +		hdmi->curr_conn = connector;
> +		hdmi->tmds_char_rate = (op_mode ? 0 : conn_state->hdmi.tmds_char_rate);

hdmi->tmds_char_rate is expected to be 0 here, so this would make it a bit more
readable:

    if (!op_mode)
        hdmi->tmds_char_rate = conn_state->hdmi.tmds_char_rate;

> +	}

Insert a new line here.

>  	dw_hdmi_qp_mod(hdmi, HDCP2_BYPASS, HDCP2_BYPASS, HDCP2LOGIC_CONFIG0);
>  	dw_hdmi_qp_mod(hdmi, op_mode, OPMODE_DVI, LINK_CONFIG0);

Cristian
