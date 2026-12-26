Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.242
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798308291;
	b=rgFOujb/MfYr6j/jFWfszbjXFaQKbcZ9eh+uVb1uYe+w9+qy2J8SB0WIP17kwdXrrn6z
	 9GsLOBFopX/P0K6c5GFgB84yeRZvYUL+UvIx+DEa2gWsPa0JAlV1c1IcWLPM5uEiiqLA8
	 fzz4fboi7LXIw3cuVIjOmSytsc7nUteufRYuQ4k/PtN0Ej7dgW3najzzSb7BPAT2BBzzi
	 dvNYX5VNZ9pCCk5n9nBy389TsbkV1Zzn6PBlWnmI1eQ6cA3sCtrJCqi9KHWEC29cpWooG
	 U+tpVg+e0ZLUWk26024PkxfdMMeotU4mglZZo6pTkYMxluk7cmXjKctAlHai3TxAtoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308291;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:Sender:Date:X-OQ-MSGID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KtbY2vRFIFpBKAgrG1gu57OHERNcUQOy6Gd4y2eK/5U=;
	b=JVW01fXvJiEbYeSRR1NX9xOZWUj8y4A2tw3zvpICT+aICuhRvyO11BsZHosyfZ+9qbEb
	 Q4a5qi+ZOBYuFgrlvAexZ894NMuWRZLKQCw+nXpe4CTvmPDoymmkqZ63sHLk0nSYzpUGe
	 8V8HgXgroA1jir/1g9mZmt9OUvSSYg6n8KJnXFkjVS4Z+NdSqVvh6DhZ7qkbnC3qlGfeA
	 I1g/HGMZiTuKEI/DBgCbTHhd8dNlO5zuTgq9jv35K8yiJI1pXGSFxcFIdMwLNErj/MuQ7
	 m7mX2PF6mDiwczwkGEQJr1hrtoj7qutlmscq9p3/UVILetbOLsrXh7gij6C9rvwvctA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vip.qq.com;
	spf=pass smtp.mailfrom=vip.qq.com;
	dkim=pass header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=jsc72sTc;
	arc=none smtp.remote-ip=203.205.221.242
Received: from out203-205-221-242.mail.qq.com (out203-205-221-242.mail.qq.com [203.205.221.242])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31E8C606A329;
	Sat, 26 Dec 2026 18:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31E8C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=vip.qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vip.qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=jsc72sTc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vip.qq.com;
	s=s201512; t=1798308282;
	bh=KtbY2vRFIFpBKAgrG1gu57OHERNcUQOy6Gd4y2eK/5U=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jsc72sTcocd71g7DSFo5bZAwLket6hHA8vRtll0xhiXQ8QBIo5LH0yTdH+LJAkLfn
	 8iKxErqvbnzh8KUNndG/rLSeEbU/SeFqcVVin2QzE0P0g7lrssCcyKHMfFJtRxOIuX
	 mRuKM6PE+BiNI0brAhDd9Ihgs7rpDEzqs/Y/IL9U=
Received: from localhost ([122.4.102.198])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 1270FE1B; Sun, 27 Dec 2026 02:04:39 +0800
X-QQ-mid: xmsmtpt1798308279tgznuueg3
Message-ID: <tencent_EAB2C2B5B07B9D4EF34D2E115911624A4708@qq.com>
X-QQ-XMAILINFO: NGbyafB8LluuMsOUsih0ln49quFVLKsMnezssAfJTlpRi2dFaK95Rq7LB6wLo2
	 KwuhW+sAOKa0o6zdrFuzs4jxIszmYh++zQ8Bx46NXhJ60gesbyG6O7Pzcb7lxFukGklp6VIgNziY
	 SiFi2yfci8lwTDvzNpOdU8HG9desAQXTtP7+q/Ct4Lf3ozJMX+6VDMxlhX391dvti+k73QH81QN1
	 F5/EehIwlQBOCqa2cJwcUxVuKcM2PAKZnTgnyfO7+9ifw3Kps31uB2VWJ8+Wk7ACLyrJSUJXhief
	 0OYO65PWe3yBZqAoH94PbzQnJgaFzJT308wNNdA+IHNjUu33r8MqryD0Wtr5xLtSG3xsb/tAhQ3m
	 6GoZ+I0CqsN8JXknjcGDleVa7U/ce7PaJ652uu0aKtAgcCCdOOIVgZAGfEYfXLWDQdztX/FWmHRq
	 l1gg/6mtrKWBmfPR/uDMfdlB46t0Xz27NJo5VDv+9etbozAHNAq9IY3U+tuFzls0HcHIjhdhCI5V
	 jxIDdECu2rjDjQ5kfqZ4IyCVXa8EIfT2aSpMXEUccjyhN48JTcvFYddDBxUA9RgwDB6OwlPUTzxo
	 3vChgUDA07Ez7RJSwe9w8cEmUfe43M019x3zaFgRJehxUu2f+kca3vvz8KX3BRLubFutGtYgqPa0
	 hVIaiXlEKirJoDypYPGeQR9lgLrZx71/agri/nxGZlEajV7rDmZUmhu0jJ+bIF7y3h0jIh3t9Naf
	 3JpBQ3teiIgLBGebYSpqbnHt0Ky2wMQN5F77SSTL8mf6ep4qmgSEY+EfbiaqkXIjuG7Z/OQF6UPz
	 ZsFQs48zgrOslcd4LSpgr0tsvVrZPUrsnNzz7qPsnJ77zlvwDBhdGFu/8IpbGxu08RbKAy6MkWVy
	 1p5wN5qKDpgcG32rOGoJbXmCXHq/u8Syh/sspKgBNTkbXcQs5BY0NXkCerUthKnPHhKxJKcs77VO
	 wDhwoY4hjhVDrKjl5CCsw1mnkcvEXlK8scSaWBYadAR/Gb5+nOXY8mO74Db6Jv7jzVnGvfbsnp5J
	 1CXYs7GGNa7DHF8QqHQD5WhLaZVyxWwtKFlqnUUw==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
Sender: pnut@vip.qq.com
Date: Sun, 27 Dec 2026 02:04:39 +0800
X-OQ-MSGID: <9d4788e1e3ff59feda5836cdc8cabc5d@vip.qq.com>
From: Ruiqi Liu <Pnut@vip.qq.com>
To: sashiko-reviews@lists.linux.dev
Cc: Sandy Huang <hjc@rock-chips.com>,
    Heiko Stuebner <heiko@sntech.de>,
    Andy Yan <andyshrk@163.com>,
    Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
    Maxime Ripard <mripard@kernel.org>,
    Thomas Zimmermann <tzimmermann@suse.de>,
    David Airlie <airlied@gmail.com>,
    Simona Vetter <simona@ffwll.ch>,
    Chaoyi Chen <chaoyi.chen@rock-chips.com>,
    Damon Ding <damon.ding@rock-chips.com>,
    Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
    dri-devel@lists.freedesktop.org,
    linux-rockchip@lists.infradead.org,
    linux-arm-kernel@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    stable@vger.kernel.org
Subject: Re: [PATCH] drm/rockchip: vop2: Preserve LAYERSEL_REGDONE_SEL on unchanged VPs
In-Reply-To: <sashiko-outbox-288376@kernel.org>
References: <20261226-b4-vop2-layersel-regdone-sel-v1-1-da94304db9cb@vip.qq.com> <sashiko-outbox-288376@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

> Can widening this check to ovl_sel_changed cause a guaranteed 50 ms
> busy-wait timeout on port_sel-only updates when three or more VPs are
> active?

Yes. I reproduced the extra wait in v1 with mocked register reads.
VP0 changed only the layer mapping (0x76542130 to 0x76543120), so it
had not set CFG_DONE yet. VP1 then changed only the Esmart1 route.
With only BIT(2) pending, VP1 entered the layer poll. The same commit
thread cannot reach VP0's atomic_flush() until that poll returns,
so it can burn the full 50 ms. I haven't observed this on hardware.

For v2 I propose reading the previous LAYERSEL_REGDONE_SEL from
ovl_ctrl before updating it. After excluding the current VP, I would
wait only for the previous owner's CFG_DONE bit. With this change the
replay skips the wait and a pending update on another owning VP still
waits.

On RK3566/RK3568 the two-bit selector can encode 3, but there are
only three VPs. I'd check prev_vp < nr_vps and keep the old check of
all other valid VPs for an out-of-range value.

Would the maintainers be comfortable with this fallback before I send
v2?

Thanks,
Ruiqi

