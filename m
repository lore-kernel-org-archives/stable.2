Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796232928;
	b=tbVevV1YxgvoZsTo1YL/I5lFcILuKKXJ0jwqc6l4e3odUQXvdq//lgFvVGSeHZYtALAC
	 t+dLzCgknIJ7iNmToG4eDtw0LSn9JGcmZg/oT9FK5XK3h7ATLVBrKIzyc3+08avS2Se77
	 wN9p7SFcmbLluFBQzIgK6e3kQ87lqQwYSXhuIKJYnQipZwW+O1dsZeiqciHKkyHcXzpYH
	 LTEm9iO169b4zUxFQnsFSDZIxFcBiNYBPoEoRdyL7d47TzBF1T1YtGvpDabtFTYkwSzGp
	 VimVQjKCvB1x9eLFtCf9K33i3Tu6CPAU9c2TW8f2IfuJw2DYOYouupju0/xV9roreZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232928;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=F7iuij7gHfVynyiWVwVx7p67q+eZiY0JDTJd4YGbLUU=;
	b=5Nt3j5AinP70covNT7vX8eKGeKskxmz/hv8DzQ4RDSjUT9KLV5JoqDUQmXWOBjTiKuRV
	 OCRa7VJ6qKzfcvR7DdF2Pd7VTJc32gL43xiI2UjkpleJp9ZEyLsyBedqY6TO9GVhgWAN4
	 GzgumlIYAevIBpuDR7LHTXSYZT5iJrmRVldmissV7Ae+ykzEKYRAbBqhd4aF14LitHgiq
	 pP2tmZ/esjneW3lN3TNf9DrSejHrbXyxrfDFmp/KS6sAujqXPCGt63Xlb5V+qpYDG/y2h
	 ZYYNF8q6fp7EVwSVJlj1nrKkvhMRKJ46ho2hnf4h/0biRM+lwJzVYmfzwo2FiL5ir0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=miBj3ZRq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33009606A327;
	Wed,  2 Dec 2026 17:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=miBj3ZRq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796232927;
	b=A1J0ztxT1K6EkOEqz524FOUA99Kib3tIU2f3BR5cFAeeaDm/ErfaQXQ2gFEAgLIMhAwf
	 iXihfiuobedChbus9YcRaZnKgeSZoUeCRSacXJ8jTfFF/QKEzu5puDFGJBhlw1x4Li0c7
	 A57jYtWv+R8zvng6g5uOX2VeTioPJRz2clQPfe0AilYnZ9PYnlAMcbsIS60wbEEMLYsxZ
	 j0qqK9l8n6T+MDM2fcnD+6BmA4ob+CC3iCeOINNiT9V4ZVB+W1lhkB4ie4HDgprwhTVzY
	 3Rwaky0JSLz7SpJ7YCLOiw3+AEgxvPbhuB5kGU88CBws9pbiWFzPdCfuR+78KXuCr5g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796232927;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=F7iuij7gHfVynyiWVwVx7p67q+eZiY0JDTJd4YGbLUU=;
	b=H0CjFYHzCM5ZpirXiGv65oFbvf8jpUEioKGjJgc9flNPYzNSgoVHX2g0iDbAE/Uc/NrT
	 JEDvLjpypY3J8ZlEOYssv8sEdfTNLqLJnNGSwiF+cCkKgIsFcm8hHG3/VftbeEyP6FJk/
	 rHYZmUeOtG9a8RjEwjSaNourkJjOW+C+fFv8YJqv332jQEWFWvBC7BrQTr23ispsOkU03
	 LwBcmPxnv4rQjPhYlkW5n/kMt37Yq45l3vw+Q5Ud2OfYMxkNJpZRmXlvctwn27DsQM7tO
	 x1DTSDBcVLRXzoOtRbg516nQg01aDS/cL8APEWIOdVo49pmLLWQe+Y6K+Q+6VEwMrdg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9CE6C1F00919;
	Wed,  2 Dec 2026 17:35:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796232927;
	bh=F7iuij7gHfVynyiWVwVx7p67q+eZiY0JDTJd4YGbLUU=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=miBj3ZRqmHxIgUF5vm7mSnO9glEKZNz/h54PH/FOb5ea5d25iBgAQBGxXqA/9jliz
	 9LbyV0nooy7AwoU1p96QDYaCbQzvNatogFlhqk1PztgjLp+YA7W0NutFiiWsYeG4M/
	 /E+r8X5gha4iuCBMNzqa2nyFAFC3PzuyHhdoI2s8PTykboIvxvWRagsIVQ45RQPne8
	 kRmobm6o5zwTZfudTBgjH/6VsEv8+AyMKF93l3NZcOmwB2uCqehKWRxJ5P5ejaIiDL
	 icIa5P4MkjbSIiFpvc8Jl+E7dxKf6jakCZ0B/9wmLge9Lb8H0zI6K9j/1VZRoFEAGY
	 bDv9qJvPZYF1A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0D26C4F54D;
	Wed,  2 Dec 2026 17:35:16 +0000 (UTC)
From: Matt Moeller via B4 Relay <devnull+matthew.moeller.kinze.com@kernel.org>
Subject: [PATCH 0/2] leds: Fix IS31FL3293 reset and leds-group-multicolor
 overflow
Date: Wed, 02 Dec 2026 11:34:53 -0600
Message-Id: <20261202-for-upstream-v1-0-709b6da8706b@kinze.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM3Q6CMAyFX4X02ka3iJm+iuFiP0VmdJB2GBLCu
 7PhTXO+k9NvBSGOJPBoVmD6RYljKqBODfjBphdhDIVBX/RNlYP9yDhPkpnsF69ta1TQZIy+Q3m
 ZmPq4HLpn92eZ3Zt8ro66cFYIHdvkh1p9KMi5KmvAREuGbdsB4q5vB5UAAAA=
X-Change-ID: 20261202-for-upstream-45581d2e8829
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Daniel Mack <daniel@zonque.org>, 
 Jean-Jacques Hiblot <jjhiblot@traphandler.com>
Cc: linux-leds@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Matt Moeller <matthew.moeller@kinze.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796232915; l=1159;
 i=matthew.moeller@kinze.com; s=20261202; h=from:subject:message-id;
 bh=2Ee28NCBtSps3NgnRvhBYxMro4TIBsXCYvGA5oZpfuw=;
 b=/6WaWmVhfn1smCly4Nju7i1k6e4v327PwkBJF+QDfUFJpOpd+umIrtyIOcxgMS1wb9C6do/aY
 wg0LAX11CCAAHcOZFgAs+/UmNndj+clk9fVWgN11TigVK7Uvk+sJLD0
X-Developer-Key: i=matthew.moeller@kinze.com; a=ed25519;
 pk=JySOK4I4nq7IdjCTDrJ2bfdeioLfzUkXqkJX1bcv9Hc=
X-Endpoint-Received: by B4 Relay for matthew.moeller@kinze.com/20261202
 with auth_id=1722
X-Original-From: Matt Moeller <matthew.moeller@kinze.com>
Reply-To: matthew.moeller@kinze.com

Two fixes found while bringing up an IS31FL3293 RGB status LED grouped
with leds-group-multicolor (three 12-bit channels, max_brightness 4095).

Patch 1: the IS31FL3293 reset register is 0x3f, not 0x3c, so the driver
never reset the chip and a bootloader-configured mode stayed in effect.

Patch 2: leds_gmc_set() overflows unsigned int once LED brightness goes
past 8 bits, sending wrapped values to the LEDs.

Both were tested on an AM335x board on 6.1.182 with the IS31FL3293
support backported; on this tree (for-leds-next) they were build-tested
only (ARM, W=1).

The problems were found and the fixes written with help from Claude
(Anthropic).

---
Matt Moeller (2):
      leds: is31fl32xx: Fix the IS31FL3293 reset register
      leds: rgb: leds-group-multicolor: Fix overflow with high max_brightness

 drivers/leds/leds-is31fl32xx.c           | 2 +-
 drivers/leds/rgb/leds-group-multicolor.c | 7 +++++--
 2 files changed, 6 insertions(+), 3 deletions(-)
---
base-commit: 6881bcee6db3a7a3f9ff2b5ff01a1b43ee97bc83
change-id: 20261202-for-upstream-45581d2e8829

Best regards,
--  
Matt Moeller <matthew.moeller@kinze.com>


