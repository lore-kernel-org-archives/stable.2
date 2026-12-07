Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671227;
	b=a3dz90Qh4gqdQyjipPilhNaTd5HoXilVnwJ0OLhK9RR4ROcmt7S65SCXyQ55chCZKmn3
	 cjGpgW0SbLsh+mqiLfzdEjdXVyGlTGVooYN9eEA4PO1hcu775sjEw1FoIlOeh5Xv4t3L5
	 m8tHFQ4JiCsumM35fTJEPQ8CstC65/g+ReI3MmCBqQvRTU4mlIJGTMbpsuQaWA9DGSEIx
	 IgxgA51QM7E6tKny4stTliqiTOHwQ6GO7OZm0wbd2KGQGNMwL6nE3FF8bbMEgV6Nq2VOq
	 Em5GA3h4XolciqYXaK6V7AH+A4DBUAVfSZNV8P6cAhpSOkSre912sM0fBjRQyKc33dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671227;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XXrYHEhfyp9HfciBkcYx8lIM7XnO482HhCNZiblmULw=;
	b=EqbNamNrcFhleiH+DseFpwg6D3bowdJlSWepvt5XbLnOxmtg+MavLtu/URf676YowtRf
	 qDnDpFjJTF/evitAUJFbAn6T73gz1fP+Ot0vscd89DMJS54KCjQX+DKkuI/+UgVDghi24
	 po+Woa1jkJ1mdupOtU//0gKAQ3J5XvovT6sDZ8eGkNWNprFF9MUH51uwURCg+RzaP3U0v
	 CzSy5pEUdB8uERGFmtzFs28CRS6UgJI/7RwHkF3elPjFzdkGsQ1wGPws0nzMC+iheaxbd
	 XMw+CmM4XaLP4pJtw2Xh/2XqPZapMPANmpPp7GP0+sk2ENbO/YbNjd8SxE/aEKwMMPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LT8mWH/f";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6483606A31D;
	Mon,  7 Dec 2026 19:20:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LT8mWH/f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 230061F00A10;
	Mon,  7 Dec 2026 19:20:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671227;
	bh=XXrYHEhfyp9HfciBkcYx8lIM7XnO482HhCNZiblmULw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LT8mWH/f7yfiBAhBet8zkbXq1LhjwtQwO2E8DqqymQ1e77IpC//6GiW8/v9e9iwMr
	 Iw+bs01GnOb10GcMi/+qNa2Sjirtz1wNKGyoeeeifi15ImT3DrYi6y71NqXwCYiNBw
	 Vh5ZJuj2YUUAEsvmLu16srX1TpQk/yEZzXCAFUNBKXei0VHrYjz1TD7TlTUdTSCS+E
	 Lu5IKETqrpA+0NGoR6NtYLR9gHI1OJdhvAgHqH/KTgyABbqTc/v1HrKWRc2FEeliaV
	 942b1KwX+MonzkW6YTFUJ5iwEFoOTf+LAGOWLDaizd1NUhkHsYq5+CsCHT2eqcN7fx
	 lS5EtJhkU6ybA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Borislav Petkov <bp@alien8.de>,
	Tony Luck <tony.luck@intel.com>,
	linux-edac@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 11/14] EDAC/versalnet: Guard against NULL mci in remove_one_mc()
Date: Mon,  7 Dec 2026 19:17:23 +0000
Message-ID: <20261207191843.1919506-12-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261207191843.1919506-1-lee@kernel.org>
References: <20261207191843.1919506-1-lee@kernel.org>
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

If a controller slot was skipped or failed during initialisation,
priv->mci[i] is NULL.  remove_one_mc() dereferences mci->pdev
unconditionally, causing a NULL pointer dereference during teardown.

Return early from remove_one_mc() when priv->mci[i] is NULL.

Fixes: 62a9fc50e8d9 ("EDAC/versalnet: Refactor memory controller initialization and cleanup")
Closes: https://sashiko.dev/#/bug/linux-26c5b687-dccc-44fc-80e1-ce4e738063a2
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/edac/versalnet_edac.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
index 6f2ade444019..c3d4a8ed0ac3 100644
--- a/drivers/edac/versalnet_edac.c
+++ b/drivers/edac/versalnet_edac.c
@@ -781,6 +781,9 @@ static void remove_one_mc(struct mc_priv *priv, int i)
 	struct device *dev;
 
 	mci = priv->mci[i];
+	if (!mci)
+		return;
+
 	dev = mci->pdev;
 
 	edac_mc_del_mc(dev);
-- 
2.56.1.915.g69d5ec7298-goog

