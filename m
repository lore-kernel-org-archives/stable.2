Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797030409;
	b=0FjJG8kiC2jlhREOes+paH1SsUiQmH6ddoYjPlsQ3xhmSqFWBJKGlDQro/D5mqNdiShf
	 cKsL2IwrdO+9h/nyvqAXO38aEQQd96+h3bvcJOvIqCeiiWsfXmt6UemS9A2UrCENyd4cE
	 Z3m+cYs4FlORckJ11+nzkq5iRcM0Y07fQeg1G0CwPwgqjiYwy9RHRj0eEyPGQY+KIBExa
	 lIUcG7Y7sE98DNFWxG/y26qjBj9INvkNQPXd33dOVyORHaZdIdoQCjqXKmkl3tr3dxSrm
	 k9iuhQefHHdWPU96o6tF90+GwYuVBsZ2lfwyrQU4LnZCT84nesJcXezLhPoPI2LC0qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797030409;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=cX/GRlNClKgqaBtIDeM1o4gepSxWOZAV6e+uEWEn7PA=;
	b=4lhdvtroG5g/fbYtMDDau+ZIK5OgJFiXmEYwsOZ1h4W/1907aluODoQVRG2/bA3ZQXWL
	 kkEBVKwdAxkJNkiCspsu0tkHCXXbyl4SQirr9CUGqCOKlcw8QraBoKpdI3te++UA2Y2nQ
	 dIorUe5hbAzqNLoSglBbRwBLUWT3rPxrVa1hpVZw8OGnLboqAHAy51nsTMPqyZ53aCeXF
	 J61u/W3GaAJ9foC1rFVvJSzmYm4f0JHLgrUMqPsnszI8mwgT6QEQoinz5gnn2MU2FlMWn
	 nGPmlwMM1h1wQ+lYShmAVXLfi1WZ8S9T6nB2GjyG+SEqL52wwBAExc8gaZ2tK+4fX1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W9XCe1+d;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B68A606A31D;
	Fri, 11 Dec 2026 23:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B68A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W9XCe1+d
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797030408; x=1828566408;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=cX/GRlNClKgqaBtIDeM1o4gepSxWOZAV6e+uEWEn7PA=;
  b=W9XCe1+da0yk3PZFfmRur06Yj6zjyewkXe8QKKIvA+cx0GUXm9blN/KN
   OMl1vaSwz5X8R5vg2/sk4One+tifd4OqNlXg2yWDwegi3Kq6d372AtR0x
   jOQP0yOOU7EZ+6vmXp0aFppPYJfNJUf3jlX5yMx6+KQXJqbdHFEMg/u9T
   G3TSXD9Rm9vqqSkCv4GA+Y0iIEVTO5SgFSsHgNGolsBGJ+tz7EYniTlb8
   EcIYX2wrLV1mlc23MHFAuw+JIeAGf5VEk8Y5cEEL9tufFf/e9vwvTeEwV
   e2QO2yGS4jnzaPKCMsweqblaPOlIlSEE98L4qBy30lwjKFI7Rp3o/oEyI
   g==;
X-CSE-ConnectionGUID: GRXUGZLGThyXAjaAGkmJMw==
X-CSE-MsgGUID: 2hniUhVYRVCm+1/LHEyDdA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5964314"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5964314"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 15:06:47 -0800
X-CSE-ConnectionGUID: aq2ckEcXSQClMLbj2MPL2g==
X-CSE-MsgGUID: 8iZ9Iv8KTYa9F5K6leWlwA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15997438"
Received: from sghuge-mobl2.amr.corp.intel.com (HELO [10.125.109.121]) ([10.125.109.121])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 15:06:46 -0800
Message-ID: <dd0732e0-55ff-4753-983d-11e08335f4a9@intel.com>
Date: Fri, 11 Dec 2026 16:06:45 -0700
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
Subject: Re: [PATCH v3 2/5] dmaengine: add dmaengine_device_channel_add() and
 _remove()
To: Daniel Byrne <daniel1.byrne@intel.com>, Vinod Koul <vkoul@kernel.org>,
 dmaengine@vger.kernel.org
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
 Frank Li <Frank.Li@kernel.org>, Dan Williams <djbw@kernel.org>,
 Ruoyu Wang <ruoyuw560@gmail.com>,
 Zhejun Huang <zhejun_huang@linux.alibaba.com>,
 Changyul Lee <lcy8047@gmail.com>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261211152138.597608-1-daniel1.byrne@intel.com>
 <20261211152138.597608-3-daniel1.byrne@intel.com>
From: Dave Jiang <dave.jiang@intel.com>
Content-Language: en-US
In-Reply-To: <20261211152138.597608-3-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 8:21 AM, Daniel Byrne wrote:
> A dmaengine device can gain and lose channels while it stays registered.
> idxd does that for every work queue that is bound to its dmaengine
> driver or unbound from it. A channel request walks the channel list of
> every registered device under dma_list_mutex and may hand out any listed
> channel that has no client. Such a channel therefore has to be linked
> only once it is registered, and unlinked before it is unregistered, both
> under that mutex. A driver cannot do either. The mutex is private to the
> core, and dma_async_device_channel_register() requires its caller to
> have linked the channel already.
> 
> Add two helpers for it. dmaengine_device_channel_add() registers a
> channel and only then links it into its device's list, under
> dma_list_mutex. dmaengine_device_channel_remove() unlinks the channel
> under the mutex first and unregisters it afterwards.
> 
> They are new helpers rather than a change to
> dma_async_device_channel_register() and
> dma_async_device_channel_unregister(), whose contract leaves the list to
> the caller. virt-dma's vchan_init() links the channel for stm32-dma3,
> the only other caller. That driver has the same window between the link
> and the registration and is left for a follow-up.
> 
> The helpers serve DMA_PRIVATE devices such as idxd's only. The channel
> list of a public device is also walked under RCU alone, and its channels
> hold references for the dmaengine_get() users, which the helpers do not
> take. Unlike the existing pair they do not call dma_channel_rebalance().
> The channel table holds no channel of a DMA_PRIVATE device, so the call
> would clear the table and build the same one again.
> 
> Nothing calls the helpers yet. The idxd fixes that add and remove a
> work queue's channel with them are for stable, so this one is too.
> 
> Cc: stable@vger.kernel.org # 5.13+

Doesn't this also need a Fixes tag?

DJ

> Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
> ---
> New in v3. It holds the two helpers that patches 2 and 3 of v2 added
> next to their idxd changes, as Frank Li asked. They are named
> dmaengine_device_channel_add() and dmaengine_device_channel_remove()
> now, and were dma_async_device_channel_add() and
> dma_async_device_channel_remove(). They no longer call
> dma_channel_rebalance(), after a local sashiko review of v3. They take
> DMA_PRIVATE devices only, and the channel table holds no channel of such
> a device. The rest of their code is unchanged.
> 
>  drivers/dma/dmaengine.c | 64 +++++++++++++++++++++++++++++++++++++++++
>  drivers/dma/dmaengine.h |  4 +++
>  2 files changed, 68 insertions(+)
> 
> diff --git a/drivers/dma/dmaengine.c b/drivers/dma/dmaengine.c
> index b1cb466f376f..b923c0ab82a9 100644
> --- a/drivers/dma/dmaengine.c
> +++ b/drivers/dma/dmaengine.c
> @@ -1164,6 +1164,47 @@ int dma_async_device_channel_register(struct dma_device *device,
>  }
>  EXPORT_SYMBOL_GPL(dma_async_device_channel_register);
>  
> +/**
> + * dmaengine_device_channel_add - register a channel and make it available
> + * @device: the dmaengine device, DMA_PRIVATE and registered already
> + * @chan: the channel, not on @device's channel list
> + * @name: the channel's name, or NULL for the default one
> + *
> + * Channel requests walk the channel list of every registered device under
> + * dma_list_mutex and may hand out any listed channel that has no client.
> + * A channel added to a registered device is therefore linked to the list
> + * only once it is registered, and under that mutex, so that a request
> + * never finds it half initialized. The driver's own state behind the
> + * channel must be complete before the call. A channel that fails to
> + * register is not linked.
> + *
> + * Only a DMA_PRIVATE device may add channels this way. The channel list
> + * of a public device is also walked under RCU alone, and its channels
> + * hold references for the dmaengine_get() users, which this function
> + * does not take. The channel table holds no channel of a DMA_PRIVATE
> + * device, so there is no rebalance.
> + *
> + * Return: 0 on success or a negative errno.
> + */
> +int dmaengine_device_channel_add(struct dma_device *device,
> +				 struct dma_chan *chan, const char *name)
> +{
> +	int rc;
> +
> +	if (WARN_ON_ONCE(!dma_has_cap(DMA_PRIVATE, device->cap_mask)))
> +		return -EINVAL;
> +
> +	rc = __dma_async_device_channel_register(device, chan, name);
> +	if (rc < 0)
> +		return rc;
> +
> +	mutex_lock(&dma_list_mutex);
> +	list_add_tail(&chan->device_node, &device->channels);
> +	mutex_unlock(&dma_list_mutex);
> +	return 0;
> +}
> +EXPORT_SYMBOL_GPL(dmaengine_device_channel_add);
> +
>  static void __dma_async_device_channel_unregister(struct dma_device *device,
>  						  struct dma_chan *chan)
>  {
> @@ -1190,6 +1231,29 @@ void dma_async_device_channel_unregister(struct dma_device *device,
>  }
>  EXPORT_SYMBOL_GPL(dma_async_device_channel_unregister);
>  
> +/**
> + * dmaengine_device_channel_remove - unlink and unregister a channel
> + * @device: the channel's device
> + * @chan: the channel, added with dmaengine_device_channel_add()
> + *
> + * The channel is unlinked from the device's list under dma_list_mutex
> + * before it is unregistered, so that a request that walks the list under
> + * the mutex cannot hand out a channel whose sysfs device is gone and whose
> + * memory the driver is about to free, and so that the unlink does not race
> + * the locked link of another channel. The driver must have quiesced the
> + * channel. As with dma_async_device_channel_unregister(), a client that
> + * already holds the channel is not handled here.
> + */
> +void dmaengine_device_channel_remove(struct dma_device *device,
> +				     struct dma_chan *chan)
> +{
> +	mutex_lock(&dma_list_mutex);
> +	list_del(&chan->device_node);
> +	mutex_unlock(&dma_list_mutex);
> +	__dma_async_device_channel_unregister(device, chan);
> +}
> +EXPORT_SYMBOL_GPL(dmaengine_device_channel_remove);
> +
>  /**
>   * dma_async_device_register - registers DMA devices found
>   * @device:	pointer to &struct dma_device
> diff --git a/drivers/dma/dmaengine.h b/drivers/dma/dmaengine.h
> index 42a3cfa7e597..5f36b52b6567 100644
> --- a/drivers/dma/dmaengine.h
> +++ b/drivers/dma/dmaengine.h
> @@ -208,11 +208,15 @@ static inline bool is_slave_direction(enum dma_transfer_direction direction)
>  int dma_async_device_register(struct dma_device *device);
>  int dmaenginem_async_device_register(struct dma_device *device);
>  void dma_async_device_unregister(struct dma_device *device);
> +int dmaengine_device_channel_add(struct dma_device *device,
> +				 struct dma_chan *chan, const char *name);
>  int dma_async_device_channel_register(struct dma_device *device,
>  				      struct dma_chan *chan,
>  				      const char *name);
>  void dma_async_device_channel_unregister(struct dma_device *device,
>  					 struct dma_chan *chan);
> +void dmaengine_device_channel_remove(struct dma_device *device,
> +				     struct dma_chan *chan);
>  
>  #ifdef CONFIG_DEBUG_FS
>  #include <linux/debugfs.h>

