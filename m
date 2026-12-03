Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286395;
	b=d1TTbT+rYv6SiKTnjeFs5w4JB/McaxnWPtdvcBFjYUA3R+erhMty4cKBaZ8LaeKzixAX
	 QwYqG6tAqs1UDWxyKJJ6tPf1TB3mxFaVmrOYFn2tPDOxCOYVKwwUnq0+cP9K1Lmhe9CTg
	 8CtgTPTrvUHTcTURHM8Rsf0qkroJBgmDODEux7grWu+Z7CfKvAE+keyjgMmIkyJwEwWPF
	 ca/gwOBa0zLn7hzmqXNYK3DQ/X1aNm/nancME7winm9mpFkgJzc8Hj+/DW8s82qt0MKb1
	 WACyd1aGiUfWXowcOebtfMmgmKGOJeDyCf/UQCr1PQ9m2JlK/zUG76MSFa4UekD2a7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286395;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cOKElgjvbLTIxE1aF6JMGcAxph+gY2e8OXsJv2FxiWs=;
	b=pVKlcVu+3ZDp9QGS65yJHDW7ZApqkauQXj9DiDisUAQ5E3KiusOkHUcH/rYFwmZd1eVs
	 ebm2wimKJBEUuUQAld/4ouThDDkLUmVhg+XNbCEEC6mQnbJbXpO6Nei2nU9heYNOE7cGS
	 Z/ycWi3Mou+sf1KthLIMlz+0QzwHSzP+ZkgP6HCgPr9jbNHpr0J1Mhw4z57IRIVi8+yIq
	 /Vw2D7/Sn7az0GZIdwqQWPHz0rylpk9mwXG1d2NyQWuL2NXWw7DFT37cW9wZTE6fxT25D
	 O9okp3fAbANrxD57Ln3NtSpYGTY8MaEKBkTEb+k9cm8tSe1Ki0OO5nttr0cdNUijjvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nZLrQLFJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1C2D60A263F;
	Thu,  3 Dec 2026 08:26:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nZLrQLFJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 715DC1F00893;
	Thu,  3 Dec 2026 08:26:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796286394;
	bh=cOKElgjvbLTIxE1aF6JMGcAxph+gY2e8OXsJv2FxiWs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nZLrQLFJiBtx5MhzPweaBUIe4qDXQImHAlCALmzGHol7ik5R0ydeTYMZ8NPRYpU4l
	 jzYC9lhj3b23IZC2ysFlSlyWULmK4Q/TIY9TJN3J/jhJ/KZBc67s99Ld0AibmVwfyR
	 IuRj4Xp1mB1xFH9/0ZPF7z5ksKPvwIh5kH8snkDauCw/nCF0F2A9XP15in6l6i7COX
	 CN6Fnu3SiGYP/Fz9YwqOiQjkEMwYHUFKCy1pmphKWlVhZt6/J2fnh3x7peP7rUYloI
	 00af9UHkvwQtu3PvwCTxsWtlhEp6ha5WO9rRy0w2lDLT708z/rnOmg6JcxgpkwFqA7
	 RYVO5gp4bVCWg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Carlo Caione <carlo@endlessm.com>,
	Dan Carpenter <error27@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Joy Chakraborty <joychakr@google.com>,
	Kevin Hilman <khilman@baylibre.com>,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 09/10] nvmem: meson-efuse: Detect short reads and writes from Secure Monitor
Date: Thu,  3 Dec 2026 08:26:10 +0000
Message-ID: <320c7649745541c0954f2590db10bd186c3ccd75.1796286324.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796286324.git.lee@kernel.org>
References: <cover.1796286324.git.lee@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meson_efuse_read() and meson_efuse_write() treat any non-negative byte
count returned by meson_sm_call_read() or meson_sm_call_write() as
success and return 0, silently hiding partial reads or writes.

Return -EIO when meson_sm_call_write() reports a byte count other than
bytes, or when meson_sm_call_read() returns a non-zero byte count that
does not match bytes (preserving the 0 return convention documented by
meson_sm_call_read()).

Fixes: 7a0a6d0a7c80 ("nvmem: meson-efuse: Fix return value of nvmem callbacks")
Closes: https://sashiko.dev/#/bug/linux-990a1e10-e629-4b29-956e-2b2d39ac8f4a
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

Cc: Carlo Caione <carlo@endlessm.com>
Cc: Dan Carpenter <error27@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>
Cc: Joy Chakraborty <joychakr@google.com>
Cc: Kevin Hilman <khilman@baylibre.com>
Cc: linux-amlogic@lists.infradead.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Srinivas Kandagatla <srini@kernel.org>

 drivers/nvmem/meson-efuse.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/nvmem/meson-efuse.c b/drivers/nvmem/meson-efuse.c
index e8f384098be5..383ee9281693 100644
--- a/drivers/nvmem/meson-efuse.c
+++ b/drivers/nvmem/meson-efuse.c
@@ -22,8 +22,12 @@ static int meson_efuse_read(void *context, unsigned int offset,
 
 	ret = meson_sm_call_read(fw, (u8 *)val, bytes, SM_EFUSE_READ, offset,
 				 bytes, 0, 0, 0);
+	if (ret < 0)
+		return ret;
+	if (ret && ret != bytes)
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
2.56.1.911.g883d8bcb20-goog

