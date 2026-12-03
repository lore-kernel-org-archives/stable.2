Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356306;
	b=R7B+YF7uLGpJffuCHnA70i9jip9Ol+8vIBJAw68EpAWCYWGERsv3VVKjClyQ/IlRlpDq
	 yciCCjzOXit5ZBl4qtV7qfsF/c7fkXnJ709xpQW/iiUYPSnfSsZcqo8wtlilMVoCPwTR+
	 Dox1gT3UNn+vVy6EEBjd6kCr2tW4228xw7lqlpdniQfHltlfLlfg5FfGqtGzdb2e+86Po
	 VWfP2tNmOB2HhO7hJAFsKpYoyofh1WPd7dIq8mNDS25VN4NnGhWqAMQdmHoUGVlJjKVTT
	 0XTVALVE2CwhDTOppqrHukcB4Bda8Ax8Rfj7odnJi+mVy1nXzivNL1H99Q8oozWyJzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356306;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=d+mYZH12hagalc+mHf98NcZd4t8JGWTEs8SXz6HZALw=;
	b=aJoca+iLsPR+S87XSc4e4Yi5gNiKOYAMXhoD9WsaNW5seWQoFa/begV6+pMwYNaR8XBn
	 Pac51mQAnIyoO+xFC8bcM5cJmWdH02hwSm049mbZeozQxSZtVJyrYzhTN+hKKisyuKEbH
	 M/lzmUiurQMLSSRc6v/hBPnTCcxHHjuRA3Vx5UyVGssdMrXOXWgq72SVVy576S+slRwSr
	 t/97JjY4WBj1+4BZ4tDTUg0rlNIMxne1+hIXSWJLe7KUWhKToNYmdSlrrJjfOMB9WtmBk
	 I9kyc7GRtyKhQhUo9RiN8csFspYjRMBFF/fB1LGFeWwO4+vesmY7EbhWQ4uMallJnnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UBYpVApf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E965606A322;
	Fri,  4 Dec 2026 03:51:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UBYpVApf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E6081F0092C;
	Fri,  4 Dec 2026 03:51:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796356306;
	bh=d+mYZH12hagalc+mHf98NcZd4t8JGWTEs8SXz6HZALw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UBYpVApfpUDbyjkF1914pcxDGJhYwCywE1Y3NLzygEfh8ZsPx+b8ArMIeRJ+gJ4Vh
	 asOj41YBhcPbSi3pkUcOR4TcRAiiFa8mNG0KdS3GFdmnObP7pjq7giJKErSiuDvw4U
	 lqgDVEAn6h3b9EvO6573tD5zDKB4qg4O/Dzkktlg=
Date: Thu, 3 Dec 2026 23:16:58 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Palla Raghunath <raghunathpalla.0209@gmail.com>
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>,
	=?utf-8?Q?Micha=C5=82?= Nazarewicz <mina86@mina86.com>,
	Shuah Khan <shuah@kernel.org>,
	Brigham Campbell <me@brighamcampbell.com>,
	linux-kernel-mentees@lists.linux.dev, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	syzbot+6227549bd2c8a1ec8ba0@syzkaller.appspotmail.com
Subject: Re: [PATCH v2] usb: gadget: f_fs: fix use-after-free of ffs_dev in
 ffs_free_inst()
Message-ID: <2026120350-conjuror-width-14d5@gregkh>
References: <20261120230711.14330-1-raghunathpalla.0209@gmail.com>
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
In-Reply-To: <20261120230711.14330-1-raghunathpalla.0209@gmail.com>

On Fri, Nov 20, 2026 at 11:07:11PM +0000, Palla Raghunath wrote:
> When a function instance is removed through configfs, ffs_free_inst()
> first calls ffs_release_dev(), which takes ffs_dev_lock, detaches the
> dev from its mount and drops the lock again. Only then does it retake
> the lock and free the dev with _ffs_free_dev().
> 
> Between those two steps the dev is still on the ffs_devices list. If
> someone mounts functionfs with the same instance name right then,
> ffs_acquire_dev() finds the dev, marks it mounted and points the new
> ffs_data at it. The dev is freed a moment later, and when that mount
> is torn down, ffs_closed() writes to freed memory. syzbot hit this:
> 
>   BUG: KASAN: slab-use-after-free in ffs_closed drivers/usb/gadget/function/f_fs.c:4427 [inline]
>   BUG: KASAN: slab-use-after-free in ffs_data_clear+0x543/0x5b0 drivers/usb/gadget/function/f_fs.c:2305
>   Write of size 1 at addr ffff8880237b1e4a by task syz-executor/11910
>   Call Trace:
>    ffs_closed drivers/usb/gadget/function/f_fs.c:4427 [inline]
>    ffs_data_clear+0x543/0x5b0 drivers/usb/gadget/function/f_fs.c:2305
>    ffs_data_reset drivers/usb/gadget/function/f_fs.c:2336 [inline]
>    ffs_fs_kill_sb+0x84/0x370 drivers/usb/gadget/function/f_fs.c:2180
>    deactivate_locked_super+0xbe/0x110 fs/super.c:586
>    cleanup_mnt+0x3d3/0x460 fs/namespace.c:1329
>   ...
>   Freed by task 17408:
>    kfree+0x1c5/0x650 mm/slub.c:6923
>    _ffs_free_dev drivers/usb/gadget/function/f_fs.c:4336 [inline]
>    ffs_free_inst+0x233/0x2c0 drivers/usb/gadget/function/f_fs.c:4152
>    usb_put_function_instance+0x95/0xc0 drivers/usb/gadget/functions.c:77
>    config_item_release+0x13a/0x2d0 fs/configfs/item.c:137
>    configfs_rmdir+0x885/0x950 fs/configfs/dir.c:1580
> 
> Fix it by doing the release and the free while holding the lock once.
> To allow that, move the body of ffs_release_dev() into a new
> _ffs_release_dev() that expects ffs_lock to be held already, annotated
> with __must_hold() so the compiler can check that, and keep
> ffs_release_dev() as a wrapper for ffs_data_put(). A racing mount now
> either gets the dev before ffs_free_inst() runs, in which case the
> release clears its pointer, or doesn't find the dev at all.
> 
> I was able to reproduce this in QEMU with a small program that keeps
> creating and removing an ffs function directory in configfs while a
> second thread mounts and unmounts functionfs with the same name. On an
> unpatched kernel it hit the same KASAN report within about ten
> minutes. With this patch applied, the same program ran for 30 minutes
> without any problem.
> 
> Fixes: ecfbd7b9054b ("usb: gadget: f_fs: Fix setting of device and driver data cross-references")
> Cc: stable@vger.kernel.org
> Reported-by: syzbot+6227549bd2c8a1ec8ba0@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=6227549bd2c8a1ec8ba0
> Acked-by: Michał Nazarewicz <mina86@mina86.com>
> Signed-off-by: Palla Raghunath <raghunathpalla.0209@gmail.com>
> ---
> v2:
>  - Annotate _ffs_release_dev() with __must_hold(&ffs_lock) so the
>    locking rule is checked by the compiler (Greg)
>  - Fix the comment to name ffs_lock, the actual mutex
>  - Add Michał's Acked-by
> 
> v1: https://lore.kernel.org/all/20261006204202.59604-1-raghunathpalla.0209@gmail.com/
> 
>  drivers/usb/gadget/function/f_fs.c | 17 +++++++++++++----
>  1 file changed, 13 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/usb/gadget/function/f_fs.c b/drivers/usb/gadget/function/f_fs.c
> index c64a268e98a4..996fa0767de2 100644
> --- a/drivers/usb/gadget/function/f_fs.c
> +++ b/drivers/usb/gadget/function/f_fs.c
> @@ -288,6 +288,8 @@ static struct ffs_dev *_ffs_find_dev(const char *name);
>  static struct ffs_dev *_ffs_alloc_dev(void);
>  static void _ffs_free_dev(struct ffs_dev *dev);
>  static int ffs_acquire_dev(const char *dev_name, struct ffs_data *ffs_data);
> +static void _ffs_release_dev(struct ffs_dev *ffs_dev)
> +	__must_hold(&ffs_lock);
>  static void ffs_release_dev(struct ffs_dev *ffs_dev);
>  static int ffs_ready(struct ffs_data *ffs);
>  static void ffs_closed(struct ffs_data *ffs);
> @@ -4147,8 +4149,8 @@ static void ffs_free_inst(struct usb_function_instance *f)
>  	struct f_fs_opts *opts;
>  
>  	opts = to_f_fs_opts(f);
> -	ffs_release_dev(opts->dev);
>  	ffs_dev_lock();
> +	_ffs_release_dev(opts->dev);
>  	_ffs_free_dev(opts->dev);
>  	ffs_dev_unlock();
>  	kfree(opts);
> @@ -4363,10 +4365,12 @@ static int ffs_acquire_dev(const char *dev_name, struct ffs_data *ffs_data)
>  	return ret;
>  }
>  
> -static void ffs_release_dev(struct ffs_dev *ffs_dev)
> +/*
> + * Same as ffs_release_dev(), for callers that already hold ffs_lock.
> + */
> +static void _ffs_release_dev(struct ffs_dev *ffs_dev)
> +	__must_hold(&ffs_lock)
>  {
> -	ffs_dev_lock();
> -
>  	if (ffs_dev && ffs_dev->mounted) {
>  		ffs_dev->mounted = false;
>  		if (ffs_dev->ffs_data) {
> @@ -4377,7 +4381,12 @@ static void ffs_release_dev(struct ffs_dev *ffs_dev)
>  		if (ffs_dev->ffs_release_dev_callback)
>  			ffs_dev->ffs_release_dev_callback(ffs_dev);
>  	}
> +}
>  
> +static void ffs_release_dev(struct ffs_dev *ffs_dev)
> +{
> +	ffs_dev_lock();
> +	_ffs_release_dev(ffs_dev);
>  	ffs_dev_unlock();
>  }
>  
> -- 
> 2.34.1
> 
> 

Isn't this fixed cleaner by:
	https://lore.kernel.org/r/20261120210616.2293426-1-shuangpeng.kernel@gmail.com

If not, please resend and explain why that commit does not fix this
issue.

thanks,

greg k-h
