Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798748957;
	b=CUF+EaiPmEYf0dkm/rJJgyfsP7ee/v9ZJ7nuiC9XlZ+FrfYTusPk+ISLiSS20QCWc/vN
	 aw+iKwCFEtvms6LYH/FTfR9PvF5iVRt5y1rou/aAN19N9ZRbtsp2u87jd2AXrcJASli92
	 Wed6npKbmR4K8dbPksc0+bXr3IUDlj+NrZeVQsRyHx+re/gkZOXLMi6ezHka7OcLA2QiB
	 M1S2DpIZgACeVMBJF7UCpsPRO5rqAmDrfrOqiX8fc4fLf52RAnRh1/Vrukf4O6Xjdw56+
	 ciS0UYbcPvVrg7Js9eBdQ6okXbU+JcxdULGvz2FIZwUdntJPHw8/9FsGvDg7zWk85DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798748957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rrDMssS6+ZUI2DJ8HEvaIrCvwJKPd8P/35suFQ4ZLoM=;
	b=g/ApuwNSL6C+wT6r8QtZ4Hh3zyTQ14L8xKT+0nplTBUI/lDhTOCy5lrd0mrzDDfN3qdC
	 IwxWSC8cPz9f+EWp8AlKyEaYIVsi9p/THC9rbMYUrjxZ8HfpL62QcvHlabl6DkM299ojw
	 Hb10x46DqIkm9reI6oZmxEerYeRnlJkT0eye0OZnlwmrzk/JthLU19AZRbnD+XUSqKF2q
	 zeZCnB6agPjVa7nfswQlFUnCJez0IVL/uEN9BRZUiVqXzy1iVbBdfa5Q4FJa9LfE2nVQW
	 ZqXua9zSEikyjfSNGZqV9EWVa62b2R93Jv2jRiCot0LRNgtqZTa5ARFDm5qDq3+EMPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vKHjiUAo;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA143606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 20:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA143606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vKHjiUAo
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38adaf3b69aso9153225eec.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 12:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798748956; x=1799353756; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rrDMssS6+ZUI2DJ8HEvaIrCvwJKPd8P/35suFQ4ZLoM=;
        b=vKHjiUAoZB6AGSjamU/ZbEdgqi8KntLvr6kIwtdhhuT84rPTn3Jt98w4O9/Tf0WE8Y
         sm0gduhP4C/pwNzAGATOYvGVaPF5M54AP/0O+obHg+0x4JMJRsxYBOwy5GRwMnbLCgjT
         +WX2sPZKzrSqN8l0IueiKtymuTo97c25PH0qj4SpMdkgLLqDrRQZ1i8yyMgdXQyzZccf
         e8u/q9dBHuKY+An43FmKe4WGRM2XbimOlz9ZVWRPyeGwi5+BCeacKSPN8B0J00/ybRMB
         acCGOMo+tEZuDHaX79b/mwrl8/nw87/Qr/VK/+tWVJwhVxyMwtudUn4LSBZav2PLa6a0
         HMXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798748956; x=1799353756;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rrDMssS6+ZUI2DJ8HEvaIrCvwJKPd8P/35suFQ4ZLoM=;
        b=preBQh5eFivd64Uv9pWc5H43vvmKEuZRC+kCo4CP633CSwJrg4FrZEufRt0cbc8wFA
         PMAUuPMUQc0SSl55YitUvLN8rEmwhexy7cff4g8ZBlqGMUwMH3ySrPizHK8+N9rQ4Z+o
         kb2qoyEG2LwZM0vWYYBopTIschxP9HW6NQJgtvtpFmp/xUywPcqf0gFza4xn84eYsMFJ
         arDkUuvRi6pU/Qzc0kqb2CVfe2vPgdmEWpR2Vov8lQpPB52DCGws0hpYazOkSnqXgrsW
         JkqqWMLFCot/gslBmxoPt11qaqow84e8lNPXepWrbMxPh59FjHV74aSmDnBHY0pjZfdc
         HFlw==
X-Forwarded-Encrypted: i=1; AL+hErGxkBpFHAe24hAVQ8oubNlv4U8txkve6mZCGrPSOZEMTUDU5sWavejMFnFqyEGISoa+HwWyh9Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGk4k7hBtemql42cqy8QfcDGMRe0x4puCpkbsW1nSQjeRKdUgpX
	9Vw7hV5l7/UD2TDyIcwABAPe7fp63rEY8cLD/PbolarFg32CtEBHDCLDI1fazj+b08c=
X-Gm-Gg: AZFdTZdbipCuXKz0NBNkah05yg0AhZkEOwI9jGpuuB33UmpKYU0c81zpKaiuEW6Hbc7
	qVoqWOHqgVRO8kgU2j4CZhF+3Rcjrqew2su6N4U5op8qwM3gEeCjrUzYug6mxhFQCUfLDw/fDAS
	EHfou6iWCJhX3Oas0dabZjuLrpmjOkjyTIGjt6QXhsLKr0chTe/+pIh7ej4igokntkrrqPv5sc7
	jKvh7s0fbWo1F3RCR0m6jtqw+i6ZVn65dEdNbSjQbRp1rmXHy4z3nUT1c1VoJOf6/AIX99OvdeK
	0C9wAOigJm1Kc/KZNvmzgAc8MgAU3E+wC427y1qGKFlf20CL9UchQZWGduo9n3QQesaIJxGxqEH
	l6JktjxJioRmgHMdGX/u4FgkLrxo7UxhFeMJsi5UGwZK2Ahma5ck3koUPYLG5vv/fU9lIC8OvvC
	gQHohM4uoS8EKhmKE5efOpGjz7fIVsPYlnc4AOPXFyWSS3bCnLmKonQiUNxpXSmIwzojnneGvt5
	eejPZ0pdanqRP57E9M2DMUagdhSiLvJqLcTeK5aOm6ZLSP2mBXy7gVP44WDvMvIV84F+IwIVcgf
	7rR/NmREWRhx4Xj+/hZcDOuHxYXnlkPmXFI=
X-Received: by 2002:a05:7300:3241:b0:386:c960:278 with SMTP id 5a478bee46e88-38b182ab6e1mr46069473eec.17.1798748955603;
        Thu, 31 Dec 2026 12:29:15 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm139852716eec.24.2026.12.31.12.29.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:29:15 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] net: rfkill: clear registered before cancelling work
Date: Fri,  1 Jan 2027 04:29:11 +0800
Message-ID: <20261231202911.3225622-1-0xbeac@gmail.com>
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

rfkill_unregister() cancels uevent_work and sync_work before clearing
rfkill->registered.  A concurrent /dev/rfkill or sysfs write takes
rfkill_global_mutex, calls ops->query(), and rfkill_set_{hw,sw}_state()
still sees registered == true, so it queues uevent_work after
cancel_work_sync() returned.  rfkill_destroy() then frees the rfkill
object while uevent_work is pending.

Clear registered and unlink the rfkill from rfkill_list under
rfkill_global_mutex before cancelling the work items.  Since the
userspace write paths hold that mutex, this serializes them with the
unlink and flag update, so no new uevent_work can be queued after the
cancellations.

Fixes: 19d337dff95c ("rfkill: rewrite")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 net/rfkill/core.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/net/rfkill/core.c b/net/rfkill/core.c
index 9e143c4..4f1d33e 100644
--- a/net/rfkill/core.c
+++ b/net/rfkill/core.c
@@ -1148,19 +1148,27 @@ void rfkill_unregister(struct rfkill *rfkill)
 {
 	BUG_ON(!rfkill);
 
+	/* Serialize against /dev/rfkill and sysfs writes, which hold
+	 * rfkill_global_mutex while running ops->query() and scheduling
+	 * uevent_work.  Clearing registered and unlinking before cancelling
+	 * the work items ensures no new uevent_work can be queued after the
+	 * cancellations complete.
+	 */
+	mutex_lock(&rfkill_global_mutex);
+	rfkill->registered = false;
+	list_del_init(&rfkill->node);
+	mutex_unlock(&rfkill_global_mutex);
+
 	if (rfkill->ops->poll)
 		cancel_delayed_work_sync(&rfkill->poll_work);
 
 	cancel_work_sync(&rfkill->uevent_work);
 	cancel_work_sync(&rfkill->sync_work);
 
-	rfkill->registered = false;
-
 	device_del(&rfkill->dev);
 
 	mutex_lock(&rfkill_global_mutex);
 	rfkill_send_events(rfkill, RFKILL_OP_DEL);
-	list_del_init(&rfkill->node);
 	rfkill_global_led_trigger_event();
 	mutex_unlock(&rfkill_global_mutex);
 
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

