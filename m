Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360481;
	b=P5B5eISfQR5tbdTJcfpsE6Awo17F4DBfPSmoITVllB+QtYxkn69rXcRlGIVJV0nNLeok
	 tioYH+G4ctxqGB4TU3cmw4SuCjiuM8PBDzl3Egmo9VExG3Kd6SnmUR8SXIkUFPJJ9RFgv
	 B+vgEgyVSCcRZN/owZGBXzwnLGxEXUsg7NQrdpHbU0c/1U6pdBOcCfwoH5J1QGrtDoFG4
	 rs88E7yjsevcsKnuxZ+hzTobH0ZvzOMZo17hlnU4vFgykt5cNJuJrXvO389+DRApjCFk9
	 F/m9X4KBOVjVx98ojAxWOIo2kDTc++y7DFtgwk2rB9NGFxDc+53xQYkWRtF1qqPRfXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360481;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=D/6+FQJG0BbrSvdDOZL3y4G3fmmDxfQTQxc4fgtd2E0=;
	b=eDf9QrwOnOTb1//s8dUFjP/fCiUJiSoX8zH01y3Y8x/fYiAd8stgKT0smjo4nhOtsYHo
	 npjTYPvI44wfklMzDHc36imyrdzoStYci0vIUpL28uoSm3hHPqD7hkXL+04G8x/tAexEr
	 KyY793J9JB3jDj70HrtI/zd5RPW2oICqFCVzAi1VEFGfOjHe2Ho6A7Y5DG6ePFqohFwUe
	 VVywkgR/UoPjXLWYK8OzaucRD+MGwK5UE0FiPgEGoUVUBigXZ/rNqfIxMfLJYJaGYwZ6z
	 Ap3/Wyj93ARw6ssb3yTz0tdjrX7fQglzZCpoFS2I4WuJLNTAtbuenUEPJ+l4qz/SjrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQ4Oy2Yq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E88E0606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 05:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQ4Oy2Yq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B69DB1F0092C;
	Fri,  4 Dec 2026 05:01:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796360480;
	bh=D/6+FQJG0BbrSvdDOZL3y4G3fmmDxfQTQxc4fgtd2E0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aQ4Oy2Yq7IoKHUtSMNGdPESz97SjAwLRZ8aerqpxZhE+e4dOmj/3Mdi/1jn7h3W4S
	 7ZmY6G9voKTYxa2QJUbbZ78cr0lYresr2AayybUhrXnWD56SlGrLKW6Oa8ageZ3m/M
	 f2SKe7zn0jdYnqVNDX/un9rGltNPE7EIqprK6quT7hI4bpLNfiJc4tfBJQRr3suNRz
	 t1R3wg7cDU2PvhqL8Jx06mdrQqowNJShPCF3LIOjszQn0EbIriDxQ+GfPQ2qz0zyJY
	 OMD7Dq2BeT3caRPF56v9uc8C9FKzzNLPsZkVQ9f/HhiZkMa3TqvNNFpHuEUPORWuAR
	 KAeSR2fjxKS/w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Seohyeon Maeng <bioloidgp@gmail.com>,
	minki@morningstarsec.dev,
	Jason Wang <jasowangio@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] vhost: split out-of-order used ring batches at every wrap
Date: Fri,  4 Dec 2026 00:01:18 -0500
Message-ID: <20261204050059.2705382-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120220-overrule-rebel-abe4@gregkh>
References: <2026120220-overrule-rebel-abe4@gregkh>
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

From: "Michael S. Tsirkin" <mst@redhat.com>

[ Upstream commit 5570a998b884c988dbe105430d7e2d8e9411e37e ]

When a completion batch larger than the remaining space in the used
ring is added without VIRTIO_F_IN_ORDER, vhost_add_used_n_ooo() splits
it at the ring boundary only once. vhost-net can batch up to
VHOST_NET_BATCH TX completions, so with a queue smaller than half the
batch the tail of the second chunk runs past the end of the used ring
and into whatever follows it in the vhost owner's address space: with
a 32 entry queue, last_used_idx % 32 == 3 and a 64 entry batch, three
used entries are written past the ring.

To fix, keep splitting the remaining batch at each wrap until it is
exhausted.

Cc: stable@vger.kernel.org
Reported-by: Seohyeon Maeng <bioloidgp@gmail.com>
Cc: minki@morningstarsec.dev
Fixes: 2b3b35eb989 ("vhost_net: batch used ring update in rx")
Fixes: 4afb52c2af44 ("vhost_net: batch update used ring for datacopy TX")
Cc: Jason Wang <jasowangio@gmail.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
[ sashal: Adapted the loop fix to vhost_add_used_n(), where the older code has no separate out-of-order helper, and kept its trailing smp_wmb() and index-update tail. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/vhost/vhost.c | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
index 3e0ed85898b90..451663f834cb9 100644
--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -2438,21 +2438,19 @@ static int __vhost_add_used_n(struct vhost_virtqueue *vq,
 int vhost_add_used_n(struct vhost_virtqueue *vq, struct vring_used_elem *heads,
 		     unsigned count)
 {
-	int start, n, r;
+	unsigned int n;
+	int r;
 
-	start = vq->last_used_idx & (vq->num - 1);
-	n = vq->num - start;
-	if (n < count) {
+	do {
+		unsigned int start = vq->last_used_idx & (vq->num - 1);
+
+		n = min(vq->num - start, count);
 		r = __vhost_add_used_n(vq, heads, n);
 		if (r < 0)
 			return r;
 		heads += n;
 		count -= n;
-	}
-	r = __vhost_add_used_n(vq, heads, count);
-
-	if (r < 0)
-		return r;
+	} while (count);
 
 	/* Make sure buffer is written before we update index. */
 	smp_wmb();
-- 
2.53.0

