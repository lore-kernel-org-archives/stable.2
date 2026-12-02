Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796231106;
	b=WXqJZei4PUAztQM9I7XvYM+mwaLY1D4AYGiyH3r7DkqFaRwgm/YcajoXn+eo1MJjWni+
	 87BFI7d4WClatd/LJeVxCrF9Ia3FcpljS0pROAEqNczUVUjsT7I040AXJBNwaCpkMAEOq
	 YVjVWaH/yo/y0vjUG2oOlAQH7ZccDKNZ3XGCJd2spnS8+P/tr00y66/ltvjD7E521JpJb
	 2AgQShitWgJe4F/AaxTEnfbcHHCb5RhPGUdInN+DVyUTl7irp6zWA2uV0PwNZD7PyAeFm
	 CP+cXREbebOvLOqWAubktpqPpIEgkbzTHC0NdawpIA8Q3Zokb2Aw6TkMn1TIQd4CVhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=TcJwQnWk1SPvHfGiCGnzwJ4hT2z/69SHrd52SfYJb3I=;
	b=FUT4VOBcVNc72+EtOtTj/uoiiQ0YjPiF/wjVlSPNKz3sjva+IQ8nXK1xz7MUGiOdfwnY
	 o315C8PXa95dLysvbnWAY3vFT/fVgU5dICPJ6IHdP/+YTaa74rE6wiwQPYMdsDMj/V6Cl
	 AUnMtGRjSM8X9FLo5oNU0Y1r8euB+POb8bR8clps2j/QzYhA6BiM5uhAk4DOM03ilwxfy
	 pJj6gySQSfUh2KZa1la84K2YZmUIhSGr/UFjChL0zf+xhUtjbmW5C26cMB/+z3YQZqPQZ
	 UKvwGiByWYSAXHTuukW0w5hJtQL1d+9Tlym37A5hSQS+ERv74NNcT37twDXs+yeB+fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u8o83j2m;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE6B6606A329
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 17:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE6B6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u8o83j2m
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f048476ab9so92098775ad.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 09:05:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796231105; x=1796835905; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TcJwQnWk1SPvHfGiCGnzwJ4hT2z/69SHrd52SfYJb3I=;
        b=u8o83j2m6SHp3dfaF0ZI0UTSTS2Nshaa5pj9f9UTUUmly7QV/l4QPyulhyfqvCbrY/
         5msjz4YVdlHFUF0ITjldKes+OxRJGFGxnlToPk1G9JlLVYemmIpsCXq5wp4UEHhuj6HH
         MUd6s/yg+T1eczvunm4MjVuGhySGdRtFH06XudS3eN99KeEi0bp/DqB1kmrLOGhAPaE1
         E4JB1FeuxLIHfLgjsrQe7RRfWq/q/zwjfD2voG+Z3aOnyvM3dM6bKZRiPWBdqgBsn79p
         1JvjQQ8txMPIJLSsyjlIH66DYm/lcB1qKh6wihWyqa5jEpMZbgPjrwl4wQPsy67RXFbm
         6usg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796231105; x=1796835905;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TcJwQnWk1SPvHfGiCGnzwJ4hT2z/69SHrd52SfYJb3I=;
        b=Y55UJevKfmVYOAQlPF2a0PeT6Yl5gRvpzhifRyXPFxtptiFpcfo7R20pvUemjLI+dk
         wlIPty6po+UUJlMgEayOtkVt3/VJypH01L7ke9xgHq9qdb9gfwTlHxbiltPjtvgTjRlX
         MycKNf4ya2/f94pXDorLYNgJA72sMASiEFBNZ8+AqhVSBs81CDrIte1/dmcSJHTo9xN1
         C60c+4nOZS4NU/OTgWWJkKOFghqKJ1RNooKQdRiA4IOaGrkyyvWb5KOMC+9o8bYiMFD8
         hnCKKQ2pJl/jWSoQSCPeuG3gQIMSoEajuEGA048aFZvahIK1bixqAPTOUrCR/pwJro+1
         QuyQ==
X-Forwarded-Encrypted: i=1; AL+hErHjwr4RPTMVTISDzxht8+/vqEh2CXfaoamixVj1f3nGslD6XNOLpBdteurE2wEWdaQ4PDgj4bg=@vger.kernel.org
X-Gm-Message-State: APuU4Z90IZgCao0a9swTj2w+WtZbZRhxDggG4x+iqLKNKWF2z0ZVI3+K
	tMEeqb5Bz2b0qRyA8QPcVuUbRmuzY3phcFCYY2fn8oKSvYxRES9YyOBY
X-Gm-Gg: AZFdTZcRqpI72pNNdTmdUlns8UxHrenMXrneVm3JcfmiUBguhT9uIzXUstcnb7Yb8p9
	BVLEuGxObPy/IeQ2XSNy12hKK3n9sEePZBkfcu+OzhdnVC02id65ToV1xsQB6AYSPGXse1TmG1X
	Tt4Uc+TFEdA6kLm2v42XBYmrjojagoepsHSbNSFGt8IRzYH0VQ+raMbZ3A2J1iIh87pe9zE6B97
	QoU3IPTRtDIQxt4g19PHPFCoDGUbuJ85MHhylMKbW8hogt9oBFYm/1q0evmAM0WvmdweJNS4lEP
	cJHs1qu7jO16nofDAxVvNi1nnjxB8/5DDv7TfGyEzuuts7imCTRXz5Yi4WMvdafN+frsVywLgvz
	mnMCgx3ezYiRZrRHUveqN8JlfPzC3/ib2adfy5YKViWhkAFFTxvShTCtQOnac0YT8D+oeLtFWWb
	0cj+T7+XDELAgFFB1+NyOAtuxhL3tx9lp8nU/NbzIILU4CIJELEyCq3c63g5ygI537qw92k5Qbj
	h0xlNZsVJjQuNEoQrRaXxLPd/K3MgrlHaQ7sSssH7UwSoekg8vWnQgzQvWfLmnPVaopj1VErku8
	O3R4ay36kRWnF1HiXKIdbaaCdbPjLLAAr9z4wnBHCdyfTDw/Nt60poiS12StLqvroBiSzD5dCyX
	uOgrqak3MxfpT8g==
X-Received: by 2002:a17:90b:2651:b0:3b4:fa58:73d4 with SMTP id 98e67ed59e1d1-3b4fa5874e6mr18807675a91.50.1796231105133;
        Wed, 02 Dec 2026 09:05:05 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([124.197.199.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c78641bdsm37248a91.9.2026.12.02.09.05.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:05:03 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
Cc: Jacopo Mondi <jacopo.mondi+renesas@ideasonboard.com>,
	Jai Luthra <jai.luthra+renesas@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Daniel Scally <dan.scally@ideasonboard.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] media: rppx1: Validate and process a copy of the parameters buffer
Date: Thu,  3 Dec 2026 02:04:42 +0900
Message-Id: <20261202170442.755465-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202165731.GK3157946@ragnatech.se>
References: <20261202165731.GK3157946@ragnatech.se>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Niklas,

On 2026-12-02 17:57:31 +0100, Niklas Söderlund wrote:
> Can't you base your work on Dan's series and list it as a dependency?

Yes, I can do that. I will rework this as a series on top of Dan's
that moves the copy into the v4l2-isp helpers and converts the four
drivers, and drop this patch in favour of it.

I have exams for the next two weeks, so I can only start on it after
that. I can only compile test rkisp1, mali-c55 and c3-isp, so I will
ask for testing on those in the cover letter.

Thanks,
Hyeonjun
