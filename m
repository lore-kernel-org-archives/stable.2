Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934715;
	b=SaqGat/TMZQXrJR7xhyx25e8IZTww/XJTPJps9D8nlc1VnSi8OQEWLJLkPHYtz7/rzoN
	 WIYNi8noa6wj4aveGmmLNKjhYGcl7bYXlmwDYUd3hLGNeA7gPZtq40oKF5/8g5Th18n/L
	 MW8QZKDaFnF+8hDh2BNQ9ixUPpLIba7KQdU8+ghODeJts6IkJNthhuSFnY4YIPB+E+XFy
	 VEcWiSnUE6DjNeJ2R3Go3BNMbJPnBafVufCyA2g1PGkwPuowA77M8k5ErLtrLp4/2jaAM
	 UMJNwXMhmFYle70IuufxbHS9TWad71eGMu5+MzG0Kz0QNjPUxFGb8MxTkoSTEQNISOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934715;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=FS7a3iU/WTm/Rpya9pLUhv/jaGO/HERpbyK46t7jEwU=;
	b=O/uldzytnunKrbaVE3QTx2kk1F4bNN2Shq466+TxEO0AHDqY+Pj9oCDM3z9DoqmacTTh
	 WaZnt00Ro9Nzz9MTivL7u1zAnlaDhWygztWulQUANhNZvEsr8K+XU0b2SHBWlRdj9ES1Y
	 pbnYd4gmoX4r3ZB1we7iWv5Qv6kNpxO7TW49WFVq9G0YLfhDlgHB1sM6AQYFX6fomHncW
	 NdjQ9lIunTbUxJKTsAqEq+OXMN2B3oOIlfwpugmmHbg6gp1veEBKlHJ6rHoze4sJ5Psv0
	 kzNT1a51chV+7Ybrlk90NiFDwvp0HKlMhYQB+snPNgLqoYX/Zsm9sQuvz3ksQzjhb1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="hfA/dXUM";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48BCF606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 10:18:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48BCF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=hfA/dXUM
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id EE3811A1BA8
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 10:18:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C49F9602E5;
	Tue, 22 Dec 2026 10:18:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 42E49103C1A89;
	Tue, 22 Dec 2026 11:18:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797934713; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=FS7a3iU/WTm/Rpya9pLUhv/jaGO/HERpbyK46t7jEwU=;
	b=hfA/dXUMoqf4SAzBnhYwLHy4ZKbIAMKRioMhBfIjwgxKiWXNbUKXG8q6xFQJVDXFZgXnPj
	zu6R6jMt+z6vxprHolkVFrH0mUl0pl78zm+jugXNp1/jge7X0eiRJWVFKKPl7UnBr8m3kv
	NEE0ap5Kk4DBOwxT2W1Yo5nsCJVGzeeIBjpFkXlMa+dnHfeeANsg2e2OaHKnmHmF3RGSoW
	JW93w9hQ7PKra0UmYR5akSkp6QPTruinHRWj8wrZtQQWg1Bp29UR8UfTwCQws/lYxvrZxb
	jj+MeYnFiPs6EuvmY4/9xe9UFdCWcPfoZQdh6kABmRSJN6zI24nnWCPn5oeSLw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Fang Xieyan <fangxy@xiaopeng.com>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org,  stable@vger.kernel.org,  Liu Chao
 <liuc63@xiaopeng.com>
Subject: Re: [PATCH 2/2] mtd: rawnand: nuvoton: reject invalid BCH error
 addresses
In-Reply-To: <20261222100116.76262-3-fangxy@xiaopeng.com> (Fang Xieyan's
	message of "Tue, 22 Dec 2026 18:01:16 +0800")
References: <20261222100116.76262-1-fangxy@xiaopeng.com>
	<20261222100116.76262-3-fangxy@xiaopeng.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 22 Dec 2026 11:18:30 +0100
Message-ID: <87fqvp8vpl.fsf@bootlin.com>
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

On 22/12/2026 at 18:01:16 +08, Fang Xieyan <fangxy@xiaopeng.com> wrote:

> ma35_nfi_correct() takes the error byte address straight from the
> controller (NANDECCEAx & 0x07ff, up to 2047) and only classifies it by
> position.  An address in the padding between the three redundancy bytes
> and the parity code, or at or past ecc.size + padding_len, is not a
> byte of the codeword, yet the code still folds it into the parity
> offset below:

Because the controller is trustworthy.

If you face a real world problem, then we can fix it. But that is not a
real problem.

Thanks,
Miqu=C3=A8l
