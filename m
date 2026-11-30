Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063451;
	b=pWEsjhDLf2X2sZz6DFg8xkOd6GKxEnsSgOob+nC0KcEL2OCEUFnSDUL5uU1ebbDS3U79
	 W77Mm4V+1p7d1+npkfTZr561OSBqBa90ebPpDkPfKBz3Z6gCvgGDIav3fSer4Cr3OpjAl
	 IgU518JTlw2/5mxDZnC5RcXQmLwXFQDm8B/yzxieu2795EMJK+XWu6tKPq1lGygZ5TSft
	 iTzzl/4BC6KIEA2rlK9hWsg29lrfe6f3ooGL0JiyPQG8OWP7r/kZPeKPSgBQ7fATcbypb
	 R4eCFIXA5BAlFxo36y5EGodzUaVw5yXjTGEw+ou/KXbM1uDrtA6F93DpZ/xWdkVwy3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063451;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0pD/PF7w2aczt0K4X5vQx8RWa38p3rtKkSLkCwjHXlM=;
	b=O+PEvbRr+Vl14vB2LRqXV/9jNCoW8XH8Rkvw63StdXGQ9k/VBRUi7x2edKLcMdn9SGNw
	 Y5q7H+V+ntWpFYlR1nvveczDAuMbzYB561147aD5MwGJjT/jsG4+2zs6BAgDRAnV4rkEK
	 nBuR4ftUVEm7q5FJvPqKIq0k/h6EzroGgeZJ/4JkUvnq0ao7zvgy4+6GOx5K2Uj4FIk0R
	 OWYEZcM27fd1ly+1vbjkOMbn66Ht/qWOaDbJAuM5v+EtJ057NGYnoHlWMu3sagbNpIw+d
	 moxw6Z+sZ+eabaMKNcoTMVH4xi/1KYN00okPKlws+3NF5FZY5sLAAHyiNMU5b0V8HIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=diL0wXvA;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF66760A2609;
	Mon, 30 Nov 2026 18:30:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF66760A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=diL0wXvA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063449;
	bh=OrORXCAESSNybHGqkc0JvK40bHsTrwpOl88CDJg2wN8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=diL0wXvAxYnpxTDaO+YVPecnfEd+T2RQZxEO0lywr2BvBaDpf//4Q7E88gBfZfm2m
	 jEBoZ+WiW2n2GS19YLK2zL8MLDWYYypRCOOmObkgb2QKRkXfK9X1AEHqDH6Q5hWeCF
	 yJRzYlSzwDd4I0lX1D4Hjt6eBd2sg8WNpBp0wLBiphQ61wV5qLxhEXgFTJBVlO5Wzu
	 1FhAk3juePHJehXrb6iaBu8SX2UU0DippAj6+OtP94XuVbKB4CDf3d5+pVbXJxpthH
	 J5y7MWB2qmt1fLvR68VjcErcXBb+ikr/LlykLD/636b9m7Qpfp0JTWEy9OG74Pt+X6
	 O/cTxrC8wokCg==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 062E317E12EB;
	Mon, 30 Nov 2026 19:30:46 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Detlev Casanova <detlev.casanova@collabora.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Igor Velkov <iav@iav.lv>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Diederik de Haas <diederik@cknow-tech.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Francesco Saverio Pavone <pavone.lawyer@gmail.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] media: rkvdec: Do not keep the clocks enabled from probe
Date: Mon, 30 Nov 2026 13:29:38 -0500
Message-ID: <179606297701.348956.13811482124364500509.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261030-rkvdec-runtime-pm-clocks-v2-1-8ff510a231de@iav.lv>
References: <20261030-rkvdec-runtime-pm-clocks-v2-1-8ff510a231de@iav.lv>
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


On Fri, 30 Oct 2026 18:02:04 +0000, Igor Velkov wrote:
> Since commit 6a846f7d72c7 ("media: rkvdec: Enable all clocks without
> naming them") the clocks are fetched with devm_clk_bulk_get_all_enabled(),
> which keeps them enabled from probe until unbind. rkvdec_runtime_suspend()
> disables them on top of that, so their enable count never drops to zero
> and the clock gates stay open while the decoder is idle.
> 
> On RK3399 this also breaks restore from hibernation when the boot kernel
> has not enabled these clocks, for example with rkvdec built as a module:
> the gates are closed when the restored kernel takes over, while it still
> counts the clocks as enabled. Powering on the vdu power domain then finds
> the count at 1 and leaves the gates closed, and the first QoS register
> write of the domain never returns.
> 
> [...]

Applied, thanks!

[1/1] media: rkvdec: Do not keep the clocks enabled from probe
      commit: 3c51e909f29f03ef409e2a914f75da87938062ab

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>
