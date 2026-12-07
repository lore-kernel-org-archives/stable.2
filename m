Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796660523;
	b=qxtz1oQrUhBgVZOqoaDV4Bqvq9booAnYj5ytaGdM29jY5YwD/RvnVmKS1tsMNW6pdPiR
	 XeLLdXZFAZ9XiwoSXttPGFaLVO7Pp6/Bm7XeuNyhvBl8Q3VziPdgufvK4Lf9q/zPUJVBA
	 bHx/Ocofw3mGufthuf1Iyz9lKlPUWlDQA2oIGseo5xHDXoYBUSsirgp6nKBrsGl7x15Ly
	 5zHLgdlsTiRRXFb0h4Ksaw7M4LM6HuvhENrc5aNTIDGXJ2wqMybBIg+AQRIxshZvW7Kom
	 codt0hwSKaDj4bX76fij4uve9CEElelae1tE/Hwb9uqRRl7o0rPZlauRmQYu5Hr6kAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=oF20fAlugKwt9W15bwZXmUC8prQUgpAdDOrHyb0d8MU=;
	b=fFfi5YFREHJ+wrsc9U/RRAxDncMWY4TIrqM3lb8HhNppJVyNrgAi4YBXfexml3L+BomT
	 8OWrDtlcTgMhvM++VdgdQbI41NN8ZOCVk+8bXHJrAIrFZ/AkYg/O9NCatCxJiKWevdYdz
	 AswJHHiJVSr4dc5wzLAT8cwPH8HTjGiH/wQP/z5Fp0xwt+ewWDOqlHljmdSXFdVZ+fKKf
	 taJW57MgGOyJ8S91iNRJfbTVi2SefNepDh5pCJ/vKs/OhcivAgpLCKopu90xXxSrDYeiJ
	 9DotzxHpN9F9xWn8qiUWnmI3Ex4Bc/xGUyCG1gPiTeBJjDgNlzX5gBKOz12x9ZODtzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CFIDShwA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77976606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 16:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77976606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CFIDShwA
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so1841841a91.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 08:22:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796660523; cv=none;
        d=google.com; s=arc-20260327;
        b=lGwfhsP2prh4n5bulNWG0xn25zimZxpoLIg/O++o5S0NFNkzzcaxqX/C9y0LIsDZND
         QGaKf++HVW9mSPtX+laBccKErTwaUMGmBi4fPSESHTDrFX+8tuwZ1J0jjN7Q9eUNv+cS
         Zi2uTST44nK2niFiinOxxg1dyUQwZNH7kG7c8Uq8Ws0pL5u59vWRqlJWB20cQ63snCEF
         xHeToE/CHG8FyXjqpx2b3dyj36zoHkVXyQpkLuj5Sg32vKq4CxX8PmSQsEtTqm86Z/aq
         IhJF51vEB0YQEtbzm5eMtxrfKErVRTfFkqnFYx6ofMJ2XXISqeOANUEPTMqigr3K3WoX
         zHhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=oF20fAlugKwt9W15bwZXmUC8prQUgpAdDOrHyb0d8MU=;
        fh=7lTkpHB/2KH34UpRXojdVAaQ5j50tR8fdl38+mx4PyQ=;
        b=iSJDp4JCyQq1YuOtfmdXfimTEBt+egyiCqq710Ztj9Skuj+HTN3rZk4fdQ6gdjXGhB
         HRAh8hRgpZG2XEtBn+v/iBake2JIhM4t0pcjD82o3f9iNJ/6BH5eOFOLNFGZRM/y8iiN
         R4FdKkV5XQvSQ3GgWIVr1o5MutamJJg+Lol8Q4KYySPHE03GKAsPeqX7i8tV8z5qA2yU
         U0LaWxVE26uGsqJm4dIijmvlwuROAeGOMaisUMYVEmXaDrE2x690yw/ter5+VFLqF6rL
         vmUbU3BpplhKSHmgGydquP4g8mq2+cYvR7QAPCJAz2QGEE4MGS7vH+zIBrpt+ml2H7DR
         nmbw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796660523; x=1797265323; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oF20fAlugKwt9W15bwZXmUC8prQUgpAdDOrHyb0d8MU=;
        b=CFIDShwACm3khlKca74093DjAX66aS0SNOwPhthfx9QbvQy43SxA4bXEpZTz/Vst2C
         uqd8wSMBKTfl4O8c6iB+uSNGghpxPn5kiio0u5+T+kdvZRqZXkIHuSkFnT8k5pVRsf5l
         F6J++Ap1LPlk5Gn7sHEG7lMI83zqBPD/JFKOVFfcFsgt+M0Y2cg09WiXbWO1B4iC1zqG
         ifItmNPMzKBf6hjBa0woaXxq7KY+rQM3Gimg5KpjfVBwkzEGUoYT+0M78hThxgDjW4NP
         gQ6vf4l2AKGilniighYCHvy3pdci4sDwKYcDglMav7mJ/pA0ku6nCVMpsKPgfzbA5Mu5
         NDKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660523; x=1797265323;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oF20fAlugKwt9W15bwZXmUC8prQUgpAdDOrHyb0d8MU=;
        b=oGgoUDgegKVqrZsy2cvHlq1M/a/6N13hQEU3eeTCB+XXJI+72YVXBSytX4v3ytKWve
         qpqt3QmjoeHAVj/qqc8vf2CP1qwEqZUWHmt6yWTmFdFKOeHUX5q8PPTIMsyOvx4VTy85
         SnidSBaRf0UijwhPkCOf3Xgp/5VMYdOkMeS0a6h9XxMZQi0dO1QF9KIM4jQYTYeKGy2d
         9QbWlbCv/rz2lJM2jges2lP0z9smnU35Fr48UIFhYORQl16WkFFTjbvUYA/2fu1oljl2
         Lk1ZokE61ll7wfhZ4pTkbEur+80BtJl64HfO8rjqMsNfqNtEiMAztARVlih3mHpI2TFt
         IcVw==
X-Forwarded-Encrypted: i=1; AL+hErETGH5CUsfCER0dR48+lw20zYw5XoU2ZIx6l7D7TbqYScTaHwuTQfZgEihzL1nYxBQCQUrSAkQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEUSlIRapfAzfUSTILlruFeScE9usD5tyJXaRFMMVgg7BK3Qu8
	EaGc1z6IkBbHAx8Xnw0NqhFTdD7s4wosDHbBZnQl8bChK7x+8ZOnLscUMmAS09uOLoTu0GuvsQM
	YzkNiGPSh/rX1Ji/kB0A5Y87I8/WckmE=
X-Gm-Gg: AZFdTZer8hYr55TZTTsBOnJa3tk44cc99XGIapUtdjoIQNr8ofcoXIi4dTQGsfd+1Sw
	nbRIN+JAmvgIcr+eOrybrfrSiJeb4DSMgHMi6IbvluHIpVMKxbOueZoTi7Sh4UdiSPn//NyPvnr
	z3wt3uJRK31j0/dy5I0Z8yOqLeMk7UfFs2R1wXDo/JmujCI1/xLAYUAIvntcmlR4cRWv+sxPsp+
	xZD8x8htoRiukpk+G+2AdUlG8howEY0HDl2YyZ+up0lOhxa9Ci9gplhgeTaVb9sWIKIYkOhctEW
	JSxUzco9xaukpGaVnbL0Qo8R9hfRN3LaI1vkyNCkZW92exNzQyionQQ+ZyJM8YAsjDveiicUAtO
	AqaHF4OVTQjBBvYXdLSz3ap0FCH4RUGf/U8Cwl58NZPbLikGxAO1QzfZJMkul2ldj6mk=
X-Received: by 2002:a17:90b:5910:b0:3b5:32db:12d with SMTP id
 98e67ed59e1d1-3b5e0658b8dmr10257892a91.16.1796660522745; Mon, 07 Dec 2026
 08:22:02 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-veth-napi-rt-v1-1-02b900f75067@gmail.com>
 <20261204092007.CKM9zFQP@linutronix.de> <CAJuRqcAyCDyxi3ijhPvpJQth85BnEzD7PWRcnOtV5FRcxp3L1A@mail.gmail.com>
 <20261207093623.1JEfL_Wn@linutronix.de> <CAJuRqcBR=HpZ+ExWe485JFzuXMU=XzY2raPZEO6hS-HC8J9aDQ@mail.gmail.com>
 <20261207154820.nKzjBDHm@linutronix.de>
In-Reply-To: <20261207154820.nKzjBDHm@linutronix.de>
From: Florent Carli <fcarli@gmail.com>
Date: Mon, 7 Dec 2026 17:21:51 +0100
X-Gm-Features: Aa3M54rr2rcG8k6jBpq3kxmEN-JI8o508jgfcum3niSTYZOgPwkMZlgGO0nJyMw
Message-ID: <CAJuRqcBBt_ovc_BWZUzK0haW3KCHf7+4BvEbD0C-AdqcQRs-4g@mail.gmail.com>
Subject: Re: [PATCH net] veth: disable preemption between the NAPI mark and
 its wake-up
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, netdev@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
	bpf@vger.kernel.org, Toshiaki Makita <toshiaki.makita1@gmail.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> > I also got one thing wrong
> > in my previous mail: on PREEMPT_RT, the backlog runs in the
> > backlog_napi threads only for packets queued from another CPU. For a
> > packet queued locally, ____napi_schedule() goes to use_local_napi, and
> > the task that runs NET_RX on that CPU handles it.
>
> This is enqueued on a remote CPU due to RPS?

Yes. enqueue_to_backlog() gets another CPU only from get_rps_cpu(), so
only with RPS or RFS configured. napi_schedule_rps() then schedules the
backlog of that CPU, and ____napi_schedule() wakes its backlog_napi
thread. Without RPS or RFS, as in the reproducer, a packet always goes
to the backlog of the local CPU, and the task that runs NET_RX there
handles it.

> > With two interfaces, one of them for RT traffic only:
[...]
> The part that both use the same backlog device is probably subject to
> delays.

Yes, that is step 3: A's packet waits for B in the shared backlog, and
the patch does not change that. Step 4 is the veth window again. It
holds the packets that other CPUs send to the RT interface, which never
went through that backlog.

> Correct. I probably mixed it up with something else.

Thanks for checking. v2 is out, with preempt_disable_nested():
https://lore.kernel.org/r/20261207-veth-napi-rt-v2-1-8f018a24ae21@gmail.com

Florent
