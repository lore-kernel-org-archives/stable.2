Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901870;
	b=SyIT7SOplL/O4z6IgSnHFgcHJjb43vCGjGu9q7+t4U2yW/+Gwee05hdSVYpSlmvA5aKN
	 5bUkDYdORrG13OEbWR80kghPo/FbGLY4kYNiIHTwpNEYVIFtQ8p4k+v9fECZnEv3gLCpo
	 FQGNsfs5mjMRnnCuJW6p/RI+HKAUDXqOytAYK2WRaihN7Hw93riireF4CGZ1yrtm8rB+Z
	 yU6xRZHxJUelImRIapTOb3vfJauj3MJQlS3rYHmc2ZF83BExt78HdITPyu5mzaT/mdG6H
	 7O1NcT4mZ3lYAFFq6aFLHTRADi3rsl1/4t/gImDao3B2KbHKlFxXmTSoyZD0aRzRJig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901870;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U7KwchTsmN8vbPtk6FJO5WqoGeHzSLitN6iPsiTrDjc=;
	b=OiFUoor5t53w8ho5W0SZ0HLCEXzqGRrXJZHbcP/al4eQj9xE0ObBa/ue+eVz6a1y543z
	 Jy8TzL/sKDrwfFHnE4DPOH2N2gPyLqQJNF2X0XoasdivT1m7gXcXJFnWBTXn98pnH/PWn
	 a75RLcyiYlBSTwubQByOKXcVV2ZOf0twPaeK8ZkXuHSKFJjmjMZF5Sp6dHa5H30Xo/EG1
	 nOaqLKGMnyOt7sFx63+4jv5NrbH+XxgTiAkkL0DT0mkCieo0FjJXjRl3b/iaTIBva1slo
	 8XVWmniGostJEJnpoMktfwnhHXkjBvatIKC1yCFaUfsXRwo9nZGEAQ2BfNATdrh0fFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=BAE790UV;
	arc=none smtp.remote-ip=203.205.221.173
Received: from out203-205-221-173.mail.qq.com (out203-205-221-173.mail.qq.com [203.205.221.173])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C7C606A31A;
	Thu, 10 Dec 2026 11:24:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1C7C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=BAE790UV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796901866; bh=U7KwchTsmN8vbPtk6FJO5WqoGeHzSLitN6iPsiTrDjc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BAE790UVBc3QPfZByD2Va/ZNeP+5pFapO+SzdhAbjIdDOaI1bsk/+GVvr91CUdM2R
	 3pDsSHo2daZEfe+oelF3pC+P0EzGi5aJ2kAl5PMwEpqa9AUStdTyAWi3BGLOyIdmsB
	 GqBjXRlMG3WlEEC6mLqzrpRrT5RAXiax1uBK2al4=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 61184ED1; Thu, 10 Dec 2026 19:24:17 +0800
X-QQ-mid: xmsmtpt1796901857tpmy5hh0k
Message-ID: <tencent_1ADCB575312AB284DCE0E3D0FC5A624F4309@qq.com>
X-QQ-XMAILINFO: MllZffuBkEb5tU7izyEjsvLUrDVgTJDTW13dLAMq+LTnKeM83q/AbteGdaw5AX
	 0GySKrvfRbFKK8wncwEMebYV1QKkhtLlXSTIZIF+VM1tbbgR+gIeN60NuhkvycCMFGxXj4mWP3K7
	 pzEwBv8x2t53laxcFV5Oc5AI5i/yWNUVjxVwl6QGeQwypjHVFBqIPoGmVCM8z3F2slQnP0JGT7V5
	 /NH2zRpugGgQkzJwpWoviKA86dx/EEUy5RMQLlAm3AXcyZZHs/yAlHb3W5VzDA/xnhqzp7J4ISm3
	 MM1FGsm+jKSjqtCsvRTHwho6M5NI4rRZq8O7pEtkp4gDFk913Q8JhZeGyK0HMUa1hOf1FIOy2ZI+
	 QkWGKO5Jb7YQ4/FR0ixf3ke5L+CiK2h3cwc2DWISrq5yeIFAFiPMj7ibapQv/k/loRJdMzeepkDs
	 8L0YMRKuuUHCstG1DVx37Nu4W70GobyzGFt5UMbyHoGwukxKjH98RQ0czy9Mf95ZP7vrEjC8dx3O
	 2Gwo1bqMHBagwAV4qANf992m9/CNlFeDfWwfkDgGqY+4IHb9D3WNyrSsP9EQRbRPtNk3546kGMA/
	 jmcRVzq9hJ4xOaSHiW0yuElwIRNQTzZVP7ERBrlwZzYboJOLWIGCc7lgkaDDi5DgHtV0G4iJ5FFM
	 j3P7SkzbVbBQCSqC8qyaoVVIU/Rw6+u7RglXYjrrT45714GWpRs8/tDSmuHevICrEr/vtk+Bri1F
	 Bi2xqdjQ4tAiPyRz4YOv4PSU089QPDwP+UTDPJNXyGwPWl1b7RbnsFuOfDDvpaec3Mt5tS1Ecz5d
	 VMchWNHmOdsfC6iWoPZ7dCkECYqGDURN6lXmo70cSHz1igS5TsGl1qu758ejiQPiq6PeSzEpzjj+
	 Mv1iUMw/TiHu2AwTJJWYDApM7k8NZJfZrmHKPf09VM9pY8ba742e7fpiJiZaDkvmcrAyZ2jjloCy
	 xaHVqHY9/2RlvRw/X06JbfjYp+hLnBVu9MP93HlkvJRYFqEarstxyvWMuwOw/c/MYbAzaEEWvnqw
	 VEkbu6mmeK+I3gaE2/S7PH4Se1QWGXC52QUUAiadRBc/NnMqFK5GHZnANELFs=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Jingyi Sun <1045704958@qq.com>
To: David Laight <david.laight.linux@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Horatiu Vultur <horatiu.vultur@microchip.com>,
	Richard Cochran <richardcochran@gmail.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net] net: phy: micrel: avoid 32-bit truncation in lan8841_rxtstamp()
Date: Thu, 10 Dec 2026 19:24:16 +0800
X-OQ-MSGID: <20261210112416.432-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208160845.4ecfb8d9@pumpkin>
References: <20261208160845.4ecfb8d9@pumpkin>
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

Hi David,

On Tue, 8 Dec 2026 16:08:45 +0000, David Laight wrote:
> On Tue,  8 Dec 2026 20:24:43 +0800
> Jingyi Sun <1045704958@qq.com> wrote:
> > Observed on QEMU ARM32 by invoking lan8841_rxtstamp() on a PTPv2 L2
> > frame: ptp_priv->seconds = 0x100000004 with ts_header >> 30 == 1
> > produced tv_sec = 5 instead of 4294967301, and ptp_priv->seconds = 0
> > with ts_header >> 30 == 3 produced tv_sec = 4294967295 instead of -1.
>
> What date had you got the system time set to?
> I think it has to be some time after 2100 :-)
>
> Hopefully no one will be running that code at all well before then.

Good catch -- I did not hit this with a real post-2106 wall clock. This
was found by a research static analysis scan for 32-bit ~(GENMASK(...))
truncation on 64-bit values, and reproduced in QEMU ARM32 by injecting
test values into lan8841_rxtstamp().

That said, the second case does not require a post-2106 date: if the
hardware LTC is still at 0 seconds (e.g. before userspace sets the PTP
clock) and a frame arrives with ts_header >> 30 == 3, the wrap-around
adjustment subtracts 4 to ts.tv_sec == -4, and ~(GENMASK(1, 0)) clears
the upper 32 bits, turning -1 into 0xffffffff. Switching to
GENMASK_ULL(1, 0) fixes both with a one-line change.

Thanks,
Jingyi

