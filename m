Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493618;
	b=fpG5jHs5fsD6YI/YhPqmfVEhZRz+Vlh+0+FsSiN2wXNgjkIGfYd3vsh5rLL9pQSjFFSj
	 ribSlooji2E8G2XVYjLyg4VE7p+FX/E6F9zGBTY4946jtpzkOR3LuE+7K82nr0eeqfuAM
	 ANs09I7bCzUyw2JbBtW0yzyjaU9KPVjZnKAi9FYkZF1BS373+Erry3/yBJb/xotaY1beU
	 f/GlN+4u04YEP5RIrc2FPS9hDlA1VTydRxyGrpn6vn4s4J7aEmv9CIshGKfQ9oMWYni2I
	 JkdMUUIGkwOOHMyboaP80ah/ic5VyBI8C225Y7pwrzgaKi2gRuWYvD8L+8PH+O5WF+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493618;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=OEhiU1aXLo8HXaMtx5uw6T5SUVbuVnXoMwOPlMynkLk=;
	b=qLWiWQvPRJtlo70UDqSkOqPAaO9OoNp9TnzzVAdWsb0v3kfmuNfO7nrvggCXId2b9nIp
	 NbPBYzzts2MnRon6Y/U9W57DItKK2hCEUTVMcXCFDT0UzVJ6qneDe6di7l43CDEqfdJAU
	 yzBIpcD7YBVVp+x1mhdCW3eXmU6uMKPwxDuCcmWq8yR6ulW5a2YsRc/tnX98vJDaWXxd3
	 eNiK1yigH5NCe3sUSydgRjJgJG/JRPQzkO8dOIcGaFmS5pNh516bI5SJ1WhnRkvh6n4pZ
	 3NGP4nxJMZVbxEwk4FZdYQ0oqejnAhPQswOjGjpBxIJebwvNUDAN89DAwcw/21L8nHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=UchhWip8;
	arc=none smtp.remote-ip=54.204.34.130
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E4D9606A32C;
	Thu, 17 Dec 2026 07:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E4D9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=UchhWip8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1797493524;
	bh=OEhiU1aXLo8HXaMtx5uw6T5SUVbuVnXoMwOPlMynkLk=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=UchhWip8GUPEOz3K6KAKQVE/kTEnhPI9hCKcwPgIhmtsMWvRD9bsL0m30u/i/7S4M
	 O0o7mvHfS26K1BBapi7y/3vD9DY6A5NeT0vUKs6dYAwA0VMmTciyc6OMe/58ij4PfB
	 O66tDZC6eAEtTuNQD4SrRK+C4K98jozTaVrGWBsI=
X-QQ-mid: esmtpsz17t1797493518t7bc7f0db
X-QQ-Originating-IP: kQB/31gS7EIxL3Qx33WM8Q04lAzPp4dFnMVol9/kLIk=
Received: from localhost.localdomain ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 17 Dec 2026 15:45:07 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 2332037447474935088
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
Subject: Re: [PATCH 6.18 000/986] 6.18.69-rc1 review
Date: Thu, 17 Dec 2026 15:45:00 +0800
Message-ID: <23423DA96AC1748A+20261217074500.3743874-1-guanwentao@uniontech.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
X-QQ-XMAILINFO: NNHaSqFB0TH+80uyo0D6rQ+ueqjLqaxkxvg1l0wInEsmAIv4o9RQY6Z/
	jvT0CP/y4fD3s36H1MriUVKnLIOFsh87YnKCRw6QVoGi98VcIkyNh96jyMytnSgfGK2n2fC
	KMxQRV8v7T+J4O7JLR579lNQ99mZfS6dN0SoOz7BcsAXAI6mRaKDF6EV949YH/yaffIupSN
	BWAFVxnU9v5QglTUVEbzD5a1NSzxKOPRPP+0v6QVNrIAc6O3ZGBuSK9hW8Gn46FgFdiNkR2
	facr8WBitIzcfaVkhmwhsijr13KMU0RA4XPEglWh2eqe141C3X+MO/V+PAMFSKyR3Ndx+F6
	1LPJgnbKNR35vafkg7jD4in23amjKBP1Z3GXc/XmuxWDBt8ud4RuOyKA1ldwraMqVQbhppZ
	vIHDm2j1pXuwyYBaSdO/bUSDysaA1lAtdn1hVAICT9CLt2EXQeXEoI85yUJynSpUYzL9idG
	nIo/nYAtq1yNDYtr0HvmlioNiIi/apSdMUb/rlJwcSnzt6u6H9PwiacxW+aBUDmB/fTftbC
	wtP1DH2tqZgh08qM+CeuCHuwXCivRckls0VJNiI3n5IqfspUso2JXF+XcOZICvdU2QZvo6N
	iff2S03SkDLR01JMzyUbwVGekTEO3R81RvMKC+a4xFkVJwY6cQ2h3z6yj+AQNNN5RQ/SFX1
	B5c+lrsjLXv2o+lcqerIRPQtDY5U3PMu417h8LWLHVWhMIX3JAJmQHZhFjfpUGRsKVGmuK2
	VJ0unn6kO0WTRe7Td1Mhkn5bOJVzx5bHsQfudYcMSjz4cwblI6NgHVpt5GbTNdxcYVZ86bC
	F1OVMg+SMLeR0huixr13bH1gGrWJMeyRXgl4MvUfEC6+xFRxuBSnuutJRrdP4Oi+l5Pv8eo
	eFm6TIVEcxeQsC09xvgJhMUERZUp/eYqJdrd4WwIndaj4vD5fen/tNmj23o9RaipSbEDbxN
	YdyFeI8gUoxgfP2E+nhQx2ER+U/b4SUhKpU4iskaBnDU7h6mYMOHEaH0petUd40rtK7pIAt
	GhLwjmmhqfZ7bKPxm3dqJHhd8aeczi0ZqIglDlhq7iYGFB4xoJQdRghsSuckVde8MvKpSMj
	h3oltOQD6OVWq3OLwqN00hQbB9bYUGkSQ6XkAcbeLo+z4xMkY+VVOM=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0

Build tested in our x86,arm64,loongarch,riscv config successfully without error.

Tested-by: Wentao Guan <guanwentao@uniontech.com>

Best Regards
Wentao Guan

Log:
Linux version 6.18.69-rc1-gbf93d52fcb62 (guanwentao@uos-PC) (aarch64-linux-gnu-gcc-12 (Deepin 12.3.0-17deepin8) 12.3.0, GNU ld (GNU Binutils for Deepin) 2.41) #2 SMP PREEMPT_DYNAMIC Thu Dec 17 14:53:19 CST 2026
Linux version 6.18.69-rc1-gbf93d52fcb62 (guanwentao@uos-PC) (loongarch64-linux-gnu-gcc-12 (Deepin 12.3.0-17deepin8) 12.3.0, GNU ld (GNU Binutils for Deepin) 2.41) #3 SMP PREEMPT_DYNAMIC Thu Dec 17 15:11:17 CST 2026
Linux version 6.18.69-rc1+ (guanwentao@uos-PC) (riscv64-linux-gnu-gcc-12 (Deepin 12.3.0-17deepin8) 12.3.0, GNU ld (GNU Binutils for Deepin) 2.41) #4 SMP PREEMPT Thu Dec 17 15:28:56 CST 2026
Linux version 6.18.69-rc1-gbf93d52fcb62 (guanwentao@uos-PC) (gcc (Deepin 12.3.0-17deepin18) 12.3.0, GNU ld (GNU Binutils for Deepin) 2.41) #1 SMP PREEMPT_DYNAMIC Thu Dec 17 14:32:39 CST 2026


