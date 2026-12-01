Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796163019;
	b=tze3QQt7j/o/Bmn+6vdB8YsLZyk6KY1ofdGiAWIfVtkRwNOXIIU/J9dk4BPBEsupvURI
	 nOWEnjJisdX7sq7vzafYBMfPhyIJZE6YzZUVNjIgUjf0ZJBQFDso4acr9QZPy1udJa9PF
	 Vmt9DADZ4fsjTdvHCvnfqbfroMlEW+FvID48mncLs4MFDXk/sRxThPLMQaBrFfSUzz+Mx
	 mYUPncRAxkd4f6Y9TfhjxY/ycYF+tPyULp4d/KMZwu3oYm3VWsP1/HMgyLrRfc0cVWm+N
	 Dc7U0dLgLJCPypMrjUXW3OhyfrnrFexhzgCgtMkY36IQu9QfCRQ/mcNN/87+ylkxAVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=4R6gUEKx7ulRCWksY8hEGjP7NzQtwEI3VKJ24QM1i1A=;
	b=EanyqzVQtecB7PlnHmGl2W/s0M+ToG5bF4qRRdKZ9u004YUoRZFHC7bD0ddgcmr1DVD0
	 L0ZDf0IM22VJI5wzy9VtyJT9cQ9Qa2qhhUDHmaBGpmy0URI5dBP4kijDzAoHGWzu2EcOr
	 YNQFyIPPS6KirTCEQUX1gEBQISXxeXPz80jpGW9/PGocZsmGhWOV8vKPCki+XBsOBMEnP
	 8qdMnJ18cvqLT+4zdASF7fnFJkvWV6xd8rTcaKqgi4wznux72LOR3gUTWCo2C2nLrjHhM
	 nV5ye0AmR8BQmtkeIBZDm3IRlMAEBAN2RqOU8k2asgnigeWnuxw0CaSh+0Bj6TzdLvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ex1BEtKk;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25053606A323
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 22:10:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25053606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ex1BEtKk
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so6650485c88.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 14:10:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796163018; x=1796767818; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4R6gUEKx7ulRCWksY8hEGjP7NzQtwEI3VKJ24QM1i1A=;
        b=Ex1BEtKkE5AOdCQlQYdSXXyAH4u/pxWQE3aWn2Fpl/FDJzrJkziUK1iW4J5mTG9xWM
         X7buiY+0pXQbrAKZ8kOs5RmubbKyGY13GE0aZyLGi3Yiz5qnnr4WyMYjRWqOj/Grbtyz
         AdId9R5SXSP+4BKYk6LQ+OyJ8f3+YVvXkyd26tTTAzvep4JvngE2cQ5Km14wjUAtXYsq
         MVeKw6StMcdCwid+3TGwpY3jwoKr0GK0PnaQt3apbtO53zQMMVus5T5TsXjEn5h4x+Rh
         OaIyar4BAoAcvVXtyQPccPr2YrusPXiigqDUb9CdTrkdr4sRbqsvSUbUDIfRR2qdZW4f
         qPSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796163018; x=1796767818;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4R6gUEKx7ulRCWksY8hEGjP7NzQtwEI3VKJ24QM1i1A=;
        b=N9C4muHqN1Ci2kN0UbklUHNc9B8916CUC2blbqFIklKs9GVz9d8mYrjxrYtpmOUyLz
         0fChE/U6r27xGkrZSlUxLvCQV1aInhexxGvDaR/rCedqEEhTnIB1by122OokPvzueDMH
         8Ysg2+WxFq9YFsQEcyk19P8pSQcsXGnUznKIsf/401tGhBKqJPP8zCVRTi+sYWTPN8BG
         a7voFxnEQa4pK+VnZDIRZ0cga4YKKDdwVT/ANxtt2IjqY/oK4sFpIlHrgiQ61pice30X
         V6FazIXMsXrDVSFiPtVWw1ZNaXtF3UnoLcp8PET7xvHuPnu+uPck+QQX3+/qUOQaQxbs
         7PVA==
X-Forwarded-Encrypted: i=1; AL+hErGjEBW73vuYOqLLIzAcdgJpwoBYPx2G17+bCLC/Z36pBALTw7wdbZFr3SGUyMhYHmaZDywAnW0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hwyxKpfuRSCFEz9LlfP8b8eOtOg5pcnKnWcJ8oWhsuXsQhzw1
	lhkPk0UR7cXGtAvEPmUobND8kA9GwNB9tNzpBQiHdUiKu6iMpn678IKT
X-Gm-Gg: AZFdTZegIcjWvKt7mzNroChWIC+uLCNdt92MnpVRLUgcoWSYLfuClZOYaGQ4RKF4+MV
	mwfPk1WlLmSToNCI0P7BBiDZGw8PXkgjXr1IVgk24ejwJ0J9pQz7EYAUnnmKEpPKxOn8c7hDV9n
	CT1aM3sl3RiYrmVRtNZNPSHK1etiRGGTSPlf+NlkzcClfS7/Lg9ua5kVCsXLwViHKBtcY0mTgkv
	snIiEHdyGk1w/+e7S4gSAPhPBSw3p6yBrr3ALlIottHoYR0madysjLcb+ESTYg3RcGG4tAUtuqE
	4xcN6kMC85X/CRhxdlapZ68IH+wjNgG2xM1dmyl6pGRO5KP5/kxek832BcEIYELW604GuhPyDVi
	QXpq37TfbdvrtKYZm/scMd0HZ0vBnfV5Bb0BgdiFtnvgWopezNeXpT3j8OnxSeCYrMgKfa9p4xA
	aGds0kfLhDx8w+WD41S+imcm17EQkyLluAViUAKedWlF/bs81JdUsFshCioAMxexrn7tj+RGS9m
	nQSWW/AM5btaGfEPoERCe1IMesdmzzDmpOsBsTzfmJhNpEo7mIRoIq3ZBjptlOZcvYWU1TpinqI
	3JuFDUPQLvHoh+9bu+poMQNg2/7G4Q/BKCAkAlsPz+PEN00M8nChbAXgbL9wbl2fAUUg
X-Received: by 2002:a05:7300:a986:b0:386:c6e4:5732 with SMTP id 5a478bee46e88-386c6e458eamr30965261eec.3.1796163017858;
        Tue, 01 Dec 2026 14:10:17 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2b2:524a:9b40:57c6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm48425085eec.4.2026.12.01.14.10.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:10:17 -0800 (PST)
Date: Tue, 01 Dec 2026 14:10:16 -0800
Message-ID: <99f5d4890e592841187d73efeb7f4fa5@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: "Steffen A. Mork" <linux-dev@morknet.de>
Cc: linux-input@vger.kernel.org,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-m68k@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] input: amikbd: fix scancode to key code conversion
In-Reply-To: <20261201164021.1170152-1-linux-dev@morknet.de>
References: <20261201164021.1170152-1-linux-dev@morknet.de>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Steffen,

On Tue, Dec 01, 2026 at 05:40:21PM +0100, Steffen A. Mork wrote:
> Previously the amikbd.c driver passed raw Amiga keyboard scancodes via
> input_report_key(). As a result incorrect key codes were transmitted to
> libinput and the input event framework, while a remapping was
> simultaneously being performed for the VT console via
> amikbd_init_console_keymaps().
>
> This patch corrects the transmission of these scancodes by ensuring that
> the proper Linux key codes are passed to input_report_key() instead.
> Consequently, the remapping for the console is no longer necessary.
>
> The Atari keyboard driver atakbd.c served as a reference for implementing
> this fix.
>
> Tested-by: Steffen A. Mork <linux-dev@morknet.de> # native Amiga 2000
> Tested-by: Steffen A. Mork <linux-dev@morknet.de> # FS-UAE virtual Amiga 3000
> Fixes: 5fa28ea42f28 ("[PATCH] m68k: restore amikbd compatibility with 2.4")
> Signed-off-by: Steffen A. Mork <linux-dev@morknet.de>

Commit 5fa28ea42f28 was an intentional change in 2006 to keep 2.4 Amiga
console keymaps working, and Roman Zippel pushed back against switching
to standard Linux keycodes when this came up again in 2007:

https://lore.kernel.org/r/d120d5000705031217h64db0644qb1e8bc8d8af6e78c@mail.gmail.com

It has been the driver's behavior for 20 years now and changing it will
break setups still using existing Amiga keymaps. Unless Geert wants this
change, we should leave the driver alone.

Thanks.

-- 
Dmitry
