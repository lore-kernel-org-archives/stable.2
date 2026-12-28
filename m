Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798435868;
	b=QzX9UkKHpJLxGMCrD+9LXlNeSJ4qnzESLn4hSGTtZwfiKVnaC+/UPwDqO7V6W+YWz6WY
	 tPQMmBn4U7BV3dPojBuZvyM5z9ZpuZvhisI/bHg9arghKRnHIwYOguEAwST/3CgRoPskK
	 ryaolFBShAWYx6KlKSPp85MyxZLKFDjkrN8RSMa8LeRGotrWOHYZlJ0U7qSY7Ub+2KVew
	 vhTIT1aeJuH3lzDdCVdkZKhrQMvgDWfGOE8okU7ctvf8zXCiWG1Js7Qz2b5VlyNFhgKCd
	 Fg8izBanWlvhNeV2b3JAYin66FF9eWiZqUhzGliUeQG6JTGpBhCruEqkFMDDsqBrj3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798435868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HPpF7nnR4BVrxQ9tOTgwdXc58tb3LcleMkWIVrd/Wr0=;
	b=g0vAe1lYC/dw/ogo8OEDzoMRTW1FLFGwFuR9oH01qxKq584akK0cRCrIQ2Nw+1Nzye8g
	 4ZaXi5pIFmxa2fgwU3J7pphLlo5pzyiqLRMm+rGw0hhINBgNKJiqx2NGBZYJ/mTyywI5M
	 PiRo5ksTH7g/dPn3cE6SHJtVJsKioIgqKhWm2riNrxJZo6xVlTaPhSjyR0632BFJkbsok
	 TV9jFFC9+YVIaPczciGSzQ9EdqMhvu2m4v/dA+6T43M8RVcoOGUANiF9RyuyCJHnkYOJZ
	 bZS6Kc8tjHvBIzz6Ot8X6YBIjnck4E3PGEhZTorgkiYktZ/C/jWKLNNmt//gKAKCTqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LV1dBjPg;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4F37606A683
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 05:31:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4F37606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LV1dBjPg
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso2028678a12.2
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 21:31:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798435867; x=1799040667; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HPpF7nnR4BVrxQ9tOTgwdXc58tb3LcleMkWIVrd/Wr0=;
        b=LV1dBjPg4qusxBLxNxdCoP2H2WYfRhCQ6x9w71jlH50bK2e67lQ/twMGgG4CsQ1NEc
         KNetFBZjFvRU3DldAz3BfLhjrIIaEfuKWvRgkX4WK9r1M0NONycW6CpKgvOgRWnAiMpF
         xIuJGnhVG7AEWWOX87jIsEjvTexStbINp+ByG7CCldHT/DxaBsjlKSbK63iYYIQaO2vC
         pZO8x4eoZAZy64+XOQXi98JVxzOXJbdcPfN5dYpE+f55/Mwi0iDnSXvgYdVIuPtlM/VU
         7uW9KT8WB5puT5FA/VOG7wHlQKwocwazsV5JibfgBwhLbmZOKkpi2FFpInfi5U8TWhyr
         Fvlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798435867; x=1799040667;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HPpF7nnR4BVrxQ9tOTgwdXc58tb3LcleMkWIVrd/Wr0=;
        b=Gji1GqCZwlVtKZfOqmKFBV445ZZ2jnaC9vyxv0tC7rmHEyxmmYkZlVPcYppPbCe9S+
         P1KtEvsFKr45dQVfeYH+cWx/RQ286yA6FrFU44d9boAPqxRexC/C+cFXYSYy37ChECCM
         dS2a3aPLf0qqcOa1vameavTAjdfpEH8qSHtsXxUmmlCdUcjkk8Ksol2T5BVJ4uM+HKQu
         9KihWYh8JKgXSKZgRb6zDq0ciEV/d4ulQUkSGo3R7g0/vBWwEOexGgsK3rj+xyF7rF9+
         z++I4T0lW23RzZyA00NZRxpSJ+ky8jAq2pPsIeW+0oq1O144/+ah3zmVnZGT/VoGuNrK
         cP+A==
X-Forwarded-Encrypted: i=1; AL+hErFBd9l8k295z/PZ5x43eB+ghW016imekyW2nVDv6Ll0FoUnyGASz20m6gM/A9k3Dc7d0nssKgU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8AgYvWBluaTXqnz+1WJFzwPRLmpHyvjbf/ZQvVtFb6aZWVvfq
	LkjxGLkxgRp/8dxdn1mt+I15NWWsvYNV1mTU20okwt2JRRVjpm+GNj6k
X-Gm-Gg: AZFdTZfSzPX42LGhR+9K8S8+yRykPD1WOxeMiklCjSMlKrsgkauDj5L14jbZwKbqd4U
	LjhJPm3k0Lw53l7KEGl/UhPmfBlcXtw8hZW88TFulYErqhh75FeWWi1nM9yUpz6U1gcWBVoLkq+
	KwL9d2RL7To7QQDggUu47Y47mycqjCkzZXanr1ovf/SF93H+GHFkWO8sJ2ZskgOLp0sp9HDhCM2
	viH/xP90FV2X7bDRGU7cPQjp0eavG2GzeBmWFzUMHE5jmcWP8G27MuiQmzxq7BSxOnCxvoGG7Bz
	OLCYRimppKdcGSyWx3o2hZsu3ej7rnSHfsMUpi18cybzyAaPLiLbKlBojd2TtM9Og+jfI6o4Cs0
	dLHDpG8/8xLpnO49YRyJG/zjRjVXAS7SqU989pH2QE+Tgtf4maNkQPoLAuBTZfIis1dhGQH/kRH
	4XWFeFxotdOg9BeuWi3bNOathFQoQunV+Dl4MSuvv8HCYiS1CZbn7lIHHMPt5Y4Bt8PU+fjlHq9
	ADsqbb1h/w+zmRIw5lK+Wef8j7NZZEaF9MxQ7pCQT3ZGMiMklQWZFPAjnzWjudu82CK+Xd2W0hs
	qCvf8JpdBDhH2weW7nxi9x9VkUpnYNf15j3qdK+LzQxuL0UQp9KzeVZIzA10ax39/FA71MnP8Dv
	4BiOP
X-Received: by 2002:a17:90b:39cf:b0:3b3:ba43:54c3 with SMTP id 98e67ed59e1d1-3bbbb4672camr12814089a91.33.1798435867042;
        Sun, 27 Dec 2026 21:31:07 -0800 (PST)
Received: from localhost ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm22322529a91.4.2026.12.27.21.31.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:31:06 -0800 (PST)
Date: Mon, 28 Dec 2026 14:31:03 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Wahid Khan <wahidzk0091@gmail.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] ntfs: don't pin $DATA attribute inodes in
 ntfs_writepages()
Message-ID: <azH0F0eoiYTqOSq1@hyunchul-PC01>
References: <20261228005939.1991017-1-wahidzk0091@gmail.com>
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
In-Reply-To: <20261228005939.1991017-1-wahidzk0091@gmail.com>

Hi Wahid,

On Mon, Dec 28, 2026 at 06:29:39AM +0530, Wahid Khan wrote:
> ntfs_writepages() holds an extra inode reference while it submits bios,
> so that the final iput() of an unlinked inode cannot wait for writeback
> from inside that writeback.
> 
> A named stream inode is unhashed when the stream is removed. If that
> happens while the flusher writes the stream back, the iput() in
> ntfs_writepages() can be the last one. ntfs_drop_big_inode() does not
> keep an unhashed inode under I_SYNC, so it is evicted, and evict() waits
> for the writeback that this worker is running:
> 
>   INFO: task kworker/u16:1:48 blocked for more than 20 seconds.
>   Workqueue: writeback wb_workfn (flush-7:0)
>   Call Trace:
>    inode_wait_for_writeback+0x219/0x320
>    evict+0x2e1/0xa00
>    iput+0x680/0xb20
>    ntfs_writepages+0x2bf/0x350
>    do_writepages+0x234/0x560
>    __writeback_single_inode+0x128/0x1760
>    writeback_sb_inodes+0x6ce/0x18d0
>    wb_writeback+0x224/0x9c0
>    wb_workfn+0x126/0xc80
> 
> The flusher never returns and later sync() calls block behind it. An
> unprivileged user with write access to one file can trigger this with the
> default mount options by writing a stream with NTFS_IOC_STREAM_WRITE,
> calling sync() and removing it with NTFS_IOC_STREAM_REMOVE, in a loop.
> 
> Don't take the extra reference for $DATA attribute inodes. If the remover
> drops the last reference, evict() now waits in the remover's context and
> the flusher finishes the writeback. Base inodes and index allocation
> inodes keep the reference. A stream inode holds a reference on its base
> inode, so the base inode cannot lose its last one during stream writeback.
> 
> Tested on ntfs-next with KASAN and lockdep: the reproducer hangs within a
> minute without the patch and ran three times for 120 seconds with it, and
> once more with a 500 ms delay added after iomap_writepages(). A stress run
> mixing stream removal with create, write and unlink of plain files was
> clean. The hang also reproduces on v7.4.
> 
> Fixes: 77dc384207d5 ("ntfs: avoid self-deadlock during inode eviction")

I think the Fixes tag should be changed to the following, because
the issue was introduced since it.

Fixes: 48996054b706 ("ntfs: add named stream ioctls support")

Also, please update the Fixes tag in the patch below, as suggested by
Sashiko.

https://lore.kernel.org/ntfs/sashiko-outbox-289873@kernel.org/T/#t

--
Thanks,
Hyunchul Lee
