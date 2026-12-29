Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.156.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546579;
	b=hM/TPnNyI977sxrl0d1EnWwyp9rbzV0v0+whSHbTSwOR0CnUfqG+8+OeyLX/3z3MXqAH
	 dFClnCI8bV54dxAjTYqtsElq8hdT1+EX5dtbCUMdvgeRMMvtW2vT3RnE/ca1OnY00TBFM
	 mA/+EPZMIq7TBcYPXaHDgZE92WxnOZZXyfm9zooic1hCAWcw1kSgyNXzRPnfl6G7sIYaO
	 r4kKlOI4NgmUvGMdkT1WkXESeKueRMOoILJXjHcSwMp/Hxmrx0gF1cFKzYH+tWPXIbdWL
	 vX5zxbjo9UWWYEXeNROGkuwRRv9mehtS8O4QjWLYKoMivqcqTXYdT98sdIXhkCHpvvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546579;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=TtM6FSSQGDPGDG9OIx1/3U4lPYDx2c7FPYvid0mRw/g=;
	b=08NucardaJQsp7LC33ou0hcKlbXyoMUH2eeiUQ1Yuxr2Uvqbv27cwstW4UEMbuvtG2oW
	 BVkgAQbbNyhWhmgVsljfNFKp8H/h/oMBuA1RpqU/mCJ2GqYBpuJ1hTTsjF38PXmOQNaMX
	 /zu+Fas9r5EPFOVQEP2JJ053441HFMYXkWm2Hh/FTaqZ7vtJJRgrUuCdnQberCyZEYbl7
	 avbVbRZ5G1vsRowPpmlv2YuJ4D/fZNbrgH9/4HZwKr7IMf+kXrGI49VFZ4M/jf7mZoNuT
	 3ApPgSqRufv7rzD4FfpjMP/B+zvTETweN1Uht5uSXo6TLksIl+XkcgKZhfPeKxsqMmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=enneenne.com;
	spf=pass smtp.mailfrom=enneenne.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=grXGYxXF;
	arc=none smtp.remote-ip=62.149.156.176
Received: from smtpcmd15176.aruba.it (smtpcmd15176.aruba.it [62.149.156.176])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8EF2606A689
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 12:16:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8EF2606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=enneenne.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=enneenne.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=grXGYxXF
Received: from [192.168.0.186] ([101.57.122.26])
	by Aruba SMTP with ESMTPSA
	id iW7UxisB275O9iW7lxRzKN; Tue, 29 Dec 2026 13:16:17 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1798546577; bh=GTl+1hoJVDNCoSeBPtFgb8bILMkDyongtqwUJua+TJA=;
	h=Date:MIME-Version:From:Subject:To:Content-Type;
	b=grXGYxXFIvhYMxS7W3JR1UtEPQkE7V8yr8Z/kpjUFMEbu8SnRtyxE92c23p/ZTw0e
	 1CDjUA7Bp8n57hOnq+oCBN51/4L/vAxIqnKt4Jz29lj75/fV4UPvhFw7+uDY+MauhU
	 Jy891RcF++AEh+sF3RvTI83Yy0qKfPVIyMydymD6cLxQz5MJe+ooIWaroGxN8AjKg1
	 TyK3CSsQDpr/rtjS8xZX+fpi1qY3pnD/q7ReR3f/vNct71OsKUf3x6+JLJxXY1ptcH
	 QbeApMoK3c8DD8MyaJboH7p7kUrc/xuB6PA6BqxbXNL/BfWd8i7phm9VFBFTiPqryr
	 r8hI1y45SzsNA==
Message-ID: <b99d4963-c012-4f22-a41e-bae1f8f8c04b@enneenne.com>
Date: Tue, 29 Dec 2026 13:16:17 +0100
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
From: Rodolfo Giometti <giometti@enneenne.com>
Subject: Re: [PATCH 5/5] pps: generators: stop TIO driver from writing
 pps_gen->enabled
To: KhaiWenTan <khai.wen.tan@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Thomas Gleixner <tglx@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, david.zage@intel.com,
 weifeng.voon@intel.com, hong.aun.looi@intel.com,
 christopher.s.hall@intel.com, khai.wen.tan@intel.com,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261224170008.2261788-1-khai.wen.tan@linux.intel.com>
 <20261224170008.2261788-6-khai.wen.tan@linux.intel.com>
Content-Language: en-US
In-Reply-To: <20261224170008.2261788-6-khai.wen.tan@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4xfOfqPE4hSgoZngyZDX8Tx5HcsAc6kDWibo8okxp7CHFjwId6PjYzFo63v9+byljdnPqR6ey3sV/XBF3afIKHdAUbqacmBrzcchSNeH2mfoOtS6lyy992
 d+tBJusEf2qlgPeNwEPBzOZMx8YkzWu9o2ZyffXNogJ0KYRDR9khFE67i5VuRrY/EjZxs9jTECYt5E0RpfWPJ/+SHYd4Firh5H8roi2IDJKeAQaPxqEcgAjr
 qfk14asxv0J3+xqHOGWUO47kj7be5D2epG/NF7QttNTgXJDOdeMp7MGOnw0wCsbmfpVcwEO+qdR7p1z4hmPvVwKsRIvjToscrjDRD4HvUC4DKzUrlGcoOQPA
 pC1/6MNAtvflTxXmktUM4rndDJIWgA8isCMpqwk5p7ennuabqEUpMD138Sk1Tl+Wa4wqsIgQeTb9QxT85nCE+opXU/M5Oa7YLDQaTT0ATkZDJtwhCPTDstjA
 Eow4okjuj3u4rISjVmoreV17oVo35BIISSIH7D/+qqmACU44mHt2DuJapePh3VO2V3gdzexdmRRI0sb7bi10WBbQsssfUrBNECI5JQ==

On 24/12/2026 17:59, KhaiWenTan wrote:
> From: Voon Weifeng <weifeng.voon@intel.com>
> 
> pps_gen->enabled belongs to the PPS generator core, which sets it under
> info_lock after a successful ->enable() call. The TIO driver writes the
> same field too, under its own spinlock and from the hrtimer callback,
> and uses it to decide whether the hardware has to be started or
> stopped. The field therefore has two owners that do not share a lock.
> 
> This can leave the output stopped although an enable request succeeded:
> 
>   1. An enable request calls pps_tio_gen_enable(), which returns 0.
>   2. Before the core records the request, the timer callback detects a
>      missed pulse, stops the hardware and clears pps_gen->enabled.
>   3. The core sets pps_gen->enabled to true.
> 
> The flag now says enabled while the hardware is stopped, so the next
> enable request finds it set and does not restart the timer. The output
> stays off until userspace disables and enables the generator again.
> 
> Stop using pps_gen->enabled in the TIO driver, so that the core is its
> only owner. Track the hardware state in a driver private flag,
> hw_enabled, protected by the TIO spinlock, and use it to decide whether
> to start or stop the hardware.
> 
> pps_gen->enabled now only holds the state that userspace last
> requested, and stays set when the driver stops the hardware after a
> missed pulse. The core reads it only to decide whether ->enable(false)
> is needed when the generator is torn down, which does nothing in the
> TIO driver once the hardware is stopped.
> 
> Fixes: c89755d1111f ("pps: generators: Add PPS Generator TIO Driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Voon Weifeng <weifeng.voon@intel.com>
> Signed-off-by: KhaiWenTan <khai.wen.tan@linux.intel.com>
> ---
>  drivers/pps/generators/pps_gen_tio.c | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/pps/generators/pps_gen_tio.c b/drivers/pps/generators/pps_gen_tio.c
> index 30b5682642053..215b784a130c7 100644
> --- a/drivers/pps/generators/pps_gen_tio.c
> +++ b/drivers/pps/generators/pps_gen_tio.c
> @@ -44,6 +44,7 @@ struct pps_tio {
>  	struct hrtimer timer;
>  	void __iomem *base;
>  	u32 prev_count;
> +	bool hw_enabled;
>  	spinlock_t lock;
>  	struct device *dev;
>  };
> @@ -81,7 +82,7 @@ static u32 pps_tio_disable(struct pps_tio *tio)
>  
>  	ctrl &= ~TIOCTL_EN;
>  	pps_ctl_write(ctrl, tio);
> -	tio->pps_gen->enabled = false;
> +	tio->hw_enabled = false;
>  	tio->prev_count = 0;
>  	return ctrl;
>  }
> @@ -93,7 +94,7 @@ static void pps_tio_enable(struct pps_tio *tio)
>  	ctrl = pps_tio_read(TIOCTL, tio);
>  	ctrl |= TIOCTL_EN;
>  	pps_ctl_write(ctrl, tio);
> -	tio->pps_gen->enabled = true;
> +	tio->hw_enabled = true;
>  }
>  
>  static void pps_tio_direction_output(struct pps_tio *tio)
> @@ -150,8 +151,7 @@ static enum hrtimer_restart hrtimer_callback(struct hrtimer *timer)
>  	if (now - expires >= SAFE_TIME_NS)
>  		goto err;
>  
> -	tio->pps_gen->enabled = pps_generate_next_pulse(expires + SAFE_TIME_NS, tio);
> -	if (!tio->pps_gen->enabled)
> +	if (!pps_generate_next_pulse(expires + SAFE_TIME_NS, tio))
>  		return HRTIMER_NORESTART;
>  
>  	hrtimer_forward(timer, now, NSEC_PER_SEC / 2);
> @@ -178,10 +178,10 @@ static int pps_tio_gen_enable(struct pps_gen_device *pps_gen, bool enable)
>  		hrtimer_cancel(&tio->timer);
>  
>  	spin_lock_irqsave(&tio->lock, flags);
> -	if (enable && !pps_gen->enabled) {
> +	if (enable && !tio->hw_enabled) {
>  		pps_tio_direction_output(tio);
>  		hrtimer_start(&tio->timer, first_event(tio), HRTIMER_MODE_ABS);
> -	} else if (!enable && pps_gen->enabled) {
> +	} else if (!enable && tio->hw_enabled) {
>  		pps_tio_disable(tio);
>  	}
>  	spin_unlock_irqrestore(&tio->lock, flags);

Acked-by: Rodolfo Giometti <giometti@enneenne.com>

Ciao,

Rodolfo

-- 
GNU/Linux Solutions                  e-mail: giometti@enneenne.com
Linux Device Driver                          giometti@linux.it
Embedded Systems                     phone:  +39 349 2432127
UNIX programming
