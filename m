Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536377;
	b=OQAa/ROyn1519Zy+dFbG+sGH/5GWZg6h8i0IciJyfaC/3u3jqpXQIPfd+fM4uaIBAct4
	 YJwF0jCUlCu+LyWE0mBhoz5MVat7zpDZ5wV0w3fSNNhX/ijDjoM2wJKAoCSlUyZCLnN2k
	 L9GfLRTixTVaxb0NyaU6EtaS+jiefdvXJQVc7b2RIcnhRc4jeKA9kiqsa1T4XqAb0slK5
	 /3PmwA8AmxSO4V573uWoHz7ET0sFtQYCDXYxJQdTZTOQIltY9XgU+cCiqiCM8I+yKOvtc
	 +NYOfv/lIZgoPqWW8E2Tq6Em6xvlJzjrZq6leMhrZYAXMDquAg8ZjRZjIkxDbh5yxhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536377;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TU0/+JvAnvEVUDwsT2lv3sFqqt0dqSHPrIBoSpzlIOQ=;
	b=cDTkqn/ydxMjXXwxlMpdwAcqG1nYTzufyM/lsXA6TmHV7cJlkG2WJYpAsxf5KbJr3AA+
	 6DygJLLIuSlefUafoOBymLTa8h7DcWIb6YqvWo0f2zsaoaSrDnUedz+VizWer9lniuz3a
	 GWPypEaVU+Mt8L53yKGoVUYKFa4b94cBluErmS9CpdJXfRRIo7zYIsP4OwIBIhVYyCnLf
	 QdXzkIV7iB1DaMueJ8tQ5QYN6/1moSF9pOQtZaOsuSaPbODOBC3oe0dA8YlRvj5l2T8BK
	 n301jxgxayx/3zfPxlemtJrmnp3hmPrPZH9qmcHCYHuXz6OZYVls9DvP7m7dguWQNeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oH3Be6oZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBDFB606A31D;
	Thu, 17 Dec 2026 19:39:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oH3Be6oZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E02B1F000D9;
	Thu, 17 Dec 2026 19:39:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797536376;
	bh=TU0/+JvAnvEVUDwsT2lv3sFqqt0dqSHPrIBoSpzlIOQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oH3Be6oZWifA4MppC6L8Ku2LAfA02FJWCaKwNJOLBiqJ22QFquNxc+5H0KqYtT7uO
	 pbxWa++ZTyBQNvFHRV5NPhd/rKAIBKxbrS9G6TKX4LW37YyL/J7qwBxPBB43itLU9P
	 EgReEvKGe5dr9vnpUVVl52sCpKI5SqN1JRhcC19lBOUqoaLMWSqqT85rVKTniIVN5k
	 DSUgP3/HPNAv5Q9+th6nMiJSI0iLpIIUdLf6iBhRDYdzlV8cNa75DRno7CYuoMhpk/
	 Wx8cbjEcldxfK/2CwBMkK8Qa8dmJVpqkekLEusTeElcifSO/fJ+VXyfbJbZa9b6ZPM
	 dVoaZY0RSi0bA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Imre Kaloz <kaloz@kernel.org>,
	Evgeniy Polyakov <zbr@ioremap.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [RESEND 3/6] w1: Return actual bytes read from w1_read_block() and rw_read()
Date: Thu, 17 Dec 2026 19:37:44 +0000
Message-ID: <20261217193849.3686613-4-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
In-Reply-To: <20261217193849.3686613-1-lee@kernel.org>
References: <20261217193849.3686613-1-lee@kernel.org>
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
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

Resent rebased onto latest linux-next with Krzysztof Kozlowski's
Reviewed-by tag folded (no functional change).

 drivers/w1/masters/ds2490.c | 2 +-
 drivers/w1/w1.c             | 2 +-
 drivers/w1/w1_io.c          | 7 +++++--
 include/linux/w1.h          | 4 ++--
 4 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/drivers/w1/masters/ds2490.c b/drivers/w1/masters/ds2490.c
index f1d4075075a6..a1032fef59af 100644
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
index 90f2860dee3b..0f6bef2718f6 100644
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
index 88c5299476ed..091c1df96245 100644
--- a/include/linux/w1.h
+++ b/include/linux/w1.h
@@ -145,7 +145,7 @@ struct w1_bus_master {
 
 	void		(*write_byte)(void *, u8);
 
-	u8		(*read_block)(void *, u8 *, int);
+	int		(*read_block)(void *data, u8 *buf, int len);
 
 	void		(*write_block)(void *, const u8 *, int);
 
@@ -305,7 +305,7 @@ int w1_reset_bus(struct w1_master *);
 u8 w1_calc_crc8(u8 *, int);
 void w1_write_block(struct w1_master *, const u8 *, int);
 void w1_touch_block(struct w1_master *, u8 *, int);
-u8 w1_read_block(struct w1_master *, u8 *, int);
+int w1_read_block(struct w1_master *dev, u8 *buf, int len);
 int w1_reset_select_slave(struct w1_slave *sl);
 int w1_reset_resume_command(struct w1_master *);
 void w1_next_pullup(struct w1_master *, int);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

