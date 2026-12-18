Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608566;
	b=G8PBwsAwQwwR03T5evjYWdAQeB+Haul9NkKmpSW+xXs2nVl/sQEgeoksv9RBP9mmJYmg
	 PJ7g7mxCDoB1mAmwox5O0guBRZ0c+L5hzcDyu7FIggtxRMoY6XsUWDjvt7EL4sKMbcvcg
	 X3H45SZdrAqLC6mPxqX3WU51ifROfp/9hqndqmnzsp+7V5ZSfghVzwgX1jpZqvJxhIyQL
	 hQM3F9R+9RLG9H4KkYkbxNeXjg4mktOW0EF6fUWb5fKRZud1vPQrnboqIIf1fyEKOhoAa
	 2/A2GzTcSCpZeYFVrfcWHbc/VjcKpnQcY5OIanXotduBKUUK03O7tRyzG90vdYOwbJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=Cqm6n3i/17C7ogbSf4SpVaj3atXRd2lSuR4sptuJfxk=;
	b=DWyKq00A8kLWbzckouy7eRfJt1NfjwJXGpd14C+d+5HKgwaQccu/Dswu5y4O3veqeYqj
	 BGSnG0Drfdt773RK4YNBUPqKQsnMnQxNCj2B72EysAk2D3imn8Zv82aid+gurotfzE5pd
	 lBK/46o+3epeUKDVXngqoIF6JqWvupmb3zTjrTwYogAqxStQYgM9t/2dIN1LNiLId52Xl
	 Yd2anJHalRyBO2II9RYVgXpLUCgcRO65dXoaJHknK7M30ANJ8lym2Oh63Bp31SoMvgwbb
	 ryXE02QSXfEkNcOKGpHQKvCckS8OTJJb+PNz1TEf6o2p+fgtHJFg3DDp1OxvbUPH2rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yWaCmwnZ;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF85D606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 15:42:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF85D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yWaCmwnZ
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-4d113bb814eso679997fac.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 07:42:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797608565; x=1798213365; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cqm6n3i/17C7ogbSf4SpVaj3atXRd2lSuR4sptuJfxk=;
        b=yWaCmwnZ9uSDrgaUPP1WFHArK2brXCOWzb/DxNnB6EbAkTORpbikq3wP5kb4dcEe5i
         syCE+MoRcZk6H6czxraSHKw8ydqUyQY4Y7dr209IsyUcOWNaL5sOwYc9MRMEqBQdUZOS
         OYgovLUU7x9FSWNVDzA72uqrKpyMvku9icBMV0LrUgrwPpC0cVtvfRm36P8/vuGg/ebY
         b5TkFVDcBcw+TY37Xirr/y8aPYjrEVoV7Eoc8yd/pT1zjTJ7eUfE1SBh9bc/JLF9kcB9
         3Rk6S68YmqeYaQ/xyxLzQVnTjMMXQtgs92jEzWldq3qWpol8n/dWilUuYFFaZHzZsL0P
         oT4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608565; x=1798213365;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cqm6n3i/17C7ogbSf4SpVaj3atXRd2lSuR4sptuJfxk=;
        b=gZDz1JuhCZDbIFMFrskvZ91npRvMUO6J2qnVnRSpYGIRR/WjF7ysRkQyNpp/E+mNeb
         ZOQ+lLODTi8YpcmDgWylhs0npUJoE0HFX/xc6lgzcrSw0vr3cLZp6bFusp2MlTbjwlgY
         2atEkwRuSZ1dQ27+LZ5M09G0MYsj1l29pIULmTL9Ddaa4Eqjh7TAM1Iql8/lXO2vETOg
         rtuE9ibiGWWu8SDGtHw3Rj5JHUPVAXx6ekivI/0cjehdDJ1oWyQ19rBuynq5IBbJAaLu
         3p3sM8EXdR9M+7/sAquYghmESDY8tW5AORNIYmCQNthbXezEX55I/VCRVIbgMeDMTlbd
         lBrA==
X-Forwarded-Encrypted: i=1; AL+hErEYrjfxbkQvJ7yY4d94IJ/JH3t4pklRESlO4c7TamCSRemVPCwnM0RlxPLghMso4XlH2/MWcaY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+d6hHC0Yd+2zz0pOo65hcW6WGKKaDehMVaPnIjADqeB7B0GGM
	sYIWX55177PCisgJZlKYjgRY/gNAFHSqO4Lde6y/87Z4nvYsDS/6PEk+jj0e6J16Fuk=
X-Gm-Gg: AZFdTZeX8rHGpQyseiyB0PXYVmc1j7pD4L0ZOx9SFRl3+sfwB5icdZ6ChcLs8Su8ADf
	USJ8LvyizOn+wMZRTchN31z1CsXFspiysFfQ7hDjHTUNDzuUMDwayl6g4IPK9VNSv8tSbm/y+zy
	iPazEXrLLeM6dyEqsdmrmZ+AJka4Vl5mzRZ19tCB5iEcpPEFagTxTADeWG5nvjHKuxSjQMyw5VH
	3W9osNlHmikZfd5wNUwHYwPAtLEDNnK6TD7R+JWayZA8GT2JwzAoGI2egQip9/7wIdC3W98hVq+
	PUpbWAOssY/X2uKKo/2Yh9LmaDYMBB/P4dh2XFm2mGfTkcw+GAUog40ue3HvADdqPnb2MVw2zj+
	+RMJBaBJHYZ7TP8/RdajxjxEtDmA/izjDW5WP9e89IbLuhgTBgxwbbDuJBjkAj17Z/4aCnTo8T4
	RS4SHNnMXG4KiMqoUD1v/MXzzdwJ0WKFB7OkX4ErW30y+X86Ilk9xmm7w+9387XwyQM187BzWkk
	M0QAsSJinHnljDlpRXqzxzXjkAUlwJ4rhE4WGxfc8RRK3FYQ6xCc9VPpUXAwFXEyGfd/9g+PeyE
	KUB2VRURmeY9TRn+5qrG+y6uPsjd1dFSDUL9i0vt0Oymoq0LtyXT5pMxD6lSYtLOcWsYs6zyZdc
	7hFzHnnTophCIv8udx0RWoCnKScqm1bcgR3Vxx4444yZu27rPyKdqVY5BwRqIZLj74rK5
X-Received: by 2002:a05:6871:7516:b0:4a8:15a:b062 with SMTP id 586e51a60fabf-51112181cd9mr177787fac.25.1797608564708;
        Fri, 18 Dec 2026 07:42:44 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-50caec809cfsm4572035fac.2.2026.12.18.07.42.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:42:44 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: =?utf-8?q?Fr=C3=A9d=C3=A9ric_Nass?= <frederic.nass@clyso.com>
Cc: linux-block@vger.kernel.org, Ming Lei <tom.leiming@gmail.com>, 
 "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 Luis Chamberlain <mcgrof@kernel.org>, Tal Zussman <tz2294@columbia.edu>, 
 Ng Tian Xun <luckilystar08@gmail.com>, 
 =?utf-8?q?Th=C3=A9ophile_Bastian?= <contact@tobast.fr>, 
 Ilya Dryomov <idryomov@gmail.com>, ceph-devel@vger.kernel.org, 
 regressions@lists.linux.dev, stable@vger.kernel.org
In-Reply-To: <20261218150519.74965-1-frederic.nass@clyso.com>
References: <20261218150519.74965-1-frederic.nass@clyso.com>
Subject: Re: [PATCH v2] block: don't take i_rwsem in blkdev_llseek()
Message-Id: <179760856315.23777.7479217075289481430.b4-ty@b4>
Date: Fri, 18 Dec 2026 08:42:43 -0700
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.15.2


On Fri, 18 Dec 2026 16:05:19 +0100, Frédéric Nass wrote:
> Since commit c0e473a0d226 ("block: fix race between set_blocksize and
> read paths"), buffered reads and writes on a block device hold the bdev
> inode's i_rwsem in shared mode across the whole I/O, while
> blkdev_llseek() takes it in exclusive mode.  lseek() on a block device
> therefore has to wait for the buffered reads in flight on that device
> to complete, and readers arriving behind a waiting lseek() have to wait
> in turn.  Processes doing lseek() + read() on the same block device end
> up running one at a time.
> 
> [...]

Applied, thanks!

[1/1] block: don't take i_rwsem in blkdev_llseek()
      commit: 755f95521055dd79e3092b5c72ca5729d99ea791

Best regards,
-- 
Jens Axboe



