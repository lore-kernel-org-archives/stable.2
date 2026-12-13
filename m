Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797196702;
	b=0LU5DR43u8Y3F6ZKvDDTMK6rZ4SMS75RqQCWccUB6saIFxmcRL4U7as8aFATPzYGmfia
	 eQ4VY3Mq6HNdQSAMmxvbtrVIJMJNCA2y0q3jSoEeYQcBTjbFxOLjEx5cQ3gc3FqapwaNh
	 Y1U3FYXtzeKroYdinKP3dHwcPbNO64TK5P7tKgkbPwvxNhq1c7J3komYu9cy5xe4rqK2d
	 IN08KKisCxzmeWOl2z1gQC9Di6mAVqqwe4aNtotRSX9MOAfgcHtOV7peKW+H6oxCNPnTw
	 Ahor90Ya19CBXa1iUeknS2O28UWc1yCpnC++joJPjGXUwzhmFhrGey5sIGaigkiK6aw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196702;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=Jd8FDZgRb/wBpANfV10uhGgRd6nOU5d+vqdub1vEaFc=;
	b=C5BQa3iSEsoefJpt5SicEYg+8uXohwovHr7dm6UXOsKZb9ykzJ8txQ1EcE7X0buVxswl
	 CI02VQFwwmO7fO/vN8/a2SleqZBgTYon8OlaW4gcPiKBnn1i5SDhzoh5FIowiMJm76hgQ
	 UctZUYNJUZCYSKqeqhloxbpf6Qd8K13UJtRdGBLjdCVBX/eId5ChImogXyiTMDW+rXioo
	 BEjj5dsC/26lJXkqJB3rChTd3u1YJaBQBqjzqn3deGjvez+48tJbruCBiQ3Nz7MJT7XXj
	 /dutyNIXCr4p41QBWo7ou3bEPw4Lfu/tvmG78IqM2jOFoV/z5bCyEeP5njAMvLfmvmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=yiyuzhou.io;
	spf=pass smtp.mailfrom=yiyuzhou.io;
	dkim=pass header.d=yiyuzhou.io header.i=@yiyuzhou.io header.a=rsa-sha256 header.s=zmail header.b=jC6CadMk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com [165.173.180.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 066C8606A31D;
	Sun, 13 Dec 2026 21:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 066C8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yiyuzhou.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yiyuzhou.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yiyuzhou.io header.i=@yiyuzhou.io header.a=rsa-sha256 header.s=zmail header.b=jC6CadMk
ARC-Seal: i=1; a=rsa-sha256; t=1797196683; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=KAH1wsc8rPtdfrvizULR1P7/XeFD5AOMUsPHXy7od+qmM7N8zqYQKM+upE1mTauTLhagbb6tSdFfA48abK+djTrUOX+cFomKfASmOmvxs6gzsnohP87HnOTpKlIDBbduRQWylXWsNXKnVCNB70Iboi6I5V5YJPA1RA0FEWaPMOs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797196683; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Jd8FDZgRb/wBpANfV10uhGgRd6nOU5d+vqdub1vEaFc=; 
	b=kgzr6Xgjdw5Ldr3zv325Q1SBjzXQ7PXvqT2hdBzOpRmFezCgryf5CvmtqDcEYoUwEy2tGaQf/K2BdHJ3Knw0J7bE4E4UW1ZaIylGjogcId8oSzpfeszd/0Bj8vODW5oPWy3yfxqDDFcUv0BhLGEQWeuMnKodYFxkmt/7/TlVAyI=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=yiyuzhou.io;
	spf=pass  smtp.mailfrom=yiyu@yiyuzhou.io;
	dmarc=pass header.from=<yiyu@yiyuzhou.io>
DKIM-Signature: a=rsa-sha256; b=jC6CadMkaJEFgSgo6Kx+kSW8/LsBt4dpWnR5nY4wEhDU26nTFU3Wif7pFNqI3vw95ZOJfasC3VpS5AmC45SMEj80SrmpizTPsMTcinjgNWrB9vBDMBgFfdwyAcKfZV0LtqvHj3jP7Z42GyXQND8xe3GOCZZg3vVyJ8IspMNYWSc=; c=relaxed/relaxed; s=zmail; d=yiyuzhou.io; v=1; bh=Jd8FDZgRb/wBpANfV10uhGgRd6nOU5d+vqdub1vEaFc=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797196681563514.3786248962263;
	Sun, 13 Dec 2026 13:18:01 -0800 (PST)
From: Yiyu Zhou <yiyu@yiyuzhou.io>
To: Saad Ahmed <saadahmedcronos@gmail.com>
Cc: Michal Pecio <michal.pecio@gmail.com>,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	Greg KH <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Dennis Wissel <dennis@dsine.de>,
	stable@vger.kernel.org,
	patches@lists.linux.dev,
	linux-usb@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [REGRESSION] v7.3.8: xhci: Xbox-mode switch of GameSir/Zikway, 2.4G dongle fails with -19, falls back to HID mode
Date: Sun, 13 Dec 2026 13:18:00 -0800
Message-ID: <20261213211800.2689178-1-yiyu@yiyuzhou.io>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <0220a556-d06e-4022-b16b-b0886a1a0973@gmail.com>
References: <20261204100636.290515864@linuxfoundation.org> <394c5518-a492-4bcb-8ddd-3918505873c3@gmail.com> <20261213045223.2750860-1-yiyu@yiyuzhou.io> <0220a556-d06e-4022-b16b-b0886a1a0973@gmail.com>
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
X-ZohoMailClient: External

On Sun, 13 Dec 2026 15:44:18 +0500, Saad Ahmed wrote:
> I am attaching the logs which are unedited except for my hostname
> and MAC address which I masked. There's dmesg, trace and lsusb
> for each kernel I tested on.

Hi Saad,

Thanks, the traces answer the question from my last mail.  The dongle
really does drop off the bus, on every kernel you tested.  From
trace-7.3.8-arch1-1.txt, summarized:

  66.150179  GET_DESCRIPTOR(DEVICE_QUALIFIER, 10) queued
  66.151886  Stall Error
  66.151986  same request queued again by usb_get_descriptor()
  66.153747  port 3-2: 0x000202a0 Speed=0 Link=RxDetect PP CSC
  66.155875  USB Transaction Error on the retry

The port reports CCS=0 1.9 ms after the STALL, so the -19 from
6895dbdc19d9 is for a device that is really gone.  The traces from
7.3.7, the revert build and 6.18.67 show the same drop, 1.8 to 1.9 ms
after the same STALL.

What differs between the runs is what the host does next.  The time
below is from the drop to the next "new full-speed USB device":

                  config read   next
                  before drop   enumeration   comes back as
  7.3.7           no            10.6 s        045e:028e, xpad
  7.3.8 + revert  no            10.8 s        045e:028e, xpad
  7.3.8           no            0.58 s        3537:1041, HID
  6.18.67         no            0.59 s        3537:1041, HID
  7.3.8 + :i      yes           0.47 s        045e:028e, xpad

On 7.3.7 and the revert build, the qualifier retry and then the
configuration read each waited for the 5 s timeout before the port was
reset, and the dongle stayed in XInput mode.  That wait is the hang
6895dbdc19d9 removed.  6.18.67 fails the same way as 7.3.8, so 7.3.7
working looks like a side effect of that hang.

In my last mail I guessed that the qualifier request might be what
sets this off.  It isn't: with :i there is no STALL, and the dongle
still drops, 1.6 ms after the configuration read completes, during the
string descriptor read that follows.  Skipping the qualifier read only
moves the configuration read ahead of the drop.  Before the drop the
dongle reports a 153-byte configuration; after it re-attaches, it
reports 105 bytes in XInput mode (matching your lsusb -v) and 98 bytes
in HID mode.

Reverting would bring back the hang 6895dbdc19d9 fixed, so I'd rather
add 045e:028e to usb_quirk_list with USB_QUIRK_DEVICE_QUALIFIER, the
quirk you tested.  045e:028e is the Xbox 360 controller ID that many
third-party pads reuse, but the quirk only makes check_highspeed()
return early, so those pads would only lose the "not running at top
speed" message.  The margin is thin, though: with :i the configuration
read finished 1.6 ms before the drop, so it may not hold on every
host.

Michal, Mathias, would you take that quirk, or would you rather handle
a device that drops off mid-enumeration some other way?  If the quirk
is fine, I'll send a patch.

Thanks,
Yiyu
