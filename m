Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254986;
	b=cIKhYPvBA9Uhi3+myAGXoCRkOmAzKEfjgB0rVGcWWNamzYr6/d4iVVzHfGC7MoA+ASO5
	 fH5W8OhDgXgp7j+ZitbtnU9tqZKj3wlB+REBkU8TVYUEuZFjXzMJjLA/+OE7VzTVZX+Oj
	 JTfHWALsvPDK/jpbtG5cV9l9i8Ewp2+zMAlABxxDT+v80y3qLirkZ3fF+P0QJnjnwu5MN
	 5eR2paqcuU7+Uy4U0rg3h9E3fWhXXV/AW81hgH5/HmhuFJBuG47EEAtwYzWmGEaRUT28d
	 6YiH+KtiijeYIfQQ8Sbna4Qx6uPcnNE7a3yH/0/j49Zvh7mZCbAbQVJNxx6ufT+rUHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AQ9/zUkZ4g1CH937lfHzIqIdSzvRHiPUmgU96susrnE=;
	b=OL19otdejj3xkSYi0AtAJRKsOEtjju6rhLRZG5RA73c//hrw+QvBszsnL//+VHPqw7h1
	 9mAjkJrAehmFsHilUMG+dACMSiYgnRfeTIvIWPHOYIMNQ0bwPzlYK6G5XuJfkV2s03C7E
	 I3aKLelyJtFbUMVZjX3XXYS5hdJGTt+NCOWH/RthRCD5SMPFvmuP/Ff0GzNsvaGfu+SyQ
	 +N/hgITX1swUP8dQ9neXiadPWmZDJfkXg2/F/YJsRAe/mV0j3W5jYMZwAHTBg4qyxOyae
	 VDytc1E3g/j0KAsqNA8HQh6twCK7fv4WTaWvw0W6aU20ZypQre6G3ZztecWlp3ocMdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=oVBcDrYa;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10200606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:16:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10200606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=oVBcDrYa
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-86649c36fa0so3551433a34.0
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:16:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254985; x=1798859785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AQ9/zUkZ4g1CH937lfHzIqIdSzvRHiPUmgU96susrnE=;
        b=oVBcDrYaDmCzbHIbBV64naU5si/KTScJKwCYZ67NIEMiPfMVwn8UHOann7WWBo9SD1
         D7AwXTx74867vKXQubwWzssLtb8ms5YKvsCv+V6nVTZcV9oPKTZp+A5720gqKk/T2TEk
         iVxRHqIChAENaO48RAHuVwGYsliaxXi/VRLE0uF2I0GmKteuaqyXQvjqWfAACUYsNO50
         0MH+OccEWI77vx61EJhDXesy9cBnNiC0tDQY+IrUZ2hTJ5MqigPzq5gqqsHn+tXvLow/
         hQIyopzsR6vU2QOgZM32b3kXN3GFTBDUCGSQIwPPHdN3QtGeexOGPi+LxP0itk8Zl4Pn
         2chg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254985; x=1798859785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AQ9/zUkZ4g1CH937lfHzIqIdSzvRHiPUmgU96susrnE=;
        b=Y0ndfqA7AG3CdRw4yAS1/kpY18byxkkaPRt8zHU7pq4KtfGlte3GSUe5bDBZuIeyUp
         y74oZEIwT6pK8caRs1nfLx7LGyhZ3flMLzYQ3uV6YLYCCmX3nBKjXL1Avkm4vm5R0CcQ
         x/ri5+3bEsu2vi4WJ5CUu5ALs5zpY5mEOcubdD5P0BqlooH0Rb671ht70QcMBWLZEj1l
         UmVBgrxMWuzb5nYFtCYB6rN+T1tWeZiY8So9cI/Ui+xaA2VZOMI8aFev0hYseJfSgFTP
         tGZXnjLMBfyM/S/ipoAmPkN4QhbCtPdhGtIqxx7mUuHKPVkwS7c3t0cYleuPkbJotoIv
         Lv9A==
X-Gm-Message-State: AB4q+uHlGktL3SutgvRPssi6WpfQpgq5KdWHZBKz+FE/LLJ5RdvJaUjt
	iwdpoCT6KfhX4uNSMsNrWkIulNsoGyQsQ+p6bJ3sSEq6hAAEu0jTTTkVwA36c2P7XnqePm0tv6i
	kiHIKYwY=
X-Gm-Gg: AZFdTZcwO56Bb8uoBXyWCl5zlj+aqJG2H0z8V5krDQX91TGcitvG9P3STLTGGr1nmqz
	S8SMEPs/CDTMxEyeaWFrVBotqCC7IJaPSOyjxaNF5ZfRcso3ctf84ZTCzh8TDVcJOKmgyGkyN+p
	1L3zLkug9GZxRJSgjAlp6B5MDSdt4XKftVMOzCj8V2+lXLr9meZkocqvhsu8Ntll7Ftr2iq2/bD
	RPDj2c5HZVqWMvDrAzFVmQ4tBjsiYBNkZ8W0a9ebjKFgkaEFKgURg+J9j+7DAJktN6LjSobApuw
	rTJePT3snyLlgO44tvIOfUo5Rg5ljAMteh4Rot0UmdQXejL8EEVPMXK++nasc0yWhv7qyNo5sWC
	MrlvY3EBPhv6sZNbjCxFUyfJrwKMQJAPpXI/A6AC0QGogJY4wNlIbPkMU1w8fL3+UaRK7NVjKxE
	dTefvPCENrnCemlmRSyZOt6pdSMhYI76wlC/Fq6yHfCpaL74Ujy4OcvVDv4TKrJxaTCSJI4fdcx
	p508jvUzhHlw+WRsnRlg7DVuO+Db14Z2ZwXKwgINPOGDQ7EYbew4SUEwR7m176pWGFaZZnx7FnT
	pYOSIm5DM9CfB47uIJhrQt0ZvaqV8NPVwmEQ++4Hn+lNkiT4yb6e6xOeb8QBefzz/g6bJRfyXjZ
	t6KXwgNDF2o00d7JjeD0SqEyb3AHqZrgbRT5oxXovVbPD7ESWdRShcW4QXg==
X-Received: by 2002:a05:6830:680b:b0:862:eaac:1738 with SMTP id 46e09a7af769-8667b3afa95mr9576455a34.10.1798254985259;
        Fri, 25 Dec 2026 19:16:25 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm18859627a34.10.2026.12.25.19.16.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:24 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 08/13] ktime: Add us_to_ktime()
Date: Sat, 26 Dec 2026 03:16:04 +0000
Message-ID: <20261226031609.3146085-9-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031609.3146085-1-axboe@kernel.dk>
References: <20261226031609.3146085-1-axboe@kernel.dk>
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

From: David Howells <dhowells@redhat.com>

Commit d1fd972914239996dbd15c5142d7f6e09d95a002 upstream.

Add a us_to_ktime() helper to go with ms_to_ktime() and ns_to_ktime().

Signed-off-by: David Howells <dhowells@redhat.com>
cc: Thomas Gleixner <tglx@linutronix.de>
cc: Marc Dionne <marc.dionne@auristor.com>
cc: linux-afs@lists.infradead.org
Link: https://patch.msgid.link/20241204074710.990092-2-dhowells@redhat.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
---
 include/linux/ktime.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/include/linux/ktime.h b/include/linux/ktime.h
index 3a4e723eae0f..383ed9985802 100644
--- a/include/linux/ktime.h
+++ b/include/linux/ktime.h
@@ -222,6 +222,11 @@ static inline ktime_t ns_to_ktime(u64 ns)
 	return ns;
 }
 
+static inline ktime_t us_to_ktime(u64 us)
+{
+	return us * NSEC_PER_USEC;
+}
+
 static inline ktime_t ms_to_ktime(u64 ms)
 {
 	return ms * NSEC_PER_MSEC;
-- 
2.55.0

