Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797311397;
	b=cGw+WIu3YUD9QHHaKiRrotQ8EfDytzDybDKDF6Kx9f9iE+iTLfUDYRofqbeFpTva/8of
	 bb5YNYmrhgUqOxvvJ4iIRkgFBGPVDaZa/xg+GqQu+99A5l3SrzZ2QNBZewG3o/qbD9OjQ
	 NJ1m/2MzFfgP9lubK9pfBZ4JSxL7MqhbU3Qk9Sw3yu3PqKbdFKdyRNwis/Bh6utBYRM9J
	 oNZqLfVa6l29gW4/5/Wo5PTUoux4lq9xoeenqZ/hnZZNkbezMKEUG5N+7/ZwHs9BpE2sg
	 K3oBaxpujEjNjWAcAVi5tI0bPIyT3CaP1dW5bi0lAh5C6DghLaosnWZP/UkUKzAxn6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GLKT6F6mBc44xHGRuWHKilhd8q8fBrGoVswMP/i0mgU=;
	b=NeRR6jUBK2mZQMQ65Jy1SUOnvg4EAxf49MfnFehKRuJ8BE3shPEiHCLSy1qV5FdDTkkm
	 djn8Cx0DfXSlNbEwAVBlQUabRlon3/e7ATaGfqBnLW3ysGEj6T+RXIX6w3MfhM88Ig/dw
	 25NEDbfeP0iVINsLqhzxUGcBHityxHwKrS4thdI29ncZcv/EF2LpbKRd5ERh2GJbLFYRP
	 1gAGNqcM01wlgxUSlb2M7M6kZggvi1z6bFygW8x30HpGnccg+5w5Qh6I1y2TAEbLTiPL8
	 npz990iCLE3vZUGpodfp2iotedzxKQLs9spuEaXds+3wKwv6gc3O9N+YNwvb0j68ILQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ex3GgLt7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5604F606A322
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 05:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5604F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ex3GgLt7
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c39dfe8f97so218765e87.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 21:09:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797311395; cv=none;
        d=google.com; s=arc-20260327;
        b=S7MX7D1gla2NWPL4ywMUI+XfUnbvg9wUNV4yZbQ6Uy2rJJ//Zrq0k7ZIM+n00HL6BK
         j1rrZsypGO45m6OziXhYFLIo+upWNn2z3H/ICpTBEZ1F+1yepChezeYXppQbMnSd64Hl
         /iVpt9iDWmJyBgjNrwsPumZEq+5IHkfZ0INqXfhdMNj5CuNkDrMaGX/z9OxsRbAPGrJR
         LcKZD/vra5fimvTYFOG+SMSYLQA+g84gsd8f6utgu8XBgy2VzOnocSa0CGwUmVlCff+K
         +aDDpIQKabb5oVyXLtUTz1y/Boxg7ZUPrKOrMtbLQAHjxJKMyEgLXLVDQ537UefH+Cxz
         oIYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GLKT6F6mBc44xHGRuWHKilhd8q8fBrGoVswMP/i0mgU=;
        fh=w/Qxnm5xXzc+84gyiVwDImhl11YNVyzvuurHUeaxJUo=;
        b=Ae0m1IoUR+gpqpQBXkFQQk8j2QToJZRPmqErRhmm7F2uPGe9cQzAyz/xpIT4MjabZq
         +egQmbJIGwZzdxKSsJULdUco1glW5SCqT70wyFzQGSu0oqks3j+xIQ4ogoc5QsEEbruf
         O77unCRubR2u8VFslmCwUvnesLx5AixXE1V/o4unx2Edu3Gu4vmNCMKHRAbmpUx9KvC/
         +brtpMp21P9RF6VSykjTCNziUVlrmKHdDNbjWrOchD+46z42lCDPLX+muYO1qQS6IpxR
         YtmYuMRio/P2B6Ob2jWSoUxpWi8cJyKkQViiwjJ3QsdWdPmemZV7n/r6AI3xar3w4zRD
         j9NA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797311395; x=1797916195; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GLKT6F6mBc44xHGRuWHKilhd8q8fBrGoVswMP/i0mgU=;
        b=ex3GgLt7rGhsxpfKGKdS5oTAcH03alGlj1Rs+nNwp+y6nBkB/RxN/23EQJDQFAUVm9
         0etEI7fziP1UlCW7SO08ltK+DEdsJVCceYDc9xt4uzhlyHIzVrfNLrFjb5fmZoZoxhYY
         FEdLR1ZJcVD7fbfHF/KJHBJqoOqqoDK54rq4/PCj7ANTX2jTnefPLrpe1Gv9OGQxQ0q6
         q8l+6JNZ+k22n8SdpTlsnrVGN0NWVHmJFNKiCR2KKvYWEHssX2sfvOnlZpQRHqOKQhs3
         2JWLgF0yCa5T8RuXvKP8eQPVCUZrDNV5EBDhqGgn8MsZ8SgYBHA7RfD/ZTwPHRz5GuEU
         C4Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797311395; x=1797916195;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GLKT6F6mBc44xHGRuWHKilhd8q8fBrGoVswMP/i0mgU=;
        b=KTkpwrxeBVNNGJyYPJyL8ccmcWBqHy6P3al4dDvGmhtJ90qWGsUdj2dhOwegzZ14Kf
         T6FFyJSY1AU9aVxJKscCNPLIex7SKnsQlrOS8g5dCl+ICNsRVw9/9j3aPb9PTY6Vag87
         tVb/NSxgTB3EFVMCEHscH7pTsBh4Zf60TPvj0upBUoEyEdbDLYPUdpGrFXr5MCNz1hmX
         /9m6pI3uBAgXp0BUnXANdP0I5FrDegMhQkdXkwyzCOdqWH/YqBleLFOgwZtaEVd6AtYG
         aO8PfNl6kvWoAN2RxhqFwomm1inCh3eKxxq60Ck3P7qopx4IVsJhOc2SkXyTtFUte9/J
         +sBQ==
X-Forwarded-Encrypted: i=1; AL+hErHy0qQwSSOQK16Vn6hpCKKwgBTLHWYs5+flbyk/if5N8OsPdGyPisCL3KnKB1111UdAG+bWgtg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8zxrDuJgVEFLJKK5C1riBw3Gtts1SLbYSr5F881OcZ8v/MDd5
	gi1bsj82mN6Nvnb8XImFGjQip4jqj7SL493UIYiWfchmNGkNMBS4d5I8YVcj+ZuiKsynmmIwPi/
	iQ2Bs/x06XpEqPqgUqole9Lllr+eqzsNZp2P9AWGx6w7EP8hxm+9HSYL9Uw==
X-Gm-Gg: AZFdTZe2quFReHxTjd+ENQn3qY2xQMxYcZvTrHIYj3dpI0HUM63wkyYrWGmHl/T+FJO
	530ZUFNR3/66pvU3toPI0cAQOesaijun64rHohCzBdi7QiyY90p6mZ4i+kBrAdI/xJ8jJ2cfzQ5
	mNofmWmjf+eDI14xRQG193RlxsAFwE5/iPAj5aHgotb6Cx0DlJfFRkLeF4l2Ff4PZDEXD/NP8Tx
	mghbHNqXx6z/hGXAhASTE2ddl2Rf0cyfZuIntaVI2frQc/n6VIhkVgYEdAbC2NfHaCDxSmfWZz+
	wYdPrs1LifytYAkXsBqyCnfjqUajj8Cngf9vbrJ7tpVovZOfXAXb4vsXwDtxDgCGMiKJdaVd0Lu
	mSMNr8zJkprt8EDApwb/2SEKGi4IGsUi74AS6
X-Received: by 2002:a05:6512:33d2:b0:5bf:d063:619 with SMTP id
 2adb3069b0e04-5c518921ed8mr2341488e87.28.1797311394888; Mon, 14 Dec 2026
 21:09:54 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260922050251.403857-1-oss.patchbox@gmail.com>
 <20260922011619-mutt-send-email-mst@kernel.org> <arWHzKEfy6HKMZr1@zenone.zhora.eu>
In-Reply-To: <arWHzKEfy6HKMZr1@zenone.zhora.eu>
From: Viresh Kumar <viresh.kumar@linaro.org>
Date: Tue, 15 Dec 2026 10:39:42 +0530
X-Gm-Features: Aa3M54phaWMKXnWs8LUH32S_vQ6hl5sr_TWVZkpSAa73slLDb24LAq-RIDj9PGM
Message-ID: <CAKohponsF=v6SpMP_kRvr5ZtAjra7mgWpsPNSV6adUud=v8N2A@mail.gmail.com>
Subject: Re: [PATCH v1] Revert "i2c: virtio: Avoid hang by using interruptible
 completion wait"
To: Andi Shyti <andi.shyti@kernel.org>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Yuho Choi <oss.patchbox@gmail.com>, 
	"Chen, Jian Jun" <jian.jun.chen@intel.com>, Vincent Whitchurch <vincent.whitchurch@axis.com>, 
	linux-i2c@vger.kernel.org, virtualization@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 25 Sept 2026 at 01:58, Andi Shyti <andi.shyti@kernel.org> wrote:
>
> Viresh, can I have a comment from you here, please?

Lets merge this first. I was hoping to get a better solution but
that's fine for now.

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
