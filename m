Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786524;
	b=Z92b4DDvsFlYxjJpcAsfxhawwI6gYETO6C/x94HkzFj2Z2NV3532kpk7E70Ukj/wcuos
	 roMdw7HphA8HFgEewHIfP9uM+6U5Z6HePl6fWSe4zRYPsG7//kbH24fMg4JpYEj2eWKpY
	 xrvLbjDGjRgIOK3JAbidNHrXC/Dm/l3Uo6nAeTGTezMA+JPx6qx6U4N6j2BGgS2hf3e0L
	 myXED64Co2u3jDYS9jpk2qHG2GW91Q8t9TkhFxdADlHCmOxfSwBSyxo+8CxDI24DZ35mZ
	 1HGQLkWNUr54DtbMhZazCJU+ovnCzFUcKB4KFQaX3y0XCNuWbaBeKKIf+B3OgpXrlGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=NYrNrxZjEyj2/rP3YtwR2eDoryp426rY+aUHw0+nROk=;
	b=JEHQEGlLKArSPpcp3uUxKZ7pcjQYWdNNplcTt5R/Vhx4EpTRbjqo3hcHxdqUilIGRM5+
	 SZoDJmsny94cczRabzZ0RlAst0bakCPjMGOYAHgnslj6k4C/SVbKt2WuJAdBEErOC1WgG
	 WFN7mW7WxG0lPx2qyy0gZAoYCovew7U+2K1D87wff6EcIUc6Z+SV/K2pVvWqxfduRB4E5
	 YceIynVCVDlE4xuQ22iCbubun1wzraoFBpA/Q5QCTZFM+9xN9LHfPs+esXOTv9rFp5+w2
	 f29hPAVEBZ2aeVLVJCMR6AE3CVfjHM39xzr42sYqntRiUj6Uepxt4tzRqThCfsa7Y0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fSMFUc3M;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E54E606A33E
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 03:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E54E606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fSMFUc3M
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3874cf36e63so755717eec.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 19:22:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796786523; x=1797391323; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NYrNrxZjEyj2/rP3YtwR2eDoryp426rY+aUHw0+nROk=;
        b=fSMFUc3M8cMR/M5WDDfAapWqQoYavuozjTNN4Pf4G2bGgKm49ftK3phLt2+iznP/L+
         4DBuxKenvq8Vk/hI9ru5EYcXaPLJNp5lgSZHknR+pHRZXd4V46DdNSKjFJUJ0sL4T95c
         Ask7OCKGT2shNCnEifByHWfe5l6dA+hYAi5RqEd8WQwBHwFk97SkUcGNpwI0zeVVbXtU
         DUDTaBiSyyTCTDOD7uQ7Zp9RuLhM/PwjlrD7sqMc2rHMKwUFRm74Yw6U2LrM/Q04ShsX
         Ed3QU2cqBzNfps6bE1/CmqeKGiDdrJMjn5yO9df3sOfJaFtw8siKj8rfnUZ8t7sOGzrK
         KeHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796786523; x=1797391323;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NYrNrxZjEyj2/rP3YtwR2eDoryp426rY+aUHw0+nROk=;
        b=MevokUjrnLvM199felemDGqMO6UwuceJVPJRREpwpyGD7U1JJcvVGgKWforl2Ogp5U
         aLBtfgF4bujKKaSGFUueOw04U0qPNUSaIhNDz2CZJiXlr5FFubNTAnad6JUUk1qVyEpF
         I9DLhSAJ5qbqsVCH8nNW5nG/o9gfFqGDtNEkbYtYG2c2S+WatYckZxB9FXQOxKnmjFK1
         IaZ/AmdgQn07j0JMnZKnheDNshriqEvNepMAsE2aQfk2dJ0eENT3jM19PNTwzL+QgNDd
         NKQFiTQOTJEMYdTvv9h7Pk6dBff+vJ8L72y6pvZ4Gwp/AKK9S0VZzhfgnQB6KVIb85u0
         zHaQ==
X-Forwarded-Encrypted: i=1; AL+hErHjWCH0CLzM/eOwWDAbEU49uFRb6vIVDr0s6LKn08GKQw5QzxhCNhtP4lNBgrK7PSiGu97OCYg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKPEKr2GGf6K/sJ7wO0nMC9WA3kxp9AQ1Db0NN9rbXmzEhX09U
	RBajytKAWQg2jl3SOMeWLaQ3kF2WToGSgw9vyP82mhT0E1BWMIQUtGqHKXY94DEyevXlFit/2rM
	QxYDWwqc=
X-Gm-Gg: AZFdTZeEHdKdIqJyykn4oG1mzJzRm33xRVlDPEEy5sN5KylnC/H8hLVybh2ueFJcLm2
	S8BB/ZWxLGSO67VuutPDtBFBqrlxNJAsBdxgbxO+dniiM+65xbCVgJIaaK+8qdDDtoGbnQ4YedP
	n2fBC1HhQh2nS8jTmf1/+0S3qHGdgX7Bd5nRDw+Ipp11IFcTx26fCWFgsZ/INMJ8LWOO4vHTRBu
	DmJUPVOAh2ve/c+Sj/UH9o+979/vsHGTgY0NLzYMmCfai2jBo4Bi+E0unZiyObkghbqWZP/i6qL
	A85rYivZtDsNESlR8R+KsNa3fHn1BxoAYTRyhOOcPieU43SkHBt7vAtk8WXLX2/H5j46yskeWeK
	fahVil9AnoPzQShMg7/4HGQQhsFACVavIab0HyJEF5UpuLV0HBtTqKHV8QHFakZ9YXW1OVItBjv
	HR2b5RFzm7vhhoLQ1gjgWbWnC7EZfHJgIE9wlVOulNi8/0P5At1HtpFo7Icbk3AuDgE5QRugXfl
	q0s16vTi3GktRI8ECYJl6gZpeNyBktP6GjsMGAAxy+BIdhutIOivJTsfrrWsquHcfc5AWBjC6oe
	I3ebpZk/pIX+SaTZCSk97+M2dc76xHU20+tD2bo4wmvqA5QpG7ZRA1UUTqXhd4KHLVzejHqkRSB
	d8Pgb2zXlr+cBkJ9dLZL6ydvMEjLpNOWq51LfrcT++dfBtpQd
X-Received: by 2002:a05:693c:69c5:b0:386:d2a2:135b with SMTP id 5a478bee46e88-389bc40ca7fmr1348758eec.39.1796786523267;
        Tue, 08 Dec 2026 19:22:03 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm6626247eec.3.2026.12.08.19.22.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:22:01 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Ming Lei <tom.leiming@gmail.com>, Sandeep Dhavale <dhavale@google.com>
Cc: kernel-team@android.com, stable@vger.kernel.org, 
 Ming Lei <ming.lei@redhat.com>, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261207223647.472703-1-dhavale@google.com>
References: <20261207223647.472703-1-dhavale@google.com>
Subject: Re: [PATCH] ublk: set BLK_MQ_F_STACKING on tag_set
Message-Id: <179678652140.15559.2925310393557682058.b4-ty@b4>
Date: Tue, 08 Dec 2026 20:22:01 -0700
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


On Mon, 07 Dec 2026 14:36:46 -0800, Sandeep Dhavale wrote:
> ublk_add_tag_set() currently omits BLK_MQ_F_STACKING from tag_set.flags,
> so blk-mq registers every ublk hardware queue on CPUHP_AP_BLK_MQ_ONLINE.
> When the last online CPU mapped to a hctx goes offline while requests
> are still in flight on that hctx, blk-mq waits for all in-flight
> requests to complete before allowing the CPU to go offline.
> 
> Because ublk requests are completed by a userspace daemon rather than
> hardware interrupts, the daemon may be unable to make progress while a
> CPU is being taken offline. For example, on Android systems where
> snapuserd uses multi-queue ublk to serve virtual A/B OTA snapshots,
> system suspend freezes userspace (including snapuserd) before
> freeze_secondary_cpus() takes non-boot CPUs offline. If an asynchronous
> read (such as readahead) remains in flight on a non-boot hctx when
> userspace is frozen, taking the last CPU of that hctx offline stalls
> waiting for the frozen daemon to complete the request until a wakeup
> event occurs or a hardware watchdog resets the device.
> 
> [...]

Applied, thanks!

[1/1] ublk: set BLK_MQ_F_STACKING on tag_set
      commit: 4fb9a1b3c51d390d76ddcddf175a48d4423db883

Best regards,
-- 
Jens Axboe



