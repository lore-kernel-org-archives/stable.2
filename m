Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797095298;
	b=D39KJm0EfBIA12cAHhndp4afixyUHZ+vd8Cv7rPUuitcm67LO54BjxbhiVQX2IT8EedT
	 2ZQ3FFejP41KPvBmxhmfXqQQd1A9dccLgPmHGjeVqbRfwruXH8gCA23kpPY6rn52JprX2
	 Q2gAGrI2yCUzK42g6kyUdGFKi/k8I06gVPUlRI8056ejyEAsfraCL3OXurHS1bo2Hjwwi
	 Ya/5CMUWsCQNiEcDGiYG2diqxgjqDWG1cLj9fZDpILwBYK2xbf2c0tShQn9yBPvJ5a5Ym
	 Aj6Gb4qfv4X6Pk/pnc5wMe72kc2Ki1b/z5+8wcuwYJrg0PDf4nsAn6nuFvv4fmcSl4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797095298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=M34yeVMET+/ApLM+udE5HbYIEjEmAMYtEWwy3QcSpy4=;
	b=jLPTj45jj/0OzIgGI0+ibZ/K/tpDS7h/YkwOY/AUgDmH/nk0VPpgBBAH/deC+MHo35dq
	 a7qU0xDgh2yf6hHQzWnzGFPJc8b8+D2lcqUI3sF+OOfxRrNM+x9uvtvhN+z5eOxyEprR8
	 vl2PhXr3EsYWvqfRhuZexoPj5uQyffj31DnLfWOg1GLvv/3HxfiO6q6PvsBStxte9Hz8n
	 SofUABt6N4p7K1Yg/HXKYVdpU2KR4+zLSm8zH5KITXXs2YUWYBNvgZnG9Wd8OS9PX8xpm
	 EGbV6STuKxqwPwtKIbfIKFEBJQL/EHmOuZe7awV9Q5qEgcCo7zG4KTAwmyQuG8Fyzsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=t+u63IGv;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9668D606A327
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 17:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9668D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=t+u63IGv
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-91e7af9a67fso13337806d6.2
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 09:08:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797095296; x=1797700096; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M34yeVMET+/ApLM+udE5HbYIEjEmAMYtEWwy3QcSpy4=;
        b=t+u63IGvQIp2RQKnlR9xDlK3qtPLVuFt9gQahJN76OODOILFljjFGHqStJMpBqrLgp
         dUPoaU+7r8bJPjHkTw1Xs0IYDPQJFwgRwp4uC3HcaPvfyrDOwV3vkv5/4EpaT5hiWRUs
         tN39XzdeY3Eb7dFIhwDhD55ijpGim3M8JHCSQuudy/FpyKERtjoYHaAU5ioztco+V0L0
         HcRr9GjWyLqQnHk/ai2yA91YRnePXYrQBemiJKHabuPN3SC091NLKj+nfliXPdy/l8Dl
         q3ax9eSIW5fGt5Na39+TEtEAP3oSMgWxLJJr8d/Na7AI8kxOlG5T6HxAlF2WYeH6ay2f
         as1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797095296; x=1797700096;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M34yeVMET+/ApLM+udE5HbYIEjEmAMYtEWwy3QcSpy4=;
        b=VsVSQuztW4lGxkjt4INojRku2GIZcVbmVEx04/TGP2wV3JMB/dKgT+JkG7k2aubI0o
         v4Ur18krT5hLfSNIKhg03XjTK82YrJu1HRg0mNPo7lh73T/FyRN9wfi0wTGDWOpVmjrC
         tIJmi89JgLtkA0NGK81KPJmUOTZd5LfnVQJ1LtUlpC7qN0YDH6iklmTSzihB3U4Q2KTp
         orZe3jM9dExXccO5FRTfgwfesiyvzD/Phdiwl7rjz16CcznghpaSxa+mSxSqAj527nH3
         Hhbr+x5gg+rkiXElAXWzMNLIMAko5XwU+qJLHWUGy7O25DHrxZIDTEJ/rgiKv1fPR8zS
         /dSw==
X-Forwarded-Encrypted: i=1; AL+hErFrZ71sgUaMrERM/S2e9+TfuM4RpUCEDR18kOxn0v9tZXe6PxcN346ZE7Mg6O4qvyQPQtOSxlA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkqkDW6KF0jknOxVI0TS3ZLPSVya9LC2xpHkfKHym80c1K07nu
	8UE80TWxwbkfQJEsbhDf0oNr1+6V6pspteXiNx+9mFo2zFyJNP6lNNSy3yZmJVbZKA==
X-Gm-Gg: AZFdTZerYWsg0VzFoId55xGjBFSi8HdyBLA0WNBlWaNMUYuwAs8KpJ4eExTBdNMU5tq
	id7ZzKtHN/IG/pJIKoQ+oSnX3Pg8BjHIiPaCf7dmQHB0emcefCkmwJ6BKhsOIv5mICSEjcCCkiK
	0sswwje+JquvKAFIa8t/oknpR7XruskKJBoOB6XMMmGhH1jYO5YR5RwOhImLzhtu+dFJuXA21AE
	0mALlgnM8ADGFFCA47ivzmf7w4lxhnbjTnZThut1lvFDMwOhgpOIvLYI2T83AnBLOGSNZ6ltIgS
	CSZmYuXeCzryQ0yZU5DyGE4zU8iTKl7LwIR7EnfeqL2KOvb+e9Ue7d0b0P0RXxJkJZjqhVz6jZu
	Wwr8qAZZiAhnzZ4RrMYi7UDouUvM/O9IANgJvTi1gQ8TZgscdyA2X1PyCahiulqnFNTioycJtO0
	qnDcrzyC0MEvBHuRYYeLhASpZjpjzNDjElNZrC1spGTuXQYlTZzsBbB80uVgqiMwm4cjVMeFAEF
	mTU9EIiSOi2Lqfq5DyrCfEgXrb7yEuNHkaainFSqs8KK2HWGNRs8/6JIfA13s07utmqUEy0a0kb
	YgPOlFNtVqHB6Y+wGEAlz6bCirVWfVqqzxryLcZG3ESPsoKpjxc=
X-Received: by 2002:a05:6214:c66:b0:923:d044:964b with SMTP id 6a1803df08f44-923fbeb0144mr24938216d6.6.1797095296335;
        Sat, 12 Dec 2026 09:08:16 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::9a34])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f11cc0sm48810366d6.39.2026.12.12.09.08.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:08:15 -0800 (PST)
Date: Sat, 12 Dec 2026 12:08:13 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	"Jiangong . Han" <jiangong.han@windriver.com>,
	Kees Cook <kees@kernel.org>, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] USB: usbmon: initialize mon_bus0 before cdev_add()
Message-ID: <2b7cf788-a064-4409-87be-5668330a8b1b@rowland.harvard.edu>
References: <20261211145241.1633984-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261211145241.1633984-1-yuanfuxie@stu.pku.edu.cn>

On Fri, Dec 11, 2026 at 10:52:40PM +0800, Yuanfu Xie wrote:
> mon_init() publishes the usbmon character device before it initializes
> mon_bus0.  mon_bin_init() registers the device region with cdev_add()
> (drivers/usb/mon/mon_bin.c:1425), and minor 0 becomes openable there,
> while kref_init(), spin_lock_init() and INIT_LIST_HEAD() for mon_bus0
> run in mon_bus0_init() (mon_main.c:305, the three calls at :309-311),
> which mon_init() calls at :350, after mon_bin_init() at :347.
> 
> An open() of minor 0 in that window goes mon_bin_open()
> (mon_bin.c:678) -> mon_bus_lookup(), which returns &mon_bus0 for 0
> (mon_main.c:330) -> mon_reader_add(), which takes mon_bus0.lock (:41),
> links into mon_bus0.r_list (:54) and takes mon_bus0.ref (:57).
> mon_bus0 is a static object (:28) that is still all zero: the lock has
> magic 0, and list_add_tail() adds to a head whose prev is NULL, so
> __list_add() stores through a NULL pointer.
> 
> Observed on a v7.3 test kernel with CONFIG_DEBUG_SPINLOCK and the
> unmodified usbmon module, with an open() of minor 0 in that window:
> 
>  BUG: spinlock bad magic on CPU#1, dd/87
>   lock: mon_bus0+0x10/0xe0 [usbmon], .magic: 00000000, .owner: <none>/-1, .owner_cpu: 0
>  CPU: 1 UID: 0 PID: 87 Comm: dd Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
>  Call Trace:
>   <TASK>
>   do_raw_spin_lock+0x160/0x1b0
>   _raw_spin_lock_irqsave+0x48/0x60
>   mon_reader_add+0x29/0x1c0 [usbmon]
>   mon_bin_open+0x1d0/0x270 [usbmon]
>   chrdev_open+0x159/0x370
>   path_openat+0x96d/0xe40
>   __x64_sys_openat+0xd0/0x140
>   do_syscall_64+0x116/0x5f0
>   entry_SYSCALL_64_after_hwframe+0x77/0x7f
> 
> Move the three initializations to the top of mon_init(), before the
> first call that can expose anything.  They take no resources, so the
> failure paths below them are unchanged.
> 
> Fixes: ecb658d387dc ("usbmon: bus zero")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/usb/mon/mon_main.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
> 
> Tested in a QEMU guest on a v7.3 kernel (c03c1a14507d) with KASAN,
> lockdep, DEBUG_SPINLOCK, DEBUG_LIST and BUG_ON_DATA_CORRUPTION, usbmon
> built as a module from the unmodified v7.3 source.  A test module with a
> kretprobe on cdev_add() held the insmod thread for 2 s after that call
> returned, and opening minor 0 from the other CPU then reported "BUG:
> spinlock bad magic" for mon_bus0+0x10, "list_add corruption. prev is
> NULL." and "kernel BUG at lib/list_debug.c:25", with mon_reader_add()
> and mon_bin_open() in the stack, in 3/3 runs.  With this patch applied
> the same trigger opened minor 0 with no report, in 2/2 runs.
> checkpatch --strict is clean, and the patch applies to master
> 07aa4b02beee, where the order is unchanged.
> 
> A reproducer is available privately on request.
> 
> diff --git a/drivers/usb/mon/mon_main.c b/drivers/usb/mon/mon_main.c
> index 600c9de84c7e..c040ed6bec2b 100644
> --- a/drivers/usb/mon/mon_main.c
> +++ b/drivers/usb/mon/mon_main.c
> @@ -306,10 +306,6 @@ static void mon_bus0_init(void)
>  {
>  	struct mon_bus *mbus = &mon_bus0;
>  
> -	kref_init(&mbus->ref);
> -	spin_lock_init(&mbus->lock);
> -	INIT_LIST_HEAD(&mbus->r_list);
> -
>  	mbus->text_inited = mon_text_add(mbus, NULL);
>  	mbus->bin_inited = mon_bin_add(mbus, NULL);
>  }
> @@ -342,6 +338,10 @@ static int __init mon_init(void)
>  	struct usb_bus *ubus;
>  	int rc, id;
>  
> +	kref_init(&mon_bus0.ref);
> +	spin_lock_init(&mon_bus0.lock);
> +	INIT_LIST_HEAD(&mon_bus0.r_list);
> +
>  	if ((rc = mon_text_init()) != 0)
>  		goto err_text;
>  	if ((rc = mon_bin_init()) != 0)
> -- 
> 2.43.0

Acked-by: Alan Stern <stern@rowland.harvard.edu>

Although personally I would have done it the other way 'round: leave the 
initialization stuff in mon_bus0_init() and move the mon_text_add() and 
mon_bin_add() calls to mon_init().

Alan Stern
