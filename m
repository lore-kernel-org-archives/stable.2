Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798233132;
	b=c6/j+OqtFctxNVkbZ7SkRB2H9eaJZj44qkK7SyNlcNSVSvA85MfY61g+AjR0h2YXjxfr
	 j3C3mOjryAxde6MqfY6izp+v+7IZvGnW4zNEESKeRqUQxhYpU4bMVRaEdnFrIfA8hQnJF
	 fP40I5ybbRyFMJo731O4vb1TfceROtqk78CLRbhN7RkrQPPDP2AFqyZxaGHLkheIqCRtA
	 vUK3iITxeuPsoqa8ulLTXSgzvObfchhjEZnhJVAj437wxjbXpAGF30NFzBTKNwgk8YR8O
	 tl6gcpjMawpOOxbfu6xOuByzgPOmL+FiuIxssHkjRVAgCbQ1EIUTyDLZhJSzsdmyDQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798233132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=e/3n4fO/HiaNXOyRnd2i1Dttiol1glM+qx4GOMHtOb8=;
	b=Mb0Eijm8zj0saQRskxFyjE6Tc4zwygMSgy2UN0s5YJ11AQ5EPazIYOVWQGN+8zLtb5OZ
	 BoKY4a6J3Sma3f4XAU6N3dVU2XzFerlkhpqaG3ohn+2CqhI3gCy8Paoxe2SBmwhZ54231
	 mg3fM/QJymdJK5c0+Twi5NUNTRNH74FY2Q7HDkUJ0PXykSPX9hFaMPLsaDwnUDo07n2/v
	 wEtmrNT+8KMFEuera61Urg49t6mP9uee0p7iMU6t085Co0KX3no4kLNFuV6fw+8bf/Til
	 zTbld0SOVK5/2kBXlJ4FLeszh0KGPqmz3xTWqUm5nPhF9EnshSY/yAlLu3Lckrn4TVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=Oxddqv2s;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F7C606A31A
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 21:12:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0F7C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=Oxddqv2s
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-5608ce4f308so38782841cf.3
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 13:12:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1798233130; x=1798837930; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e/3n4fO/HiaNXOyRnd2i1Dttiol1glM+qx4GOMHtOb8=;
        b=Oxddqv2sdmO0hlRuoAeo86YwbjFW8W8M/JU4vaMhi6gS8kb12Wn3CPwO4trV9qMg36
         mcZUVz6EwwUOVujqHDaO/2joMPE7YM1v+lM1Hg7PQ0cs6qCNfTKHH17Rzjyf7/FgrnpE
         frRgUMhSyRjnL4uAzGHtlKhVR+QGviMPY3hErLpkVxdnS5Uvv0xaskUIPkEM1VfYS4gq
         5cIGCf40NzxTXJq7nR7I3RVqMost2drlz8OeCgf/nKV6Ce7T6C0KxldXOYmP3h6IDt9z
         GCbsT3OFAoJoPWXL/7zuLUpSy/v4LB/mQWaumN2qw/WYGcV2jVPUf1C+YsuIvp9Fi6oa
         ZJ8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798233130; x=1798837930;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e/3n4fO/HiaNXOyRnd2i1Dttiol1glM+qx4GOMHtOb8=;
        b=QFVMjV7lA9lDufytdCW/mEGAeOc9dBfnux7ty6s9VFL0qw92fV5LFMPpA2VZs6pvPi
         8gMe1XobP9kjiKw+Ft78yoAlQ/Jcmv5fKO2jI/hkE6LU6z/UwV6LkdW25bnClXSCn3Is
         1t/mn+8UWNFUb8rJNYhJeA9ittonRhBL7U7PdnPPXGEv1+vINXnwm1x3uw3C1DX1cUA7
         VAGb41hxOq8d0Ub3BNO1KUP2n5QXCDMZa0+Vz2GZNudR9LBdBY7xtASJSH+ShkYVR0XL
         s4rLTBtnmxhhyuK6T0wVMeHjmeH8bj//bBeHvOKFOYVKrixfMDiVxBRp3deAi6Sw4jFx
         cT9A==
X-Forwarded-Encrypted: i=1; AL+hErGGz9ZsIHNDq9ggJObDMY3h/ILXwvkGNOgJxtBE7rplx0EdGQuOuZ4LvIOu63D3MH4slWIYiJ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUtHE35RnZnNUntE6XsOXgGy+8JGwnQjeZoJ7o31TRKY4lQqp+
	OikFPTUWEs1icxIRTX+jDUIhowH0OLrqmS3O1PNPwhHXCShgp2Za+0XqSkeXO67eNA==
X-Gm-Gg: AZFdTZdHsZDfXL8+v6ANWzhjt0tUioEDtlvxN9NAVtTIVnfIB9IXmCwWF4LFei1OPBX
	3y3fWsitD2f77YJFBLVx/uog7K/BbKffe7z4Fjzw7kTDCddk17bedzX35097g08H8KaMr0MXYk6
	jm3PzlJLn8HSHfSwtlxbfUwmTaW8mJt1tisWI7Kre3d+NPxzAzYpxboWhLdpxnYvVKlrPMJwrty
	85RhYRAYI6ulQg1+0mCg3GnUD4VteHee6OToz3167URseTJ8Up47XBANvEZ4nRyUhEnGWKhNeKC
	E1vUsp9ro74opV4Slgs80V57qneITDfDKIQQ1yjR/BKOGFM1yhueDQSpyFbERaSGozpJ6c7FU0q
	44OIO8j/z7+OwfBsq9CqRq4dDc8EFTvkQCdhbvXeL9+HrrHLV3ftkRXclLH+6SJ8IF3ruKSMyDN
	FnMztOQ1aJPro0sYjhEmkMU6tG58dyMcovg68zqz8hnccaA85uy/LEbi4bzWJ49/SIi1mXkUOVR
	+rMQGrAZEl0MppMKuhrc9sjGPqAM/teJDyjOoO5W0k52C2BESRKg+Ce1blYJNhd7nwshgc9Mk5u
	0fw4r3n0mZ2DiZ5DHVaXP+i551WXOlv9lkXd5DEh7XP1QLh1098=
X-Received: by 2002:a05:622b:289:20b0:55f:c7e8:6b62 with SMTP id d75a77b69052e-5608f4a6046mr176922531cf.73.1798233129862;
        Fri, 25 Dec 2026 13:12:09 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::83b6])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a698462sm174102671cf.29.2026.12.25.13.12.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:12:08 -0800 (PST)
Date: Fri, 25 Dec 2026 16:12:05 -0500
From: "stern@rowland.harvard.edu" <stern@rowland.harvard.edu>
To: Daniel Owens <dowens@arescorporation.com>
Cc: "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
	"mdharm-usb@one-eyed-alien.net" <mdharm-usb@one-eyed-alien.net>,
	"usb-storage@lists.one-eyed-alien.net" <usb-storage@lists.one-eyed-alien.net>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] usb: storage: add timeout budgets to alauda and freecom
 status polling
Message-ID: <97e6b8f9-aa73-4baa-a909-88480f25af0c@rowland.harvard.edu>
References: <PH1P110MB1363D29B82C1F2EBAD07F87DDA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <PH1P110MB1363D29B82C1F2EBAD07F87DDA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>

On Fri, Dec 25, 2026 at 07:11:13PM +0000, Daniel Owens wrote:
> alauda_init_media() in drivers/usb/storage/alauda.c and
> freecom_transport() in drivers/usb/storage/freecom.c poll a
> device-supplied status byte inside an unbounded msleep() loop with no
> retry limit or timeout budget.

These two different fixes should be submitted as two different patches.

> A malicious or malfunctioning USB device that holds the busy/not-ready
> status bit set indefinitely pins the usb-storage control thread in
> TASK_UNINTERRUPTIBLE (D) state for the lifetime of the attachment,
> stalling the SCSI queue and triggering hung-task warnings or panics.

Have you tested this and observed it happening?

> Bound alauda_init_media() with a 5-second jiffies deadline and bound
> freecom_transport() with the SCSI request's own timeout budget, returning
> USB_STOR_TRANSPORT_ERROR if the deadline expires.
> 
> Reported by Daniel Owens of ARES, Ron Edgerson of Amtrust, Cory Dunn
> of Citizens Bank, Logan Coulson of RSM
> 
> Cc: stable@vger.kernel.org
> Reported-by: Daniel Owens <dowens@arescorporation.com>
> Signed-off-by: Daniel Owens <dowens@arescorporation.com>
> ---
> 
> 
> diff --git a/drivers/usb/storage/alauda.c b/drivers/usb/storage/alauda.c
> --- a/drivers/usb/storage/alauda.c
> +++ b/drivers/usb/storage/alauda.c
> @@ -377,16 +377,31 @@
>  }
>  
>  /*
> + * Wall-clock budget for waiting on the media-ready bit. Reporting ready is
> + * a short hardware operation, so this is generous for a working reader and
> + * stops one that never reports ready from polling for the lifetime of the
> + * command.
> + */
> +#define ALAUDA_READY_TIMEOUT_MS		5000
> +
> +/*
>   * Examines the media and deduces capacity, etc.
>   */
>  static int alauda_init_media(struct us_data *us)
>  {
> +	unsigned long deadline = jiffies +
> +			msecs_to_jiffies(ALAUDA_READY_TIMEOUT_MS);
>  	unsigned char *data = us->iobuf;
>  	int ready = 0;
>  	const struct alauda_card_info *media_info;
>  	unsigned int num_zones;
>  
>  	while (ready == 0) {
> +		if (time_after(jiffies, deadline)) {
> +			usb_stor_dbg(us, "Media never became ready\n");
> +			return USB_STOR_TRANSPORT_ERROR;
> +		}
> +
>  		msleep(20);
>  
>  		if (alauda_get_media_status(us, data) != USB_STOR_XFER_GOOD)

alauda_get_media_status() calls usb_stor_ctrl_transport(), which does 
not have a timeout.  What happens if that call lasts a very long time?

> diff --git a/drivers/usb/storage/freecom.c b/drivers/usb/storage/freecom.c
> --- a/drivers/usb/storage/freecom.c
> +++ b/drivers/usb/storage/freecom.c
> @@ -226,6 +226,7 @@
>  	int result;
>  	unsigned int partial;
>  	int length;
> +	unsigned long deadline = jiffies + scsi_cmd_to_rq(srb)->timeout;
>  
>  	fcb = (struct freecom_cb_wrap *) us->iobuf;
>  	fst = (struct freecom_status *) us->iobuf;
> @@ -276,10 +277,21 @@
>  	 * command that only waits for the interrupt and then sends status,
>  	 * without having to send a new ATAPI command to the device.
>  	 *
> +	 * Re-reading the status is therefore how a legitimately long command
> +	 * is waited out, so the only safe bound on it is the command's own
> +	 * SCSI timeout: once that has passed the error handler is going to
> +	 * abort the command anyway, while a bridge that never clears
> +	 * FCM_STATUS_BUSY would otherwise keep this thread polling forever.
> +	 *

I don't get the point of this comment.  What is it trying to say?  That 
the deadline value should be computed using the SCSI timeout?  If that's 
the case, why isn't this comment placed where the deadline is computed?

>  	 * NOTE: There is some indication that a data transfer after a timeout
>  	 * may not work, but that is a condition that should never happen.
>  	 */
>  	while (fst->Status & FCM_STATUS_BUSY) {
> +		if (time_after(jiffies, deadline)) {
> +			usb_stor_dbg(us, "Bridge still BUSY, giving up\n");
> +			return USB_STOR_TRANSPORT_ERROR;
> +		}
> +
>  		usb_stor_dbg(us, "20 second USB/ATAPI bridge TIMEOUT occurred!\n");
>  		usb_stor_dbg(us, "fst->Status is %x\n", fst->Status);

Doesn't the regular SCSI command timeout handle this already?  What 
additional benefit is there in checking against this deadline?

Alan Stern
