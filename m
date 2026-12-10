Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896922;
	b=S4jfZCDI2kv758kR++8uf3ir06oLKJ/Aj/A5HtGwbhXvX3dt9b283OIDGotlci8k98nM
	 NgQfkGBleKWctiPYfULAdL3JYUwsgEcIMxyx1H+uhYMcmGVpBkCDOAGgzKvWGbgmmfqXZ
	 PrUprui973JFg0vpNVoIvq89CZbA9W/MDVEg9AIwG1heM73h2AnmlUBciU/lUgvx7Oqqj
	 LfuNx5u5/IeZJLpsLZt9J9tW7eI1ZQm+Oqb0UZxALmAnZGdJ/d5d7bZf5yFXJKqQHqwlN
	 PdH6rWxsRWotqrtClmvaM3MkOr+sA6aEvnzTLLOfMj9Aem+rie9Z/dGCYUjCklY5EpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896922;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JpgOeOJQ5ectkQfTUBbO0m+queb3dTuZozU0Gehei+Q=;
	b=YREbBrCvINk+/nIN+4kLNTgYX2PBqSV+rTfBGVAVkpGXcnYBa6Wc91eKVIT87d7nhWxT
	 InoEA9Ph6lhuZnlEZCp0PpQ19TipcqCjC3YFi8OlKllM5q5wzhOcKwHmmfR9Q4hvUbaAM
	 2Dug4AxNayQ58OXSDdor8MJws6AQNf4nRZEVkliKIAzWRHM4lKH9m813MUW6fFLYR1a5h
	 YMjTvCAhpInxtREXLhyEmoxkX2z03xOkSmzYGtkgP2OjPTxvdnd0pUNSRToahrTEOnBNm
	 QRZrcLgVtf7GuDPOdoM3ReMZZIeBEkfGjFMgrapEvAbcC/hd2QyITNZ8ou8yAwLF1xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LOGY1ZVu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B17A5606A339
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:02:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LOGY1ZVu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5FB21F01D6A;
	Thu, 10 Dec 2026 10:02:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796896922;
	bh=JpgOeOJQ5ectkQfTUBbO0m+queb3dTuZozU0Gehei+Q=;
	h=Subject:To:Cc:From:Date;
	b=LOGY1ZVuGCtplAIPGnBLjIP/xTYuCLigq3sboRhVG9xL0aLB6jFESOVCV1MXRkYVY
	 Nv3qd8K/rtP2pRmr0jMIUJ1g8VvNZGepZtWjXobTAEIekVDfKq1WDS5gBc9eixkRE0
	 fbFNucNzzkxYoJUQjjemlI6Eac0/Td/aauRspuEQ=
Subject: FAILED: patch "[PATCH] pmdomain: rockchip: Only put clocks that have been" failed to apply to 6.1-stable tree
To: me@ziyao.cc,ulfh@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 11:01:59 +0100
Message-ID: <2026121059-pamphlet-making-ef44@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x c671660ea0afeada9b6694a5a25a276bbb81e2dc
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121059-pamphlet-making-ef44@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From c671660ea0afeada9b6694a5a25a276bbb81e2dc Mon Sep 17 00:00:00 2001
From: Yao Zi <me@ziyao.cc>
Date: Thu, 5 Nov 2026 00:12:56 +0000
Subject: [PATCH] pmdomain: rockchip: Only put clocks that have been
 successfully obtained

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

diff --git a/drivers/pmdomain/rockchip/pm-domains.c b/drivers/pmdomain/rockchip/pm-domains.c
index a8b993f37003..2695205d421e 100644
--- a/drivers/pmdomain/rockchip/pm-domains.c
+++ b/drivers/pmdomain/rockchip/pm-domains.c
@@ -931,7 +931,7 @@ static int rockchip_pm_add_one_domain(struct rockchip_pmu *pmu,
 err_unprepare_clocks:
 	clk_bulk_unprepare(pd->num_clks, pd->clks);
 err_put_clocks:
-	clk_bulk_put(pd->num_clks, pd->clks);
+	clk_bulk_put(i, pd->clks);
 	return error;
 }
 

