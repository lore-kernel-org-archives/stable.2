Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002417;
	b=nYVaHPcSPX11m2YfWj8SgInAHWY/jfrDzblaII7p4qDIHOxnSSGwxJ1n5d7j8/6fdRKH
	 uni19eSwIQYyHGBEWG33g6Z9ks9t0bSMi/kDOjxbWzo/Uq8vRlt8ssBbKNGVX7pCytyWW
	 2wqYS5AQPz79rGX8Ix0kWLSLiwS5j+N8TP/lKloStNF142qDN9+BWlBTHOWSG6oJN3Azy
	 yIqCjiPuqSiJNyH9qLceypEGXG59/YNDsBrLHT8eSZ/4yIm79kYv8H+oU6gcN5utCSsXQ
	 TvKM3Sz4CQ4KowvgR/mkuXwJ1ZZv09INyEZ2XqlysvnpXYMIWGjMv2VvIqJaCj4P3Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002417;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=ue+9gVRnUzZM8RGiyEArxcqi4dkYAbASa/wB1QNHvRk=;
	b=IKjGIbLxj9uIAQKKQvDKMRt1EZCpy1g4yfT625JwVKbYnrMr/jfqrKJMTR/D1fjx9Rca
	 VoKAKsnNMPY63c6niUJ5esT//koQoP+es5fVCBoyMtntWCRqSjIWLAr/juCapvjgDg5C2
	 EW/GLOj9XpGIQe6RSFOLbq7tKWUB8Z86ojUj4kN0GLt5oeROWDOy4Eu2DZE3hdOgc+u8I
	 UorEfeE1crW04/k/Z9uRUHtL3Pb8XQ5jVvBjT5NJsz3RoNSm7QEVnQbXaxxSncYIksTX5
	 eLy/inYPVn6PTm4HqXMAAuAV3eQE8pFGrPIbVMR5HnAqWfLcgBY4lPYX+7LHnBQOrDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=AUv6Bbhs;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 816EF606A33E;
	Fri, 11 Dec 2026 15:20:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 816EF606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=AUv6Bbhs
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709f12adf;
	Fri, 11 Dec 2026 23:20:10 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Arnd Bergmann <arnd@arndb.de>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] misc: apds9802als: init mutex before publishing sysfs attrs
Date: Fri, 11 Dec 2026 23:20:06 +0800
Message-ID: <20261211152008.1710221-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa265b0b88003a1kunmbed87cb0e3b9c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTR9DVkgdHhpCTEhLGk4aTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=AUv6Bbhs9LNBR6PLGuKm0aML3bu2BKLFmtPBnp3clQwlyih7U37WqWplFWffjLaKoSl/o93aU1+6+GjLu8nqD7N7hyb8+4y3zDcmP73CEzvnNhxbXBZM1wyeh+W30aK8yjF1Ojlkhn8Cd1Gi1iUHfYx0kO/kI6Q5iaOpp2L8dzQ=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=ue+9gVRnUzZM8RGiyEArxcqi4dkYAbASa/wB1QNHvRk=;
	h=date:mime-version:subject:message-id:from;

apds9802als_probe() calls sysfs_create_group() to publish the
lux0_input and lux0_sensor_range attributes before it runs
mutex_init(&data->mutex).  data comes from kzalloc_obj(), so until
mutex_init() runs, data->mutex is all zero.  The attributes are
visible in sysfs as soon as sysfs_create_group() creates the kernfs
files, so a reader of lux0_input (or a writer of lux0_sensor_range)
can reach als_lux0_input_data_show() / als_sensing_range_store() and
call mutex_lock() on the uninitialized mutex while probe() is still
inside als_set_default_config().

Trace (excerpt; the tail of the trace, including the userspace
register rows, is omitted) from a v7.3 test kernel with
CONFIG_DEBUG_MUTEXES=y, with the unmodified apds9802als driver built
out-of-tree and bound to an i2c-stub device; the reader (cat) read
lux0_input while probe() was inside als_set_default_config():

 ------------[ cut here ]------------
 DEBUG_LOCKS_WARN_ON(lock->magic != lock)
 WARNING: kernel/locking/mutex.c:625 at __mutex_lock+0xa42/0x1500, CPU#1: cat/82
 CPU: 1 UID: 0 PID: 82 Comm: cat Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
 RIP: 0010:__mutex_lock+0xa49/0x1500
 Call Trace:
  <TASK>
  als_lux0_input_data_show+0x3f/0x110 [apds9802als]
  dev_attr_show+0x3b/0x90
  sysfs_kf_seq_show+0x129/0x1b0
  seq_read_iter+0x2a3/0x7d0
  copy_splice_read+0x2e5/0x590
  do_sendfile+0x5a2/0x670
  __x64_sys_sendfile64+0x142/0x160
  </TASK>

On kernels with CONFIG_DEBUG_MUTEXES this hits the
MUTEX_WARN_ON(lock->magic != lock) check early in __mutex_lock() and
raises a DEBUG_LOCKS_WARN_ON warning; the read races with the
still-running probe.  On non-debug kernels the zeroed mutex happens
to look like an unlocked mutex, so the lock silently "works" until
mutex_init() reinitializes it while a holder may exist.

Move mutex_init(&data->mutex) up next to i2c_set_clientdata(), before
sysfs_create_group().  mutex_init() only needs the data pointer, which
is already allocated at that point; the probe error paths are
unchanged (nothing before sysfs_create_group() can fail after the
allocation, and the original code never calls mutex_destroy()).

Fixes: 22d96aa59cf1 ("drivers/misc/apds9802als.c: ALS drivers for the apds9802als")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/misc/apds9802als.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

Tested in a QEMU guest on a v7.3 test kernel with KASAN, lockdep and
CONFIG_DEBUG_MUTEXES=y, with the apds9802als module built from an
unmodified v7.3 source and bound to an i2c-stub device via new_device.
The probe window was widened with a test kretprobe module hooked on
als_wait_for_data_ready() (the data-ready poll inside
als_set_default_config()): its return handler busy-waits 2 s on the
probe CPU.  Reading lux0_input inside that widened window produced the
DEBUG_LOCKS_WARN_ON above in 2/2 runs; a third unpatched run, from an
earlier variant of the guest script with a shorter delay before the
read, triggered in the natural blocking window (the ~330 ms data-ready
poll, before the kretprobe widened it) and warned as well, 3/3 in
total.  With this patch applied, the same test (window still widened
and entered, attributes created, chip init completed) produced no
warning in 1/1 run.  The patched driver builds with W=1 with no new
warnings.  On master b3b75d4f18c4 the probe order is unchanged and the
patch applies; on master I only ran checkpatch --strict (clean apart
from the missing Signed-off-by, which comes with sending) and verified
the ordering by inspection.

A reproducer is available privately on request.

diff --git a/drivers/misc/apds9802als.c b/drivers/misc/apds9802als.c
index 1488e28819b7..f5f47c5cab32 100644
--- a/drivers/misc/apds9802als.c
+++ b/drivers/misc/apds9802als.c
@@ -223,6 +223,7 @@ static int apds9802als_probe(struct i2c_client *client)
 		return -ENOMEM;
 	}
 	i2c_set_clientdata(client, data);
+	mutex_init(&data->mutex);
 	res = sysfs_create_group(&client->dev.kobj, &m_als_gr);
 	if (res) {
 		dev_err(&client->dev, "device create file failed\n");
@@ -230,7 +231,6 @@ static int apds9802als_probe(struct i2c_client *client)
 	}
 	dev_info(&client->dev, "ALS chip found\n");
 	als_set_default_config(client);
-	mutex_init(&data->mutex);
 
 	pm_runtime_set_active(&client->dev);
 	pm_runtime_enable(&client->dev);
-- 
2.43.0

