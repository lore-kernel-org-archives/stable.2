Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796231018;
	b=IO3NIeZcjMNa8AIdzTKT+LkFBW7gA4/A5ORUh37xXGYqrmazAydflkFk0IEycJfGEPRT
	 UkqCrMeYRfM5ernhZIvDV4kjyL65Zi9rk/Zll0ibU61UmuzPzaHR98h+hu3f7MHsN2FJC
	 ZJsnaGUk8MuhE/VJccwYgeQ50Y0mam+UzBq5x1I7W/Oe5Cw3fQ3zG8vRaLrNqIg/fP8XS
	 /C3NVvFPn6FhUS+Sw6np/fXCwPF6ACbsTvmdrhgyXwfcCm8PZNo5HpeV3beSq75c/7w4O
	 sKb7ghFXMK0QQzZ9jUpnzyjCUEyi6jJgo+pOx1YUQ2WIaLXk/m8ACGzUOJn+PK/UNKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=M295/1dwdRFI2Gu2RuSYRZHiRNbG81XMCqPIdMnWPE8=;
	b=xYswRIjbHAxPsI7/5TlmfzNEEsQFwgK1nfu1BxgGOjNRLua6w/N58aF6LQmucNZiSz63
	 t8fTASE0XYw/nTvbFFwTZG0MoKeBjdvz6SirGfGVLxmdK8NtAdltnOwa7zj3lKcsEyrb1
	 kgJlba0vjCOGsFRYchkxLJdmMCx9B0+cETxof2oqtMYdmzXMzcdorkENYKcj0aGGBqNFv
	 WYUmwFCpDPRReXxVAM37taMjnzA4XZMBmj7KNHDdCTFo8wrovQ59GJfNm5PLG847+KFvY
	 sIbefKk3R9rSvKkZChYgbuevzK78waOJGcR6lpki/D78y7+3Kjm36/qWZzFXbGYoz5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=LB00RbXx;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B58A6606A32A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 17:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B58A6606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=LB00RbXx
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-385c497bf94so2594509eec.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 09:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796231016; x=1796835816; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M295/1dwdRFI2Gu2RuSYRZHiRNbG81XMCqPIdMnWPE8=;
        b=LB00RbXxwUESG8E1RHuhSdJsMoyk2Q/EutZD7jhuAbRw4wWJVFlQRgMp5X3ROzfslZ
         gWT1hyzjjolL1Zoo+dDjzKk1Wnag846sDN8MerQpS5d6zaD18PLvXU4bUOa3PEZoGhkU
         EM1J5B+el1MA5xIufuPwR/23vuiT1y8T8jLFTeCsPvi/SrNkjEJ3kvxEGZgHwBxCtKkP
         Yngyp8BQF3brFnfgweEqWUHvZRBHWWidgk19hrbo2SFhxknQlLiez4dpF3cYeOC1rOC/
         78OwaDNiE/nZ5sIwMGidcSE/V3Z2qFYtL1F9kEgjiMYzakRyNtYxRRsgE69r8xv6kf89
         4HOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796231016; x=1796835816;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M295/1dwdRFI2Gu2RuSYRZHiRNbG81XMCqPIdMnWPE8=;
        b=Sc19EEVL+Zb5YXleKAQh+yXHuBBtELv0fqk0dbOiQ6/4Wai7WAaSBOOP/fm4xSDc2r
         MZFWtfpbYfaapC5w3w3MyChPBPNHYGwgHVeHQZl2YkrR+m544mOe2a+4KoNUW4Lax8TY
         AmzM3VLrh//V+HuxiBmE50WG/tH2Q0jSSXT0Owx6UC7zYK2huN63kWW8Z09QhrBjW+ZI
         i23qvqfj/HuIi5Wc+rYvNHRM6sZpS8B/hzevJh1QFL8eJ+9cGWCYWeCk+kaSqDesMsRz
         BHCXBaxKYXQ9g32J4ayKIhyJkPltYoFh8D2pzHJRa6yHITpE3WLEEIBCbzxzo4aYEJr/
         5NIw==
X-Forwarded-Encrypted: i=1; AL+hErHGIkYhW0ZCfnTTxDEfJLk96MTXuNI/253FPOvuNelygrQvhwAxWtv5bDDL88YFqxbrG8k6eIo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8PtIDYt+QYhbdnEOmMQs+hiG7NaOLv1F+Uh8kMED7IDbNTqZXk
	yHamCHia3nsDWbb6Z6ysa9XTyLEWs/fXq6Wsvdkso0xF5h1QJFQD7UgWdeCIv34hNbE=
X-Gm-Gg: AZFdTZczH/jyPkBgu1IL9L2pdYS8kuJxKqXiJYL+xChBZ7daUkCkLl+uEVlSVecsg5D
	vnpGg05XdFhRT07qEA/Ubqco1UIYkYB36a8aLeS4dc5Y5qtO5EGT6T2l9qz+RnpW7NwXbj+vOGK
	eZdm3qRcxC2ZVYz8VZnl64ymxSaughHqVYn/5+o2cBGQbqRViubkUT1KS21jVq4d9aoo0ur5YB7
	gMe1YjOROheyyTmz8NTMg/IDRQEioUFdBNN8HzkUqTcjY+cKpYFPvjOYEwYB6w/7CsPQ6wrcapq
	+Gx9arBxSQq9fqmGtPIBDNvcRZhDhxvK3Qg6r9hv17PEvBJyqzrfUBBy2jvHl3VoIEGsqUErCv0
	kUHwSVm6PHgKww7Lqk4Zpzfz9qYRJBm+oqoUevwwacB+1O29VobklH5LFw0dpU4Yk8ghmEZ3XDK
	bGGEoPm90J0n4WrH41TQ/PrFDmeRro4OCy24A+BxGZMTdmyRs7ak7gr2XkTkaMQFsKndckRZ+5o
	gv20gwKYJjr4QVw2LqP4t94E2W0rl4hmxTMlsi6xhZOQ1GxAoTr9tKfYYJcXOPGxo4eTRIuwAQZ
	xNL64CWExCC6SgwWK+Q/t84Xb+po53wAG08zy0XRJutpPs8/Hf36o38ciwP7svqeugPmO/L9qOQ
	ZYitgE+UQx3PQ17l1FcnFB6jnsVml3jUJBNMajYaGUMG8Dhez
X-Received: by 2002:a05:7301:4606:b0:380:d1bd:ed2c with SMTP id 5a478bee46e88-3856f54aecbmr41278312eec.27.1796231015653;
        Wed, 02 Dec 2026 09:03:35 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386ffc4ab65sm33488833eec.22.2026.12.02.09.03.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:03:35 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Bart Van Assche <bvanassche@acm.org>
Cc: linux-block@vger.kernel.org, Christoph Hellwig <hch@lst.de>, 
 syzbot+01c4f5314d8c18f22177@syzkaller.appspotmail.com, 
 stable@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>, 
 "Martin K. Petersen" <mkp@kernel.org>, Ming Lei <ming.lei@redhat.com>, 
 Hannes Reinecke <hare@suse.de>, "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <d8da37180d44f60c0d4345683bfa2e3a2cfb8335.1795999192.git.bvanassche@acm.org>
References: <d8da37180d44f60c0d4345683bfa2e3a2cfb8335.1795999192.git.bvanassche@acm.org>
Subject: Re: [PATCH] sbitmap: Clear alloc_hint and ws pointers after
 freeing
Message-Id: <179623101459.89333.8272521147064381902.b4-ty@b4>
Date: Wed, 02 Dec 2026 10:03:34 -0700
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Sun, 29 Nov 2026 16:41:36 -0800, Bart Van Assche wrote:
> Clear sb->alloc_hint after calling free_percpu() in both
> sbitmap_init_node() and sbitmap_free(), initialize sb->map and
> sb->alloc_hint to NULL up front in sbitmap_init_node(), and clear
> sbq->ws after calling kfree() in sbitmap_queue_free().
> 
> In sbitmap_init_node(), when kvzalloc_node() fails to allocate sb->map
> after init_alloc_hint() succeeds, the error path calls
> free_percpu(sb->alloc_hint) without resetting sb->alloc_hint to NULL.
> Similarly, sbitmap_free() clears sb->map but leaves sb->alloc_hint
> pointing to freed per-CPU memory, and sbitmap_queue_free() leaves
> sbq->ws dangling.
> 
> [...]

Applied, thanks!

[1/1] sbitmap: Clear alloc_hint and ws pointers after freeing
      commit: ddca9a36858827c444debd532a911d722355ff52

Best regards,
-- 
Jens Axboe



