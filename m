Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869434;
	b=ZrbiXJL1wiAeca2LSrCEjhqSoZ6KjCDYaVprjf7OjsXHIp6Z3KkPpsi1sSMEeNRLaAH6
	 a/rVRlcUdFhexLsYY+nH9ifk0jCRvt7y1v93g+YVF3BXWhMZR88Ijrc0ZQCbNU5BLJ2QG
	 xRcndWUhHKq08ELngAfAGqw0L6/ieqWqWYh/StENo+YqEqkEMUo0o32l0ehQShKpx0wTD
	 LIjMqKB+puM8+uR3WqDoRJKfwetTQgk9DM0Kuv3EGkbO1E5/6ploNicGJzfYvMWwnYp+r
	 mtTwjPMCOZhJRQAIohkoWAYbFVn/j712S87iISUfTqlVcsdVTpl0208MLKYRVzRWr6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q9m1mDLOyf4pfe5zhi5znUTcTzNfx8INNxOiNPgB+IY=;
	b=loYrC6xCgxjIhWG7GvIvYebz+sbNUFiXEP7+xa6tzwa9jm1RQjSSWMcwUD9oqIe2eyXO
	 xu1HRa5ynwjJiqFbj/eAqdVpyOsWMtPVTI81f3ZBWpQvMf16Y4+oJGirZxowKOAKyuHao
	 HWFcxOfr77UTig56Fgx8N+Lq9NznBUfyf6au7waNgrITXv65Wr1btvOAtioED9ABez6R1
	 iELbKkzO1BLYcSv5zgKRzWpiOXuNU+t/VAM0gKaMIDBnCv9hW5PGo4JoYnEOYy75aOQAA
	 sJCGzDxuEDUfC1CTFnGDcWpi/z8RgNzXHv7cdtf8c/nQ6sofkUgudL8BXemBp/YE5ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+2S8hpX;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07A36606A337
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 16:10:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07A36606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+2S8hpX
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f721f49a7eso6117895ad.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 08:10:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797869433; x=1798474233; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q9m1mDLOyf4pfe5zhi5znUTcTzNfx8INNxOiNPgB+IY=;
        b=t+2S8hpX6M/Lzje0hM+Zf4N5AMIUwFT0X5Bgk+71uZHPBVm/XKe4ay7YdXnCnesQRr
         pLCllhxN8gky6LryKrreXr8kjGUTW845XCVw77EdrCvuyh1tLYr9UT44cTs+o8U6KI3L
         B+dKsFmonSu9Z2UhcW++gMgGUve12/4j4unuovmQl+3OStxx7q7Dr0PA5L//unpA3R/6
         6nlHP+ESskrpVkUTX/jPbNOYyb/8tGDov9BXC71gCsiSw2IKYknCXEc01ekVd9Q1cQkF
         yYAXe8+ITAmAOzmEWOslBoIfF2HAUki9aA1HhaMa+oTlqfX5lrnKZbqA79MDaArKdb2n
         Zurw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869433; x=1798474233;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q9m1mDLOyf4pfe5zhi5znUTcTzNfx8INNxOiNPgB+IY=;
        b=RDb7eentuM0whArVp3UkiLb5eKpYhBTXYIR/3F9r5+ZFeNPlSvykuJTR5LsYebBgxY
         4CR+GyR8EQhCAd9aeVgG6AOSal+lmnWkU7VdntdG8XdqonCfEULy287gEnOfgY+aasqh
         mRFB47I+ZTtFtWHzoD51KbLvbZ/uGGrFLKBb0yc/vTwT5Od1zeRFmWL3zzq9hpoh9K0l
         738AnIx1uKL/+e1eC1byyCFLZ4ps9S8BteMWJ7htkq0SFDOhBc4aOU7RwWGI0QRtnzsL
         F8y8AMD/8ra5+dmng1TO2WTadV9yEZGfVgtB5ye/u6/cIILSd+/ZUFUCJrKBPQJH8es3
         vkbA==
X-Forwarded-Encrypted: i=1; AL+hErE2bXalZKql5t85vvVguDtW7CKjrKWDdNLrSuywZ4zIx+T2i7WQjT7X8B7PzOtP/1k/l8XwRow=@vger.kernel.org
X-Gm-Message-State: AB4q+uGW9WdaP/OaPDkLG8mu3zAM8CYGWCmBCULT2MZDuRZff38KsMEK
	OsR5eoFqmH1Q2Ex9+af/g+sYP+oay+4L3o2gKQnQw30s5FIaEhyAN1hF
X-Gm-Gg: AZFdTZcL/SdKpvDNXWJUgdtYp6PJFFeycMJEPMkIRBxVhl4IC2d12ZJOXwSs9TQzQO7
	PJDTKzVtz97OPu56WCBTWFU3kPmH+kMfsLzbrETEZOrJhHtza9MFX1xBrJ0BfgQr+ikHhvzfEIX
	MnSlih1CpC/4khdOJM0QVex+hcn0J5nINHnexinoANzz3N6NMFigZEu+R+v+LXymM0uK6ozA3re
	/mLoDgjbGg8Qq682H7ASQovfEo595Njw8ZL66DgJss/GZLGxQM+vsdYP21ja7B2hN9oobTMPzVQ
	EX0mClNZBK/A6Dgh6tmBGyg1x8OAtCgZwzyvlm3jFSo32bLD/EEwfXKFhVxRbGS8EQhWfYqwhPu
	Ijp1hemZr4/RHVn6wHiNl64tvGlRnC1cFlkN0+DaqW7C+6mS49CFB7niL+4cGVkORH58VJuQoJc
	N1xOqvEwkCamaeoobKeAZJNyu3FOITCey65SWiXx60ECFN5c4lbO1qki/8/jlVTTHsmVYq9tdWu
	s75DujsFfr6UaopKodO3DgMkiQxuqGvbz2voBe7ySEYIfFkMXq79up1HRLu11hv0QlqvgLSshb6
	TvI9C8GnzszFUhRZGBN0HnFkBSfYr5z3Cy4k2wwv84435ssLDAkuamsIf9E5fh4yYEydWPyv7AH
	aTL6kWoyD5m376xs=
X-Received: by 2002:a17:903:3244:b0:2f7:1d68:7995 with SMTP id d9443c01a7336-2f71d687d9cmr38024575ad.10.1797869433200;
        Mon, 21 Dec 2026 08:10:33 -0800 (PST)
Received: from dell.vpn.host.chaitin.net (n220246052065.netvigator.com. [220.246.52.65])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f594cb6e6fsm47751665ad.30.2026.12.21.08.10.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:10:32 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: rtw88: pci: free IRQ before tearing down NAPI and MMIO
Date: Tue, 22 Dec 2026 00:10:29 +0800
Message-ID: <20261221161029.557164-1-0xbeac@gmail.com>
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

rtw_pci_remove() frees the PCI IRQ only after calling
rtw_pci_napi_deinit(), rtw_pci_destroy(), and rtw_pci_declaim().
Because the interrupt is registered with IRQF_SHARED and the top-half
handler unconditionally wakes the threaded handler, an interrupt firing
during removal runs rtw_pci_interrupt_threadfn() after BAR2 MMIO has
been unmapped and NAPI/DMA resources have been released:

  BUG: unable to handle page fault
  rtw_pci_read32
  rtw_pci_interrupt_threadfn
  irq_thread_fn
  irq_thread

Move rtw_pci_free_irq() right after rtw_pci_disable_interrupt() and
before rtw_pci_napi_deinit().

Fixes: e3037485c68e ("rtw88: new Realtek 802.11ac driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/net/wireless/realtek/rtw88/pci.c |  2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtw88/pci.c b/drivers/net/wireless/realtek/rtw88/pci.c
--- a/drivers/net/wireless/realtek/rtw88/pci.c
+++ b/drivers/net/wireless/realtek/rtw88/pci.c
@@ -1936,10 +1936,10 @@ void rtw_pci_remove(struct pci_dev *pdev
 
 	rtw_unregister_hw(rtwdev, hw);
 	rtw_pci_disable_interrupt(rtwdev, rtwpci);
+	rtw_pci_free_irq(rtwdev, pdev);
 	rtw_pci_napi_deinit(rtwdev);
 	rtw_pci_destroy(rtwdev, pdev);
 	rtw_pci_declaim(rtwdev, pdev);
-	rtw_pci_free_irq(rtwdev, pdev);
 	rtw_core_deinit(rtwdev);
 	ieee80211_free_hw(hw);
 }
-- 
2.47.3
