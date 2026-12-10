Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904277;
	b=zXwWmbb3EBzQyFJObzIj6kJsNY74Np669ny/IA7+D5dDzHJeDu93iLd/K1xQVLkNQZz1
	 kxftXS2J5gwTZQOxHYw/caWak10bbiMZAZkLvGRRyfh91X97q1zNGLgroqEiqHW2xwNQv
	 laJEzhlQZX1is9nOgXtsu71oYFh0p59L/mwtq3t5NjMzPtsTMWWK9fP/q8Dr0OJybNdxo
	 0szB7bAOja0Q1k3F/1DXASqB+DDyWHo4xRZiMWt1hzjoxWvQxIJR2B592KsPu5WjY+TkP
	 hpwWXIctlS94PZW4HctkIFCjFUl6O3IKmAne8HyAwPXA661d+ysOXYBSt/PM99m5NNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904277;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=x6U9y6tO7Rz4r8P4QXevvQtYWfkG3cZWeLAXDfdh420=;
	b=ps4twHoS7C1hGD4YA7+w4IraTWBDyFaNGnmf6/DTt0ORQLB0TYKeQU73tYj1FanV/N0a
	 2ZC/UyzIpQkE4/vcwuDxFsMfz8+4IkMUwytr5SJWfScxCn0jCPSU6oTa1UQpeWQ10EllF
	 qhU3X1fBSvS8oWnyynO+OrT4OhTR6BSOWxzacWuKW+FAkDMBgFtyu/M3mWvAvoZJjfBUz
	 YI6hKcZW2RfEZGK6/6OrF2D3w865okcZqYPmG5m+x5M4cJ/Uh30BaT9K7xxjbFBfn3Nxj
	 c1GDmJp62sNfGACrGWOcdjyc2sdzQOiQOlJyl9I9n3bAvCJbG9pBmGdQPv+J6/o6QGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JTQtwZ5b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6F01606A325;
	Thu, 10 Dec 2026 12:04:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JTQtwZ5b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C56631F00A04;
	Thu, 10 Dec 2026 12:04:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904277;
	bh=x6U9y6tO7Rz4r8P4QXevvQtYWfkG3cZWeLAXDfdh420=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JTQtwZ5b+LZUWdB2kgVM8AZlD/xVq+mue2sI9oOdQYZVICX2QXjoSNj7XvZoBxVQr
	 5l41Df0+KbHsc2lNeCKGrjl1n3APqoZ3sDUVW7kkaynXr/OauGLOBZDs+dRD4hejXD
	 Ha1kDF7UTmbXeXdsKxZSJm7AvJJ/t6go/nfkVg6mo+Bl+PPnn3NX+cZuhpBEC0muvC
	 C7I2obfTJBP3UbGmNfcibC0S4tO4vAP5Vo7yvibHHv/f00LQr1TWNv8TmsjASbmc+9
	 1VNmndUlRPaZL4VI8dBSTUYgb5kisMbI5mz8ovq2f8Ng92rfJ2OtxMiqy35i8ojOBI
	 0Cyj4/RMNlEjQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Paul Cercueil <paul@crapouillou.net>,
	Harvey Hunt <harveyhuntnexus@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mips@vger.kernel.org,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 02/10] mtd: rawnand: ingenic: Return corrected bitflip count in jz4725b_correct()
Date: Thu, 10 Dec 2026 12:03:26 +0000
Message-ID: <20261210120417.2190495-3-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210120417.2190495-1-lee@kernel.org>
References: <20261210120417.2190495-1-lee@kernel.org>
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

After correcting bitflips in jz4725b_correct(), ret still holds the 0
returned by jz4725b_bch_wait_complete(), so the function always returns
0 instead of the number of corrected bitflips.  This prevents the MTD
core and UBI from tracking corrected bitflips and scrubbing degrading
blocks.

Assign ret = errors after completing the correction loop, matching
jz4780_correct().

Fixes: 3e6ac2ad90b3 ("mtd: rawnand: ingenic: Add support for the JZ4725B")
Closes: https://sashiko.dev/#/bug/linux-5dc2808f-fde8-49c6-bb9d-c4a5661ec11e
Cc: stable@vger.kernel.org
Reviewed-by: Paul Cercueil <paul@crapouillou.net>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Collect Reviewed-by tag from Paul Cercueil
 drivers/mtd/nand/raw/ingenic/jz4725b_bch.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/mtd/nand/raw/ingenic/jz4725b_bch.c b/drivers/mtd/nand/raw/ingenic/jz4725b_bch.c
index 7e0e4c9c43b0..d8a1305426e2 100644
--- a/drivers/mtd/nand/raw/ingenic/jz4725b_bch.c
+++ b/drivers/mtd/nand/raw/ingenic/jz4725b_bch.c
@@ -266,6 +266,8 @@ static int jz4725b_correct(struct ingenic_ecc *bch,
 		buf[(bit >> 3)] ^= BIT(bit & 0x7);
 	}
 
+	ret = errors;
+
 out:
 	jz4725b_bch_disable(bch);
 	mutex_unlock(&bch->lock);
-- 
2.56.1.987.g2ec0ab4260-goog

