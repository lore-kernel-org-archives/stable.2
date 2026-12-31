Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798694464;
	b=EUnioGttifzR79kcAFQqykp7Qd4uvKSmMlIJXzQyslZk87m8yooIHAfGDIJJWfllsEig
	 FQUIcAFKH4aTfcGCNEUDCu6cXEUnepZxK6h/EZJfVDSJ7W+gg6tcWKXUT335mg8Cuh1cp
	 +qeZNZ0NqErzrG+2vic9yslOKWaQpx22mt5Lxh4jl0f+HZRs/2ZgZd+mKSzElF4g2/iyM
	 0dVzIn/UXpl5rcUvsO3+SVpie4OlhSNmphyL1aU32Sp7BVj23YdTzKwdQ+eMNMPIi0bPj
	 cMADSNi82tyOp206aEwxJ3KravQUQ9VRjxh7l9z38Unfi63WI2NgmCObG4S0tsr9xIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798694464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=JWB+9BBsXeyeP2sGPpJyHpToXCG/zaKL5IOS1HfBtpI=;
	b=MZlUVIhDaVWY9XTNehBISgH33dqB6bGVkoA3a9wx6vbnpIDSD2/e9Id/T4pC+Vswxl4X
	 6lHeW1HXHg6yRftemjDPwdMAS7ikndYVW8P6OGR9T12s95K/MudLCreX0AdzIWjxO1QWG
	 rTarKIGyES2IU38teCVvK5o6rsfiQw7WhdUIYa03cnrp3xGehRW3sv8zNninNXBiVaTgO
	 Lw3b64tqHScOpDII1RNNNk4lpWsoNbwIGYKzaaioYYQOKAJH4PT3R7z43xWk1ORzlkaKG
	 4Z96bz6Y2LTHRO91KaEYl4Cc6+OnZtFXYVTsqyqAJcagg50YjT9FXV30nPZbT2zBuKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="AT6/bk8y";
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83B4B606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 05:21:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83B4B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AT6/bk8y
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-4ed6d69bdfaso4800587b6e.3
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 21:21:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798694463; x=1799299263; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JWB+9BBsXeyeP2sGPpJyHpToXCG/zaKL5IOS1HfBtpI=;
        b=AT6/bk8yEIg82bRMtcv6gzUNhg2maR12/f/hry7Zffdsol1pB5fEh8yU6GBbWLo8nr
         1Uk9qShXYIkrxnNlPVgzoVkIgnMOtp8IpYwt5C2Zw8C5n4A/RRmh5M3nsJBsJch4ahW/
         tueuY2Ya6QKxq+GCZb5A70hF6kexxWaE1koLaPh4vDwEAhZ24a+IhbiC7NdGlb3Q5ISR
         LkFdlrCu7gkeUwO0k0aHedvJ+4h9cV6GhObvg5jOg5EPnoITTgf5q4IRVdrtwmXW/451
         EDwcENhdEDdO4LY9t+cn3vO68pTKecdpFwxFJhiA1DhD8Zqix/QVRbOZ/TZCR4u/kNJV
         Dfaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798694463; x=1799299263;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JWB+9BBsXeyeP2sGPpJyHpToXCG/zaKL5IOS1HfBtpI=;
        b=y2Yw+Eq1aBOBmT4ao8c6pwdGQ22ZwChH1aoxe9rCLMHdrfFtJmElKV4BMCgEj9Ljbu
         /a73Wpbaji0iyN90PiMWH5RyXa49PiIlYMspYNmTUEYqLN6ai3C+JnT5OeZdQKSNh250
         JP25c1OgspxBSmgU2+ZxEiAxQFnVLOi42O09QsPNVhaAhqfNXtBkNPVFKkm+V1FfoJa2
         66X4FR3yHg3VXKScoI4XCP2xFREFD1F8YZ51MY1B7RFyXRK++GgPWJBqJEjtEGyV4xIq
         9fecir83vGnOhL8DogchmOKjr4y8Wjb5oDRdFo1IIvUKty0rIIjBTFFGXTQ/4ihTpWyg
         rXgg==
X-Gm-Message-State: AB4q+uF28gTjg6rNKvHjZINx8VY+TRVMguX9us6aNasGiyNGG5Fk0UAG
	/jy9a09uIMs1dQYNNj5D0uwE5vEyZ4oIGmRul1djLKFHLwWajYvgkuJFYifI/xPZCDs=
X-Gm-Gg: AZFdTZdK8eJhKekNNor89LHgu26ON2ynIQV1VfbaFHBiKcLPrUcCcg6C/sgFzm9T4xx
	FPo3wGdu1oofCuRh+hhudmSHV2lFS050TKEpg1mB618Jwrog0tnMhq+sxv5Ppl9Zpscpfu3oeBL
	llmAMTYwslfue5U381co94tcuWcmo6gfylMa5jTN4K9iNupmwk4ho0rKKHrH4XCIsmUhghP/x/L
	Srm2PRqsfSo6ZIieIaYanij33SnHt+ph9aHq1KfLMr3F5wcr5mR8bdxXXkaZt9MCcT41OexiCcn
	YyoFwJnQXwmYceLnTb33fwUV2FNBbW2DR+synKWJkhbVa6YP6YS49iXylaoqmYDgPxQBKB05sfQ
	If6CAyX6BZTy+1NLphkJzeeFI8nJiuGqwo4GnVZRHW+DDAK+YIEIGfGq3de/D3G+1bdgYb5U9Ew
	DiGGSp/BSrqwePVPM4vGVRDIlbSq+CbBGP6gWtssBekXEa0+JeNT3YpC+nHfh4yP20gP+FhKTSo
	jWoJKaU6PlNLkjhrAeRJH/5Psvyo/1P/6Io4NVNsSAUJub1M3OpN1UVldLta2z9iv1mckBn8pge
	NOTXczbe8bnUkUpsDBZrt/mVzbgmz7F9ymG//U0x3EEnVweP/6OagxzjRVz53dcNrPPg37mVLT+
	PiRKMWvGPl25c44RhAwx2N8dSLPyyamtqsiod3zSSBdtUmAwYfcNQ9pExfGLpbxtRh/zqUK2Apb
	Bdo+58OOTmZ+0FC/It5ye2uJlkpwCkPref7Urjbg==
X-Received: by 2002:a05:6808:6717:b0:595:4ecc:eba7 with SMTP id 5614622812f47-5954eccec09mr8691912b6e.38.1798694463351;
        Wed, 30 Dec 2026 21:21:03 -0800 (PST)
Received: from fedora-laptop ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58566e0f697sm25037262b6e.15.2026.12.30.21.21.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:21:02 -0800 (PST)
Date: Thu, 31 Dec 2026 13:20:57 +0800
From: Ming Lei <tom.leiming@gmail.com>
To: Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org
Subject: Re: [7.4.y, 7.3.y] Please pick three ublk fixes
Message-ID: <azXmOcycW3JSU2IY@fedora-laptop>
References: <20261229021343.391232-1-tom.leiming@gmail.com>
 <2026-12-30-1-daily-reply-0006@kernel.org>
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
In-Reply-To: <2026-12-30-1-daily-reply-0006@kernel.org>

Hi Sasha,

On Wed, Dec 30, 2026 at 03:44:38PM -0500, Sasha Levin wrote:
> On Tue, Dec 29, 2026 at 10:13:43AM +0800, Ming Lei wrote:
> > Please pick these mainline commits, in the order given.
> 
> Queued the two for 7.4 and the three for 7.3, thanks.
> 
> > I will send the 6.18.y backports after that.
> 
> Your 6.12.y series waits for those: 6.18 still lacks seven of its 15
> commits. Could you also send a v2 of it that looks at these?

Thanks! I checked both trees again for missing ublk fixes. Could you also
pick the following mainline commits, in the order given, on top of the
ones you queued?

For 7.4.y:

  b79225a8965f80b448dcdd236da2e1ca0690238e
  ("ublk: cancel commits arriving after the quiesce scan")

  fe48d1a8408ebc48459c864597533d7841818507
  ("ublk: fail READ/WRITE if the result from the server is invalid")

  2dd900656b484f73117d7dd56e67f5ab7ca2f100
  ("ublk: don't complete a short request in full")

  b5c19891e3117809460b16a82a2bbc9518d8ac53
  ("ublk: fail a short zone append")

  4fb9a1b3c51d390d76ddcddf175a48d4423db883
  ("ublk: set BLK_MQ_F_STACKING on tag_set")

  f0d3edf210feb89bd99a8c27e64fb0e1a73ae1de
  ("ublk: prevent starting a device after deletion begins")

  f8d8fbc25e945a5aa4aaeabe828fd28fbe86b4f7
  ("ublk: don't complete requests with BLK_STS_AGAIN")

  6ba9f090d5376e523a39e37ea00b20d01fbc7f16
  ("ublk: pin ublk char device over the quiesce cancel")

  7ab0a7ed643108f55682a9e60eb50a7b8c8e2d9e
  ("ublk: let the cancel helpers take a drained flag")

  86ca8cabfa5ec5a0ec44d7f2d8ca8d6d0c2bf23c
  ("ublk: drain the requests owned by ublk server before quiesce cancels")

  ad78e89530c1569bea8004a43c31213f9125351d
  ("ublk: clear UBLK_F_NEED_GET_DATA for shmem zero copy")

For 7.3.y:

  812485c8ff2609489b164415befc7189965e1b38
  ("ublk: drop the device reference outside ublk_ctl_mutex in DEL_DEV")

  8067050e7226844fb32062b5cea947e5897d3d7e
  ("ublk: don't take ublk_ctl_mutex in DEL_DEV")

  b79225a8965f80b448dcdd236da2e1ca0690238e
  ("ublk: cancel commits arriving after the quiesce scan")

  fe48d1a8408ebc48459c864597533d7841818507
  ("ublk: fail READ/WRITE if the result from the server is invalid")

  2dd900656b484f73117d7dd56e67f5ab7ca2f100
  ("ublk: don't complete a short request in full")

  b5c19891e3117809460b16a82a2bbc9518d8ac53
  ("ublk: fail a short zone append")

  f0d3edf210feb89bd99a8c27e64fb0e1a73ae1de
  ("ublk: prevent starting a device after deletion begins")

  f8d8fbc25e945a5aa4aaeabe828fd28fbe86b4f7
  ("ublk: don't complete requests with BLK_STS_AGAIN")

  6ba9f090d5376e523a39e37ea00b20d01fbc7f16
  ("ublk: pin ublk char device over the quiesce cancel")

  7ab0a7ed643108f55682a9e60eb50a7b8c8e2d9e
  ("ublk: let the cancel helpers take a drained flag")

  86ca8cabfa5ec5a0ec44d7f2d8ca8d6d0c2bf23c
  ("ublk: drain the requests owned by ublk server before quiesce cancels")

  ad78e89530c1569bea8004a43c31213f9125351d
  ("ublk: clear UBLK_F_NEED_GET_DATA for shmem zero copy")

They all cherry-pick without conflicts or changes; b79225a8965f needs a
3-way merge on top of the queued commits. Every 7.3.y commit is either
in 7.4 already or in the 7.4.y list above.

Two are preparation patches:

- 7ab0a7ed6431 is needed by 86ca8cabfa5e
- 812485c8ff26 is needed by 8067050e7226 (7.3.y only, 7.4 has both)

I tested 7.4 and 7.3.11 with these and the queued commits applied, with
KASAN, lockdep and UBSAN enabled. The mainline ublk selftests pass on
both, without kernel warnings; only test_integrity_02 was skipped, my fio
is too old for it. For each fix, a selftest or a reproducer fails without
it and passes with it.

4fb9a1b3c51d ("ublk: set BLK_MQ_F_STACKING on tag_set") is needed in
7.3.y too, but doesn't apply cleanly there. I will send a backport.

> 
> - 03/15 has the same !(issue_flags & IO_URING_F_TASK_DEAD) check as the
>   copy of 845db023a8ae ("ublk: don't issue uring_cmd from fallback task work")
>   that I took off 6.12 on December 25. On 6.12 the flag is also set when
>   the ring is being closed, so a punted FETCH from the right task gets
>   cancelled. If that leaves ubq->ubq_daemon NULL,
>   ublk_uring_cmd_cancel_fn() warns and returns without cancelling the
>   queue's other commands. This is from reading the code.
> 
> - sashiko's findings on 10/15, 11/15 and 12/15 [1].

I will look at your comments and sashiko findings on the 6.12.y series separately,
after the 6.18.y backports.



Thanks, 
Ming
