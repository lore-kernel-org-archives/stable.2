Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798812384;
	b=DKA8ZQr7HVaYB9tHXaswJANrBAfKIJy9n5RTleJmPZAaRMw/sXk2Qw7+fGT6WXDsBwhQ
	 xRmHc7utForRJkMlhu5+EUsgg8o07ycX77XAyyf//3s6NTustQJ6rnQyR+xM5HRHGfph0
	 /cxwlnlHN3QXGgiVKDrfsjUuYwbhJu9p71s4NISrvEoQcMWL8DeSNkcirpDbvTaLnVW4I
	 gCYzHshQ9RMDpCog94KwmqBZBj/aZVEO/xi/JrffqlRWsJUx+zKSOWpTBaLFsQyCxFJq9
	 sq5d11gf4vQQuro9+e0laUiulPofyReA8koeXVvd6tc3anqQzhKCO02hVACov7Nth+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812384;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=1TLYoO6RuM9DMPpLasw5eNsp0Fp2cidF8ZhBtud77vc=;
	b=OWpdS+nxjtyOnandmo+2+pJrrLvFXdrvdA4nhw/w8NZniCNqiw6gr/2Qu6HBgp1tT3Rk
	 d7AiZT072X5gPTmWD5O6ZAeBqU84sRfwYhmEON4zAhuIujod8nl1QSQ/ugdzC80j57MLZ
	 y/WnMviwLU+UxKsRdjRIs9kOHgBTjrN8GT6sc8kwzCoiki5Q0Uce9JHc1Qf7TfC33KQME
	 LiA3Y5OIRSgsBtD+M2DeN6vLJqaDHjJu5QQXfRVmVOYHtSjIZ8/1v0rKRozPxQFpZcnRI
	 URKq3/7j9Xzu61cvzPdsjMCv4s1VWVZeccy3oBRC7sDo19GfQWB0wfihIV6nfx3JiLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jTBSsIc5;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 902DA606A31F;
	Fri,  1 Jan 2027 14:06:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 902DA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jTBSsIc5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=1T
	LYoO6RuM9DMPpLasw5eNsp0Fp2cidF8ZhBtud77vc=; b=jTBSsIc5rQEI6ZQsU8
	KZOeV4uVyic/1jMhcAmOKiuKhFB3pnllGCC37t0HkdtHANmWPUXDPsJBy+OKmR+o
	D7mtAHV2+4B8UpE9IeYsEtzQLUBUD9lxrrf+EHXL8XI02oedzweVb6EXrd4ohr6C
	7YDV2rfTIKIlQwLbvjmobsV4g=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3_ySPsjdrMLj2Sg--.64644S2;
	Fri, 01 Jan 2027 22:05:04 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: richard@nod.at,
	miquel.raynal@bootlin.com,
	vigneshr@ti.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com
Cc: chengzhihao1@huawei.com,
	linux-mtd@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] UBI: fastmap: reject fastmap with zero EC count PEBs
Date: Fri,  1 Jan 2027 22:05:03 +0800
Message-ID: <20270101140503.3171396-1-junlin_0118@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wD3_ySPsjdrMLj2Sg--.64644S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tr1rtF4UuF4xAFWfZw4rAFb_yoW8Gw4DpF
	ZY9rWI9ry8Jw1xJwnrJw1UuFZ8Xw48AFWIkFyft34Yvan8Zr4UCr4rtayUtFWDtFyvya42
	qrnrW34Dur4kAr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jGPfdUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC+BB5DWs3spB4lQAA3P

ubi_attach_fastmap() computes ai->mean_ec via div_u64(ai->ec_sum,
ai->ec_count) without checking whether ai->ec_count is zero. A
malformed fastmap image with a valid CRC32 but empty EC lists leaves
ai->ec_count at zero and triggers a divide-by-zero oops during attach.

Guard the division by rejecting such fastmaps via fail_bad so UBI
falls back cleanly to a full scan (drivers/mtd/ubi/attach.c already
guards its mean_ec division with ai->ec_count).

Found by LLM-assisted static analysis.
Compile-tested with W=1 on x86_64 and verified on x86_64 QEMU with
KASAN and lockdep against a crafted fastmap image on nandsim (not
tested on real flash hardware).

Fixes: dbb7d2a88d2a ("UBI: Add fastmap core")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 drivers/mtd/ubi/fastmap.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/mtd/ubi/fastmap.c b/drivers/mtd/ubi/fastmap.c
index 3f9fb7c18..5afc5d65e 100644
--- a/drivers/mtd/ubi/fastmap.c
+++ b/drivers/mtd/ubi/fastmap.c
@@ -685,6 +685,11 @@ static int ubi_attach_fastmap(struct ubi_device *ubi,
 			goto fail;
 	}
 
+	if (!ai->ec_count) {
+		ubi_err(ubi, "bad fastmap: no PEBs in EC lists");
+		goto fail_bad;
+	}
+
 	ai->mean_ec = div_u64(ai->ec_sum, ai->ec_count);
 	ai->bad_peb_count = be32_to_cpu(fmhdr->bad_peb_count);
 

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

