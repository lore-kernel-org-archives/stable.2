Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797531293;
	b=znOkGMZGzh74POXQmAapOpt2yvD0NiVGjMhNhgFyzIrPOjEv8OoXd+O+qvtvL0KCemQs
	 RFkVidBbMUlwb61iQc5bqF0M5glHB6A1ypEptG+kgfK4+zvhPPMyY0kPmSvf5ZLzJ/D2j
	 Ht04Qy1FxUMtUGvrnM6FxT7Q+Z8i5z3E4Uou1zSaoFYpFQ/wMSXnBwxN76XAqf02MAAuW
	 Oms/V+RYzdOSrZ0KWFsU/cCH4q39K7g6XyYJzvdBTlqYZzb99e51n/flICxloY7OwKXb6
	 xHU9QviSVI7cbTZxqt80rqRUGpeX1awvbuD6YmOVAKdX7nfZpF4UFvD6LPeiGRJcyAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531293;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xSUn/DKt6TATVi80MHGSjrf7zijn6V1CKdCILeNJH54=;
	b=tDIFr3jQrhLqdxWhYQ8Q7mB1DVNod+/JENvR6RDxOrjz6l2bQ3dD5TM6jGtp6xQxeelF
	 ssOVHUA6Ea6arUl4wAGPGI3NQQViJTNtVu35d5SNg0MFcG17xKTp00/DHhLjoBTduS45r
	 2kSVHmNzn9U6EVHcLmGKEpAuF5UX+dCuazzA9YfTDlh4dTt1XM49Z/6poTIp6dbG0bHp1
	 Z99SFXrUw9sVuZzq8GXuWKbeWAueP7BXeTwTdjL99A61g/oerdQAWwuftDfXnPMDKPbdx
	 FMhGihUwNMscuF/iQV/Cdk+587KvAWHcOQ4C9Q/vsd+o1g4tlQciAwt92brdW/rfunA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9S8EXOi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3D4E606A32E;
	Thu, 17 Dec 2026 18:14:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9S8EXOi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797531292;
	b=pxKGiQnd3IJZ8VaRt64vONGWjIVtOunBrfc1hiwbj1qoS+QxxYVIuqBBJ7vaqKTvsDjq
	 IsUpqZuUk4tiL46svQQotjm4cyfXAjzPxpB7R3YJO3wpsVUyAQnJCcXwsqB4NHR4yCLeZ
	 SMksOyF4jJmG8JLFGELgdHQ2ZyV7W4KtT5OTMc5ZdfaxoeemTqxsoAhmTHBqJImNVaxtu
	 YT8N7dxutoYZL9H6NCk7Rk9N+le+P1SMyarnxy7Ef14rVIzEhP+Dl0fa2//+fUUZ9ys+L
	 /54p9iRPJJp3JMYTz5fXu8cTNd9mJyORQeR48upx34bywUM3zy0eiA1uPpUPpJHjhFg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797531292;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xSUn/DKt6TATVi80MHGSjrf7zijn6V1CKdCILeNJH54=;
	b=krVV03MeJGI3DALKYcokQTcgoZi/006+6/jUNt3sG4cl5nt5qnNYXD0n+Np3igJi/mhc
	 6FWF/k1ImrU12gWgkPjyxrVofyQirjvyGzXSC9abt1yEkSFHusMGPNQN4QIPKM3O8SWO4
	 RkIpWowsU2nXKUdk/KNzc940CmO2sEdkekzEpB7EXJp9EBSG4xmO1F0hl6hYtpvwTv7X8
	 jiyrVx8C2k2x1OansSodBI6g5kcnXwaVQKAhQX2Rby4oPtIbkrBdUkBgNMrKnuo6YzCmy
	 u0dN9dGytimgkCxuNLM7CrKIV+11fV86s2IgcY9IBwSB/MLFPgY1H34SxCarICnEbOw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 46DC91F000DC;
	Thu, 17 Dec 2026 18:14:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531292;
	bh=xSUn/DKt6TATVi80MHGSjrf7zijn6V1CKdCILeNJH54=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=E9S8EXOiLh9pN0RzZOA10pchzPwg/ONYv2WSybYgHw72gWeCTXNIGDbraoY81WaSI
	 WTp6zS5JuLJbV24kVrp5DYguP3M6yJ6xhjxP7RR1G+fWTDTx5cFwASbR4iadpWT9pe
	 9e8GRv+U9WK+ZcZvifIHB9eR/r4hH94NoVcNGdRlt/Ga1NFc5RWHQPpZAhGFhiv2b7
	 cAvkOu/4ypYWDNRqP+3flbYMfKpYxMs66MbD7S8AGS+Hf4RFaiR8iYYhGb+8WfHt5n
	 6YAWySZySgmsNBIii5gb136nXgH4fskFU7wNUr0l89RdowEFNCDU+YWKdYkaCsZhEB
	 C/JOci31vjiPA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CCC98411C6;
	Thu, 17 Dec 2026 18:14:51 +0000 (UTC)
From: Minase Ray via B4 Relay <devnull+nemu1.2500.o.o.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 03:14:52 +0900
Subject: [PATCH 2/2] memory: pl172: Remove child devices on driver unbind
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
Message-Id: <20261218-memory-remove-children-v1-2-5c248f734472@gmail.com>
References: <20261218-memory-remove-children-v1-0-5c248f734472@gmail.com>
In-Reply-To: <20261218-memory-remove-children-v1-0-5c248f734472@gmail.com>
To: Santosh Shilimkar <ssantosh@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-kernel@vger.kernel.org, Minase Ray <nemu1.2500.o.o@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797531290; l=1892;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=xG3nQXEFRhNMpFdszFJ5k+cQzM1idAIhPgXovRAlBfU=;
 b=wfP1cbr1pNVrCT9sYfwhR4a+uRRgJqV6esIQvWGI0Mdqny4LJVW9HJZcB4OtJdB7XCkWBe7Yb
 dZW7cw+RqDpAH3Si6bZoPpramQHWlGy75mk3akSKFvXq/OqKpEgWZ7F
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=
X-Endpoint-Received: by B4 Relay for nemu1.2500.o.o@gmail.com/20261215 with
 auth_id=1884
X-Original-From: Minase Ray <nemu1.2500.o.o@gmail.com>
Reply-To: nemu1.2500.o.o@gmail.com
Content-Transfer-Encoding: 7bit

From: Minase Ray <nemu1.2500.o.o@gmail.com>

The driver creates a device for everything connected to its chip
selects, but never removes them. After an unbind they stay bound to
their drivers, although the clocks of the memory controller are released
and the memory may no longer be accessible.

Remove the devices first. of_platform_depopulate() cannot be used,
because the devices come from the chip select subnodes and not from the
node of the controller.

Found by code inspection with the help of Claude Code, which also
drafted the fix and this message. Tested in User Mode Linux, where
ARM_AMBA was made selectable for the test, with emulated registers: the
children are now removed while the clocks are still enabled. Not tested
on hardware.

Fixes: 17c50b700c3b ("memory: add ARM PL172 MultiPort Memory Controller driver")
Cc: stable@vger.kernel.org # v6.12+
Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
 drivers/memory/pl172.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/memory/pl172.c b/drivers/memory/pl172.c
index e7490480e..3e8e7f891 100644
--- a/drivers/memory/pl172.c
+++ b/drivers/memory/pl172.c
@@ -266,6 +266,16 @@ static int pl172_probe(struct amba_device *adev, const struct amba_id *id)
 	return 0;
 }
 
+static void pl172_remove(struct amba_device *adev)
+{
+	/*
+	 * The devices were created from the chip select subnodes, so
+	 * of_platform_depopulate() would not find them.
+	 */
+	device_for_each_child_reverse(&adev->dev, NULL,
+				      of_platform_device_destroy);
+}
+
 static const struct amba_id pl172_ids[] = {
 	/*  PrimeCell MPMC PL172, EMC found on NXP LPC18xx and LPC43xx */
 	{
@@ -291,6 +301,7 @@ static struct amba_driver pl172_driver = {
 		.name	= "memory-pl172",
 	},
 	.probe		= pl172_probe,
+	.remove		= pl172_remove,
 	.id_table	= pl172_ids,
 };
 module_amba_driver(pl172_driver);

-- 
2.53.0


