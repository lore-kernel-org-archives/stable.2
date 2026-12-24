Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798119291;
	b=tsD7FkHdYdAVyAOxTbMewOv8Xp3Nykewayeo5OaybPkokmz7rDzr02lGefpkobf+N/wP
	 KQMIMe6A/rGLHcAMaZ1zYfjm/h6CBfdJwmYNLD82dIpAAWmd3tCnjsfibhj30XsBufLu+
	 LgY7sPxw6cOyGKnZ84ZexMvYV3QTCWQCnZq8I2BHCp/jhTmkNoWDXCpcxpunbfDHSjC52
	 e1jSUOfxzQ5DbvCFc6RJl0EyCEvl+8MXHSG9WhcgHghpQsc5qSzEywcjQqicP8taOzOEO
	 lOdiVa+k6E6UrjYB8Zg5sIqvHxx2A1vU8SGAbWX6q6VSl0a4vZOw2ZmBnUNGXNHuQZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=LOT/0J4BSOoGeX/L6AFZ2dAQ95MH6l9h/bFIxyl+I3I=;
	b=sn0MkprEpYNKtD9Ij9sG4XPa0aCeaBAAjk31HGyueZjPboYc6gwDwhXjJ01WXvzj3vt6
	 de8Qs+/WDr9M0c+Y1HVt6ryThT2kqYEMFPonj2YPi/2miFyFM/o2RjshoAkIZmX3QbKPa
	 IghmJgwXgdgE97Q27h8arcPIjF/BRBL+C/9DxP94klG+jzrfRLNJ3DTR3oilwYoIXz/xF
	 Ai6Nuj0JdktEhFxwsVKIuSPlrFYHW7ByaplfyOhQqkWUwf8nQ3orXz+tcEcnkYULqVmzQ
	 XQyVSf/6nZvD06FuiMhm8BqI08kocboj+NkRLud+5E3NuLKidPhm/YlI1gatAiafeMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Zs+0Dqt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3504C606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 13:34:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3504C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Zs+0Dqt
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3c3a4fd233bso14853301fa.3
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 05:34:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798119289; cv=none;
        d=google.com; s=arc-20260327;
        b=OrD1Igx0Eh1k34SC+vKuw8X7eEmvUYBVOZsFnLLaIByJ4cp3qahJr0HRITus1Qw3lI
         mD1t1m2nGGhXFnvPpcleodKXdBorze13JjXuBR13Rnkf5noi1c2gXzZPmeoRldtNnE1K
         zvjWyprqIrujDCp7wBhreomYHA4s//C6VaXyp2iVnAQG07N6/4k1aosqHdgoKlikx5xF
         Ga19MhgmwzJjwCLjnVUWNGWrIXzKRJe3T6doAJIumHDqd/GBE4sKeUjwD4oaGNwfHqoh
         3ZYilBlG4amMYyWlWMN03/10UUmDrN9zlq903Frm0g0ppUrc2wMVkjFz9BjsMAfGCg1g
         J0pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=LOT/0J4BSOoGeX/L6AFZ2dAQ95MH6l9h/bFIxyl+I3I=;
        fh=WCXuBwwUqMmGw9iGkRVzHPCCxgQXHMfj3v7DER13/zw=;
        b=j41D1j57Cw6mDcjK+kyM6ZYWaF4nl5ZxVj7C6MW7wL5pFpzPscQ9Wz0M4V3HqTj/J2
         9o7EpvlhS6cus6QuLAQ+lG5SrmWdynxXJn538OvmeCkRf49mgZsKhHJaVTRpkZdXUnNl
         /ly1yFVZGCNcswh3SFOGZzOEO5rglHjYSN4j7g1TrYrAg2vl0IDz/tpSV4QlEup5MkaW
         q4Wmm2yUO0KEKnlAC9o2MdLxq5/OSnx83lTs+Re5JhVxz+Kfa72PxkcnQ4znqKDV90VR
         QYKvOFCXbXlKASWUukSUq0TMP1z/EzLWDJKHHzveH7eKdrcuXV/kOC8Tk7BldUMJRBOb
         XwSQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798119289; x=1798724089; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LOT/0J4BSOoGeX/L6AFZ2dAQ95MH6l9h/bFIxyl+I3I=;
        b=0Zs+0DqtGJRzDV+rvr7ZIGIp39a/Xe9zaIhYyXunEyqfE6TtWbYtqWAlEZAc7qvxSw
         yPcvzqtkRNTbCEhCP/8Wgc1YD19+KklYFyWQT/DBnRBZbDtx60WvY/h95P7XGlbbXcd8
         vEgyvPH7WllwyPPaO9FPKo25WGbXkwKISodC/Ux8n0kGcvvwCy2XZlyHplfbww0kKr2m
         YrRg+f1DtlIDOXyhz0hPEDaUGxScEo8rdv/bfMfcFAZauMRJD615xap4ROjAKQkeP0PO
         AqSNutJSE1Dbxbl2k3LB4O7NOFAde8vawoYCjVBDMTQVbbDljTPHttN+pJn6Ccz43wyj
         D6KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798119289; x=1798724089;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LOT/0J4BSOoGeX/L6AFZ2dAQ95MH6l9h/bFIxyl+I3I=;
        b=1hxqaAAMf4jrAE6AYQ2JLfaF5+opWWvgMi1c0G89Cnd7H82G7mcxg+GH7lsiTUfxLQ
         hf8oTibLdvP07n+B6u7dDdDyBhPOfsHQ1c1WjB744IqVaEoSp+OK87cxUGjEPw7c7Woi
         KnQPHoS7aAW+7IKXeYxWsPmYC+uyundGbsMlyLCAhESoi8JCTuHNOI+IfLTPjvPvGr5z
         8dthTYE8D0nKWR3l6s5nkBP8nrenh74EVrWUXqwzDJBUEtUypLCjCQ30WIAPM6a9Pqww
         VARJWqsz3Bumq1mJPLmUfPmaTRtLoPRT26OmUrDU/lt4LxAcJBISgJlpRcPj79yLe4+x
         IASQ==
X-Forwarded-Encrypted: i=1; AL+hErF6f56caTzw5YvSRJ+b6n6SS5kyo4Ve5hhmS4Be/xbsYrGPhjcH6uEgjw10Ga+9eDXqs+QoRBw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtVFCDc2ewB9v+/TY2g4OIRV+YLdJ2BUuRLnvbtXlhftEQNbPO
	YkKu7BZudi+0VrmefV3N3nPEFJxJWXiH3rdpszVdxnSipFOSwnBy0rDeyzCkuitE9Hs9WFZFa/Y
	kkQpplTlW/h+eXCUIUajrtV0qdUx5CEY=
X-Gm-Gg: AZFdTZf7NxxV+MmHABFCmD7EOrbFhJZrdUPrw+9LCFg/BnDk4mMGPhj4/gq5CHWd865
	EEOfQigTHBUrtWUORKNUE2nB9PbC/t5GJ25xdlaOUxUx4zqVQhs7RjtDhNyobR1zTp7N9FNSqHC
	WKd6qb92Z3C7oAoTNgKi9RssdThqJd23x5xuNS6KF3o2vKpMF9rlYEHyCrmQ+qz3o9CNxP8o5jZ
	YjUWgVoQf8acYLiJmSdDheh7MFktfWiE0SW1S78ilof0REG2S6miwnxCowskesF/AhciDpUWRzL
	bZWSIsIy3qG7YlELxpibNxwpJ9sN1NX4tAFH2WTJc+gQXoRIt2vG31vp2GEJGj1eT2lNylPBy3n
	F3rYAdx2gd0/LklnqoxSuO3wuS4H8VaGspPv6b456zc4aw9BIVUzNj3+d5A==
X-Received: by 2002:a05:651c:a346:b0:3b0:4264:9896 with SMTP id
 38308e7fff4ca-3c253b5986dmr25710531fa.4.1798119289000; Thu, 24 Dec 2026
 05:34:49 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 24 Dec 2026 05:34:48 -0800
In-Reply-To: <20261224-f2fs-flush-devices-v1-2-f3429df74774@samsung.com>
References: <20261224-f2fs-flush-devices-v1-0-f3429df74774@samsung.com> <20261224-f2fs-flush-devices-v1-2-f3429df74774@samsung.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jingbo Fan <fanjingbo1@gmail.com>
Date: Thu, 24 Dec 2026 05:34:48 -0800
X-Gm-Features: Aa3M54qBihHmrK8bhAUrqWnVTojDZHLfbWosr77QZeKPIkfxaOCXFauR_y_rjoU
Message-ID: <CAEfkMD8BuJJqoECOXLVuZ4TSWhnoeb2qobMG4Zmc28GabgAcCA@mail.gmail.com>
Subject: Re: [PATCH 2/3] f2fs: flush all devices before a strict fsync of new blocks
To: Daejun Park <daejun7.park@samsung.com>
Cc: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>, Daeho Jeong <daeho43@gmail.com>, 
	pdaejun@gmail.com, linux-f2fs-devel@lists.sourceforge.net, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Daejun,

Thanks for pointing out the multi-device issue in my patch.

On Thu, Dec 24, 2026 at 07:48:36PM +0900, Daejun Park wrote:
> +	if (!atomic || flush_all) {
>  		ret = f2fs_wait_on_node_caches_writeback(sbi, seq_id);

On a single device, a strict fsync() with has_append set gets here
with atomic true and flush_all false. We still skip the wait and the
flush at flush_out. Even with 3/3, fsync() can return before the last
node bio completes.

I'll drop the flush elision from v2. Even on one device,
f2fs_submit_cache_write() can submit a plain node bio that's still
in flight when the last bio's preflush runs. Waiting for both bios
doesn't guarantee the earlier write is durable.

I'd keep the caller's atomic flag unchanged and pass a separate
atomic_node flag to f2fs_fsync_node_caches(). That restores the
node writeback wait and the call to f2fs_issue_flush() here while
keeping your flush_all handling.

I plan to send v2 of my patch on top of your series once it settles.
Let me know if you or the maintainers prefer a different order.

Thanks,
Jingbo
