Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921936;
	b=WgOiLKsseWFDloi3EejEsUky+74IfGQbF8wUi/eRbme02ngRD+Be3JTCSJeUx6vBVGS7
	 7DQEJ3sOo1T87XZNCVuY4EX2sUdBwTkr24HB2gd8x0wbiXWRhULmBgf4GvdX2zYYH05Bx
	 3WEQcScRI+9tvn62TQ0G4zGbAF6c0lsgiyxEpP6Yk1T8LWeGFblkyyafwAUV8BK5tvAn/
	 fcDggPFeY/9CZdXAYGLeiJZlF3dsqV6dnTbaW4PyoZZ+YpLGw6FUXhDIoqSfBN/RCIV1B
	 j555mtITXmcl2FgHZfiWtPE+WHNuOVrtXnbu2hbaZS7eBJcUVPIBLPU6CpKV/krVgHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921936;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9k3HGErUkunhOF9gc7KIr8pnEPWxonRO5iIHtw9asos=;
	b=DD6J5vUC56PU8hu3zsnnvLEtAx30LvgM4c4UoGvfmWu3QBHfvpa4UkHrWCEhnzCNmGV5
	 L+7bYXhrdmxQCaoxIGkoKoRQd73nWzsd2F43FzL6E/e19gN/sWLL/JCnu3uxNWKrLX7U1
	 frkpAQfUKCwr4xaoo7YoPthJ8WzcQSRM2ima8ESXRReyLn0aYG84PyuY59cOhrUD2A3JU
	 Mq0cmgouCvd1szbiBME6BWMUPt7yOEk4Mg5nAKTJWQL8qGNbpwKjMnQ2xk/6lTX+3Rx1Q
	 Bx1mqujCCoNRzcMZ2v/ipvFkeMzhjnItf/Jllc1cquDE3xWzxkpiqOQBjU32dfkTwVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WPuUCAG4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCF60606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:58:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WPuUCAG4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43A681F00936;
	Thu, 10 Dec 2026 16:58:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921936;
	bh=9k3HGErUkunhOF9gc7KIr8pnEPWxonRO5iIHtw9asos=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WPuUCAG4HtfAL+Ru4VWFflQKcQ7fQ995ABXxne9i2czFeknATFpsTVx4L35vWvD7N
	 PaoTwP+Wd1RSmkMdDSqjT1xnt7LPnv82RmXQY8fw8Ia7uk7yV4KYAm0DXhfqQjv4Nk
	 UbEsUcvWBU4bz5eJ5SCLnOoQr99TzraT1bPHmvyXnEuxdYGef/idgHyuJd5yjEJnwl
	 KHhDmsjUgMnGrN34QHiM7vTDhCK9M+NYlETeDdYiBvM78+/3EX1xClDdeGwP4KRQy+
	 Jo3IVKP4SjZn50IneLcRvuKlCKTlxTqU8AL+AANmiUOF46ZWUE3dtIDH7eGBCBaSv2
	 xN6rrLbzzqF0Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Yao Zi <me@ziyao.cc>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] pmdomain: rockchip: Only put clocks that have been successfully obtained
Date: Thu, 10 Dec 2026 11:58:54 -0500
Message-ID: <20261210165847.3899989-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121059-pamphlet-making-ef44@gregkh>
References: <2026121059-pamphlet-making-ef44@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Yao Zi <me@ziyao.cc>

[ Upstream commit c671660ea0afeada9b6694a5a25a276bbb81e2dc ]

Since pd->num_clks represents the number of clocks described in
devicetree, invoking clk_bulk_put() with it will put invalid pointers
when some clocks cannot be obtained, triggering a warning in CCF like,

  WARNING: drivers/clk/clk.c:4844 at __clk_put+0xf8/0x12c, CPU#0: swapper/0/1
  Call trace:
    __clk_put+0xf8/0x12c (P)
    clk_put+0x10/0x20
    clk_bulk_put+0x38/0x60
    rockchip_pm_add_one_domain+0x2b0/0x468
    rockchip_pm_domain_probe+0xd4/0x2f0
    platform_probe+0x80/0xac
    ...

Invoke clk_bulk_put() with the counter used in the loop of obtaining
clocks instead.

Fixes: d8b384777066 ("pmdomain: rockchip: fix clock leak on domain probe failure")
Cc: stable@vger.kernel.org
Signed-off-by: Yao Zi <me@ziyao.cc>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/soc/rockchip/pm_domains.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/soc/rockchip/pm_domains.c b/drivers/soc/rockchip/pm_domains.c
index 2697977cf24c3..7f20fea08dacc 100644
--- a/drivers/soc/rockchip/pm_domains.c
+++ b/drivers/soc/rockchip/pm_domains.c
@@ -667,7 +667,7 @@ static int rockchip_pm_add_one_domain(struct rockchip_pmu *pmu,
 err_unprepare_clocks:
 	clk_bulk_unprepare(pd->num_clks, pd->clks);
 err_put_clocks:
-	clk_bulk_put(pd->num_clks, pd->clks);
+	clk_bulk_put(i, pd->clks);
 	return error;
 }
 
-- 
2.53.0

