Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796027381;
	b=3W5/+B4p/GyGRhdEJEIh21pvNewnlXAq8aRX4O1dU9OKvt15qfCS4JJWz6ZJPlLtUd6u
	 hJ4A/Rgefg7Ix2HTgrTroNdCYoD2kEwDAWAvN/Zn3oJM00DCc7aOpMWDcE12e2XpOiV25
	 Myv29V+/071DLXUTVFwqqMVeF+dKgNc2wLk+TiPkBXWrsRKYSl3U0ykhja59yddy/mqCM
	 K4zpRoRCcOsQeoJfp7OoJGhOjlENyRkvqcWbFRiBnCNYpHvKt/PZjBU8ifaqoISJsdH5R
	 V4qTN8ZL/zQNP8mjeGvwScT5mYk+n2/isFG7OtghS8DwdmJeyhK1rXfWjFZxcXF3rUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027381;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ZohoMailClient;
	bh=7mL7HJUcyYrTbjTjb4XPGfTSwsvHrvMck805i4ddgkc=;
	b=C8yMyYk7FwczWbGueOb/GpVUmJJjLfsfATUAci8g8Fpg1Pbgip3FB/P7uLUaQxh6Wmte
	 6J09E/Do/NIGkw4Vpgol+KQjiySepIaIr7KZFEo8XJUzCq+UiMjhBl8xHcPZ2kA0rfBB9
	 R16V4IeTMk+uHK5lvN1MKrnh+I5VkjJXgI5cNlDKNJr03yHHbbN/bnxpqGWVkAUKccUn5
	 13VfbH40u2OvJUmwyMKh/E5fCef3ZZOgdZ6bKxWtYWN4jMmgDXODF+IxaO81FPRKxAtPz
	 cSEtPZJw7KthG4jHFTJyU+4fMmy8J/85W/DrBRQSTWDsVS6ubtZlhmFAQ40jCXzq5ng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Cb7IdGeW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.12
Received: from sender5-op-o12.zoho.com (sender5-op-o12.zoho.com [165.173.182.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6788C606A32F;
	Mon, 30 Nov 2026 08:29:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6788C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Cb7IdGeW
ARC-Seal: i=1; a=rsa-sha256; t=1796027369; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=fqI7iRNGPNtnstHtkJdQVYKw1H6UGGcS7hPljpnucA95/WsJ8D71hTHnoPF1ohSy1gkNUe82SjhTJMQajc6fPlAHZaNU541kc9k/qkTQO4avUhCGa6AQlhP9C/g6aFE8+oiMYPD7+y72yeGU+oU3Z+RwYMLUM8jTfldFeIv6KoI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796027369; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=7mL7HJUcyYrTbjTjb4XPGfTSwsvHrvMck805i4ddgkc=; 
	b=OT8WTUk20w3gBN5vE2YgnN8tcO6JTjBGhfoL2QYmWM0TU24evv0U4uJjwznTTKUWgF3HmElDP8o4edmqYwn/zIwG9ktzUfsZoSFtTBpG57gXDc4grsPftODb6BVW3H0OLCLNxn/9Jb3LngEWwMSUZEGZJ7XO4QGP/EIDkBVY+xA=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=michael.riesch@collabora.com;
	dmarc=pass header.from=<michael.riesch@collabora.com>
DKIM-Signature: a=rsa-sha256; b=Cb7IdGeWdK3QhY7hWKWufSSLybZMKNqLA6XFQOIDZGW3G5X3GoXR0qHkxFuYjLzx8AuIiAYMwPxQT4XjHxCkxhXqeVMe1AT8HSzRmGHb1tcMS2iI9egWDOIWa6F8BaqfKc/fE1gFutjAA5npQHm3+ax6DTmtLrq1ABhZOtg4CyE=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=7mL7HJUcyYrTbjTjb4XPGfTSwsvHrvMck805i4ddgkc=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796027367107810.7393581120604;
	Mon, 30 Nov 2026 00:29:27 -0800 (PST)
Message-ID: <5edd0889-401f-4ce8-935e-582f269e9d3a@collabora.com>
Date: Mon, 30 Nov 2026 09:29:23 +0100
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
Subject: Re: [PATCH] media: i2c: imx415: Use the new VBLANK value for SHR0
To: petrkr@petrkr.net, Sakari Ailus <sakari.ailus@linux.intel.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hans Verkuil <hverkuil@kernel.org>,
 Dave Stevenson <dave.stevenson@raspberrypi.com>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261128-imx415-vblank-fix-v1-1-0878e9928fd6@petrkr.net>
Content-Language: en-US
From: Michael Riesch <michael.riesch@collabora.com>
In-Reply-To: <20261128-imx415-vblank-fix-v1-1-0878e9928fd6@petrkr.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External

Hi Petr,

On 11/28/26 01:31, Petr Kracík via B4 Relay wrote:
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

This patch:
https://lore.kernel.org/linux-media/20261018-fix-imx415-vblank-exposure-sync-20261018-v1-1-920383f39185@gmail.com/
was submitted a while ago, can you check whether this fixes your issue?

Best regards,
Michael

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
>  		ctrl->val = min_t(int, ctrl->val, vmax);
>  		ret = cci_write(sensor->regmap, IMX415_SHR0,
>  				vmax - ctrl->val, NULL);
> 
> ---
> base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
> change-id: 20261128-imx415-vblank-fix-32d83a43da46
> 
> Best regards,
> --  
> Petr Kracík <petrkr@petrkr.net>
> 
> 

