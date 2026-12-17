Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486952;
	b=qh0gGcLkCnE9/PgTLguZ3saFsKimmjoxXgdB82qW3p7cge2bExiCBUGcGW90dW1XioBg
	 rEXW0iiv3nprRaOX+JAuDVtKLGl7pbRsA3CeqQKtZ1YmEXn7Hdiek2ZRLcBj8RcaGmPbV
	 HMx7qWx896MUarC62r8vjWiMa1NUqrJFRFO/avved2bJ02UNxcCN/90Yz9aDXGnqxnmbo
	 qwwWx5iq0doVX5TG3cD0WKWza3v2pQRTLHabx99z34cBZeluGxFAJxm4vgwBztku+XlKj
	 h3MXtg3X1xvZMjKSzunsdxDWYle28zrrCt+zoFmj93Knp9xPo7mxS2Kb+6ki416v7yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486952;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=6b5NSOlZtHv0uJUNFt8Qxh7LswQ4gQu1KR8en3tjEvE=;
	b=drDIOxO8FDXF9L4mQYUUvFmw5W10H6lNdRfK1Fzi5NFBXgDifQmXcAMZ3AmCj+ZKFE87
	 zu8FZPuzkW+yRuMj1qWoMSY9zY/ONtSPyO+gBqczaKZgllA9eL9DHIes195lA+mwcZ7aK
	 scDPTF7UaMPfRGXsSJiax1zLjmvGXhHSFk5/tnDW4AcbuEvKE/X4O1voMdOmrojQHFpjL
	 zSF8I/HGY8Eb9MJDrvORSIHfb7lcuGwGcPHdX8NJHELuVYE2FkmYLM89Y18BlOcDGsIxk
	 DPrtXVG4k/rJSN8JONIHruCOC1KvhyM39kcW78GamUaXJABJkQYHoUPwL0DFf0/u7hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=hMYUm+YZ;
	arc=none smtp.remote-ip=54.204.34.130
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB05F606A31D;
	Thu, 17 Dec 2026 05:55:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB05F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=hMYUm+YZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1797486848;
	bh=6b5NSOlZtHv0uJUNFt8Qxh7LswQ4gQu1KR8en3tjEvE=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=hMYUm+YZhOFq2zLTmJNGBun4ZvvLPWJiX+t5kGzz3CKVRn5DiGdl8s+jED3RYZgZp
	 Ig9n4LItbPTMvgLe64KBMh4JxEAWjaJo5TYJW7xtM6bbNSdtcAszBU3EUcTsjpz6Cw
	 Pa2JzjMRZ83Y7VrcEVc2eSgGdpRO59O0PvrBCAF4=
X-QQ-mid: esmtpsz18t1797486842t82fc6437
X-QQ-Originating-IP: NRqk9hhzGt5pQsQ+YXyuK/C7omadCW6LPoNBvpF0aG0=
Received: from localhost.localdomain ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 17 Dec 2026 13:53:50 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 11620336392771302258
EX-QQ-RecipientCnt: 21
From: Wentao Guan <guanwentao@uniontech.com>
To: gregkh@linuxfoundation.org
Cc: achill@achill.org,
	akpm@linux-foundation.org,
	broonie@kernel.org,
	conor@kernel.org,
	f.fainelli@gmail.com,
	hargar@microsoft.com,
	jonathanh@nvidia.com,
	linux-kernel@vger.kernel.org,
	linux@roeck-us.net,
	lkft-triage@lists.linaro.org,
	patches@kernelci.org,
	patches@lists.linux.dev,
	pavel@nabladev.com,
	rwarsow@gmx.de,
	shuah@kernel.org,
	sr@sladewatkins.com,
	stable@vger.kernel.org,
	sudipm.mukherjee@gmail.com,
	torvalds@linux-foundation.org,
	Wentao Guan <guanwentao@uniontech.com>
Subject: Re: [PATCH 6.6 000/631] 6.6.166-rc1 review
Date: Thu, 17 Dec 2026 13:53:43 +0800
Message-ID: <F1D1C2A68A6C7F4D+20261217055344.3723555-1-guanwentao@uniontech.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: MgQY1K25Ph0mAZkGAUm+zGjgRD6VCAE+ot11ZGSG+Q1b21C5UeQvdnoH
	ib6UyawuAnl53oBvy7hDiiIDEFYV1uQTPz3yOIOXU8ZONFXMOycdDJwQ5YTfpYxIOOItj19
	oehBbD4muXtHfpM27x0aSAnLPFCiWqXw7LInUAL5fFSETdmUA1S+lt3oPheRqKn2f1XiETy
	Q9No6xkMeGi7sTesO4wfOm8pA/aE+uhTxhAX16CxL9kZSbzarnGhRxGtLSEUmH8ClEDqjs5
	ItpYu9ID7u2NbxwIlXaeFORc6SFLFQ1CFVQz3qxyiHPdBfk/fCqz9M/RlS09rPnzK6JI1qr
	Wia8tBtNMHEjhg7EIWnuXIPCPqPAwxDUbR+YgCFEMU968R5NbrRVDDhvkXVwj4W3Sz3C0m6
	fPlmDlgKD5XssM8oXauQVjAcUkIBcD67c2dDbiwa6Kr1LcMgapkiaJnNTsP/x7+TevmXrjU
	SqsmONE8l91keMEVJkwHbLPTBz/EUlBmRUzQ0j1ZxPoEDXGeKezwENbspjkP/a+VOLmMfYw
	K8ZVRhevfjUzF3+JH0eBl+AVY3nX57BdS24IYRb4gr2B3D4bCSLyuIlT+3oR3cU1OjraRKS
	1FJPEDC15HsGXx/o8gHB7WP067DrMXF9oMaHKzUVz3ib9B/zAEeEodDwZKaHGecqAYnWQk5
	PMYgSDgi1Xm5RyDySK7DoDrAsfTWHjKV4gDl11N2XIGBx23esQt4uo6j/oDR/5xBx7UNo+E
	G14CqcW6HztN8S1Jt3dz5i+H8mbla89CIR+Ck3PEY3p1N4CSIcsTC+qYRglWmOICjES+nLk
	7hCY8+IQWcsgN8STUkoCsP+3L53Cf8CHjbcNG2Bb1LNEDUD/jMyDY6/afpLxw01QOzftOqK
	xViXK2iGuYmZ4RjLvy2LonaP8wh0Qm7atAeuSbmFXs8PntGsqlCiPI+lrYRrl2vksOrL5Rv
	7OMEt0Tu9M7QGi4JdmmNbksnGW3LynMNqISfLa0//hr78dHMw2s0EAoBNk9EOlTKwqR1WBF
	fCjBIocVBb3b6OtPI/cT4mTqCxb073rWEtJbrECw==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-RECHKSPAM: 0

Build tested in our x86,arm64,loongarch,riscv config successfully without error.

Tested-by: Wentao Guan <guanwentao@uniontech.com>

Best Regards
Wentao Guan

Log:
Linux version 6.6.166-rc1-arm64-desktop-hwe-g1f6a4a8ff926 (guanwentao@uos-PC) (aarch64-linux-gnu-gcc-12 (Deepin 12.3.0-17deepin8) 12.3.0, GNU ld (GNU Binutils for Deepin) 2.41) #2 SMP PREEMPT Thu Dec 17 01:16:58 CST 2026
Linux version 6.6.166-rc1-loong64-desktop-hwe-g1f6a4a8ff926 (guanwentao@uos-PC) (loongarch64-linux-gnu-gcc-12 (Deepin 12.3.0-17deepin8) 12.3.0, GNU ld (GNU Binutils for Deepin) 2.41) #3 SMP PREEMPT Thu Dec 17 01:33:24 CST 2026
Linux version 6.6.166-rc1-riscv64-desktop-hwe+ (guanwentao@uos-PC) (riscv64-linux-gnu-gcc-12 (Deepin 12.3.0-17deepin8) 12.3.0, GNU ld (GNU Binutils for Deepin) 2.41) #4 SMP Thu Dec 17 01:50:17 CST 2026
Linux version 6.6.166-rc1-amd64-desktop-hwe-g1f6a4a8ff926 (guanwentao@uos-PC) (gcc (Deepin 12.3.0-17deepin18) 12.3.0, GNU ld (GNU Binutils for Deepin) 2.41) #1 SMP PREEMPT_DYNAMIC Thu Dec 17 00:58:47 CST 2026

