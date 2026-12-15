Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797338891;
	b=W9tMfuBRvyibPMxEZTkqRzH6a5azAs7diku1sXtWsimNNd5aBTYqAwSFGbHTmIC+WYyJ
	 /xywTl7FHk4w61vpzGpiuCUc6yKz5d63VDEwN9Z4JdC6dcG4c7qe4b/TzVS4esRyLHhEF
	 cZJSB/h/gLvLhGcAoQgmjJcmS98DsnGWAHDfDUA9QfkiP5d7WsOPi1ZKg8ylX8l1wehCJ
	 sFVxFiM7W0mdD77f1gt5BzbnQMeTdFZs9hbSZYC3iayqg9ZggRR+xsi1EbpGG1jWGpiY6
	 v3Y4B/sLz9GYGWioWCY8nAxgfyz/VfLUpyJ01MdwyDmKaHwRxksQjgqBQUgJNfoksAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338891;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fi8dio12ht75UoX45VndZW2DgGbXAzJ6drfmRSQbVag=;
	b=f4J4TmchEjakza95+EqCwABUjhK+5TE5MfZ10O8/hUI5gbix9zEPIcZHOzXEPX7I8ILF
	 votLoXBKecIs8/vqwd29LiP2JUzyW63hjdSz2Ej/WSOmAcTyKhGxOjkDeoo5eWIdwuknX
	 Xjt8ZTviSvl+jTN+XesKD1Afuzr3ycQhCtMHtes8j2qb/uZ7yWtYp4516IpateHB8NgFb
	 zz9VTUxdCfMvnH4MggcgjTQE/mnt15zc4ZrKnceVeY7Ww7fNuiCAig0cFqzrFjH5xPYIa
	 I5s+iMa0twiMzVFShtuPdueDDM4Jov21qexKaXcH2gCiphfQDcq2TlOP4LqaquGnuXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G8IBvXEg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 569F6606A682;
	Tue, 15 Dec 2026 12:48:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G8IBvXEg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797338890;
	b=G9fOe8Qmq2bT+mhPfKdLgMT//VrUyIgwRS47CsuZLZuhSAvGsj2QzU6gi2Cj5VtP0S+K
	 2x3gkK4DllA+E1II/fz7WuXGYNYORdGVUyLA4bTgiWBlctR8BXHCCLO/X01iXLE9plrtk
	 Rfsx5vI7Rh17AS6ZQ6hBnHSCWu8RUMWIqa8sKBmFTQDB0ozdAz3YAUmuR1L8qcAX/PcLI
	 FJuLAamR3Q1zs+ECYXwad/rXdQxRlCS1wyl2aS7j+Na7o/xNuRrt/rquUeg7G8nKlQsP3
	 HfusA11v4ImLj7PlLkej7xH3AN5BjnhK6HBdZsIAEzXh8CsgBDpVZU2ZXiYPtWGeeEA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797338890;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fi8dio12ht75UoX45VndZW2DgGbXAzJ6drfmRSQbVag=;
	b=uO49L4T+mY0H3XkpOa3SAqYpMz8k+LAqSInp0xcYJjRY0cCf4EiOYs50QuxQW7IFmwol
	 0C+4k3qbneaXB9Q9DidGxO7bjs454nFWVc2iOpPLvYSVe2FPdsmvOyN9dnLT2EoJBq+jP
	 C6pzGz3nRdzwQvM14n6ph/tF8HTHhTH5cfn+cbUq6WJalSdhgXf6bkZG9FqO5SJNQsrlv
	 vBq77HgvpjhV1ZdEd9RwYnDsPdXqNjkM+nYgJ3DBYzrbCRyP3x2IpxdvnHcUBKF0srjxX
	 9WvHzAryRfo/rCnaroHGOF7ows0NLsJkxzMlhkIjgA4+EChwQH9phLdEy95pj3zgoCQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 774FF1F00936;
	Tue, 15 Dec 2026 12:48:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338890;
	bh=fi8dio12ht75UoX45VndZW2DgGbXAzJ6drfmRSQbVag=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=G8IBvXEgGUftjHZ427RzkAicvw4bG/sM+KhnLWi2R9ZzLfkFQ3fkqrz2qCBRJtmgU
	 fLjGzWadR0OJO/RNtUJGPRWF+kXLZAHXDh09UbNgGAWFjvRE7XlmKLLCbmgNupSSIR
	 11sWx8g/c8t5fETXuKbuVJfgWDrT83+rdp417UCts1D11ffIDZWbi03tV6GHOK5wOW
	 rahhLAl74+5eMSNw2loeaqnyU1s9BAPcwFFt6DJMIttQxMj9mzT3tEhJqvBgGW8A0d
	 6oauN+ZpDrckEE1amozhV9mpnXziJXNYLMj81CUy5eVBZvkWCZHEaYRIAyn7mzIlK0
	 ah9ViTQNiCYyQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 077B054127;
	Tue, 15 Dec 2026 12:48:10 +0000 (UTC)
From: Minase Ray via B4 Relay <devnull+nemu1.2500.o.o.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 21:48:10 +0900
Subject: [PATCH] media: i2c: s5k3m5: Fix crop height returned by
 get_selection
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
Message-Id: <20261215-s5k3m5-crop-height-v1-1-14caaeec6914@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBCF4auUWTuQjEbEq4iLJh2bsTQtmShCy
 d0bdfnxeP8GyllY4dptkPktKktqsIcOQuzTyChDM5ChsyXrUN10nB2GvKwYWcZY8OJObTTkjbH
 Qjmvmh3x+0dv9b335J4fyLUGtO1Ilz4Z2AAAA
X-Change-ID: 20261215-s5k3m5-crop-height-85426102b001
To: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, stable@vger.kernel.org, 
 Minase Ray <nemu1.2500.o.o@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797338889; l=1198;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=gxC5h2SX3KJP2otdzQdxKSgywQuBsECEKknP8DwFV30=;
 b=GQwSUOYAwJbDJCNnALs4TQTHQKqUs5anEgWV7UezcVSBbVvgKlOv2Rfm7RlLr4TZyjy3fBPZJ
 CWp5JtK9l38CXGIDny+7Lo0RM6r/5cO4Nsg8Z3uOkT3PbHeLsT/GTwG
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=
X-Endpoint-Received: by B4 Relay for nemu1.2500.o.o@gmail.com/20261215 with
 auth_id=1884
X-Original-From: Minase Ray <nemu1.2500.o.o@gmail.com>
Reply-To: nemu1.2500.o.o@gmail.com
Content-Transfer-Encoding: 7bit

From: Minase Ray <nemu1.2500.o.o@gmail.com>

s5k3m5_get_selection() assigns the mode width to the height of the
rectangle, so userspace gets a wrong height for both the crop rectangle
and the crop bounds.

Return the mode height instead.

Found by code inspection with the help of Claude Code, which also
drafted the fix and this message.

Fixes: 7d402666094c ("media: i2c: Add Samsung S5K3M5 13MP camera sensor driver")
Cc: stable@vger.kernel.org
Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
 drivers/media/i2c/s5k3m5.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/i2c/s5k3m5.c b/drivers/media/i2c/s5k3m5.c
index eb08a386c..9f4348a66 100644
--- a/drivers/media/i2c/s5k3m5.c
+++ b/drivers/media/i2c/s5k3m5.c
@@ -1054,7 +1054,7 @@ static int s5k3m5_get_selection(struct v4l2_subdev *sd,
 		sel->r.left = 0;
 		sel->r.top = 0;
 		sel->r.width = s5k3m5->mode->width;
-		sel->r.height = s5k3m5->mode->width;
+		sel->r.height = s5k3m5->mode->height;
 		return 0;
 	default:
 		return -EINVAL;

---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-s5k3m5-crop-height-85426102b001

Best regards,
--  
Minase Ray <nemu1.2500.o.o@gmail.com>


