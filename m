Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910458;
	b=AW0jd1yvy+E0iR6FeHLJ7xKN7iUMXN9LHjl5iqL5YPR6fw6D7v/sLF3B/MUH3c3TdHeD
	 rPcCnky996Ieo6/Y8IeMJlgUJIp6w2GnEbiQPbjJcU1oZmw1+CGkPsDLBvjq0aOpF+u1h
	 tt7ql2puYbi03i0vslKKCWqWuhcNfDapXv9OPfe/xUo0WlUXhlp1HVcariR0LxC7oJPXr
	 d+oYmuZS7mWoF13AbircR8uCXTtpVY/C/VJJM4L0U/SNE2qP9jXp6UQ2sdXUvjDrRFxBH
	 /wHrNq09jsXWOyLwvoiife8UASKcN2D/JxBmszrO/gnqIfsRaKzUmruBTSb6fQ6Da/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910458;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DvFCafVxvwYX2fJN5S1RlTHMUwd+EHqG0n0pFiNNv5A=;
	b=EVOha05AgSO2kMWO2m6HIdDWHURX319zZhQy0rpmca+ZOLSHUMtP+Rii9ntZG4zcx3wK
	 sIUck8FFsLUlw9+bvgic7cuYpq/u+jpgfcuvH7q2whLiPbfS+Zkm50DZpv7H2SzF2oqI4
	 dQPZI16I7yOylk/QrIIQYjZSbHios2EZ6LZ+TVH04KLuhYOyUU5sZd+C9hZm8oNN4c7c/
	 dEIZZth0h7XIYZQwgdY4a/+Cvh6SSlPg7BVrjm45R5X4feFVLlgeIK5N0TOvhsOxxwIFI
	 4akX3Kq0KwDBdfmpEV2gOlNhMZhgIg/ZVf7yZWLVkZ36BRyxr+3q6LSYm3yaGedrn6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DEmL9yG0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA585606A31D;
	Thu, 10 Dec 2026 13:47:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DEmL9yG0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C7F21F00A13;
	Thu, 10 Dec 2026 13:47:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796910458;
	bh=DvFCafVxvwYX2fJN5S1RlTHMUwd+EHqG0n0pFiNNv5A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DEmL9yG0O0is7q1/kAa9eGaeAvmnarS7316/cauVY7JrLoLrUwql5t24RP+SXAVsD
	 XarsaUyBSwOMTqe22J62EeSpR4Vbm4fiSGK5z9II17WngFKPtz14/tlBNyR7iEnRAP
	 zObHFMffcIj57076b3xVizspCO9s5Skonqn7xVFJCF8Gh2NeRnZryauKvWjeUD2Y4t
	 GRx+mo3x6fa1LHSN1qWeQvveAzHBKE5EbV+gJQbtSMIPfBPaGVYrP16udjCJFz5G0f
	 89gHDnJA8o/EaIiQ8PzZTRJPAE0eIfTyn9kWQSxWaX0jCVlbC47QaDg3e0BJz18KnN
	 +Kne4PZ4BzhFQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Srinivas Kandagatla <srini@kernel.org>,
	Maxime Ripard <mripard@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v2 2/9] nvmem: core: Prevent integer underflow in nvmem_cell_attr_read()
Date: Thu, 10 Dec 2026 13:46:22 +0000
Message-ID: <20261210134717.2443039-3-lee@kernel.org>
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

sysfs_kf_bin_read() skips its pos >= size check when the binary
attribute has i_size == 0.  For a zero-length NVMEM cell, a userspace
read with a non-zero offset therefore reaches nvmem_cell_attr_read(),
where cell_sz - pos underflows as unsigned int, causing memcpy() to
dereference ZERO_SIZE_PTR + pos.

Check whether pos is negative or at least cell_sz before computing
read_len and copying into buf, returning 0 bytes when out of range.

Fixes: 0331c611949f ("nvmem: core: Expose cells through sysfs")
Closes: https://sashiko.dev/#/bug/linux-d9f2bf28-bfff-430b-88b3-f5d6e0263229
Cc: stable@vger.kernel.org
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Collect Reviewed-by tag from Bartosz Golaszewski
 drivers/nvmem/core.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index 1b09f5ee27ca..b68217c79700 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -385,8 +385,12 @@ static ssize_t nvmem_cell_attr_read(struct file *filp, struct kobject *kobj,
 		goto destroy_cell;
 	}
 
-	read_len = min_t(unsigned int, cell_sz - pos, count);
-	memcpy(buf, content + pos, read_len);
+	if (pos < 0 || pos >= cell_sz) {
+		read_len = 0;
+	} else {
+		read_len = min_t(size_t, cell_sz - pos, count);
+		memcpy(buf, content + pos, read_len);
+	}
 	kfree(content);
 
 destroy_cell:
-- 
2.56.1.987.g2ec0ab4260-goog

