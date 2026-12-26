Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798272261;
	b=3NpcuvkVuKl3NohLKYKhxU1axQijw28SPIiFOjUP9dN1KdCSGjV4AzTp3D5EZnxu0whv
	 ijsg5kpA4N0FbFQq8gW/L8his7gl7VRpA2X/zBfUqnwysXTixofYQMNeska2FhLkCPDlu
	 7HnryX5oBUpDxLplDdHMZspIzZaBzMlHKg13KKtdfTG58C5ZTJgHpVXIotzqFoZajWTXi
	 e54o0nEo450Wxq/ok9+wC29gvVXwfRqGF4w2TKum43CfaF9Dg8VhGMgQZYkmAYe+wtYVn
	 xNeC2CIgsquS6uuNo/QXsl44rRHPcSzrE3qFNNHuZqo9KFvakII1ykvidixqRLHnnEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798272261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=LwFHxPs95D3WebhzgKh2Vv1+wXN0/CcKwXZbMEelhWU=;
	b=Fc1xuFuTUTFR0khlNdQSfrLnvTPGMu0jmOGTvBKg6PkaD+LqDTfbDJrV9DE2usi36Oxv
	 rn7/EnL142z34+w+fdOi+rfBbEqcjRRxLxwEEaSUydnG2RzwSNj8gRHukV9+xpaz4BtKV
	 Uid5w11vj50FWtYJel6F96Ar57ZTyGK+2WDmjtrQBECY9yKmOabu37apOwjuDae1h0ri0
	 q6JPopUC0Bl9P2U08C+xG5k3smqHWMVC1FYls0jTZ/vzf4AjRPf6Py+rc00nwkq+BRNAW
	 8JgLLsQbcCocY7nv9X0lRq4A/y0RCjyUJz2ZPSK6QkSaG//4NdAMedg3TUjNxSBkraA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vM1aY3c7;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56736606A32E
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 08:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56736606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vM1aY3c7
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6d3b66201ceso3349460a12.1
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 00:04:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798272260; x=1798877060; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LwFHxPs95D3WebhzgKh2Vv1+wXN0/CcKwXZbMEelhWU=;
        b=vM1aY3c7vz0XnaPUfYsSQ48EFricbP6vng6QKCNwLelrWPWTcmbPtGW8IZBkEddkuE
         Mvv0dkwPew+g4dCcNLctS37ihkhQPgW1MjlK94zshiPvaeMyT3JSRcLme54OYWvjqxVF
         zZ/o75Foysxb5yKjBQqlGQKp126Ui36MgmsgwxT2aSS2LShA1+K7dEHVIPLLL31PnLTp
         dTOpu61ApGo+fTJUVMGmRQJTgIJ67lnKL5bh6LuiMvKYpzsjOsfsQQfekG3aN6Vrlfqf
         p/HZc8F5yuVHkfiGuy2XKa7nfzZ0NEk6QzsddhHDZCkVZ9ojUpPqq/z51Cr9trs0rz55
         vU8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798272260; x=1798877060;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LwFHxPs95D3WebhzgKh2Vv1+wXN0/CcKwXZbMEelhWU=;
        b=V0uE40MT/MtmnPYmMy1ys9W3HA7GoSHZPgXSYywGKXaV9C1nld6aVd7pAMLOrkvEO/
         wiEKD6OBzczPwVgpQq+0bmEkImLn0ya+zzdPP7AdYQyKMxvpkWiuasnl+OE2OOx4aEsm
         cywkv6b/Fpvaadv4iX8rIGoan/6SFaKI6fPNAnYP3qt6amrbHtSSWxunH1AuoVU6iIA9
         zejoBHFfYMzKuzWy70R6Sg6kJsD0xIk8SJWGBVO/M9ZggutXtBviR//ESEGxqHKilMwj
         y6Rjienr3Jq7KGbbSfWXgO+5yP7vQDXWHMEos8fFYFELdeV4Q/I20ZUXXT84Pl2b5jzb
         zd+A==
X-Forwarded-Encrypted: i=1; AL+hErFsdvZDNVBJa96u/vH+vwFwV8MRyyD+gUGQeBcqONeamOJfMpB/LsYUHcj9Bbu02tf9/4xcNWA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/NMuLc17V0ISe9ECnHgrbfgqHLuZ09u3Z6JukzV7nXeWe9xJ1
	iN+Mr1bAWns2zg4z2Oag7HKZSLRBySAlqUX0niHO+u2rQVEADrh73K5O5eddV26GrjY=
X-Gm-Gg: AZFdTZf37tggbrXIHaLCLdF/HdnbFzWWUDEMjXtzmgpwb1f54eCAr3pNFT2q+pgj+4F
	/fThISSWX/QipdLq/gDp2XDN6Su4EZUJEtrPx7nMME5jFLzps8vG/DAKTfSyQrtyxjZ11bAsZ9X
	G6VFzUk1ScxESF4/iOgE4MrqF516VE+0J+JCbmskomF6+46AGgwfhHI9/8ZyPPT3oADEYtWTq9d
	Q0f8fpIJbucApxGCXhDksb2Zeiu3hLuFtiphKswM+F3oVpMdJvKXrqlhtjf7JHb9aZ29Wdy9Bfc
	A1qQCjLS5jIccTTioPwnSXNB57VrerYVnLuoIwH5vx5+aFYitoxK5fd5NRZuystTL12tRC/VrgX
	j/g0FNTywnbJeD8/IGZd722AmwA/N2BUAgrKHOVamdA5wQ8Q+C9Zt9Gsr17UA9cnLkhMZqJoinE
	SBKQTKA1UXexHzUlIqVqg4IgZe6kYAM1WOTGaxmFpx5oT9TZgmFoxcuZ4ermf6Odl0icwWFF5pX
	TB2GdYFVGKiis63y+tX3B045C+ePg1lXpUQN/qz709QUR+2HGCfH2ciKRGGJAymEjPtC+nCgxtp
	UX6T3BejzrN2PfN8hqBxbjuzC9k5sGkuyLmmx4AEpe0hFrjavaoV9YLorcLVHfKIcfdyXVxqYpo
	8eqLlWCM4FoHAkUY3niIx+T8fzSPFeaZBoN8X5Ds=
X-Received: by 2002:a05:6402:5c9:b0:6d0:2a4c:e56a with SMTP id 4fb4d7f45d1cf-6d2ffabbd2amr7371610a12.26.1798272259675;
        Sat, 26 Dec 2026 00:04:19 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2bf3afd00sm4175178a12.4.2026.12.26.00.04.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:04:19 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:04:12 +0000
Subject: [PATCH 2/4] scsi: ufs: core: hold clocks in device reset handler
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261226-b4-ufs-core-fixes-v1-2-489c59519a1e@linaro.org>
References: <20261226-b4-ufs-core-fixes-v1-0-489c59519a1e@linaro.org>
In-Reply-To: <20261226-b4-ufs-core-fixes-v1-0-489c59519a1e@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Kiwoong Kim <kwmad.kim@samsung.com>, 
 Chanwoo Lee <cw9316.lee@samsung.com>, Dolev Raviv <draviv@codeaurora.org>, 
 Sahitya Tummala <quic_stummala@quicinc.com>, 
 Stanley Chu <stanley.chu@mediatek.com>, Can Guo <quic_cang@quicinc.com>, 
 "Bao D. Nguyen" <quic_nguyenb@quicinc.com>
Cc: linux-scsi@vger.kernel.org, Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

On hosts with UFSHCD_CAP_CLK_GATING, clocks can gate off while
ufshcd_eh_device_reset_handler() clears commands via
SG_SCSI_RESET_DEVICE, causing unclocked controller MMIO in
ufshcd_clear_cmd() or ufshcd_mcq_poll_cqe_lock().

ufshcd_issue_tm_cmd() holds and releases clocks internally, leaving
blk_mq_tagset_busy_iter() and ufshcd_clear_lu_cmds() without a
clock-gating reference of their own.

Active SCSI commands normally hold ufshcd_hold() and keep
scsi_host_busy() non-zero, but if the last in-flight command completes
on its own after blk_mq_tagset_busy_iter() enters
ufshcd_clear_lu_cmds(), ufshcd_gate_work() can run and gate clocks
before ufshcd_clear_cmd() or ufshcd_mcq_poll_cqe_lock() finishes its
register accesses.

Call ufshcd_hold() before ufshcd_issue_tm_cmd() and ufshcd_release()
after blk_mq_tagset_busy_iter() in ufshcd_eh_device_reset_handler(),
matching ufshcd_abort().

Fixes: 1ab27c9cf8b6 ("ufs: Add support for clock gating")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufshcd.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index fa7f0fcd327c..152d0ca3e9cb 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -8035,6 +8035,8 @@ static int ufshcd_eh_device_reset_handler(struct scsi_cmnd *cmd)
 	host = cmd->device->host;
 	hba = shost_priv(host);
 
+	ufshcd_hold(hba);
+
 	lun = ufshcd_scsi_to_upiu_lun(cmd->device->lun);
 	err = ufshcd_issue_tm_cmd(hba, lun, 0, UFS_LOGICAL_RESET, &resp);
 	if (err) {
@@ -8047,6 +8049,8 @@ static int ufshcd_eh_device_reset_handler(struct scsi_cmnd *cmd)
 					&cmd->device->lun);
 	}
 
+	ufshcd_release(hba);
+
 	hba->req_abort_count = 0;
 	ufshcd_update_evt_hist(hba, UFS_EVT_DEV_RESET, (u32)err);
 	if (!err) {

-- 
2.98.0.rc2.307.g244b56dba8-goog

