Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912484;
	b=On3Uvsw7tWTAd5mUtHCOxqubN0l7FFUXa2URBFq9yUyOnedw0/O+THphuWujvDA5KThH
	 5mx0SsizZnnCY6Sk3jy3FjYaI6CMuPl1WJIhJGu+rv48uAS1u2FmWrm+wmOQ4vxMc8fJe
	 GVj1HwFVwv5LsIbOcHzN0qeqm74zsNIDQWHJtYpoD9voGNH9KxvqyPH0a5YTN2HHJXZLh
	 Nn67duB0/c6+GHAqpKNgKFsUXASn40288/lZF+1NUptj3CLU84JMx9OY97ybYsmaP9Do8
	 Bj21lgVE0pSJz4HKPYWfw11zYiFLikXbD5ygvec+ntqVi3g66NMdY+BSuxwuaBsDBFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912484;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+0g917tiwCCvjxle3VFpT2sP21p7+gOxfoeRwkgB3ME=;
	b=LP3eY7Qmaku+6FLRMw7EjMjaGAuBpWCxgPjoxkSp97iQpjB1pTCeG2da/XPhP00g991Y
	 6XfIFUUamfCbnELqccA0HPoiPBWWXOKajT4o9hN3q1Q5gDamC6K4+q11UEtM9/8iG5Ogh
	 LrLEeh9zbuWcRqpQ9Sy6JXJfQgfauRaQDeHx0Lbwu/I+OWMikbQVvXDWrf7/dVeguzvqW
	 JjQqobggMkLKnsvpIDMWObgFds0VWJ+1N3PBr6KzoB0jnIy5UFwdn3N24lN+dqcw1dm1z
	 J1GNPi1oaAaTSZo242b3fqBrO3A/gyNjujB5o6/JemC7o1CT/q+381ck/2GMBZ+nuOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MH5gR2mU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4589606A68A;
	Thu, 10 Dec 2026 14:21:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MH5gR2mU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A48C01F00A07;
	Thu, 10 Dec 2026 14:21:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912484;
	bh=+0g917tiwCCvjxle3VFpT2sP21p7+gOxfoeRwkgB3ME=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MH5gR2mURjQq00OcT+2eTrvk1ZoiAcBZxefGn4v/D3g2JJGfQq5hBgdrW71Xd07WP
	 Yo/8Q/896aTbjumHFPqndQGph/xELChzlecm/llZK391KdF+Q/5PqWbu75k37qQUgQ
	 YfMn4pfwHxgCaRpDH9TmnCDYHTRJeGEaiYQfoS8B+fx5JGntXDu61BSTZUHTeXguk3
	 6bLJNEwYIsO+MbAQHAktM9RwlnHeDxTXRJihjlzBJH1GlpJ34peq+hgVkkee6IUjYK
	 LwruQb7h4xpXCU9EJPPoDuS6eKk9nOBw8ajaHFFf5NUc4/d5Xz2d3j/TPplrNG+Tm5
	 goAysnt47/DkQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Rahul Pathak <rahul@summations.net>,
	Anup Patel <anup@brainfault.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 3/9] mailbox: riscv-sbi-mpxy: Validate shmem bounds in message send helpers
Date: Thu, 10 Dec 2026 14:20:25 +0000
Message-ID: <20261210142101.2525555-4-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210142101.2525555-1-lee@kernel.org>
References: <20261210142101.2525555-1-lee@kernel.org>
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

Neither mpxy_send_message_with_resp() nor
mpxy_send_message_without_resp() verifies that tx_len fits within
mpxy_shmem_size before copying into mpxy->shmem.  In addition,
mpxy_send_message_with_resp() checks rx_bytes against max_rx_len but
never verifies that firmware's returned sret.value is non-negative and
within mpxy_shmem_size before copying out of mpxy->shmem.

Reject tx_len > mpxy_shmem_size with -EINVAL in both send helpers, and
reject negative or out-of-bounds sret.value with -EOVERFLOW in
mpxy_send_message_with_resp().

Fixes: bf3022a4eb11 ("mailbox: Add RISC-V SBI message proxy (MPXY) based mailbox driver")
Closes: https://sashiko.dev/#/bug/linux-3c3c0397-a448-41ba-bb19-e7f98ccf265a
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Adapt cleanly after dropping the preceding riscv-sbi-mpxy irqsave patch
 drivers/mailbox/riscv-sbi-mpxy-mbox.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/mailbox/riscv-sbi-mpxy-mbox.c b/drivers/mailbox/riscv-sbi-mpxy-mbox.c
index 4ebce35a8b6c..5f607ee4bb5c 100644
--- a/drivers/mailbox/riscv-sbi-mpxy-mbox.c
+++ b/drivers/mailbox/riscv-sbi-mpxy-mbox.c
@@ -245,7 +245,7 @@ static int mpxy_send_message_with_resp(u32 channel_id, u32 msg_id,
 
 	if (!mpxy->shmem_active)
 		return -ENODEV;
-	if (!tx && tx_len)
+	if ((!tx && tx_len) || tx_len > mpxy_shmem_size)
 		return -EINVAL;
 
 	get_cpu();
@@ -257,6 +257,12 @@ static int mpxy_send_message_with_resp(u32 channel_id, u32 msg_id,
 	sret = sbi_ecall(SBI_EXT_MPXY, SBI_EXT_MPXY_SEND_MSG_WITH_RESP,
 			 channel_id, msg_id, tx_len, 0, 0, 0);
 	if (rx && !sret.error) {
+		if (sret.value < 0 ||
+		    (unsigned long)sret.value > mpxy_shmem_size) {
+			put_cpu();
+			return -EOVERFLOW;
+		}
+
 		rx_bytes = sret.value;
 		if (rx_bytes > max_rx_len) {
 			put_cpu();
@@ -280,7 +286,7 @@ static int mpxy_send_message_without_resp(u32 channel_id, u32 msg_id,
 
 	if (!mpxy->shmem_active)
 		return -ENODEV;
-	if (!tx && tx_len)
+	if ((!tx && tx_len) || tx_len > mpxy_shmem_size)
 		return -EINVAL;
 
 	get_cpu();
-- 
2.56.1.987.g2ec0ab4260-goog

