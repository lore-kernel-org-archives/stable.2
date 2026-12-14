Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262557;
	b=r0zjRbWw3oXEPkAHhUOvrbiYSiujEErxqfJLGRukc2Kx4ISp8xi3+ag0U39st2dkYGgg
	 Qb4gWXt4TFi/tS2w2uRS4ffRzGyHVBQ4j95EDgGmrs5D1TzdmSUskZTHii4LBYK3jE3iT
	 p91AJBe1F0PRCGx/FjyCNqLdzWQejS3uLo8fMnJzgykaL41gsr74FypbDAbpK4n+ewNRs
	 Oob4TsVC4o2CZemX3IitzX0f9Nt6nTmUAwyx2fWm/LBkwBH0Qxxe1bhMQNDW1eKMMWQt3
	 QUIivZg9ZR406jIcXZHWsTxjiToO1cskpSULWJYU7RBKbZHhW9v7dJdo/wlR7xRY5Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=phr2HeqKToAhfbiwqWwEEycNhKJX7WY2J/7tBi2DHXg=;
	b=g+AjEkz60fFqWpCusiSRbbTWC+oENJ3kaqaxBufQem1QHgxBL61UXVPOIFyOPAPzf1WC
	 8TGy+/bEIh/mJ/TQ3oCiTNOT/0OKKzDEdWuF+9Xjdb4JAOIBslN74W6muI9pjeOdl1Bhp
	 XXdxjvcLgmPvS7yIX1p95jAyzfqU6jDSB7Jx7f/DHakAvIUC8hPwUtraLy0eTbvIOA7dw
	 NIfmS+6l7ppOJrf93S/P7YZckXXRTEz5WRHqjZFlXOmqFyMdqe8wTkz0Sa9UJq+u/GKRV
	 sy57wEM1halP5IFKgr5M+SLot4eQZo1+KteAs01lsE4qS1ISnlltB+asx2shzeQJEQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=G1a6EI6P;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B253C606A32E
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 15:35:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B253C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=G1a6EI6P
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55eb0cae896so17196361cf.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 07:35:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797262556; x=1797867356; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=phr2HeqKToAhfbiwqWwEEycNhKJX7WY2J/7tBi2DHXg=;
        b=G1a6EI6PkPI52IXHoe7hMavaG6zF/gy2BHI/cjdM50f5NJK0Lx6ieec/Jw74zT3Fz7
         +exVlijjMfM8uBVZgZSiYOJ77NKCIO28fyk5NPzJ+dLLt+rnYf8JSABChqujO5Mbj0dP
         oReF/5Db0eg9muW0+o0jOONqo1JoXkOkg5PmomP5uMeJP1n5W08MgjMS2i/Uya8tSuKl
         wXPTVhdfTpd5o6W5Qqvli7J4ox8da4nTZeweX5/Utd1sb+mEMkUvxK0UbgXzu7iHKle1
         iS7DjnSg+08ZYHZQQjfQL2ZH1A9s4ucCCdQpCftz1EafCVUdyN5jmuC3jXoJaeP2oZ2K
         i6zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262556; x=1797867356;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=phr2HeqKToAhfbiwqWwEEycNhKJX7WY2J/7tBi2DHXg=;
        b=vxMzd1pXkg0wtgl3UGUfFrb7P6zGmYQKausiAIWYZUMKkuBKARVJ4p+YPX9X0rOHDZ
         GwDR+QXRFQogQC78yqDw0QFLJlG+hTDwq3/Z9KUFbKaWAHRDiKS0Q6UGGGSVVJ12lrBx
         WV8VontT8D3z705FtAbFI0zp8zoukoqwD+I1QsbKAfrWu/RQPNZ1YABkvb/UWXApQxjU
         ZhRKWStILpwNAm43AI93xPzZ4ZQKhkttZF1Kn76VlLjxs/ykNywXDPXjbk3L7MOTganl
         WsulBn58EwUFbTs51AHi77EV6piLwx6/oQ4+xosHARSoEpNBZkUAGK18YYEkWU1ums+l
         1r9g==
X-Forwarded-Encrypted: i=1; AL+hErGQi8gDiGtoOsKlh3Fp3NPsBKGgfe3fnDA7eKymiDy1vw9BKRUMiILoiSBPiR/9e5cadYPiZWs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+FT3J4AmKLfwt1PVoZaFIUHNq7Wflt5Tk872xLoIjwAD7w60oU
	+CT/maWm18ShQln7bqCYnWmce0SyX/Ir0+hwGF5aT3n/5lMNjPQcRx/TYLApGM5zlQ==
X-Gm-Gg: AZFdTZcePgAMHpJOTn8KDOmtznJp/A4Rh+D+04blBclb6rgAzxIL3183XUMAT1bzmNf
	OJmVwBEvR2G6PxhCoakoJJwP1eKnnP8dN9o/A8MfGPecHRvCjb06w71lIZ3e8Sezo9h8bywcgTI
	Kbm+AgCIt29uKWMGXXBtIANgtYct73ncIVtRoCbbLhB+X1xAW3u8pu5y/mfVNbG3hFz+SoFpXl9
	ioMqDDZyBguE0bvq/nIFfhtXySc6ZoSFrbMgvaVGhc7f9a7oXFGGDsKAvm3vY3NCNRo8+LPgKlE
	3q33NL+/Ggwllx0GKYNigCoorrvOxYV6eRD77JTdeNoqbWjCAZoCdD1JYUcRopeFQ9rvjIm1gBk
	yZ744GefR82NKHEPYyQWAi3ZQ/Jvss2W3iOWvmU2SUwJ7a6JM1oQGvDzYBilahf762YDB6PNVWV
	exMfuXouZ170RJJLlDq0AqI+zIf2LJ8n2qlAn13T89L2kslI1MJMSq8i3AZSptB8Z9QiRp+f58P
	6m5XsOQd0INbcSJt6DHFRMmvhy+wV7h2q91h0t1dIxzCzjBRN2XFX7lIqGe4ABHvuefpy7GkSY6
	AE8CFooYZc+6UGjvBRgGtN64ZOze6ul1LXa9OLKLZMNbJoM3AIx9rtxRX7FDJgHJarbb
X-Received: by 2002:a05:622a:164f:b0:532:d202:3280 with SMTP id d75a77b69052e-55eab58c3ffmr132029211cf.17.1797262555547;
        Mon, 14 Dec 2026 07:35:55 -0800 (PST)
Received: from rowland.harvard.edu ([140.247.181.15])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd7a5adsm43341191cf.25.2026.12.14.07.35.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:35:54 -0800 (PST)
Date: Mon, 14 Dec 2026 10:35:52 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Lingfei Cheng <chenglingfei@foxmail.com>
Cc: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, linux-usb@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] usb: gadget: net2280: remove sysfs file before
 unmapping registers
Message-ID: <66291499-6076-49ea-b0f7-fa929082728b@rowland.harvard.edu>
References: <tencent_C40A515AEC1E1EA1B8B81F3EC80D307E9D07@qq.com>
 <2f6395fa-e9dd-4c30-8066-68c10b3b2477@rowland.harvard.edu>
 <tencent_DBD88F0D640F9895CE89A80EF6320F73DC06@qq.com>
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
In-Reply-To: <tencent_DBD88F0D640F9895CE89A80EF6320F73DC06@qq.com>

On Mon, Dec 14, 2026 at 06:09:42AM +0000, Lingfei Cheng wrote:
> With CONFIG_USB_GADGET_DEBUG_FILES enabled, net2280_remove() unmaps
> the controller registers before removing the registers sysfs file.
> A concurrent registers_show() can therefore read from unmapped MMIO.
> The callback takes dev->lock, but net2280_remove() does not hold
> that lock across iounmap().
> 
> This can cause a page fault in registers_show(), as observed on x86:
> 
> BUG: unable to handle page fault for address: ffffc90001a0002c
> Oops: Oops: 0000 [#1] SMP KASAN NOPTI
> RIP: 0010:registers_show+0xa5/0x8c0 [net2280]
> Call Trace:
>  dev_attr_show+0x4d/0xc0
>  sysfs_kf_seq_show+0x159/0x280
>  kernfs_seq_show+0xc7/0x100
>  seq_read_iter+0x34e/0xa00
> 
> The sysfs file is the last resource created by net2280_probe(), just
> before usb_add_gadget(). Remove it immediately after usb_del_gadget()
> so teardown reverses registration order and active reads finish while
> the registers are still mapped. The same cleanup runs from done when
> usb_add_gadget() fails.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
> ---

Acked-by: Alan Stern <stern@rowland.harvard.edu>

>  drivers/usb/gadget/udc/net2280.c |    2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> Changes in v2:
> - Move device_remove_file() immediately after usb_del_gadget()
>   to reverse the probe order, as suggested by Alan Stern.
> 
> v1: https://lore.kernel.org/r/tencent_C40A515AEC1E1EA1B8B81F3EC80D307E9D07@qq.com
> 
> Tested on Linux 7.4-rc6 (292ac9b693fa) with CONFIG_USB_NET2280=m,
> CONFIG_USB_GADGET_DEBUG_FILES=y and KASAN enabled.
> 
> The test ran as root in QEMU with a synthetic PCI device and a delay
> during teardown. Concurrent sysfs reads during unbind triggered the
> fault shown above in all four runs with the unmodified driver.
> The fault did not recur with the v2 patch applied.
> 
> Testing did not cover real NET2280 hardware, unprivileged access or
> teardown without the delay. A reproducer is available privately on
> request.
> 
> diff --git a/drivers/usb/gadget/udc/net2280.c b/drivers/usb/gadget/udc/net2280.c
> index 7c5f30cfd24d..a796c35aba6b 100644
> --- a/drivers/usb/gadget/udc/net2280.c
> +++ b/drivers/usb/gadget/udc/net2280.c
> @@ -3580,6 +3580,7 @@ static void net2280_remove(struct pci_dev *pdev)
>  
>  	if (dev->added)
>  		usb_del_gadget(&dev->gadget);
> +	device_remove_file(&pdev->dev, &dev_attr_registers);
>  
>  	BUG_ON(dev->driver);
>  
> @@ -3607,7 +3608,6 @@ static void net2280_remove(struct pci_dev *pdev)
>  				pci_resource_len(pdev, 0));
>  	if (dev->enabled)
>  		pci_disable_device(pdev);
> -	device_remove_file(&pdev->dev, &dev_attr_registers);
>  
>  	ep_info(dev, "unbind\n");
>  	usb_put_gadget(&dev->gadget);
> 
