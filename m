Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813892;
	b=uHwKqrD5QES/szjSBNVKp+1tcDwhSB9LXfT9v3anbL4D6CPwGl1Ewtq8fHhaZ36cFOJF
	 R+No2oPXK/BhRwQoYiw8GWcQ4UJZZkrAAty9BwY5jgctkLPEfKuXlUuBswl6j6/R/ByCW
	 4pae0Iyo2c37S4FnmbI9mcsqgHOuyR+1lL8Dibf2GtHCy4N2oqPN6j+vOZ2nxF1maRH18
	 8U8Er7wn8XvYZIRJ51Bpw0Cwwg3jPAJpf9gOHtIPO+NoofhEfRl3xeIrmCajmC8FoG46F
	 h7UBQ9oZfwkReqrq2MOI+ivjyiuwqNhXv9xkLmd1i0xhiXkZmSVqxdhll0aDOtvW8CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813892;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=nc62NNip44ZULHrwp+/8Fgn+azQkC7EUwsHffCmVM9E=;
	b=GBZQA7FDt58IJY7AwXA0vfBJtFH6q1ZCjn3iy4weoJO429p/ahseMFdJejdNji0kvn/I
	 z3HruZyUn6TnzVzOZrhxbotEINSh2iOKP9SsCmrbUtwA9j1ZqqfyvfGZlad+lsp+odg1O
	 y/jL45JxyWZlWGaOaMzNfZ90j1ow9Hhs9TTLWe35FvinZ5wTFPEF+ZOyexjVz7Eys0zyS
	 oPVW/hzDt+DZ39om/vWH+Q2miam4vdD/d6IeF8rnqjJdM4al1QOtKQtvEkgLlK6ww9q3B
	 e4yvCQKzKagytQSp6yTHKGW9QV9bYtLYy+7fcwXdOjHGCNnD5RAKSBgJc6QW0UDYAIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NmsLTpy9;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E405E606A684;
	Wed,  9 Dec 2026 10:58:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E405E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NmsLTpy9
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id A40364E41929;
	Wed,  9 Dec 2026 10:58:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7965E601DE;
	Wed,  9 Dec 2026 10:58:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 00EFA11ED0A63;
	Wed, 09 Dec 2026 11:58:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796813889; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=nc62NNip44ZULHrwp+/8Fgn+azQkC7EUwsHffCmVM9E=;
	b=NmsLTpy9tQY9z8pQ2MP5XyrpwRhpQA2DVmgLuFGpAz0xLs6MB53zrGU3Daz33g6Ywsw2Vm
	OE9S3Q4Ich87dikQLb+rvlrveM4o3Xhq/Mz8oFdWJn8plOQtLQO5J4+FdvWMtpycJp3Bny
	R/0048vu6RR4dOvuEjdr4Au9/C/KdW6jhMXQkCwuZYsKj03hI9wPMtmShNCT5QRzlH7Jsr
	76Psmb+2G57/dIfV+YkYEQxYbQ1J0E/5p2i2JRsTBRb4235xzHF4ydmuuUZUb37gL9TlmJ
	R7EbKSa9w6eif1SOaaeJ3x8RZxZVo7zhpqbQnJDbv3SEC8tqx2HeqeyCDCkLWw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Fang Xieyan <fangxy@xiaopeng.com>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org,  stable@vger.kernel.org
Subject: Re: [PATCH v2] mtd: mtdpart: use parent_size consistently in the
 bounds check
In-Reply-To: <20261204154447.49925-1-fangxy@xiaopeng.com> (Fang Xieyan's
	message of "Fri, 4 Dec 2026 23:44:47 +0800")
References: <20261204154447.49925-1-fangxy@xiaopeng.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 09 Dec 2026 11:58:05 +0100
Message-ID: <87zeue3ema.fsf@bootlin.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

On 04/12/2026 at 23:44:47 +08, Fang Xieyan <fangxy@xiaopeng.com> wrote:

> allocate_partition() validates a partition against parent->size, but
> the surrounding checks and the truncation itself work on parent_size
> since commit 9e3307a16953: with SLC emulation, add_mtd_device()
> shrinks mtd->size while part.size keeps the original value.  This
> leftover condition mixes the two size domains, can fire for a
> sub-partition that fits, and its u64 addition can overflow.
>
> Compare the size against parent_size - child->part.offset instead,
> which the preceding offset check guarantees not to underflow.  The
> practical impact is limited; this is mainly a small fix to keep the
> boundary handling consistent.
>
> Link: https://lore.kernel.org/linux-mtd/20261203080547.15619-1-fangxy@xia=
openg.com/
> Fixes: 9e3307a16953 ("mtd: Add support for emulated SLC mode on MLC NANDs=
")
> Cc: stable@vger.kernel.org
> Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
> ---
>
> Base: v7.4-rc5 (fe6ff8d5d675); the condition is unchanged since
> 9e3307a16953.

Please rebase on mtd/next, it does not apply.

Thanks,
Miqu=C3=A8l
