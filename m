Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926653;
	b=VUmrNks0so/d6wDZyplDKqzVUL4WqbAtP9DxHym7qpIM9k871MN9YgKbzofcqFxm2R/o
	 jgIar9yUd8uKRXXUsj9NLeHKjbA5kmRA5c2udgVAxIQu4ToyhkuI+EvFmDHzuV60wSwd1
	 Vh34LyfVCviJS0YKrEK66HevkxHUkCYxNUfFtqyyOTpcRkDJgXeEATE/Zo0vFT1j1OaQi
	 ZpEMrpZimxcahZq+LvpW50uj5wPZ2SoFjnjwXQ+hllRGwmNkKS3PcQ8MGJy1a7vaensnU
	 U5326bpXg72EpjzUHzWkUFkZOU7heKVpSfIdTy2s1h7StuIyyL3bB9K0wVlzsycJxiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926653;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=g6MCYIMcaVd0Q6cuQbT4IITHX2f1Llg3n96Qtmzh8dA=;
	b=bBzu6c4sQiIyvrXGG8pzATz9ys43R+C3LT7GvNRBs5j4bfIm0wR3wlA/tmGIVpxZzO0k
	 nLQHgg+Nr/D2dALPzB5IKkyopDb9V+nU5BbK5RXQi/dC0nRK8vY/vMu7G0w99JS71xY93
	 7jxrEFIiq5M+csaOjw7bw0iem+kp+gwmD1uq4s2mRfE7bz+l3gRJ0aLpSTOd0aw6LwxDH
	 AIR2ST5nzlFqCnKxb8D92qX642RgJsSoHrm8F2y1CIX37ZW3g45ZTAqmIWGcvumkFy5hX
	 JK7ckx2nHt+gIuBZBFrsqE+pesY5KwXmvGUT41jw/eWZKFJxcRtU+ZduwqXzEhtckdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dwwFdc1l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44AC6606A325
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:17:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dwwFdc1l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 517451F00A07;
	Thu, 10 Dec 2026 18:17:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796926652;
	bh=g6MCYIMcaVd0Q6cuQbT4IITHX2f1Llg3n96Qtmzh8dA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dwwFdc1ldOw69BNBHX64faFr5CPn4MrIyaLLSTgLUBPLEwoVI9PQyPJkLJ7qYAGJS
	 1MVnED38JvXiM+tGKTbmBfFZ+TTtSWQb/v+DcLoq5S3mlhMv/3Xhvuo8SAIn/X4s3f
	 s8IGBeLpmOEixeUwA5rFVyeqYaPHeHi17IMc6ly10IYFZlbtreaD4pwp4psYkO1N37
	 R0h3rJgZPBH3Ad9QeF0HA3ftw3CdilYHjX7NBB1LB4N29+TIbYQL/j5Ke056tXEQQW
	 7y0qeVw3+wQ7ze+OndT61UpSUYzSeoHv5SoBpRJVasuycnHmCNILr3+qRWbtjEg5ml
	 Q1yD8AlQBdaKA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Minas Harutyunyan <Minas.Harutyunyan@synopsys.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 1/3] usb: dwc2: Add core new versions definition
Date: Thu, 10 Dec 2026 13:17:29 -0500
Message-ID: <20261210181649.4013059-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121028-trembling-dreaded-204e@gregkh>
References: <2026121028-trembling-dreaded-204e@gregkh>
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

From: Minas Harutyunyan <Minas.Harutyunyan@synopsys.com>

[ Upstream commit 799d9c2750b885ad46d5eea9fb1a331b31e1cde5 ]

Added new versions definition for HSOTG core v5.00a and
IOT HS device core v5.00.

Signed-off-by: Minas Harutyunyan <Minas.Harutyunyan@synopsys.com>
Link: https://lore.kernel.org/r/7fc17fe275a54c8a9e00cd00ffc19e62418c1f84.1708948356.git.Minas.Harutyunyan@synopsys.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Stable-dep-of: 3424a1e60694 ("usb: dwc2: fix fifo reinit in dwc2_hsotg_core_init_disconnected")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/dwc2/core.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/usb/dwc2/core.h b/drivers/usb/dwc2/core.h
index f29045694425c..a558f83ef7e3e 100644
--- a/drivers/usb/dwc2/core.h
+++ b/drivers/usb/dwc2/core.h
@@ -1111,8 +1111,10 @@ struct dwc2_hsotg {
 #define DWC2_CORE_REV_3_10a	0x4f54310a
 #define DWC2_CORE_REV_4_00a	0x4f54400a
 #define DWC2_CORE_REV_4_20a	0x4f54420a
+#define DWC2_CORE_REV_5_00a	0x4f54500a
 #define DWC2_FS_IOT_REV_1_00a	0x5531100a
 #define DWC2_HS_IOT_REV_1_00a	0x5532100a
+#define DWC2_HS_IOT_REV_5_00a	0x5532500a
 #define DWC2_CORE_REV_MASK	0x0000ffff
 
 	/* DWC OTG HW Core ID */
-- 
2.53.0

