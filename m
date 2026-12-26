Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798308217;
	b=ZgnZ6ahfOEF8Xl3ulq1B71VuWFIoHfSKJWgfA6F8GqeutikkPh0n/FLIGLzpLhD9wA4O
	 zoiTnzOneykLFJxMEb9SwJCowwrs+w4VmAqJ2MXE7qI2O28KkM5fUzQZGDH7ibtf/qgGr
	 gJhcRV6KFr7X6vJdIfKXE1pDSfCI1gFLwXpYisCaNbYOZj5Ee3qGpXgEyt/sO4y7lzp/D
	 HEf45QaEeosGhGgb3EKhLq2LL5DZzgnCeVF+raXxuFZxjBSE0TY1ujhPuu8UN0eZSIWwx
	 3TlyxE3Qs92bPHy0FOHTNm8GE50QQDIKE3YXA5HBylp4NtpZbqlvuv14zQxcwTUOWkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308217;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KkREIRPfgSn+RQdRlxdFowu97y/FonEJRwI1tHcz2Jk=;
	b=vjH3qY1JqNmrK/9KgbyzEkJxFbM4f+QgDxQcrf0gjldLi8VFWjCHHBwUt8QE74PEi9Kr
	 FU98jur/DhkpNZ5RiuHrkZ+tFomXnn1qnMX7HaI6SNRer4los9dvqhAbi63GdDi+jKnxb
	 1dEVNiUuJi2RDzHxaqGTuNv2OruCNJHBQpy4wimc2DdDzYfwlsMxdPq0wJ30aF51wVa72
	 M3Dm8H4ou/y5yCAbWb9xUWQJno4VcFzfgUn2UdL+MmfFvgYSJoLXMrt48RcbhEPMmFO+Z
	 MLnv428e2CjBB5DpSB0m5QY6V1tb6+iGt9VNWyZTVv2Rjuf4r+pzczK5sgmOfn2hlbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fyXSYQrN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9162F606A32A;
	Sat, 26 Dec 2026 18:03:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fyXSYQrN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798308217;
	b=THHc2dyh2SFlPomTinFl4TIPGqsj5Qz9QzHuXc00TE9Rpgk2j4SDL1MnPdIop2vfDxeC
	 JeTuHb1+Rresyv9ouHr160MoKOxULGe/OoRn8ow+0dEZGXnoq3xSRXfQA9BLOqO0dhMY+
	 yo8nb9nFo3ZRdjEq2eH0fDlIndwu3I4guTDi1KvRSwzDANuK0eIqOrxCdD7cYn9KBUw7w
	 CKfANfJYqebucAOqaVj+HoyoegadMpol8DGJG8ts6r7biiYM/SUUHYcq8SQl8LuSYma/y
	 YfZv7znQ/GtFr8csoAH6XcDb5lbWekgtqDqrJ9C5D0Due5cAT3dLnryZEzTEwcCLFfw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798308217;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KkREIRPfgSn+RQdRlxdFowu97y/FonEJRwI1tHcz2Jk=;
	b=AFPMiJ50tlQBSTKcEeq3eeZhNOj+dHj//8iHkOvAZjw4C0QN73i/bZb6h3wXc/d5S4pv
	 VCNBb1Z+CSP3FqTpxAWGzZQrPMw5l93ptmC7a+m5c04rAzTaopD+5h6f5qcjEKbaNzr/V
	 5Zy6QYAbLDTmS+2DOZdUQx4kVBvYQcsHe36svXPrIYGVFhb3yAgq0ZXyZg5Fbw+9+Zs8/
	 NFwGe0moPK5jZBG3CrXerPVg7YpPH5npiBkpn4ETY9L+5M5gt7pQx6r+IRoT3rLZu9LtR
	 HMOb7ihlLYXJpK09SkxyzGNpmjp9XFezMI6UMMWgRdgiNYYgtM8dAvi6enWrXxNJGtg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EACFA1F000DE;
	Sat, 26 Dec 2026 18:03:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798308217;
	bh=KkREIRPfgSn+RQdRlxdFowu97y/FonEJRwI1tHcz2Jk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fyXSYQrNAA6evs+F64V/npGz5kYeh3xorteDg8yhu/QerEt8TReJC/oH0c7xKRvVb
	 hovJdrRdaxRbmg8zchGz5dLlbh8cCCxEjWC+iapqGth4OpbT8Hbbd1MGqbPqYx1Bgc
	 4IWDnJjn2+HIsp+TuG0fYeR0nR6AlJuoWwCpE95x7lI1VtWxIj1HJgIDUisnEgyy1E
	 icZdfvn6Jv1E589YpWGG5NL35HAp1kL/b5Z7RQRPqZnEU8wWQwv1FiwnkUirCuAxQx
	 J/UEtT4uE7dWCdZFh6A57FmaXu94eIT2OwAWDFo7t74hA309xjxD+oRDjtwMlizwwr
	 4RPyc0ZJzJ23g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7750357DB9;
	Sat, 26 Dec 2026 18:03:36 +0000 (UTC)
From: Bin Kong via B4 Relay <devnull+0x200kb.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 02:03:35 +0800
Subject: [PATCH 2/2] clk: qcom: clk-rcg: Round up divider in clk_rcg_esc
 ops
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
Message-Id: <20261227-lumia-03-clk-rcg-dsi-v1-2-92ddf380ee8b@gmail.com>
References: <20261227-lumia-03-clk-rcg-dsi-v1-0-92ddf380ee8b@gmail.com>
In-Reply-To: <20261227-lumia-03-clk-rcg-dsi-v1-0-92ddf380ee8b@gmail.com>
To: Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Bjorn Andersson <andersson@kernel.org>, Stephen Boyd <sboyd@kernel.org>
Cc: linux-kernel@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>, 
 linux-clk@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 stable@vger.kernel.org, Bin Kong <0x200kb@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798308215; l=1494;
 i=0x200kb@gmail.com; s=lumia-b4; h=from:subject:message-id;
 bh=ksIyWC/nSZXITe69k45Wfk3iXxm6TbGM3L03PYR/vDU=;
 b=FA49STEQkvhHr+kivi28PlsLvflPDzgAfOPJ+T0ZL5vJyl02tSQ1VDNV/eVBxHfaqeVKv7Kkx
 0OziXMqAGF+DLJTw9Lo3by8QI2Oysp3zWu5M2E7+gZnCAm4nWcUPhLy
X-Developer-Key: i=0x200kb@gmail.com; a=ed25519;
 pk=JxrXstI7t0Ch0PtgQy9T7B6frkqCxfLPD8H4RK9kxxU=
X-Endpoint-Received: by B4 Relay for 0x200kb@gmail.com/lumia-b4 with
 auth_id=1779
X-Original-From: Bin Kong <0x200kb@gmail.com>
Reply-To: 0x200kb@gmail.com
Content-Transfer-Encoding: 7bit

From: Bin Kong <0x200kb@gmail.com>

clk_rcg_esc_determine_rate() and clk_rcg_esc_set_rate() compute the
pre-divider using truncating division (src_rate / rate). When the parent
rate is not an integer multiple of the requested escape rate, the
resulting divider is too small and produces an escape clock above the
requested rate, violating the 20 MHz MIPI DSI LP escape clock limit.

Use DIV_ROUND_UP() in both functions so the resulting clock stays at or
below the requested rate.

Tested on Nokia Lumia 1020 (MSM8960 DSI0 command-mode display).

Fixes: d8aa2beed870 ("clk: qcom: clk-rcg: Add customized clk_ops for DSI RCGs")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Kong <0x200kb@gmail.com>
---
 drivers/clk/qcom/clk-rcg.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/qcom/clk-rcg.c b/drivers/clk/qcom/clk-rcg.c
index 4c47e8b85..97d9c0077 100644
--- a/drivers/clk/qcom/clk-rcg.c
+++ b/drivers/clk/qcom/clk-rcg.c
@@ -691,7 +691,7 @@ static int clk_rcg_esc_determine_rate(struct clk_hw *hw,
 
 	src_rate = clk_hw_get_rate(req->best_parent_hw);
 
-	div = src_rate / req->rate;
+	div = DIV_ROUND_UP(src_rate, req->rate);
 
 	if (div >= 1 && div <= pre_div_max) {
 		req->best_parent_rate = src_rate;
@@ -728,7 +728,7 @@ static int clk_rcg_esc_set_rate(struct clk_hw *hw, unsigned long rate,
 		}
 	}
 
-	div = parent_rate / rate;
+	div = DIV_ROUND_UP(parent_rate, rate);
 
 	if (div >= 1 && div <= pre_div_max) {
 		f.pre_div = div;

-- 
2.52.1


