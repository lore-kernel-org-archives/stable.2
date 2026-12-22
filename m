Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935345;
	b=5reYNPvYskiSXZ4eKJTytfmZVqLt19KYEVA8nSx/HvNoGFBe/GlVH+pQ8UMGDlFPyUR8
	 3q69w6ivxkXhG4QMEE2e2iSxFzCvBZgpRCB2zmzQ7eFKIdBUbvY2TakM/VXgc7KHZWX4w
	 ds/xoPxGAiQNXu0TMRcFIkwym4ltVoa0CrQcv0rXwDX3NsGdQBsW3H9JjJax+FAG9ksU0
	 RmhgF0fhzGrvaTK4E1iWrYygH3wKZuk/wMxh2sKyWlI9ZEfzPwhiOXnzYRibo/VsWuvQe
	 mvNc23vkh23Orz847mUTwrvx3pQMG1SsY2Omz/OJ+GUOCzLr9YryD+GJwlC5InkPlCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935345;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=n8/d7XtALNSoKJuMWkavSAVdt/vvkXhLmC5FzOo3XAw=;
	b=F4/33HeYC90y73tH5oXofYoUIYNUipoNzzAvqoYy940TWuOHQNdjxHRxeDgusKho8j+H
	 +2AvWYf8lBLf8GrQpo53ZWZ87hQb1keGtKvssYqkRwyNoAT6F5aPPZ6Pkk/nJ29Q9QNqs
	 JT2vxqurEOieopxsTdQO0lGWAIRZZ7DHeQFzHdkX+N9F/QDXP+U/Ox1bo7HUTnbhlYMQ5
	 AHCtin9EmFohjnUgmD9wgub7OiNgYGImS6GE5TEzO7ePzLe0dh4ONMJqwWjtFyqBzDn7p
	 zpE26sOroZQunPZqlKN0LKpdt26pQeLuU4enYvqYkgYw4Lpq9C9/658LVSuT60I3k1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MkuCBzEd;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3191606A333
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 10:29:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3191606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MkuCBzEd
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 3A24D1A1BA8
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 10:29:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 058EC602E5;
	Tue, 22 Dec 2026 10:29:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7FFA1103C2050;
	Tue, 22 Dec 2026 11:28:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797935342; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=n8/d7XtALNSoKJuMWkavSAVdt/vvkXhLmC5FzOo3XAw=;
	b=MkuCBzEdsC/h5s5bUtzdpSLhxlYln9ORYCxRx4oPcnmTY6vKixj7+1TgXs/SRReFptYWun
	mhH7DcUdwdLct0+GdVdySokdhBYJZPpU3I9O+OFbgbmu8WZD2zM003I2Zf2wlLDO+Bw8L7
	QklIaE3UAs7c5kjCRx09j+iJ3N8cjUCPaOjXbSxPLfZWqr24SW5dBKflv2bZ50W6pNTb1h
	J/84sVKEy2JVDDKho7XJeXnzurvPlqy5BRzxMHGxi2KIKBEbAmFZUWepqVCXm8T9A2bo8y
	ntJhrGMRIhsaJzBRzfRnEktahGlkugTserAimDk9WfvZVjlJr38Pw7Cw2AtM0g==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Fang Xieyan <fangxy@xiaopeng.com>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org,  stable@vger.kernel.org,  Lin Qiaojie
 <linqj@xiaopeng.com>
Subject: Re: [PATCH] mtd: rawnand: nuvoton: only check BCH status of
 configured ECC steps
In-Reply-To: <20261222100159.78793-1-fangxy@xiaopeng.com> (Fang Xieyan's
	message of "Tue, 22 Dec 2026 18:01:59 +0800")
References: <20261222100159.78793-1-fangxy@xiaopeng.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 22 Dec 2026 11:28:58 +0100
Message-ID: <877bh18v85.fsf@bootlin.com>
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

On 22/12/2026 at 18:01:59 +08, Fang Xieyan <fangxy@xiaopeng.com> wrote:

> The NANDECCESx registers hold four 8-bit status fields each, one per
> ECC step.  The number of registers examined (nvtnand->eccstatus) comes
> from chip->ecc.steps, so a 2 KiB page with 1024-byte sectors gives
> steps =3D 2 and a single register.  The spare status fields of the
> register do not correspond to configured ECC steps.  However, the loop
> examines all four fields unconditionally.

Same, this is fiction in your LLM's weights. The controller is
configured with the number of steps. Unused fields should be 0.

Since there is no problem in the logic I won't take it as-is. However,
there is a small performance improvement, so please change the commit
log to only mention this very specific case (2kiB page with 1k steps)
and the small improvement that it brings. BTW this is a very unusual
setup. It is not impossible but unlikely.

Thanks,
Miqu=C3=A8l
