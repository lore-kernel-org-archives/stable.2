Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526596;
	b=rZiOON6XuXgt5HfJ6SJWjoZ/fZRwXhm7YowN/S3zvGmMZ9Hqjvzz78uVjyOHa0iNFHHK
	 nS4sYWekH5+NlBeJE0wGl+sN49qt+eH8tBzmFkdMp5NEGytS/lYpMu34FxtgOwpCDjvcB
	 Tf3vvmsQhxRrnNHmKB6JzA0LyjjqpJgtsGXQxROzyo889gR5+33DnOtcYK+aHjDbLD9fa
	 cTpOKCyJaf2BO3EvRz02RbpxI5/LlukcD4axGvyQT2suCBDXV1fRMravNFibQ55+jJb4u
	 e4hWAvmxWSzBDm5L9fIwqGfLW80J1p9O6AyKk5VX3Rm3GFu0FF1HTj6tsMoZcXoLqsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QevYETZltSOZTjubG6e9LV/aXr0RQ+d1nQZD1YUSbEU=;
	b=wjWnyjJTs1cURTElXib5lSLIIcrOicLFW+1Iipjh9Tt0a9f0mVWpHvAhlWRq0LrH93AW
	 018RXwwCONT/Qy9aevfNC3giQsY2N/yTgU5X8j3YABakeNhgwltBLpt7vUtrWW8/WdQRb
	 Rb0rF9cqt4PDtCo6LGiJXEbzNdFKLvd9XaMCgiUTaJ7/+PqjXt6x4SMxzHQdfqmVdaJ6G
	 E67iBO49yLIm8ATWJuQy5I7dd2HUt969nfcorZP1nzihZRv2mloiYIeiaIINEe9HOcnFD
	 u4hHrqp2OnxM8SXqMwTqLtKU4ZzDfZHEgQdjur7j6nuaf/avWSsHIXqM8P3MgVvSsag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eu2XEuz5;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32A6D606A339
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 16:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32A6D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eu2XEuz5
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33fb4680717so23115eec.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 08:56:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797526595; x=1798131395; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QevYETZltSOZTjubG6e9LV/aXr0RQ+d1nQZD1YUSbEU=;
        b=eu2XEuz5E7YTA8sf5Tg3TZu6IlbebtScCqpY9FXLO45yVogwUTHYeAnbnF/HXasmo8
         O0/IJ7X1x1MlWwVHMVWvlPpwH5pEZFo4aUJU4jgqyu25jI+4gRkTsvD/PytLdye6Z9uX
         Wv/i30N5zXtoB4CuRaiW6jvx3I06k7yCOYLzXssFtT9upw/fZHiJLcJ3FAM9M0kqpDQQ
         lihRXu28L39hhuHrxGQcS4G3v1foxJqYzFwN3Nylmkb3hpOBIMVLNw1uSkgHIjIimL/f
         f3iY8YjSRsHBE8j655gWQAvr3AFuV6UJ4Jn80TIo5/3iByiYIRHtzG1K1+OWJGPfeob0
         pqVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526595; x=1798131395;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QevYETZltSOZTjubG6e9LV/aXr0RQ+d1nQZD1YUSbEU=;
        b=Z33cwBcCxepllcj6+hPDx4BaOfrs7JY6KddWPCh2L3nm1k9S9HWOSYvUqF3nlkyb0J
         q3buTwhJXEjwkRYrUx3dfS/JxtcQLgkIyd+ZnGD7aCe+1TNBzivBDgIDo3QKKabvN+am
         yu8kyVaS3kiMVkzQhnuYj+Bub7N6glho4St/l/jn7LlB5RYpPs6kETXRm3FVOGGOqHm9
         Djgisdi25d2vUB20knDazzvggVWxLoN8g4Y+sPhfCWEgKvxnvF+ucwdGpmc0+dqQIH1/
         mYpSO7iHnrGYJSeowgFfdMlghJwlqWvPP4JtW8jOIMASH3t5wA1fnGZgjfRIiEtkro6e
         jNSg==
X-Forwarded-Encrypted: i=1; AL+hErFCostaWUlDmT/H7vr//Qt6T3RRfT1otZaajCr4PleC5/TRrAUhzOP8AMaYnz+Kj9g0QDmk/Ic=@vger.kernel.org
X-Gm-Message-State: AB4q+uFr+BYCAm0rWLo+Z9um5w2uHKdK/pT8xKxEjmyZk/y5sKN+CLhR
	zEzlxWvAhJlJwDqZz2GqUb2XRZuQv4122pAaCmpIrjjvMWxid4u/5OIV
X-Gm-Gg: AZFdTZey0+wVwIGG3sIQS5yKqLCI57eZF410VJP/PAa8ePdmohxtd/c1vh7UUZaIaCo
	+Sz+Ag/TEWPcWP1iDg8jvQJ18dnFCPviXv0ChNfriGkReE2K3Mm3niqpYKAegR0cVuUC736YJOy
	xt2leibo5f444hHBBRo6diwMZSMUe1raZUW5/5DmnSC5R2Rn3nutj+h7kHZwnPPcAsxvmM9ZqSL
	XFakLUBbGFJcCC94R/KHzySJD/YoStOBcCvdq7GbnJFaCAD/tWGMqsMZ99kyO0e+zgaxIZZvIj2
	xyWrqBCI327eexf2EekAsGQjSEQ3nXmz23pY95CmLrqAcTq2bp/iA7v9KV+as7nY6byc/yyiWji
	Us/ekWYbtP76em0Kiqm7p3CcJt8J/SGzaAxccfoPns/INo46FuQRyW1H9AMTiHENn2c51aOW274
	q/MR5+NbZMpC0Y+w3/Gg2lg1NL5+gkb9Vs7lz5xoonWHiQ/nE5bBHChExGSdKOKUB3cLizhH0ra
	mXJeSY6OhhcYYIaUeDVjczKjfcTwAG6RcLe6sTQ0SoIzslGZNo2dTyB4UNMuFBa6M8ykITqXsj2
	V0z9pPiy1zrryc9x/RlCAZjVqSiDYdI8Ki9Advx+enmA4qZ88tU+3wmW9mY=
X-Received: by 2002:a05:7300:6d06:b0:38a:6aa7:1523 with SMTP id 5a478bee46e88-38a7259e581mr3535468eec.8.1797526594878;
        Thu, 17 Dec 2026 08:56:34 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm23551497eec.13.2026.12.17.08.56.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:56:34 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Ricardo Ribalda <ribalda@chromium.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: Re: [PATCH] media: uvcvideo: Fix lock order inversion in uvc_ctrl_add_event()
Date: Fri, 18 Dec 2026 00:56:27 +0800
Message-Id: <20261217165627.3974530-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217164831.GF3225@killaraus.ideasonboard.com>
References: <20261217153434.3949054-1-xyangxi5@gmail.com> <20261217162948.GD3225@killaraus.ideasonboard.com> <20261217163748.3968953-1-xyangxi5@gmail.com> <20261217164831.GF3225@killaraus.ideasonboard.com>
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

On Thu, Dec 17, 2026 at 06:48:31PM +0200, Laurent Pinchart wrote:
> I don't take LLM-generated patches that have been tested in QEMU only.
> If I decide that this problem needs fixing, I may submit a patch (that
> may or may not be similar or identical to yours) without crediting you.

Fair enough. For what it's worth, the bug was found by static lock-order
analysis, not an LLM, and I used QEMU only because I don't have a UVC
camera that generates async control status events.

Handle the fix however you prefer.

Yangxi

