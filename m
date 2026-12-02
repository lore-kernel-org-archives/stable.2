Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204299;
	b=qkMiINGHXLnifduRh7wnkzim54srZA9O8Co2rISS2CQuIRXwxU62REe4EvRhIXR2TaZp
	 fGU7Jf0LOb1ofIhpb7hlJeetWjIkDykrg15mCMLbpSkeuK/GqNL2UqXkPpkuvsF1ACsZC
	 bxEMMTQxZ7+issGgXUbuHVFkpBPyfR60ylvFNw9VqVG8tzpNxjz3K22EcFPvtSn+ZhqD1
	 Kxdr36c88B3TgCLNdGkShJsjeScvyGYFcIukMIt7foa+7VNaYIn1bmK7Ju6u8LWp8VdEK
	 AfuG7fEVk6UkEMy/YiH0rOM+B/UAJjRe5+FYjcbvHxmH2QcDUxx6eHGm42Ju6QP8cng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204299;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wz5V6Zc9v84lEadiI6wawi0NNqhoSHus1XaFoeQUz50=;
	b=WVYa9ZVCVIKCo7T+9ZNA9cll1JSAZsCy1ikAYMAJ8YQIj/sfuCGvk3ofTgkcRYTee+Rx
	 vo/4S5MWpmEqCS8Rf43TPFcosEmetO52iu5TFrj1qb9HfDeu1yZ8dbZMHW506wSk0GWON
	 ijfKTXLUiIp1YSG29p3tZGFmSokt9OvX83VtmrHaDwGSIDbee37JgfIiUjZlOsfvWsMat
	 3dNTSPZIyjxLH1gumDOpLBcZofHmEuNfVM16nxW66arzsy9Zi0TXQJ2vN3IHvcAqgVz73
	 jv5J2CGEy4i7D9etkFEW9VFSvSJ3hap3Bz1YbxxZ3V8aMBP99uwFDnU+B6hxqZnpB9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T6I+aO3v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61F41606A31A;
	Wed,  2 Dec 2026 09:38:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T6I+aO3v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BDDC1F00899;
	Wed,  2 Dec 2026 09:38:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796204298;
	bh=wz5V6Zc9v84lEadiI6wawi0NNqhoSHus1XaFoeQUz50=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T6I+aO3vJXhPlhJ1A2QrdPDeJX/9kMG5doLDl+aDxzRi1YCKisjz1O2FOMXCe2o9s
	 QxFTc/lTVrX8PFn+OUfsxdjz5qjXlcBlkfxH4IxCxYrj3uPnKOME6bf6s0yAMXx/L3
	 X7ntKWqJolAgKvAqoe/PQkoKiyCG1EGC0C4+z4ONvfxkE3Uqr3ulL7HZCnJ+obZlFU
	 cO+I/uexoiSFfSowiTbf5VZ2A1yEPpUtkQIIKDrSHyHz6QejT0f37ewdR6F+T92+zY
	 P0wa0jnBih+3fGcto1DFA09bQX1010CPft3nKWJ+/WmKOl2iOVIRxX71pQflWaGrJR
	 3JlLWvkOrUGyg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Evgeniy Polyakov <zbr@ioremap.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 3/6] w1: Return actual bytes read from w1_read_block() and rw_read()
Date: Wed,  2 Dec 2026 09:36:45 +0000
Message-ID: <cdafe0234e4cdb03ea28f75efd565fedd29d6cab.1796204137.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796204137.git.lee@kernel.org>
References: <cover.1796204137.git.lee@kernel.org>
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

rw_read() discards the return value of w1_read_block() and always
returns the requested count.  When a bus master's read_block callback
fails (for instance ds9490r_read_block() returning 0 on a USB error or
allocation failure), buf is left untouched and rw_read() exposes up to
PAGE_SIZE bytes of uninitialised kernel heap memory to userspace.  In
addition, w1_bus_master::read_block, w1_read_block(), and
ds9490r_read_block() return u8, which truncates counts of 256 bytes or
more (such as a PAGE_SIZE read).

Widen the return type of read_block, w1_read_block(), and
ds9490r_read_block() from u8 to int, return 0 in w1_read_block() when
len is non-positive, and return the byte count from w1_read_block() in
rw_read().

Fixes: f522d2396138 ("[PATCH] w1: Added default generic read/write operations.")
Closes: https://sashiko.dev/#/bug/linux-ea892b13-33ef-4375-ae35-db4cafb332c0
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/w1/masters/ds2490.c | 2 +-
 drivers/w1/w1.c             | 2 +-
 drivers/w1/w1_io.c          | 7 +++++--
 include/linux/w1.h          | 4 ++--
 4 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/drivers/w1/masters/ds2490.c b/drivers/w1/masters/ds2490.c
index b4e1415573c1..b40145441fd5 100644
--- a/drivers/w1/masters/ds2490.c
+++ b/drivers/w1/masters/ds2490.c
@@ -921,7 +921,7 @@ static void ds9490r_write_block(void *data, const u8 *buf, int len)
 	kfree(tbuf);
 }
 
-static u8 ds9490r_read_block(void *data, u8 *buf, int len)
+static int ds9490r_read_block(void *data, u8 *buf, int len)
 {
 	struct ds_device *dev = data;
 	int err;
diff --git a/drivers/w1/w1.c b/drivers/w1/w1.c
index 048cf8cb7f6b..7ed2a01c8571 100644
--- a/drivers/w1/w1.c
+++ b/drivers/w1/w1.c
@@ -142,7 +142,7 @@ static ssize_t rw_read(struct file *filp, struct kobject *kobj,
 	struct w1_slave *sl = kobj_to_w1_slave(kobj);
 
 	mutex_lock(&sl->master->bus_mutex);
-	w1_read_block(sl->master, buf, count);
+	count = w1_read_block(sl->master, buf, count);
 	mutex_unlock(&sl->master->bus_mutex);
 	return count;
 }
diff --git a/drivers/w1/w1_io.c b/drivers/w1/w1_io.c
index db3c9522a8a2..445a60a18e6c 100644
--- a/drivers/w1/w1_io.c
+++ b/drivers/w1/w1_io.c
@@ -293,10 +293,13 @@ EXPORT_SYMBOL_GPL(w1_touch_block);
  * @len:	the number of bytes to read
  * Return:	the number of bytes read
  */
-u8 w1_read_block(struct w1_master *dev, u8 *buf, int len)
+int w1_read_block(struct w1_master *dev, u8 *buf, int len)
 {
 	int i;
-	u8 ret;
+	int ret;
+
+	if (len <= 0)
+		return 0;
 
 	if (dev->bus_master->read_block)
 		ret = dev->bus_master->read_block(dev->bus_master->data, buf, len);
diff --git a/include/linux/w1.h b/include/linux/w1.h
index 064805bfae3f..985537c51a27 100644
--- a/include/linux/w1.h
+++ b/include/linux/w1.h
@@ -142,7 +142,7 @@ struct w1_bus_master {
 
 	void		(*write_byte)(void *, u8);
 
-	u8		(*read_block)(void *, u8 *, int);
+	int		(*read_block)(void *data, u8 *buf, int len);
 
 	void		(*write_block)(void *, const u8 *, int);
 
@@ -300,7 +300,7 @@ int w1_reset_bus(struct w1_master *);
 u8 w1_calc_crc8(u8 *, int);
 void w1_write_block(struct w1_master *, const u8 *, int);
 void w1_touch_block(struct w1_master *, u8 *, int);
-u8 w1_read_block(struct w1_master *, u8 *, int);
+int w1_read_block(struct w1_master *dev, u8 *buf, int len);
 int w1_reset_select_slave(struct w1_slave *sl);
 int w1_reset_resume_command(struct w1_master *);
 void w1_next_pullup(struct w1_master *, int);
-- 
2.56.1.911.g883d8bcb20-goog

