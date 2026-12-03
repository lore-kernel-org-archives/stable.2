Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796279722;
	b=ZgTl6XqQcYzLYMxhNJvIzqeII3SiPT8u6Vx3FBLhbbE3iwmmebsRB3/R7EcevBnH0qE+
	 RWB0PxY7NZkSZ+wljkFQhGJ1SMB4W267O4t9lsljz6EYa2Afu08+pf9Gjfw4Z+uqbfhqm
	 BI9SV8CUHuPoxKCBbYJG1exDleTnjOgNCh4A48VZBwmZdwZy74lZkYqz2FJ6Xd1dIrSnZ
	 JafmLozNsAcVZjcwQW3Zv5b6bmuqC19dF0+iWs7Bk1ySL0MJvpV/bvMBAuuymxP6iPXAQ
	 Z1SWbeLklYOHIqvXdS0Lo0nz+p8OJKd17D13QsVfzKP/IHIzMJ4LJV1qM01+HjxVQFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FXgv6wXFrX6QG8J0R2F/6lnPojYQGMg7utnrOHqLa1c=;
	b=XJXApQm65beA3tBY7gAVFSNrEHQX8Z2KO2pPEdDFfGWYE676WjxE6zlLkNGRX+TxbSic
	 S1Pn7glrgRe+xWRGTSWlYI/qc4uzF9ZI2/NMPYiMZTPUpLMiHd1NwlMqwppwAeDc5hGAw
	 02MPKjhW0DtrcGYfX69MEsJKFCx1tZf11IvSjN52GCNokmKwsbahWBGUp8TcX8kJhgiFF
	 rZKFE2lRkUunqWS9AUFbhdld3IqbV4g2qTEWzYKDWYp0rCvvDB4xAHX9AWOjPKUY7MRKz
	 uupj0Igon19+CiR7J+xItEwhPBlOUZZ1X1fKcLyQ1koCQCLqPaIfZg8NzVFMgReGSSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t3MurfwF;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B133606A32C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 06:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B133606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t3MurfwF
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2efe591a1f6so45820525ad.2
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 22:35:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796279721; x=1796884521; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FXgv6wXFrX6QG8J0R2F/6lnPojYQGMg7utnrOHqLa1c=;
        b=t3MurfwFrn0z/VJtd+T+JgcWRhhGscNcZSdggCOifZoMrXcDOylNU/KnxmO+6i+U2O
         2/R5lAkQuiV1+6JuwqwkCvtV/XD7j0xfXBOUuXeLKtP6ZVYF4nVmSzeZuwDEMU5BEi/b
         CkPt+Cv7ALbftaqfF4O+kBwQCRl8gsOB324wjhklfIeMTrX3xgXENRAuBRuTUMOYI2jo
         rtVkiugoxzgs3B/eYlfujhMO5dxS2f7s6/KBOdW7aClzhI4dwlPqOWsRnLW3Tv8Yey9g
         4gJaPKpgGjy1a8KvGs0UjU6uAhUZI1/T5rrU5IKDOX92Ub2x+wZ2INqAlMt1MKFzCBng
         djew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796279721; x=1796884521;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FXgv6wXFrX6QG8J0R2F/6lnPojYQGMg7utnrOHqLa1c=;
        b=C5MslYtx3/V5V5VZPL8i16Qc2vT64BQjoOoXrMpc3gXYqvH3oI2gN+GSJS+9hDmOES
         qqowkxBi8JGvBrZXycIBPa8rqtOaCoPFB/vtLfJrrKw5BbdJr0YemLK1Mug6Z1KKA9i5
         BJ+1RrFYKiPI/XFI0lxnLho9NBoFhtzC7A3vBYaL03ThnksOAHq+K8yikyB3cI5zosbF
         uSW0gE6ltNvpHRTcKTr6C9BrpVPiGdt/TRhEUhw3s8eZBVDU2TAcm85w9nexsc8fgCLD
         zQEQaSYYh3C5oJcafKUKg1KcAVWuHuS+GpPVzGURMXaJEr04YsUxGTlF2leK9uXFvBL0
         iiXA==
X-Forwarded-Encrypted: i=1; AL+hErHCHHZIFXvRIljO2aLo93JnSa2Gx2TTPAfy07nIjr6Kkny+lZ/Rnj9CwR80OnICcF8btfJjILo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8U6TFG4cEN61NuB+Za93vmGTb1xfJy5MinWdDbQZbuShrZ113O
	jGNRxnYl+NhrIiG5yMZ/IMzTcJ5T77KSxqKoEhBXQmJBEB9H55f/36fN
X-Gm-Gg: AZFdTZeMRNq320lEDWvs6Jj3mTVrrle+RPtBKupGc3Ly42e+bvfvUtafm7cFalB3Sam
	8BxQ+nRxN+04nYTzqrBhkD3JwlFbUEGJrRYh7H5qAGITtBx90dmFHL7B79wm8GCtX8WtVd1elXu
	UEAQcXf3yQFFQftSaIIRsy6JJtgJeyr5NZRaAh9vxdoK4NVaoJ1iwUxAZBv3cRhVzfw861mqVxl
	DI/Sv5Zpsd+qHGhUfJdpkvtprgpoph7ObC4rS6j9ARDc0wkJ9fENeRwTcKKcF+MvZl5ePi3g+ZS
	woAG6ZVxRKf3AIZa74QGxYtZ0InZwp6T2Dvquht98YV9B2Up4/KjlLVGI/i8dLo6bNGXn67pk37
	Xa/s+VorXo4nA6SlOz8GtFXYk5kHVcS8hdmcwbR2AzaV4XnidDaKBsbAzJh5xybcO8lWBxuoSlM
	ByyLQ6X8eSXBV8bs2CJBeTPmZXxX4X3JKrxYkqPkYFyUU+eKWWvH5OY5sn/xhuAdVimtIgRt/BX
	ERE80MFHV18jWhCxHFXJNS7uDLJ3RuIxaNCvvEYsggFV887f2zjdi4doNkApqIj0fnN2e6qjmlR
	U2Ddu26LjuHsg5ZeOoQ7x1yUYwUqkiz/n9nlzCny8WRi4Nl6ckSkFBbbP9U3ljx3GaOi4g==
X-Received: by 2002:a17:903:19cb:b0:2ed:2afa:9221 with SMTP id d9443c01a7336-2f03f1707f5mr452558555ad.27.1796279720717;
        Wed, 02 Dec 2026 22:35:20 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f04ed9620esm210585335ad.26.2026.12.02.22.35.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:35:20 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Corey Minyard <corey@minyard.net>
Cc: openipmi-developer@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ipmi: ipmb_dev_int: initialise event handler read bytes
Date: Thu,  3 Dec 2026 14:34:40 +0800
Message-ID: <20261203063440.3753378-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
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

IPMB does not use i2c reads, but ipmb_slave_cb() still has to set *val
on I2C_SLAVE_READ_REQUESTED and I2C_SLAVE_READ_PROCESSED. It leaves it
untouched, so a master that reads from the slave address gets whatever
the bus driver had there. On aspeed the first byte is the address byte
that was just received and every following byte is an uninitialised
stack variable.

Return 0xff, as ipmi_ipmb does since commit 9f235ccecd03 ("ipmi: ipmb:
initialise event handler read bytes").

Fixes: 51bd6f291583 ("Add support for IPMB driver")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
---
Notes (not for the changelog):

- Testing: a KUnit case on UML with KASAN, kept out of this patch and
  available on request, calls ipmb_slave_cb() for both read events with
  *val preset to 0xa5: before, it stays 0xa5; after, 0xff. A write of
  two bytes is stored the same way before and after. Built for ARM
  (aspeed_g5_defconfig plus IPMB_DEVICE_INTERFACE) with W=1, no new
  warnings. Not run on hardware.
- Tool use: found, and this change and its test drafted, with the help
  of an AI coding assistant (Claude).

 drivers/char/ipmi/ipmb_dev_int.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/char/ipmi/ipmb_dev_int.c b/drivers/char/ipmi/ipmb_dev_int.c
index 5edc2be85..4ccc75321 100644
--- a/drivers/char/ipmi/ipmb_dev_int.c
+++ b/drivers/char/ipmi/ipmb_dev_int.c
@@ -292,6 +292,12 @@ static int ipmb_slave_cb(struct i2c_client *client,
 			ipmb_handle_request(ipmb_dev);
 		break;
 
+	case I2C_SLAVE_READ_REQUESTED:
+	case I2C_SLAVE_READ_PROCESSED:
+		/* IPMB does not use reads, but the bus driver sends *val */
+		*val = 0xff;
+		break;
+
 	default:
 		break;
 	}
-- 
2.53.0

