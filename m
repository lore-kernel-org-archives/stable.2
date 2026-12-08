Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768795;
	b=iEECkRkt3kRR+5V67pXQN6eEMIVgV/m0t8reY4jimdX9TOmaQIoRFp+WqBPN46t5G9n/
	 EBSpViXvZPLWhoUNWPGc23I4xLt7fEHxWCDt63fMwnKUrgCIXucnhpoLS93XVR5Xv+Jih
	 ZrlYvrzV8Ou+sOraJXmn8DHOmgMkse5ZQixNOASGHJa4bEVHQoXQFXreLLSAOh2n8RCGU
	 H6A46JyLPRqxPMnJineLAXGv/yOVhVH6cXsih3DsYgcfYuphhHyVksxNoyKI7WUqh9eOR
	 SiZyPIO60h11TOK+frDGoF66tuuapZ90voyAzgYCVcHHCDJRN9mV3K08MALdtZedNhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768795;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=pzbkB3tQQjVaX+LlV/YrdRPnAkeGmTMR65niKt5vUn0=;
	b=Abt+PSrd6heHE0n8sieojrTbi/Ud/JbfJOcwXPyGLDiNDcz+bJvxB2LPQJiTStjWL0Rb
	 GKSxACf1jcA30I47CVRxDzEEG1POUYJzu8J1cIbdQCcon/izy71qqey0Kp3/d0t7URpHV
	 8Rg5NVCbMwGDS5cPRI99k4SzXxSEhYfGD0Czc3txNxWP5Jvf2SqxOoJtNoOX6iUZKazRl
	 d67lI9kxoRR/2d0m5U6sgpjwnDbm1tS5yhV9V5MDv3T4E+uUksA/iwRsFv7Eo9kzzfnyd
	 CtJ14nMcqJ16o29G2ybMsKVuoRHXiJnp8+p9HSCAtsYSK8ufgjrrfQnrEURK5Y9aNlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Y0hkpydf;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AD77606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 22:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AD77606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Y0hkpydf
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 9B9414E41911;
	Tue,  8 Dec 2026 22:26:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 64D5D60259;
	Tue,  8 Dec 2026 22:26:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C05C811ED0183;
	Tue, 08 Dec 2026 23:26:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796768788; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=pzbkB3tQQjVaX+LlV/YrdRPnAkeGmTMR65niKt5vUn0=;
	b=Y0hkpydf6aJQWD8vaMQsTaY10p9vctTKr0Krap68lgzaJlnlR+NOEmHIx6ONpvhs8DeSla
	ExwLANrLQ7JISgQXjIBEFkBrOT1LVRvs+q6ILPojWgPi+dnlyhRvtQxRY5MqJeqVHFX/Uf
	pl4gJNdvjednjczdkhwH4N+2WlFhDCM8uei50ElzlEa3UkQ+J0ObrUWrrDpOooGpu+UuEi
	baGJ2nnzY45TV9ZSBGRDuYGmjV3bhvzazvD0Egp+fYLsRjYGK+sEu2tsvla9swWnARvQkk
	Wwjted+pEkWleXK25nhysL/EJqPmjsqHezaeBt/ndTkBJmX1pqJvm/alCCr6gg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  =?utf-8?B?TWljaGHFgiBLxJlwaWXFhA==?=
 <kernel@kempniu.pl>,  Thomas Gleixner
 <tglx@cruncher.tec.linutronix.de>,  Robert Jarzmik
 <robert.jarzmik@free.fr>,  Kyungmin Park <kyungmin.park@samsung.com>,
  linux-mtd@lists.infradead.org,  linux-kernel@vger.kernel.org,
  stable@vger.kernel.org
Subject: Re: [PATCH v4 5/9] mtdchar: keep MEMREAD data and OOB on their
 backing pages
In-Reply-To: <20261206-submit-mtdchar-page-chunking-v1-v4-5-5b23c7487d38@gmail.com>
	(James Hilliard's message of "Sun, 06 Dec 2026 02:58:50 -0700")
References: <20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com>
	<20261206-submit-mtdchar-page-chunking-v1-v4-5-5b23c7487d38@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 08 Dec 2026 23:26:25 +0100
Message-ID: <87o6av5rzi.fsf@bootlin.com>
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

On 06/12/2026 at 02:58:50 -07, James Hilliard <james.hilliard1@gmail.com> w=
rote:

> A MEMREAD can return the same spare bytes twice if a chunk reads past
> its last data page

I don't think so. I'm sorry, I'm not gonna bother reading the rest. If
that happens, then the fix should be to prevent it.

Miqu=C3=A8l
