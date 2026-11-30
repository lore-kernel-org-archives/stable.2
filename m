Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004772;
	b=K4i9CIiQG3207WYISVT40TuAbdZhkvBxkqBtf4PIMfQn9eiQAhIFxBkqysFA751EXn9X
	 2I7ipXK/z/kzQN7hksLuX2THO2MwXO1JfIcgU4t7c4cEVmth32GjXd93v3shwqGiBKMLG
	 ty8V0t1aCWqf0b4L8lSDb7AyEvdXRaVytz+gUymOBhSQsgu9YgJ+NuLpShOYjUmft4okG
	 KnkB4fjMyLspggNlDIuoCwgDAPNojToLuLsIk6RPjoUn5739h5C2Lq+sdi+Jgr9XVPf/a
	 N3MCUlewj6j8gtMDASK20N2BF7xQBOezZc9oWaM2X6d737dgcuMzXEgGMZIHth1sYKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=12SzUUjb7S3anzisJauiBF89HkApqqa75JjtI3QnR4s=;
	b=CdTlLuaqQzubkDrA2XPv4Gr3r67nym4vmR5SzIlF9w9lJ/s12cZ5GEfJhzObM5VtZcrn
	 veUcb7MEnzPFDklCmCEfaCqiVZINyZJRi5x6BBzZClSkFHluUV7I0GmFcR+PW+wAMlVsT
	 pH75qQd00bV/JXoABe9mcQLvY6kArkKFJwzJEXCev6U+vgyMoLovGi5TLpJP+CktKty0A
	 /83YXgrXbSY0K+9/rjWm7/a3njU/YknbW3oxKFBlqMU0upJbH9oWYisyF0PSKcBy5xxPR
	 o3c0Rmsy45l3uzxl6ZVkkOWFClDou1tHeU368yZffBebf25iXSbah4AnwAgbrfUAY1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwXIzpr5;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 691F5606A330
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 02:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 691F5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwXIzpr5
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cdd8c20bccaso391062a12.3
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 18:12:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796004772; x=1796609572; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=12SzUUjb7S3anzisJauiBF89HkApqqa75JjtI3QnR4s=;
        b=vwXIzpr5uel39UQZYKxg5vJud4Sxcb6m4JD0mw1hjDPc/BC+MIjE6CjHoLAkCU1t/j
         59rjoBkZj0OlPcLsT4CzUVoTapA21L6akb+OVb4VWdScVlRi/iD2EhyIq2Osuz2pAKla
         YCwkIppSNFvwCXk/YvX0HdG63inLOmXhmHVEL2j/DfM85ttqgJD4xUMKyLWEQ2gmPIAg
         3g/OohuiaRwpYdixKJ0/ybZPxkNKA4lWXjnevFXgD8Dr/NTwHJQYS0Ldbz+HxCq+b9Te
         t972fBN4hxti9jb2VLteicPRNltzPwnWNsoXxW7FonbWb4XgPFgnCTX2l+MXGaahkAKG
         17gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796004772; x=1796609572;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=12SzUUjb7S3anzisJauiBF89HkApqqa75JjtI3QnR4s=;
        b=WbCtcZL8TlUZF28ZhGi97pOu0P4d8xnG5KhcPS+6Z1FOQpsju5EluZ0UvjvX734wRj
         JpSjSGfYsul7K/nyOKzTNXSPdZ8HlIYQNC0bQlqfF2TOwLnGD6h3mDtvnCxhZKBgU0EB
         oyf4YEKNEyq7CCRA5JRBHtseropm6Bs0xFtOwVgVrqEAnmkkDYKqUH/s+qTc4lkL5KBm
         DI79L6vMWtJ3nJFhrhsHTQtGpON722uMRuhvHTIyClMCrAQ6dmdMwQ6UvOEVhce29rPU
         xy7iL379DuBvQ7nKGnQMbVwidwmVGEm00WUSDS9ANh8LK7qtlt7MOTHT3onEINKWA0IW
         Op5w==
X-Forwarded-Encrypted: i=1; AL+hErEA3To1yBbQLQSJFAPAZ/ru/cwfjYPRqa1dMhUX5ozi4Y6yHle+k8ePOpSigUS8YWrMJgaFEYU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9gZ+YForHBtaEdf5ePx7b5eFxC+r1y4lW55AMh0AcBo8/z6a3I
	5B3/6c+QkFKeI/jkrcUWjTm7OwDhGY/8ar5ea6Th/jLiyS+lKgDjATIUAks0TVe3WrU=
X-Gm-Gg: AZFdTZd4VaFWMEn8z+/pAXtqkwOgiFWaCLEwg9E8emwAbomPB1tYOaeVv31RFioa9Ca
	u7LNTAeTcAtkO0Paq1cGWT6tOR4gCskTeAeRM+Lsx671ka+mH5WYYZNpr82HydkQPrcxzfqM0VN
	VGX0OEBcsJ9pvpl5JdNYKVwIaLroz6zLObdlC277yKMjOlBTMzcaXkhyza3FBrWhqDz25PZTXOa
	2MEO6eBOkU14QR2u1Api6agAE2OUjJaud1pmbtS8X0NhwxDmTLi2IDjYOAZdLQFf/ezEul3x3rz
	gvdXpjbZMHcrKVEEvHbnTwJvditX1wccpzSs6lnsQr/9XBaxMH67rhqxy5xnbTDUsRnJh5aBs+k
	aevk/UxEaMJy0Angvp+VtU65jemmLoGZW8+jFwGQQUiL01eKmIAiRmWRn0P6hhyAhalv9JLe8Mt
	Tm31iGln3c3XWFM9yUsEpJM0nE4JlrMkufilSqj2GI+CwXNU96KUQPrNS/bIIonQMSEnF1M8xQl
	HNq7yXUA7fGlamUkRI5KrHZsIAhW+IvQJQMD/gKxftzaavTQomS4Ta/AWYBFYCm4ehfJ3ltvst4
	t5OcMjGby3ldWPsY9OI7UBEn
X-Received: by 2002:a05:6a00:93d9:b0:8bc:35d4:a983 with SMTP id d2e1a72fcca58-8c87bead563mr36065225b3a.3.1796004771698;
        Sun, 29 Nov 2026 18:12:51 -0800 (PST)
Received: from gmail.com ([43.224.245.234])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f571sm16308182b3a.34.2026.11.29.18.12.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 18:12:50 -0800 (PST)
Date: Mon, 30 Nov 2026 10:12:02 +0800
From: Wenwu Hou <hwenwur@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Frederic Weisbecker <frederic@kernel.org>, mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com, linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] tracing/hwlat: Bind the sampler kthread instead of
 setting its affinity
Message-ID: <awzbcmIfEDN9843p@gmail.com>
References: <20261125084600.2306377-1-hwenwur@gmail.com>
 <awbklFE66PIMKFop@localhost.localdomain>
 <20261125103822.2129a7ec@gandalf.local.home>
 <awcLwio_qyE3d1bL@localhost.localdomain>
 <awf4-hjPFkBxPUev@gmail.com>
 <20261127110037.6ab35dae@gandalf.local.home>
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
In-Reply-To: <20261127110037.6ab35dae@gandalf.local.home>

On Fri, Nov 27, 2026 at 11:00:37AM -0500, Steven Rostedt wrote:
> On Thu, 26 Nov 2026 17:16:42 +0800
> Wenwu Hou <hwenwur@gmail.com> wrote:
> 
> > > 
> > > Right, the affinity should only be changed by the kernel if tracing_cpumask is
> > > written. Otherwise it doesn't seem to make sense to let the user play with the
> > > affinity.  
> > 
> > I agree. Perhaps v1 is better.
> 
> A version of it. It needs to remove and prevent user space from modifying
> the tasks affinity.

v1 already leaves PF_NO_SETAFFINITY set for hwlatd via kthread_bind_mask(), which prevents userspace from changing the task's affinity. 
Is there anything else you would like removed or changed?

> -- Steve
