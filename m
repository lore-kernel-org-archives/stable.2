Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347847;
	b=tmrW2A0qAubitPhtdHXFwtOqLMeCCp390/phLdo2VAslg2KSZGoDCTkh+kWYX1Yp4ziD
	 z30sIeCt2OCJshBiirzE2fsET5Aj05RGugGGDxdoNGLLf1el6MlRu185KDfu/Y2tZd+0V
	 bpzvyBQS/FjaiqEyBaPoRJCtweH67rq/gRDIrJ3B9IQqmZtzwbSpyBngfscSemGVixFiJ
	 eysUrzp772/QKj0AguTfxJ8t4pc0mQZficdpYX1Y1uXM+AFHv5V+s2ohbdtObi6WuYrHO
	 2QbEBY+abzpXCIZ+JR6X/hrMy8tOyxMWEgQxyfHOQJaa69YN/j08GkwXxv+bAps5fkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k4bn8yNMjhLt6mGRcTRFW3aG/EbExlgGo4C5Fvf2E+w=;
	b=R2XcVJ+pWDyKN/7KvYHrYgCZHOL6JZGuUBZGOaNUSNsGl5GFaBibuTNaQFlv9plz7kce
	 RQ+54lkJ/t95fmKGmNuHJo/zUGgydQXSdb2/hf2oUPpBpZijeTT+WHTI9kbCUxA2dhoDI
	 h/XM+Kku0Ee15f4as4DaaQsx3pAv+q4AeX4+c/NlLBzecVSAmXUoH62LIiIfzzZXw2Gya
	 EqeRPD9vEOKzpFhuQwH7L1ZqP2GwZak+/vC3SjjpDBfXzLJ9NCNaIubHe2G73v76eG6k5
	 ujE+xyPx1n+o33VzwxqngYJlACmyv9QcSgOS7UjM4tvyYuizZHENoZ4PV2ig1vLds5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tj3iKQz7;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96AE7606A322
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:17:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96AE7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tj3iKQz7
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso8286555e9.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 07:17:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797347846; x=1797952646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k4bn8yNMjhLt6mGRcTRFW3aG/EbExlgGo4C5Fvf2E+w=;
        b=tj3iKQz77Rjr/iGPtH72VAi3MaHciGLhlkhkvVgwBM3j/xky1ec48ta90cKE51v4pK
         citrynSQ3Gwjbiw6KTbSl90AQsHlL2BikRfVVnyF0roLkY2cSYihDQ6Czr2V9ZUIlAaq
         CUmlq/qFsrMH6U8+NpVpgkgbEFQxjpTQZo/tQhD+IMzxGm99sbrVqbhvHtHKhMkQ1Gbg
         ep5qks7ioAgCSON8uQp8Diu/vkuvtLAfzG5GDYf6a041YDK5OaJcQUVMr+c5K4ikhnFr
         kn4fw3duvLq0yD75m9z2rFApDZHmhScFWMBF8obiXhCnM5nAMVBXrAEsebcQJ7bUcuI8
         Ci9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347846; x=1797952646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k4bn8yNMjhLt6mGRcTRFW3aG/EbExlgGo4C5Fvf2E+w=;
        b=Vm5kgO3QKZ7MADx+3QLJoEAvNnBCoNxmZCeIHaE8Rvf6a1hjPlPSmlS7zc7pE1A5P6
         iuqmov4pjimfjHhbDk44C4tOhQH/Bxn807uiQZMs3cO+Ufqkh5+fPn+noIkNNbmb6D5/
         Priz0z2axNPkbHQke5vC8MCjBtBqc5lRUItHbGNnCl176ZLwzb34BAQqAwARnumvMHA4
         ZSq28tDnZfFSkClJQ+q/zEOUzCOBKBK1psN0iRc4SSOtv77ZmLtlpmZgJ1ZGKigIVtS4
         M4qj7lJwQRgt4V9ladvd4jP2d7gRiJl6jZE8jsgxq0JOCGr2dkvjU/8IvYdBDSbznwlI
         W51A==
X-Forwarded-Encrypted: i=1; AL+hErGOxnofIVHdH+UYtPrAhh5BUh5Bht07apyGa0SCKxbeu4H7u7bXHgWjhFn7J0UtCg1QvPAjnu0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgFoe1Fwd2A5fajANrgTqeb/T/BpdL1AGGY0d3kcPBl+dqe5f+
	yWXUYu853eT/1XDaEuUf/woI7yadjabTavqQO3em5JIkWe9YGGAJBA8+
X-Gm-Gg: AZFdTZfuTOH6Ns8Fy5g+yU2Q9sHzkS3DgCA8KTff+hSfVFaRbe7QiGhm55nzD8/EtW1
	HERKDiX2iSbWkpCVAORQxb1bF3JPDlmsYI6uThYxh5pS3OIBVN45gblR2CP0jOBLyI4CjrBdUvR
	+mbvlWFiIv6kPYLqr9FHkVel8KMbaMc6Ezt8sJMgSm6DxgR8DmKZ6pWol3cL3hjU21s7wwTQyy3
	Y+h9KlJIcFU3ouE9/p/r4gunJUBxxb6s4l0mplwL1/rAeN8WQLAO8IJY5IbK/Ss9kAiOzC8PbGE
	Ukmylngcxc3rCi+Xj03ZCmHLd259tbhWZS6BJ624Yfq29lj+kLyc7oLfF+DIia/SPGXewDDNry/
	CAIh9vkAjz7gHgs6x0ib5nD7z6Ar1pD2U01Dj9SIjNH9RLYriNuobcD7SG9Hl+wQ1+kwKfFP7o8
	RS62U8Ls8ptKKwNZwHWSLXCgTjNyKOYKOBdUW2OwzvsM76xtVFrnkjuctL7AQ4+2n7lmvFFUhNU
	lPjFod7Lp7BgCudkVXjPiz0K/YXBoFMfkBLDm8GkNY8Sc3Iumr8m/OJTeYdaOesimIAnm7UbD5x
	XuM5w8uDj2yeM5jUUIdYCMr9N99f4VRJcZyT+eWpcVlVmjSP2UTHweuy
X-Received: by 2002:a05:600c:3e17:b0:4bc:316f:8cb4 with SMTP id 5b1f17b1804b1-4bd8c4fbc79mr44673645e9.30.1797347845637;
        Tue, 15 Dec 2026 07:17:25 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b17sm4624770f8f.10.2026.12.15.07.17.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:17:25 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v4 0/4] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Tue, 15 Dec 2026 16:17:23 +0100
Message-ID: <20261215151724.2641702-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <ayCKnCdU0C2ftGDB@zenone.zhora.eu>
References: <20261208181036.1795541-1-mehmet.fide@gmail.com> <ayCKnCdU0C2ftGDB@zenone.zhora.eu>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Andi,

> Sashiko's review here looks legit. Can you please check it?

Yes, it is. v5 of this patch will make i2c_imx_stop() wait for a
pending interrupt with synchronize_irq().

Mehmet
