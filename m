Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518250;
	b=y4OReMFnVo2f3R2dkp14JxjzWtCsFZx5gylJxXyCWKflhv+/aX5F7Zg6dsP231zOGgyQ
	 l6uISub0FHcH+V+P7QV/B+RMuqM18DcEAu6CsorYAbhEN0TIyj8CTEWiBKek7hGLydlhY
	 +76Df+bTWR2PFb1KKuuGQAk+yFIhxOp3ih4wEiqH8i3EBatqkbsYe6sDnBhUAbUkL5Qqq
	 +Gg40859Nlyw88vIuyRcqzHCf20pfkaflk/iu1J07jpg4YaZB0YAGghjQsxNHhAmZY/za
	 bjW626p5fSpXW9M7nPE9gGf9SZg2NSJu50DNRHoG3dq5/Tb20LkIMTV3tZawD/N/b8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518250;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=flVjjnIwxnNzftoJgIxZl9VnmkSqFSe3o9qzqmKXwHI=;
	b=duvVUBsoN8zasiN+G95vquQTbhv/Arps29MRrLMi6xp8pN2eUNP2LT6fZw8EmmYznPoJ
	 mIXVZsUPCjaBF0lcMoDcLohSLGRhbLjfnV+ersqiWBkTF6DEPfj/pZH43JihmOQ+gFgNB
	 3KGtawQjya47VYJOMjQkVhqjMzMjyEQIhtJlw/f9wUPKXKwmdR596N8HGEsMwj8d0RQLj
	 x9bz/GTVCIIPc4PShTyrK3DpFo2FJcJtRnHwBnV8EfX58fgSLtabjIkovXM4ggY+HpmWO
	 /6RVxbVc3sTqecUE6ZHWLMohDYe7+XrsfuDbh3qtv+jncAEZ+r+LrbtzrbDM5aXuIpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=vXH4PMMT;
	arc=none smtp.remote-ip=212.27.42.5
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13163606A31D;
	Thu, 17 Dec 2026 14:37:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13163606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=vXH4PMMT
Received: from stf-laptop.peak-system.com (unknown [IPv6:2a02:8424:8fef:6e01:4eab:56c7:78de:7f5e])
	(Authenticated sender: stephane.grosjean@free.fr)
	by smtp5-g21.free.fr (Postfix) with ESMTPSA id CCD1D5FFB4;
	Thu, 17 Dec 2026 15:37:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1797518248;
	bh=19nA63jgESWQTvosKlsKcOVU2VfQU+dhro9LrFQK+TI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=vXH4PMMTyeiOgD8yXcs9eYIs73ZpzA/GCWnucdIgB+9WXiSfodG2v373e2ov6yHXq
	 owHnSzdPFPWDFWR/AWIg/bWuhdNmYx9RlRj4VqMX3FqDCQKegdWQnSDyFEKmv4Nnrz
	 v4I8eIzTpeBtQ+KRF8gm1wJLhSfqHCWLV+JfXuWglws8aIfZmZ+dVXPNwA5eyDkcqB
	 JHs5eoxf89Sa8g+AsMk9NYeIVvoS0TRo+5AwBr/w2qsgO4k+TY9sd2QMl7p+mLCEXi
	 XlYf6xuJYMJ9pefTKyn/E/V+1sMsEC/GjM4Akc7lAmtadXOiFWtK3+Uergizc1fIxF
	 tJDhPwadnUHXA==
From: =?UTF-8?q?St=C3=A9phane=20Grosjean?= <stephane.grosjean@free.fr>
To: netdev-bot+sashiko@kernel.org
Cc: s.grosjean@peak-system.fr,
	mkl@pengutronix.de,
	mailhol@kernel.org,
	wg@grandegger.com,
	error27@gmail.com,
	lukas.magel@posteo.net,
	linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tristmd@gmail.com,
	tristan@talencesecurity.com,
	stefangun@pm.me,
	joasantonio108@gmail.com,
	stable@vger.kernel.org,
	kuba@kernel.org
Subject: Re: [PATCH v11 07/15] can: peak_usb: reject records for unset channels in PCAN-USB Pro
Date: Thu, 17 Dec 2026 15:35:03 +0100
Message-ID: <20261217143506.80808-5-stephane.grosjean@free.fr>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179748354507.3144.3195060162573549284@kernel.org>
References: <20261215-canfd_check_channel_idx-v11-0-f90986b7ff65@peak-system.fr> <20261215-canfd_check_channel_idx-v11-7-f90986b7ff65@peak-system.fr> <179748354507.3144.3195060162573549284@kernel.org>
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

On 17/12/2026 05:59, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> Is clearing the slot here enough when this patch is backported to stable
> by itself? The commit message says:
>
>   This patch does not depend on the rest of the series, so that it can be
>   backported alone.
>
> The WRITE_ONCE() only unpublishes the slot. It does not wait for a decoder
> that has already loaded the pointer. After dev_free() returns,
> peak_usb_create_dev() frees the channel with unregister_candev() and
> free_candev().
[...]
> This is still better than the baseline, where every later record uses the
> stale slot. Could the commit message say that clearing the slot relies on
> peak_usb_stop_rx()? Or could "harden channel handling in PCAN-USB FD" go
> to stable as well?

Right, backported alone, clearing the slot does not wait for a decoder
that has already read it. With hardware host controllers, the URBs are
given back in hard IRQ or BH context, and unregister_candev(), called
right after dev_free(), waits for such a decoder in synchronize_net().
vhci_hcd gives them back from its RX kthread, so a USB/IP peer could
still hit that window as you describe: channel 0 opened by userspace
while channel 1 is probed, the probe of channel 1 failing after
dev_init(), and a channel 1 record decoded at that moment.

Patch 5, which closes it, is not for stable: it relies on patch 4 and
is larger than the stable rules allow. Since this patch is still a
strict improvement, v12 keeps it and its Cc: stable as is, and the
commit message now says what a backport of this patch alone leaves
open, instead of "can be backported alone":

https://lore.kernel.org/r/20261217-canfd_check_channel_idx-v12-0-adc1da3ca7b8@peak-system.fr

Thanks,
Stéphane
