Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537380;
	b=lkkmACfZ910Ly4+VVO4pFgGoK11wf+444ZPFQSdfzak07VyiYr0snIHaJfiVQiqk3FcW
	 LKFhS+L9c90veNqWOdy71CkLUtQPekw2my0ljfBxIgyW3asCiAwF9tIQzDe4Bz2C5s2Yv
	 G4zcjqkV+/MTSOqrAGoOl+aihSBnmvdSK9lYuFs+5ZDfeyaZpiC7QKAn6i6UD8imEWhih
	 u8cyMOG4U6JFV8Y1h/p9M+s34LOPP1gcXFWAWl5ujMp0wDrzLoHm5JTy1v/7GNh2E5n3v
	 vru2qYsrvlmq8eSOoXbe4dpW4F0BD/vAJyNKyHVSgEdKheHixs43ZLrY6iIgqQhSaEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:Content-Type:MIME-Version:Content-Transfer-Encoding:
	 From:To:Cc:Subject:In-Reply-To:References;
	bh=qD0Nv6jwThDgyoEczCu06w1rJqGbHc1MuUfQzgwSte8=;
	b=0iWBZDqjvCabzDS3yw9J9maM/4TssGlSzKxzSzmPSyYgQdhs+awu6dPY0Yd4HXKDWoiP
	 vWHxCgxeva+kYzS5j96rTlWP7cEDpFUii0M9nKQx9e4J3u8szoRnqdAtyS2/Ybq5dpfwN
	 kH7BcQCioryPuDePJuqCuj3hEQTRSN/Yktjol0cZ+qW9GkmGfdWV5NYCT7IlVDcVFxXMF
	 bX/tCrpssK8gl+UQ7oEO6p3B1IM5hC10tb7tpv3tuhjQe1UG8TqrUmtI3/sQHX7ITZgEV
	 ag/qESGLbN86ucfqZW5NFnjBVOPCA9ej9AF24m7z7rUNcov0aBwMhgLdsAjg1i+SuMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YxCCbMrY;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0484B606A680
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0484B606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YxCCbMrY
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-49412eb1474so767192f8f.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:56:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797537378; x=1798142178; darn=vger.kernel.org;
        h=references:in-reply-to:subject:cc:to:from:content-transfer-encoding
         :mime-version:content-type:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qD0Nv6jwThDgyoEczCu06w1rJqGbHc1MuUfQzgwSte8=;
        b=YxCCbMrYd9PSbhocrL6rHRgPaaG1DXrQIXDoNiAVqPNv0KGWAwy9mcv9/wvIh71qjD
         //MSXIdKD2MYOWMY5+otc48PIpr26F21rdtcXII+/qxVjKbzxHXNDnrUJJaytEUrK1al
         vazxoaiLOSE0ky17gRJVW7kx9C7uA+W5OuT7CgYqrtgeuKV6DudxQRXP27Q6RVYgKxKc
         3oywJ/5I2colMFqIk3r02GW5I1WVFrGztx8bl1kbQ7DjQ0nuIwVnWGV0HCepgoj+VQfB
         y8JCOOJnGMC3Bvvn6hVD1OcCF1692IHQjzq7rWmUDNCKlxlUHugwjFu2i3hXRUTJ3emu
         t/Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797537378; x=1798142178;
        h=references:in-reply-to:subject:cc:to:from:content-transfer-encoding
         :mime-version:content-type:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qD0Nv6jwThDgyoEczCu06w1rJqGbHc1MuUfQzgwSte8=;
        b=Sylm26wVhIFuvX/XuBe13ETlMhD6mCFEbEKjrdMKlzxjn8ycC0JqFQfQ5Ux5wbR6B+
         rfkD+M9dcy34uqPedyNpXJ58nBxNLDetByEiD+kvXXrfUDdRjWhLhgFUG0UfJRnY/Kua
         cf3JajX2jsCDHXypF8l+n5SE/Wk0tGFo9VjS6W9zCpXgepsftxNC1WahCLef2C5GKjiw
         3nZUEXlVrssvQwllps+4mBXCtD1yNqDSL0z3F1st7PB52kkWoy5cZVHsD/k0yPxHw8qu
         6hdvyxScYdL8BQWpar6VAA424IaOzieTFBz3DLAx7VG0UkO4GLSvSaHlEsB05Yr1Dkmv
         b5lQ==
X-Forwarded-Encrypted: i=1; AL+hErGAdARwbHi5b+zkRI4zHWeKDGEainBtrhO4ZNbzCu3jdk9LS+g0nxTFtJm/Alhsh9kxQXrA7fA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMJYPFdczXBY2kD0UFSafFrBDTnfY/n9wlvqfERs74gJKMvbj2
	mP7gnDE7b96ItUlJxrV5qpDbntw6HLkzrjaD4bAWxcR5HeBwZD+klPY=
X-Gm-Gg: AZFdTZe/RHN7yU2yCdlOrXS9CJW1o06K1r4GgzxwflZr07ibceo62ESH0S+wCKD1Uq/
	eOGMQ9QeYgyxZ/aGkPF7vHe+6C0Y6OpG9il/ZZ9daqqMZ+5IyrDXGYwLuJ0a8qFvruyfIF3w1Ww
	8l48CyuBX7gfIaHLz2tfP96ypK1FVsxMU1oYeLyLPxQAhprEQvDR18+czBOfZvyrDQKdZBo838m
	NHrMJ2GLTlr64zs8HbOx1WuQk7G3BGh/vPC12/33SxJcqO3i24FJNiXWqE0Kz7nwl27b+KuSLBD
	i3sEBDklIL+PobefwakTrq0LDqhncVlPRnw1ATQ/MlIHh0YXuSf8RgW/iVy1FFNc2/tR1UYFl0O
	JrgOhjOdNqOJeRQhfgoN9YlRrsFKuahPMsFsWiXdvs4LQ8NBuw0JPldMsE+l1iHax50fyVSjeNi
	n6LdsIXDU6UNxt8MZ0krM1EXdHKJFR1aIFqHjqd/JN5C5Qo3CLGnhjQFj3XmZ7zzSJnawyUIYpL
	wHjCZ8WvS9b/8StlNarOXhsWXwhK00woqDEP0/SrNKiA4o2pQ==
X-Received: by 2002:a05:6000:438a:b0:4a3:777a:a964 with SMTP id ffacd0b85a97d-4ec17a6a7a9mr5113734f8f.0.1797537378159;
        Thu, 17 Dec 2026 11:56:18 -0800 (PST)
Received: from [127.0.1.1] ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm14726224f8f.30.2026.12.17.11.56.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:56:17 -0800 (PST)
Message-ID: <6b243e61.486b7074.28f214.81c2@mx.google.com>
Date: Thu, 17 Dec 2026 11:56:17 -0800 (PST)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: base64
From: Tristan Madani <tristmd@gmail.com>
To: netdev-bot+sinfo@kernel.org, netdev@vger.kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, andrew+netdev@lunn.ch, maheshb@google.com, stable@vger.kernel.org
Subject: Re: [PATCH] net: fix xmit recursion stack overflow on 32-bit
In-Reply-To: <179752140186.3303.14598682405966081778@kernel.org>
References: <20261217152434.3619277-1-tristmd@gmail.com> <179752140186.3303.14598682405966081778@kernel.org>

VGhlIGlzc3VlIHdhcyBmb3VuZCBieSBtYW51YWwgY29kZSBpbnNwZWN0aW9uIG9mIHRoZSBYTUlU
X1JFQ1VSU0lPTl9MSU1JVApjb25zdGFudCBjb21iaW5lZCB3aXRoIGkzODYgc3RhY2sgY29uc3Ry
YWludHMgKDhLIFRIUkVBRF9TSVpFLCBubwpWTUFQX1NUQUNLKSwgYW5kIGNvbmZpcm1lZCB3aXRo
IGEgcHJvb2Ytb2YtY29uY2VwdCBvbiBpMzg2IFFFTVUgVk1zLgoKVGhlIFBvQyBjcmVhdGVzIGFu
IGlwdmxhbiBMMyBkZXZpY2Ugd2l0aCBhbiBJUFZTIE5BVCBzZXJ2aWNlIGluc2lkZSBhCnVzZXIv
bmV0IG5hbWVzcGFjZSwgdGhlbiBzZW5kcyBhIHBhY2tldCBpbnRvIHRoZSByZXN1bHRpbmcgcm91
dGluZyBsb29wLgpUaGUgc3RhY2sgb3ZlcmZsb3cgdHJpZ2dlcnMgcmVsaWFibHkgYW5kIHNpbGVu
dGx5IGNvcnJ1cHRzIG1lbW9yeSBiZWxvdwp0aGUgdGhyZWFkIHN0YWNrLCBzaW5jZSBpMzg2IGhh
cyBubyBWTUFQX1NUQUNLIGd1YXJkIHBhZ2UuCg==
