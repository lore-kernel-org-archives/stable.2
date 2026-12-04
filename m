Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404533;
	b=qjbp3Lo81qAVXGNm9DiGc3qj6b6JJp8F8gT1sA5iTYSjHKKG/M26CSblyi0n525q9dmm
	 mFCc+ZLckSzmy9iYDdRiYmzpPXgF0FRQYsB7AEerjTffOQeeF0ta8blEZ5SUBkFKhKTtf
	 tFIVunI9dhWUn4UMSmeLPeCaQp+uK7X90TvyO/JkjmY0gmJcD0oS5xZtIL4NyjMuzMUXw
	 YQkooQF1qFyKc5+HLlOyQFFJ3+iWxpCoaDsZXr84w4oztX+pjpvnj40tdI5GWJXSAjtVN
	 Wc2lrOr4AbrdGSJ59q95dcfBrJL61PLgTMQhDgr4yrD01z4W4jSxwF3HaU9SqxZcamA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404533;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=+kQF5O5T7itYaenvWhzTw/RvsnghCDKRW4W15i6+7qM=;
	b=gBPYHStPE0842zeEmHRgr5y+SsBO4XNTissr/OUB9238sn88izjVJghuTLn3T3Jmq58P
	 eaaXDdArt+H28MO0EAizCabHl6ipqaEcfNjAGiY153pMS68OaGdQrLFoVxZr/M1Sh6ho6
	 ln8rKcvoDI0NTQH1QRyiIvfO20DW1HaSzK3eR5Pxim2lbEWcVqG7bYmkWI5/KjTa8ukvi
	 FsgJ5FFPw4hwUWXZ40EfWEhnn/OYIumDh4gZN9LI5fqHaOwoAu0veQOwJhAoMEDq4nTfw
	 kCynbrp/W6iAYbvSRRj44sPmyovYiigpnuSRMIGzDadextflRN2mKK1wPEzvt0H2t6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=GuFIZBGz;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=grEELZaS;
	arc=none smtp.remote-ip=103.168.172.153
Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B794606A333
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 17:15:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B794606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=GuFIZBGz;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=grEELZaS
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 2DAE51400194
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 12:15:31 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Fri, 04 Dec 2026 12:15:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796404531;
	 x=1796490931; bh=+kQF5O5T7itYaenvWhzTw/RvsnghCDKRW4W15i6+7qM=; b=
	GuFIZBGzOs8mONZx1wWrHFnklTJe+0qM+ms4XDu2rbmtghQXAvuZP+tZ4Dy1/UBH
	gRiHFSlbjr4wUIngMPVdow8EPhA3pvmRPkq6E98RFAJ4REtZVDP16cNC5LNmFZJK
	nutdL66S3GQ/QbvWGxty607n6Yefu2+FqRerzEE6F/71OzwYzoOg8ngtmCbU2Ss5
	giMxQqsaBtk0DulOiBgQ0P0Khai6taR3db9Bgf3/335Z8RATQ31VEIXrDUW4NS97
	ZqkhDp6FExYhHeDXNn0LKDdkv/Sucn/+pEcRDbv02V0XW864xAbGDEyLJLFGxZzl
	jcvageZYbyaj5XNaIYPNjg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796404531; x=
	1796490931; bh=+kQF5O5T7itYaenvWhzTw/RvsnghCDKRW4W15i6+7qM=; b=g
	rEELZaS7i9iyhvexuvhiCOUy/CC40e6wkzahWxtFwnQ1rtmgE0SuyhUgZ1f8k0bS
	wJ3aR2/bA/L83sAR379ZAtoRcsV1nKYtz107UMJWOY/MEnVV/3dzzdU/HPs9icd4
	n5khYXAGbM4wjXHvQ1jSH4KdpUqqqyBjRWjp2yMwvlAn+frotpfRYduOqHXgoNxm
	dUfLwKEr1IYveIFxiQe6hnxd5xPUnK3waLvacE0T3LFwEzn7UTytA6PL22Lnln3K
	d/dMRdb4YML4IbIWn1JEhprA/hVH46UFRovZoPax10D4qpbnxto+zjlEIUeu2R/K
	F1K+Vho3lLN2lwcgO9PCA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796404531; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:r6DBHc/4Q97hFoZvPsxKbVPuGpa0gridg1g3/Zva/H+Vauh
	urk+TyOqrTV/5+PKG0Ik4fNUfs6POTPEO3BNlmL6uBX6HeJv2fuoFRo6XEGypLD/
	WfDd8LdGAJxuTopHvrTCrVXNQkrTyV2UmFnIfz5iZjUoqSJKW/cMNa453mCET4u1
	l+h0FfXRhuIina44zyP8NxgIpUziNseDWMBSKm89aeAwri9JyO+YYxdDMN3LOGeI
	19NnDVOwhPypmt/o9agKSsvLxe6rPMN6W1cFeq1YMY2BBF1AdUOvwklM6rQZRxgE
	UCwXaSSWlHlkZuKMe7emPnxKDHDERPIZDr7hJ7w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:wVOFgu5v6/0fhpe50zb6OMLHmSiVD53jjMcMCUz8UJs=:lbSNyTGONmCxhBaCXaKhwtsmbzo5bHLqBCg6LRVyEas=;
X-ME-Sender: <xms:MvUSa8I42ffGbg5ZFIyKXk85ENTKaiq-ZQBWiRqSpsX9rRl6JLaAKg>
    <xme:MvUSa_1pGd2JlQNA9dyrw8ydl46ibgpiqigDRZzahFWzkDrd3B4iRoTwT-x8mPdTP
    uFYWc0Q1vrMapzGgjSli8-nQ8AX_Wa8rsg-ijjNrBteXM9c5PESXKZr>
X-ME-Received: <xmr:MvUSa1W8vtssUBTfxxujYAubCoQ0uuyNbTHaQpNqQ8NbKH0w_qyQK85AUg5OD2Adda0TNcxBsepFraSbPqepDFQAvXU4fVE>
X-ME-Proxy-Cause: dmFkZTFIPUPABZqaMzWqpa4iFJNIiL1+AutjLuBa8GQu1Bcri6SbAKDFmp0R/kmI6v5/t4
    4A4GIWAYdYfXuT9eFBnohotCcARJR1n3qGCMcJSekLiJXDlBfgigz3WKAlK4AiPns7Ttn4
    WN5wyCT3avhOaMVncMOLJQr7gbzHXamnaPQIh0uslwR2MIBhpsyJuEF7EGXB/7uI/ihFsK
    r0KO8JvGyy8hXReYqmJ/1UUve45jItMdd8Ec82Rk4s1QU4rFqKFFiOaJQhZxERjoysSJqZ
    Fsfva8obpg6PNYHgqp559/PZ1ds8XKKjjdC9ubTX/cvTg6YsVHlxUx28qARCCyn/z5J5Uf
    rhe5Q/PL3zLvb5KDl2j48CydoEfV/k/sJZX5WGAGOhFr2jEqWmZR9hxoaoJBtUkOFu7Z/4
    i4lkNx31RSDApwGQfoFSAQMsjyabXMNlYrdEndaya9+x8nrmDL46Eulg6Y2FVc/m77IJBX
    A/UlF1trnx7sxHIdEZr4HiLcpSZAmyf5ORoYXmQNPD1Baxc31fWL9CrLoNyqhLgbPLQm29
    0uCwMaTYENS6e0E54Swi1zM5cid1d1dr9AxCxePKK64PZHzCP9OrzocFlld4A+9Z6xJMZZ
    DWi9XqYg/48Vejh1YYtdKIeaW912YH4XZKFJJDJTW6K4OXrh6cngh3fOxJ+w
X-ME-Proxy: <xmx:MvUSa6zVRnJAXJVLBgA10CQSpA651Idc3fqQ_BVOlFFSFnUVpawcrw>
    <xmx:MvUSa0wKHI5JE3KzQmMWbWZV98HYR5aM3eBoZkvK62ZwDFmezL8NKQ>
    <xmx:MvUSa33pXrfb6a1n1blU1urAGt9OyNaswP5JiMQeIdJea5yayI6TjA>
    <xmx:MvUSa6pL5-CxIzIHNaCJOO4W5WQEMCSIQ6GXvOsL8gTb-eMBthFLxA>
    <xmx:M_USa9M1Wpkn51oC5-MBngeWDPjG2WXhNnd3iXRsIKKL7s8Dfy2J9bwQ>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 12:15:30 -0500 (EST)
Date: Fri, 4 Dec 2026 18:15:28 +0100
From: Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
To: Lee Jones <lee@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	Yaohan Li <shunsheng1218@gmail.com>
Subject: Re: [PATCH 06/10] thermal/drivers/rcar: Free IRQs before cancelling
 delayed work on remove
Message-ID: <20261204171528.GA3999746@ragnatech.se>
References: <20261203195529.3063246-1-lee@kernel.org>
 <20261203195529.3063246-7-lee@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261203195529.3063246-7-lee@kernel.org>

Hi Lee,

Thanks for your work.

On 2026-12-03 19:54:17 +0000, Lee Jones wrote:
> rcar_thermal_probe() requests shared IRQs via devm_request_irq(), so
> rcar_thermal_irq() remains active during rcar_thermal_remove() until
> devres teardown runs after the remove callback returns.  Because
> rcar_thermal_irq() drops common->lock before queueing priv->work, an
> in-flight interrupt can re-queue the delayed work after
> cancel_delayed_work_sync() has returned, triggering a use-after-free
> after devres frees priv.
> 
> Record the requested IRQ numbers in struct rcar_thermal_common and
> explicitly release them with devm_free_irq() in rcar_thermal_remove()
> before cancelling delayed work, disabling hardware interrupts, and
> dropping runtime PM.
> 
> Fixes: e0a5172e9eec ("thermal: rcar: add interrupt support")
> Closes: https://sashiko.dev/#/bug/linux-45588606-8892-47eb-8398-6b410ae17278
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/thermal/renesas/rcar_thermal.c | 18 +++++++++++++++++-
>  1 file changed, 17 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/thermal/renesas/rcar_thermal.c b/drivers/thermal/renesas/rcar_thermal.c
> index af6d09a75bb6..3e02b16084b4 100644
> --- a/drivers/thermal/renesas/rcar_thermal.c
> +++ b/drivers/thermal/renesas/rcar_thermal.c
> @@ -39,11 +39,15 @@
>  /* THSSR */
>  #define CTEMP	0x3f
>  
> +#define RCAR_THERMAL_MAX_IRQS	2
> +
>  struct rcar_thermal_common {
>  	void __iomem *base;
>  	struct device *dev;
>  	struct list_head head;
>  	spinlock_t lock;
> +	int irqs[RCAR_THERMAL_MAX_IRQS];
> +	unsigned int nirqs;
>  };
>  
>  struct rcar_thermal_chip {
> @@ -377,9 +381,15 @@ static void rcar_thermal_remove(struct platform_device *pdev)
>  	struct device *dev = &pdev->dev;
>  	struct rcar_thermal_priv *priv;

Would not a call to disable_delayed_work_sync() here complete/cancel any 
in-flight top-half of the interrupt handler and prevent any new ones 
from being scheduled?

Then calling rcar_thermal_irq_disable() would prevent any new bottom 
half interrupts and we could led devres clean up?

There is some work in progress for this issue already [1], but I'm not 
sure Yaohan was planing to continue it as he had no hardware to test on.  
Adding him to CC.

1.  https://lore.kernel.org/linux-renesas-soc/20261118072321.1259639-1-shunsheng1218@gmail.com/

>  
> -	rcar_thermal_for_each_priv(priv, common) {
> +	rcar_thermal_for_each_priv(priv, common)
>  		rcar_thermal_irq_disable(priv);
> +
> +	for (unsigned int i = 0; i < common->nirqs; i++)
> +		devm_free_irq(dev, common->irqs[i], common);
> +
> +	rcar_thermal_for_each_priv(priv, common) {
>  		cancel_delayed_work_sync(&priv->work);
> +		rcar_thermal_irq_disable(priv);
>  		if (priv->chip->use_of_thermal)
>  			thermal_remove_hwmon_sysfs(priv->zone);
>  		else
> @@ -444,10 +454,16 @@ static int rcar_thermal_probe(struct platform_device *pdev)
>  			idle = 0; /* polling delay is not needed */
>  		}
>  
> +		if (common->nirqs >= RCAR_THERMAL_MAX_IRQS) {
> +			ret = -EINVAL;
> +			goto error_unregister;
> +		}
> +
>  		ret = devm_request_irq(dev, irq, rcar_thermal_irq,
>  				       IRQF_SHARED, dev_name(dev), common);
>  		if (ret)
>  			goto error_unregister;
> +		common->irqs[common->nirqs++] = irq;
>  
>  		/* update ENR bits */
>  		if (chip->irq_per_ch)
> -- 
> 2.56.1.911.g883d8bcb20-goog
> 

-- 
Kind Regards,
Niklas Söderlund
