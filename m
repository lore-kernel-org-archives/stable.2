Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.164
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797134948;
	b=OjakdppXfaLTVaWiMLUtOYIA90MpsBUMJNyVvcsvcuzbwzYrTRcstsIuyr1wqeqjokWI
	 Cu6m51yCd3zOapDVwir7gFKQ0ol5E2sdvFvt+qPSHYCwZL+nOfxplXQDqtNjJ1q3bQG1q
	 WSiaULt0mEp7n7wrKhfqyb8qNDs6kNWyINnepRMUNsLRDrQM9rwvsAjmchPeSxAGWkTwk
	 O+aaGZBltTPa4y+zLgiR5YU2SZ67kctOoplzBjVU7jeBbnCalN0xoGZnE8nDEBSG5+Nq/
	 +Q3khie5ZS1ROV97WRgTSvImuB1ZETZabIXDEzVX7eTdrDhPrqXe5IjkCm7557Wf7jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797134948;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2SnYY9tZ7nGcg8hxttovsP0meJAp10kbCU6wtCRE/Rc=;
	b=si7iJTnRAD33adsjTupsC0tn/Jpm8VcFwZ9pCZ/pUPIrAF9kg1lqrZnr0NbDIYcgXILL
	 FDKI84Us0QZ66ddKbdYD0cOalw+g3eNw4wDVLdTi4Tra8jxedabiRtnllGDlx2yxL7Par
	 zPSB05mYeOyljIKJSPVeia3XeIMmjzGI+4rLQ075w7OBx2kdo/R6rqQ862C/7Nj66O5lP
	 GkAQ4lSs0S9SMUCWRc15vfofo8e003XXft8tH++HWmlLkZjEKE4c6OGvpHt/KQra4PO2t
	 eHuW9ZTTxTdbkS8++K82EyJmbZUb+li24wgyZ7PIZIwIJ/7kvcEg5N2M941FdAdNMvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="bxh4/lF7";
	arc=none smtp.remote-ip=203.205.221.164
Received: from out203-205-221-164.mail.qq.com (out203-205-221-164.mail.qq.com [203.205.221.164])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99C0F606A31D;
	Sun, 13 Dec 2026 04:09:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99C0F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=bxh4/lF7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797134945; bh=2SnYY9tZ7nGcg8hxttovsP0meJAp10kbCU6wtCRE/Rc=;
	h=From:To:Cc:Subject:Date;
	b=bxh4/lF7zLAVs0RkJw1BofJ999UN7NVU2UH05bgCzWP8sP5Wl0BgzAXHdJ2ulHCaM
	 nLA5gGR2sUlx/m6qjCZwRK4VmhP5RI09hSjS6JYj69kbq73txj/pA9iszS+fWG7Ihn
	 DA2v70bQhCad66iigmYgVzN6GVne+CGLfOXHU9xk=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id 23A37EA9; Sun, 13 Dec 2026 12:08:58 +0800
X-QQ-mid: xmsmtpt1797134938t5l8unpz8
Message-ID: <tencent_DF740949C293A375B5BC9F42B86BE98A550A@qq.com>
X-QQ-XMAILINFO: NnYhxYSyuBnLmyMCnm3AfQZDxhsM2CuUvE2ITwVKOMkyUTEQ8/ncA9m9ruzzoZ
	 RbRb0s62INSp42b4BkOSkPTc5C2m0eCgMrRrhjJTfWlRAfqqCUYpv5VvUuzzjDssQhHHjDnWv4c3
	 pwfIlQoI2UCf8+NsdDBmo38RIxG7jXf13xSp97TJFr6Rp9sW0L+NqYE5tbOZrcUuU4moBy58l388
	 UgjkNGa8Z463iypgS+lMP5W9vQtkF6olHoFJSEmx80qQRyj7HHpo9iXaVrU3qTuLgeUjwta4kse8
	 OrqoZ+fxrFpUq9ekHbjgYbr0yVc76RnP7D3YKVNTxzONuOn3nmmkrB8qbp2mi0XbJINwrTYrPA/0
	 wqI6xcsaPrdkjSLXzTuAeszvl7khh2/9Ti2oZSnF6NSI6iKS4N225ob12phhLyTbnovpScBJhhVZ
	 C34vU/UlmoLwpcN14vRi/LS4TkhkROdPdHv7yff4FGm/XqaZyb1U8YQuZ1IoNua9XnPP02m/moZt
	 2guU/n5vNYo+1/63vpFYvpak9OzcKJrjE4QytwgONG0if1eLEG382O0BCp/yBxK0qv8wNkRRuxv/
	 deANwXhYKqHwyxZCNWFFrX15JXFLevnFOSb6rdWGoEubLEjiTIW9AZeFKJ2CUOR5I5PsYXKVOfJ1
	 XMNSY0mITuCscIxVx78eeBTjR8JvfALi0hsptqE3MQw6r5VqjpslsW/dIfBGbY+C7W7ARG09CsKN
	 iBMvrBHi837wzZjamSlJx3qS728YyjkufERjALJDsNVW37As5o6sybd7zf9nO2Yd0xyWoczDqGnk
	 VjPbU3TUU3AdRPw+I4/d+BBgJ0PJX9FX6Mi7sHVo8krNux5a9Kgg9xR/VQD0HLOy6CJmNZywYffy
	 dUUcb6j4rwA2uL537HRlmcvQhAqiTe/K0BjhCxaly0iacyMaxCVzGEyISR7Y/iIyyU1sf+SviJrO
	 aSgAvp7PDY5JI5BzjhJAYWuHZehHLfYNbreS8NnZ4Wj6tIpGr1jwdcIoxDJd1138ZktrXAtRG/Rt
	 IVmuE4RO1YEZwP3JktjCpAPpJgAY7k13uFpQgt6AjGIGagvBfuGiG3YCAbz7em0nccD/gbNUA22x
	 lVhRLS
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Jingyi Sun <1045704958@qq.com>
To: Thomas Gleixner <tglx@kernel.org>
Cc: Radu Rendec <radu@rendec.net>,
	Wladislav Wiebe <wladislav.wiebe@nokia.com>,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH] genirq: avoid 32-bit overflow in irqhandler_duration_check_setup()
Date: Sun, 13 Dec 2026 12:08:54 +0800
X-OQ-MSGID: <20261213040854.29687-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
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

In irqhandler_duration_check_setup(), val is parsed into an unsigned long
and multiplied by 1000 before being stored in the u64 threshold
irqhandler_duration_threshold_ns.  On 32-bit architectures, val * 1000
is evaluated in 32-bit arithmetic and silently wraps modulo 2^32 whenever
irqhandler.duration_warn_us is set to 4294968 (~4.295 seconds) or larger.

For instance, booting a 32-bit ARM kernel with
irqhandler.duration_warn_us=4294968 wraps the threshold to 704 ns and
immediately floods dmesg with spurious warnings for normal 14-1000 us
interrupt handlers, whereas 64-bit ARM emits none.

Cast val to u64 and multiply by NSEC_PER_USEC to avoid 32-bit overflow
and match irqhandler_duration_check() below.

Fixes: 673f1244b3d4 ("genirq: Add support for warning on long-running interrupt handlers")
Cc: stable@vger.kernel.org

Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 kernel/irq/handle.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/irq/handle.c b/kernel/irq/handle.c
index b7d52821837b..b7fec55f8647 100644
--- a/kernel/irq/handle.c
+++ b/kernel/irq/handle.c
@@ -163,7 +163,7 @@ static int __init irqhandler_duration_check_setup(char *arg)
 		return 0;
 	}
 
-	irqhandler_duration_threshold_ns = val * 1000;
+	irqhandler_duration_threshold_ns = (u64)val * NSEC_PER_USEC;
 	static_branch_enable(&irqhandler_duration_check_enabled);
 
 	return 1;
-- 
2.43.0

