Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515034;
	b=W/tMvbElp2HuVn4QSRr9h4DVOW3JgsuZofQ1zGRkXYGN34mRU9BuZTGbOquq1R0mk9/A
	 G//vc19vjgnpMLSRPpTJJ+Z7qDIgqGqvtP49J+bUVpe+eGs/USu9j59ZIX8hBWpMGttgh
	 QALvhefC+haqKIrWC83oJAWoSbGqcocn5Wdpk6tyY2Vt8rUgxK5QxR9/iCZ+1OaYMUxak
	 I6BmqZzTbOvb9jeXs4FZLlz6eVKQfisvAPYuSMY5yhxQQWUH6tURt8TV+Ds6+Fq1obfAR
	 Tk4s2wozGJUqLhqfU/OFvpjyFCQ9BVhStHXgC58Zwev4CRnpS+O9tKkde6xi8W5EmOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ikyzJL4g0Y9m3K4tzBnwYkS6J8g7r5Vi9eh8/3ShkDg=;
	b=FJK8/ZSz+f/TJNGhlC0J/BQy69R9WEIhjt3tdGPa9HvrMnG9h/1NWe8URAnsvs+oaOJq
	 /d2CzU5xaHLkczivv7ERrEc8Oq8WvKVPxTIqSGkt6vxtypEM+wl2hq6108jvaXdGqtiaw
	 hhmG6TVx5CjjW8btr2nOGDp0FZ5RNzfUPoqB5wKK1+aAILbova45vAAunFBuGny1Xpxes
	 7+64RECNXOAXINGHaBO3U9U5k0DXz07oWfKWew8SPNJzHxTD8/qU2zrFMOTPPQusTROIF
	 kM8fyWSGhTSSBPvfol5kh1Ad1/XA9A411hYVrEdjjyGfMBZ5THgZbhG2EURs+Mi8cZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xDzdx0xI;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A97D6606A332
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:43:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A97D6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xDzdx0xI
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e060f22dc2so368072b3a.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 05:43:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797515033; x=1798119833; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ikyzJL4g0Y9m3K4tzBnwYkS6J8g7r5Vi9eh8/3ShkDg=;
        b=xDzdx0xICeeVqlb7DkMr2qa9CVZsfD2jA8cia9v74B68wyMHPjWM1f1UFDseYns+u9
         8xeejoZS2qa5CErAtWcwPOAynOrQYpMhJmnWMkeM06QuAD4EeTHXpQzzRwc8xxooxzT/
         nq9A8TEzvaC8sive+XE3IEEbwVoeiZoMflOdP6T7Q9mNFPLiR3e5JBBpluJznlR5sUgc
         035LXIyk1MJWfDDIOkPlHOhCu47wB+vbhwk36HhbCt/z84SrRN/s4sXL9Kt2xkJJUf62
         FdovgPDIfWAF2RqEFgxPEFUvOR1McTBlammw9Xi2pQHcn5e8rKFa0W4YWV8L6jN8KAi2
         sIAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515033; x=1798119833;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ikyzJL4g0Y9m3K4tzBnwYkS6J8g7r5Vi9eh8/3ShkDg=;
        b=SXKPOc/8ygeWPVMO2M329IF8uDaJJ/bzMS7az7IfXlB1P9f4ecauLYk8zTqx+sLW0M
         t0bwU5lVoencz41uYGRKF0PoBbPvKcL8MiGN4VrIqvMz0bP6e+qv4qZbfWf2z/4FcZSo
         lgrhqx4qlzAiXG5XJvM4bmGaXexHCiXGiNXBlybI3vkqt9UrHi+yNT1W0InNeE8KBz5c
         ntlsz+tzxGarA5OQ9ZUqi8Zi9fn/jseMKX5Ul97owuqe+8yyamzOWarJ9h5S4J9bWh0O
         muU3KFeLqKaLxf9kTGRP8QCynzLq8S/h0uh59sQ+VWnbmOR91LQEawE/APH8vA8oBItE
         F7YQ==
X-Forwarded-Encrypted: i=1; AL+hErExTdv0+EimyAZvflYrgkTZfgJKSjZTLpDhIE8jdsfMUqm+sXxioVF3uB9rWcaLLNBYihh2xPE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWNlcZlEGnlvVaTORO+GZQ30h8Lg/5K8MgFxHmvIwvHTmvGB0S
	lrIhvH0wPWcxD77M7COkhMwE8olbImJbaF4EF/KQhqxJgxeXyYmD/YJY
X-Gm-Gg: AZFdTZc0fKuYzIyEg4u+1sr3WBTjJrf57GrQ56xt+XOccRl+P8GgvLBLOIYAZ6EScgz
	5wKQk2MkV/1dd6xV5X05cKYqew1KPhMm7rpdDVyGCin9zYQ4YioRFYC9Oc74PHlvfcHLO1wtkIP
	d5iY4WuTgJyL6p+hR6Ergp3xg8LWsFD9Mjw2BRy7Z/cIBK0V+R9YouJijN6ug5Hutv3l8cwehRt
	GtnExjIEZG3zreKAReHdJ59AYHMtJqaV9ZKoJZI6L1mhtkJEQDfasBYN9GhbO7WubHQbaHwpvwc
	4xkFglk1jFpUhEM22SkqxhoAcOY3fubkgh4RSNPHjMShs1CutpArX5ed1ilaFqP7OHRzYE8Ga8P
	B2nf/FHcGicgTBP1FFib4D0Roargcd+F8ida/o8Eu/vwThngt9w9nXCWVNm/5PdUhjBt1cNUv/F
	0c9mvt/axJeLzQNumnWkzcOTJZ5L4kgmJLBXRMSelsxQgSFXMhRf5XP/Js7UMr2IHK5uuYKLOa6
	XWnBUze64KBnn/OEOze1/IQoIODIpHmPRRU+a82R8/TMID3LuxiKpTf1/SqSxyVG2guVvVzVv6j
	QT0hBc9fM31aFh6AN5xFhTl5xBnKr/Uo0MMTuyy7XY8EkuuD1zG15quboaNl8mk=
X-Received: by 2002:a17:90b:4b0b:b0:3b0:d070:3c46 with SMTP id 98e67ed59e1d1-3b96fe34cb4mr1474610a91.12.1797515032870;
        Thu, 17 Dec 2026 05:43:52 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f8337sm8659254b3a.21.2026.12.17.05.43.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:43:52 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Petre Rodan <petre.rodan@subdimension.ro>,
	linux-iio@vger.kernel.org,
	stable@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH] iio: accel: bma220: notify trigger when reading data fails
Date: Thu, 17 Dec 2026 13:43:28 +0000
Message-ID: <20261217134328.119839-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214015234.31a429e0@jic23-hlaptop>
References: <20261213104937.232440-1-vineet789thakran@gmail.com> <20261214015234.31a429e0@jic23-hlaptop>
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

On Mon, Dec 14, 2026 at 01:52:34AM +0000, Jonathan Cameron wrote:
> Some recent discussion (look for a thread with Matti and I)
> There are advantages to returning IRQ_NONE.
> We were also discussing more about when iio_trigger_notify_done
> should be called (the case here falls into that discussion).
>
> So I 'almost' agree with your fix, but not completely.

Thanks, I have read the bm1390 thread.

Would it work for you if v2 keeps IRQ_NONE for a failed read and only
adds the missing notify?

	if (ret < 0) {
		iio_trigger_notify_done(indio_dev->trig);
		return IRQ_NONE;
	}

The handler would then run again on the next trigger, so a single bus
error no longer stops the capture. If the reads keep failing, the
spurious interrupt detection gets to see every IRQ_NONE. Today it sees
only the first one, because the handler is not called again after that.

Or would you prefer to leave this driver alone until your rework moves
iio_trigger_notify_done() into the core?

Thanks,
Vineet
