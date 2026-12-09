Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786532;
	b=U+YdqVZQAiVrSqbFnpQm+1Gi1y/tIqiXYPWYFt6BR3Ws1DXjn2xSEL8LicNyFyO3MCrI
	 /igSVQh04/UXY3FLCZ76wO1eL+FAn2H3RRrVar1/Xk02KtQ1IDjlIF57bAxweIpT5Dqfr
	 Fewvy1pQYqp8W0CLRzsMaVgvnQQXEDT6kt8wgdRV8VwozOqW5mcGuzP6PPUUQ/o3pQrfV
	 FXmVQincpZOHFxdAJ0TLzwoVOt1RB9R88PzQq9n4BGyD44rI5gw8ZT9gG5vneBMT9OJbv
	 hSStD1vA1A1bge6b/Bn5sbXkK49BMl4hND07faPYZqmXc3G2I8jrszOxWzhXXsXnNGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=tTaM4tNYp/DVUAbwYD9UNcpOI5fUz7I92z8kEHTupls=;
	b=AtoETuBliSajipdZr+QtVuOXuLHfW2PIRaztD75cQFUs3cniW4Zdmbux3Shki2YbKA7A
	 agVeXfbC/dGmTTYvYEMCyoMXjHVdp1bk9bziwDGNlvJL1w3Br7hR9XM+FaSayhbvywi4n
	 0p/Oii7fYO7drAA4iHZM2cy9UWGkZpOJpX4XV93kuEFXf18g0PhcAhp1ot41OSX1CmzKQ
	 GCho9hntAX6CzSv8LMtxDtOkb95wBDxfnLUZdtNqqwSJIEN8bCMZ19VlbogF4wrctoBId
	 6XNH7ckCHF5M6xJvC4rWnsdf6QYrXuF34wdG08zqIettB+UkZdc1Fc6/OMsn+BlAzdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=wcQlvuuI;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A12606A6A1
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 03:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56A12606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=wcQlvuuI
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38692f62b22so976035eec.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 19:22:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796786531; x=1797391331; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tTaM4tNYp/DVUAbwYD9UNcpOI5fUz7I92z8kEHTupls=;
        b=wcQlvuuIhLFeYh/BVCzFF54fL2XkEomWeTYoaiqPY3IK/78c1zhgtxVPAeExZi+++X
         WjrO+WfBcqJ2bPqpsTOFwqW1P+7szxnlEIEU2GIQUMOFdvE2/QcnHWLvguoixupKFaVm
         oxyl/U//rL2nyFzSRsLDaNwJ+0zNRJzPYv6Ln0GmpSQnzr+HrnuHqbQfhdgVyT05Jpxp
         Xvedr4RU7PYiIdDePBOtR2gR6pGuJ+npVJLbMul5Zb91PhBJcEzPMRBGV5e5ExtKrDlV
         qUmLof4tok3KBOYWTffRDdM4Y8sSbUhNb28kBgz0/IPWfEzwKHOI5e2aFwxGLwwyjiTY
         /Zmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796786531; x=1797391331;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tTaM4tNYp/DVUAbwYD9UNcpOI5fUz7I92z8kEHTupls=;
        b=0gYo8lyFYAMMthqLJiMhkNp+EVhXW09fuA2dxv6M+Au4rjmecT+G7a5iC/WBdH1Sz7
         AQWFH0EMOWJZ+Twiqsek4r5UsxEoBua8FtD3doivDEmQ6PfEktW7xMhc15nNIWNxDDTl
         bx4TwyIKm36X0az4tFCwotA97Bl/vP9zMxnC5607UWQSYLzOKAXlYZjlarwB8y+vMZ/6
         CK6mevh0LrvJ0CRdx7fiHUx6kw+aZhauWuJrzw6oJv8mOKSYM0+Zo7qo883TLqa9te+d
         j+kvTArY64C2Js5EyFRq/XcLQr0zsBd82iEyY0XqFjjSlen+Pm+YvOfCYNHJWqpeCB2A
         5fRA==
X-Forwarded-Encrypted: i=1; AL+hErGzAd72cjqm36iK8zYcDq73ua4ji7RaVHkkyIRu8Kpu5oHOM2GBiEh+6lV8parmdm9qH5IoiIg=@vger.kernel.org
X-Gm-Message-State: AB4q+uElZjn1ADzRTQ2tmkBjgFl2DY+1PseeXHPMKJLuX0oLENyGEEDd
	Bb+l6NrnkTVeaMrIuxAiAJxu7LYtKjXRrg/pSzX4IGpQEkTLRpS2xXEwd6IXJgoWNcioA4kInRN
	+4dU4KSk=
X-Gm-Gg: AZFdTZc16Wxfmal78ocgKl9m/tXllEHloiRPvU/KazfeqlmaBa2JN2WuYLiRBh35NDE
	Wrbet0i2h0PiK2usKALEWBMFbBUUG14c9HMl0VyZwRAXb8vNzPdcDk4803vz+sppjfIl7Tp9qIX
	U+PHDjDkDNHCSFFvigJ1NKYXsiJMIEgVkE69SrwKaPhmJLLP/k7bXOAzOeY9WsuTaowOZAR8ngt
	p9k6M4A+wqSoxy5DBeVw5Yy7WcsPI1kppK60M/PGitaF/G4GeX3cfWzhe5ePdXCSMpRF9bwj1Al
	2RCF5MLZtDQHAVKky8qsz2bixNHRyeZEjJx+sNg4dfhlE3HN3gvkXj66Jf4uJcnTV/hYi26hMMf
	nJbwdScjgxftO3zsGeZJhgLyYPFFyBc8CCNHPp/vixKBDbVgRc0yl5ZNv3w2M/9FL4v2q8G7iua
	xdbSo23MMwXm7pztMWXGYy4/pIZ7Pz4KFd7cU1WGgWRMc/zPxD+Y7QHdZNorQATTTa5gVpNZrf/
	BxZM/G0KFD3SVMsrnfUpUBiyDbDs/3PwI/y463qMki6dJUJUGgBKApGE/LFfk3YqZR6Jws3f7uU
	Af4g+9TXFdYd1QW/b1jxeGja8BaN8R/37OfSalNe0RlEg/QThZJ2/Iy5MyHc7lTCJGkGqo0urTW
	KR+z5K1Sx0h8LgOJrsvBTBJNJ9gMSZuDE3hpsZSPuT9LpVTPw
X-Received: by 2002:a05:693c:4144:20b0:386:8d2:929b with SMTP id 5a478bee46e88-389bc541640mr1487444eec.23.1796786531446;
        Tue, 08 Dec 2026 19:22:11 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm6626247eec.3.2026.12.08.19.22.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:22:10 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: =?utf-8?q?J=C3=A1nos_Szathm=C3=A1ry?= <szathmary.janos89@gmail.com>
Cc: linux-block@vger.kernel.org, Ming Lei <ming.lei@redhat.com>, 
 Christoph Hellwig <hch@lst.de>, stable@vger.kernel.org
In-Reply-To: <20261126233710.42048-1-szathmary.janos89@gmail.com>
References: <20261126233710.42048-1-szathmary.janos89@gmail.com>
Subject: Re: [PATCH] loop: only write back the backing file when direct I/O
 is used
Message-Id: <179678653066.15559.4761012253743836383.b4-ty@b4>
Date: Tue, 08 Dec 2026 20:22:10 -0700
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


On Fri, 27 Nov 2026 00:37:10 +0100, János Szathmáry wrote:
> Commit 86947bdc2889 ("loop: move vfs_fsync() out of loop_update_dio()")
> moved the vfs_fsync() of the backing file out of loop_update_dio(), so
> that it no longer runs with the queue frozen.  In loop_configure() the
> call became unconditional: every loop device setup now writes back all
> dirty data of the backing file, also for a device that uses buffered
> I/O.
> 
> [...]

Applied, thanks!

[1/1] loop: only write back the backing file when direct I/O is used
      commit: 913543fd34d540e42c5c810fcbe1b4a5ec5af125

Best regards,
-- 
Jens Axboe



