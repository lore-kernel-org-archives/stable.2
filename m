Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379019;
	b=aAGhPQwfzHHoK337jaqEj++Th/Zp4rvQDL6s860q/J/KSqVnQsN7GqzOiveBgwWNqGGH
	 lHqdUrwT3ovy+MW9+t/6k94P3FnFzOPFxyLh/Ct5HlX7QXwBzDiS6ue/0WPXxPCuG5kDh
	 hRT0PSuR6bFo7Ar2qwH/o2bkbmk2HFSZxcS+VLYa2Z/4qg6AhuKIFGJuuM90O9re5ZiBd
	 Ocvv4jacse6LcwRnMeM+ROQqOUbHpEX+1bH6PA0F+KiKKTo7EbAy28aNbtu31QlR+9Xrl
	 IG45tJBAf4oGLQN55g5v/F+J7IvJ5NsTHJfhzbGRH3WPdqNsSgeQkAdwfdxMGKU1N0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 In-Reply-To:References:Subject:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=PDdJfup1OTlyjmt+c/rcALbciRm76NHxxzVhRm7P0NI=;
	b=Padf7duap7i+Wxhc8a0+rc1fiGi0gXCRi2UsDgwJHu0kzanXqMW40iXapiSopFJmudkR
	 /opLRtLFEvIg91y8g3eVxqQiOv9knXTTnhB6ZfjYRiUOkWfIOcXpWrnfDNsnB69N4D6cZ
	 x49tgfM2t4wCyXNpZhNIfDt6J4yWyXLzr/1GqrwDEVxACqXq8EP/ArkcfUeapYiXnH506
	 mTWOD1IY2xDJarfhVeiR1zihRd8cMVGTu4QU2cDl6LfhfvjEMOgCqFbLjIsi8sDbze52v
	 XK0xVf4PaPL8ry7nNRpI548cQ9dp/Cfi/opX740s+2sqlbPRpeLjUdGEwUXQxZmqk2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DgvRFuSZ;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 967E1606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 967E1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DgvRFuSZ
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e8f515955eso959443b3a.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:56:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379018; x=1797983818; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:references:in-reply-to:cc:to:from:sender:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PDdJfup1OTlyjmt+c/rcALbciRm76NHxxzVhRm7P0NI=;
        b=DgvRFuSZdHAEtf47QHttVjTT7wkmQqrR9H/9OyFw5q0CLc9Ye2XVST9UlxhHW7XTvK
         OcmARAZ8G1Ro2VYV5hgQMRDkGw5rC8qMpnBVngnbnaulRk/Q/WYIv9Q5uClgvT3pvr9p
         xRS8Y5knS0p4syEPY8XtsIcR4F56uEH2wboswhabFBUDcDqMdFUJ6Gvtfq3RoP33KVqo
         uAo0mIOdscFzj0g0RGgER6bb9TwBJv7famM9W2EQ78ReKsVn5ML4pKSAoiTfJWGJ8XYK
         wfsMI0nQ+Uv9VGApxlyXbWLqjAJ+vqTyBgtHeT7dNY4avuP3QqIzX9PieQNaB+t7Cflr
         P+3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379018; x=1797983818;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:references:in-reply-to:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PDdJfup1OTlyjmt+c/rcALbciRm76NHxxzVhRm7P0NI=;
        b=W1xTUUfccXHmZx3+d8g3h5cDpIaiyto9R9ixCtlbIfX2/ViaJ1IcVsJSy8HHPGrJ75
         +/QnFqtfI9hpWoheRHAez8QbZ1hto6rO+QM7+6bI4FBCty56PEUTGqZdR06hj+eeHTEb
         LsSz37A2gBqU7JLESHgBQgYIrIAJkMu0V9lKRoH+u+yF1w7N+XKA7+47LCIeOLwovevr
         c5dib2lE4jewv41RgIYCehKf+WjN0KVi/acMub/Q9T87VN7AwN4i/Kfrqu/lPenTjhZ4
         UGvxUNmLNRMYpCSr1LnivGDPUj8bzSd2Td0/G10CKA51l/UCLN+d6wc1DaALCJQQiaIq
         lsAQ==
X-Gm-Message-State: AB4q+uFsKjPZteX/E8ZUedXoOyPc5bl6rStU7uk5C+yVYM7p7J1LIdW4
	VSAMxRnOsc3rKRYQpkcWY1dwJvlnpxH7/MRzusegm5/9S7bgS1kT6NPPoVr4Xw==
X-Gm-Gg: AZFdTZcAUp72y1K/fR5iKb21wUBtuWTzEJY1Sjts28Lj8MfMRqudbYbweAHj0yRPnq9
	5NJdX5jwwty7FbpRHrCRxlrDdOEYizbtPvgN8h7pbpL1fvOHZyAe6rADPeJVHB/R6MFfmkAYyCu
	FlBNiLnXV8heDJZAMw7ORq42Fmt5xPig9826PQAPQ+vWBQXEy08nm+b2DWiElTg1XDYvXpdM4s7
	BlOM3U6tHQq3V7DLjvFUnX7zwmtSgKtBfFqv7KiFX1Wb+BKIV9r7KIna6iwwCmWkzW/vbxN9xi/
	1q327mmeNE8I4NENEQp4fd69zCxfQj/WPLFfmvKvcQsn0GWW3AOqxB/w5DACI68vYHXPLNyosP7
	tQez4/wJOcgnmHMzHQ6wOi/OzBFMpkrjV7Ro2KmUyNOqAM81d2Iv6uQlBGXpfQ0K76LAIkMheCf
	nF6H/wUWq3Kq3acoIIcBvDeJdnFagiyEN9GbyvO6792CkshWliz/S2fI0qEsvtLBqkEnG87zxgr
	8OnhCBexIF48mc6mS63WikcgeZaPt1OjMy0px31mUjwo3xztGwgz36JDC2zpvS4+jLsVka81MLC
	OYh4zeQBruiZLNr6fjl/4/nSJrDsd1N3gYICiUHfOc5XlBN550pwnhr5QuB7G6x8mBhQOWDrJe3
	w2IrGJSb26UWMIOVQRA==
X-Received: by 2002:a17:90b:3881:b0:3b1:3e7a:6d8e with SMTP id 98e67ed59e1d1-3b94604ddfdmr881575a91.10.1797379017899;
        Tue, 15 Dec 2026 15:56:57 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b94aee70ebsm446086a91.3.2026.12.15.15.56.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:56:57 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>
In-Reply-To: <01cbf8bc-ce24-4452-8e9d-06882de5c1f3@gmail.com>
References: <2026121558-twilight-outspoken-3f6c@gregkh> <01cbf8bc-ce24-4452-8e9d-06882de5c1f3@gmail.com>
Subject: Re: [PATCH 6.6.y] scsi: target: core: Compare all six ISID bytes when identifying a nexus
Date: Tue, 15 Dec 2026 20:56:40 -0300
Message-ID: <b6558ccc-6f60-4ddd-bd11-1cc90522ef51@gmail.com>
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

Please drop this one in favour of Sasha's backport, sent earlier:
https://lore.kernel.org/stable/20261215204818.2206829-1-sashal@kernel.org/

The code is identical to mine.

Thanks,
Ciro
