Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818604;
	b=26AAsPEZ1r8V1Cift1R+6QZ4LSWopw2nCMdmsHWC/O1+4XH4p2LJOJM/aGK5JFli0DEg
	 I/74aw314/454jaOits91uT+Hb8Q8y8lNSnqvhT04ZAG0WUtnFDKpxuOSUFwvaCbFYEc8
	 /uOXZ93o9N9wz0jgaeXgUKPnYd3k8lIxvQ62la6g+XfAtqblVBvjpHnT8uUDcotg35WY5
	 9CD6HTIzCvy6/kTUcNL0xgxX88+fx/Mrkwp81DaMHLKQarzRfVwTuMoLlgPZRvl3F7bda
	 TlMl5VWMAPk8PY6N5SmtKdVwJS1alf/eFEl2rce/tNAHFv7fXyvqWs/Yz1Q9tvLwjWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6rtIfCXYi6Ygm2xt4qXAQGBj02CntSFRH9p7TFaq/nQ=;
	b=LxxJjelPAua1oIo9FsYWJqymPBGpjycDSnbhITiW11nhSUPGeQ3lxBFcUGCabcCWONOX
	 N+HCX/mtx9qJ6ZZ1TGE1/t3ODE4OcTVQ9HU/5i9PbHmGZVLltk32UssSiS9DGrjPDSfX4
	 PZrJXESdnbdxcxBuOhIzyXhxlEWZGY+fFssoE9uusEc+mER35hJpmZi/nCnuzb2nIWZHD
	 NINZoJko2qz74gZyyKkrUnwqXnUv9WPh1CipwmsQtG/nmWizoe6U7y23D3YteSX0AIjSo
	 jslQKJLAIlVIvQzoMQze8E5fhTrjFalDUucQr1Y3KgL0AyfjZsvhrzZYcMySr3IFosQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=furiosa.ai;
	spf=none smtp.mailfrom=furiosa.ai;
	dkim=pass header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=BTlsyo5m;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66066606A33B
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 12:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66066606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=BTlsyo5m
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387486ad5abso1610525eec.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 04:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1796818603; x=1797423403; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6rtIfCXYi6Ygm2xt4qXAQGBj02CntSFRH9p7TFaq/nQ=;
        b=BTlsyo5mH2JBfR5SwQXCdZV+ZUe6ByPsrPI4uOaolfLJdnHyVveDSdlzqtXR8lwVDJ
         govNVp2QTr5Hd8/XqEZc+JevQHlBXt1w55/aEbZYucoAc97yF6Tv2qlrNySHD8V3S0oH
         dhcTLmF+eEPM8jyesq73n73UzLzvBibAw60Ss=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818603; x=1797423403;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6rtIfCXYi6Ygm2xt4qXAQGBj02CntSFRH9p7TFaq/nQ=;
        b=jJ+R6awnUDRcey960OeLFNSpNJaQKGkB8TptEuAxTWulaW1IiPRiYnINibtnW4ndEH
         b1fLcD6l+O+UFf0ZL5K0D7tbhmzLeCsnHnN+kN+3D5+3KoKw3XyuToJ6O4h0ZnjEFTGv
         Y63VJJ7yPrf7BtYNu3++yYpSwOwdxQ4/AqIPKC940LiA83ENp+DMM+CBMt3BqnYtJdvq
         //8hkOxCN/6inNkSQUdW4tIs8n+tyU/ZyyTona7paPKtsnbTu8qu7EO3j32FN5y7MHok
         JU8oMkKhf8AY4xYY2l1VRwPmsHVbnQpCgJioG+wLNjgYZR13HvwaN5SsyYXVZB+WzTUt
         EdOQ==
X-Forwarded-Encrypted: i=1; AL+hErE1VmKdgdkUEXvoG69WTmagVWoWN6+OQUH3c13vWuXBVHiuh6uC34q/r4x3IQkX3N4NXECgkQU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHl7Ka61tiOOWc6rbNBBxsic0uPhOaxo+5t0mFoj436j64KVniU
	8LDEbIIRpl2P4K0OBnJdCEXNzVB8VuEGKpYoK1/zw+tGzBOlXoiqDxVk4teLA6RmX28=
X-Gm-Gg: AZFdTZeSamdyG5WGlm2cP70x+gKbtfgH+YUC12DyiwkQ73h9jUkaM/OxZx0RVG3vT4j
	v1LmRf0ZcdLyQjZPUBns/j5ltoSbU4eK108U6NPpQ69fwCk/T/h+8z4qvW1cm8vnIN1tXCNCafz
	QaJ6edDi9/W2vyDH7JhZXp6l2uWiwA1NC0bdUqCX4JXZXn2REPBhtq4Qrx3ydcNBF7P6MBavWpY
	+DKkP/YvD/c6q4kmTNeSYchHufuPIGHkZzcW0zQL0NEx/75kNHS7fAJMl4xS4mH+TXCgKGmYqFz
	PM+coSastqAbfGhSq3PEq4iEaVPnfNcy3fQeY1msthE+lcYPqo6PiM3anyxqvxTN92IHzkNAebc
	RxRgbAWjiq9/XRWVbQxEYYl/1FO21MGETULRV5siPlO09thV+nAb5EW+7s+Fy36UIgCkwmgqAr8
	oVWN8VUjgnvH343VftBrm4x55mPPVNzTADZgg7NyIlOxT9ksHv0whtsgXoqDwJ8b2PJyB2nNEBx
	oyNUB/YyXU+aq/NLLMsnlXQmCrBIPp61CGyzvouiBetHTD/Cz6fdgebHfpktee6RaLw4gRit65d
	jmkh2QYGZLVMVk1xHiIDLC83Kh5yN7x3FvI5iD76qTKHXLkLmFM8herWRWwNmLMsmMePYE04Sr0
	mg228OsKmtNnH
X-Received: by 2002:a05:7300:c7cb:b0:387:4c27:ccf4 with SMTP id 5a478bee46e88-389bc42bb82mr2297823eec.4.1796818603276;
        Wed, 09 Dec 2026 04:16:43 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23cdbsm7527897eec.4.2026.12.09.04.16.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:16:42 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Matthew Brost <matthew.brost@intel.com>,
	Igor Paunovic <royalnet026@gmail.com>,
	Midgy BALON <midgy971@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4 1/7] accel/rocket: Wait for in-flight jobs before releasing the file's BOs
Date: Wed,  9 Dec 2026 21:16:16 +0900
Message-ID: <20261209121618.432800-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206-rocket-fixes-v4-1-75a6279bce98@gmail.com>
References: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com> <20261206-rocket-fixes-v4-1-75a6279bce98@gmail.com>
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

On Sun, Dec 06, 2026 at 07:17:12AM +0000, Arun Iyengar wrote:
> +static const struct file_operations rocket_accel_driver_fops = {
> +	.owner		= THIS_MODULE,
> +	.open		= accel_open,
> +	.release	= rocket_release,

This conflicts with the fdinfo patch [1], which adds .show_fdinfo to the
same fops. The resolution is trivial, whichever lands second can rebase.

> +	if (rocket_priv->last_job_fence) {
> +		dma_fence_wait(rocket_priv->last_job_fence, false);

run_job() cannot run for this entity once drm_sched_entity_destroy() has
returned, so reading last_job_fence without a lock is fine.

I also ran it on a ROCK 5B+ (RK3588), backported to 7.2: SIGKILL during
MobileNet inference gave 12 job timeouts in 10 kills before, and none in
30 kills with this patch.

Reviewed-by: Sidong Yang <sidong.yang@furiosa.ai>
Tested-by: Sidong Yang <sidong.yang@furiosa.ai> # RK3588, ROCK 5B+

[1] https://lore.kernel.org/r/20261120141225.789350-3-sidong.yang@furiosa.ai

Thanks,
Sidong
