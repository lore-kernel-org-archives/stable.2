Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619344;
	b=rqVPDCVmyalBcLD01wCYwmUM/dLvnAmZ0eN47vChI7G86E1yisFbywu63OtnaXXw1maf
	 8n7WWceVyXOEEbt5wnEBCRsVTQ4N6iTkTtE+e7VkV9BJBsm2Vmc849TPZLVDf848cCxs5
	 PCfiW9XqXAcWGjkXLIZFES93sY4KPemcdGBtlqJgixk/6x09x55tTmbv2pJg873RfePfy
	 XPZ7+WUbH5/Gblj1RdOB/CR4kIBWvQEEpcugKi44GnDDpXCYu/6HN1ZzKNJLHPy66ZPSA
	 9sbEJRADUF68bZ25YN6Ls8Adltu0A8B4XdlEAjpzbBqFX3YDOpSVIgYQ3Vhq1KLduiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619344;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=pkGRFyNQtCKfJYw1TtosCJ0pnFWqgHylkouDpCzLHeQ=;
	b=PfdYRz0AEs3Yg7wN/ysqhUyVCToKkQFoRc0zzMx6H8dH/gZ5QCAymfPEXkb6L6+osTJG
	 YRHdvF8rbmu9AirgYbTmzNbatGXn4zpgBkGXtyhxk3Ky3fADMETkm1sbh4g7JYorMGm9c
	 Aq+xbxVNXzP8zYMeycCQGdcqBQL3lO2ng+gZw99l/WnCdyUwJypCLj4PDsBA/33ADFAmc
	 f19rqXI6dstsphgQE16PFpwnXPDnLRXcjNlg8L0zmwbhlAv5zPDgtWHhMZXfKccclorj1
	 M9rcdg1QEi0NzZrzjpB5XbI2HLR/Q/9zmUpkiP/Tu7nLL5fdAD8NPZLzBgbskFV+PpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=oe7jKIn6;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5FFB606A31F;
	Wed, 30 Dec 2026 08:29:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5FFB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=oe7jKIn6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=pkGRFyNQtCKfJYw1TtosCJ0pnFWqgHylkouDpCzLHeQ=;
	b=oe7jKIn6Gq/bndc2T8ahkJGOIYvMFW8TM5sI09kaAHk54gd0xuJGDuIXhAq3z2
	t9Zg3ed2XGs8I9K6vhIKe87tt7VFD+84WafPU6/veGL+2r66n4Z65lc+XQZtVr9a
	2HL47t0R4JHR8PjrVJmbRvX5E8f+6U22knC8cz86A+Hwc=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3H+WnwDRr3k4ARw--.65086S2;
	Wed, 30 Dec 2026 16:28:24 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: mchehab@kernel.org, vikash.garodia@oss.qualcomm.com
Cc: dikshita.agarwal@oss.qualcomm.com, abhinav.kumar@linux.dev, bod@kernel.org,
 linux-arm-msm@vger.kernel.org, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v5 0/1] media: iris: fix SM8250 HFI Gen1 decode EOS and
 drain handling
Date: Wed, 30 Dec 2026 16:28:23 +0800
Message-ID: <179861930352.14772.1955846280890373365@163.com>
In-Reply-To: <179861919524.6276.1601401174261651784@163.com>
References: <179861919524.6276.1601401174261651784@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wD3H+WnwDRr3k4ARw--.65086S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrJryDZr4ktF15ZFW5KFWUXFb_yoWxWrg_uF
	yDWwnrGw4Dt397Z3Z7GFs8Wr4IkFWaq3s0vayjqr40y34UCFs5WaykZr1S934xGanYgFZx
	Ar4UJr48KryDJjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUUeT5JUUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6whCRms0wKiSzAAA3O

Hi all,

I'm withdrawing this v5 patch. The EOS/drain change needs a proper rework:
the SM8250 quirk must be gated by firmware version (the compatible string
also matches SM8350/SC8280XP fallbacks), the FTB drain path needs to match
packet_buffer against device_addr and handle NULL EOS, duplicate EOS flush
and the INPUT_STREAMING state-machine edge cases, and the Fixes tags need
to be added. I don't want to leave a known-incomplete drain fix in the
tree.

The VA-API/10-bit patch was already withdrawn in v5. I'll rework the media
changes separately once the firmware-version and state-machine handling is
solid.

Thanks,
River

