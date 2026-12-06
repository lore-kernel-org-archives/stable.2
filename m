Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796527708;
	b=Hh25Qrt2FY5EZrjSObQoDyLRFIi3nNls9JoPT23x0dAK0+Os4erfRIUm6I86l3B7ks3U
	 0+LjIDlSBgEKAW6Tc9aR2kNF8saG2iT7Id68f3lF/KmXuX/PxbU03OIwqT4DBg+Sf4z4Y
	 A8MdWxr3vyg22K2czc+GKh0RZHgqs7JL3+SIiNgHZ7zIKFR7arkLz6S/XGmFlCOdMLNvc
	 CtIC/LO6tTxprKYFh+ZREEDcIL2/RjRMxbUAT1jnaT0tlyeKo6AcpcaGLiiWV7RZqLJCF
	 iK8zqiIhed4IV+10eacgNDBz/nXwvZUxPyluxFTamGYglNUD6OI7xteMOmXuDoXWimw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796527708;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	bh=FWtLKgsgFBoxwl/PD2YiU+v7gv5VY9wb57u9q3EA7bY=;
	b=ru/cA8GggZd3ZMunPO4k2r6yBrW9Gsa6mBWNYpk/ayLYDKWs7uV8+66ocm0cD+ZU+6OQ
	 H+XSC/jUIXe7rqSEKoc5YVHb7byWMlNTMxPIt6u6spHRcrY9fKIJnykYDCawo4JKGv4XO
	 sT8laGDkpVtxFlGXv08Rd3UGyKpoT8wIZqvJghDbf58OZZfIkhNfy2tlzQzSko7cKqj+N
	 W7BCVUzHoJlTXucGnrCzQWBbjKGLq5zot4H0XWYIstYd3iJ4ux/lFk8Ax/TzoZAUhfIq8
	 P9NPrw/EFRQK98odDKIPxG0UCcXCNx01xiI3gvk83iBOh/aATPynIFUmTI8ICtoDfvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=bnxLVS4k;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECEB7606A31F;
	Sun,  6 Dec 2026 03:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECEB7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=bnxLVS4k
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B63SCnF44058710, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796527692; bh=FWtLKgsgFBoxwl/PD2YiU+v7gv5VY9wb57u9q3EA7bY=;
	h=From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	b=bnxLVS4k1dBR2cn3pt4Qhl41keZTzdHEWjYanVJ45X2RcBO6x7wNFd441cIUmng0P
	 WZpqfrxWzHX9C9amaWN+ID/jolKLWoDgqMUd/pRqzU4+cdBoRtctH0M6kTsbEojP+w
	 7Iy1+wp/133/v4e5PujmoDsaHJTi6NzrPvyLCIizZL6B0xyEdg8AJFs8DICVzq/lJ+
	 Y5xmHi1EZYBYMLTKoVV/7g2RpPMVOkrtElcrxTU/c3/jDdCFoFtUC/svAGZctacRJT
	 uifHKrBA+vx6hh1huPHoxoA5x/bF7z4aMBa7FdypNa+Pm+trwmT5LTiV7tn9lDiIM5
	 4jsDsdy3Q7fNw==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B63SCnF44058710
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Sun, 6 Dec 2026 11:28:12 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 6 Dec 2026 11:28:12 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS06.realtek.com.tw
 (10.21.1.56) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56 via Frontend
 Transport; Sun, 6 Dec 2026 11:28:12 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Shuo Qin <23159100078@stu.xidian.edu.cn>, Ping-Ke Shih
	<pkshih@realtek.com>
CC: Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	<linux-wireless@vger.kernel.org>, <stable@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Bin Yu <byu@xidian.edu.cn>, Cheng Wen
	<wencheng@xidian.edu.cn>, XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: Re: [PATCH] wifi: rtw88: Unregister all hardware state when PCI IRQ setup fails
In-Reply-To: <20261205095454.114293-1-23159100078@stu.xidian.edu.cn>
References: <20261205095454.114293-1-23159100078@stu.xidian.edu.cn>
Message-ID: <7b51baf5-a43c-4f4f-821d-7dd600e23f24@RTKEXHMBS06.realtek.com.tw>
Date: Sun, 6 Dec 2026 11:28:12 +0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Shuo Qin <23159100078@stu.xidian.edu.cn> wrote:

> rtw_register_hw() registers the LED class device and creates debugfs
> entries as well as registering the mac80211 hardware. If the following
> IRQ request fails, rtw_pci_probe() only calls ieee80211_unregister_hw()
> before freeing the hardware and its private driver state.
> 
> The LED remains registered with callbacks that access the freed rtw_dev.
> Use rtw_unregister_hw() to undo the complete registration, including the
> LED and debugfs state, before releasing the allocation.
> 
> Fixes: 4b6652bc6d8d ("wifi: rtw88: Add support for LED blinking")
> Cc: stable@vger.kernel.org
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
> Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
> Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
> Reviewed-by: Luka Gejak <luka.gejak@linux.dev>

1 patch(es) applied to rtw-next branch of rtw.git, thanks.

265bdecae192 wifi: rtw88: Unregister all hardware state when PCI IRQ setup fails

---
https://github.com/pkshih/rtw.git

