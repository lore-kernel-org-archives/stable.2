Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.157.154.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797643102;
	b=uNPKOK/z5Ew1iGt9HC71N817orkiYxt41vpcW9zGyTCpcvAj8vrTOKFqOWOjSxB+YiII
	 ZcUma8RBoXm4gVC7tfavvV+kCwcFwIkFGk6fTaLvfu4cQztsTcHJ3Sg8ZW8Dj7YqlU7Lp
	 UDhMgwaVBaVJ3+9E2+TM5gd0dE+HHy8qpyZ7IFLT2gQbZdCHTlvP9gFz5o2wDpg5VNOBK
	 G4Suav76QFPi8fJI2TITpiZ/ho2Hx8KfDWnF8rIkvhMObG86stPInzy055PpkuH0jaYCR
	 oeAEAdylHVT+Vp0UB6f4HjHXa/xy5jQCrfaxNgsfWPPvmrwhP8ASxFZX7wGHm8a5J6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797643102;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=SXMsAHIZNw92phHj/8V129x7dF0t2w/rJo189NdiazA=;
	b=0fjS4i83KUVVotCMgMdxtbEhYWYRaRUY93JWcCgmGHY51NgaBzAWFkc3PLyMWJiRdBm+
	 8/dSjEm28HlYyrALEXVkmDGaspF9AN2Z40fKYrWkDkmbmoPCGuGEhY04fVd3C+Ux4NbjE
	 /DQv1gOLK6svFhejXhjdWmPstEZus2Mic3rMdm57qc8Myh1sfQvZQF1wntbtSOGhxTmp4
	 B76Mh5PxAXgCIjjnT/EjdPWotEuOOEJmR05o27TW6XUUBfcCMzGAFpe/2O2Jc6aGLSYCi
	 1qsjlr93sI/A6DUSWxAYq55pF8cnNQZBsyUC6WMsSF2pH8Jt2RU2SxwFTUWdkaVboxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cdrolet.dev;
	spf=pass smtp.mailfrom=cdrolet.dev;
	dkim=pass header.d=cdrolet.dev header.i=@cdrolet.dev header.a=rsa-sha256 header.s=default header.b=mLEgVN54;
	arc=none smtp.remote-ip=216.157.154.161
Received: from opentek01.opentek.ca (opentek01.opentek.ca [216.157.154.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD330606A32D;
	Sat, 19 Dec 2026 01:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD330606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cdrolet.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cdrolet.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cdrolet.dev header.i=@cdrolet.dev header.a=rsa-sha256 header.s=default header.b=mLEgVN54
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cdrolet.dev;
	s=default; t=1797643094;
	bh=SXMsAHIZNw92phHj/8V129x7dF0t2w/rJo189NdiazA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=mLEgVN54nimWfYCD6rv5gXFtQRbcMsz21KXiKtHmbrtn+o2wWz2Qjt2eN+hfaT/ES
	 OPwHYr45+eg6+XzRTSceh4/UX81YYJX4gOeEjMTRc3gSw2D8Nz18VGoJ1J59IDPnGk
	 dOUdjovECxTTTMoVdY8/4pYKoRfal5ZciPPT5SY0yB9XDJ3pxEj+rAHxbYMZ/dpJ9Q
	 D7HzyHQfPSo+JQSxjXxGZQMzSNj3RqkbSGoCTzWayXXFS4EWuAl40EmnypAfncVJZK
	 t133VKVSMjK2HERv9WdM8MDO/L7sEd7HPbJ2qjVYpuwOK2V/J82pLDC9v2MkfSVDxS
	 WoL/JHA5FaWqw==
Received: from localhost (unknown [142.170.219.32])
	by opentek01.opentek.ca (Typewire) with ESMTPSA id C123B16A1167;
	Sat, 19 Dec 2026 01:18:13 +0000 (UTC)
From: Charles Drolet <linux@cdrolet.dev>
To: johannes.goede@oss.qualcomm.com
Cc: b.danias@tutamail.com,
	laurent.pinchart@ideasonboard.com,
	linux-media@vger.kernel.org,
	linux@cdrolet.dev,
	sakari.ailus@linux.intel.com,
	stable@vger.kernel.org
Subject: Re: [PATCH 3/5] media: ov8856: Define system suspend and resume pm-ops
Date: Fri, 18 Dec 2026 20:17:41 -0500
Message-ID: <20261219011741.8790-1-linux@cdrolet.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216213611.417299-4-johannes.goede@oss.qualcomm.com>
References: <20261216213611.417299-4-johannes.goede@oss.qualcomm.com>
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
X-Scanned-By: Typewire on 127.0.1.1

Hi,

I did test the same change here:
https://lore.kernel.org/all/20261106015328.11301-1-linux@cdrolet.dev/

I have now tested it on linux-media/next on the latest commit:
fe39b5f05004 ("media: rcar-fcp: Request the shared reset control")

It still fixes the issue.

Tested-by: Charles Drolet <linux@cdrolet.dev>
