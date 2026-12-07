Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665182;
	b=0l80fhn08e+1bQj0H9wzO6UJFBcPU5J1jUL6D6eEd/nxbjjXGzww6eq5RUknwOxKlttT
	 J77gotzCEBF31ux+65gkQGxIyAKtKni7BUKtHyfDBmk+3+Taq37uNxlvd9cTItjHJMEws
	 7px+DY0sL0U5J5rGN5pT2jYEcnKUYH/0QpknAXqA/yUjW5JXdazA/TBLbanReApuQBfoq
	 8HwQZtwvnQwWJ8hnWvGHZ668FyYmCxeKFq/oRyEn2TfaQRMtmFfHZ2e+M5FLQspsrTpN4
	 d875eVHYc6tWXHZqKh1IAwiqNza/AtyQ2sVfiZh7OTI4IQ23QAwmcgnaLfZxgAv/Gtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=AqYeiVImQU6NMni8wWmk1/HXdy73WZqpxC8a+HhoEg4=;
	b=ZiAt9CDu6LSvEC4p1kolHdHpxZML6id+dRvILHx5z6Aa3c9FF2qiXZAJ0C03aOKdg7zU
	 H1vKAXvK2BLC7LVgjOtx8BjqL5FhwDfTMM0MnVX9c/Cv65ZAafKigoCuEB2mcxj7Qnr58
	 pnl26uQ8wDVctv1DGBYgVs18c8ezvCocjvOK86fMsTP5A2evkeprTYaLnS0ngpI7iR271
	 8QoMKNBi1gM1Gpw9/q8p//V92QV4V7iRS0sVIRqoAi8NZQhR19lBS7AeMOOa/go4NGrJJ
	 PhH/2YyqTcRND9UXmapU9wZgOJ2KVjAHILKy8BqalI+36j1cCst8aLLJY3tm0+BrYrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Y7d6w1Fs;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE3B606A685
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 17:39:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AE3B606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Y7d6w1Fs
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386ab9ab619so5736069eec.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 09:39:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796665181; x=1797269981; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AqYeiVImQU6NMni8wWmk1/HXdy73WZqpxC8a+HhoEg4=;
        b=Y7d6w1Fs2vp7djBOyMmsIgl0EgnINJvWjdK97rdvUJ5YZrjmlvzt8P33Q4+R1TyMp+
         cnLLl/38MklXDAcYfw1r9P452iL8R6Lyb7dSs5aXT3HcKVVNUKkZpwEDDZ1rRwXhBNzx
         uGE8dwa0NIv2nYFcNxTwqHBDoxME+f4LU70KtGl1BqDPhJBBNQWUUhLubfKFHGbGSo6G
         E5Rvv1ts4qkzDYB8CkoL5FPgbltGgHF6LJ7/dvs51UgRIdLFuzrKJnn/4dbYdTk/CULP
         tCYiWznn/fYIOVFSJueZzLY5T/xnwUWIV0wTZXSudJq5CuNu+WpWVLdGnA2HbhgF5/bK
         fRCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665181; x=1797269981;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AqYeiVImQU6NMni8wWmk1/HXdy73WZqpxC8a+HhoEg4=;
        b=A1yRpb4IH5/6GpqizzmAv9t4OgO6Yv2HD7Ri0f0ACHngqNOa728vRfE8YVCfeshP6e
         guehApcDI8WP0Yk3DrEzmzvlMuuGWAqxw3SFs3t0o3V4xd2cl0TimEnvsG65JsFqDncr
         BsqqptVljFUkgVKAMkSPpfUf/ZxeAtENvgEU+gSstIWhm3+nfhqqZ9PdKJMUiEskOX2X
         +TZ0Dj10Jv/4SITu/JfRbjjkiKNFICyhZpbsVObmyFUD1DlVm9TNzs+kGGRttJtxRRZR
         5S/W4qe3z0I+1soz+FA7ueCIoI79/8IslOrJrUkdl67LdZVhYqiW9cWliq6+bIggTj/B
         Nf6Q==
X-Forwarded-Encrypted: i=1; AL+hErFs1+ah92cJAsgrtDT3ex2/xGRlzRPt9SfeQLlE52APAg1BD6V8UCOCDxCjqmi6KMT5NaYBnho=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOnIW6zWkoP9+7yZI/S2shSFvPPd9RuLyt7oxL4VMDaCMWaIS7
	vSIOCexmwm0a/CJFGA2u70Kvg6lbgPjbo+1H/oKG/CUoJ+9bNenlkgbddVwfHE/EG9g=
X-Gm-Gg: AZFdTZdN3IUdcoSAYkYb7NPz//r0X0tdR6EHR5zSpYTKfgR8CvI/+zM0g38moAc9NEp
	z6q/GyIhUADH3gxLgmXmjggZ99iV/KpnmiW8wYuTaLEg92VgkHRex6Zk9fYlZLoELuNcsgkinYd
	SnzcogBCDKDkK0lOETIUokh5nynSz4jNC7tIO0LSQnyMZuscX47p/Ml9rB5spa4H1duxaE6Gz1U
	6GTRa1cndHKLvILUhoxBpPBvf+r/iAfTAr1YPnfLgJTqq3Qzw8wmpI+cglRg6TUET4VuRvyM53H
	eZwH2uZ7GtL9jJUToi3yVPBDk8FVc0u2UmO9akTB45+//ElMBEqyLXtkiDPV+CgyTqiBYPHKOhm
	WsjrvK2XVoJw+4gG4tptBSJbjONawLhBJDClW4jVVHsOu3VPGHPHh6KBgnd4p5KUNArhxSu91Gi
	mIKNbHV2U62CC+xuiSTxnzMtN73J3BKSNC/JicFUQ1PT0NPgSIMLSaUp7on1MldgTstgT51807P
	n79tn8CTCxiRCMJU5vtf3OITipEwEPShp2n3LJlVlbaMM1axgLiSWVhISOntSkDt1Yi/KZmwmTy
	cSOZpuPg55NX1e0cz2VcoG/SIMLXEdarUCpULA/eHxibD143r/jvT/Reg82sxotiRnFAgyDCJ+R
	EKiXHGx6Sf1d7SDftMOcFMNiBS6/i0Ed4uh7ZtcojQzyqkc+ErHUzZ68v45Y4OpjW58oAHGA=
X-Received: by 2002:a05:693c:8642:20b0:389:aca0:ed41 with SMTP id 5a478bee46e88-389aca0f164mr34251eec.27.1796665181376;
        Mon, 07 Dec 2026 09:39:41 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm48710880eec.19.2026.12.07.09.39.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:39:40 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Pavel Begunkov <asml.silence@gmail.com>, 
 Juanlu Herrero <juanlu@fastmail.com>
Cc: io-uring@vger.kernel.org, netdev@vger.kernel.org, 
 stable@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Yedidya Feldblum <yfeldblum@meta.com>
In-Reply-To: <20261123-b4-zcrx-fallback-reclaim-v1-1-17e9202cbc77@fastmail.com>
References: <20261123-b4-zcrx-fallback-reclaim-v1-1-17e9202cbc77@fastmail.com>
Subject: Re: [PATCH] io_uring/zcrx: reclaim returned fallback buffers
 before ENOMEM
Message-Id: <179666518066.30850.9964889218308759448.b4-ty@b4>
Date: Mon, 07 Dec 2026 10:39:40 -0700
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


On Mon, 23 Nov 2026 10:07:04 -0800, Juanlu Herrero wrote:
> Copy fallback can return `-ENOMEM` with an empty freelist even when
> reusable buffers are queued in the refill ring.
> 
> Drain pending returns on an allocation miss and retry once. Drop
> `alloc_lock` before draining so buffer returns can acquire it.
> 
> 
> [...]

Applied, thanks!

[1/1] io_uring/zcrx: reclaim returned fallback buffers before ENOMEM
      commit: c0711eab8db5c462a6ffef5064fdeced3cbc39a0

Best regards,
-- 
Jens Axboe



