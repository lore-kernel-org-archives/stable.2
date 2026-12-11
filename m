Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010077;
	b=b+aX81VoW6CtVfvCBBUqm+mAggtnAPZ7KExKVroe6uY+a3rOhLJLVpKbnzs76j1dKAOd
	 0M81IwexhlwuTYvloS19XIvjJNfe1yLoRmKXTNGlnixaoMZWV3VTDmAxQIig0c2uJK/jc
	 +lahKwV+RPWZD0544kkMQFyw+04v1Xawmk1kHr13o60QT1dPkLV/YhV+Ztr2KB/prs5zk
	 BUkCW4YNpmQRojhe8avEl/QXRm9BNnmVDIpotfzIWXMK+IEo8HuGg1hD8pvvZc+4tsURg
	 N7qZgQRbPChg7YzTEIUlb00NaOov+rF2Byp7n+0VjIoY1B+at+bDKx+sJIYmkgwJWiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010077;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=S/kvSQrwOAj4EBUVUSf+zyT908G0lgyb3XECalqJ/rk=;
	b=2HCwEOiwc5E2/Q/YzoncP0s6wjM7pUOReAhdCIIiu8M3L9X89WiSo3L2v/g2ScM4OVIe
	 V7Kx76r5Qgiw8+NCzRfcrGSxx/AlFGAFwoqwXSYLz1PyOA1+aBvGLiY6zxD+w6/sVChQk
	 DAASzZNP4Qu7+pVrkvEBxm7T39wfl4XudbmY2B7lEBoj48XNqReurxJd84ZQFuhSUoYhs
	 R5r+kIBu30vyXYMs3MyTPG88kTRqwnumNcM7nnI4UI80u//gHVuVQ54kEMalvIV54GoKe
	 kcqsfORI/2MAL6Hfbehe2DLEPdL863N5vys/1AEFq7CxZkzJXd+xRmmxZz84WEbNE3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=Jhh80cGy;
	arc=none smtp.remote-ip=54.254.200.92
Received: from smtpbgsg1.qq.com (smtpbgsg1.qq.com [54.254.200.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF54606A31D;
	Fri, 11 Dec 2026 17:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DF54606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=Jhh80cGy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1797010013;
	bh=S/kvSQrwOAj4EBUVUSf+zyT908G0lgyb3XECalqJ/rk=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=Jhh80cGywcLmcDZabbiaPpQeQytXxkJfF1KdfgAdR+7KWguBoka/HtDYilDswOUXh
	 /Nf+PEv/nRkor6Y1xdAH48HnBb0rQM7Td3EBiLTTnrXpndQKjFz5Mra6A8Qg+v7cxn
	 cAlRL6NxxfXhk8YZReIcBgXJIObMFhvZCKVOGUVQ=
X-QQ-mid: esmtpgz11t1797010007tdebb4917
X-QQ-Originating-IP: 5PbKht9tD+lnqQlLB8rwF85S4EmB1xzRGZldkZAurRY=
Received: from localhost.localdomain ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 12 Dec 2026 01:26:31 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 16424782326033488967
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
Subject: Re: [PATCH 6.18 000/583] 6.18.68-rc2 review
Date: Sat, 12 Dec 2026 01:26:23 +0800
Message-ID: <535A10E915C1AEDB+20261211172623.268245-1-guanwentao@uniontech.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211105211.123655142@linuxfoundation.org>
References: <20261211105211.123655142@linuxfoundation.org>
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
Feedback-ID: esmtpgz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: M9JuRt4Rc2r2iMBFDGUgVDXQYtptz8DBhPla6GUlZD+TvUU64FWHnvy1
	KANDOZqFRFQmEbEegMwXegYenCx3Th6uOfP/uTjbnvCCvPcQK8tc7v6e+Zu7wta3gAJG+oV
	OdPpXUEVGrdAKpX2SF77ieWgXHS6EiZEuMFqruaKhOm4ZIiWZDcvsdzZh1oAWaO4YDV5O5p
	LYcNrIbo+0RAjce8cMR0XHOZTNv8bIxD/X0TfzW2Bt+FuxfJ1mQRy/P+KQ0dbZTQPfq93IB
	B3sK42SbsuFDmwTkt0ghTvwwwUsSVI5gLjnH5AhWjeXUYAMxjYu3/Ap4eUoEC7VowgBs2Ni
	/z/wCQqkx0h/RjTpBtexJo8elYgqSz5d/KmWrCCk82sF9klxPepnjsbge+dXz6/rVAnws0F
	iLDydr6sKbwU/c8KYT1o2PUvtqoDNLRcnX2qm1JN/aVXFFwRj2drpEBOEUSzM7RrayYutTA
	cAPPnb7WJpUUSKIuBxVfL3qHlfE8hGVsp/3OmIYGfiGmxUdv1hpP0T6mjcyX9xEU1HU36ys
	jU2XB8kvE4yhZYy5/YkONHOfYh1BLNyMOoSslC4xuYZDuiXbxNxk3cMwvTruwWoDXoWNH9V
	p3DSl2fhjues9iqlnAVOfIAM93nUX1G7UTXERN3vQLzQNQFu2S9yfpjEsPDNJUTnes86gdO
	RFJKTrNrUJl/3Kd6KpghHC+3cPL98JR3V2uNg3LYlFzgmhNi9R7vZYhUJtkEi+lALDxNH/F
	cCQdyvjcpXytekJanifVCbLMtw4rAu6WUu9vaqfjl889Yl4q9LiY1Yl5Bof+oD7y92GYvLn
	jhFp2fshgszeYaGX8ceLWfgQTBmeRjkApNdLENslC0zmw8tlXzvHeTXXg0gqjV5H3HtzC8+
	UfcdbIKrUhx94wjdEN1p9+wFq88et32q0+psDz16Hk1ucekWnM9q7UI9ywvWNhx8PrqIeEy
	hrVCuWtZk/B8zQ/VrakyI6eexG3V8DxnHibza9Yonhv54bGRwtooOYD2o2dAAe7U1zyfOEG
	wqQCEHfrWU5+qlROudYwqakLwz+BgMpbzWd1A1UXBiRqvspzwSXo7X+DO/wKMfqk11j1MfZ
	UY0yPJGmdc2GmX1cTH4mOyyOyBuqjFC0QpeWUEfD0VYcade/pxR9VM=
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-RECHKSPAM: 0

Build tested in our x86,arm64,loongarch,riscv config successfully without error.

Tested-by: Wentao Guan <guanwentao@uniontech.com>

Best Regards
Wentao Guan

Log:
Linux version 6.18.68-rc2-g7493f3943d0d (guanwentao@uos-PC) (aarch64-linux-gnu-gcc-12 (Deepin 12.3.0-17deepin8) 12.3.0, GNU ld (GNU Binutils for Deepin) 2.41) #2 SMP PREEMPT_DYNAMIC Fri Dec 11 23:45:14 CST 2026
Linux version 6.18.68-rc2-g7493f3943d0d (guanwentao@uos-PC) (loongarch64-linux-gnu-gcc-12 (Deepin 12.3.0-17deepin8) 12.3.0, GNU ld (GNU Binutils for Deepin) 2.41) #3 SMP PREEMPT_DYNAMIC Sat Dec 12 00:02:51 CST 2026
Linux version 6.18.68-rc2+ (guanwentao@uos-PC) (riscv64-linux-gnu-gcc-12 (Deepin 12.3.0-17deepin8) 12.3.0, GNU ld (GNU Binutils for Deepin) 2.41) #4 SMP PREEMPT Sat Dec 12 00:20:08 CST 2026
Linux version 6.18.68-rc2-g7493f3943d0d (guanwentao@uos-PC) (gcc (Deepin 12.3.0-17deepin18) 12.3.0, GNU ld (GNU Binutils for Deepin) 2.41) #1 SMP PREEMPT_DYNAMIC Fri Dec 11 23:24:25 CST 2026
