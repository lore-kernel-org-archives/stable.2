Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506344;
	b=ajjvjEIFhXfaJAx8NuasHwYF7WZNzuRH5evu6+1xx1bEYd65bdB3tCqQpJ+AOQEvLwhc
	 8ySiRhSsUXfD82YgHXePX/7gTy/ON+cMns+vvbx6Nv7Zmz+GyEEfeaIDKB81i0F/039Fg
	 BUBZ85534bn271yKFQReDT7u4VVbnhaB4C6PoOzSB6qFEtv8OinHZMa/wa2ioybVaRwmf
	 OZwoN4kxoHmNGbzMgSeR+sCi2cVOS5murrrccXX5kEw3i+XpLt/wIkkV7zAHHIyPvpuAt
	 0ZuFa80SbmyKLxY4zWbXMnKRczLpiUv5jGdmH0K0jMxJwLnQo2bKSos4E/4a4qmQc2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y2qHIlSlJdzI1ftxEuLyWxVf9hcurUZs7oay5WGKmVA=;
	b=yjNrtcyfQ7Xe4XsBtsxzBjO6T0N9Ij8bbTf3nJxGDS1ebLngSpyFnAKdRJoo8si1px5E
	 KjJK3sC5D3sIGIDY3iE29ewvT2WBK0YTwYAW2Znf4v/Le1weML4PMtpyHCAU/6ELuEHBX
	 YwxkVKWOy+392Yzdh6+byY4EPjtm8kMHEw9oDyZ+QuCmED1gqTldvptZ1+D8aZI2+0snx
	 eEYyd/RLTZuXU+KW+m0/ywn1+Qag1j6urgqSzRlnPBQbOdPoWLqmhpEo42hb5O+yiHORx
	 HkIHbBE5vjaqBOHB7x8+CHRoTv6hFMH2FaAZdfaMW6OHFeRuw2JE+z7dTOOwiKF6tIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y8kqnCPn;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87E44606A332
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:19:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87E44606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y8kqnCPn
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so718830c88.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 03:19:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797506344; x=1798111144; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y2qHIlSlJdzI1ftxEuLyWxVf9hcurUZs7oay5WGKmVA=;
        b=y8kqnCPneXFbHXrGiCMa1J/XyqNxMWRCihlrOnPm7OXDi0Ar20bsvU67Nzniuhw++M
         /r/X/djPeE6cvrl7VKah6BZAsHQdUQX2mLtYMhoqupYJ0WXXQCqjhJoT24Rqr4pWs+NC
         4jd7CPXipU1Ie5WrtYVqCnHyZ/BhcoXSI8Mi6M6ZlOi/3nn4hVId+ne0dkN1XJ3fCEJl
         3zgOPHtBHvrUVChHMlRyA186wPCUaXrpDkM4CvNb+v4ZdA3m+Q+QlWoOtRDn1SoczANf
         uFkKs6YGnCZWMRcXl6mEHfKexBwvxXa5x9y71Tci4Imb1DmvWxI/iSYegIfpTA9cu6zG
         QdjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506344; x=1798111144;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y2qHIlSlJdzI1ftxEuLyWxVf9hcurUZs7oay5WGKmVA=;
        b=MLL4IrvxKCGDjSajjkgo4Y/5H2AEv9xRqSnFyxZP0l+PPZ6wU30lOeZjHHUnfo6hXs
         3+OE2NpXtadBBpKDkSU5eq1IHaQmjrgf75Pe4EY/+R6HTAiwQWTzXn6F+RN2IPkY5Q12
         KNZjkeeUctqApCoQQmlh9SFEb59UGCT0PchyvW4hNpzwnOKYkjy3urJpgLITbLEMaBLl
         YtuEDwb99jjK845u2UyBlrr/F6DenGFRvdQSaFBd3gzVhX5Qfxks72B/XaFf5C6AYru1
         BwVbbTCPRiZKbUHRpgU7y96LVWTe2lCp+ZS1pCZXZ1/WSG8oUi8RJHMxQeVEVmujJ7vc
         jiEg==
X-Forwarded-Encrypted: i=1; AL+hErGYRjVWQvFuGgPoRJgo6ngZXWM2WvV8yvlywsvGR/jok38T8uWHcAk7+xugpIOTTRGlzKCMwq0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvH2e0lDDgyUloVE0cJG0l+b6eWiL2oAoEwfupA3boxi3b8k6j
	N1jKuulnGG7JvX1CDwukZV3BnI+5o3qUHh0bZtQZgQipECm8ddxgROF6
X-Gm-Gg: AZFdTZe1g3Xjheo7vStnVjjUX4a5pUGOk0DS28HueSg9J/6510DiYDOTMcfgojKYRq9
	MT21fyRWa35PmRaHQEOEt5n+IlXORzgEAsLFb1uyh6zPuI0uxqW3pAsq0w+cRbdyd/G748HOX5Q
	KMgwrIOR0lS+7/C8+q3WIHWz5604QtZqKyRYPbDYj6GpIIUFhf5Co8MxlHld6tcqqCWAtJe+ypW
	STKDx9YM+IFvwdvLuHNMnBnPd/dxRSgTZRIYXcHP7FsU+YkqLYCMwy7ppvhA1G8r3RtIdBLwNkQ
	87gS6j8yY8STovWJIi8MMUxRvvg+T+Lu5vBp2d2Hh6K/YR84w/GCl36tco0MvGcVPYAjsXeZRd2
	k7wzlvfDPmmRO1nd1cb/tdMH906orSzbCVVxmBNpn/cD7ExA1vOIXLJ7RmmwLvL8Ql9JL8pqDBO
	9zj62E5s2yBQqhepOiw+AT/uuvMlL968J5TORLibU5enn7WRRJtlPQTQOuOo3R07AoeySU6f014
	zu0cP2+rqtHxox+H76Tj/Ih5c6pfluaPCkoYCjN6RGkT0wLSxxcqHy25iVvxSZthp/YZJ4QM3Bg
	/Vla5AfVZ2uShPpTsMiWGD3J9X6bqds/riVNiZeJ+KztXHcjuDlQ9yDV5KQHObwM2bg4GSQvYyi
	QNtAW
X-Received: by 2002:a05:7022:b15b:20b0:1b2:42db:8a54 with SMTP id a92af1059eb24-1bc094900e9mr1340284c88.23.1797506343018;
        Thu, 17 Dec 2026 03:19:03 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1bc19604856sm3058115c88.15.2026.12.17.03.18.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:19:02 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Sebastian Reichel <sre@kernel.org>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>
Cc: linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH] power: supply: bq2415x_charger: avoid cancel_delayed_work_sync() deadlock
Date: Thu, 17 Dec 2026 19:18:55 +0800
Message-Id: <20261217111855.3883037-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

bq2415x_set_autotimer(bq, 0) holds bq2415x_timer_mutex across
cancel_delayed_work_sync(&bq->work), while bq2415x_timer_work() calls
bq2415x_timer_error() -> bq2415x_set_autotimer(bq, 0) on fatal charger
faults. This causes an unconditional self-deadlock when
bq2415x_timer_work() tries to cancel its own work item synchronously, as
well as an AB-BA deadlock against concurrent bq2415x_set_autotimer()
callers on bq2415x_timer_mutex:

  WARNING: possible recursive locking detected
  7.4.0-rc7 #1 Not tainted
  Workqueue: events bq2415x_timer_work [bq2415x_charger]
  Call Trace:
   __flush_work+0x239/0x560
   cancel_delayed_work_sync+0x69/0x80
   bq2415x_timer_error+0x83/0xa0 [bq2415x_charger]
   process_one_work+0x289/0x7e0

Use non-blocking cancel_delayed_work() in bq2415x_set_autotimer() and
check bq->autotimer under bq2415x_timer_mutex before re-arming bq->work
at the end of bq2415x_timer_work(). Device teardown in
bq2415x_power_supply_exit() already calls
cancel_delayed_work_sync(&bq->work) outside the mutex.

Fixes: 0bc98cc61552 ("power_supply: Add bq2415x charger driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 drivers/power/supply/bq2415x_charger.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/power/supply/bq2415x_charger.c b/drivers/power/supply/bq2415x_charger.c
index 4fa923396b0e21..e7bf1e859a93b0 100644
--- a/drivers/power/supply/bq2415x_charger.c
+++ b/drivers/power/supply/bq2415x_charger.c
@@ -866,7 +866,7 @@ static void bq2415x_set_autotimer(struct bq2415x_device *bq, int state)
 		bq2415x_exec_command(bq, BQ2415X_TIMER_RESET);
 		bq->timer_error = NULL;
 	} else {
-		cancel_delayed_work_sync(&bq->work);
+		cancel_delayed_work(&bq->work);
 	}
 
 	mutex_unlock(&bq2415x_timer_mutex);
@@ -992,7 +992,10 @@ static void bq2415x_timer_work(struct work_struct *work)
 		}
 	}
 
-	schedule_delayed_work(&bq->work, BQ2415X_TIMER_TIMEOUT * HZ);
+	mutex_lock(&bq2415x_timer_mutex);
+	if (bq->autotimer)
+		schedule_delayed_work(&bq->work, BQ2415X_TIMER_TIMEOUT * HZ);
+	mutex_unlock(&bq2415x_timer_mutex);
 }
 
 /**** power supply interface code ****/
-- 
2.34.1


