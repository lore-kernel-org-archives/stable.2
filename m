Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506783;
	b=ePYQVtcVpGS7CnRuoQ3hdVpiycT52BP1FLuU3vxnBEg4OYlw64tFJSuKQKOubO3LYhzs
	 ZpsJkx0jV0/+ireZsD490lHbtgK7/ESI6hBORbTaQTAoM2Cx4DMlUCVnGkOj4g/HJYOV3
	 t4mjClN6OpZgMoviG1nmKTM6BaI9dIFrgF7wf/tyU8b5RezhxAf2YBOhw/uSvuGl2Ru1m
	 LeQascJ9+1MG8EOlwaWDgSOz84VvHbd+NwTAo2hxN3seVWHw93YZ0SnmOgWOphcmQcO+w
	 /jstJTcAEYOVwe6EwufPvWi5GSjP10ErXm54P9+4ch9j7oJ83nx7kRz4dvPQrqX3igQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506783;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=Vb7B5xSEv+MsxLtNmrVz8qQsdw/YpMJPKDy/TilzVYA=;
	b=jRKlU90ELRiF0xtOWz7T3u4m9sDYRisEGoG/wfv7wDXM/B74AH9fht2c7gab9ll1KZBs
	 G7uTIXJQEPAp8tth0Ys3EvTPcrVLxjwF09UulQiUaxW5RUqtKgMVyTQqWjSas8m8mj5P8
	 HCtz9w6IGMiUFRTrk4TXWd1iLotRzvnk3NNbOZNiJAlGykH6i6YlweeG9vovXt8rQOa5K
	 JtvljMWSEOHKX+LT2cwDLIpOnfeHHOoI8x/vxv1XxG0Qw+VHjlqgf+CmEEtRgk7g7fIng
	 C4zDspQq4xMbfp5MmJYgDL4EggsvmWKVc8AELCFOUZWRIYJCTP0xTQYGaDO1ORH+AOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=oR6w3Q0i;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1509960A260A
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:26:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1509960A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=oR6w3Q0i
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id DAC4B1A1AF9
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:26:21 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A9551604ED;
	Thu, 17 Dec 2026 11:26:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8B58F103C0B34;
	Thu, 17 Dec 2026 12:26:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797506781; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Vb7B5xSEv+MsxLtNmrVz8qQsdw/YpMJPKDy/TilzVYA=;
	b=oR6w3Q0i7xJxLrTHF4W1RZlfnA5fGNroTLZzK8HPC7XtUhd44QHH0elABTkL32WkAvajdt
	AzSExUbYgB7R+PZfA7Xd2i0Q1VAkqNM6qfjHCTebp+vpqh2RFpJ6ooNAbFYywkHP/HE1el
	vJ4nbJd7n2jV/5nH0yOR33wwtLf6rTLqja/8vfz9ktI1xtXzfTJqhnGJAGxdcupbpBv9mK
	CbQEmeapKruenA2IFBt3KiTKMM/6XsT7htwQAhj1xq4ruXpZBTsd/anfzu3zVy8V6K0B+Y
	mtvYg0mSNnFV1zKhM8VzbuN8mZVqLEoaIPAkMtzEswf+rOmUm0LaS8ztt2Un/A==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Fang Xieyan <fangxy@xiaopeng.com>
Cc: richard@nod.at, vigneshr@ti.com, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261217050823.22738-1-fangxy@xiaopeng.com>
References: <20261217050823.22738-1-fangxy@xiaopeng.com>
Subject: Re: [PATCH v2 0/2] mtd: rawnand: diskonchip: fix parts[]
 under-sizing
Message-Id: <179750677845.120437.10029863433241940431.b4-ty@bootlin.com>
Date: Thu, 17 Dec 2026 12:26:18 +0100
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

On Thu, 17 Dec 2026 13:08:21 +0800, Fang Xieyan wrote:
> Changes since v1:
> - Fix the subject quoted in the Fixes: trailer (Sashiko / Miquel feedback).
> - Add Link: tags referencing the v1 messages.
> - No code changes.
> 
> Both patches grow a struct mtd_partition[] stack array in the
> DiskOnChip G3 driver to match the number of entries its partscan
> helper can produce when show_firmware_partition is set.  With the
> parameter enabled the last entry scribbles past the caller's array;
> the default path is unaffected.
> 
> [...]

Applied to nand/next, thanks!

[1/2] mtd: rawnand: diskonchip: size inftl parts[] for the worst-case partition count
      commit: 374052651fb2fd9844770bf62f0fa8799d2406b7
[2/2] mtd: rawnand: diskonchip: size nftl parts[] for the worst-case partition count
      commit: ae6e911f8dbd3250f6a8eda47bb2a3b4c104e082

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

