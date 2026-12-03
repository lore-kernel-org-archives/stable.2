Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286382;
	b=ns22sE478zq0NrHltsIl+l/fQtPwvcMk7UovTkkiY9M70RWli8tJf9b6/4kGhIvKPDfU
	 KJaF72qEFj0DRQasuRhDBnOyxniW8vq1r4nRUC46aBjifYXTmRU8JhMKFcpLDqGtRVvJJ
	 p125xlVe9TsUhFEUIS5NudnftJQAKEauaWlfH+h2blI5Ie4fsC3GKhldvnHTj5XHL/Ng0
	 E94yNXlRPbmddMVZfpz7dOV66AkPpwZlrdmj+H0r7pYq5gh81BhHMEJGp0k39p+pKhZZm
	 0iDuxHICMkVuVS/39oSbS24lgm9tMFXxIK73TcvI5Fse5+a+Tza23iBYj+8BOSmDotg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286382;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wwNF2iYLxQ2FLIO4S2zJyq3O3TFebWgE+CBT/V5K/fI=;
	b=CLV+zwRP5XiuEsRwgwnuwr2za4/HlJT0uzdzObETayzFQLwPgaZtWebPAHM5SE6nhzI0
	 nexv/hwzY8zGRdAn7fraSZFy/WxS5CbifiXi7/i6D8ouUWNVLzWb3T1fevhK4nxzLZQKh
	 EuleHLuJ3mBsQgaA3tFWzrbs94boVGv5N9lYpPARbLn6nmVaAZB1KFr6g3XZygIFUnJTg
	 0pldehJMdgC8zfZ/BJFWL3Y2ApILiXzVop50K/FkUlJkmDaq8uVMa0bzkTuKydQovRrSh
	 DLMYmDTSTElAnoq1QGbEZI6hVmBQD2czyPM2gKeBRJK+YzgQtiNF4JkSgkpQS554Scw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=llQSDPor;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD323606A322;
	Thu,  3 Dec 2026 08:26:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=llQSDPor
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DE5F1F00896;
	Thu,  3 Dec 2026 08:26:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796286382;
	bh=wwNF2iYLxQ2FLIO4S2zJyq3O3TFebWgE+CBT/V5K/fI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=llQSDPorcRMH5eqpm/c8+niFIDRuLbSZm7D/wuZKfEtKVFx5Fl2QO7IdhwJZxKuyx
	 n0aKFsJflZFV676yJCSoX0Y6Yz9wSzVQSBenOfNXgrXwC+doEIHuIKdrnBLRQjpcgF
	 w2A4fU/zAFJdg2FSnLkIFcdxDMPN9nrYLa6BoIU9cp/e8o0Y4VB0WeZmTq98QlD54J
	 yhdLEqGQoB5T1Ee5vDJ2bD2LukeI4Da8KcgdOE3IvUdgPy0mE9HekGuiq9H286zxbx
	 Pw42t3567L2s3P3jH6IeEpdbJQ41c1Yqz61/DRFeMFmuZ09zVMR1QzigUGh89KEW2i
	 tYc0iEkpkdT7Q==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Maxime Ripard <mripard@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 02/10] nvmem: core: Prevent integer underflow in nvmem_cell_attr_read()
Date: Thu,  3 Dec 2026 08:26:03 +0000
Message-ID: <d52d92bf8280bd77ac04612af783a954be98e8a5.1796286324.git.lee@kernel.org>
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
Signed-off-by: Lee Jones <lee@kernel.org>
---

Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Maxime Ripard <mripard@kernel.org>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Srinivas Kandagatla <srini@kernel.org>

 drivers/nvmem/core.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index cf263633a4a2..83ed6d4e3c5f 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -384,8 +384,12 @@ static ssize_t nvmem_cell_attr_read(struct file *filp, struct kobject *kobj,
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
2.56.1.911.g883d8bcb20-goog

