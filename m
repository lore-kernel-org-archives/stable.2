Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.191
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425299;
	b=lBxS0VhnMt6pKTzgrAUKpI06YEvC8tCoVd0cxYVSH/NGJQKER1aM1ClnOzXWYFt4FUvG
	 EbSYpj4aIgWdmcCfOAFeQmf8uEv/rEFpZiGe18139Cn2ITiX69a1veUmk5jIGmThoS0ZU
	 ZOtCAWDm519JpB204qvEW6lFRMxcpuqLQ31Bv7eFDobULexrpgv8R+HD+X0NsSljy4K/G
	 j+vlkVl8I/Hbc9kLvhOOuxvHM/L/IPYmjI0OOKAayAgwxX/kgDy5aDH1w7zpoVDVQfNII
	 WMCSYlaPaDk0Mq+qx7uY/HagbopMuGuq/lEjBsPO22cRAoEvZWmpWNcaYJe8PFWAxlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425299;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xKBM2KgGE6f4XyBKbEknfPSJ5/xkH7/nAL27Y7eZROI=;
	b=C7wJSScMrSaSRmUtbDzdI6fhD1TyS2eqh8EPdrU7DWPJm7jDfPB5v0xrYg4WnFQvbfyW
	 BmphjL6xrmrRPZTsoEleQMsPk7QYJh0oweUVvIZm6y0QTemxpEiZDwrFz5OjQ1I/Qyh7N
	 fUzqxJ6OE6LYtrH+NuHYYyOOegYUxzmtkChKXyKecExU1AE5bsv2DKpxdqbJNdHRqZlF0
	 i2SiprkDyWSyN1wOHEy/ONDfWwWlfuHin8fjnlT4ENQB7EU+fcn+Eix8XeBvt+Xd3BhYb
	 FyObmjeeJJMY1HXxvq3GvBjmod7nUEu7YJHUB5kLPE+Pb0H0OJLnLEzzZLYRy2FijgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=tJy9KcYN;
	arc=none smtp.remote-ip=203.205.221.191
Received: from out203-205-221-191.mail.qq.com (out203-205-221-191.mail.qq.com [203.205.221.191])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A02606A329;
	Wed, 16 Dec 2026 12:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00A02606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=tJy9KcYN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797425287; bh=xKBM2KgGE6f4XyBKbEknfPSJ5/xkH7/nAL27Y7eZROI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tJy9KcYNtNSFrM+XfQu0zSt/H8nBCnXyp/e9xvxzJjVh5CsBnXaYGrq2B5yYnZwXD
	 ZfhGzBm7iQJH5FQovUw7SetkVdgyVIsy1nGLGkdm26tTzimUGaqv5ShWzpGO6/yi8V
	 F+rIpbO8RpoVc1Lhz317Lw5+qNUcy3ql7vM0NhFs=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id BF992EC4; Wed, 16 Dec 2026 20:47:57 +0800
X-QQ-mid: xmsmtpt1797425277tmynyl6jx
Message-ID: <tencent_EBBAB7EA3A557808D5C3CBA1FDB56C9E460A@qq.com>
X-QQ-XMAILINFO: N713tC6a8Mgm6cPxdhTa+gHXLybM9Qtoz+KSIdxlZwMzB6DZ4L0v3rDcVsmTSh
	 xi4LR2QvAY4hjavevWGZ5eAqrt62pW64eie6dpbuX24J8tthGfqNTEQ5rTWdWppl5uCLT/G5JL06
	 Avw5aPmLeSXbvJzJlOJc+ISX0r9WR7U16BprtTP1zUcDDAz49j9dO6Fcu12EjvDOcbq5eaG/StMx
	 r3YapZkWYqweAwSRxdOv9mcS/7dhMKVhcp7GCEox4992BJ0hfoUDZJj3Wfx2D9Kf2s7dfYyP5/ma
	 sLrfdUyPiHUctmPgcbZZF0AGSvgtJLROuHNzd+J/ImXcsXlLrJVKUxlY1bxwdEbSDTPKnpf7UiWk
	 QxFelbZPWJjjG6a13j+AFGyPe/dgi5FsgX5wPDjNQEih/jiO9HochWJfbi4LelOtYhD0ImruB9Pf
	 IWFiTAEKjI0hic/yU5BxkxD2WpkZCYtjX1x+upiGPZM95FgQciJRUF1rJkSiAZcwPNtugwnC3Eah
	 dTPkUMmO/D5MMfz1IJ4llyPwgNSC2U1P3bcBhjI36OknuNVlz49nZuUa2j5joirFIYtyuugMpWbu
	 eD3/Y4JRlSUWxfHDDQY+cg2cKygs8GDb5158OIrqoJ7z0cipmqh560JqAY6nkMEyw32YFki4uxOP
	 Q5LaNtKDJL5p6ohIlj78PYjEuZnIl0FmlBGlP1QjexNnTkgahLa5B9a4x8dLfWcNBtMDeg6ji8PR
	 v4R2AGJuVzwyWElu7zROmekxNRfGSmaxR/8LW7d/w6umUC/MtbEoqQddjWbPd7+FQPqSl/sMCT3G
	 suEbGNHF3qDtr+vN9fl+QF+zgnumdKsYrLXKOjEqsrftH53+CEWcksvnrxLRUyAu0cfTQUoSgUWj
	 e48a/+0wgXhY4SB5ThBixZV3uWHrSgFQuZE1yweQ4huKtwhDcc1YD5MvkOQJzQNnXHRdGw8h1z0y
	 7J2VmlI5oqFKkc0IezuXPlJ01PV3IvzJtOE5Ty34h6fXVnKlFH8hBlYDQn7RVsGgM3iLCSZl9Ou3
	 2S84t+DuU+/rfSblrBMbXqVyZYHRyUDxZ/vCgtSNG+cn03mPRMwmnH4VPn99M=
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Jingyi Sun <1045704958@qq.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	linux-pwm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] pwm: bcm-iproc: avoid 32-bit overflow when computing prescale factor
Date: Wed, 16 Dec 2026 20:47:56 +0800
X-OQ-MSGID: <20261216124756.1110-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213041123.29782-1-1045704958@qq.com>
References: <20261213041123.29782-1-1045704958@qq.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Uwe,

Thanks for the review!

To be completely transparent: this was found by a cross-architecture
static analyzer we are developing for 32-bit vs 64-bit integer width
issues, followed by manual code inspection. I don't have access to
Broadcom iProc hardware to test larger changes to iproc_pwmc_apply().

Given that, I agree it's safer not to touch the other overflow/refactor
items without hardware to test. Please feel free to apply this minimal
fix and track the remaining issues on your todo list.

Best regards,
Jingyi

