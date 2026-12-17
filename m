Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797531292;
	b=4BjhsuI07L7YODkpifNR37N2xRu76fSFeIhNxrhqsmJJmeJXg1cteCA/dgzYy4kcn8+G
	 tXs4VCN7aLqeUOIoh6oTlmTbJl6Hmi9HDg2GljbbEt1cHv1oi5ZZD06gcYJYb7LAa/x+h
	 VRM4BKxs1E1XmVEYMeuzE7YXdNIys1+SHkFJPdm3GLylMBFksedsYyZ/Rsu1dM+fJ256S
	 jnA9kNIaiK7bP66f1Jdh9N/0pukcOwk1YXaTZCb3aDSPF+HE0jkZ3EQ6AV4hn1etG1w/S
	 aokSarA1JoQ2TZ5hNjursBnTpSqRaMpwz9mxE+XREQu9UBzqgayoiYQnKlRJZeAILnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531292;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=r1VVbCfEkXSpfQFbESV2xibkUGvlwtOl46fdqQ3O6Z4=;
	b=t2TQSgHAAhyzbvGNw1KfptOHCwEH5Gp1xT0syTokp4Aqr06T0/1bk05LX2jMKxmZ9cIT
	 vIGljN7SakKeNzcDOEtezv/X5AK9U+zRjmV22zIzwBceYwgulI7EyNyftxQb7Ue+7URUl
	 /h7F0tUfB3vIlQJ2oNyY1JQjKm9gscSUNl+iEJr3lCE4dWpS2WSXcDHmuyeAfcVOAby4P
	 1EScGGkAfJUDsf/lwMAhqd3ehp2j9feSHY0MsjngWQn9KAd+57muGSbLfEhOARBOvnD07
	 kLTcR7tX/LRTzQDE4r1XtEoHO5pO3FJ/+H9X3G/eV1huWIiUmnZDT7jE8tjgHrtsNBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ew2AptJg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E45606A31D;
	Thu, 17 Dec 2026 18:14:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ew2AptJg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797531292;
	b=qd3LM2Y2Eu0paDwdnucMrBOnLCcbkjezzytE6PhczaZKaH+ycRHBSOB4fA7UNao9FEkx
	 zeeJDVa1e76a+C5vhqCyfvOJJsVRbODzK9TFgk3WLA8yIF8da4cTvFv2t3tHBoe5ky60P
	 QzFtLRqoPEpdxVOnIdrTRoX+FegufBqzMQW2qPsQhsErbDxo6l5NnjGryrUaxGbQm0YJx
	 1mPeIqRxpA4TqZjCtAvW98SH8SIfgZfDENpg/C4VIVIAMWm1PdSTXBQJ9+zCB7AmQ+1kA
	 sGcAa3D3tQo9RArt6aNDT88HayJUlra6oS8dBxBa0c7oRoim7B12NFkuNVKeWdu5DFQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797531292;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=r1VVbCfEkXSpfQFbESV2xibkUGvlwtOl46fdqQ3O6Z4=;
	b=pzmRhr4Lu6Z2L/PGylDeRQgfUlrO/bAm9A4bFRCzqtm2BZ7VAvhS9X9dEohdsENJOVsV
	 Nf0COYqaaOveTteGNqmYTyFv3FFXQIoSwIJ2XgBTwxdaweNtWAo2i1guHqFjgDHmKNqfn
	 vnrXcP4hZPeBCpkEM6ft50XSFC65BkOGOsuzDhbTukfbfwJzcReI8ry2P75q/jf1gMVv9
	 laTBMx/sBmRfMDSSsTfiRHimxFq0E2LFkgPhISPKpABVUvhbyd1BwlqngJUfO/ICiemLH
	 Mdc65juSrwXAOu7KeXVt6C1y4HmUznL46aoAtjPoGYfKrb4vcM5CIeTLSn2zc8mGbgw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 143501F000DB;
	Thu, 17 Dec 2026 18:14:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531292;
	bh=r1VVbCfEkXSpfQFbESV2xibkUGvlwtOl46fdqQ3O6Z4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ew2AptJgLyUrPNRlsrkIpJFYIJ88UVJRObty19FAKnjhwduK4e17c2YyLM+x7nNvY
	 yYPuNC5AgGBp7ms0Fpiixrj5iqc14tmawNMHZycP1R9PXc1RUUwTfDaqKZob4xN5/S
	 rL82VjYpRqOEFF1Cj9Aja+QuK95VR4kpiN2KJANhsR99sAHtmm6ucYnqi1kr0SHZyn
	 8xrMtCFML6mYPEfatDFRqE5H6NU6rlog4ZQi6R1FjB5KVtIjmBrZR0M6xsbqHF10gF
	 Xmec5Cpzmqbmty1w7TXhRjTDS7e96AUMxXEE7IP7dNMkiNpP1ES3PERnBLyxLLLchc
	 PKJzSMt9vk0VQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 99AB6411C3;
	Thu, 17 Dec 2026 18:14:51 +0000 (UTC)
From: Minase Ray via B4 Relay <devnull+nemu1.2500.o.o.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 03:14:51 +0900
Subject: [PATCH 1/2] memory: ti-aemif: Remove child devices on driver
 unbind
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
Message-Id: <20261218-memory-remove-children-v1-1-5c248f734472@gmail.com>
References: <20261218-memory-remove-children-v1-0-5c248f734472@gmail.com>
In-Reply-To: <20261218-memory-remove-children-v1-0-5c248f734472@gmail.com>
To: Santosh Shilimkar <ssantosh@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-kernel@vger.kernel.org, Minase Ray <nemu1.2500.o.o@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797531290; l=1804;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=qkn0iNFkq/V0oI4+hvK4B52h2dlDvabCXD3K+NxZvFs=;
 b=E7eSDr+stzcuIzCSjiCMKCEsMFLTyV2da2gs68eeO/hCNudq4XJXIeSk7ACKQvBmUMdnFMyNL
 oyggFtYi7scC6cf8eBzTwxRG4T4Gxz3j2g3GXclJxXHSc6SfrwgaZtc
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=
X-Endpoint-Received: by B4 Relay for nemu1.2500.o.o@gmail.com/20261215 with
 auth_id=1884
X-Original-From: Minase Ray <nemu1.2500.o.o@gmail.com>
Reply-To: nemu1.2500.o.o@gmail.com
Content-Transfer-Encoding: 7bit

From: Minase Ray <nemu1.2500.o.o@gmail.com>

The driver creates a device for everything connected to its chip
selects, but never removes them. After an unbind they keep running,
although the driver has released its clock and its data. davinci_nand
keeps a pointer to that data and passes it to aemif_set_cs_timings()
when it resets the chip, which is then a use-after-free.

Remove the devices first. of_platform_depopulate() cannot be used,
because the devices come from the chip select subnodes and not from the
node of the controller.

Found by code inspection with the help of Claude Code, which also
drafted the fix and this message. Tested in User Mode Linux with
emulated registers and a test driver in place of davinci_nand: KASAN
reports the use-after-free before this change and not after it. Not
tested on hardware.

Fixes: 5a7c81547c1d ("memory: ti-aemif: introduce AEMIF driver")
Cc: stable@vger.kernel.org # v6.12+
Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
 drivers/memory/ti-aemif.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/memory/ti-aemif.c b/drivers/memory/ti-aemif.c
index f9c901611..2cc83bf1c 100644
--- a/drivers/memory/ti-aemif.c
+++ b/drivers/memory/ti-aemif.c
@@ -429,8 +429,19 @@ static int aemif_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static void aemif_remove(struct platform_device *pdev)
+{
+	/*
+	 * The devices were created from the chip select subnodes, so
+	 * of_platform_depopulate() would not find them.
+	 */
+	device_for_each_child_reverse(&pdev->dev, NULL,
+				      of_platform_device_destroy);
+}
+
 static struct platform_driver aemif_driver = {
 	.probe = aemif_probe,
+	.remove = aemif_remove,
 	.driver = {
 		.name = "ti-aemif",
 		.of_match_table = of_match_ptr(aemif_of_match),

-- 
2.53.0


