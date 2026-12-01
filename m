Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167631;
	b=wCEJucWhh/y1kdQEFcrhF+ju/IiJmW96p5SIs1wzVSVqCLd2hxHYT660leHmKHHdz+xo
	 QMcVd6Va+rc5Gt3mSO0J8ux1qI+F+GjBD+FCwmWlKio3GEAfsL3tzN2cpL1pfz1mewwAF
	 JQzD+uuNMKhXIrWEAHo7ev8EoCXkUWhwbGG+ereLSh8l2S4w2nKyMOeTd0hXBzWON672L
	 NPRWXuzgr7KC1ywmJKrgjrxg5AReNQoDklEfu3njCjat4k1dW7awcbK1wNtKsDImq1Hji
	 8AThoOzMkUzV6C5AePtUFWdbN8lr7xyHtIGu0Tbt8I8OKDvlMI3o8wB/Lt1kmPqXZOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167631;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ANH7kS1dhFA95ldlOzrgaDR36oMEiDVaNn6QFNe1Uic=;
	b=RWMYzBuvDIG5btJ+iAP2LgF50crhDn0okvJgEk0J5nkA/GAPPBpXp05jYBndX62SF9Jj
	 PEhao9FpjGs8FXk/jGhMPXlZrJzxVAVI0J/0lIl9twQu10MsK3Be/uXUc7dk/OzmJp+Mb
	 8Wqex3C2Bj40jCHOMH+BfC+fBN2rbUzmt4k2jdmPG+vdOLfwg2GGWGX3PCrIXAsmNwUUd
	 uTbxvG5ckfRkjMfIahFCuZoGUg4D8tUsb+xzDDEcpn4lQk2/VxjEO8M9KNh9jQoT3ga7J
	 aXxm4SxxgKt1ZYDexf/CqcPlEFdXcmTaXiU/5qk3p//QxKCn9NV+4yThNNOh+6SyBtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9Gzizv3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0753C606A320;
	Tue,  1 Dec 2026 23:27:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9Gzizv3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA0C81F00898;
	Tue,  1 Dec 2026 23:27:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796167630;
	bh=ANH7kS1dhFA95ldlOzrgaDR36oMEiDVaNn6QFNe1Uic=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q9Gzizv3JJLJOREXkcHlMgYcViH6NaenLMUtMLwW6b+XeZPjHr7+YMwiiFDY1/H4P
	 r+l0dk1DkkOE/Oqd2dcKQC6skHiH1o+lsuFBtNOFdhX/WgsrtBqOfE5uDhwzB40m0g
	 wgc3hldiIIlF8nofLD+iZiAwgWtIMRSulE80ERnfHoPgl9UGeudGzlRgcX6WQMflSz
	 /7cw999To3oDoSsWr0VfNj1OIn1B59f8N6dnsBjTTGT1u1UNQMmdMbH7+xwuwKrGgr
	 W5nWB++FNzPdUxxeV0vkFnHi0A7EfIBlJC9gGbh0lHHPZvnHW1HhXv3bjKC7yHhymW
	 PcwRbyKCgQ7pw==
From: srini@kernel.org
To: gregkh@linuxfoundation.org
Cc: linux-kernel@vger.kernel.org,
	James Hilliard <james.hilliard1@gmail.com>,
	stable@vger.kernel.org,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 01/10] nvmem: layouts: onie-tlv: check both field header and value bounds
Date: Tue,  1 Dec 2026 23:26:48 +0000
Message-ID: <20261201232657.537736-2-srini@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201232657.537736-1-srini@kernel.org>
References: <20261201232657.537736-1-srini@kernel.org>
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

From: James Hilliard <james.hilliard1@gmail.com>

The table CRC does not validate individual field lengths. The field
iterator can read a two-byte header when only one byte remains. Its
value length check also counts the header as available space and can
publish a cell extending beyond the table.

Check the remaining space before reading the header and exclude the
header from the space available for the value. Stop at the first
truncated field, keeping any complete cells already registered.

Fixes: d3c0d12f6474 ("nvmem: layouts: onie-tlv: Add new layout driver")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/sashiko-outbox-219531@kernel.org/
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
---
 drivers/nvmem/layouts/onie-tlv.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/nvmem/layouts/onie-tlv.c b/drivers/nvmem/layouts/onie-tlv.c
index 4da3a704388e..1e397565b928 100644
--- a/drivers/nvmem/layouts/onie-tlv.c
+++ b/drivers/nvmem/layouts/onie-tlv.c
@@ -110,8 +110,15 @@ static int onie_tlv_add_cells(struct device *dev, struct nvmem_device *nvmem,
 		return -ENOENT;
 
 	while (offset < data_len) {
+		size_t remaining = data_len - offset;
+
+		if (remaining < sizeof(tlv)) {
+			dev_err(dev, "Truncated field header at 0x%x\n", hdr_len + offset);
+			break;
+		}
+
 		memcpy(&tlv, data + offset, sizeof(tlv));
-		if (offset + tlv.len >= data_len) {
+		if (tlv.len > remaining - sizeof(tlv)) {
 			dev_err(dev, "Out of bounds field (0x%x bytes at 0x%x)\n",
 				tlv.len, hdr_len + offset);
 			break;
-- 
2.53.0

