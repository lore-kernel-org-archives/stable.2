Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798582382;
	b=Boq2qxkayLbO2a7bMbu2CLj+ddrj0kEYs4/XUt1QXad19CJ8yA2nf91Plf3UdQerpsyT
	 rcugl+YoiEY7fc24rSlGctFu/LAp2aOiPBubtfAhk+KunBSWGJMbM7P0c5thOg0HkGWt7
	 1C0NPaz/gFnoLd7qwkI3a4aBZxVmjlKp0LfVK0Re3RdxoUz8d/sp9BXpLd7Y4/CDHO/zw
	 MiKkl7tQDHt/FMfxWu/KsmN9vi5+/xPcVLTF6pt2CdlxB9S3acvwqhX2AH58B/a74ZAi0
	 ui03kBI1tnxmTgF4TS2dJoV0hDneZpgAZKpkya1808DuuhFlTf+DT3d8C35mEPvVkjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798582382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=/eK5HblD1qvseLxPiyzF68ynhYVhQ2moffeQ3YMwQJY=;
	b=rDbP38f3LFaUq2MgHn0dDcV9d5M3MKFb4gWZ5y9kz6cIIaEG2wnleJ3rW1+zpEAPEeGq
	 UOegZNDn5+ibckDsP7bhN6UWll9SgxcPS8kfp8OcHsmv/KIWswg4tnt0fWWp5PjxkXG0+
	 Y8YSDX53fAx9bv+am6U1QnDqlTmb90KvldGKtm4NBucivDEbHOJ3SLipGScnux4BENJG3
	 uzNc9cNFQ0PfdZIg7YWqRoyCEc4zvAY+O68McGn7FPqch7tvqheueYU/FDawo6JVcxhdl
	 JjZyaxB4rMyI1prCFW7vGQqJYUozDNdOVDY0LIVokvtyW0h2tdaA6L2w4e7/CHbTWOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=RT8lT5iL;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ECFD606A68F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 22:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ECFD606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=RT8lT5iL
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38aa42d64daso11158872eec.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 14:13:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798582381; x=1799187181; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/eK5HblD1qvseLxPiyzF68ynhYVhQ2moffeQ3YMwQJY=;
        b=RT8lT5iLDegj0rHffv6gJwtymnEz1MFBPqjkA+ym673/Ymxs1gIZ9NZlQmo/8TL3FL
         thX6VPKAIExv+OS4qrrd2dX2Z2c2LlwI/qo6ZseSA5ggcGr28JR/tKa5L6TNQYMDudp8
         hNL3a03pvatfwzNWRnkfX0AnT9SPsVguQ6bmhVei5rJnvQi6QS3dZ2DD/1LOsgotrsxZ
         ZIWrQuN2WmhpAI8Ygkw3In5bDNrkdP7yhwxHnGjFFR3v3028Ciwm48qdHIH01v0Der1F
         PyiRMFKYesWwvED+DhHQTcOp/j/+cJElIN+lOmuRTkS0PRyocPEi2BRosRcLpkL90qBx
         DvBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798582381; x=1799187181;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/eK5HblD1qvseLxPiyzF68ynhYVhQ2moffeQ3YMwQJY=;
        b=tjeclB0Lz/+nK/6UVoz4UeRuh1Pk1DoR/3iRc00IBp9ygCXMB97RQeNS5n6NscOzCD
         G27iaY+8O/84SNUodvOx2ahW7jVLMKbfged7yzmzaUZ+FgZmoNwCyQPiCC+887HvoTnn
         iwQawmQAiBF3jy5gOzD107KGmTbWIUH9O62iiCk3/xAAbZnOb/M+uDFBlYROaHn9xUmB
         dMcfeUGu7HBvW0Zx2SqPfn0GUmxuk2BTsZc/1hOX1irkXal44oyN4cDWoFETrO7hLILz
         0Kowm6O7VTF60aGyxbQvzLLqZ3CJ/I2ibxyuEzCunDJ3ECYNh9ZmxgePphFwGZ9Znam8
         hFNg==
X-Forwarded-Encrypted: i=1; AL+hErEeZm38YihvwDSJGrywKlZcCyMgf4oPKbBzjY+rpCVbFksd0OMx4JbJOcgSz8l0cYNs7chCstk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG13peLdKA+oQYd8e58tnseYV6H9VX7RjhLMY5qUMIZks/1tHun
	X+YtQTpqN5dRQt9GRj/HF7eb99ci7JjtX1JT5AvBwJaI2kpy0sDlpxIyH9XzkINQDkQ=
X-Gm-Gg: AZFdTZfq5yz9a6qKflsVBFfG/SQ/FapTcdBu3A2zjOuNjLftaenp0GTD00hf+iHKe65
	dgiNIeuFIThnDJgV0gI1UXWy1xXV8sAidW/C66HMXY0X+Smbx91KS6f0SzDVxKB+VFnPXTjpUkC
	mArUvEPKIbgdBJbadgIMX2rAyhTQDjo/9Aa8+FIgKZHTER7zP2z0u08o/ZXBzDDg5b7DycWS2fP
	m9fqJRmsaLWecMeAi3BeW+/JMcpxPrYblFcCO95SD1qc1BRvu9BHvVF0IwEb2Vw3iZa84XRgWOB
	QGZBnhOq217YMnPZ2Jh5PBEMUVhllCJ2mZQVYcx+o3Ip4GVFhfVTxcbe2TGNO9kfoFxoT0tWIVd
	mstMA8IskdM1kY6Id9ZgEJgow/IXW88nJskINyxubyqYArRQc1CJnQ9UzbbfHNrsE+yKZV4/rlr
	Jm8XWxgOoKI9sT5uSUibtrSwg/AXi/Xz7Q1ax3lVqJR0bzTlQTLsjdSFGeHat8UNyBYma6HJ8is
	tEnA0FNzEIfEAGbP26Eg6L9afli/2Hm9ZLfod5dDxKEd8Kzw40HOva0PWNK21Usdwx/FPWBgJt5
	l8u5s4dWy5MOpmi6kXj6mW9jZ3dZaYPW6PdHViqR830/B6sO1twB9aTTLGHr4ChIDFger+7SF2q
	qag45XkUoWajXmm9KAnlhNfO7mmx0r8IZ5AJADhGI/JgrZ1zwEJeRQT8ApF3WP4zsF2Imub+P
X-Received: by 2002:a05:7300:7486:b0:386:a8de:2bfc with SMTP id 5a478bee46e88-38b182d1fc9mr34512205eec.6.1798582381359;
        Tue, 29 Dec 2026 14:13:01 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d065532a6sm63048518eec.25.2026.12.29.14.13.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:13:00 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Ardit Dulemata <a.dulemata@endian.com>
Cc: Pavel Begunkov <asml.silence@gmail.com>, io-uring@vger.kernel.org, 
 regressions@lists.linux.dev, stable@vger.kernel.org
In-Reply-To: <20261229-sqpoll-32bit-spin-v2-1-23cecf4eb849@endian.com>
References: <20261229-sqpoll-32bit-spin-v2-1-23cecf4eb849@endian.com>
Subject: Re: [PATCH v2] io_uring/sqpoll: fix unused SQPOLL thread spinning
 on 32-bit
Message-Id: <179858238052.82088.15319003859215101111.b4-ty@b4>
Date: Tue, 29 Dec 2026 15:13:00 -0700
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

On Tue, 29 Dec 2026 16:57:42 +0100, Ardit Dulemata wrote:
> io_sq_thread() starts with timeout = 0 and only sleeps once jiffies is
> past it. On 32-bit, jiffies starts 300 seconds before it wraps to 0, so
> an unused SQPOLL thread spins until then. Start with jiffies - 1 instead.

Applied to io_uring-7.5, thanks!

[1/1] io_uring/sqpoll: fix unused SQPOLL thread spinning on 32-bit
      commit: 7608734c1361e30b96e21a0d55cb599f4c7abd6a

Best regards,
-- 
Jens Axboe



