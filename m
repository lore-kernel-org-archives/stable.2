Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027184;
	b=uUmZ/swd1Yqp41D7skidU+Z6fiZtFlOn8+qWkJEU1HQISX61VF27EApj8GWq98smW02X
	 ZqCWLhUI2VSb8Gx++9mp99tF0SKWoakwcm0f8V0sHWLSWSF7o8s2w30/q+tp971HXFh2P
	 1bW3wzr8qTG1xCdSMYHPFfoGd/U3mj878BeTC7Fvg8bcbU+5nJTHcYvU4d6Q0srCbxVSE
	 PjHvboqW+nekjiUtX8X5906cGVbDRSd+/wA2xRuKNNy6DdXZllIDc0ENztisu8wIE+QGB
	 P/wQA5+NhHL42WQ+2p9riTfYRY5vrHQ54MFAy2R/8Z1bPIMkhgEV7/yidaM0vk6+SUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027184;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:
	 Organization:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=zCRoFKKzvA/H3toNkFBjhzfDUkTeW8WIpVMx1T+XruE=;
	b=joZ6FK+Y2XJ0xIcvEY9VrVa2qTG3Cl4WlVpP/Li69xupvQ18zk5+t4p71SLBDDKjdB5x
	 jErGHLl8ew4aCCmIHj1NM4OoCI+EBiAO5GX8Pm3NsysAGruYT5EHsQ7H18IcKAmQ9m2i4
	 65bE4q1X7t01pK5y/n8cAZgDRrdmOzrjsroHuNvjxiNKiU7LM33GVTC3YQ5BScnvfMq0t
	 t5LEpbjuvZXzKwHhBv2zVIr1YRXhSeDakVRo0biPYp21bdthzwLonckPN8kdPz20Moqe+
	 4T0XLH6m8iPJuWLlJosyFr3a3GvzeKJbmZ4FosYbS/Efva8vE4wQfF8s88aRrnYihFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P2KcpbMt;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEED6606A31C;
	Mon, 30 Nov 2026 08:26:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEED6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P2KcpbMt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796027183; x=1827563183;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=zCRoFKKzvA/H3toNkFBjhzfDUkTeW8WIpVMx1T+XruE=;
  b=P2KcpbMt2iROC8Jm5fQ95n6Da+XK2rRU3xz6XBdanrCbdO2wrv8nooVa
   +YdpZsj41qNpVmTycE7CAuR14nX+2BHU47tVy3HrojGSWgm4FcqpncR3h
   ggd8Wd/VfWwusKT+oT0mnsh59BfbJuLbSvFdyP8HTa0GAfw5iZm2m6Goe
   QvPon4o3MweHqUK+I6i6r/jKfCCWu1LSAsCX8EhUofEy6yc6EaVTZNT/F
   e2mUW/KxwztWSDF6fbyppAwnP7Pp+BeuK2cB36icdvn1zCtItgHBvAmAk
   QDvXQ1G10jpfNv+ofeejJQGDFtYGsGc6cG3+PliHLeIJGLKMuYaORhUqd
   Q==;
X-CSE-ConnectionGUID: 9d/zARfsSHup8Ie7gJR3vg==
X-CSE-MsgGUID: bjoHci9ZS+KDiO0vA0dgsA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4867960"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4867960"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 00:26:23 -0800
X-CSE-ConnectionGUID: 4TlGqQGtS8CAiI4jiGiV1Q==
X-CSE-MsgGUID: NL7yHEfxT5eqIUsakuGh2A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12864159"
Received: from mkosciow-mobl1.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.244.62])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 00:26:21 -0800
Received: from kekkonen.localdomain (localhost [IPv6:::1])
	by kekkonen.fi.intel.com (Postfix) with ESMTP id BD86B11FBCC;
	Mon, 30 Nov 2026 10:26:28 +0200 (EET)
Date: Mon, 30 Nov 2026 10:26:28 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: petrkr@petrkr.net
Cc: Michael Riesch <michael.riesch@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] media: i2c: imx415: Use the new VBLANK value for SHR0
Message-ID: <aw0zNIIy-QmFuM6O@kekkonen.localdomain>
References: <20261128-imx415-vblank-fix-v1-1-0878e9928fd6@petrkr.net>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261128-imx415-vblank-fix-v1-1-0878e9928fd6@petrkr.net>

Hi Petr,

On Sat, Nov 28, 2026 at 01:31:53AM +0100, Petr Kracík via B4 Relay wrote:
> From: Petr Kracík <petrkr@petrkr.net>
> 
> When V4L2_CID_VBLANK is set, imx415_s_ctrl() writes the new VMAX and then
> falls through to the exposure case to program SHR0 = VMAX - exposure.
> The exposure case computes VMAX from sensor->vblank->cur.val, which still
> holds the old value at this point, because the control core updates
> cur.val only after s_ctrl() has returned. SHR0 is therefore calculated
> for the previous frame length. If the exposure control is not written
> afterwards, SHR0 stays wrong and the actual exposure differs from the
> requested one (for example when the frame rate is changed).
> 
> Take the VBLANK value from the control being set instead.
> 
> Fixes: 3bcae55ab96a ("media: i2c: imx415: Add read/write control of VBLANK")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Petr Kracík <petrkr@petrkr.net>
> ---
>  drivers/media/i2c/imx415.c | 9 +++++++--
>  1 file changed, 7 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/media/i2c/imx415.c b/drivers/media/i2c/imx415.c
> index 7bb27bdf1446..282dc0c3e021 100644
> --- a/drivers/media/i2c/imx415.c
> +++ b/drivers/media/i2c/imx415.c
> @@ -697,6 +697,7 @@ static int imx415_s_ctrl(struct v4l2_ctrl *ctrl)
>  	struct v4l2_subdev_state *state;
>  	u32 exposure_max;
>  	unsigned int vmax;
> +	unsigned int vblank;
>  	unsigned int flip;
>  	int ret;
>  
> @@ -715,10 +716,14 @@ static int imx415_s_ctrl(struct v4l2_ctrl *ctrl)
>  	if (!pm_runtime_get_if_in_use(sensor->dev))
>  		return 0;
>  
> +	vblank = sensor->vblank->cur.val;
> +
>  	switch (ctrl->id) {
>  	case V4L2_CID_VBLANK:
> +		/* cur.val is updated only after s_ctrl returns */
> +		vblank = ctrl->val;
>  		ret = cci_write(sensor->regmap, IMX415_VMAX,
> -				format->height + ctrl->val, NULL);
> +				format->height + vblank, NULL);
>  		if (ret)
>  			break;
>  		/*
> @@ -729,7 +734,7 @@ static int imx415_s_ctrl(struct v4l2_ctrl *ctrl)
>  		fallthrough;
>  	case V4L2_CID_EXPOSURE:
>  		/* clamp the exposure value to VMAX. */
> -		vmax = format->height + sensor->vblank->cur.val;
> +		vmax = format->height + vblank;

How about sensor->vblank->val here?

>  		ctrl->val = min_t(int, ctrl->val, vmax);
>  		ret = cci_write(sensor->regmap, IMX415_SHR0,
>  				vmax - ctrl->val, NULL);
> 

-- 
Regards,

Sakari Ailus
