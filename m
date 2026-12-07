Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688426;
	b=ePHLloJzx/KeHWqCX77wvjJW6W89hDANWhtIFmLv7NzjL2tZoPAboBBGd4Qu+FhkHPdq
	 PDQJNhuzCG5310kKn8Y4eKvT1C9hZuOy2Fh37v1s8u8v8OLLXX/dB5TcQ3y/xSov6aGaj
	 x26FCvx1PB/m7yNmo35X8Yqs7oaeXNT3Tzpx8KbQjUZe34S+jeDSXczk+FWL0AGRj5eOX
	 TEsN5FikU2ibNMYTI6kLBU4ZZOnspIct272CSqutbNHunImYarccl4ff3TYqmCyknxoMB
	 4kOnRpRTKlH8GmTlebT8+J2QI1S2iQ4nvG758yXjBg4UqXKluv2bwW6WUGCJjcr7xnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688426;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=GxVGvByBarZxtot3woRgVY85P+QoSeX7AgWStkNZixA=;
	b=lbmGioQoYxongGOS2bEqE1qAKzUC6LC+3upK//z3okykQ5VnUoEkHhS9MwiKWEcXJpPR
	 FStmVShtDCC2OrDvvPI3btttKFwLoV9JMJwfoILgycGqHizwAb5l/MAX3ty1MNaySrNUG
	 LZnpo5C77lTbxdcshZiLyAtau4F/XtfPnbvwqwNjM8GpaXFyDQvannzjIPkK9YDq6sDcN
	 6rvFwRe5OayeokzC4KFq7xnXvi3BYZlxts+gejTCrlu3nWhvXFdf+Ac3xOpgEAOxxtkrl
	 v/9mmfkvk8xV0K4DjXFBuKJ9a2p44EM5igctzC0EGLmbotOwSqbWpDolnBmMdBF7+ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=sNLEXdnZ;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05DEC606A31D;
	Tue,  8 Dec 2026 00:07:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05DEC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=sNLEXdnZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=GxVGvByBarZxtot3woRgVY85P+QoSeX7AgWStkNZixA=; b=sNLEXdnZa5UnINt4lWAGY9I/NW
	5JG5dGF6mD60IEa1F9zo7OE0jnEvLVXTTWmtIepay+p4UiIwaaDdDNO4ug2MurxAGnf1jw/Sgqobw
	6JRXU55YiarXxvTV/uNjxublR05JWgBWnOfPXD+wBdd/DObEfJ8L3dm8J7lmjhMUPeKBoY7P65hSZ
	FSOgMjD+aGc6EAociWZ9hD7SwPjRCk488rSfI0T2mso/oeuexzoxC9KI8MqUoPuPrfFmvsNCdXsmX
	1lwBvwZL2mQcnYSU0V90yQ95sNalbU19B6OAJvLtSIXQjkf/aNONKlPANN94k590UEiBAMYk0vwt/
	d6DZym8w==;
From: Heiko Stuebner <heiko@sntech.de>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Praneeth Balasubramanian <praneethb2002@gmail.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	stable@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] clk: rockchip: Do not gate rk3066 PLLs when the GRF regmap is missing
Date: Tue,  8 Dec 2026 00:41:31 +0100
Message-ID: <179668688588.2247511.13115629835497034144.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205083117.2603316-1-praneethb2002@gmail.com>
References: <20261205083117.2603316-1-praneethb2002@gmail.com>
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


On Sat, 05 Dec 2026 00:31:17 -0800, Praneeth Balasubramanian wrote:
> The rockchip,grf property of the RK3188, RK3288 and RK3368 CRU nodes is
> optional in the DT bindings. When it is absent,
> syscon_regmap_lookup_by_phandle() stores an error pointer in ctx->grf.
> For rk3066-type PLLs the registration code then selects the no-rate ops.
> Those ops still install the .enable callback.
> rockchip_rk3066_pll_enable() calls rockchip_pll_wait_lock(), which
> passes the error pointer to regmap_read_poll_timeout(). All in-tree DTs
> set the property, so this needs an out-of-tree DT.
> 
> [...]

Applied, thanks!

[1/1] clk: rockchip: Do not gate rk3066 PLLs when the GRF regmap is missing
      commit: edff9a0b85ff7e3091b52e4cd8a3c1776ff0c4c4

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>
