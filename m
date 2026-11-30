Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073848;
	b=R3ySA08Wav+QNLFLO2mJzMp40Af109qK/Eb1FG1CqLxwS3BW9JUJ5jdV2D9uIZw8vR2v
	 zVAPuq1Z9iXpLWp/wCMtYI0+H9/X+vpEx8cyOLRYNfRbDXggBF7XVLXtakHjnTKF8ZDcC
	 +kmPQAoGo4etCpiZYoJtI6I8VHLw8uFhGaJE4hy1J0FiFtvOQ6jUnRbo6XV5DkqQShsYx
	 x6FD7MLQEaPOC4+bxxAVdA8Te+yKJmDPn+CYG5xeUhrGUCiYmHM0uR4A1I3D48flC3omk
	 JwMPFGzjZJrhjBTUpEJGCp0lXmq/lsp4BTOZWTVOMMbY5DXA0BUgpAkLfjk7EYKiGew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SCHFEf29y/b7nPWj4T95kX6HgA5MBaO0bi2RRXQS6kE=;
	b=zBo5nXx+3CWSuEDleFhIre99bESXBZn4tFzQYMaoQNHOtgzlmVbMyWfCGK0KdDDmYrbT
	 KgDt0sYhNNjuXrdq804pPkJJS+aiSjhnDmSwDOx4cGiHdO+qvcAhMSfE3miz5QH9xroyR
	 Gt8xSp/ArgJmDwonEX5D7i9srorpQ4TigG2YERqTDKMuB78MIARi1po/6raoaAPn1NCG1
	 5xDtvONRrs7gD2HZq1dgVslX+RW919mSOEiZm/twMQuQxXb2DG37v6QNPGC9ivjqJUFUb
	 K5oUpMsg+r5bOYj9wFrrr7RFILDUxFoC5AnjdtMzmfYixluE4WSVMFTozAhPg3AHKNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uoi3pDtG;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3041606A32D
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 21:24:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3041606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uoi3pDtG
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-170135e43c7so3470978c88.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 13:24:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796073847; x=1796678647; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SCHFEf29y/b7nPWj4T95kX6HgA5MBaO0bi2RRXQS6kE=;
        b=Uoi3pDtGD1pT+xHPRoFju25MkUfl3YT0vc1GD4kxQn2pZsBUdzqVjTnnEcpFb9NvsA
         VPCj3Cf2QwRfma6FaqgC88qc5bQYqbm2jPwCgfRMTv7dKxGVwVQwirGmG4e1RMJ1AaWs
         FNTjbhEFP+Gi/N5dL3J6opJnJ8AeYk+dO3WUUr+GhB45fKv204/ARq+5wgzV6gBhpRv/
         ioyfm1m9yTPbIXiMPmfVF9/GwCCU+IbBOl+z4UiE3MCmvR2M4Ijq/MDw7mYCVyrFvplM
         g8ful424Nd6/k8HNRrAVW1UlEZ90NpAcxtOh9UFIAhPlIzJ+lZ4F+NpA7UfVb4z3+dXg
         dOPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073847; x=1796678647;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SCHFEf29y/b7nPWj4T95kX6HgA5MBaO0bi2RRXQS6kE=;
        b=GLTaHogwJ1aLr79UIKdNsBvMIrhTEPoBSzV5Odjr4hAVdLjw3CYhCBbxNuSyHUwvrp
         kqLERLxE0If9H6q3O6oEnIoVENAd1e/CUlmm0aj4eB1gCpvHE7t6BHz6EMZIDh/8ZLUE
         oa6Z3nlI+Myx8zX+Fv3Z4YwPEqS2w+tLjXx6MnbQ9D/wkDatKdk7JWWwYPK7UGnasyAI
         xcr5SXp7RTOEbA0xkaIdoT+FoD6+WgHfCDrMTb8ZK+ptVFRjQNSYiBsTvAF6Zg9lhk9n
         kU8DefxVsOkYh2FlMYujkXI+brbfribneRAJjtFvhz4fX6gL3XhMYP18vozKvYfkV8jR
         ZWug==
X-Forwarded-Encrypted: i=1; AL+hErF27C/MKND59EUiKdZc86xuYwgoNdOLKFSqHPAR1jhDs3p6CaMOFY/NqMF+76g8EFA1aRw1Anc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8m8g0rhf8027mv39KvgWfTBUrOR1DMaBiJOKhMxvDQbq5UqLam
	YgIh0Fm9mIGx8tibGt0CN1wlrIy0L+kIGW3HmdxnHEpExzAgRAAYgdmo
X-Gm-Gg: AZFdTZefQowY5IRKblVJuU+Un3gNZNfhfxt7bjieIulSd3vAVZDP3TMPWu0SoGe1Sas
	19R82GuuT5ryZWsxZMco9bzn/b77e2U9UyxRc3TcBk3GEJikyprKMyn17L6Hy3ABf2uF4iwkacr
	zNEvFvscN7USvwi3I8G1oQz3ZQySnlfUUeRBt4sd58+rII+6Jd1UzYYhCl9lO+0nnSEiryMbqzo
	AXD8Tbl0iLbfL1tUXxLr+rjeCRJibKf4tDXgmh7WRURnd2G6jWwzdsPbutcLfa7L/54mZM0GCRn
	gv+PBsdAvGbLr5KbRf9gypRHWX2/ss8rr0hWy6kCXXMjmoXVfWiIC7KSYvb2KqYNFvgN3nikVrJ
	4dPvPQtKJ5+2UO5vG9KltOEoMcKhZe1rW5HLumj92zbnVtbks4h1urWzJVwlxTH+l4IDbVyw5HI
	iQ2QBMkvya00PFJANhypUhUuz5Ca27jdsUSTxY759sN9v6njKu5Ms3G4KdNlUi9IWFYBAHg9Edn
	1RvLoY4FUmb2+VRAv+s5xLKh2Xhy7OORoJvz/KQK6NrUHWma42mkUXMS0sOdmd9qcJ+Z4hqIJT0
	BkmW6sl1ypTXvKBqMVc6KWgPD88D0Ytfld+uqtOOx/KStI+DHFEWzMZi14NOI2RJulQPLQ==
X-Received: by 2002:a05:701b:2202:b0:1b5:b713:5863 with SMTP id a92af1059eb24-1b5b7135915mr1919911c88.20.1796073846880;
        Mon, 30 Nov 2026 13:24:06 -0800 (PST)
Received: from Mac.lan ([2409:40d2:2011:872e:149d:8a23:4a2a:c3f])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm130562949c88.9.2026.11.30.13.24.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 13:24:06 -0800 (PST)
From: Tanuj Sharma <ertanuj96@gmail.com>
To: jjohnson@kernel.org
Cc: kvalo@kernel.org,
	linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] wifi: ath10k: validate skb length for WMI mgmt rx ext_info
Date: Tue,  1 Dec 2026 02:54:00 +0530
Message-ID: <20261130212400.85543-1-ertanuj96@gmail.com>
X-Mailer: git-send-email 2.56.1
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

When the WMI_RX_STATUS_EXT_INFO flag is set in a management frame rx
event, ath10k reads sizeof(struct wmi_mgmt_rx_ext_info) (8 bytes)
starting at ALIGN(msdu_len, 4) from the skb. However, the bounds check
only validates that skb->len >= msdu_len, not that the skb is large
enough for the aligned offset plus the ext_info struct.

If msdu_len is close to skb->len (e.g., msdu_len=99, skb->len=99),
ALIGN(99, 4)=100, and the 8-byte ext_info read accesses bytes
[100..107], up to 9 bytes past the validated region.

Add a bounds check ensuring skb->len is large enough for the aligned
buffer length plus the ext_info struct before accessing it. Both
ath10k_wmi_op_pull_mgmt_rx_ev() and ath10k_wmi_10_4_op_pull_mgmt_rx_ev()
are fixed.

Fixes: 7d5efd088833 ("ath10k: parse Rx MAC timestamp in mgmt frame for FW 10.4")
Cc: stable@vger.kernel.org
Signed-off-by: Tanuj Sharma <ertanuj96@gmail.com>
---
 drivers/net/wireless/ath/ath10k/wmi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/wireless/ath/ath10k/wmi.c b/drivers/net/wireless/ath/ath10k/wmi.c
index e57588c..91142ab 100644
--- a/drivers/net/wireless/ath/ath10k/wmi.c
+++ b/drivers/net/wireless/ath/ath10k/wmi.c
@@ -2346,6 +2346,8 @@ static int ath10k_wmi_op_pull_mgmt_rx_ev(struct ath10k *ar, struct sk_buff *skb,
 
 	if (le32_to_cpu(arg->status) & WMI_RX_STATUS_EXT_INFO) {
 		len = ALIGN(le32_to_cpu(arg->buf_len), 4);
+		if (skb->len < len + sizeof(struct wmi_mgmt_rx_ext_info))
+			return -EPROTO;
 		ext_info = (struct wmi_mgmt_rx_ext_info *)(skb->data + len);
 		memcpy(&arg->ext_info, ext_info,
 		       sizeof(struct wmi_mgmt_rx_ext_info));
@@ -2390,6 +2392,8 @@ static int ath10k_wmi_10_4_op_pull_mgmt_rx_ev(struct ath10k *ar,
 
 	if (le32_to_cpu(arg->status) & WMI_RX_STATUS_EXT_INFO) {
 		len = ALIGN(le32_to_cpu(arg->buf_len), 4);
+		if (skb->len < len + sizeof(struct wmi_mgmt_rx_ext_info))
+			return -EPROTO;
 		ext_info = (struct wmi_mgmt_rx_ext_info *)(skb->data + len);
 		memcpy(&arg->ext_info, ext_info,
 		       sizeof(struct wmi_mgmt_rx_ext_info));
-- 
2.43.0

