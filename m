Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796543978;
	b=No58FSe+Tfl6h1SFbaIm//6e4fRSHMY+4tee33vLn4y+Fv0hKF/EET2SYyt36VXyNNUM
	 Y2GSEDOg2Wn1U8++N9uoPZh6di5PeL14zTntRIXHl3naJYL6bDn5yJ/KzOeYRSlwHhXea
	 3UGcyxLNl9lxI/UOOJu8VpxfZ3Vc1lh0ynLp8BDfRPdEF2rky5z90B2S5VdAdZkVfNWgQ
	 8Zf4QcVHS/K58iYWU28SAPi/Fs1bWFU4zWJCImFnsTnJqDgM3PMW+7PY3/PcZC/+eNd8F
	 qkQM2BIXnJrstuPTPWhjdGKFcIIKdy5lLQJsrYIFAZvEU23Y06epVlJcB/26sYp+5oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796543978;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xV2flfx3e+vjJ3stIux3YxHXdxPM0z2WkXMjnWh6anE=;
	b=xueov3zrwKetNXyOyw97vdxlf8eg9qh8glBl/pWmfoyr09a2VqmaLU8CfZ0HbOwSB+8t
	 uSCPvupJR+NrIZI3SSCdv7HaFjc3DCm65g27QFUp02gbKnRmekwHX3+HybEbPYqy9WmL0
	 SJP8d18lddPnbiWonhFBvr2SaVHs6f+0AFe+va+8r98yRJcIfYRMcEqpV9Nvi+oMqjjcM
	 6e45qDx1xo+Ljwhi2iDGjog4gc1WlQ8Ly7BczVXerem9tiYCBl1nogRVJZuJlTjOXc2i3
	 Sg8xViweRA6ZVHALQzmB1bIpLczKkx5vWGfwPdP8dNOcLxmTNl2F9ji1f5tdtnc2y6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=d5yBRr5E;
	arc=none smtp.remote-ip=162.62.57.252
Received: from out162-62-57-252.mail.qq.com (out162-62-57-252.mail.qq.com [162.62.57.252])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD99606A335;
	Sun,  6 Dec 2026 07:59:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BD99606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=d5yBRr5E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1796543961;
	bh=xV2flfx3e+vjJ3stIux3YxHXdxPM0z2WkXMjnWh6anE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d5yBRr5E57ugxYXty7w/iUoWeLgkXfpYqxGBUT7yvwgbpIwmyn64QcJ/4+uEcTmGb
	 ZhDtNIwDFPDo/GuT8fYbgFH78dCSAkIEix0toSgqUTapZsrUMDNSIYQrC+CbG2ppHf
	 SMHOulcK3XpSOEx407UDZfFCwcHh3WPCO3KUmZtg=
Received: from localhost.localdomain ([240e:3bb:3030:71a1:74f5:677:abaa:2669])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id ED303885; Sun, 06 Dec 2026 15:59:19 +0800
X-QQ-mid: xmsmtpt1796543959t32smab8u
Message-ID: <tencent_8912E27AD716E972044336053C90E3348606@qq.com>
X-QQ-XMAILINFO: M2SvzgchpLqfINDVfsdB16ppL0VDHVGW2qshP6iOJ5suQja/t5zLQYwYVHxIsE
	 ZQofCnoBlRM5jOwlUlDoSTBR/PIqtHXIoEeHXqx52PBgh6YtCDWe7+fxPWEhkSAeQgL8UzAeDdYX
	 RPFMOe1+mqxvYjiHG7cxeqUFhq3nKTK+RHDBB4O+s2E3EeSZpEX6hITemrPd7K7ZvABPuKauCdXW
	 rFxkVnqufs9QZEt91SyyoF7JMw5UsAbrrgGz2PKe1ZJp4Lm0lefaHVh8Yyck+9eWhzQopOrCsxHi
	 NYiykYMWX5W1Y2JMy2QRJCB2s/ZP0GYOt9wEswUw4TofilTAmhilHmFAaemQ5CCnIIjHrRWmpwun
	 SmQECEX9JMwFVL609fXX8ix/P1DActz/GIN5rMJ/AYO+56qbS+kG/M8ovOlGKKPT1AbISqWgXB8U
	 WNBWHZ+z4xtTBKUjB6vFw10eQm5tMeRG2kH9CeSYDi7bxlh32SOhIZC/qExQTk6UtyWj+xlWrW5V
	 ISsnM0yo2kMtsRC+YEyhCKR9Hyp8WB3SNY+Utu0PGTafDRwl5Cmb42tV1AupE8ipDLgrzAS8ocHj
	 01o39R58fAsG/gvTnENquF2ieJzi+rrRRVbU4ZAlqE4PluyLqV6DLiEh99R/mv12fy+IZcUBXoPr
	 pGBv78vTdWW1LaAe+FZfUQpP3aLKjIhtwUvA4HBft9h2G+nEN5O1beYuzM16JhDaYNKBKuxBqpM6
	 HGOlh0T1oY0np+FjE1Ek8oXbBO7uezuBawS1/8+3nRwYlY7vpv0+iTQLNwRW8CWOKHG8Vt61e0/+
	 8S7o9YNmw9Ew0ZceFzVNryAcAtRvNDmi62f/PcRQZJmK+g0prFN+M4hW2FEajstyVQ4LZCD+Lxox
	 HV4DdKZeHkb8EVoZB0yzoWNsnGRN/+mh95M5WDpY3QcAHvNJmAanud9tdGe+ixAqHsY9oaR+/iNL
	 OyF0cGB0qL/c86TB4YcVCC8mjlxJVa9cy5Pag/F9H3VXPiEZEPfbWifCGYzPgMuHvDidR/FT9QWJ
	 6m/YEgOJAIaXfWu89yBYiicwYyxrE=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: memoriaru@foxmail.com
To: heikki.krogerus@linux.intel.com
Cc: linux-usb@vger.kernel.org,
	badhri@google.com,
	gregkh@linuxfoundation.org,
	stable@vger.kernel.org
Subject: [PATCH usb v5 0/2] tcpm: make responder Soft Reset channel-aware and fix SOP' MessageID handling
Date: Sun,  6 Dec 2026 15:59:17 +0800
X-OQ-MSGID: <1764988800.0.cover.tcpm-v5@foxmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <aw2IyJVORX2mavpJ@black.igk.intel.com>
References: <tencent_443620EAE95525A375BB2D8A653406630A07@qq.com> <awBIRnc9lBkdVhEK@black.igk.intel.com> <1795204201.patch.tcpm-v4@foxmail.com> <aw2IyJVORX2mavpJ@black.igk.intel.com>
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
Content-Transfer-Encoding: 8bit

From: Zhang Hewei <memoriaru@foxmail.com>

Hi Heikki,

On Mon, Nov 30, 2026 at 03:31:36PM +0100, Heikki Krogerus wrote:
> It sounds like this patch needs more work. Please take your time,
> and prepare a complete solution.

Here it is, as a two-patch series.

While preparing it I found that the responder side of Soft Reset is
mis-handled beyond the duplicate check my v4 targeted: a Soft Reset
received on SOP' resets the SOP MessageID counters, sends
PD_CTRL_ACCEPT on TCPC_TX_SOP, and tears down the explicit contract
with the port partner -- none of which targets the cable plug.

Patch 1/2 fixes that by tracking the receive channel (mirroring the
existing tx_sop_type field) and handling the two channels separately
in the SOFT_RESET state, so the responder now mirrors the per-channel
handling that SOFT_RESET_SEND already has.

Patch 2/2 is the v4 duplicate-check exemption, unchanged in content,
rebased on top of 1/2.

Both are needed for a cable-initiated Soft Reset over SOP' to work end
to end. Each patch lists its changes below the scissors line. Both are
build-tested with CONFIG_TYPEC_TCPM=y.

Best regards,
memoriaru

