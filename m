Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796421032;
	b=tUOCSf7SrEbM5fWlpoJTmia4PQ/tCa9MCppuYXS6zESkeuZI4k/+62agmARZ2IMoEDGP
	 m5HF/xNAFmN7mIUWTHPGmVdWva+NRUk8+jBg8evf0hcunbIUuwW4DbafoAqyRpH5B4i8V
	 KMfIz327NYX+tbzUoFdzqpc88WETF+VckocAsvk2S1QP3ce8flGfpFphvdNwXasihOi+R
	 CHUbAxqAh4bKcPzS5IfFxCzpZk4V29fWXNb+yw1ZcWg/VpcImi7zv2zYUxUNZTBg2yIbH
	 LN45Dug4NVjJJkmZPo37gW8gfahdUodEBU02okJKYAFeYfvzm4t452MLA39jHQlfqrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421032;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=SK7fB1xvEbH0dQjcni5qG3ZkCALGCRpLryj8ui0zop8=;
	b=EIbPAa7KWSrfAhrem+4JJVoJbq4eP7CykoNQRYzPTUAGWCr8PMavjZ/FiPyOX1zR8iD7
	 O1ACR/TA4Uc0nrHCk4Bg3tbnaQqWEV3MRRlvODEq2O/hBNqvE+D9Q/pXanTjaNdIJ/1Rq
	 WyB9JdLVT7z1InhRAmTTDwpVHzphCg2/giJUvRyVeGlEyjd3umBvQAvIFryTzDxRXnrrB
	 PdNCvHSH9QwQ0nlLemApU+3YXFHpjyBbARrX8qUEwFDODI1wWKdAcpnS1FQ3HUav5QFsL
	 2spFaCZS1PHB+uLNBvyjViscTQpGNM+h/pHIRsu51MyH245HGDU1cdIRSy4dHmLFn5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=BaW8Xw9d;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BE9C606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 21:50:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BE9C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=BaW8Xw9d
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id E9055C026E1;
	Fri,  4 Dec 2026 21:50:42 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E6CF0603C4;
	Fri,  4 Dec 2026 21:50:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6C3B511EA17E9;
	Fri, 04 Dec 2026 22:50:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796421026; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=SK7fB1xvEbH0dQjcni5qG3ZkCALGCRpLryj8ui0zop8=;
	b=BaW8Xw9dY8kxGpu6GQUpbpBfQzZihhbmBJ3Qf7zjyT6KL2/k9LGOvcIFlnavcR2RWmFnIG
	E+HTsacyiEFNMK9qF09rPmpIr2AJYekfTFDJFLKsmzEBmlUOu3rgSRqiWMfiEwaJSiIv7v
	MKw6rx4GtN/UVOKuU5YRPZfXChkuFsrWhwAsTE4w6jKXcjM2budvkhrKGVXhI5XRawz0CV
	X6U4hbIyRmFnfUL+/WlEJ1LiGeV5KCwWlueBW70I5bU/OYUCPGfyU58o429SQx+SxR/cPG
	+Vw0MaOWbMRCBvnr1vTaGtavxXXTr6PVN5MdZZ1J5XxBMEOrGGMKM1fSX3r2gA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: richard@nod.at, vigneshr@ti.com, linux-mtd@lists.infradead.org, 
 shao.mingyin@zte.com.cn
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261201225046814_l7P_pKitpwLv0fPKbc5_@zte.com.cn>
References: <20261201225046814_l7P_pKitpwLv0fPKbc5_@zte.com.cn>
Subject: Re: [PATCH] mtd: parsers: tplink_safeloader: prevent out-of-bounds
 table reads
Message-Id: <179642102312.1389060.6582636738632151234.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:50:23 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

On Tue, 01 Dec 2026 22:50:46 +0800, shao.mingyin@zte.com.cn wrote:
> The SafeLoader parser starts scanning the partition table at offset 4.
> The read helper allocates size + 1 bytes and writes a NUL at buf[size],
> but the scan does not check its starting offset against the table length.
> 
> If size is less than 4, the first sscanf() starts past the buffer. If
> the last entry is followed directly by the NUL instead of a newline, the
> bytes + 1 step skips the NUL and can put the next sscanf() past the
> buffer. Both cases can cause a KASAN slab-out-of-bounds report in
> vsscanf().
> 
> [...]

Applied to mtd/next, thanks!

[1/1] mtd: parsers: tplink_safeloader: prevent out-of-bounds table reads
      commit: 4787bba3d129dd491c9887d7b5912e2785bb4dd0

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

