Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985740;
	b=fwAkjqg08Wz5P2GYEfczMF/C0Sbb9qqr7EGe0NbOrF4B+nf1zacZx9ljQCTdzyS/VBar
	 FC8eR7m6xVb6dCcFPopXmxsLOAFbq14HgblbCeeeYIQfyh5pobujBtJM9g4JHdPMhqaZb
	 lK9xNH7JOEd6+GyrpjV+zLpNgBicQ0mvO97N/1QieMXf+LBkvtEuAXrNEAf2npuTiQgzV
	 HVza9BdvEMSF1bEEJ/DfzsAHZOhHyU6aGIcISyezixNiqJ+ojSI52HzceEkD3v2Va1DjL
	 BVWojViqayQGSpnooX+e0snEjeNbi34auZWmZjOFxvKMFzZxYERKoN4GXO0CKdbGirg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985740;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OU93yZKAGxgC0GO3BVtOmuZ2AFZBiSDqBJwOOYg2wlM=;
	b=rpG9T3J8vVRTaY2ihAMiXUujsTfrmr2d83CjGh+WU3zfjUdMtYUWOzyLlCE8PEvMO/SP
	 mvp4AvYE5WJVhmsx71JpNvpGkTSnntGlXu0g8J/Qb7lu906o1EBCPzjuK12j01+aOwsrI
	 JUerWSVxjoAdmmfqGFLbU52QVGfyBGlK0n8wGpGNBPHMOxa6IcYLYD4J64zrbA0NKJaA8
	 nm3at9Ikf90CTPQBmDDH5VMi2O42+Zwn5xG0qYSo6SzpMizHiO99MvCRaWQhXo7gQQ3Hr
	 E+hHctM0RL6huNBRiWNnAPRv7gQp6fdgFHfEuznNUjx3mZhkyB6BxANYmOjSsPdoOtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NzbQXVjA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F654606A33B;
	Fri, 11 Dec 2026 10:42:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NzbQXVjA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 473861F0092B;
	Fri, 11 Dec 2026 10:42:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985739;
	bh=OU93yZKAGxgC0GO3BVtOmuZ2AFZBiSDqBJwOOYg2wlM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NzbQXVjAZDdYX7Az1Nle9/swgsv8KbTItnsvJIUjwQrH4HYrNqkTVfHObkwCUg4yn
	 5mliZxzBM4bTBncfvLA2JZBFFPzW+cauWCilK7TJQ1DWDNq+Og/uH2Ezw11xl4SlSf
	 k5qNl7vW/90zJErodrKK8o97Vi95RCxreML+3Q6L9nKsQqpDdtxXf4nO7ltopYLU0r
	 vQQRTasXbglJJ6Z9HZeBdGteVGBihH9UNhk2/UjcJSvT6KBzbAhIVdIku7W9EO+cFx
	 0Pa5s/GopNiYi8U/Lb9KdpxzAZomIhKjoU1/unmxGwrJ7oiDnHHDdAHeyiRDh3tOE1
	 fbYTrn7Q8MoGw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
	Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	op-tee@lists.trustedfirmware.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 02/10] tee: qcomtee: Release input objects rather than input buffers on error
Date: Fri, 11 Dec 2026 10:40:31 +0000
Message-ID: <20261211104200.3403178-3-lee@kernel.org>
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

When qcomtee_prepare_args() fails inside qcomtee_cb_object_invoke(),
the error path intends to drop references on input objects but uses
qcomtee_arg_for_each_input_buffer() instead of
qcomtee_arg_for_each_input_object().  Because struct qcomtee_arg stores
buffers and objects in a union, this passes buffer pointers to
qcomtee_object_put() and leaks any input objects.

Use qcomtee_arg_for_each_input_object() instead.

Fixes: d6e290837e50 ("tee: add Qualcomm TEE driver")
Closes: https://sashiko.dev/#/bug/linux-72f448a2-7ab4-432a-94c1-5a2820c737f5
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/tee/qcomtee/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/tee/qcomtee/core.c b/drivers/tee/qcomtee/core.c
index 60fe3b5776e3..2f85fbaad4f6 100644
--- a/drivers/tee/qcomtee/core.c
+++ b/drivers/tee/qcomtee/core.c
@@ -661,7 +661,7 @@ static void qcomtee_cb_object_invoke(struct qcomtee_object_invoke_ctx *oic,
 		errno = qcomtee_prepare_args(oic);
 		if (errno) {
 			/* Release any object that arrived as input. */
-			qcomtee_arg_for_each_input_buffer(i, oic->u)
+			qcomtee_arg_for_each_input_object(i, oic->u)
 				qcomtee_object_put(oic->u[i].o);
 
 			break;
-- 
2.56.1.987.g2ec0ab4260-goog

