Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798748983;
	b=r2epo7jVw515BcY9Y7H75RpQz5iWfojSrZOSFj9e/wAdmF5dHKCT3afqZWrx9urv5C11
	 pvsYsRQCSslDMvHaUpDRLcsbmfnn7iMMajuj1Hx50xkuU20VAk/CuN8zHybtl6tMgvH93
	 NbiLGFpSiuyUeiJ957yCVlBsiIio5E5R/cs91bldHn5mWxdLAOQbuNIxUrCGvlo094kws
	 mfx4aO+k+ThU6WXStQIPYsn+skuK25nuoKVnXnU5yfmvIcY1Dl/MejJ6AsBZoZuxlvAlD
	 AYjlyIV4s3l5xMU/6y3/2v+NI7lhKxk5pwzSqT6EORPiiyRkv7xjyTqIHIcMcUdOvhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798748983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=koFHsz4mhBau9LcCeJ8kI1VgV1bXYYkiGWaP9dgv3dc=;
	b=aMFocJyo/JBqZZh1kEccSr2f/0NwdsYpIQvAIAJc0aBe61AaZzcttn/PB0M3kuXYPb9s
	 6uT5ve2oZIoUtmziqMSognFFSGKYzEJnAd3A27VQfH/2PKcmZqFmU4NJ6yLoJjT+xDAlS
	 /8kT9EXe+8q4EA1ekgmBCDAMT5QMMD0e6AV6Yx4Bo3QVAugfeBfAjeTX1vEfsLXOlD01N
	 EX/4eA3Ej91msnxnor+VrL0fqwkX64P+r7HGpM+JOKUbo+hBRV8SagyCNoBVAnZYN6fhr
	 DRxtdaWaqHd6/u3N+PlyGsu0vfvUDpJw+HLQepwFq1Z0PlFo3EqOACr02jbXlNzJDcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="EPtKpe/Q";
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DF5E606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 20:29:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DF5E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EPtKpe/Q
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so5216335c88.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 12:29:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798748983; x=1799353783; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=koFHsz4mhBau9LcCeJ8kI1VgV1bXYYkiGWaP9dgv3dc=;
        b=EPtKpe/Qrs0Z/tKe//rNmkSwP9S8G2e/xV4RI1lsd6vu/ADuiKkk+fazN+DxAtgbvn
         r7HYgxg2HAMosASQD+uuXcvEyIWp85tM4yz0UD0wREDKoOvlZvrTpofUR9m83rkLYTRn
         YfnSPMKxndd85bW0LzuvY9JjtVv7J8MHojilQ0ArAe5R0x0bFo0ATWb460nkDPoq9Evl
         6NHB2IaOlPG2aYLYlTfo05mqjFLlfvIeqSGoF5ha0+C4l65F0ZSPAa8qVKDs+11VJHjW
         2Oy7ZzFJ5s7SDiFNDe/c+likzmZ2+6mQt3e14RhPwck8gY1rFAo9BmCJi60mccRZMPJD
         lpGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798748983; x=1799353783;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=koFHsz4mhBau9LcCeJ8kI1VgV1bXYYkiGWaP9dgv3dc=;
        b=tjFD8AYT6CTZXhLcvpY/HIWl7rmxEJnCawXWrGRttf3uzdYl7LvXOluHB/7PyFoFlp
         C5CQBs/wOhJtMXUEbPafLHM09HwuydKaQ1c9vIm9fgzS6m6yyLoyAONmoHqDh2B+gnJE
         I0U+tnzzm5jCGWdFUA6JEc/MigX648p7fA5MViQWEFvTfxf84f6LB0yw8wFroNNqwnMr
         JzIyblWRxKqrgLjwyzdwDtFsini0vwNn7qu92rdgb8Qi8PgRL6V+x1uNrzB7w9qFOMaH
         o0bCtm+8aGzDrG4XY1XqIxfx3qPEzSehocorZoahKV0XrjMDrt6/7LxY3PntF175KpHn
         Veag==
X-Forwarded-Encrypted: i=1; AL+hErGdYQKk+xIBkxfjxo75yqhKzIMWy1OB+m46c8kFpe5KyNL03vSJfmtoqmg7R28sJ9Q7GUQKlwA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0o68lUqhx3DB79VStR45qDgM/rkk7NMas1pQ9u8wlNV4AzCpd
	f6nAJTUuKh//ONYDBeTZgA2pIKMdaCKLVYmVT+debtxa8etWy4MYXfzJbY/ABsTTMT0=
X-Gm-Gg: AZFdTZfePjFAtl2Gdl2DQsyKmbuLPGP6Ak0mRPn6cz6Om3Ii3oWFdgrihuMEaR4bk1M
	/Csr7PYiFTRWNPiBvIvEj1bOtd73tIYQbEXFQlLUKLZ2gzRzYqLNhOZLhfGLMMIcWMO1+0bBind
	bK2T4e5m1aLZQRv+dGOp/rzr93ZVd+yFeQc0S2NCi5laYX1Y6whftzvqt/20L8m8VlTdkMDQL0u
	2MXnbJaTpQFxgeDUuOBUPF6ZRdbZx3dMGbFQHfgRqlOk8x1zQsXE5LdxI9o76ydV2ZLKASK3pwY
	n0gBMNCz7ykGty0aCMi5LhClV7JkT/mL3ALn0/9tfXTJ7gN+6gtEGvcNVgw8JNHhjVKLEnJ4KBV
	y+uArXBpNHEmJ9GB/Lr69F3AzZ06T7z2BmEs8OiEC4UhxTZjmqAIAOhqgizOmLoKqc3OoafsKyC
	pMmeFAzy2RmD2yhidyueIYrJzSNDxSIkKU6JW3Jpsajg2i/WY2cu5nsgGAOrC1glDuiROdvpzqY
	/yfefLIkuqNc/ekKov9OBuBpJTTQu59HwzFhWJekzms40hNe5E9LlhVrjg+XBdIzHjRxumDobFH
	k3B82CYBhJ3EC1hK98l7Osb5R/JL/zncWRk=
X-Received: by 2002:a05:7022:e887:b0:1b0:430d:d81c with SMTP id a92af1059eb24-1c9b98bdc98mr37841345c88.25.1798748982615;
        Thu, 31 Dec 2026 12:29:42 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm106315995c88.3.2026.12.31.12.29.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:29:42 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Cc: linux-wireless@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] wifi: iwlwifi: mei: unregister debugfs before mutex
Date: Fri,  1 Jan 2027 04:29:38 +0800
Message-ID: <20261231202938.3226286-1-0xbeac@gmail.com>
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

iwl_mei_remove() calls iwl_mei_dbgfs_unregister() while holding
iwl_mei_mutex.  debugfs_remove_recursive() waits for active debugfs file
references, while the req_ownership debugfs write callback takes
iwl_mei_mutex in iwl_mei_get_ownership(), producing an AB-BA deadlock
between removal and an active debugfs writer.

Unregister the debugfs files before taking iwl_mei_mutex in
iwl_mei_remove(), so any active writer can finish and drop its debugfs
reference before the removal path acquires the mutex.

Fixes: 4ea7da5fad43 ("iwlwifi: mei: add debugfs hooks")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/net/wireless/intel/iwlwifi/mei/main.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mei/main.c b/drivers/net/wireless/intel/iwlwifi/mei/main.c
index b01c51b..caeb96a 100644
--- a/drivers/net/wireless/intel/iwlwifi/mei/main.c
+++ b/drivers/net/wireless/intel/iwlwifi/mei/main.c
@@ -2065,6 +2065,12 @@ static void iwl_mei_remove(struct mei_cl_device *cldev)
 	struct iwl_mei *mei = mei_cldev_get_drvdata(cldev);
 	int i;
 
+	/* Remove debugfs files without holding iwl_mei_mutex: an active
+	 * debugfs writer may take iwl_mei_mutex inside its callback, so
+	 * removing the files under the mutex can deadlock with that writer.
+	 */
+	iwl_mei_dbgfs_unregister(mei);
+
 	/*
 	 * We are being removed while the bus is active, it means we are
 	 * going to suspend/ shutdown, so the NIC will disappear.
@@ -2187,8 +2193,6 @@ static void iwl_mei_remove(struct mei_cl_device *cldev)
 
 	iwl_mei_free_shared_mem(cldev);
 
-	iwl_mei_dbgfs_unregister(mei);
-
 	mei_cldev_set_drvdata(cldev, NULL);
 
 	kfree(mei->nvm);
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

