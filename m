Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985733;
	b=xatPtsThr4Yj3xgNXihilzu28cBlEglnKw6851vh+iau4rF7CRbhSFTxTAHNN3FfSgIN
	 ZGmab9IX78SCourQ6XCYY7eJR6xnH1DwRdf6xFUxylFyLkp3P6DGYbqVV18DpoAlESPi6
	 gZJUcRnKSuV5RgDhjYuSNxvC4v8TyD4HikArHZa6adnhQ1EpeXHMMOjs4UkMIB9IMblMi
	 SjyT1kTKWuf2C0sWsNCkF9TpE653YYXpprqqyvNC71Xn3WCgLl1fFkYJTDL87BIXoQgHB
	 lcmSvXMAYwOaYTcCzrXYzIFpk0mLxod68JZ39by/WrckFShqFtWRmctGfttMupS8kVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985733;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=G6xptJcP2TJgpP7hyiUgKOO+K1xpAlBaKPYZgMa32U8=;
	b=fKZY5rsMW8scwz2XJ/Hz4jOZj1dCTwlIiiqAWQcp0t3ODHjEfHCEDmeaKy2ZhU1hSK1s
	 0RdVng0dEQuNLwj0TYCtquvP+WiXm+4YHL33ufFzTe4FMh+GVKT7NhhM67ElzDdPMBn8l
	 MZ25sdWbqerIjeHnbYjtWaOOzmw9ADRl12rYcQI0JZYhDzuC3M7sVhtPRrtv+HnwZvWt5
	 7xUjGhFY3vv7oWeXy1GN7vJKUl3iEAdJ7g6JI0ky6MPclnIhGZhRC6UCH5b/sv3sZ9ch1
	 HVlBf3trXYgQ/NgUujdcjUiiwDrQBUuJQsQwuF+whFSbTXKF8nh0dNfGiXLR+OuSo2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3sb8Zcz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E57C6606A31D;
	Fri, 11 Dec 2026 10:42:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3sb8Zcz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2298E1F00A04;
	Fri, 11 Dec 2026 10:42:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985732;
	bh=G6xptJcP2TJgpP7hyiUgKOO+K1xpAlBaKPYZgMa32U8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m3sb8ZcziMH3Lm25PgxOUzenEuFq35J0UdX5VY4AhB1HQ7eulnkIaRzInkJichYWO
	 y13uBA7ZGSUDG0JMKwv26zbudH7sRQ4pVujYtE6mAziGEOOJIV+W0CaeIHZX6cq4l6
	 fzs19nHeh3fJ6NkFIjCwvdyH93s57TPRFh5HgDt/dsL8gOXyKKQK5Q9vqILL0KUu4D
	 J0fkImrFD6jPbZxRS9FLEC/eMuiDdF+ldIs7VQwVlCQRRI6f/rdESgyN5akjMKYQDU
	 e2AyHEfWAM4+5zkqGYGwkMhsVgs4yEg/yDdmq6BF81raWlM+ORlvdL2L/glGAW+c2R
	 VUdwWLvv8Po2A==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
	Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	op-tee@lists.trustedfirmware.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 01/10] tee: qcomtee: Validate all parameters for TEE_OBJREF_NULL credentials
Date: Fri, 11 Dec 2026 10:40:30 +0000
Message-ID: <20261211104200.3403178-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211104200.3403178-1-lee@kernel.org>
References: <20261211104200.3403178-1-lee@kernel.org>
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

qcomtee_root_object_check() only rejects TEE_OBJREF_NULL on
QCOMTEE_ROOT_OP_REG_WITH_CREDENTIALS when num_params == 2 and the input
and output object references appear in params[0] and params[1]
respectively.  Because qcomtee_prepare_msg() groups parameters by type
regardless of slot order, user space can bypass the check by reordering
the parameters or appending an extra parameter and register as a
privileged QTEE client.

Scan all num_params entries and reject any input object reference with
id == TEE_OBJREF_NULL.

Fixes: d6e290837e50 ("tee: add Qualcomm TEE driver")
Closes: https://sashiko.dev/#/bug/linux-c6fcee36-b47f-4110-a829-00e9a88dbc17
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/tee/qcomtee/call.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/tee/qcomtee/call.c b/drivers/tee/qcomtee/call.c
index 4a597eeaf174..c891226fb626 100644
--- a/drivers/tee/qcomtee/call.c
+++ b/drivers/tee/qcomtee/call.c
@@ -372,10 +372,11 @@ static int qcomtee_root_object_check(u32 op, struct tee_param *params,
 	 * credential object represents a privileged client for QTEE and
 	 * is used by the kernel only.
 	 */
-	if (op == QCOMTEE_ROOT_OP_REG_WITH_CREDENTIALS && num_params == 2) {
-		if (params[0].attr == TEE_IOCTL_PARAM_ATTR_TYPE_OBJREF_INPUT &&
-		    params[1].attr == TEE_IOCTL_PARAM_ATTR_TYPE_OBJREF_OUTPUT) {
-			if (params[0].u.objref.id == TEE_OBJREF_NULL)
+	if (op == QCOMTEE_ROOT_OP_REG_WITH_CREDENTIALS) {
+		for (int i = 0; i < num_params; i++) {
+			if (params[i].attr ==
+			    TEE_IOCTL_PARAM_ATTR_TYPE_OBJREF_INPUT &&
+			    params[i].u.objref.id == TEE_OBJREF_NULL)
 				return -EINVAL;
 		}
 	}
-- 
2.56.1.987.g2ec0ab4260-goog

