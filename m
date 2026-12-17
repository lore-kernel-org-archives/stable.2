Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534525;
	b=QWNb635mb/8HRmjS1kYRwVWQvhECw45eJ7TKG8t5D7UhSXZfqCtGIL23yDBpxqVv15Vo
	 p49zD7UoiHswc2sqDiZ/dQfszQ3dX74zSki0r8Ce0U9BYHG3+hSj9+0M8d+CBt1qcIoOj
	 KoI17pqEGKNEySfshc0fu8hOSCAdhOR73WAJ5TkV+7wRtH+hxaKHI2XTHFrANCaGGAmgY
	 QuVGdU6KacBPo0+TKmrZLKaHjo8kHLqEPb30ba3QzwaR0x/vsPjJVSTnp0pcJnPQFMwOU
	 XNqPYslKLeHYY2CGMedpKag9I+um7trxCMc9hsIQU4mWFpnEHv/4QrgEzheerD1BGQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Yud33LrrZ0YjKLysOZrR5VwisCpF6hFmxuoTfFJSMoY=;
	b=dUPEHYHN0XHuHcRMHYgHSAfyuEFfAhmxQBWxmPiFAeEPpEwGhWW0ikd40DavOE+fH7PR
	 OcPDU8R2wD+4ZnpxV2BQTNltF1m3DCGkWjbdha01vztenzzSkpj4l9Sx4FhYtUfritK59
	 tplyt1vb+U3joaUTRBjn85E1c/z0bohU7mEJ//a3n5bFJw1nMmkG3D9uKvNF/pKW97xK0
	 42bsNmfbg+WPBvd0uqLrZl9M6B7NJuN2ngj4070JOQnAYWpxTWKQoiXl2sluesMOGrWEN
	 H4IfIFPCH5bKAKo0+AVJMeb22LrLostw1Iu2KcrqJo2ksR9NbSkhGyqcpH5Mn3tb3/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=b1toCud0;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E091B606A323
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:08:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E091B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=b1toCud0
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f146d5607aso17115ad.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:08:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797534524; x=1798139324; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Yud33LrrZ0YjKLysOZrR5VwisCpF6hFmxuoTfFJSMoY=;
        b=b1toCud069oXnvbbwygac65PM1D1BI8f09D4RkOO2gKEFyN+vUCc57tKvd9NN/Fyws
         roSV2NxaBLiYXYX3ejRR+tMIATgPXkij/m9n+GGdrx4Mwc0YIBzUu9HcqQenOclhL0/x
         BkVgZ5Q6OGuevEW/vEnqz+FSUZD/BM/ALUCq/nFQRI+0QeTZI4WQD/nDMd0Bs6fMJtw8
         6vHTG23n3Kx0ihpO0W0vn0nw2mHKxufyompHARQv3yb57/Qrk8wG3X6rZwKHbPDrLAij
         tWjZZOjlyBP+cQbdyXjdVAeoJSvNhV4N5VW0ZqFf1Zf9ojsQUfO2PyJFCA3hXk36jyUF
         C7dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534524; x=1798139324;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yud33LrrZ0YjKLysOZrR5VwisCpF6hFmxuoTfFJSMoY=;
        b=QN4dAI8evlmLSR+6zCfsGkcNR1jxAEdLvWR/a3u/ffc7/M49f1OlGvQ0Pa7jLvBneT
         wyZ67DbRR9NO3S1GSzQPmUjce/C2FwL5Ok/Kpgv/MKnLokn7UppRbVnh4mG0vFlG0sRP
         br14c8hPzBgCwTKuzLB35Rj07fQtl8617xCiMwmq4h6cp8c0lDNcam71wDZCHt9tLSUE
         kF2nJUb+Z064FFxnl/jSAlTAIyQAHn6gC2BEmnn4X/an0tZxvxSyGC7M22tgnSJ0u5Fd
         6pIWrntqKYapHkiK4xoZ2koshQHL+q33zPnmMXpDC5Fxah9cKzwMGwxAe4abskSjJqxK
         qz8Q==
X-Forwarded-Encrypted: i=1; AL+hErFhG7Q+XBZNxg/3YznXFBy7krDikMXRAnqxXmzwJwCbhqFrYdLzG37ywJcS6HgixF997lZBVYE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGr6oOSqez+2SP7XQDed3KAg5zOHkz5l93gqiTsfTJRTlbNvDll
	Q7TQvXg2sHiXAxzNzoA27kCaAFgeM0Xx+0nKoj1Pe90/vT97/F0HkFqN6LYKQ2k2JA==
X-Gm-Gg: AZFdTZftkguul6MBI30n+aWXi9Avzy8WXBc5MSYIcD2QddCnQbgeClTa5r0BdZgfRKP
	SNEMrWps9Pp6mwc5iOQIKQvAKKPK8FVdpwzFPdgkXd5oarAtMrawbcO59MSI/sZQui3uh7OyIev
	LHajRsGZfWcEKrvRJkhJHnEDiVW3JC5CcotjIBz7sNgGeKtbrYcaj6k/7QPKYjU9/g1JDgRlbIo
	JnTgLV+lPM6Xel3NgZTDKD1d3lbrk8sMf1lKFFgfmco9ECPayMQGPA0ne4OrN5wZ5ivi5sStafC
	uGnXiJnlTL3DkURA4a/NXDXkWia4X1DlVQ2zg08xcSn8ko7SCKbMs4+yxvocfeVIj38pqBkuxHa
	/p+sfOV7w17NT7fAEh5MpypwtdgCELyteasMp6z9P4QhGzpUMv3pqps7Dw4MqcAoIDY7M6lyKWX
	33PXCd65nBRLzgtUhRBWhOyWNF1thi61zyNGPFvdt7VtvMFyjvnlgtcaxzf4PBw3KhjSSd65ijM
	KXTrYYrEZkkGV6pakENo4CGx5Moon0ZwgxQQVj5iVbLzdVpBWywft0paH5gUnBtCxnykvx1/dKa
	G54FHIWUOmPxCb10IBsBKdV9eZ7IJ1qrDJQR9btJuxRKKCHRe5QfT0vV7XA70Vlpl0tSDPHZk2N
	BYwYk2GgMUaZ4SMqdfmRlCYyssbgYkYWvpU3Pq9/gXJ5ecqslz1KE3vH/04uPamaxcLAehVEYgM
	zFnEngtSxld2IX3AyyxUEyGYXXUa/xWCNolxoFo1ycSEVNog5YgTxDleCxEqUPmVQ5Io9EM+K9g
	ss6QfxoDFJSIMBJGDU=
X-Received: by 2002:a17:902:c40d:b0:2df:42af:2f9f with SMTP id d9443c01a7336-2f568b79342mr152385ad.1.1797534523653;
        Thu, 17 Dec 2026 11:08:43 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc6895sm80736215ad.64.2026.12.17.11.08.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:08:43 -0800 (PST)
Date: Thu, 17 Dec 2026 19:08:38 +0000
From: Carlos Llamas <cmllamas@google.com>
To: Shengqiang Zeng <poilandgginchi@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Arve =?iso-8859-1?B?SGr4bm5lduVn?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>, Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	Paul Moore <paul@paul-moore.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	Matt Gilbride <mattgilbride@google.com>,
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 2/4] rust_binder: return EINVAL for failed ioctl
 argument copies
Message-ID: <ayQzNqIVvTknqAmb@google.com>
References: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
 <20261217-binder-batch3-2-functional-v1-20261212-v2-2-3508f53cb975@gmail.com>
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
In-Reply-To: <20261217-binder-batch3-2-functional-v1-20261212-v2-2-3508f53cb975@gmail.com>

On Thu, Dec 17, 2026 at 10:20:14AM +0800, Shengqiang Zeng wrote:
> The C Binder ioctl handlers return EINVAL when the BINDER_VERSION copy
> to userspace fails, or when the BINDER_SET_MAX_THREADS and
> BINDER_SET_CONTEXT_MGR_EXT argument copies fail. Rust Binder propagates
> EFAULT from the user access helpers for these cases.

Really? Then it sounds like the C version was propagating the wrong
errno. Let's keep the correct EFAULT values here.

> 
> Map copy errors to EINVAL at those three call sites to preserve the
> existing ioctl behaviour. Errors from set_as_manager() continue to
> propagate directly. set_max_threads() only updates the thread limit and
> cannot fail.

Yeah, let's skip this patch please. We don't need strict parity with C
errnos, specially if they are wrong. NAK.

--
Carlos Llamas
