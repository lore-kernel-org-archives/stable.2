Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910501;
	b=J8jAzgDjCD0FJXm4z2V3VAT6EN33AUS2P71y73kgBAYf35MAG4Z7f2A7vrNVrv8AnkpG
	 +FNtvepr24J4ftz4P51YKh3bEYs7RidEURNE55JNWw0Z0tWiJtU70t2ctB9bV5qPtbY1/
	 oEw5ZQPFVRtzYtkuWWRy7BC0h4PG05qCurSUwk9D/wmpYdEZPCF89/vCYi4B5eQ7rUvOS
	 U2rRbTMNyoLLcO3S2FgR3o6X9268MO21YOxACpAuOI2+Z1yLGQFYbY0sxgnJe1iDD+A6H
	 PHKlRB7gX5PFNsWHnVVvsvOBmPfNvFZfO/mnKSpvVgqmlG8iEHthVBN/6A6UY7+JiXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910501;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5NW3O0Y+X2hV/3T22Bf+G7d7aTCUH1s0ryAyFBLsWBo=;
	b=srbmv92OTNWCE3M8GQhe1FBI6hVlNtW1wX/dDWcw627Oy4Fj9jkQUfJ95ITvkoCnN5cd
	 6F9xLGEw0g4AIDONHklHKrCmZtVnpZJsYL7kgbx7gP+l6ebItI2KtCPqwzm0+kfLQRoSE
	 Baz9ugrc4gfJ9JUw6S//9wzUSpYvNBezhv9zQZZ960KuHrDbLwHS/HL+r17wFz13B4iXJ
	 rsvo5oNMNpRNP80P/+m6poT0GTKRLIB+hKRZhJq82p3NRotIrvDdurFUtsoT0WHvbTzTN
	 YvvdoC2GyknZX0Cn70chl+/vSsN4CG2jDOaVxanCFnPHb1WLsorMLkuUnwH/xNL/rFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PxI0IXnu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5889B606A329;
	Thu, 10 Dec 2026 13:48:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PxI0IXnu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFCC51F00A07;
	Thu, 10 Dec 2026 13:48:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796910501;
	bh=5NW3O0Y+X2hV/3T22Bf+G7d7aTCUH1s0ryAyFBLsWBo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PxI0IXnuDrmV7JTCvBmek4Ael7LEwxOtBKaGVT9VzdRmwf/JwuKPsHU2wrB5jsRVj
	 MqyuE6JUqnlYJcljZ4NQaH3o9vqweKN2TToYPgTMGqtzm3GBDcUzFGIaUu7hWlBJv0
	 1nK2T2OXyjhEW5ndPKf4GoXqcoUdmL6H/xMaPvKjogFRRQnm/eGTeIHczGcBKFJy91
	 lX7PhAkTbxDPPMuyk9w18Ei4AKJ1983B7DmI1VCRzJqCFMREkDAzzxZmlFlhxJ9Uva
	 x2Tupvqzl2rxTCHV7KTNQZY43oHWOv/C2XPR8u5YV6PUrvpHHStxlkJEHLDO/q34jD
	 DTTqASNcpaeag==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Srinivas Kandagatla <srini@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Carlo Caione <carlo@endlessm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Dan Carpenter <error27@gmail.com>,
	Joy Chakraborty <joychakr@google.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 8/9] nvmem: meson-efuse: Detect short reads and writes from Secure Monitor
Date: Thu, 10 Dec 2026 13:46:28 +0000
Message-ID: <20261210134717.2443039-9-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210134717.2443039-1-lee@kernel.org>
References: <20261210134717.2443039-1-lee@kernel.org>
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

meson_efuse_read() and meson_efuse_write() only check for negative
errors returned by meson_sm_call_read() and meson_sm_call_write(),
silently returning 0 even when the Secure Monitor transfers fewer bytes
than requested.  On a short read, the caller receives uninitialised or
stale buffer contents.

Because SM_EFUSE_READ and SM_EFUSE_WRITE report the number of bytes
transferred on success (the 0-return fallback in meson_sm_call_read()
exists only for commands such as SM_GET_CHIP_ID that do not return a
length), return -EIO whenever the returned byte count does not match
bytes.

Fixes: 7a0a6d0a7c80 ("nvmem: meson-efuse: Fix return value of nvmem callbacks")
Closes: https://sashiko.dev/#/bug/linux-71835fd0-5997-41b3-b243-5008941c13c2
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Reject any Secure Monitor return count != bytes with -EIO and update
   the commit message to match
 drivers/nvmem/meson-efuse.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/nvmem/meson-efuse.c b/drivers/nvmem/meson-efuse.c
index 029cad70a0af..c4e457c5ccc0 100644
--- a/drivers/nvmem/meson-efuse.c
+++ b/drivers/nvmem/meson-efuse.c
@@ -22,8 +22,12 @@ static int meson_efuse_read(void *context, unsigned int offset,
 
 	ret = meson_sm_call_read(fw, (u8 *)val, bytes, SM_EFUSE_READ, offset,
 				 bytes, 0, 0, 0);
+	if (ret < 0)
+		return ret;
+	if (ret != bytes)
+		return -EIO;
 
-	return ret < 0 ? ret : 0;
+	return 0;
 }
 
 static int meson_efuse_write(void *context, unsigned int offset,
@@ -34,8 +38,12 @@ static int meson_efuse_write(void *context, unsigned int offset,
 
 	ret = meson_sm_call_write(fw, (u8 *)val, bytes, SM_EFUSE_WRITE, offset,
 				  bytes, 0, 0, 0);
+	if (ret < 0)
+		return ret;
+	if (ret != bytes)
+		return -EIO;
 
-	return ret < 0 ? ret : 0;
+	return 0;
 }
 
 static const struct of_device_id meson_efuse_match[] = {
-- 
2.56.1.987.g2ec0ab4260-goog

