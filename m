Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227348;
	b=LOFHAY9FYKwa4FJYeQaEpDD2oWrGCBrvD31xuzTx/jFQf61U+JFEQ4FP14D/csPm+/Ru
	 aU7lH3+8uGH935C4JKJV5sS3KEU0NSpfNA6ygUbt70L+Z3TYEM83weNjbtsC+ojcHsAAG
	 ne2/yPVd2bZ+0kWoUWou73HnQCrbdsC/2gJaX9LCdws5gu/yE8n0dq3ndPvovfLVlLjZA
	 YbdnGXVqKrILa/B+ZHWQSp6CcrdL29OFbBn5jzpEhbAcRCBcsAqTbTLxgcjb8Dw7YEAcW
	 yneoHIaLuy1/qKM3sQ8M+vpNnBMtBnCEBWmJIq76k6S+GKttMMIYTWUfFNOQlH9sLXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/ZouGIoOuV38aWtG4EJZ0S3Z/fAokVZf+0clej1mrG8=;
	b=kOEQMp5bnZdXhw6X7q0bzAYTtq/9AUcuPbgh9eGC2WoFKCvuBompqwrCAWpLXAeUSjlC
	 HgJ0TUdLLov/VtqUuLpCIsRJxLckS/jK5lV7AU9NNzLSt7ML4omkO5aMCvss83qaYVJw/
	 wyAk5XEnDXi508VnjxEn9w0z377Dr2QX7hn0WJgFOnU9DpP2CS30iGl9b9+quqj8Rn/Gw
	 /Qy8cxBJ/vdav8Uz6iiRLDuPgz14nnSFr3F9ihzuP2n5V687W4BfMWeIPS1D+kWnqiQqv
	 L2SbLUh5b7/pN3Pg8Zsp4pBo11Bb7r1mze5P5ktv23jL8UQMuxBXEWOFWIciLq8A2WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TFl5qgk6;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89A61606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 05:49:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89A61606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TFl5qgk6
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-389f28bd89eso271815eec.3
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 21:49:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797227348; x=1797832148; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ZouGIoOuV38aWtG4EJZ0S3Z/fAokVZf+0clej1mrG8=;
        b=TFl5qgk6iNLjmokKZoskeuD+Aor49I0EoAIAUbrPimpgg61WAOXl9oW6fTHn22tUso
         ALHoyHlp/cHEvjLcpIRE+O4QaAIdxxJjEja4ydUVRAQe2t5NA54oMUU9dteoxGJn6CrM
         4MLsaHq8NZ0rlnEvqUQ2sDc0Q9A8fQf0ByY0jJ+3/7BcL6/F1IjeWvA7OMQthkweF1EI
         UTVLWn22Tq87Qh3ZGQ5oDAGI+VeTjkzyUZgBruXNa9OvM9uKRWTIYEOmip4HA43sBcPm
         TLoISiZlvDlvm8zs1ytCLC2DTeHEVWA3d9G2do1a81ZU/tksyGm97XsgW/NT3uZ71Q+N
         XnjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797227348; x=1797832148;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ZouGIoOuV38aWtG4EJZ0S3Z/fAokVZf+0clej1mrG8=;
        b=f4JIOA8iLJ6zHKuVod975dgsLdO9Fg9VK+hpMf4Plu0+62BuJ3n0MdXC6n7Ph5TVik
         bVh3HYKGIafDe2YuEaPW6T8KOMnfCg4uqaA42h9nABINaYbiyyvJNOnBbFTraYcxIb85
         njNOHGuzmU7GBd2JUwl/Qcpkq1bGWH/tz19rcZpii2guTvjZgGnpo09PuPj5wuB7LH2l
         tjkHh7dIJ4CLMKuvSIWnXb9Asju/ClDv8LcNgTMHYFQnt9KAS8Ox4xWqME+MNB+ENUqi
         M2bOCkRJCtetNVVlELG5Hd3Uuc+kJYakvsfS0kXUrmMdzHrHrIP61oZJsgL5/yo8W31L
         z0/w==
X-Forwarded-Encrypted: i=1; AL+hErEZRWHimrejb1TNR2ZIJqdMEhKNQCul/Z7RqznP74Dbbc/MEyBTtulFPZ+j4bIdzViryeTBWC4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxLuRb/InqV00YMM5vT8XOwEk+ocKarTnbDS+h90lbLiDC9xdy
	VoC88YYWE0RPnk0fh0lFxu4C0YTBF+VErvngz1Q1krzEuvZy7IJ+VRp6
X-Gm-Gg: AZFdTZeJA8pVfY3fM3+iVSgGuF4zJOs0f4JwkojL4WMRiug1bxI/V9WzHD8l56Wt/f7
	aPh22dWu4BtobFqKO7VJwNDKuixW/2Ko0CeZVtzL8CanEZrBPneVAU0b1JCeoq2luemi54YvZEh
	BnT2c9EOIcKfYfnPi80UUgaz5/1GSwfTD2JGdJl8JbqxglPJCbi1/+b4eAQUMAJe7OTUXTF5h7Z
	b+yuk8TpmLy4CMCYYARB7xWiWd+L50A6YfOpNusCiFnXrmZuWCYwpjRB/G4awMqlmI3XVZ8ZgWR
	oYoBR8lDEHXAbt8O2zaKypdZ2/3J4GaXUZGO6YgoesWi38aJK1iSat9n7e0bw29YyiqDI4lqLx4
	fSyavdsnNTAUGy8soCabFD3v6kgHeq19cc7/dsTzRaXHNGoMWgF+C2QwWRA7nghPHgnknWwscH6
	qiGYViTIjGNHghrc15bxJWU1YtVXQSKGvq7MtAm0P/X0FWZ1Foo4S8Nnd8QCS+0O/81yktuCeI+
	e4vfHF/DkczYdQbgXWUdw7aupIJujO3NKusNsaDNoHF4fp7bferMT7hCvFf1DHwowYs+pM0XEmo
	tsQwSYBd8Q8Cf6uMFkq/5BdtOO0DocBsU2TWN1deK+Fvg8VaHpUxnQ==
X-Received: by 2002:a05:693c:4018:b0:384:a0cb:a6d0 with SMTP id 5a478bee46e88-389f481710amr8774082eec.1.1797227347595;
        Sun, 13 Dec 2026 21:49:07 -0800 (PST)
Received: from tdesktop ([2401:4900:1c54:6b29:7656:3cff:fe86:aa33])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770bd70sm22504156eec.24.2026.12.13.21.49.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 21:49:07 -0800 (PST)
From: T Saha <tsaha231003@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	T Saha <tsaha231003@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] USB: quirks: add USB_QUIRK_DISCONNECT_SUSPEND for YSPRINGTECH mouse
Date: Mon, 14 Dec 2026 11:18:37 +0530
Message-ID: <20261214054837.25070-1-tsaha231003@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CANywZH2Rixcpj_42MNGjo_QvwOZRXfoT=g2xKQSJ7TsVDzYwqQ@mail.gmail.com>
References: <CANywZH2Rixcpj_42MNGjo_QvwOZRXfoT=g2xKQSJ7TsVDzYwqQ@mail.gmail.com>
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

The YSPRINGTECH USB OPTICAL MOUSE (10c4:0005) causes the AMD 400-series
PTXH xHCI controller (1022:43d5) to abort S3 suspend with -EBUSY (-16)
when ACPI wakeup is enabled on the controller.

Adding USB_QUIRK_DISCONNECT_SUSPEND resolves the suspend failure and
allows the device to re-enumerate cleanly on resume.

Cc: stable@vger.kernel.org
Signed-off-by: T Saha <tsaha231003@gmail.com>
---
 drivers/usb/core/quirks.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/usb/core/quirks.c b/drivers/usb/core/quirks.c
index 90a791268..d6cca6e72 100644
--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -501,6 +501,9 @@ static const struct usb_device_id usb_quirk_list[] = {
 	/* Sony Xperia XZ1 Compact (lilac) smartphone in fastboot mode */
 	{ USB_DEVICE(0x0fce, 0x0dde), .driver_info = USB_QUIRK_NO_LPM },
 
+	/* YSPRINGTECH USB OPTICAL MOUSE */
+	{ USB_DEVICE(0x10c4, 0x0005), .driver_info = USB_QUIRK_DISCONNECT_SUSPEND },
+
 	/* Action Semiconductor flash disk */
 	{ USB_DEVICE(0x10d6, 0x2200), .driver_info =
 			USB_QUIRK_STRING_FETCH_255 },
-- 
2.53.0

