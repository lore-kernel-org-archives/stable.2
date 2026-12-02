Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184822;
	b=JB8oL2OikptNrQGqc2tb7rCQctix1OzLgLkGEU6t+EivUSH+EEhiCp5JucIaxJQEO6Jh
	 TF14osBqXtwJuEUtmj+LOAdLLXHcEXbCA0TNjp1lXh5EVBBc7SoxS7YFE8H8Xs51dK9tV
	 PAD+d6zxchwhpvbMiEr+gVVGqyphAx/9e4pDN1iTerHIQoCn11wSAs7lnzMd0NLW4yX5P
	 7lvIARfXIbB0mPIvW2VQ1isOL0ALVN+7nqlI6vCcemj1e+D7Nk7JCeR/k90zyuq32Z3E6
	 5kZhjB6TnBX/y99RqRwk3BIScL6a2FD4OthCauJCnQYKiW22k4tXQ2IYQYJ9mC5eOdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HN/ZKcxS8yHC80flG1I8CcPCiPveH0/5l5RLh8p4Kk0=;
	b=GG0yHHZmBJbclLGpy7PSowcUFo5p0OoigSy9IDSS42bN9P4D+SdzIoFa/RRroyH14YON
	 8WeJWzDbdqyDfB2W0/iY6OxAFKS3zhFBtJXSd29V5ccCFO2c4o5Lki5GnngODgG8Ho9gS
	 vAm+N2pIzoA9gifWD1D4fUc/SqcE/D3cY+Ul3+KQBgztYQr9Xjf/2xdUfgVJw6R1tr8N3
	 CEbX8Ka5k59ifzi2v4AN+dMMwbQML5Lh7KG2ExPbvNdzrARNXpdWHlmgPifWyiFAJbFUW
	 u0Voui4d6ezdalzWEF0imV1QJJFUssuxd1NxzDFLlTBldJOGyfJKStcb6rK8a0MkvAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r6mdKkAG;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68CB0606A329
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 04:13:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68CB0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r6mdKkAG
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38699cf08dfso17568047eec.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 20:13:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796184821; x=1796789621; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HN/ZKcxS8yHC80flG1I8CcPCiPveH0/5l5RLh8p4Kk0=;
        b=r6mdKkAGWMPCPxu+02Xr60ViNaYjjZBsHSARQ44W1HRTOFcdrwRouoqwoa7Pbby3qz
         suOSBg1ygWWCXI2aJ8LuMS15Hox9sBBx+lwbRA/L/Ix8eB6ce98xDU4ohsjpymOVdJ/Y
         V7NKYr24y325QWIMgezebC7yr/jdI4UXky6zfmXAgSlL/aKp2m1Z9aAzkxY1plvAM6qr
         IGsVCO25V+Vgn8hURWQbRRY5tvKwfoPTo1fm5ZhCWubiGmOIq0VX88FR1q0nT8e4Qj+C
         g1bcFjBHpT5Vm+t5YG3aMaQnjktQ5/s4V+FOYiCW7ZWv9lBCb9gEOTIgPYACf2puWMQf
         nilw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184821; x=1796789621;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HN/ZKcxS8yHC80flG1I8CcPCiPveH0/5l5RLh8p4Kk0=;
        b=jIxbC3kVIsOxDugmzhhD2WQcQUMmzTZxUKicUYXeSCWhQPvSYk386eDZlfLLH+G+Wk
         4J5jRm6ydrg+r63vk+K1d17G4A6ZiwGvCjsXe6eFb6DoTd6/FCg9wP71XtKbCJOAGYF2
         2HLF/m744g81BWNVjH/FYjoxuku2LLrrg+hUirLIf/n5Gt77CT8HMAplrmxAiFGK99j8
         i1WRlbFhG/OTszJtHbNM69utMYp51mcduZ0Law/uwKdPkxglKFM3xwF+xyhQz7EIAtIo
         Ac3P+9EzFX6vizzSJZy81smmZyMufuyyQCqa98WmYRfh/ZGMQw9MlwmA1yYHlwKlXhOa
         ykmg==
X-Forwarded-Encrypted: i=1; AL+hErGDS6uJzX9F/zn8J2XDo9Cp9UcMjJKkZsdPRsHyHXFcCeWoQvG5oTTW4/2roVS7vto3FVzd70w=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vogcdDTNKPZrW20iRT2TYTrgNIj9F+w3hFdkNZse/BQ8+WII+
	SoReyb51Ol+2Z65odZIWIEsf/YjXZS1JEWE+IQB1vteh9RpeN/zJa7hn
X-Gm-Gg: AZFdTZeoD7+AV41a8Tx+dABUxKtOwHqI3wFXxO486XugvMpJFd5dleBWMVohhFWYOUQ
	PRpCRE+GrfrmP4IxU/6eS9zQybdZJ8EkcFA5oCY92PL8YuRPuYExH0dE+ilPsCtUsW+dW/bIvJn
	l6I1unzB/ZBmpIuxcF/qpVH4Tdza41u0js622exeZwStr9c6+FAlOfu6q6JduZnoPO4WmQ/xzqK
	dEbwlpfPjxuiiq4GWpEO+Xw+T3t/6C8n+jcxyGb7eFRZb0JrfFSlZDBfe3f7GYkqODjmLSHEpuR
	B27OTTRyTUsKKETUUfQfaAys0a24cWVvO5kTWFXEFBL07Uc4l5gfZ4QAxX6GTQ06eRsMer5aD1F
	8QzJ3cAA6GNC+lqc/ale5HGKRwp41QTcM4Yk6KkUAvSUf7L2Jj8wJKXB6K38vsWk35wXAYE9ISp
	rsLbR2/IxGQmQc3ZQXKsCKJdzZXRb2D7Mi3sERHS9HTczg/0OP88CGOO04uvof6Zcx85wtdyw9z
	tAxAcbB9omCZMcf9vXNBMXZbWie/40qh7Fp2AXnaY3uH3IuV50mb5kVB/11gMD1TG9BoFbkmES4
	jPe17ky624orUCEO5vMK/Zzc6gJIqWKobCPh/vwf7I6Noaha7rDHhY+ctv3cDdU1Gc4cAXROeLy
	z1sObOFS0czvekdtml3L/LsgyQc4=
X-Received: by 2002:a05:7301:7107:b0:386:b494:8642 with SMTP id 5a478bee46e88-386b494879amr28375754eec.13.1796184821420;
        Tue, 01 Dec 2026 20:13:41 -0800 (PST)
Received: from ThanhNguyxn ([2001:ee0:4101:4a8f:4424:fefe:cb76:64c2])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7fc3sm101373373eec.8.2026.12.01.20.13.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 20:13:40 -0800 (PST)
From: Thanh Nguyen <thanhnguyentuan2007@gmail.com>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Xiao Ni <xiao@kernel.org>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	syzbot+58beac388fb46ea52592@syzkaller.appspotmail.com
Subject: [PATCH v2] md: flush running sync_work in stop_sync_thread()
Date: Tue,  1 Dec 2026 23:13:27 -0500
Message-ID: <20261202041327.616-1-thanhnguyentuan2007@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20261201084150.1120-1-thanhnguyxntester@gmail.com>
References: <20261201084150.1120-1-thanhnguyxntester@gmail.com>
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

In md_start_sync() on the not_running path, MD_RECOVERY_RUNNING is
cleared before calling mddev_unlock(mddev). After mddev_unlock()
releases reconfig_mutex, both mddev_unlock() and the remainder of
md_start_sync() continue dereferencing mddev (e.g., mddev->thread,
mddev->sb_wait, __mddev_resume(), and mddev->sysfs_action).

Meanwhile, stop_sync_thread() fails to wait for a running
mddev->sync_work in two ways:
1. If MD_RECOVERY_RUNNING is already cleared, stop_sync_thread() returns
   immediately without flushing mddev->sync_work.
2. Even when MD_RECOVERY_RUNNING is still set, it checks
   work_pending(&mddev->sync_work), which returns false once a worker
   has dequeued and started executing md_start_sync().

Furthermore, while stop_sync_thread() drops reconfig_mutex to flush
mddev->sync_work, md_check_recovery() on a read-only array can re-queue
mddev->sync_work before reconfig_mutex is re-acquired.

Use work_busy(&mddev->sync_work) instead of work_pending(), flush
mddev->sync_work even when MD_RECOVERY_RUNNING is already cleared, and
re-check work_busy(&mddev->sync_work) and MD_RECOVERY_RUNNING (when
MD_RECOVERY_FROZEN is set) after re-acquiring reconfig_mutex, looping
back to retry if a new sync_work was queued while unlocked.

Fixes: db5e653d7c9f ("md: delay choosing sync action to md_start_sync()")
Reported-by: syzbot+58beac388fb46ea52592@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=58beac388fb46ea52592
Cc: stable@vger.kernel.org
Signed-off-by: Thanh Nguyen <thanhnguyentuan2007@gmail.com>
---
Changes since v1:
- Re-check work_busy(&mddev->sync_work) and MD_RECOVERY_RUNNING (when
  MD_RECOVERY_FROZEN is set) after re-acquiring reconfig_mutex and loop
  back to retry if mddev->sync_work was re-queued while unlocked.
 drivers/md/md.c | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 03e35386a..a05dbb0d2 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -5199,10 +5199,16 @@ static void stop_sync_thread(struct mddev *mddev, bool locked)
 {
 	int sync_seq = atomic_read(&mddev->sync_seq);
 
+retry:
 	if (!test_bit(MD_RECOVERY_RUNNING, &mddev->recovery)) {
-		if (!locked)
-			mddev_unlock(mddev);
-		return;
+		if (!work_busy(&mddev->sync_work)) {
+			if (!locked)
+				mddev_unlock(mddev);
+			return;
+		}
+		mddev_unlock(mddev);
+		flush_work(&mddev->sync_work);
+		goto relock;
 	}
 
 	mddev_unlock(mddev);
@@ -5213,7 +5219,7 @@ static void stop_sync_thread(struct mddev *mddev, bool locked)
 	 * never happen
 	 */
 	md_wakeup_thread_directly(&mddev->sync_thread);
-	if (work_pending(&mddev->sync_work))
+	if (work_busy(&mddev->sync_work))
 		flush_work(&mddev->sync_work);
 
 	wait_event(resync_wait,
@@ -5221,8 +5227,14 @@ static void stop_sync_thread(struct mddev *mddev, bool locked)
 		   (!test_bit(MD_RECOVERY_FROZEN, &mddev->recovery) &&
 		    sync_seq != atomic_read(&mddev->sync_seq)));
 
-	if (locked)
+relock:
+	if (locked) {
 		mddev_lock_nointr(mddev);
+		if (work_busy(&mddev->sync_work) ||
+		    (test_bit(MD_RECOVERY_FROZEN, &mddev->recovery) &&
+		     test_bit(MD_RECOVERY_RUNNING, &mddev->recovery)))
+			goto retry;
+	}
 }
 
 void md_idle_sync_thread(struct mddev *mddev)
-- 
2.56.1

