Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798549747;
	b=Xd2CWpf2jgIvQdG1U7RyCr4EKhB3Qjc0gB/ht0ZJOAokPFJm4sW288BcIN1POV0LXa8i
	 uXCVa7d9Az7BUVm/APb2nXukMVzi+QcFB4CkCvl2nDZC7WyDaUWHFLIeggmCOTXWA9YT2
	 +Lq6dMlQH9/BMpgCVxP0LP+8dIENzGv6l8CM4v6y4EOhcbyZT9N0RaWsEb2BmzQaw+cDJ
	 1NX5OSYS9oqPStYE88Fs6QtI/BWqOO6hgFhOjQypwPkVptLjbKpT06rBtsYMIUsjpHUJb
	 yMTelVtJjQVVL0BhUkPTlSgerZ0leYAbpJGTia3EbSN8TGgvdDEEc4kK1n31EtHCz4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549747;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=lByr2kZ8kvTXvwE+lc8/nm895kfJ06IQu40ewBLuJnA=;
	b=QQvAH3e3zX2f2Fzq1QT44kwGddMe3co3WSu+hvO5rfrt/2NjHxsC2uIbMo59XSR5dYRJ
	 N84BMcvRKOgsKujn7IWC0cFZIfu2GeN1X3WdbCohESKD6ujMpi5zhGUneTqyWdqYw2W+C
	 JadvQVkrWnbALlWvQatiTu4Jf2yzPULrYoSSI/PbuU15DzpzYmpUA6rczub6HksO+QnIZ
	 CzQBatvFRBAbCkgRpuUMMWGkimRs12S7yteEKDFVa3kG+6ubjV5cvuWmMeAEBlXHBaCZ5
	 eQPWWfOeDi7/sO/ykqBBjcplbfL+paceDPks0eIq0t4TwsfA5KwDg1PE4m3XVvry1uA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RCjv/N6s";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C357606A31F;
	Tue, 29 Dec 2026 13:09:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RCjv/N6s
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798549747;
	b=isaa/wjeLE5AEwJPynVQP9ONNIfnXUSD93qs7QXcGUn2fCxX0GKWNbp9I9txShexd7gZ
	 AdIY5fFwyDtr4MfNPTsnd+5kkj+mo1PDaV73GkjZGpHj41Jx9m6RM4WE/O6DGyaYA1bo7
	 x04hbDc+r38fUe/EH78mnhhH3Ra3Z7LJFWFs+bIsOoMtH0es9gTOPySVNdppaPyf2f2mC
	 l1l4INdLDYRWf/gJttcrJKfzZo0BHL070A2c5/MtLvGvMwKi/SENVy0QOZccTqk2m4vcf
	 XSbXSIJDQU7zketKvqWMt1t7a99TSpTL4fpqin4eJOdG/nVBVK5qTb8p82FWDE5RP4g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798549747;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=lByr2kZ8kvTXvwE+lc8/nm895kfJ06IQu40ewBLuJnA=;
	b=jO9e3fsAZFZ44SYy+D1p1RfRbGvmbadpayUe3eMEfbJ8xbNimnPuB6LhBERgRSuWrLFf
	 70frtUdcGRMDL8fCXoDoz0BpXzJXvg03jOMeoytZegkxJTKU4jyMWS+7/EzqoejF6hULz
	 cHmvUsGEFdbTNFappDff9F6oLXdwxctCDwMfUza0cPnD3gnWIRxr2U6qU/0dOTMVinUMd
	 lbzooANO3UdAvZgqxnXH3H33GyclYDv+iM1lp+v7GdJVflpVGh0LCuuv5UuIIWiC+Is2y
	 KyDZ3GPM0ggk+GvtSIpmjzyoXZa7BrHVu0PwVsq6NQFN8Vj1udUVtZjpaPzfjUhhlUA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D5A6F1F000D9;
	Tue, 29 Dec 2026 13:09:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798549747;
	bh=lByr2kZ8kvTXvwE+lc8/nm895kfJ06IQu40ewBLuJnA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=RCjv/N6selh1sYEZ4ViljOCCFI9bMzLJi4FWwOLDH4r4jigk8MYBGw0VoLHjdG6Au
	 4Uf74rCnFOm2yVLjKG6OFJ+KOEFK6Vi+cav0fUBWmX6Td93muWrVfctu9aO+WFCbOY
	 FBeeii6nD0QcP1EVVvD1uhTPfXdIHEsPwHUOP/1nw3q5IOTyaYPJvNKzwYjuxuJEaP
	 mC2AGSuEXGK6xgCAhR6paD7YQzU2RQFI4YRhj2tmdHWwBg/Nn2LG0koSmfeTNvHeXS
	 kkfc4p2//Ts03/8rm0qtVKQCCFzl/5LQOw0CEoOp9/w3oqCEuOLLkCzb4X747A4asn
	 6JFpSLqz5p7gw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 35585586B4;
	Tue, 29 Dec 2026 13:09:06 +0000 (UTC)
From: =?utf-8?q?Eren_=C3=96zen_via_B4_Relay?= <devnull+erenozen.protonmail.com@kernel.org>
Subject: [PATCH rtw-next 0/5] wifi: rtw88: hw_scan fixes
Date: Tue, 29 Dec 2026 16:09:04 +0300
Message-Id: <20261229-rtw88-hw-scan-fixes-v1-0-d74a1b17213c@protonmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3JQQrCMBAF0KsMf90BE62NuYq4CHVqZxNlJphC6
 d0F3/btcDEVR6YdJl91fVdkCgNhXkt9CesTmRBP8RpinNhaT4nXzj6Xyotu4jyO6Vxui0yhXDA
 QPib/QKY7rHWusjU8juMHQ5CO7m8AAAA=
X-Change-ID: 20261227-rtw88-hw-scan-fixes-5583a9fe71a4
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798549745; l=1475;
 i=erenozen@protonmail.com; s=20261110; h=from:subject:message-id;
 bh=OSGmmhqX9z3krcBAhorByhghhH9JrAe9d50UKXuV9bg=;
 b=wRjcuEigYt0Ccc3Cg7ZpAVFCDJMOm/Arinle9U/A822mDBLvAe54F0GGHwSafpgtiSpiliIA4
 QgzMjjlHO4XBK9n9appPqVktjqDXbeq5nFqfHyyGGR3rUmRyhCrfubn
X-Developer-Key: i=erenozen@protonmail.com; a=ed25519;
 pk=tPAwfVmIbYF3QziJ3LcoTIZDU12BsjVK+EkAB9nN1gA=
X-Endpoint-Received: by B4 Relay for erenozen@protonmail.com/20261110 with
 auth_id=1479
X-Original-From: =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Reply-To: erenozen@protonmail.com

Five fixes for scans that the firmware runs, tested on RTL8822CE with
firmware 9.9.15.

The bug in patch 1 needs the scan setup to fail while an AP is active, so
I forced that in a modified driver. The others can be triggered with iw
and wpa_supplicant. For patches 2 and 4 I read the registers through a
debug parameter.

I tested the same changes on 7.3.10. On rtw-next they are only built.

The probe request leak that Luyao Bai is working on is not touched here:
https://lore.kernel.org/linux-wireless/20261222215149.2691389-1-bailuyao1997@gmail.com/

Claude Code helped me find these bugs and write the patches, the messages
and the test scripts. I ran the tests on my laptop.

---
Eren Özen (5):
      wifi: rtw88: don't lose the hw_scan error while an AP is active
      wifi: rtw88: turn the AP beacon back on after an aborted scan
      wifi: rtw88: limit hw_scan to two SSIDs with 4-page probe requests
      wifi: rtw88: stop a running scan before starting an AP
      wifi: rtw88: keep receiving all beacons in monitor mode after a scan

 drivers/net/wireless/realtek/rtw88/fw.c       | 7 ++++---
 drivers/net/wireless/realtek/rtw88/mac80211.c | 4 ++++
 drivers/net/wireless/realtek/rtw88/main.c     | 4 ++++
 3 files changed, 12 insertions(+), 3 deletions(-)
---
base-commit: f5a117028015ec3f135673e3c2584df4a1c9a238
change-id: 20261227-rtw88-hw-scan-fixes-5583a9fe71a4

Best regards,
-- 
Eren Özen <erenozen@protonmail.com>


