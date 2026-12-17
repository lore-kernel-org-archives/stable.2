Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542381;
	b=X0M7AilIuBnIJKt8AtzhkYpbiVRqPxzJYZI8pVtrv/JwWnptnQbuPU44ty7iqZXT6OWs
	 PB9mAeclx1sOvFI05PnKOayHxHxR/m328vGqdAZvhwdeLKmgpjOJIauGR8jHk4EVmb54s
	 N74VrxVA5+8qJHbffR3P07Bz9+SO9uOEtq5J9oYhfBCqbnL4TZUCagtqVJlThEdirTUv0
	 iSLlko/SYBAunQ9BZJuwdKo5TCpcXqfDKNe708zqmA+/+u0/f4XBO0Eagccs//49ubYcX
	 UOj+V1YZy02aQCZmYRQBCHjyRhP+6/cRsl5MfHS8QM58RNi/xPgFPfN+Vq+VIScgt0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=hg1AQig7KwiRcDST7LktR8JKKXCkw8DcaWH1Bp0GkN8=;
	b=IrI4IvNAr/GtY3AmQt3j3QFycBY6JFLwQ68hO1zSe3LzpUkk1mrBJcgd5jN+/fuUDPT+
	 FdbIvp2g0LC1gxnmr1ypnOLSbJZokEniEFuvPlkQimq4dQbKvjpHtnCnmfhb29eN8ih62
	 dS/9v1B3hnKgHH8c+hVwV9/kRziq5Mbg3WjWEP0tuKGSFuJtFIUxmh+HgcxIfaV1z0Jtm
	 S48B3rRCYc0IdELvhVgPFh8gegcwq5N0iAq8GGlLq4vljiWdm7T+abb9acebwoWGeQR9i
	 AXEZEpxfydQSGNxPbHZx4s1ZJQn10D/WFKK2EJCnDakeADKp7vAS+VwB1u12yvrCN5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=CxD2IoGG;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B020A606A681
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 21:19:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B020A606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=CxD2IoGG
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a43c0b706so1867791eec.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:19:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797542380; x=1798147180; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hg1AQig7KwiRcDST7LktR8JKKXCkw8DcaWH1Bp0GkN8=;
        b=CxD2IoGGPcRJKNtJsmBmwMMk8ro9O/DWL3qVcvNyfninrZU3xYRdKohHAZUiq64M91
         8i7nTmemi/5gRSL5v/TiNswjkNByEJqpiBBEWoXFQ4Qw08TQOhzvgV7fiWaracqDDxre
         xPqcApVP8XGn1/+ZSPCTqNTBM+1cy8q3mW7UoFGNR8t9XpqSIdB7arhHa59qa4otzlVj
         lQ7HWLtL+5Xhku5f/+6+Gd8ohEkJ3LGbaVAxIiihrmT9MMZVVscBLkAGe/JmOJ/y24Ut
         Bist4mZwC9FiL1WHQKoyAwyYF8NR3QApqjqksElTenWc0Ias2rZTwelVb4eGU+73LV3U
         pkbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542380; x=1798147180;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hg1AQig7KwiRcDST7LktR8JKKXCkw8DcaWH1Bp0GkN8=;
        b=KkLgvLZHvQtZ1thSWXiGme04LqHZV52WHE/7iHyvn2hCNbLjPohEMZgJwQ2fB/a9e7
         BRl+2IwffNL/DCXchT9TERIyw/JLNnqgT9NLUo1brtDcalldI2MVUwRHGib20vifQTk9
         Pcng25cL1spQJQPP63Mb/IPAvv7A4fKeGJqA83bUpK0HInv1yXsOgncVZrZrHCMsTfwN
         0LL1Y6odkEknBZs+tmLrTCEFcYlaDgcgELO9zEvVC10vx54+HLIHpN1XhXydbmFibLqe
         0544tHSkAIPODod2HqYfQVoV9ampGqa9CWPJb+1dVGI8QBxV0BHg1ypFdMDGnuRweAsI
         OTfw==
X-Forwarded-Encrypted: i=1; AL+hErF34tiX8Gc2YJ/vChqyBGus9w4qIrCnKk1sTdMqQCCIBdlVGY01ujYIsUrrRTBTwhvRK8ESDi4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZf28ytiLMV4UhSLIcGdNujwSUxcGV/Dc9cDnGaWzViwYFKheq
	evVNSfVHVPtp89rnqn7rj+qz6SsQC5OAO1PkSsWomGKOXhQ44+1T4rUEUYX8liyj5ps=
X-Gm-Gg: AZFdTZcabbOBw6kTE7M3XjdKqvwksNGQzfAwyK7u4z/7z/fa3M91erneKAYgBIlERu6
	O07xUIPR7LfZ7XvgvvuU5SBLuKq7e2Oly+gA3/aO5ntXdnADseDkGZnnuCa/DMU3+OcC8ZStLNo
	e0SDKKZoyyk5HK6sEOn9n77UXSJqNmVc0lBnYIIISunXcQ4TX2K0166ol/rdQ2Y83RyVNh3Okmv
	d+zv1OSVoiUnh4TYMar6zHlPmz+E5X2xiUGJuQcqd1GlpLjNoVLCJSoUk4BZDPWlQwTesMCripJ
	cL83xUs8Z67Ibgr2uwgRQ4pbZ57ImKv9gkMBZ4O7YQY9iYeMexK3AUE1JlZFqYwTTRos0p9hNaR
	yd7afV5BHcqfHhNNnWX6lvHqt+SoiXreyUk5+tO26IAevR3HiRAVZasMEt2c5QVnLLeFvaQoR4v
	6YgdOOE/e1kNJsAJu/Yyq7cHmzf25vwSLkv49Ya6nif0l9t9Y3Aoos5+hKZlBIu2DjkM6d4S9jJ
	hk4bZqFlnxX7eMMmfPh85+mD8DAHggdObNF2aDO0WPpM44yUS1vaJqVYjZMDzIa0LV1LbNDh6kG
	LvDXerGVZURIhG9ttDUDIuKw7VfSWTmCDBybrQFOiBtXZC9zO/ViflBugIQLLWJUdUCn/qxLV7K
	xccPacAlP9qoX9ttpJ89NB1uN6DWWgzvH0CXHtKG8P1HP3MDlpC64YumigYVNM5P7JF2Ldg==
X-Received: by 2002:a05:7300:7b91:b0:386:b0f2:fb1a with SMTP id 5a478bee46e88-38a725d196bmr3847951eec.18.1797542379759;
        Thu, 17 Dec 2026 13:19:39 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm25110788eec.24.2026.12.17.13.19.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:19:39 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Christian Brauner <brauner@kernel.org>, Josef Bacik <josef@bacik.io>, 
 Daan De Meyer <daan@amutable.com>
Cc: linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
 nbd@other.debian.org, Christoph Hellwig <hch@infradead.org>, 
 Bart Van Assche <bvanassche@acm.org>, 
 Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>, stable@vger.kernel.org, 
 Josef Bacik <josef@bacik.io>
In-Reply-To: <20261217-b4-loop-nbd-stale-partitions-v5-1-705fe1209499@amutable.com>
References: <20261217-b4-loop-nbd-stale-partitions-v5-1-705fe1209499@amutable.com>
Subject: Re: [PATCH v5] nbd: drop stale partitions on NBD_CLEAR_SOCK
Message-Id: <179754237880.554961.4428685696827078825.b4-ty@b4>
Date: Thu, 17 Dec 2026 14:19:38 -0700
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

On Thu, 17 Dec 2026 20:51:54 +0100, Daan De Meyer wrote:
> Commit 267ec4d7223a ("loop: fix partition scan race between udev and
> loop_reread_partitions()") stopped disk_force_media_change() from
> setting GD_NEED_PART_SCAN. Besides requesting a rescan, that bit was what
> removed stale partitions on the next open, as bdev_disk_changed() drops
> all partitions before it consults disk_has_partscan().
> 
> nbd_clear_sock_ioctl() relied on that. It zeroes the capacity through
> nbd_bdev_reset(), but no longer sets GD_NEED_PART_SCAN. With a nonzero
> max_part this doesn't matter, as nbd_open() sets the bit for a
> disconnected device and the next open drops the partitions. With
> max_part=0 nothing sets it, so the partitions of the disconnected device
> are never removed, even though nbd does not set GENHD_FL_NO_PART and
> partitions can therefore still be added with BLKPG.
> 
> [...]

Applied to for-7.5/block, thanks!

[1/1] nbd: drop stale partitions on NBD_CLEAR_SOCK
      commit: 56f24bbe55588523abf8f05a69570a1d6cc2e9b5

Best regards,
-- 
Jens Axboe



