Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619678;
	b=VHENNam7UbrXNyA8Tf0kCulj+cNQNuQIc97X23w56dIFQmndzFoZClMAhT76AcFTKhGS
	 /TCgqDJeuVz+ohzii7iAtLg/2pFIzSN9LmfpQlo2XyfV/xADWtWvkPn/ScAbb8AAOMYjd
	 HZGLnRVKx8NM+JEuIEeWKrGWD0u930RYNMj4dXY5iE1EDdXYfxQQMSB/C8TYbUG8VfsdL
	 R0rWapkhpGQF7fj06WTanqbnPFn4gEF0wP5EBDrYvJbXbFSdqOq0CMGkBmw3i/V506Vb/
	 nZYY6QlhOt5dxAgZsnxZRB5Gas+VjK4qk6GJmYc6GQbWhumv1vfbWQ9niGSTHkiiIbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619678;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=akWWbzfeKGsns1nyZQPnxnaml9IHVrp1YKZsIY/WLtI=;
	b=puDr/hPuaRunZ5v0SnjNQp+RX5NOrXMIGyKlVjDs67vlqI4AP+nNkSTyYP9WGwKxwjJb
	 gZgyqzaU72qToKPon67fv9KoDkTL3nNRTNCrPUYruF4lb4BVMEYZUbOsWeCTIFqt1QJCL
	 raZcRbAdn1wEE4kLTYbtgaua/UJfzJJdSGzJaswSjMmy86gsFd1gwzmag47cNeG7FWpfi
	 eDRl4uxX+5b8K9SyHq7068MUMUNfadxV69awJ3bwgdMJTzy5d8CL0a/M26nZI8Asnz9kx
	 ID6+SoRJE6Irmi6tkjL5HgiBBBbopFfNr1NJby80D+w/X7c7TKRniOaycKJy3Dk5hXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XDh+rc8+;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4348606A335;
	Wed, 30 Dec 2026 08:34:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4348606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XDh+rc8+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=akWWbzfeKGsns1nyZQPnxnaml9IHVrp1YKZsIY/WLtI=;
	b=XDh+rc8+u1+nxe5zEC43aFbmcVfVzR/rZg8EyDSLhZirpHkBx8upUBR+GGvhrX
	Jg8kOe0mkPF3XPe3T2H9+Yf7lRogadda+/F5PaQaUEH9LWqve6tcKi9ouzOYR2pC
	sIXa45ek0rQIHB2pbQLCMQehhm4xvxtpt0MVS8DwngglE=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wAnL5jPwTRr1oiWRQ--.45088S2;
	Wed, 30 Dec 2026 16:33:20 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com, pierre-louis.bossart@linux.dev,
 srini@kernel.org, david.rhodes@cirrus.com, rf@opensource.cirrus.com,
 lgirdwood@gmail.com, broonie@kernel.org, perex@perex.cz, tiwai@suse.com,
 i@seaslug.moe, j@metarealtyinc.ca, gregkh@linuxfoundation.org,
 arpith99@gmail.com, hverkuil+cisco@kernel.org, sakari.ailus@linux.intel.com,
 linux-arm-msm@vger.kernel.org, alsa-devel@alsa-project.org,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH v4 0/1] ASoC: qcom: q6asm: allow 96 kHz capture
Date: Wed, 30 Dec 2026 16:33:19 +0800
Message-ID: <179861959953.8848.1038507440272515679@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wAnL5jPwTRr1oiWRQ--.45088S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Gw1kXr4fZF1Dtr1xZrykAFb_yoW3GFXEgF
	WkAF97t3y0yFW3J3WfGrnIqFya9F10kwn8trnxGay8Z348Jr4fG3Z2yrn7Z3W8X3yvyFsr
	KrnYq34jkanxZjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU0DCztUUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xCMkGs0wdDJ-gAA3e

This is v4 of the qcom-only audio series. The v3 2/2 patch that capped
SM8250 playback to 48 kHz in sm8250_snd_startup() is withdrawn: review
found that it affects every sm8250 machine driver board and backend link,
uses the DPCM backend startup layer incorrectly, adds an unintended
44.1 kHz floor, and races with hw_constraints. That Y700-specific limit
needs a board-specific or CS35L45-level design.

This v4 keeps only the independent q6asm 96 kHz capture patch. It applies
to current linux-next and passes checkpatch --strict. Tested on the Lenovo
Legion Y700 Gen1 (TB-9707F, SM8250-AC) with Linux 7.3.11 and the
corresponding board support (96 kHz S32_LE capture).

River Zhou (1):
  ASoC: qcom: q6asm: allow 96 kHz capture
---

