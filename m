Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796774327;
	b=yGh9yAKT/Y1nH/P0iOkRLyqxpRD8dKguGawOqJHRzcTt6ASQn/ivsdNIZmoD7/UuTHXd
	 A1y5IJn7xZ5STxJ3zPp9vamCOPgxOpufF/SFL0k7zPwokzVoVJt36EUh2QTgS0jhM3hzN
	 lWxtuq6+l/BMyS9iNxqNR4IrI7G5jWcw8tkv4cQkOwClTiZ3s/92+rQ1SNyEP6uCpKYxZ
	 7J09HkSLr8ntIAYnz9gsKfW7hr21P1c/3+b36W65Y4w0wS+9wfOhs9f1TtCf4DHUAOQ3E
	 lwywukk60lHFuSKPmon0OCGnfB9y4RAcAKMVKw8b/79e01zxXSpduOGm8sEOM4xe4YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=MPLFM/44gBsBQ/9M9b2V3iLN2pJ/pMGHkPBk9uhtLP0=;
	b=A72H9ZD0UFCEjLRS3rk6aY1Kzg0NGNhamnTi6CXv/uTqEeOH83hL8J1TafzNivfLWuO/
	 v6JIf1INfol2zpNsFmOB5xJ/JQxVtnNHKFmOzmYlaYs9GbP3mCkTy23Fw4WUkT5pJFvcQ
	 YI2GTTgKgVXCvtyNCSPm/Q5t7RJyeyfgL15v1FQD6ESR6HulFUN0C5IoCh67m3B190oD9
	 hRkM/Zon1Nwtya8kotL2sBXTd4PqnLpe29dZCwG9GPpwh/cQojCeXXeE7ibU29iVoitPa
	 1RjfR5lUsjMO0+JobbOsUUwB5hvA6eY67WJzoutJ5+bxPPRzK4lAAvXjuUaWIq8iSUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=k6BIKblQ;
	arc=none smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEEF9606A333
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 23:58:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEEF9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=k6BIKblQ
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67c58f18765so260291d50.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 15:58:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796774326; x=1797379126; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MPLFM/44gBsBQ/9M9b2V3iLN2pJ/pMGHkPBk9uhtLP0=;
        b=k6BIKblQwSQY06Osce376X6olBcjtsjuv22PDOjDDRowWrxHr07FWr5Cox6gELgsjw
         P3KHdiAW1SrU8CCqDvYJZwkc3fLT+83suM887JTIsmd129yXwSIKRxakh9qTiVgYc1NP
         JT1deJ6GAYhhKtx95Ab5yF4Wri/QkJ43VUqPgxoBEsi4P/aNqZEUGE5lXSzRB1DCG1SN
         KQ2QWzdHIq16bDQFfJj1yMOKZZ7NAafnsTrdrhYn1YgCn+rJpciI7aFsGTyv+EAbyFfq
         rSMii33XikfVAVkEf6uUtjTPoDoHfcMXUXemhc8JguYMOCrolD7poPuFnbxtg5olp6dA
         ACRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796774326; x=1797379126;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MPLFM/44gBsBQ/9M9b2V3iLN2pJ/pMGHkPBk9uhtLP0=;
        b=Hs1fQA7injQzO927kkgABSJJDWpexnvzhJ2kuDZrnR7wviNtm76Nbrzn3tlp1+Wdny
         hFDBetK/4djIs8yNEXUourVHzippqjVfEet//kIvf+LNkF/yj+htF4xqpkrUkXuRWiIY
         J0VkITg6mNiig+f3zn1YqxesOmo4U+j8SuPHSECKyxKT10h45s9wJ+OYaGUBi+mfhm5t
         TJEY9bl69tdGlOyVCSAiA9l4LohxnZvViO6Fa2OaIaGzhNaA1c3kj4f5bk0/qM0dEUHg
         88yBneXaIYao+JUOzV83a6zIuKl6Aq28pfTESRp66IBbGry9oXQVbU0UUcJFmYox7mAw
         lPDw==
X-Forwarded-Encrypted: i=1; AL+hErFUMoa7iwX+iGMg/6cK/tMGf/xIHnejq1EOOS5PKbszHx5NCHZqFQ0iogTMokaeKhpkTUVIdrY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGi9LWLVbsl2HjPPVJ47J3zibj6UxCQMZAz4Y6APwCEDr7yqmoM
	y0qKUr37xUxN7oJ2crwPZyk743tPW/Ck3VlRhrg1aHTUHVnB2nma+jzAe84FJDmb3oNo7kMaAnA
	F+fRqxA==
X-Gm-Gg: AZFdTZf6b8BrE152cmUuPBegBG7fZn91DiR4PHVUECO6lwi9MR67xdfw6LA9bjVmhvW
	1pOpd1LmqjgSWyozChUVZjvBI99m/ILCdw9mVVpmo+VinuIZc+ZEdWHgyTuRHcjGzO5hvsHwxzg
	8OnNrz7LJ+F407CVCDi5pGBATJAmrrx76opLq6UdBdVL9QEVHmi1gpH9TaAOuSyOI8Nf4n89i7d
	2qdrWenibwxVnDhCW+nAyQLHFlPM4iGzb9CcusyASDMluiNXXWntL/CNi6Ie3h5lZYCywCsLIIG
	D10ttDplDZfPqfORHyazSvgvUJfho6PsZlaxKDaHGS3eBfJkTgf+Tfq1MWw3gIrBe0oGGTBbN1Z
	i7WWv1pHLXnFCOTCQCFfEqvrBX2j35SCVQSZWVCg5Q7/TyKLAF+BdgpQ78tAm4NMUmrIp8Hp83I
	Tdi56a3HtPkkwUwkQlFDt7hXURq7irdNwVJEBaBMB7uwVZBgLef9U5FN6Lf2PA+L4hqA95m3u7/
	tj6vYMop6xWttxVol0imuyhqDrpMqid6OQOPRPGQnylPFV3epLXXfF3V8zQOf4WRF3Hxvnteln2
	jYrGfEZfLS8HV2+QSpIVTnnDQRa/D0YB2tk8IS+VaDbiN2SkRHW3u+yt8msALO92W+UfYky3
X-Received: by 2002:a05:690e:1382:b0:67e:8104:6765 with SMTP id 956f58d0204a3-6802dae3386mr293491d50.89.1796774325582;
        Tue, 08 Dec 2026 15:58:45 -0800 (PST)
Received: from toolbx (104-53-165-62.lightspeed.stlsmo.sbcglobal.net. [104.53.165.62])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802c36a06fsm558362d50.3.2026.12.08.15.58.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 15:58:45 -0800 (PST)
Date: Tue, 8 Dec 2026 17:58:43 -0600
From: Andrew Halaney <andrew@amutable.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, 
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] tty: don't spin in set_termios() when a signal is pending
Message-ID: <axiWsNJmlqQSpsFN@toolbx>
References: <20261208-work-tty-set_termios-v1-1-508f9914b7b0@kernel.org>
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
In-Reply-To: <20261208-work-tty-set_termios-v1-1-508f9914b7b0@kernel.org>

On Tue, Dec 08, 2026 at 12:37:27AM +0100, Christian Brauner wrote:
> TCSADRAIN and TCSAFLUSH make set_termios() take the tty's write lock so
> no writer can sneak in while the termios is changed. If someone else
> holds the lock we sleep in mutex_lock_interruptible() and if
> tty_write_lock() fails we jump back to the top:
> 
>     retry_write_wait:
>             retval = wait_event_interruptible(tty->write_wait,
>                             !tty_chars_in_buffer(tty));
>             if (retval < 0)
>                     return retval;
> 
>             if (tty_write_lock(tty, false) < 0)
>                     goto retry_write_wait;
> 
> But wait_event_interruptible() only looks at signals when it actually
> has to sleep. If the condition is already true it returns 0 right away.
> And for ptys and virtual consoles it is always true. Neither implements
> ->chars_in_buffer() so tty_chars_in_buffer() always returns 0.
> 
> So once a signal is pending wait_event_interruptible() returns 0,
> mutex_lock_interruptible() fails right away because of the pending
> signal, and we go around again. We never return to userspace so the
> signal is never delivered. That includes SIGKILL. The task spins in the
> kernel at 100% CPU until the writer drops the lock.
> 
> Freezing doesn't work either. The freezer sets TIF_SIGPENDING as well,
> so the task starts spinning instead of freezing and freezing its cgroup
> doesn't complete until the writer lets go.
> 
> And the writer can hold the lock for as long as it wants. A writer holds
> atomic_write_lock for the whole write() and sleeps with it held when
> there's no room. That's the case when the output is stopped with Ctrl-S
> or when nobody reads the master side of a pty. So any unprivileged user
> can do:
> 
> (1) Open a pty pair and never read from the master.
> (2) Fill the slave from one task. It sleeps in write() holding
>     atomic_write_lock.
> (3) Call tcsetattr(TCSADRAIN) on the slave from another task. It sleeps
>     in mutex_lock_interruptible().
> (4) Send that task a signal.
> 
> and end up with a task that burns a CPU and can't be killed. That's a
> DoS. It can also happen by accident. stty(1) uses TCSADRAIN and
> getpass(3) uses TCSAFLUSH. A signal that hits either while another
> process is blocked writing to the same terminal is enough.
> 
> There's nothing to retry. tty_write_lock() is called with ndelay set to
> false so it can only fail because of a signal. Return its error like
> its other callers do. The signal is then delivered on the way out:
> SIGKILL ends the task, with SA_RESTART the ioctl is restarted and goes
> back to sleep, and otherwise tcsetattr() fails with EINTR.
> 
> Fixes: 094fb49a2d0d ("tty: Prevent writing chars during tcsetattr TCSADRAIN/FLUSH")
> Cc: stable@vger.kernel.org # all LTS kernels
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

This makes sense to me and is easy to reproduce based on your
commit details. I can easily repro in qemu and with this I no
longer can:

Reviewed-by: Andrew Halaney <andrew@amutable.com>
Tested-by: Andrew Halaney <andrew@amutable.com>
