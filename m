Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258822;
	b=Q2wDqu/e+JJDUK8/hQVHyoFrdcA7ylGkUnsokNvlKxN3xbeADttIs1wWF59GzPvukILf
	 cIqhaezBYt1c6vj8S9T/g3hpqp6bIAXDDde1dyoqbNQ2kfktbv3a7ZKtTVypt7EtIYH2h
	 PQPwISlNxWxhiQLMQhbHdk2iMbwxq4L3DQg2Ru9kL0qqtBtTli+ty//YFG47NbyentGQj
	 POEzrnQB8RAqHQoAnT7mgAa9Xen/VOBCeFVl+e3maRhf+f93CXYdNSckYIGgPxFcD03pe
	 9Y70SoS00KQriEM7WVWFVujd8xhNdFqLuZFomCbi3tBagEDN0zH8CfufimrvXIko/gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258822;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=PnlRcUmDri/4+Pjtu0ma/yw8Yh48RawOp3FowtCAiJA=;
	b=mSp2qlawyy/aV/b7PKc+ptPBD+PuZSLlu4IzfVoMaCDnBZv7TauXs0EZbn1zEHWq0FF4
	 SlkTrGUbkQ2wTccJCLIlJyn8J/om2pKNdTimfiPgJh6v8craqp+Muq73lVL4mFybzB27v
	 MD29jsmp7gNARhBs1No4MR6H5EU/mlD/SQcA2AfqyBeFQ5/AVpzU9OvgEAstPl3BgLVsU
	 BS9tj9xHvDxA/aH5TjTQ1YwULFdMXFga30BxH9Wb741NAoQCMV7i7wsFyMi+dDIKYcJGq
	 q5K4FTJWWYGdGkNuzbTM2CtcfXk/NkdeAleUDWAcCs/msjl5Inc7vvo/yn2/Pn5QuWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=marulee.dev;
	spf=pass smtp.mailfrom=em1321796.marulee.dev;
	dkim=pass header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=GStKiVU7;
	arc=none smtp.remote-ip=158.120.83.83
Received: from a4i851.smtp2go.com (a4i851.smtp2go.com [158.120.83.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1FE7606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 14:33:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1FE7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=marulee.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1321796.marulee.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=GStKiVU7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marulee.dev;
 i=@marulee.dev; q=dns/txt; s=s1321796; t=1797258821; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=PnlRcUmDri/4+Pjtu0ma/yw8Yh48RawOp3FowtCAiJA=;
 b=GStKiVU7nDxlPiqfGMAnSebhwMQb/xZLK84umiNNmKhC2Mybml8E0dFY70j6UI/fXIhAu
 MXCRXH4tBKaP6Y59hrRUbpChN+9mEL1gez7YJYVLTeo5eKW3PWBPW6jvKxqAYPK6r259hkN
 mnYdzXGx6o9OULRgFzDnoyg7YUi0dH9D4ZZ4e2k2PUNp97Acp/cTMaNPKX18nH/OCTVjrgm
 Dvgjvm9jW4+Xiti00aXs4yAQgFiMohrt95U7N1FBH7nA9Fq4sfz3ewq2gW4kZykpgGL/wEJ
 lTT9/k79cPlFQEtB6gAYiIsbM/pOw5JxZfyM4CUhqaTCKeyZi2cOPmDISqgw==
Received: from [10.158.251.100] (helo=localhost.localdomain)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <contact@marulee.dev>)
	id 1xd77R-4o5NDgroN3V-oCJY;
	Mon, 14 Dec 2026 14:33:38 +0000
From: Yongjin Lee <contact@marulee.dev>
To: gregkh@linuxfoundation.org
Cc: stable@vger.kernel.org
Subject: Re: Request to backport three usbip ISO fixes to maintained LTS
Date: Mon, 14 Dec 2026 23:33:13 +0900
Message-ID: <20261214143313.80-1-contact@marulee.dev>
X-Mailer: git-send-email 2.47.1.windows.1
In-Reply-To: <2026121405-unknowing-tucking-8283@gregkh>
References: <20261214115758.1020-1-contact@marulee.dev> <2026121405-unknowing-tucking-8283@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1321796m:1321796ahC1hyf:1321796saL_d_V6pQ
X-smtpcorp-track: gnbnr4kA13kH.FWAGssVVOCdu.LLlAZAyEotM

On Mon, Dec 14, 2026 at 02:01:16PM +0100, Greg KH wrote:
> Please provide working, and tested, backports for these commits, and we
> will be glad to queue them up.

Sent as four series, one per tree:

  [PATCH 6.18.y 0/3] usb: usbip: ISO receive fixes
  [PATCH 6.12.y 0/3] usb: usbip: ISO receive fixes
  [PATCH 6.6.y 0/3] usb: usbip: ISO receive fixes
  [PATCH 6.1.y 0/3] usb: usbip: ISO receive fixes

The three commits apply to each tree without changes. Each cover
letter says what was built and run, and what was not.

> Note, usbip should only be used on trusted connections, so there is not
> a real security issue here, so why are you needing these commits in
> these old trees?

Agreed, this is not a security issue, and I am not claiming one. I
think it should still be fixed in these trees as a regular kernel bug:
a server that misbehaves can make the client move ISO data outside the
transfer buffer, and the trees carry 2ab833a16a82 from the same area
but not these three commits.

I do not depend on these trees myself. I found the commits missing
from a distro kernel while testing usbip, then saw that the maintained
LTS trees lack them too. AUTOSEL had picked them in April without them
landing, so I asked.

Claude (an AI assistant) helped me prepare the backports and this
reply.

Thanks,
Yongjin
