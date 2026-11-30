Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063118;
	b=hxGrHFCnQnLvcTyxaPBfhtmJAZs+d7qkcRJgunn5uQbQIu8sxPi6M9dUUImPkXqtABvZ
	 t5IWFSTdzFFWBVkOzpfeTXnpAqLrJ0zgCqZMXOR8lmCa2f+EBmJphyLwVkZI0SdDghbAg
	 LZJCi2rBZdvrFmQbF4ATD51WMhp3TPm92ReXDqQeXtoI1QwkwKg6HnBMXKUrBKufjw+i1
	 2z98aWKlLda0tWAvPUeVIBs3H1sxY+Zk7fHTW+SptT46RTHd1rZo3CD41okypLeW2xJqg
	 fcJCAFndyxvIZWkO5snq8CEXzov/D5d2Wq9fLfu9wLJl60s0s/njDEVgHZmHcAvG58Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8z56EScf8D31Rr0fs3/tMo33+E/0HK1PY/TY+m14sVg=;
	b=xET1U3SEBMBcoXoJzzQxrPiYmzKBgjP7hWWvrFw3/XjTjZ8N2IB4FWfRtYUIDldPrDBu
	 FutvPB9ooPYu0FC6J1iH7lAfIFGWG7gUTzyGNn8m2OL1BsBb+T+truS3NmFFpoDRfYcIY
	 Lnaey8QnykjOLeElRqvMzcGqo1h+PUqWeihR/3/MELFYnDjx5kDQyfWuB3N5nlH9py8MA
	 jTbEIu5V5fAD9BIazVF1dI4NwVafdQIMKYrAHRx9JqXj4VX8S+EYcYImL+qM3EgwEcV3S
	 RiULs7M9VqTkp0sbl56Wr5wzxpKvcLbqn9sOwUok/ohf2bIY6jS3iV9cDvfGw0B+wMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U1QDNz+f;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39D79606A31C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 18:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39D79606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U1QDNz+f
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48e3b22e971so5610389f8f.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 10:25:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796063117; x=1796667917; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8z56EScf8D31Rr0fs3/tMo33+E/0HK1PY/TY+m14sVg=;
        b=U1QDNz+fSPQlfydAdJ7g6HkbFp0g6r1y3ljg3tHNeuJs2oSFlIlC86s9g1scFsenDS
         FEk3HzEaG0XXe8ec5gUP3AieeDiHtMv9IXsusmSluIbM9rD88W3YiN1VORmlKWPjxyz3
         GPbmbBTMdekCkSREqKYpd5fmcVS5wxm4S4sYT5BIvL9t0m3k2TxXatUjrWW8lnZSFRwe
         oJ/zXDQLvXTMl81Pe5Dr3ZjZaTQCcRxdOIc+Qjz90KRJkdOTMQ9y8TQy2HXDwpoIhRPE
         T+m7hlBX6JuT5hBOFQa0NzlmurhEdzbk4+yzyTG+OBbeT8/VD1DJXKeAH1LkX0ZWc0Ic
         C4UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063117; x=1796667917;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8z56EScf8D31Rr0fs3/tMo33+E/0HK1PY/TY+m14sVg=;
        b=uuE9GvfIOz1ppruT7os7Y/4S4iVYMFRmUTTU+I1WS4PFwBxjbMVnNCt7Iv31eEqtwx
         3FvbSADnW6Y0aSZ0PXrfGqvKeCaA0M+KKLkTUakUfS1JpkH0oKmrjY0rwxnlKm6sBt9O
         3gKSyXbd+MxpU7ttW3dF6oyjxYEUi6wNnZGmxTFd/0dJ4GcMAkP+saQE9aN5RHtHioYx
         8Nz3oEKvZUI1XPRgWuMDVt6NJ6cq0eIfjU8CFQ6CdW2GQCzr3e3E8RStzOh9pWbEpdwG
         Y5jJrO77N8Jm316OpRo6xJBl0UGf2+v1lTWJ/3C5/Sexa9KLkYVmoLWBfetLZsin4O07
         2glg==
X-Forwarded-Encrypted: i=1; AL+hErGMLgXveqexoE+u58R6EEqdLQsWXH51ZM8vNSCqSEkLIgduMtLiWPnokRA1fgfUNAHid2lLObo=@vger.kernel.org
X-Gm-Message-State: APuU4Z84zMhznyB/x/UGNeXwRwsu8EpzWEvgF0PxdMQHuJZd5VW3QxaL
	xje45H6PtNrip15ZmYdc94bpA4Qj1zNLBH8umEe9t/S6+Mgzc2L3UPlp
X-Gm-Gg: AZFdTZdZOLs9YEpfxrogoTSEkwfw70SVOO+fYwB4v+vcjxX4+Vgn9wDYi2Dc9S+TvwA
	mmeU6Lupb7tKLdbO7TJDVprCZqSLPPriqjEIOT1hD+h0gl7+deJiQKJP2e8FwGZGp096yKVAhTv
	n0oaPWLyFuUwXkQZaQl9yc5NZYrqdNzCGWzZ2b1vD/9V3Fw8EQBRabuSeLcRZdCZMLu3qwG5tDw
	v0jK4cfhGZJdFmJ1xmPiZDyLRSl+dbZadv2WNJmG+S10asvDWQ92A/X1pIlo/dbRzW6NoXnpmwL
	Dr3xCvOkHW57mzkK2UEmWVdH6IEZeg41M3JkqLMhN4SIpzA1s4TP+5Ww4Z4yMiACK3l/MR5RPyL
	4sh30+LtKeiYaJtxi+6jD19b1/eCzSmO1FpIJ+Qtpc2QfOrPYYy/RSCKyfyoMRZeYh4VyB+6amP
	P6PLQm9ZmwHZZzVJWdSnlGDUwQm5pkS8sD8O/vSQyIaPK1snmeNHtAyeDFaS3IkMVyMhiMuRyJ1
	l3Uc0XWbS+M/R5Ip8woY8jtP1EBlpgYiuxMMiUW6SGXBXRN7Sh8OCNGSUbjW4PJxykKXpjii+Ao
	ZUKEcvu7YQoYMUOGFR1PItsAg/9yz0iXADwj/Z46O/mjxa8WMd0MRfNPNOLS4ZGBISZkriqv0K4
	ir0q8yM4KZDU=
X-Received: by 2002:a05:6000:2c13:b0:48d:f95e:6e8 with SMTP id ffacd0b85a97d-4abab02d26emr63453627f8f.1.1796063116573;
        Mon, 30 Nov 2026 10:25:16 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f204sm82655485f8f.21.2026.11.30.10.25.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:25:16 -0800 (PST)
Date: Mon, 30 Nov 2026 18:25:15 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Coly Li" <colyli@fygo.io>
Cc: "Wentao Liang" <vulab@iscas.ac.cn>, "Kent Overstreet"
 <kent.overstreet@linux.dev>, <linux-bcache@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: Re: [PATCH 4/4] bcache: Release the cache kobject when
 cache_alloc() fails
Message-ID: <20261130182515.5a196fe3@pumpkin>
In-Reply-To: <aw1tfczkIurBvyEr@studio.local>
References: <20261103094627.1289665-1-vulab@iscas.ac.cn>
	<aw1tfczkIurBvyEr@studio.local>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 30 Nov 2026 23:08:20 +0800
"Coly Li" <colyli@fygo.io> wrote:

> >  	kfree(ca->prio_buckets);
> >  	vfree(ca->buckets);  
> 
> For the above 2 lines, also kfree() and vfree() checks NULL inside,
> normally I would suggest to check the following checks,
> 	if (ca->prio_buckets)
> 		kfree(ca->prio_buckets);
> 	if (ca->buckets)
> 		vfree(ca->buckets);
> Then the extra function jumps to kfree() and vfree() can be avoided.

I'd only do that if the common path has NULL pointers.
Otherwise you are optimising for something that doesn't happen and
stand a moderate chance of a mispredicted branch (and likely() may not
help) - that might actually cost 40 clocks.
With luck (and a following wind) the test inside kfree() will be
predicted for 'not NULL' - so you only get the penalty in a (usually)
error path that passes NULL (you might get a mispredict on the next
non-NULL call, but that is really part of the penalty for the NULL).

David
