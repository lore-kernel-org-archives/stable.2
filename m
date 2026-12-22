Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797901035;
	b=TI7SXiwtCYBijSvgtIvdDNf5FW9+2x+Rza6pI+geQZmoUSUS9hbDE+L3FGbq74aJTLLO
	 A3P5nPZ+uqkqA9CzPYkE/crB/m1mOZHiXgNKYR2EnBq04jvQq/SPKrW9t8soTYZm6bVtj
	 xJUXcD/w5bQsiHoWkyohNB3fUsmzVZGAsIpMPRRbLlTSzoaCzv4KM6x7WN8qgYUbI1bRi
	 gRkjc3OLYVb1+AbJPIZG+PziXzq8uxssZcuQ9w8b8UnzHDObk608YY7AFUES0aw+t1oAr
	 sWwxFeoyssB/fu1YP1XlxFy5yuyJejWnlBQZZGpY/P3qUPrA/AulZ+c1nYba09h7qhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797901035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GJD8CG+sZfP9ZYap8ZvWVWpJjbStqNEqtX/WHs8rnJk=;
	b=0AB7D3+wUcFwgCIQbU6nFFEkupZky+nV0U7NWEh1JASxF5dhg02qt1FdOqHk0jdYFDNW
	 ZIK8t5krGh0ZHZmlTx4XG/pBazFMxoemCP8K93XlpXbvjBmQkqUzscGcDo7FMWCkNZ87H
	 o6CJs1PHLqzhpVJSNiW5NGxWhB/Cres1YWOgAJBSRdvE62ocV+h9kmHN53BYxEfuNgEKu
	 He4LTlBcvppf0pF1tPSgC0kVa7YlcNqqHVA+fViz/F/fAFG1v+pMpmQ3MVF39R7HKKQnJ
	 npjqokz2kiKgAyXfDR98Az/+qYdwZmd7ErpsHtMEQdHKX8xJbuzVvoMmCFGETjkspMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Db1hXLTx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95121606A333
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 00:57:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95121606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Db1hXLTx
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94caa6bc4d1so22029785a.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 16:57:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797901033; cv=none;
        d=google.com; s=arc-20260327;
        b=n3I7ub8x/LhJv8pIXbxGKWVZAp+aq/vocD3Aq7zWMl7tzZnGu3Wvc0m5aPM1ti7fpE
         qutj/9oP3sXP9ceIxopqT2NnTHEqKW/zuCAWiTrtEOH+LNj4bPUuqGZOmFPmZNliEz5b
         3LmFl8wdwo4P+58j/2WGARJ8Isk+aYgyHyID66HoIT5k4JrhvYlqLEGBFjDyjNxVNZpQ
         CquzgvUsqYoyd8gBPckUP5p8Nkp0XjwDrNwbzl53ueb6dsJZ2L+D7FekAxiYHbqUGn2Q
         SolHKk5fB/ydpY/yZKsxLEw3sAVJJC0EepkBFTRbaIunLWhvEeZsuo/7rxT5YpA01fdO
         bGUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GJD8CG+sZfP9ZYap8ZvWVWpJjbStqNEqtX/WHs8rnJk=;
        fh=xF++9tfrdJUCSDoc8O3KUOPBTRz9QfoMjsWc5ucDBpo=;
        b=Il5uC2xjr5XH5BPSqohd6CUr0Nvk9xuRm9Oos/v3wM12DUc3FbHdBAT8PhTmtrfJJy
         bSY/XA6RvWeQSAKO6S6Xc46mtyd03j9J0RuMk7AqZCgpGARgaqnsY2Aw3LtRYTcYfShb
         Z2uQCE6wWEaBBmksWOt6zOU3g7zznFEQYwY4Zeo+eXdyn9/HC4oGxxHXcPnQFGKzhQZd
         2DyogJglk0lhSmjxHULgbto3GnWCmGQgXpajmnnvbRnDJBDCoeyE7EaF/ryYNtFRMgw9
         f00/0VG0VA9kk7wD2v+VodxyzZ3eUyTp9cPAcHpERYfcbo0Nx1qBjXp3V4wQ9QWzyzoS
         njvw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797901033; x=1798505833; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GJD8CG+sZfP9ZYap8ZvWVWpJjbStqNEqtX/WHs8rnJk=;
        b=Db1hXLTxPRq3PJr3IFAfX6AKdM5FbXAZ9x5grE2jdvnCutAzL0c5uilT9zG4LfZub9
         8FZ7ZYkXr/dEWRURuOyrPGP/cAmB3Py1kYHUD+gEXQ629HApd1TbXhSXZ6jR4ymyiJxY
         RaHnx4E8KDq97PGPwSMnKf7WVltw8sHLrNj0fFn+g4PdO6963gUryJ9UV6bG9PFYdAh5
         7K49lBLnM2US0zsairLa1eJn/O9vKvzJzzILQ0QKdKib7bWSQDjDzpRZmcIACbWICDKY
         4iCa27IAge/fWIJriOpYCCMW/pW1haSYvX0Hx1sC6ebNyIJXvYQWoFTu+yBQ01FkgG0Z
         FFig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797901033; x=1798505833;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GJD8CG+sZfP9ZYap8ZvWVWpJjbStqNEqtX/WHs8rnJk=;
        b=ZwGn+lWao28Prmx+Qc6Hi5f/14OQmNEC3+8SL5Jx9Zv7IZUA5lgZUsg2cj4kBdWeZd
         HGMAs2yIrSJWICl47OZcHN9OsLuSDH8YwV1c1QpwiZ5Y+iYu1eybu+r3eMf2Q8ElVGGq
         Wrfe3IAs3BYlk127Y0eMcbyddGebSsr5mFAATPL8gRHFj3j31wu4STiSXsppT9DqPzf5
         sVquS6LPhibVp+c6w6/kY9S+P/8755yhyw5H4EhoxXV8rvwCHrpaONBbcPQ0yaLEGfuv
         BdLDEU1aWhYavGMK5LCAewIE3bfbHXRpbPV2MUmX5TkLPYCNclf+S9gPn1HuKA/Xc9xY
         7ruw==
X-Forwarded-Encrypted: i=1; AL+hErF4MjlGzJF/Gh1iMipGlbDu17fYo1rKxP2dqqtMxQEpdvxqJuH7ToN06nk19a9IIBcbpMPEZgA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgUZGeQqppzq8CvgQBUP0KQUKRaR0XeRHQNmLv67N3NS04kC9b
	uZSs/2GpDDb6dErnGJKmLSNPN9T0Zb36xRkW9q7KX+p45hK19eIB/2PjDoBkeiR7TY2MmoSkvsK
	VYi3SQGUdT9M/KSJwJh8PmEG41Re6tj0=
X-Gm-Gg: AZFdTZeo8oOT3/uGheKpWuDdP1FtCq2gbTqCoV+fXxeCv+P2sqeiHuPPzM3IfSrF0I3
	UDqkGJhjca3sVYc+3kI4gZU/d64Q9e7/lLdxmJDIvKCPaqDXIUKJSbxDgyVpfXNp3xy3AIAXslR
	pe8zemyaiU4RiApe1IjSQQqjb6Kdz2eSMr8t9LCOB586wpJS5vhJKObmxs9l8/bsRGvVnmpAR86
	J9gqiqPapGDfrPRpGgrr9VmM136UZLznDCZ9VDwVbb9ESzqIehx8sy+hFxbXn1i8IXFOs/4KHXt
	jfls8pN7r0nsx3+H4bHTwlpTpeu0qHlFFeAIMFvhw8WqhMDSKaYmRb8nsdTNd3JgqMqcB6TibCC
	d1IEwD/HelM+yHllAo8TKyOSL/+B4CqHrxTsImzSjfuKI1C/583swbTOBy/A=
X-Received: by 2002:a05:620a:4606:b0:955:7112:729 with SMTP id
 af79cd13be357-9562c1f1af6mr59637385a.58.1797901033451; Mon, 21 Dec 2026
 16:57:13 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221104316.7654-1-j5musyaf@gmail.com> <e542c5bb-e5fb-4246-9075-62b26cfc15d5@rowland.harvard.edu>
In-Reply-To: <e542c5bb-e5fb-4246-9075-62b26cfc15d5@rowland.harvard.edu>
From: Hafidh Musyafa <j5musyaf@gmail.com>
Date: Tue, 22 Dec 2026 07:57:03 +0700
X-Gm-Features: Aa3M54pyBh-sXYZpQEsXFsls5aniVDlG9tZFifvu2q2_K1IEJI1ViGp0DcLrdDc
Message-ID: <CAExbPXh30Vo7BG+DhE4pmufj5QAOA6-eNkuzbXSMVx5B-UUbxA@mail.gmail.com>
Subject: Re: [usb-storage] [PATCH v2] usb: storage: Ignore UAS for Initio
 INIC-3639 (13fd:3961)
To: Alan Stern <stern@rowland.harvard.edu>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, 
	usb-storage@lists.one-eyed-alien.net, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> It's not clear why this should be solved with an unususal_devs entry,
> given that the USB-SATA bridge works with some drives and not with
> others.

Fair point, thanks for explaining. Since the problem only shows up with
this particular drive, a quirk on the bridge isn't the right fix. I'll
keep using usb-storage.quirks=13fd:3961:u locally, so please drop the
patch.

If it would help to look into why plain READ(10) commands stall with
this drive under UAS, I can capture a usbmon trace.

Thanks,
Hafidh
