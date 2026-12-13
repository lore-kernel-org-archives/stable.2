Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178534;
	b=CetHGZlNBclcuiurORk2d5/wQKlJxJel1ijULzszfsAI1gBpYuJI+4jnRXQl1KK8pCUd
	 OcmYWGEzUuoPHMAFBQq8PO72ZqeaCd3xt4lhyYsS7IcttmmdqvC/L3W1v6VHxgNXYTbMq
	 I5aHqcQZtYBjM8fq1QCYmJVdiuINAx4x70ID8OqMmiLsoM9H5WxDRbJj5eQWmkU3hecPG
	 0WoFOZa/sio3BBVK4rX0/dI98qtdvBoo5c0hhGyJNOCSDyOOaqKf24sKpyJo5qUWSztX3
	 i4Jd/ZKdhItwmtVPcw7iQgWmX7H6sfuY3z1xSt3huJ8JHt51y7TjJFugYrIIiY+W75g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178534;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rwoRsp+9wK1Uqo5XTjIFKP4Dvs2bjKo6Vhu4Jw6+G+U=;
	b=rHSr+YYUsEXrRGvffsOWUKBtCN7r3/6jFMOiylUYhxPU98JBerBaMWMzWQNWcq8XlLZC
	 HzPwrAYWmPLs30+GaWmjyjsOdICU68vaSePXrR1ww0q1oy001F97f3/a8tNFTfRSITvjH
	 kZi15pNuPYHdDiNhG4qJaGFgO3ZFDfpv9pAeH4phBmA+vZTzOSJ7o0qcpQ49Gk5NaOxlC
	 VMhlU0UpqDeh4e/MiIh7f926edgFr+omavpRSg4tb0bG2cz4IL0+NcSbUD0c/rGIc+NKS
	 DuF1Zj092MWTzySZ7u/MQX9En0SfOHXJhy0IaacXVa1zd9+8Pj4sTNNn8OuokV20FZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IXddoTcA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08D48606A6B8;
	Sun, 13 Dec 2026 16:15:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IXddoTcA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BAF81F00936;
	Sun, 13 Dec 2026 16:15:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178533;
	bh=rwoRsp+9wK1Uqo5XTjIFKP4Dvs2bjKo6Vhu4Jw6+G+U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IXddoTcAQceliYWBDzqqcnUV2UdzSLljx/6sQemDF7kLRzucQazQ7KF96uuH2rElV
	 SVF95mIQiuuzvwgB8Ldb++gTtFJUpOD0ZY4muLXbkRh7FmBI6YL7akxJKBEt/Kl1mO
	 AuXenknWJK0eqgg5hYOWvxYQ3tjy7W73nQ1VibOqdqVpK0a0YRu/PwjyCUSGYFGzn1
	 jXJtR7k4717kfFfbMjWhjMVnA+s141uc1rYRyewjNKOcIXzE+FJ/mF3tMhrFKbb7Pl
	 Uy0O/rmAjEb1jJfi4B+growdkQ2k/YlrpsQ7ft3VwwCyWGTXIqiFaD+pe2zQTnplXb
	 RkezHdhKRYvMA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jorge Lopez <jorge.lopez2@hp.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Muhammad Bilal <meatuni001@gmail.com>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	platform-driver-x86@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 04/10] platform/x86: hp-bioscfg: Avoid integer overflow in audit_log_entries_show()
Date: Sun, 13 Dec 2026 16:13:22 +0000
Message-ID: <20261213161447.3225155-5-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213161447.3225155-1-lee@kernel.org>
References: <20261213161447.3225155-1-lee@kernel.org>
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

In audit_log_entries_show(), count is a firmware-supplied u32 and
LOG_ENTRY_SIZE is 16.  The multiplication count * LOG_ENTRY_SIZE can
wrap around 32 bits and pass the > PAGE_SIZE check, causing the loop to
overflow the sysfs PAGE_SIZE output buffer.

Compare count against PAGE_SIZE / LOG_ENTRY_SIZE instead.

Fixes: 63e8f906e94e ("platform/x86: hp-bioscfg: surestart-attributes")
Closes: https://sashiko.dev/#/bug/linux-a739fa4a-df43-4a06-b179-67948c1f9581
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 drivers/platform/x86/hp/hp-bioscfg/surestart-attributes.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/surestart-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/surestart-attributes.c
index d689ee844be2..856e836897f2 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/surestart-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/surestart-attributes.c
@@ -67,7 +67,7 @@ static ssize_t audit_log_entries_show(struct kobject *kobj,
 	 * The show() api will not work if the audit logs ever go
 	 * beyond 4KB
 	 */
-	if (count * LOG_ENTRY_SIZE > PAGE_SIZE)
+	if (count > PAGE_SIZE / LOG_ENTRY_SIZE)
 		return -EIO;
 
 	/*
-- 
2.56.1.987.g2ec0ab4260-goog

