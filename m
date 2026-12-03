Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796279278;
	b=QilRuGttP+FswFDlcstkDF/rwlCPBptROaypZx7s8Mkplmxq2ytYO7UARXCqqZQQqBtu
	 0YYP9rqZ0N4RLCVXm13v15g90J59CGImTEjzojLyecJAmuBRJBy5HNSmYKoMlAxaNSrHB
	 LdMoqaOqMn0a+xmFknn/OOLVu/eGuZ4i6RexE3vvVqxxSjVlge4BkRamZxXbXJQtoM3Td
	 46wtx74Fz6w4lB9peArheMfHmSf6Fe2zawQfRnPDU4L7qFRyELH3zSwHXrQ/yOdwJQfOc
	 8MBLLVGEiv15kiCU/7+QOzO7oXFAVkEumfZ9AuGeBzbIgXJyC1K3JlSSaR0DyCznlIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wgFTp+FihYG/BN4W3eEauQi7E5PqGHoPou4fRfDMiUE=;
	b=2v3tH4nwcjOO7XukzPqvRqWoZ0sY63aJ1jG87aKzXhR7bq1UaoYJBDFpG6apKcYMhX8/
	 YtqlgDUDLF+6AQ3S+WpIg/Evck3FL4kop0SddJlDqHrw9WBPr5dIVFFhruEcl49W9vk+9
	 prjS2Ssl5fw+Rc/XwAIUZZIVqn6zUtCJUOdWZZ88hMHQ/MBCv3b3RIapHU+oeinhbg9vZ
	 nRnPKKPd7V9S/CL9w+8hXIDqFf19mOsL+252Fvn89o0QN1MiB9AQW1e3zvR0ZoDf7bYH6
	 R3dWIstlSn6iaMFfKuSaqlAc17rj2/xH5f8+FqgeuBFnwNKpwuQ1jJSjm9mk5iUPpxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sHz3z9gB;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B13606A32F
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 06:27:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3B13606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sHz3z9gB
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cdb1199bfd8so6652451a12.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 22:27:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796279277; x=1796884077; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wgFTp+FihYG/BN4W3eEauQi7E5PqGHoPou4fRfDMiUE=;
        b=sHz3z9gBS2DWihtp6XgVmMYGOlH0LIHarUxWsWPrXDGHTot+GQIs53ptWVhWvnvoel
         h5gmaTsphdW6SG2nOMx39IAvdjtidqFLed3Xa6hk+9O9oZpP57J5cjK0GMpAAathnyKo
         CJXLmZpp0Q/1VTOEOjxcQFdQTScmQvBIwMnqkzzFPrD7OVcA023hN3WxZHtLyv5lfMXH
         afHEfSwwFqcfndD/1DnBBq8rOolH/TYWEL2sgNKJpB2/zQxvz4P1lSwxhCc+dtayiEJu
         IC6w2tZMQhrWD1K86gDpmfQMYAczgrpZz/U7uvf0fxscn7vvsBxqKuGsPC4X4S0lDtv0
         q0KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796279277; x=1796884077;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wgFTp+FihYG/BN4W3eEauQi7E5PqGHoPou4fRfDMiUE=;
        b=Au2yr08gaX14MGHtu3EEI+evJ+XLY2s+X6gX6Oxgnag8MFrtodSRzygQYGpU16ADsh
         QqPbd+LQ1ONxZePw4p8Y4S7UbUma7OCn7tOW4sPAP3WtwKO6y1ML78sJrWEUi6Y8wq3F
         sAkc0WZcz3GERByzRZ/u2YA8yqaYGnYhrPxMV24skSujZnEgrpqjYoXqNP8/iO7jY+oa
         O8LfDlgCE4cnqVh/moZ7JvR9GLj674yeVeWmcn8wIgZFIHa3aefsGrMOsQ2Mtpf808Rw
         nA43YEtViLRvWRO4ARZHza1TMkBNWP0W45Ylr/qSdQxiVf0L9JejvFQ8g3O8YhstXXUG
         8TvQ==
X-Forwarded-Encrypted: i=1; AL+hErFOMkzjj3h3XGBYa/Wcv5eTLkuarlq58PMzYAojzBfkeTaar/D8mG6EBVN39/0jHyDSBHyz7js=@vger.kernel.org
X-Gm-Message-State: APuU4Z/gddgPI3y7wGViCFTJkiyTTER98iqFfA4BOIKT40MMOQDaiRo8
	+oSgC443CeD+DsZZi7zpkFznG+j3w4OCyVnIJKXV30kspVoTUDZjvc4=
X-Gm-Gg: AZFdTZf2yUifhkIJqEsAlNFmbHYLD87ZmH5I9tyt6JnI0pwplEcmClpOd6jQhvfEYUN
	jhTyTLlf4nHQycyUUZ0bTIDfY0M5EwRzQx3IeF/PyoaMDRnSnX8W9KJHYKq0UBjwgZsNMU1k+rE
	R53X1tfEyIIN7ejVV2ylf9lAzHcnUthFZqYmzwHyrXJfLvVg8cqcBDFMCMrnFcH3qCRHwUHpegb
	50A9SjOc8wto7CoNReOpoehK/CVX7eYjTE+NHd1YOhD1ScB/rWv7+ojE0zwySfim9Yzvb+MZGvC
	r0g4Y8ed6+QJULg75OfXnIZT7bn56LLGw+yBPLbDM1Zt0e5BVqxMwn903atVTFc7Vm5eO3hKzub
	gbRBTJvWSywJpjRw7UAdT8BGu4iw/HEzz+NK268NinRndzb2n6WBCUVIkVxbIuUC3NjubJil9eV
	Duo4fpGOzTYNDwrTJC1YY4T8P9GseeonS0atiWaH+JDhwto4Sn0OK7bPEhE7EuKMngu1HVK17Ib
	afdrlztz8Q44uhduytdsqZTmdJXy6CUVxGVEoGaOCE/TlEDtpZqaJ/2yN3IDgVY8Bc2t4420mLj
	hxgBM557ND8joLY7TypbPlr0l1b8/q4QAZA1tcpVtoeF5nkhBf01wrJVMmM8eHXek4llIb6gFu6
	TS2UN7lZrHYYntw==
X-Received: by 2002:a17:90b:5109:b0:3b4:1621:ba5d with SMTP id 98e67ed59e1d1-3b41c95afa2mr44149109a91.38.1796279277119;
        Wed, 02 Dec 2026 22:27:57 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f013:a857:4ef9:f8ab])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d05782asm22450002a12.24.2026.12.02.22.27.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 22:27:56 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Harald Freudenberger <freude@linux.ibm.com>,
	Holger Dengler <dengler@linux.ibm.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] s390/zcrypt: Put the opened zcdn device in zcrypt_release()
Date: Thu,  3 Dec 2026 14:27:50 +0800
Message-ID: <20261203032056.db46df7057fc.zcrypt-zcdn@gmail.com>
X-Mailer: git-send-email 2.50.1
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

zcrypt_open() keeps the device reference returned by
find_zcdndev_by_devt() and stores a pointer to that device's permissions
in filp->private_data. zcrypt_release() instead looks the device up
again by its devt and drops two references on the result.

If the original zcdn device is destroyed while the file is open, the
lookup can find no device or a new device using the same minor. The
original reference then leaks. In the latter case the replacement
device also loses a reference it never handed out, which can cause
use-after-free when it is subsequently destroyed.

Recover the originally opened device from filp->private_data and put
only that device. The global ap_perms pointer identifies files for
which zcrypt_open() took no zcdn reference.

Fixes: 00fab2350e6b ("s390/zcrypt: multiple zcrypt device nodes support")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Based on s390 fixes as merged in next-20261201.
Compile-tested on next-20261104: s390x, GCC 14.2.0, W=1,
CONFIG_AP=y and CONFIG_ZCRYPT=m.
Baseline and patched objects built without warnings.
The code changes are the same as in that build.
No hardware or runtime test was performed.

 drivers/s390/crypto/zcrypt_api.c | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/drivers/s390/crypto/zcrypt_api.c b/drivers/s390/crypto/zcrypt_api.c
index 80435fd8e6ad6107a4d47a811b223b35eed5a160..ae3b4b4babec8eaf8e996ccdc3c1babae3074d9f 100644
--- a/drivers/s390/crypto/zcrypt_api.c
+++ b/drivers/s390/crypto/zcrypt_api.c
@@ -528,17 +528,14 @@ static int zcrypt_open(struct inode *inode, struct file *filp)
  */
 static int zcrypt_release(struct inode *inode, struct file *filp)
 {
-	if (filp->f_inode->i_cdev == &zcrypt_cdev) {
-		struct zcdn_device *zcdndev;
+	struct ap_perms *perms = filp->private_data;
 
-		mutex_lock(&ap_attr_mutex);
-		zcdndev = find_zcdndev_by_devt(filp->f_inode->i_rdev);
-		mutex_unlock(&ap_attr_mutex);
-		if (zcdndev) {
-			/* 2 puts here: one for find, one for open */
-			put_device(&zcdndev->device);
-			put_device(&zcdndev->device);
-		}
+	/* put the reference zcrypt_open() took on this zcdn device */
+	if (perms != &ap_perms) {
+		struct zcdn_device *zcdndev =
+			container_of(perms, struct zcdn_device, perms);
+
+		put_device(&zcdndev->device);
 	}
 
 	atomic_dec(&zcrypt_open_count);

base-commit: a07bc01bec2337151166442b15047b8861c4b23e
