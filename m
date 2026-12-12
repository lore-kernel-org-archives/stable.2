Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797033934;
	b=3/NHUxMWfKPy5ABMSMV/itp5FDZiU4bqG7KMNrM9Ppct3IKy74Qy8+sf8ZBrNykAfDUh
	 UaCzjOM/LCHKu2KkteDL+/GCgEWbhdd07mcU/1kC3Jlu1xx2slAVO4xM3dEFh+pntoERD
	 SUtfl8+p7R6IlkeFGQgfhpmy523YvE5xHG7jvZCXd5T3DddUgS+eA68tvn28CVQctchos
	 Xm0tgn940vbu/kCdAJOnzYyHzj7dvj8fh/ozjp34C3aKWYppuOiElc1ZZA9ADweCwFqvc
	 6+ZdNkFwUqjjf/930uRa6cwdHnQACm6cw/gjFIBwsH7td3+T6xWhQxwf3/W/8a9KVnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797033934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1RqseKIqXC5c55gX5nCpMagTjYUptqREs8umubRXzxQ=;
	b=SlHwAbRRZJDNThIosN2sPxOZunuZj1cHMbE/9pAY9OCh32DfzoBgfZh9edxMb8ltcJ3+
	 zTqk1SYkgInQpwqT213Yts5k64ngIVLQB7FdwIT5xeQhRrrKA3T/YtdGwC4+pfjguI1W/
	 Q1oUn+/Kd76A4l9DxIn10JiTzrwcO5CbhxkcJVE9CWM8GOGLXi6bmgjtxznWtOK6GbWX4
	 TCSxbUKPyuusIYLBjZrTHMDDZX0pfGUFN1zstr+B1Tgc5sq2dklnA0C/LT4hQgpnkO5ZM
	 rrQm89ary9mpLZjrExRMKroKKR/b3ouWGFDbzeLIGOmrTMYuZUT2+JzaM0Or8VEYLUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zpJ8Id1+;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5008B606A31A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 00:05:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5008B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zpJ8Id1+
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a9be758734so760562f8f.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 16:05:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797033932; x=1797638732; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1RqseKIqXC5c55gX5nCpMagTjYUptqREs8umubRXzxQ=;
        b=zpJ8Id1+WBKHZU4bYLtW3Df+oTCon5AHy5hExvBql5W24Oehb9Si4bQR/QilNtjrDp
         QTHIS0CZVpBYJWaJXl0MIvH/rUSfy+VsnIlaDMRc5kwi96ybUejGWm5ufadJB0aW/PrB
         VTpNcf4Bbm+Q1RDVKuMaGoWBY0TmZ6A2xDyQLz6MofqYYyaTRyJn6nILnXoPTYyvZGa8
         q6HB/b5KbKRSoppul2UGUm3y5gAMI4aJ7x2WA5KSBQmk10lpNsoqkBBXtAZ+J+MjFEZ4
         4ewA/vZahTwuZjukJ39N24rauOe9FQHcUq4QR0MB3vuhTZWuKc5C6IqOiU03PqAf6MRZ
         uxkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797033932; x=1797638732;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1RqseKIqXC5c55gX5nCpMagTjYUptqREs8umubRXzxQ=;
        b=PbLxp6ogX00JFO3hvKbK5d5St1rU7QlWfM+KmlaPQetPyw3Cew6aRRtIZ0lBrMB9Qy
         2FCHf9BNKP2l8+79xLPMhvl5U6YY4MuUgSPY0kPkyGLoZ9bp38r2d/Zli40TYXz6orNt
         01fByUq872MJUC8RNp24ERDG3dFnbLEbZ29/mgjVjl0HY+nioye+piUf553gPt8R9FdK
         eTDKZY2mTJU7i1U055BJhNn5WI9ufoU22sCAZONT+kBFK/CyLgHbCpEGLhZd0E7ilmag
         zicSB71jE8hm+AeAhLT+jZkG7d/I5AM5f5qrjysP7XN3EqW6ls2UsHQmBTBREurpkIHX
         u5jg==
X-Forwarded-Encrypted: i=1; AL+hErEBU36Tgj7XdbQVfjyIqd6zBYeZLDhcNPHnof8zYIH5CINaUKhm2zKwMZu6+ZHNseIK8mv4nuk=@vger.kernel.org
X-Gm-Message-State: AB4q+uF//n5OumoNhZASscnrus/Hon9cBSd2SrhDxThGd11JnoUeeWMi
	Ax4CMLjaHK/H/4EZXbO8MnrSnJmNCdmAYg8vx/Bb+YemrVWYISXZrzMP
X-Gm-Gg: AZFdTZeW8DI1QAFV4aArc7bfDnedrg+3UK03aK/vnCntyD9o4PZ1gR82h3ScSftZdeA
	rj5neWaQBzwIhEtHmfBKtGtwy54BSIxBDC6w/maa43muoICijzNXMcOcdH+cEy5ExZJRXM9PDhJ
	QdFbwH2C3t5U+XElwKpsE3C8EThTU1fkU4xCAswvwf6n33paZBbtrHTFEfBBQRGEuMUDNaSZ8gV
	19kR4F+04MvQw8+GY47Llzuf6KqbLmr0kO4POeL0kFDvDgTAOAlvCZ4LhoAh+aPxxX9CN8mdwtT
	CrRvhJTir6QnuV2PYlImgUQd8/r0ovMihyY6VXkgUV4GnDDzYKxsKRvCpbA++9JpGfAe3NMdYJo
	1mbSclTPrpyGffsR9Cg84bmerJMNeVGyBPxhAQp7M1JAD6SSC858kASbLtjSea+WGJeo/BrLQ+Z
	3nGDhFFrA73RtPy8wVeeox3s++ZO0sQjuQy5eBa0JPG8goUiRYPkj+XB6IozNITtvM9l0x6bJWB
	cdP0rfBRkBC9NCDci/kxgfljQOAc30tJ/u/ge6lym1AyDhtqzf/GYgwfdfMBs6DAAn3QHaEnH8I
	5CVFtC/WWYaNmPkCeXnv+grFNwmy8WpXAK2orNlaGYItIaIbro19P41TLTa6hJDo0AJXsz7Qd7J
	799bNZm5jJb+JUeJUAoxTM3lKQYv2OMlDnVYq6C4V
X-Received: by 2002:a05:6000:2485:b0:4a6:4f35:336b with SMTP id ffacd0b85a97d-4e4e37d7ef4mr481186f8f.5.1797033932548;
        Fri, 11 Dec 2026 16:05:32 -0800 (PST)
Received: from cheshire.cable.virginm.net (know-16-b2-v4wan-165878-cust1069.vm29.cable.virginm.net. [82.33.36.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342817050sm8937643f8f.44.2026.12.11.16.05.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:05:30 -0800 (PST)
From: Andy Taylor <a.taylor.4086@gmail.com>
To: eowyn56k@gmail.com
Cc: Andy Taylor <a.taylor.4086@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] Input: atkbd: add deactivate on IdeaPad Slim 3 (14IWC11)
Date: Sat, 12 Dec 2026 00:05:16 +0000
Message-ID: <20261212000516.4243-1-a.taylor.4086@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Without doing this the keyboard on the Slim 3 14IWC11 (83RQ) is
completely non-functional. The hardware is the same as the 15IWC11 that
was already in this file.

Also first patch, so I hope I've done everything correctly.

Cc: stable@vger.kernel.org
Signed-off-by: Andy Taylor <a.taylor.4086@gmail.com>
---
 drivers/input/keyboard/atkbd.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/input/keyboard/atkbd.c b/drivers/input/keyboard/atkbd.c
index 019cfa855..c764496b0 100644
--- a/drivers/input/keyboard/atkbd.c
+++ b/drivers/input/keyboard/atkbd.c
@@ -1943,6 +1943,14 @@ static const struct dmi_system_id atkbd_dmi_quirk_table[] __initconst = {
 		},
 		.callback = atkbd_deactivate_fixup,
 	},
+	{
+		/* Lenovo IdeaPad Slim 3 14IWC11 (83RQ) */
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "83RQ"),
+		},
+		.callback = atkbd_deactivate_fixup,
+	},
 	{
 		/* Xiaomi Book Pro 14 (TM2424) */
 		.matches = {
-- 
2.56.1

