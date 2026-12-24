Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155377;
	b=lT9clgpZm0GCK+QSXKus9evL/Ms1i5ChaE0plc8DxjoGMjFO2FhuFzcyv1MSynyqrHb2
	 GJStGs1inL03jYBLB57Z24AgpRNLelF6T8vsPYDawkkof08wQJ3ICb9O+2o+HmZRx4+FF
	 VeXAtQP2n4xbufaV5ZEwm+D+2hxUQ9NnV5NhO07X8nHIv+ljiXPCRvhVXxBfjE+nqLb8X
	 VAf5kaIr3T6/Iz5FyvadQeLV6maGdrfLkNfz0soQwX9MJq+msAS8qx0rTd3xwE0lkmjjX
	 dTHTNE3Kv8qfgFiYPmiMfFzdQ3wpjkjSTTlO5btJqXtA9a2xPJfrTB/C+Y/HrBfm6xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jB8JlIv36NIFfWpzPzt0haeN6Ts4GNEQiX8b9hdNh28=;
	b=x/xEk99X8VRPPWjTSYx8xXX+ViO/ZA0M20Kb+550BHfWf55TSSkZg45eEuVhQHD02OK/
	 COHtZA9rwtIE6QKCVrJbuIDxEA+vV6t1uQkHXlYdofGcIaIOWRfZRBWyjqGb5Mk5Cdaiw
	 8K2IL5g5vNuciPq6ModWwF76J8kNms2QRJp/abanteg5IIfZ5n8F1sfnPA9MnqlHGligM
	 QuGesePbYeTPjIXKjbqKs2t4HqS9S0bR6qsI4MGvcCnW3adQhLYV9rfrf1utJoIt/u25k
	 8OZd7e2RFyJvttmoSUxTtCVA8z8OY2QpLtcR+kBsMY3AvRLs8sZ5555/0IJfmfvIOCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FknxOq0N;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B62B606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 23:36:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B62B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FknxOq0N
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce3f051738eso1979590a12.2
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 15:36:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798155376; x=1798760176; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jB8JlIv36NIFfWpzPzt0haeN6Ts4GNEQiX8b9hdNh28=;
        b=FknxOq0NRiOooorse3W1NRLA0JstZaXEGvFoWB4kWtBAmh0EVaeaPf0FeW3ZO6qxaA
         ObxQrAB86RNJtMVK0SWy982E49uCPv42jqevn/8CJcW3Dedg3SbYt49BTvGcCMxlzPyn
         iZDTOJ4iHYVtyA/oWjgZG7FeVwXw1IGBgQ6H7KSVMqO4nwd6qj7+71mVYEOPND3EfCan
         Ksho9TdbuUoGbkwOkXnHsybaoX3YfgheBboY76XIUDbiKvFRc0VWoJQ6xcCuy952ciNG
         IgXRAxduzF4vOakEapU5lgV6SPg7CDgZzMFcAlq8pTd77dswFpGToLmjuCDTbL/VW1OL
         aPOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798155376; x=1798760176;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jB8JlIv36NIFfWpzPzt0haeN6Ts4GNEQiX8b9hdNh28=;
        b=gIOrJLCup84CQUWPPjV2NuSzEFIdPeFopmN2KHJqXVYQ2pEOjy4UGgC9v3O5fsAny5
         4ssx0vlklYiJCsoMnYmz4oz0ZzQLrmpE2rcA4i79l3tEmlX29b3TcCEjA5yy/8LAIqVE
         X0y1K2Qi5YUpK7S1rsiiiBnUTwJ50BOZHJmclsJkeC4AMZnT4Ag7jzYBbuYYdzI9+taS
         Q6T5WZp6J7OAYsELgy956Ludnb673sGLEc02RI6vypNEQauOYq/Zc5/TOQUspgqr+G3s
         R1dE9AkFhTptbQQbtbFCTM/ZrZb5/LihlXWF5z46xXqefwbgAQi5uHmlOM6vmAEdQ8Ks
         7Nzg==
X-Forwarded-Encrypted: i=1; AL+hErE2qvum5zEOXjOrVY5bdCwgPP7taLAp4QTHuexNtiP+xqEW+8ck7NNA+FaPavDs6KUQCeP76cw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5uOomOfWNlU4UUmEr+ld4nnM/sviV2ZXbGL2CULXfNpK1cDQO
	WpxFGDo5M+QHaimevB5Yfmi0SHXAe7uLnFqWCL04j/22v3z3cUPUcSl7
X-Gm-Gg: AZFdTZeUEJ9F14JanZcTaZzT/Qte9q0HGIslRwlcBkgJ7MHPI01JcB+o13QlbqhCR+p
	IMjg3h+a/1rO8kPKJbpBmQF9mLP2A58hLy3RsOmsLxOH51IG91DUMbvXifAKuQZR7P7Ib2ipfVL
	GivPUBOW3yzNMahRw7jujc86eGUoEBrOtKzRmEXtgg+5B1ZFW4kTp13mwb2NxSRhngZkQsYHjTp
	qKgEWdoqkjsgpCeOYuF+JE6/3igoYg2IEKmL+MPMZwR3/LEQc4loqUL74Re1bVHsGm4Fx3+rU2r
	1Om6MFHUS1NygTJy3F2WoMKIgrZsUApZ7h3YO9NCvb1KBU4gLD4Ynw+KPfujvhJXdtLYnqKANli
	T+/kpdcpsavXKniNAbqZuFO/PxGs9DSaFqd0jne2BQSaKi81j4xkR+2jvyVnpKridRl3SwfNGgO
	RqGgjGs79rxdvqB/6dPC23Gn5gJC7CqDCl0o/kfbz+wSJ43FeMqQGQz6iT0KHalUOC0ln1qs5nY
	+NQ4QeHIkGJz7fEZLmS3qSbwgT5u99PgvJ8w889XLM8W74zUJ+zzUsAl84oaLKjId4CNI0GeqnZ
	w9JOw6idrfMrR9UMmKbKPud0zmgf1RRutT/Q0l89VYWQwKDMhLRSiOrnT+Kd6140+9E+QAe8TXf
	NpykV
X-Received: by 2002:a05:6a21:3291:b0:3f9:9114:8048 with SMTP id adf61e73a8af0-430dd420c11mr9555829637.43.1798155376320;
        Thu, 24 Dec 2026 15:36:16 -0800 (PST)
Received: from localhost.localdomain ([112.150.6.140])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d12a10bsm14483588a12.9.2026.12.24.15.36.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:36:15 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: Jingbo Fan <fanjingbo1@gmail.com>
Cc: daejun7.park@samsung.com,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>,
	Daeho Jeong <daeho43@gmail.com>,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 2/3] f2fs: flush all devices before a strict fsync of new blocks
Date: Fri, 25 Dec 2026 08:36:10 +0900
Message-ID: <20261224233610.390001-1-pdaejun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAEfkMD8BuJJqoECOXLVuZ4TSWhnoeb2qobMG4Zmc28GabgAcCA@mail.gmail.com>
References: <20261224-f2fs-flush-devices-v1-0-f3429df74774@samsung.com> <20261224-f2fs-flush-devices-v1-2-f3429df74774@samsung.com> <CAEfkMD8BuJJqoECOXLVuZ4TSWhnoeb2qobMG4Zmc28GabgAcCA@mail.gmail.com>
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

On Thu, Dec 24, 2026 at 05:34:48AM -0800, Jingbo Fan wrote:
> On a single device, a strict fsync() with has_append set gets here
> with atomic true and flush_all false. We still skip the wait and the
> flush at flush_out. Even with 3/3, fsync() can return before the last
> node bio completes.

Thanks, agreed. This series does not change that case, and your v2 is
the right place for it.

[...]
> I'd keep the caller's atomic flag unchanged and pass a separate
> atomic_node flag to f2fs_fsync_node_caches(). That restores the
> node writeback wait and the call to f2fs_issue_flush() here while
> keeping your flush_all handling.

The separate atomic_node flag looks fine to me too.

> I plan to send v2 of my patch on top of your series once it settles.
> Let me know if you or the maintainers prefer a different order.

That order works for me. I also have fixes for several processes that
fsync() one file. They touch the same code, so I will send them on top
of your v2.

Best regards,
Daejun
