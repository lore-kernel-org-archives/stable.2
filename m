Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.86.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710858;
	b=DFRRJuYqWWSGeao9W/qAAyBFJXDt6KL06R7S57pnCTuFjUkIK0wwwxNTBnn0A2y5Wom3
	 vFVIUjjTOViBUEQpzmKlVfRtpkRTMjK3VD8tCdqeGJ66qeaZ8krpLDJEWLv7F3o+PCLF+
	 m6pu18GYE0ZbkVREN8sgW/jnevs5c396TH6sXHTl1w/aSBZQzK7uqPrjFqDO8/xw67jwF
	 4ytTbuJ/X3TLypgdjoVm00h1duPDmFGYwIhc1cZeYsmRhCZlU2ZKCsLy/gX0kAS4SWJhL
	 j0sIiKD5YOiUUQJuN98BKrND5auOuyAi03BfZXr5yOXQyqwRRCg+QRFlyt7CqiHSKRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710858;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Info-Out:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-JNJ;
	bh=gTd6kpCAx6tQzpZ0kI74QnszrIXtS3Si0xP9NFdi+tA=;
	b=EgrKVyE8G5eMiLx4F7jiF/Arcjf3+ulH8aSE/gQUOnOYOb3UmG4F/eKyd99/Bh/MrsTC
	 /G6jz2BHgGX6Me0ShoXXckO5enEsz3LvjffgiMEUqvBgdaeTVfYIMaU7m+byPuJbimQol
	 h8ieH4kSnVlSV/U049iaqdexXo+l8dh846ju1Uok6m31c+CMqJCPn8a7a05KV9BS5bEsp
	 eZgXNF3PSVugZB0rnDHKq0MT1UVwhkZyf4eKluvsM/nP47fszL7drZhYGtGpuwR0mV9l/
	 zVUL9JUnQr/ftQxIJT2JRFltAtS1MqZnLFWoo/UrIROSUfBLZWWKV4VacqTkMSvk9qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=h4G+fbOq;
	arc=none smtp.remote-ip=57.103.86.64
Received: from outbound.qs.icloud.com (qs-2003g-snip4-1.eps.apple.com [57.103.86.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EAC3606A683
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 09:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EAC3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=h4G+fbOq
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-8 (Postfix) with ESMTPS id 634613000237;
	Thu, 31 Dec 2026 09:54:13 +0000 (UTC)
X-ICL-RepId: 01a2cb85-7ec0-7517-a468-1292e911a3c9
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798710856; x=1830246856; bh=gTd6kpCAx6tQzpZ0kI74QnszrIXtS3Si0xP9NFdi+tA=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=h4G+fbOq6f1DMA6akzuiTSClxq5vJas1TnpCh88KTvK6JjwtKOz8RM/wDvINn/NwcRT2xw3QzQIm6ljR4xSnAYdrfTyyiPlhAlCXMtVPV+y/mkCG2FA8fB8ammqNTsd3CIbeSd+t5R7k71GanBO/Hhp0qChZL/urzLF+P4LqW95KWXNootvqU905DRzEMNZAM75XJDP3yoGH3c9ft9WKhv7mxyzIfp+eJYY+M4huteQ2OL4NiqpaQpHUFQKgU+dGsrKzFXRPYwc0W4YzmUphAjdAmOI+azlICB6oeW8K3PUFsDfWr5Q/pd7NWOdmwHXkcZVww1AOGm960wnJxpeVSw==
Received: from localhost.localdomain (unknown [17.57.155.37])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-8 (Postfix) with ESMTPSA id ACEA8300011D;
	Thu, 31 Dec 2026 09:54:11 +0000 (UTC)
From: Yating Zhou <tingsyscl@icloud.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org,
	Rosen Penev <rosenp@gmail.com>,
	Wei Xu <xuwei5@hisilicon.com>,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yating Zhou <tingsyscl@icloud.com>
Subject: [PATCH] clk: hisilicon: hi3660-stub: fix -EBUSY by using devm_ioremap()
Date: Thu, 31 Dec 2026 01:53:41 -0800
Message-ID: <20261231095341.15464-1-tingsyscl@icloud.com>
X-Mailer: git-send-email 2.54.0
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfXwFG8kL/y2vkq
 u4GrG368iNkoQ8OJgk4W8T67D0Vv4JkTu38EdEHumLV58ESB488wU241jZyWtoptkKczKaxjq5+
 mNwk1uMVpCMksXvB2MaUkq8AHUUeBtA=
X-Authority-Info-Out: v=2.4 cv=F5vC5ahN c=1 sm=1 tr=0 ts=6b362647
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=0u88_lx4zrEA:10 a=VkNPw1HP01LnGYTKEx00:22 a=fajnDIswKVxD1YtQT70F:22
 a=M9Sav1zvfn_GK7Wt-FcF:22 a=VwQbUJbxAAAA:8 a=v3ZZPjhaAAAA:8
 a=97R7x_Q8pa27fE7NOAIA:9
X-Proofpoint-ORIG-GUID: N1JMYOOlRa3vhq0Kp_E-E94y8v0e1Scy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfX/TAzSHIDr3pD
 QKiaOKM0KpPNWJXCP+5ZsYSewqik3L+OwM6peLbbQh24zP22+xwRqYWvpIawrLJeXO9AADtz6u5
 GY/LzLQtvBYHxVBQnr6FrnBGedGamOb0JtAsmpj7kaf3G2kSFf0oxrnh0KLWgPqgtW0U4XKdR9t
 t4JXWGbwwc0MFAEBvjeaFAcol4jVHOZ9ooXK6fyJiVhPmXnE/m2kaoFO/nbboI//mN9BpkdnxjX
 621Yfijjhl5TNGDP1ReeaD3IM+FTqaMiJ0COr+b5yuYgfZINIIdQE8UaIyGXNwvbOUtD/yKYIDz
 lgfhKBHJjJKOYoXsGjCZy/uR407zqTYwolJpeZITVAyaPKagxOK57w5eSFDLrM=
X-Proofpoint-GUID: N1JMYOOlRa3vhq0Kp_E-E94y8v0e1Scy
X-JNJ: AAAAAAABslppCEK0x/KG0PhoQS+Ag+sHbCjJlTzAY/0uOkmiHbB+mFaPZU7VAF8QiF1kwM
 jtgPWWYaWxo9dlrdhPTMWTf1C0BAMvsLnG3DqSvIyirdu68dDhIdas7GdYcNdyN5VOkPbS
 8V7r4AXtBqTbsTtWSpZtqqrhtE7uUYGG1UNJtnLTxQemSgD4ttWm46frAhIJm6+rTgl80I
 5CLogMikohOSYz3xTbUf9fu669eB/32UMyueRRlNmjogyEnLlOeGS1ZWPfSKhgYZxPhETd
 jJLTkZhcgeBymJV74Xz+LNpznuNou+OUFrOSSHaA86vXFn1enOXGUmJ1tSalY3w3gKfcGm
 DXW9u/zXM92lrCF44pvRNwWaTmJY83hOIONJJGIRSAD+Zj6tXbf9NFWAgkTAIW0Fy2yyJX
 7wlKQ0hpBCvOg7qp0awXpFTAfuEtz/G4df2nqHcQawf3/j9i0CgGmIx7juDEGx9EO4KRHj
 V2RDYy+q4Jf24lBUaIIgpINJFY+WIL9lWALEz5AXdrpfA8q153C11ypUdyuecYi4q38Mh8
 vyV/7F5k7lLSNAerKVkOjkFp9sqwLknqicK8N/k6LDnRv72Oz8nkFk1GQAdijgHyaQshlh
 6HZOU45xQCVwkRPlvXteTHVpDht8YqxkSS9GEe7616xT7OCv06imYX4tyMvFoOb1E+qqn9
 Xwf6CEOPp4FWw7cxq4IMAgK+/BMvBjgson8TW0o0lFN4ZK49qPs6ckrbpb9rIzLJVhG1Wc
 Ij2KAVD/aSZFh8C8XHpPhKJBaRAk0+jkfVN+4WZfpmzvzCcyQ1Z+mHwYgA47YqFQ1iU01D
 F8Iij5oJpV2qD2Xi3ffAFKG6CPVTnw/ei4YwaLedSLyexgSklS4/LCPUPhXtfhusWURcdM
 jE5cMReSp0oj6MQNnxSRS7idaMknWpKk8S/kExAWDX7VXg7psQggTzEChndYk7xkSvyt/p
 C+KM/aWG5Y1nDuoq/r++VJFG3yqkTd9TWxCPM5kofUm9xG6YypxsXF2+7SqSfSAllNPCqn
 irJco2vyc2u1XvyeNQ2hLy8HZIuwZqxH/j5ndpGLEuNtjdga7ZsQOZ31azwUME4S6WsRSd
 Q7RFBjFBsyVNoqmv7wW6s9SRGk9ekWq3NeVpEC0ChqPH8fOlvvimT8bzzU+XDC147eAW2E
 clMusRm76FMYr+xXWa5KZBTaHHAe+BMN8Uvsmg5JcKJeWzcAh/IiITIHIR

Commit 3194c0f961a4 ("clk: hisilicon: hi3660-stub: use
devm_platform_ioremap_resource") converted hi3660_stub_clk_probe() from
devm_ioremap() to devm_platform_ioremap_resource(), assuming the 0x100-byte
region of stub_clock@e896b500 didn't overlap any other device.

In arch/arm64/boot/dts/hisilicon/hi3660.dtsi, however, mailbox@e896b000
maps the enclosing 0x1000-byte region (0xe896b000-0xe896bfff) exclusively
via devm_platform_ioremap_resource() at core_initcall time. When
hi3660-stub-clk probes later at subsys_initcall, requesting 0xe896b500
exclusively fails with -EBUSY, breaking stub clocks (CPU clusters, GPU,
and DDR) and CPUfreq on HiKey960.

Restore platform_get_resource() + devm_ioremap() with a comment explaining
the intentional MMIO overlap.

Fixes: 3194c0f961a4 ("clk: hisilicon: hi3660-stub: use devm_platform_ioremap_resource")
Cc: stable@vger.kernel.org
Signed-off-by: Yating Zhou <tingsyscl@icloud.com>
---
Tested on my HiKey960 running Linux 7.4: hi3660-stub-clk probes cleanly
without -EBUSY, and all four stub clocks (cpu-cluster.0/1, clk-g3d,
clk-ddrc) and CPUfreq work.

 drivers/clk/hisilicon/clk-hi3660-stub.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/hisilicon/clk-hi3660-stub.c b/drivers/clk/hisilicon/clk-hi3660-stub.c
index d28118f4c..06da3f68b 100644
--- a/drivers/clk/hisilicon/clk-hi3660-stub.c
+++ b/drivers/clk/hisilicon/clk-hi3660-stub.c
@@ -114,6 +114,7 @@ static struct clk_hw *hi3660_stub_clk_hw_get(struct of_phandle_args *clkspec,
 static int hi3660_stub_clk_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
+	struct resource *res;
 	unsigned int i;
 	int ret;
 
@@ -128,9 +129,13 @@ static int hi3660_stub_clk_probe(struct platform_device *pdev)
 	if (IS_ERR(stub_clk_chan.mbox))
 		return PTR_ERR(stub_clk_chan.mbox);
 
-	freq_reg = devm_platform_ioremap_resource(pdev, 0);
-	if (IS_ERR(freq_reg))
-		return PTR_ERR(freq_reg);
+	/* Region overlaps hi3660-mailbox; map without requesting it */
+	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
+	if (!res)
+		return -EINVAL;
+	freq_reg = devm_ioremap(dev, res->start, resource_size(res));
+	if (!freq_reg)
+		return -ENOMEM;
 
 	freq_reg += HI3660_STUB_CLOCK_DATA;
 
-- 
2.47.3
