Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797653047;
	b=vBSGq8QOwjTKaEN6zLQi7AcFSH7MjhHKvDZ3MYLjBWdJOxgdA2ARsCw9nRJyoO53mYUq
	 9PAZtTm9m1SHERmtgG/DKwIzchaw5CHmaR3ukq0BJPfelrGdfa/nPid75bMI1jGwrgJ3Y
	 dT1svwgeBRlRYnTOZKEI/JTwGPnxx2jLtahKLp/ywXFrnu8jyl48U+RxV1BJyy8lDijl3
	 GE3Q+kCpymzqaNq2h/FqhgZMWwcG86v8Rmu763X5hrgvxxy23gvqfvTZffZ9pvGoQaAsw
	 bdZOJtRKrL7n+ASyR7UaXUobMOIaaDiBRH8f7MoqiO2w/tY6IxeilDxdabTKz6wDuwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797653047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=WwWvcMqTfH+cTbme8HohHqhGNkXOkFxSrKpw3YyrmEA=;
	b=WYAyVGWGDOubQ7WLulFq61699rIV8PArPBtNJCfQ6wRGc5jg8j80OkpmtIna+YcLsKyv
	 s5DJK118UiKcfLLCGXv5kyL6LrU/ixUNiVcNCITJUel2RmUCVbb50QdnTJzkvJle1VESw
	 I/jioDzJbwrFzd9wEyE8j7kk6D8co2f5xArdjhOdlLP5yVOWd2NygbYnFk/wQnEST0qsk
	 TCQG5ZzxmR9cOWHNOjIonN9oQ52I208Ge6+nkipEnxumCTqgwjC1QxskI8w5NoyH7xkPW
	 dKiKi59XRfOHhCLRG0qKP3Pt+LsjaotIXItmD4lFdfZaOg/ih94teifwRJwUDnkUBdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q9zH9CsS;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93B95606A68A
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 04:04:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93B95606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q9zH9CsS
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4eeb3dfef6fso151234f8f.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 20:04:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797653046; x=1798257846; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WwWvcMqTfH+cTbme8HohHqhGNkXOkFxSrKpw3YyrmEA=;
        b=q9zH9CsS5nzkCOamTln/6eeSH0YN5MnFTsGKkSRWF42ebvh2QVnM6XqM42ADfKcqtX
         RDeVglROF8lD2+DGEvOWYyDT6dNjKO0cPTkYx7q4Hfipj/G3a4bTOtFCdZfD1ZA6ipPK
         w8M5cj4xD/ZAIdxikkfimyPzqieSliBK0nbXiIjy1BPZ0CeXYKqBa9Plm8/825nCwyd1
         bG5h7xpDghCsZQZ5FDLAgkqMpd7AfkKjEIl2DpDKpuKo5zbd+vIl119w06io8wO2IWse
         YxJ680aAwCucj+0sGhTWbjZtfI7X43u6vBjK4UCMQ+prenKICDUoG0VcecrxM9fCWLjr
         a4OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797653046; x=1798257846;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WwWvcMqTfH+cTbme8HohHqhGNkXOkFxSrKpw3YyrmEA=;
        b=l4NcKM43QMKlaXhGXd18lrMMs4vAtw27UElSfKavCQAEuNXop6c6vZGyfPojT+Ylhh
         bOhDTnYRQ3VYH+uopw9ELWOz4wiNm/y3I+3yFcGiiU6iw21nOLfVxzZsY1qCcFYWBewY
         MJF+3Jv8drpWtIMxxLOx55t1zHHubem26dP1zfyvEiT6Jeulzglbhx11BVdu4gQpNZWw
         9T3CzO+INS+TjzlPWxxsgGaQlyBjqmLoqQ1RaaOPiNtYn3pwkftl2ZrJojwgz0yILiAW
         qd7eEr0rpAE3qROi8rJIO2Q1ouZA1E2azlXBAINCQTH9s8GckCyYLYxlO/CbHnGs7gNw
         f1SQ==
X-Forwarded-Encrypted: i=1; AL+hErEy1CdDLtxWbc2Ur5RwJp+B3k1EotwzXXhVzi6AJqBZQNsIL1MRPc+Ybf6o749bJIPh+vaO0XU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJT1X6IAkBstdy1Wkx6+gX0EgmaXGZqOW4D2kSRfXjutcW1qVv
	E/74BBP7RucFXo2NOyEfnLlVd2dRMIzeUfnZcTYP9LPVnSr0cx3D7ZW1
X-Gm-Gg: AZFdTZfr16ZmYRp4/0pCmrcQb/uEUGrfyhEv5nQw/ovdhLzWhHW7lR2H7AeIdfu2oDL
	PrWdMXWl5LlJFo5LSjhc9Y3qJhoHdfotii5dH0dOxu7IF8DXjUiMOLDGzXWxbA578/LRFZ5DHVv
	rTIpN7e3o6uzNu7WQhLbhbfIStlXJH5YJ7IemEnYWNj9QOwEMykoFTSlFq0YPRK8tv3p4gsWOM+
	IqcGr1ueae+4VO+iAe2k6tE0EPKvpASOa3gSg9+RlSMotS7vGzI2KQ59/xEQ/mkujxTOurBg32F
	Fy1V0lVSkSK4BKLRtfHAS/mDnyeoQx0ib5LauMlf8d7eGkc8RjAogMf0Q7oAk125SjMK+V5/Kdf
	ZCf7ZJ8BvV+oWvEpF9tAD7V59LoLACcLr3nRFa2Spm1c4h6ZDJ70WpWh7owoxHJxfKy/auEdRGG
	DdtRGt7OWuIevQTzSQqy60/peSISEOkiYZi2+hkJqYV3E629/ys2S4njCG42FBBi0ljL9GsCwfS
	oQOcgcXps6to7rS7vFqrMoHY1QZxyj0+C3F9aE5n9y94mqxy4TYYYXvtYcZD3Wx7vF4B2Hale4p
	4EDzYwb5nkyLkZr4BfsK6rW+91gQ02Kmt/u2Xuu828y8iLqXrQoz6h2Vd38CQpP0kQwZGI3Ud3u
	F/Zi1
X-Received: by 2002:a05:600c:620a:b0:4bb:5f95:c014 with SMTP id 5b1f17b1804b1-4bdb257f83emr4651155e9.19.1797653045679;
        Fri, 18 Dec 2026 20:04:05 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eedde09e31sm1309351f8f.1.2026.12.18.20.04.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:04:05 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 =?utf-8?q?Jos=C3=A9_Exp=C3=B3sito?= <jose.exposito89@gmail.com>, 
 Harry Wentland <harry.wentland@amd.com>, 
 Oarora Etimis <oaroraetimis@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Joel Winarske <joel.winarske@gmail.com>
In-Reply-To: <20261218-vkms-lock-scope-v2-1-3b7cfe30f337@gmail.com>
References: <20261218-vkms-lock-scope-v2-1-3b7cfe30f337@gmail.com>
Subject: Re: [PATCH v2] drm/vkms: fix CPU lockup when a commit spans two
 CRTCs
Message-Id: <179765304166.22342.198252049800504252.b4-ty@b4>
Date: Sat, 19 Dec 2026 05:04:01 +0100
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


On Fri, 18 Dec 2026 14:26:06 +0100, Oarora Etimis wrote:
> Hold vkms_output->lock across event handling and the composer_state
> update in vkms_crtc_atomic_flush(), drop the now empty
> vkms_crtc_atomic_begin() hook, and keep event_lock under the output
> lock.  With two CRTCs in one commit this avoids the old begin/flush
> split re-enabling interrupts while the second output lock was held and
> deadlocking the vblank hrtimer.
> 
> [...]

Applied, thanks!

[1/1] drm/vkms: fix CPU lockup when a commit spans two CRTCs
      commit: 5fe591913550e288e3f19ef56d22f50481b397e8

Best regards,
-- 
Oarora Etimis <oaroraetimis@gmail.com>

