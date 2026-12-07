Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655296;
	b=NhQC1voLhCDkSrAt8dYplC++df4YfV/gwBMJuL81f3UeErW72eRUXNFnPrY9/+OkTjgV
	 hn8Q+Wv0QF1NlE2tEffNGg2bU7MkC9/OUcJDZdEYWpi1jYkgz0fzgnlPj92NtJ6IKQzTR
	 iEjYvJGrH3wFAyC/cPQ5pioPcU7yTLTYnIGuwkGy/U0pHwPc8KnJv093RkNrHCXGjB9Al
	 uPzlN57z5GQ/g+0sPw/exDiov4TAl/P+xZLYLeV3hvP8+MbA7vfy2w0xQKSUn+xg+WcKJ
	 LMJeYfrUeLv/HwrMv4axhpwXT7m/tyr39LacCxlbdgZbKfBD7qNFagJzh5IEWUAcw9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655296;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Lx2vX6kfGoYCoo4BQT0zBNBTdeGRXUv3BLj7fC+Kpqg=;
	b=q6uK2r5MajrUlQ0aF3rtwReNdWsU2aHX0GhtD27Mh6pglIaTCa3pJ72W+YoF9TEDUryM
	 gN/Us2njT1LZ+VkxaVIZN5JVxrFaizEaYyaBe1eJtNI4UpHfEcr53gx1T/xnsysYJpyvd
	 T0qoM505ns4EqkfuJziViyXQMXEhUtz/hQnEZ0+Z/e1e+IXQ6cpDOHESk3pXKZo3ULhG3
	 TBaoL0cr4k4bJ00WAlsKrCIAQudvF9zEIoIWYP60n+zRtJMvzhrPei9wWKyS1Mz+yKjHP
	 kTzqAjXPpkvNOEV9gvh7M9uTYo+X1Fhzr7CYJKekztgSzmpyXKZo/35gQ2+m92FICRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fFHMh5c4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 605C2606A68D;
	Mon,  7 Dec 2026 14:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fFHMh5c4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63B551F00A13;
	Mon,  7 Dec 2026 14:54:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655296;
	bh=Lx2vX6kfGoYCoo4BQT0zBNBTdeGRXUv3BLj7fC+Kpqg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fFHMh5c4QUL+atE+jlvuRRqs4CbIVLPp8BeOZ2bzg/QRt8bSUDZYq6TBPhNeT5SVf
	 WTldlTBHF+X55VsgW4Z1/KdkhXyppvKFvJv8z32jJ4JqzAz8DLNvsRlvzZQr+HCsYs
	 Qu4B/52ku9sNPYH2jjYHs8n5hlctdm/y0OaFM2zWpobqqowzuGTgBJpDrvRQ9+7MBq
	 ePnGVFPo0FCY2ptkg3QQAIGP6KQbVEdzc48JYXRg0sa8GdVd4qVlTjUSGsxTJEZWPj
	 moD06p1TPGsZPnZcK+nWzdaM9b25Ga45iM10fIbivdx0lrXEiKY6KOufrIt2kgvKeS
	 N0rgFM2l/1gHA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>,
	Hannes Reinecke <hare@suse.de>,
	Nilay Shroff <nilay@linux.ibm.com>,
	linux-nvme@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 05/10] nvmet: Free namespace via kfree_rcu_mightsleep()
Date: Mon,  7 Dec 2026 14:53:25 +0000
Message-ID: <20261207145416.3697979-6-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207145416.3697979-1-lee@kernel.org>
References: <20261207145416.3697979-1-lee@kernel.org>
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

nvmet_ns_free() erases ns from subsys->namespaces and frees ns
immediately with kfree() without waiting for an RCU grace period.  A
concurrent nvmet_req_find_ns() under rcu_read_lock() can load ns just
before xa_erase() and dereference ns->flags or ns->ref after kfree(ns).

Free ns with kfree_rcu_mightsleep() so RCU readers complete safely
without stalling per-namespace configfs removal with synchronize_rcu().

Fixes: 408232680707 ("nvmet: Fix crash when a namespace is disabled")
Closes: https://sashiko.dev/#/bug/linux-a674b331-ed9a-4029-b6d0-2a1abec4aaf0
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/nvme/target/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
index e31d65228c11..4a8c1b989f5b 100644
--- a/drivers/nvme/target/core.c
+++ b/drivers/nvme/target/core.c
@@ -711,7 +711,7 @@ void nvmet_ns_free(struct nvmet_ns *ns)
 	up_write(&nvmet_ana_sem);
 
 	kfree(ns->device_path);
-	kfree(ns);
+	kfree_rcu_mightsleep(ns);
 }
 
 struct nvmet_ns *nvmet_ns_alloc(struct nvmet_subsys *subsys, u32 nsid)
-- 
2.56.1.915.g69d5ec7298-goog

