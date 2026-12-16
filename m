Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385478;
	b=ooR5S5rsZkRGRH548miSMC+0W7A5wH/OVKybtqziUYvjM1DEZdnnL3Nqe6Vx00jLhDal
	 JJs9Nq1hhGXchQuBz56AUQJon1MfM0FnY5QOGsccTaVk6Gg+LP9qRZWt4kxIKh1d2Yfd9
	 Ei3za+2AU8rrASBz78dHAl5Va24gWruQqXKop7gpypuO1wVCpw3NjufQy3kEo2CX97aI8
	 tIKn0FH3TTEfx5f+kinbcsq/HsMNVxNkcBlo0V2KnIjUJYjB3RgRjFHqFSvuYtbpLnVqO
	 AIlCeXt3lBk8y5FUQ+PeG/AjsBRIKHJXOLTmsDi0Lt8v46+55Wkfv4Lb2Va5sCOWsnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385478;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ccJzICO+2yd5lyKcRZlipwV+QdjHIn3w2iGEABVUcog=;
	b=b5zAveUQkmHAM0L2D/GPFqOxhO9XiIqxbm9PUf9FVDZ+ddimYRclDXEiTm6Ac01to/bs
	 3qdDp829XQX+zRaX3SwKK3JwCcAzhC2NkjahMqBVtxoyvn3c5yXsT11AwFYub1Y/4kiCy
	 oMeKoBkhzMlUu+FVxfEKKSJnJfNytWHqs3W/H3EoNqpXPYm2kUOT0PUZznuaXaKtdCrG8
	 Clgoka10CHsSXAZRgfjb6P/iFBJBkeXVOci+mY098buJ8fiBPnLunJAZPRuvDJs976ztt
	 fMFtkMuev2z46soQzCIZUsS24BAXmJLKZ62l1lL6JxfboD9MY93HTegu5E97tHbMmEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fcrqkiQW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB936606A33B
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:44:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fcrqkiQW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABA041F01566;
	Wed, 16 Dec 2026 01:44:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385478;
	bh=ccJzICO+2yd5lyKcRZlipwV+QdjHIn3w2iGEABVUcog=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fcrqkiQWYKGqDCz0k8CFKYLJuO5UgTEiHioOaDz6QIeUKAUQqwnv6pr1hh1sr7f+c
	 F/RtnGrNlXTdLJh+RwS5QmJsmvrtvdmJFU9CoetTboZjBXPTo9OYOj2DtSzsKWh6pq
	 Uq7JyEQeIiMC0rebcZt3YCwYyaawnaABaR39XZfHA+XrbMIUohRzSxMhKP3P3ngC3/
	 TZK2T0aF5+kO9J2jWr7bmmmJLcWOGHCCYHV05+lxl9k5RTrLGbmt36XUQSf4Puk38T
	 IxaQhfuABb2Aq+cwjZu/atl73N5fB1c+o5809dH+ST6+XCed34x6N/rFc6pj6chFHA
	 qVmTJinQ1uAOw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Biju Das <biju.das.jz@bp.renesas.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/5] serial: sh-sci: Drop extra lines
Date: Tue, 15 Dec 2026 20:44:32 -0500
Message-ID: <20261216014428.1438628-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216014428.1438628-1-sashal@kernel.org>
References: <2026121516-construct-subfloor-250b@gregkh>
 <20261216014428.1438628-1-sashal@kernel.org>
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

From: Biju Das <biju.das.jz@bp.renesas.com>

[ Upstream commit c17db4d06cabc7746d48d99c6245d19bd55077d4 ]

Shorten the number lines in sci_init_clocks() by fitting the error
messages within an 100-character length limit.

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
Tested-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Link: https://patch.msgid.link/20251129164325.209213-7-biju.das.jz@bp.renesas.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Stable-dep-of: 36a24da14378 ("tty: serial: sh-sci: set the RSCI RX FIFO trigger to half the FIFO on T2H")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/tty/serial/sh-sci.c | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/drivers/tty/serial/sh-sci.c b/drivers/tty/serial/sh-sci.c
index 692b239522f86..ed6b7cbb9fdb8 100644
--- a/drivers/tty/serial/sh-sci.c
+++ b/drivers/tty/serial/sh-sci.c
@@ -3012,11 +3012,8 @@ static int sci_init_clocks(struct sci_port *sci_port, struct device *dev)
 			return PTR_ERR(clk);
 
 		if (!clk && sci_port->type == SCI_PORT_RSCI &&
-		    (i == SCI_FCK || i == SCI_BRG_INT)) {
-			return dev_err_probe(dev, -ENODEV,
-					     "failed to get %s\n",
-					     name);
-		}
+		    (i == SCI_FCK || i == SCI_BRG_INT))
+			return dev_err_probe(dev, -ENODEV, "failed to get %s\n", name);
 
 		if (!clk && i == SCI_FCK) {
 			/*
@@ -3026,16 +3023,13 @@ static int sci_init_clocks(struct sci_port *sci_port, struct device *dev)
 			 */
 			clk = devm_clk_get(dev, "peripheral_clk");
 			if (IS_ERR(clk))
-				return dev_err_probe(dev, PTR_ERR(clk),
-						     "failed to get %s\n",
-						     name);
+				return dev_err_probe(dev, PTR_ERR(clk), "failed to get %s\n", name);
 		}
 
 		if (!clk)
 			dev_dbg(dev, "failed to get %s\n", name);
 		else
-			dev_dbg(dev, "clk %s is %pC rate %lu\n", name,
-				clk, clk_get_rate(clk));
+			dev_dbg(dev, "clk %s is %pC rate %lu\n", name, clk, clk_get_rate(clk));
 		sci_port->clks[i] = clk;
 	}
 	return 0;
-- 
2.53.0

