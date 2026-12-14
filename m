Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249506;
	b=VB9LlqVc3/VMaXUKjKxsJEJDjPMNK5xFuqk/rlx9ZAd5e4q5fWMeMjxHeVN1GOw//Bm8
	 5mf97aqPDl1zxc0X8esXHr+PRqHQCoANVXoDHu0gtF6H9ty8kZAGZeT1XvORRwBInHUKv
	 +fEJhnkiei1jvVdm0dth9/6yzckA7VMMkDLisQ/ik4Dtr4FwYXk1o8wCq3xfTo4JhhBvV
	 9VmThpsc+ogNDoA1oeMgNcVQrCUK+MS7Dh97DCFIiMK4sfT6PZt/chRGM2m2F2566hRom
	 eA1jCAirj9X/zwkcEjgJ509JqMC2ikYxd/Eo4iyAi1jYhzt4EwrM5IvXXJRMhJ8x+kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249506;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Report-Abuse:Feedback-ID:X-smtpcorp-track;
	bh=ZjNvHJHu7pR/Rt+aecX8xrE89X1FiGzQ2XbU1ki/TQI=;
	b=JQROAMSyODKyuXDmLnvt4AhfqgzzyQ7dKteBGU0HvRDMXUKql3I7QYuVgBQcpTN1+6ON
	 YVTwh46TAStp5m05orIkW88l/8clGbEPyMoEnxSG2RasfFdRmbGVPoCesHrtWPze8F9ga
	 gwAe4gB85HL1mZ9gmCDutbiNukTCcBJa18EOQbggGwZxTXtj0TuwYTfHyLrQrijjchJIn
	 Rd3uZ2h7lscZYYLwA+x0c/cpJi7gNNccFHfrSFvoB+g7DUzAdrKjCrnePKobVvNvnm21U
	 u/xeVjD+WCjfA2XfUi1+2t8wZtm6UV6/gxCW7g9WeWKXdy+SRsyvnfQ4dUNeHvprzCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=marulee.dev;
	spf=pass smtp.mailfrom=em1321796.marulee.dev;
	dkim=pass header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=iHeY32Mt;
	arc=none smtp.remote-ip=158.120.83.83
Received: from a4i851.smtp2go.com (a4i851.smtp2go.com [158.120.83.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28133606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 11:58:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28133606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=marulee.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1321796.marulee.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=iHeY32Mt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marulee.dev;
 i=@marulee.dev; q=dns/txt; s=s1321796; t=1797249505; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=ZjNvHJHu7pR/Rt+aecX8xrE89X1FiGzQ2XbU1ki/TQI=;
 b=iHeY32MtznxMLIPl2psUs5NlXIHc2QyWePhzt4cS3pCifR5ooEkV2lsI4qOALtKId+OtZ
 N0ZKTzVMaSOw91nbM+J0n+hPufHyx6yD+nvtVW8NMAiI00uGpkcOOZn3xythuka7nLHIlTP
 T4XAJ4e+iUIVksa5Ow8xRoNkL/FKADT1jc1xqirGY8jkuFIVVk3sPpms1n0/ApCqvnyc1Dy
 CNN4PTKHTPukIFOXovBEMUVWDsQELWrHN0cc0vyzBhjAwUia6Ky1InQRsGJ9VXnVZJel+ON
 +U9Vw0yHA1KhLvIo4TV8vy5D2CviXM/B23IUqFZcOcRXjGgExCYV08Bzakpw==
Received: from [10.158.251.100] (helo=localhost.localdomain)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <contact@marulee.dev>)
	id 1xd4hC-FnQW0hPmtC4-JSyG
	for stable@vger.kernel.org;
	Mon, 14 Dec 2026 11:58:23 +0000
From: Yongjin Lee <contact@marulee.dev>
To: stable@vger.kernel.org
Subject: Request to backport three usbip ISO fixes to maintained LTS
Date: Mon, 14 Dec 2026 20:57:58 +0900
Message-ID: <20261214115758.1020-1-contact@marulee.dev>
X-Mailer: git-send-email 2.47.1.windows.1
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
Feedback-ID: 1321796m:1321796ahC1hyf:1321796su03qPmQcM
X-smtpcorp-track: sNXKkCyAb6K-.5FGe3rTLk6eE.MMc5twsKMc5

Hello stable maintainers,

Please consider backporting Kelvin Mbogo's three mainline usbip ISO
fixes, in order, to the maintained 6.18.y, 6.12.y, 6.6.y, and 6.1.y
series:

  1897852293faca4c2be51e0a19f739622f771623
  usb: usbip: fix integer overflow in usbip_recv_iso()
  https://github.com/torvalds/linux/commit/1897852293faca4c2be51e0a19f739622f771623

  591c1d972d8f19862ecd7279c7ef4df48b0a9b33
  usb: usbip: validate iso frame actual_length in usbip_recv_iso()
  https://github.com/torvalds/linux/commit/591c1d972d8f19862ecd7279c7ef4df48b0a9b33

  74a2287209a858470d15e2996ead2337bd293ff4
  usb: usbip: fix OOB read/write in usbip_pad_iso()
  https://github.com/torvalds/linux/commit/74a2287209a858470d15e2996ead2337bd293ff4

The first fix bounds the wire-supplied ISO packet count before allocating
the descriptor buffer. The second validates each frame's actual_length
and prevents the total from wrapping. The third checks source and
destination ranges before usbip_pad_iso() moves frame data.

These checks are absent from v6.18.68, v6.12.122, v6.6.165, and
v6.1.195. All four contain the related 2ab833a16a82 fix for
CVE-2026-31607, which checks RET_SUBMIT number_of_packets against the
original URB but does not add these receive/padding checks. The three
commits were posted as AUTOSEL candidates for 7.0 through 5.10 on
2026-04-28, for example
https://lore.kernel.org/all/20260428104133.2858589-61-sashal@kernel.org/
but they are not in the releases above. Canonical also confirmed the
omission in supported Ubuntu trees and is tracking downstream backports
at https://bugs.launchpad.net/bugs/2191375

The three upstream patches applied in order to isolated copies of
usbip_common.c from the previous point releases without context changes
(12/12 git apply --check and apply passes). That file is unchanged in
the releases above. This is a source-file check, not a build of all
four kernels.

In a controlled Raspberry Pi test on an Ubuntu kernel source that lacked
the series, I compared locally rebuilt usbip-core.ko modules from
source matched to that kernel ABI. The original-source module allowed a
malformed USB/IP ISO response on an already attached device to write
beyond the transfer buffer; the module with the third upstream guard
rejected the same input type while preserving the normal control case.
The stock compressed module was not used as the A/B test binary. The lab
used root to prepare the device and a privileged observer to choose and
confirm the target address. I do not claim unassisted privilege
escalation. I have not runtime-tested the first two commits
independently.

This is a request for existing upstream fixes, not a claim of authorship
of those commits or of a new upstream vulnerability. I can provide the
detailed test record privately if useful. OpenAI Codex and Anthropic
Claude assisted with the checks and with drafting this request.

Regards,
Yongjin Lee
