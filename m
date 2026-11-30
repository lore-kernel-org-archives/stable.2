Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063480;
	b=rEs3ZCX2D/KzlH0SesoJQNOyuPTP4e22mmKz0bsY9xeA+BKTsUY8Gt0ILNt7+pv9BitO
	 Z77m8Xqu+DFQmI7txcm4HW9NBfP9BSsdrtRB2FSmq63YInrlG0iPRh9hDwXuGqC7gNwIs
	 agwbzJQJ5a5pUt9uhwcI0lfnIDtj2L+5CB+CiGubXbQuMm/r11krgUPJ5NtE6kUwoTtna
	 nBRB2mlIR/imFNfjQ8BqsuRYMactEBpHIfaDaM799xLo2U3AupNi1MczHODz/dH/l6Sqh
	 CSSeivsDBa0l/2YqZmxMPpRFtpCk8vxf1W/Sq54+6AvfIrVO6+rfj8/CUkxUIZESdQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063480;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EaseShpPqAeLrfIxuQ1amYCBdPEkdsXk8TatsqaPR3I=;
	b=fwH6p6Wd3mFQtzrrMD/vxQscQhd9P/pGZfAMuPdYL3MEm1dgLrlOq0SJ7RU1+16jcDr4
	 cWririfUOLwW8x9Y63RNEYtghhK2lpWeW1Oqph5K2bQdx/Mdu7G9pAVRyGiAPmn14cu+s
	 f0ps+kkIRJ57/CmCGcus3nNj04UXirt3pGSuE+1eUIvjT+pdtbrv721tNaKN4Q6ltfGGz
	 AyWtevnv1oZXA3F2WpmYhpFdzzK+xdDuaDNxHwdYK8K2MOfY0UEyQy5Cihzmbt+BQGpag
	 CDp+r3E8r1L2AVjeX8NTqx67lsFIQL+8+vH/7tnI3BqzCpxQR1LQYHz858xXRj/s6dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=QYyR2Thv;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7525606A69B;
	Mon, 30 Nov 2026 18:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7525606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=QYyR2Thv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063478;
	bh=BjPiqxBa691hSE9a06CmbrQMsTI7ftNK+54xZdTBkUo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=QYyR2Thvf9GmLg5uYfX/RCssCHWx/jucYVJ7k41ecgVCDpsCFI0S6M0xAah/Js/QT
	 43va1Ycjq6U+Q3+ZS6MyaHzX3v+op6XpU5K5Agl/qcqosWd3oBs6GFqKBU50YdvwzG
	 qD6TQ0D/H7I01M8mpMabfI++D/sZkyrY4ZKFXpa9g8uDMOYbY0R1subLQsWtJKu3o/
	 gWwyMMB52mD5jCffg5e633+fV9kHpNEzfDRAd8tQuZdvkinfSVZWigXe4sQa48y8en
	 rfsol8LD2CsYjnIm5AW4QM/FTvVmu3vfdd0HTpVSistd7EiLE0Fx5+4l2ifi5gRoi4
	 WW+VUXpJXJIUw==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 1BF1817E00C4;
	Mon, 30 Nov 2026 19:31:15 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Sergei Khomenkov <shomenkow@gmail.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Frank Li <Frank.Li@nxp.com>,
	Tharit Tangkijwanichakul <tharitt97@gmail.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] media: verisilicon: suspend the device before unregistering it on remove
Date: Mon, 30 Nov 2026 13:29:49 -0500
Message-ID: <179606297690.348956.16111529728706984298.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261106-hantro-remove-v1-1-d0a4678886d7@gmail.com>
References: <20261106-hantro-remove-v1-1-d0a4678886d7@gmail.com>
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


On Fri, 06 Nov 2026 12:04:56 +0300, Sergei Khomenkov wrote:
> The clocks are enabled and disabled by the runtime PM callbacks.
> hantro_remove() calls v4l2_device_unregister() and clk_bulk_unprepare()
> first and only then pm_runtime_dont_use_autosuspend(), which suspends
> an active device right away. By then v4l2_device_unregister() has
> cleared the driver data (it points to the v4l2_device, the first member
> of struct hantro_dev), so hantro_runtime_suspend() dereferences NULL.
> 
> [...]

Applied, thanks!

[1/1] media: verisilicon: suspend the device before unregistering it on remove
      commit: eb5d5b9fb4ff6a235896c000f4758d764306ebfc

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>
