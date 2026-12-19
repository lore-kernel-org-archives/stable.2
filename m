Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797649562;
	b=zqMxuL4cm9kWyrGQIove500zxADSQo1xiW+zNjYLcoUig9TQNBtjpD0dtIFUytBEZqlG
	 jV+tUWzJBiqMu/bCUsXZWxvKKS7+8h9BTtCKKZRam92mYDHWqfqRXILo65HLKeUHgmJi/
	 uW/6nZhhJLaQjyrgWho245dBarB8FWaJ3Y42TketFiRGnL8tcMKtatTVudjiQzpTpmNTF
	 CXPWUUoMlFrUl4vRqvJ91ZM53PqwfCWSld7VLqRJGGT/Ea5n2GcrFRqmWlk62SqOe7MSI
	 xeZ8kGU6Im+620tpcIKGl//iL/zcThY2uEG+KvhHCAAplsg61y+3/KVSHPD7q8DJpBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797649562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dAy0zAR91CJUCOCHRv5Ps5emh2Zu47M6vThEsq8EUTE=;
	b=bd859Oe8VD3viigq1PX1d/GOoa/8fiCwpR5gMu/UiFPP9UE7ONPRMxbJeE5D4dN8RaS+
	 CBY6NhlLwdKWGGQKVug42AcESl2ibz+AZXrGc1PrJ0w+b5Bbz3S8aOmN2qejPllGr1yJe
	 P/ET+kgSeCEbuV5ZX07hpjDhh2xhz/G4X6Wc8qObIZnS/EgKs3obCxKcKqIWXG8pbcBSe
	 T6cPgr9J2kbxdoY8Fl3Hio7vDgkUtDDUZzJZ8v6RhKGBI1ljOT4zbzgaeYIqWOv0b0B66
	 3QjT7xJgFoGoSHGkAhFPhxlA3aic9WNpDcoTaEBXCxcaD0mWGxVybFIUP2VInPmpqMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zZcAb41y;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BC6B606A32D
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 03:06:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BC6B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zZcAb41y
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b965bdaf18so676550a91.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 19:06:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797649561; x=1798254361; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dAy0zAR91CJUCOCHRv5Ps5emh2Zu47M6vThEsq8EUTE=;
        b=zZcAb41yhUOl5wsGBJXg49AayzOcgEUif5mFEdYjCZMncog1MGL6mppPLEgZvHQuy8
         esK2TYJJ5Qx9J43Ra81CGUw2J96YM3+jOUC7eu6c9blg4pAWUTb3pNdmlsjNQUTRpJSJ
         7qOsKSraBourIGgOQmyL+oPmVwcQCQxgFEsbVLex+UUt1OmlroRC/K5tvoormHdOBYIN
         Z5Neq9kT5dKoVdsUdbo9D4I+EZTL/cdHmQAqNQKl5mYZiQWj9X52VvmWTiNuzzHOBQJx
         05WZOzWIX9S5SC+fkZh4LxnQq+PekNphW8PhNABn6f7DeiWhAboTA8G+4mLalm1adSos
         kmYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797649561; x=1798254361;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dAy0zAR91CJUCOCHRv5Ps5emh2Zu47M6vThEsq8EUTE=;
        b=fG6T5nR8IRgwsZifPdkAbMt3gg5VoOfzRQe3HuNKZawct+l1+Zk2uY464570C2SdEK
         JyrXUq0JiOIIMcivhh1wpRzjN8QPLI02KvIztvD69VyJuprvU8Uu4NmHnxJEFWJLTNsu
         1Cs/s3OT7DOD/cxMddnEDURU60L8efnFxncPAZyV3eMp5OVtZmSWWVxO9uAhZ/e8H0Jo
         bFcQMhjtJ07QB+O6n0BFLvHj84wloxkqUPnIYU/MT7nQmI1UvuDXslp/cKznvrpTkpwp
         njdPQdCqdgXUsBPB6hhuFOP8GYTAOkdsGCmjvo6CLWNt8Z0j6Zi6/R7N3YmElF3tLLfS
         lFjg==
X-Forwarded-Encrypted: i=1; AL+hErHrxda6cQMJukyOMdEi5qcmD6uAmzVXJFTBsNTBt8bECBIzSKA2vSoE6m3l5kdqYV4Iic4qJ8U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfpvhUBJ8aYlH1vTWf9Y+JxXhMc/q7AhqMTZ12e9xY6Iw4lHSt
	Ac2I6ptDLXKnGbSwioDbEszgBU7QURTxUMGBieglPu2e/vXQYhJG4WSS
X-Gm-Gg: AZFdTZcc6Dc4SwPc8I7ybeGG8iigm749/co6MrwuG+5NrU0l0Y8ZbfG9j2G9ErmRNt+
	0iqjsoxSiKX4ryT0ERjHB5TLhGwmpsIQvh398WNB7ueV0L+dS/HprkaSNO3iBY6z5qWrGLlD3Tk
	nG/SPojXr+GSYWNldyALhDvwA3KNZzBTfNhtA2ufL4XzRHYcRO0Ipo7bkazGKR84o+4S7RWBASC
	85u5rcsLy6MFOKOKu1ZM6Jl3WWra3c6v3FnLWraFfCz4E0Ur7b5J+UuptadpMqcNpV5OWVcpPN/
	8HXsNlP50AdKhdO7vm6wupGN1Wv00HqO/ZQej9ZGVUPZmB4+5oO5veAZ3KTSonhfEjYcOipaomn
	/FGh+S15j/a+J+SCTYfLD1ewZFNfxAdprPCExPzNvmV90KgMAMuh5KrWDKVDerv3QoQvAv78C7S
	JfgRxPnRWoacct7X6gUlA6TqU+RQSSjZ1uFjPD3cnsgq5uqqXk0tTDLKobFFnUigSMp9AO+tGDW
	Q3GdA+L0Z5ho706Dw9fiCWVGa7lIyHp9HQnrK5ZGkZz7gsuskVJQcd0/QLUDLFV5tAQM1rKz3/f
	GWoDFP/nt5+GnB7RRmYzx2h27FTSY97N43Ton4C2ZI0uUlx6dspe+SaBFM8=
X-Received: by 2002:a17:90b:1d4e:b0:3b9:730d:678c with SMTP id 98e67ed59e1d1-3b9b3a8baa8mr372531a91.20.1797649561357;
        Fri, 18 Dec 2026 19:06:01 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm725157a91.16.2026.12.18.19.05.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 19:06:01 -0800 (PST)
From: l1za0.sec@gmail.com
To: kbusch@kernel.org,
	axboe@kernel.dk,
	hch@lst.de,
	sagi@grimberg.me
Cc: hare@suse.de,
	dwagner@suse.de,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] nvme: hold transport module during sysfs controller deletion
Date: Sat, 19 Dec 2026 11:05:47 +0800
Message-Id: <20261219030547.3439736-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

The sysfs delete_controller operation deletes a controller synchronously
outside nvme_delete_wq. A transport module exit that flushes the deletion
workqueue can therefore finish while the sysfs thread is still executing
transport teardown callbacks.

Pin the controller transport before removing the sysfs attribute and
release it after synchronous deletion completes. If the transport is
already going away, leave the attribute in place and return an error.
Save the module pointer before deleting the controller, which may release
the controller object.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 70fbfc47a392 ("nvme-fc: do not wait in vain when unloading module")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---

diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
index 77469214829d..c0b957d1c30b 100644
--- a/drivers/nvme/host/sysfs.c
+++ b/drivers/nvme/host/sysfs.c
@@ -496,12 +496,16 @@
 				size_t count)
 {
 	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
+	struct module *module = ctrl->ops->module;
 
 	if (!test_bit(NVME_CTRL_STARTED_ONCE, &ctrl->flags))
 		return -EBUSY;
+	if (!try_module_get(module))
+		return -EBUSY;
 
 	if (device_remove_file_self(dev, attr))
 		nvme_delete_ctrl_sync(ctrl);
+	module_put(module);
 	return count;
 }
 static DEVICE_ATTR(delete_controller, S_IWUSR, NULL, nvme_sysfs_delete);
base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
