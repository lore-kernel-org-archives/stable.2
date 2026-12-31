Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749088;
	b=o/vR0nx56AN7O0F9fkyGwEdFORU216udQ+aAXPpmvhelcBO36Fqr5jpwW0ZdLCKw837H
	 kGMfeD6gvnTXGSRq0aigz3aXBype3PEygImQQubU/xXBd7PX60sZlYS0LGBFSZKSxt0uy
	 ZJZ4Ah32aIlQZdALi3X9ZAj4rpdGgKGoenKGf85FMmU9MgtW9SiWpBghriFKyS4PZtZCM
	 knbZ7MFo5s/6B8t7MuGLXdNhFzwT/JgAuJRjBZR15nAYTjfnIY0rL36olerHmbT7heO0R
	 pGV1kX7TFwUISOHQrmRhnh0PASNqmNtOLEm3tXbEctop7FTPC6CZV0DzaGnI0s7V8Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tscOoJl7+wJaz8U4Dlqt2MCEB5eZI/X5BKK0e5g34Uw=;
	b=3CadzGcsltMaab8PSqMOgoaO1XXP3q3DYomYwbu3C8/OCw00xRuRL4VBVyvZ49oLfYvS
	 3zjMrub3VPTl/QcjsfZpFnt3a8Ai5hEDRbJePOD+874OwBGQjW11u6x4R+Y/2xEteoRTI
	 Kp/wZBrwpz3vm0LgexbjRbbERn9LtBDtffKW/mvEGIKPSyWKUqzUCs5aRNKthPB+2W89/
	 lnfdDG0JS5FiPAgx8jO9aQXEQQZ173wD4EMNb4UtrNKdBFPlBDXiJM9w+qPsd6xFqaZGj
	 sfDnZ3k3DqKEhXAGIByeM2m/Wt65v6tX0eUv6dKgKRqbXEoT/OA/1sLC5kqwX/KmsNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y5nDqlFj;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21C07606A684
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 20:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21C07606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y5nDqlFj
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38ab58f2d41so19531657eec.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 12:31:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749087; x=1799353887; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tscOoJl7+wJaz8U4Dlqt2MCEB5eZI/X5BKK0e5g34Uw=;
        b=Y5nDqlFjr9XpOsDA1c1J9xAmYRWSXL9PnUwAGkGoJJJmM21jlJfSj4FChMjBcdqbhO
         iAZ5moNNdERTYb+zzkOV68M+/DqEZJNh2/sOdQ5oOVC9M24OE8nPmltQziec0utr8qZ5
         HYPqIYzgQZZPl2i1aLQh0ELQQ5hHTZjNfoCEZUU7C7dm7ybb2tQyO98/W39nKcQmw09J
         XJtChDFQHpo94noGixzdr3ByctgFyv7WSO4/GrAhoF5OvIK+B49xmnfF+dovaDfsl52l
         f2eGR8ZgWnvFno3s7tmbOFqj9oI1ocydeWShQmoG5NfSKO1qGNdAcIcdvecJIRV6FKpv
         xOJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749087; x=1799353887;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tscOoJl7+wJaz8U4Dlqt2MCEB5eZI/X5BKK0e5g34Uw=;
        b=LKgb5gNTKv4IQqASEaAe3Ar7DvrRPVfoQ2CJhySk2HQaV3Bk3dtwPy3m7tSdpWvyRc
         0T9yugpCgGMlO+xphalxICs7Cf+prHaA45YKhyNMAVfcw572z977bkeh7OrsHysohb+0
         WTnsOK9t4XhlUgP6H4GN5T57jegARsGoocSWRduXkbW7XyzsVZl41h/bH+cN/VOxvpXF
         4CpXxDwf9BaSETc1r1AdJzHO65qRFdL95KJUZjfAY8+ONK3i4UbxvyXyIC24dlMujSVp
         yXeIPvJBe8lN+HaxY+KRV/W6crh0bJmleAZbYcfMU9eXpeMfsYbHINW5mbM2foe3Rs7N
         VaaA==
X-Forwarded-Encrypted: i=1; AL+hErG2lVLaMqYuHGzfxheGAvJWDX5iqkq+IT8moyVHv1DlPz1PkSemrRymRdwdHxt6FsTZo2T1dWo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOHZxJN0fiAsC/WkEgMgV44eWbSkbbNv6HywjoP9wh/hwOUskK
	s1jU6F7M2LPtYEnoGNCH7qwdIUMPjRE4A56BXvjrzyiQvZov5Wikq0q0
X-Gm-Gg: AZFdTZdcl5P3mwAPAc8TgmIlWIMObJ0uzZTJJKEn9YzN+sSYKGEZy4ict5X4+1DIMji
	ln8oUJMYegS7ZlXaUOeDw6dLJv1a0mazRilv7nCwx48AJIMyHSvEIi3kAQmdCDfu3BM2M6ikNYN
	fYZVECuzFq9nuEDSdobojWLPl06xWjGc6QYcwYZTma0J99WwFUK6ebKwaenL3v/QuG72dJ1eDmK
	qIw3JOQN1rqkQjrerVbfjigh6CKggkR7tT7MJw/q67sanpSris8ItLk1tR+sjkJv7mIasmg3StK
	UU0kP2eQX+1vcBZ2BDEf4AH6y2ah0tZRd7A8XVzcGTQDOXRcCGTURn9+J3e5EfKf6o/6BZgdUL8
	O8wGIGac4hiGfmukVaLxWSO0PJQbeZSs+CTBmhReSjEgmBeLaWavd85WMLZ4iJQeVcFoEmdXJ10
	Us2B2z4mZNlh6e0kE18zI6LP8sGVzTspObdautOOfp+2js6uq4U8UNW+DSNNN/A2gIdr+v4AefW
	NvSyJie1GDMDc/cs4X2kQGgXkHRFsG6UFsb5jx0Q613RwotDaCxN9DgdzMUh0SvGNICLD1B3ly+
	0aPcsPsztOaRxVTutAOZDfEbF0LyefPOgn7g
X-Received: by 2002:a05:7301:2f98:b0:36a:15cb:30bf with SMTP id 5a478bee46e88-38b278cfbf5mr43477420eec.13.1798749087292;
        Thu, 31 Dec 2026 12:31:27 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm118949161eec.4.2026.12.31.12.31.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:31:27 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Bodo Stroesser <bostroesser@gmail.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] scsi: target: tcmu: hold a reference while on timedout list
Date: Fri,  1 Jan 2027 04:31:22 +0800
Message-ID: <20261231203122.3228400-1-0xbeac@gmail.com>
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

check_timedout_devices() removes a device from timed_out_udevs and drops
the list lock before taking udev->cmdr_lock.  A concurrent
tcmu_dev_kref_release() can see an empty timedout_entry and free udev
before check_timedout_devices() locks cmdr_lock.

Take a reference when adding udev to the timedout list and drop it after
check_timedout_devices() is done with the device.

Fixes: 488ebe4c355f ("tcmu: move expired command completion to unmap thread")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/target/target_core_user.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/target/target_core_user.c b/drivers/target/target_core_user.c
index 481b16f..71f0fdc 100644
--- a/drivers/target/target_core_user.c
+++ b/drivers/target/target_core_user.c
@@ -1554,8 +1554,10 @@ static void tcmu_check_expired_queue_cmd(struct tcmu_cmd *cmd)
 static void tcmu_device_timedout(struct tcmu_dev *udev)
 {
 	spin_lock(&timed_out_udevs_lock);
-	if (list_empty(&udev->timedout_entry))
+	if (list_empty(&udev->timedout_entry)) {
+		kref_get(&udev->kref);
 		list_add_tail(&udev->timedout_entry, &timed_out_udevs);
+	}
 	spin_unlock(&timed_out_udevs_lock);
 
 	schedule_delayed_work(&tcmu_unmap_work, 0);
@@ -3312,6 +3314,8 @@ static void check_timedout_devices(void)
 
 		mutex_unlock(&udev->cmdr_lock);
 
+		kref_put(&udev->kref, tcmu_dev_kref_release);
+
 		spin_lock_bh(&timed_out_udevs_lock);
 	}
 
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

