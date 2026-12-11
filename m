Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797019502;
	b=pG6GmUMFYeK8aK9wmciZ+YMHsZsHfLmLh+xu2HzyEIjn7DfW+jRncgpXsFSXnILR5lrQ
	 ovtADfrcTbJOKz2Qt5u6cmyN0N/U7Z1zcKnivJGdM5bPG2YBuNSINiSVTGt/og6L7EJJO
	 HhC8Fvarf0VcadVsrucPQsUQtriizvO/6n7ngJr85pFmUNb5wXYnQ8ESFK5QBx9/unko9
	 NLA0BWMSBFhfT2flKh2/rO4KMa/as/OPwcKbHYIRb+7dLRsLAzEW4ZB04eDNFtvL/lZvD
	 p7zvDN9jBDxhuILO5O3N1Dml7w11Tku/AD4T4zTt32R3jO3p1I2Fdu0zmBaWvXZQm2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019502;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=X9YU6v2PKPx68uLf4XM8zBApYza3rKaoQ/PMOLTg7uQ=;
	b=cwQpjPf+FTGzJV9FxnajX8NXLjv0e69ljLZ5LINwO61RVeM6Sy6vVEek4cW+FWypqhYY
	 hQTiak1vNIJquve1FSb6NJSic1FnVNEEzsE5TtdsGEF2ZjuIfs6JlGEAn/O9BcpLVafZN
	 Bo2R7O3u3d5qkIXAZ/ucsIIW/VO1+nwgPpOJdIHuw0pT3B5tq6RFt1nq2n7F69jEQmO/M
	 U6s4WB6r3ATl7mMpikMgiSQAQUuY3efXNA1fR8s3fCfayDfsvOWrtLL4g9zH40vfzFWHK
	 QRrozBHPppyJzr5ODMxumMcpXQ0rVg9/f5rw0DYj843pYAgMJUh+NnBr/0pq/8MvxUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ON5VzySj;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F098606A31A;
	Fri, 11 Dec 2026 20:05:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F098606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ON5VzySj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797019499;
	bh=/KKfuLVbim28o13SKyAGbHVBGfRChs+Ni0JX3O6cAl0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ON5VzySjO8hSoOwHb5QYNYJiLkB0ybUYXDf8VGrLvWGweRUDT0xjZr++XsRCbYSX7
	 FilKEvaId+LJMDeldwXS9ZVHNI1mYtv5VK2q3uLhk3qcBHpkm62YpXX/QIZE9zdCEj
	 98bHN69YjLwirsRheox/nWMn0pywJUezh0k7DP5Sz8oXo4YC7YtgUAaMHUkHYvLrZf
	 Gfst+lFhT4FM+QJMm6MfjmOCTbhbpveq7QHtSPiSQVMBiE22vWShlfzEPLHd5fUMK7
	 qU2scUin5JrSuR/1dclaY4la5cvrpp9HxM4le8wvK2DocepOnhKcYA6r/IYkdwlsVg
	 VcGPPFopo8T9g==
Received: from [100.64.0.241] (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id E7A2E17E0223;
	Fri, 11 Dec 2026 21:04:58 +0100 (CET)
Message-ID: <2d87b070-a640-49b1-8fd4-dbc575c45eb0@collabora.com>
Date: Fri, 11 Dec 2026 22:04:58 +0200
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
Subject: Re: [PATCH] drm/bridge: synopsys: dw-hdmi-qp: set up DDC before the
 shared IRQ
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>, dri-devel@lists.freedesktop.org
Cc: Sandy Huang <hjc@rock-chips.com>, =?UTF-8?Q?Heiko_St=C3=BCbner?=
 <heiko@sntech.de>, Andy Yan <andyshrk@163.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <5C81731F-C3C5-4F56-AB41-DE5F51C0F18A@stu.pku.edu.cn>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <5C81731F-C3C5-4F56-AB41-DE5F51C0F18A@stu.pku.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 2:25 PM, Yuanfu Xie wrote:
> dw_hdmi_qp_i2c_adapter() adds the DDC adapter before it stores the
> driver data: devm_i2c_add_adapter() is at
> drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c:524 and hdmi->i2c = i2c at

Please drop redundant/useless information from the commit messages.  The path is
already obvious from the diff itself, while the line numbers are not relevant at
all, as the code is evolving by a large margin.

> :531 (master 292ac9b693fa).  devm_i2c_add_adapter() registers the
> adapter with the i2c core and sysfs before it returns, so a transfer can
> reach dw_hdmi_qp_i2c_xfer() while hdmi->i2c is still NULL.  The same
> window covers the interrupt path: dw_hdmi_qp_bind() requests
> dw_hdmi_qp_main_hardirq() with IRQF_SHARED at :1143 but does not create
> the adapter until :1176, and the handler loads hdmi->i2c (:1052) and
> stores i2c->stat (:1057) on every interrupt on the shared line.
> 
> An i2c transfer in that window runs dw_hdmi_qp_i2c_xfer() with hdmi->i2c
> NULL: it loads the pointer (:423) and locks &i2c->lock (:445), a read
> through the NULL pointer, and the transfer task dies in the Oops.  Trace
> from a v7.3 KASAN test kernel with an unmodified dw_hdmi_qp module built
> out of tree; the transfer came from a second CPU while the bind thread
> was held for 1.5 s right after i2c_register_adapter() by a kretprobe
> test module:
> 
>  BUG: KASAN: null-ptr-deref in __mutex_lock+0x109/0x1500
>  Read of size 8 at addr 00000000000007b0 by task dwqp_trig/79
>  CPU: 1 UID: 0 PID: 79 Comm: dwqp_trig Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
>  Call Trace:
>   <TASK>
>   __mutex_lock+0x109/0x1500
>   dw_hdmi_qp_i2c_xfer+0x1a9/0x9c0 [dw_hdmi_qp]
>   __i2c_transfer+0x268/0xcd0
>   i2c_transfer+0xcf/0x160
>   dwqp_trig_fn+0xf4/0x150 [dwqp_trig]
>   kthread+0x1dc/0x220
>   ret_from_fork+0x3ca/0x530
>   ret_from_fork_asm+0x1a/0x30
>   </TASK>
>  BUG: kernel NULL pointer dereference, address: 00000000000007b0
>  Oops: Oops: 0000 [#1] SMP KASAN NOPTI

I don't think there's any value in providing stack traces for instrumented code,
at least not in the commit description.  dwqp_trig_fn() is not part of the
mainline kernel, this is presumably coming from your test module.

Also, DDC traffic from DRM itself cannot happen before the bind completes, since
the bridge connector gets initialized only afterwards in the platform driver
(see dw_hdmi_qp_rockchip_bind()).  The only remaining path is userspace via
i2c-dev within a tiny window, so this is hardening rather than a real-world fix.

> 0x7b0 is the address of the lock-magic word: &i2c->lock sits at offset
> 0x758, right after the embedded i2c_adapter (its size is in R12 in the
> Oops), and the magic check reads 0x58 bytes into the mutex.  On a kernel
> without KASAN the same lock operation faults in __mutex_lock() and the
> transfer task is killed by the Oops.
> 
> Set hdmi->i2c before the adapter is added and clear it again in the
> failure path of devm_i2c_add_adapter().  Create the DDC adapter before
> dw_hdmi_qp_bind() requests the shared interrupt, so that neither a
> transfer nor the hardirq handler can run against a half-set-up adapter;
> the error handling of the moved call is unchanged.
> 
> Fixes: 5bd0d8e687bf ("drm/bridge: synopsys: Add DW HDMI QP TX Controller support library")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c | 13 ++++++++-----
>  1 file changed, 8 insertions(+), 5 deletions(-)
> 
> Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
> dw_hdmi_qp module built out of tree from unmodified v7.3 source (the
> test kernel does not build this driver): an i2c transfer to the adapter
> from a second CPU while the bind thread was held for 1.5 s right after
> i2c_register_adapter() by a kretprobe test module produced the report
> above in 3/3 runs.  With this patch applied the same test gave no report
> in 1/1 run and the adapter registered normally once the bind continued;
> the negative-control module was built from an earlier copy of this patch
> whose only difference is two explanatory comments.  checkpatch --strict
> is clean.  The bind order is the same on master 292ac9b693fa, where the
> patch applies.
> 
> A reproducer is available privately on request.
> 
> diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> index cfd1b18c06e6..8242b8096a7c 100644
> --- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> +++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> @@ -734,14 +734,16 @@ static struct i2c_adapter
>  
>  	i2c_set_adapdata(adap, hdmi);
>  
> +	hdmi->i2c = i2c;
> +
>  	ret = devm_i2c_add_adapter(hdmi->dev, adap);
>  	if (ret) {
>  		dev_warn(hdmi->dev, "cannot add %s I2C adapter\n", adap->name);
> +		hdmi->i2c = NULL;
>  		devm_kfree(hdmi->dev, i2c);
>  		return ERR_PTR(ret);
>  	}
>  
> -	hdmi->i2c = i2c;
>  	dev_info(hdmi->dev, "registered %s I2C bus driver\n", adap->name);
>  
>  	return adap;
> @@ -1311,6 +1313,11 @@ struct dw_hdmi_qp *dw_hdmi_qp_bind(struct
>  	dw_hdmi_qp_init_hw(hdmi);
>  
>  	hdmi->main_irq = plat_data->main_irq;
> +
> +	hdmi->bridge.ddc = dw_hdmi_qp_i2c_adapter(hdmi);
> +	if (IS_ERR(hdmi->bridge.ddc))
> +		return ERR_CAST(hdmi->bridge.ddc);
> +
>  	ret = devm_request_threaded_irq(dev, plat_data->main_irq,
>  					dw_hdmi_qp_main_hardirq, NULL,
>  					IRQF_SHARED, dev_name(dev), hdmi);

This is potentially introducing additional issues (see Sashiko's report), i.e.
the adapter is now live without an IRQ handler both at bind and unbind time.

Cristian
