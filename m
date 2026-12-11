Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005077;
	b=rhPtL4jhQ8InLQH2poZEyUYxHMgEy/QUil5vl/I0nOlyzVXxA0gjPkIAQFQkfDMKCON8
	 j+nGbPzsLq6YixkSJShhbaoA00VwBFcuH0mSFMFDpQyLdqyoFvRM95AW2OCCHTkBoomX+
	 P/bYB5UZrFOnevlm04PlcvAOgklfjJcgjkxfYheSrK+Svn6/qVvkJfYRq9/IThAhPYve2
	 N74ruenFdjOQgz2BigW+iMCf3mMk3AfJaSNqKaKwT6zNAPZcz66Ef6rmLsOU+N+rfdV/o
	 8Y79Fy7+U2Cz0mRXGKdpuOZR1KieG7jMGh5ctYTGINqiT62xUnueV/aYl8la/wrVuVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HnCbo4frm2YO4S98JsRjhHwg5xvlwKeh/UaURqll708=;
	b=rOUK0preh0RGkT3uRz6ZIgo+4rb440T9Lv5DrLtwW2gORmU2bjYS3D96RAllQE6iv08U
	 edEIT67KTS326qpkN1qJcfKG+V9ngzVKMiQuCyOK1qi22XQb6wRB0MOJKa11NvMkH5voI
	 g6WXHQfCgcdzDiQ0OtMl2HULm+m0jR8fKvnMbpKKEEi3/GErTO0UdkEVqOfqXyKVkrZBX
	 S3N5I9KV3a1tTh/GcBkESvDueOVWtmsW7qiKbzv+ot0PpCppSfnDUO18NgNOMMf87axvS
	 nkMEQ/Cv7WLOix5xc//iochGnzqkXx539uyMtFeQt4jdr1hhETmadwWDZmi6M05SrEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lRXD/ZKS";
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1D0D606A327
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 16:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1D0D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lRXD/ZKS
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-49429181ce9so539469fac.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 08:04:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005075; x=1797609875; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HnCbo4frm2YO4S98JsRjhHwg5xvlwKeh/UaURqll708=;
        b=lRXD/ZKSBSNDqwby0AI0VopYJVsUrXaOnXl1d4ZCoJXgNG8szUUAX5fLNin/QPI4jg
         R0N62lwr+h8Ui+aYHSd9/CPDzuMC6a/pY2/IinmRhZV0d5oQcfouMiZB7D2r84u72B8C
         V3dYbM0tUdVtAdyXc1/uMWPt5kk/eE1v2XL630Kzc7MCOnDWn/AADYke0/cMHPfeYVUc
         3Z2RyINyTKtBVaY7p9SuFU32LlqGW652b4Rlkx+sYG3XQwSd4NwHh0S3hETBPKyWBdwE
         cXNvG/JcVxyyGGDc5Q72ec5y1R2zVY3fxXpYvycuQCqt5+6jr1m5n+Hh+g/H3SXL+x4t
         Zc1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005075; x=1797609875;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HnCbo4frm2YO4S98JsRjhHwg5xvlwKeh/UaURqll708=;
        b=TGDyN1MXkfj6IOX5jSlpX3bw4kX/uq9N9ibiHT5VD+t6NBXOkRpmBdh6jm8LBgMfjO
         X31SkLhyjE6wp59fbRi71KJoZbUXM/PQkcgpv8rtp2YERYLDy5deGCk3OUUzUP6JsGr2
         cFScMaKcx+jKbo7eHtlaGzhs5MPsig+4LgnwK42JyULIC4Zav5X1Jtd0FpnC2PJ6ZJq5
         +vN4WbrpQDVOXQamN4BUMwbnXSrVuokfdHR8+s91ymEehuWF3CV0RbjoZ0AW3IBOCD/t
         g8l3BdX1SGf/lnPuMk4J8SRrEneXOBK3CYF3wHiuvOM5jFq98uLYXG1BPzy7Ixfbq+Go
         x/FA==
X-Forwarded-Encrypted: i=1; AL+hErFWL2Mws9X2u0Fknf2WPAemMbbYYs7oiQWlAEfDlVldhdp+RxKHp9WodD60nWciKr/mFwxBaIY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYYmQCAou2Kyi7xC68vl+oT1RatG7hHDKpViH5SWqS+ykvCEbC
	WTK7o+Ecz94T9qrbM2dXtMtZhou4yhIFgUYvnEnK9BmXuypR88toSpAw
X-Gm-Gg: AZFdTZcCpgkJb1OEmUgJncazZRpY8K2VBzVnaZS+M1+MmpJoSE1T/247AjH47YR546n
	QfI9yDofFxbU6VuZu0aLWYCMuVWRAO8Z2RVjFi3TQBvK0RX/GnmtkI8syuVGPKZzCFJmahlCSUz
	TZJ41noMkb8mgaaWdHyiwnpzFWziYQ2TL/HpJ/LzqS61284uKzCV6RKwbs4Q6suwiteOqHVlD6R
	gUMi/92XFfH0Cwu7A8dh2g+/q1+zLX2JLdJ2IYZgOrzQxYsYxBA1OlvSm2TZkQXvFe+kqQ/myoL
	/PDnTKgCUcVZBXQOs0rLDvzp1N1ANtOuA7reELPIVZGAQ2QaPb8vG36If0+ZyqiOG9aq8Hxsfne
	Go7gqEC77EdJ6wIcrUkRjmv1BmXkpZ57zjRC3a/H6v4Jd+Gpv5jMliUGtL9nx6y21FcWFjOqH6a
	8VJouiC8MIiLYRUSqD7HOybGmQpWQk9PiB+ynzgwyH1Lv6oaMHnToGrVMXMe6x0eKC0tpB4Nfkl
	Q2PP8p+/TjLxKBgdsL3xLKJN29onDhRdqcsu93LcnTdrpfAJ1yVae2/DcCzoAs/q8c5PyuDTIWX
	3Av4DsO4yN8AUVe4gOXxIvO1Q5fwVsjQVJuCpN0IB38wwPr5l7i7gOlEloV0+CJAt0HcivIsV3m
	HVt8WQ4+q9G+vF6BNOJ9Ql6LzI2XfV5m1GTGTJ+Rxm/xIxbByKCojqF3Tx1DZnB+Ls8i08KAaOU
	nCaBxh
X-Received: by 2002:a05:6871:8a6:b0:439:a524:a29d with SMTP id 586e51a60fabf-4fabe463663mr2602317fac.1.1797005075489;
        Fri, 11 Dec 2026 08:04:35 -0800 (PST)
Received: from localhost.localdomain ([68.38.193.185])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fad331c452sm2183446fac.0.2026.12.11.08.04.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 08:04:34 -0800 (PST)
From: Chinmay Singhania <chinmay.singhania@gmail.com>
To: Oliver Neukum <oneukum@suse.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3] USB: cdc-acm: do not delay TTY write wakeups behind RX error cooldown
Date: Fri, 11 Dec 2026 11:04:32 -0500
Message-Id: <20261211160432.89872-1-chinmay.singhania@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <dc60ce79-976f-49f7-8e96-288df8296b27@suse.com>
References: <20261210164524.16269-1-chinmay.singhania@gmail.com> <dc60ce79-976f-49f7-8e96-288df8296b27@suse.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Oliver,

Thanks for the review.  Holding the PM reference was for correctness
rather than efficiency (from a Sashiko report on v2 [1] you were not
Cc'd on):

1. With autosuspend_delay_ms == 0, returning -EBUSY alone wedges runtime
   PM: rpm_suspend() sees pm_runtime_autosuspend_expiration() == 0 and
   cancels retries, and without a held reference nothing re-idles the
   device once the wakeup worker runs.  Holding the reference also keeps
   acm->control RPM_ACTIVE across S3 (otherwise acm_write_done() puts
   no_callbacks acm->control straight into RPM_SUSPENDED, allowing
   direct_complete to leave runtime PM disabled and fail woken
   line-discipline writes with -EACCES -- which also affects leaving
   wakeup_work uncancelled across suspend).

2. Checking test_bit(EVENT_TTY_WAKEUP, &acm->flags) in acm_suspend()
   mirrors acm->transmitting for the window between autosuspend_check()
   and acm_suspend().  Because RPM_REQ_RESUME is already queued on
   acm->control in that race, removing that check from acm_suspend() and
   relying solely on the PM reference works too.

Would you prefer a v4 that drops the EVENT_TTY_WAKEUP check from
acm_suspend(), or keeping v3 as-is?

[1] https://lore.kernel.org/r/20261210154209.78149-1-chinmay.singhania@gmail.com

Regards,
Chinmay
