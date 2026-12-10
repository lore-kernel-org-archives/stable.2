Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931985;
	b=YJylvHS0WJ9lfQ0FyliO6RG8ZPRBJi1kLdgfT75lPsxP9CKNfISQBbMXwRVdXHJQ8ILz
	 KUstoLh6uCYK9JR79eXYZo3VRJeHDCkDGhXUiOQW8PRIpZQuA2M+TZ4nl2PofFCWTAgXO
	 PV+m9kkP8Kd/fUfJg4a/CRX5Y1RPxF7q037GVjHVTXL/elq5QLYIqmwaGjSogxOWC/5B3
	 +IOAs05FQBuleHjZsJYhYpp94Rl4S4LMETjQixGhhlwGZ7T+DLlfp88ojT8prsiUeLq90
	 Z7eNko0sInBVNVnKhrVoDQuh2eWnrgM1XJeQMGqd0+/9IFxiPkZ3nv34PGoeZfWU5ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BfnqKW9GsztlPbowniPuRJ+zgF3gd5VQ0J1fmiDAJu0=;
	b=Q460SQbYURNfK/d7mItndLTYOe81np7qRgf2gAcNp+P8v6TRYgBwchpqpjxq7RWgf+mi
	 DPxPqMxiZwNwX8817rP56qEhz9mn19R1Y5LClyN0S4eu+0aPExQWlcUMitQ1cPdG8Wjff
	 /Y18phNHRPo4+OnaXiUfoe4nbl44NVqKa1bJLAcGBO3VHgTMhMjS44m0wa+bKbHQIduGk
	 iFMHRN/gHaPDcIiLdJ9ngWjwrYQU340aRVS6OlGRClqVJiG00IXzJ/A6b0lvDpnMsr2uI
	 WZ1LhdVXzUEdsJ9rLgkOAQgyq7ILGZclw/C7Uqb56ISWNvnmLIoVDb5I7WmjiaWRbxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFxEJGCf;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F2A4606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 19:46:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F2A4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFxEJGCf
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso84333f8f.3
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 11:46:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796931984; x=1797536784; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BfnqKW9GsztlPbowniPuRJ+zgF3gd5VQ0J1fmiDAJu0=;
        b=KFxEJGCfJl7nJbskXvs+YF+dlkGDbAYbF/AYWsqouir3ORjdCRMfFoUmmSAH6ugBdE
         IYKWCK/NYm6paASYfc4/q2Z3IEZTbBGv760WIkELUXJ0avHuKMST+QTKk31bkX27Emc3
         ypZz+gzYlF/DFxGJ/7xQg8PzGHIVARK1pNv72++b21fizOH1lKUepkvLxkYGxwsd77Xa
         IBTt1wlKSyZDDLHmXlwpkO7ACy7reLDj6gsbs9SPGiautxeAIW1TZnLA0Sin0o4XH4FK
         NrG6WmjR4wjzNmLsg30zXkIZxr4ZCIAqYfvtO1TcUka3bX0c6SN+8zVGaf4co6CiNJr4
         HheQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931984; x=1797536784;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BfnqKW9GsztlPbowniPuRJ+zgF3gd5VQ0J1fmiDAJu0=;
        b=Ed7Kz7UhQEDRcOapQG9x+lDHwS0Ep5WHdbhYtHIl1lpt5mGcOJdeEVS7DHE6IXzVzo
         Gr2p6bm1QlKWcWHIOLyflpCaxM2DQGfqoNSzMbhRlJ++xQTKiAik8g7QmBe4xKCNPi9n
         wFP2v4xRRJWP+QUH3piBNmCfuERBCYO9cPt2bcUvYMebvh6NuRDEDXz8iZO2ULHbeFuK
         gHdCOrHVeLsSz1KBY5wqdPHnym0Djdgdbfu2Kc4Z3VQkTGU+rlMHALltGn+gAnZMX3kX
         qmEKUmp0A5fH8A/62scUNwjjeKMtyWC7TLMBG5WRTiG8/g5/eaaukOTQCA2IDxiINnDe
         qGIA==
X-Forwarded-Encrypted: i=1; AL+hErGjfmqyYR+abNXP7ZJBRylcSBcu0MFAAThxMommqkrImsNzrX5l8AMtmRrWvepdiV66TSB0ABU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpqN+8Jl9Coe9HVG6u/k9/r2Cv/B1eQmoE4i1MvyoLjJKKI/HE
	YCc01jXT7TtquQR3ly1s4V7NRZbMTpVE+HkFoYGY7It40HYf5z9B7BW1
X-Gm-Gg: AZFdTZcMIwZ5jJP0ciyOJFNXDxfFsUeHHgaFvEAqp3TBS0SkMinNsGm2L6jU8GE0xPa
	qAcbFT1GowV52bEi+wtLwn1malieRGxdjv7tfC1TtXcES4OXESKhd3C7beAWAus6trbDN03np6t
	nYyj5X+mcbJXgsOnGOFi0CjFiurv58aPeZ2tCuuv3e7+YlNskXEF45H0IL1wADk+YToHwz/y+zt
	iA0CrsCBe77l36TurdO3QwXR6sz4zXL5Wiq06Skftipy8VISCe+GNUPBFGbkL+yz+3Hu58FF/73
	25hJvuWwjW0mMTXePqRb3ByZ0/wQeNdmDr7cVw9d+7hikEpOdm2+5eCj9d4ukU+6KmSipeA+wVV
	otkphqQ/UEB9QFZHZQ8XwCmp6Pv3j2N2ytpZamcQ8IoBeYDCiiB2HnquuhBHdctDx2woqkpcxuy
	o2gwcrQ1J5RVQTJgAuYZzQex3TcY8LijM/WH365GKFFNxvr8atfvb0YHFOoo7BKrRU6NDRl0fJI
	nHrCud0vNxtdTrN0T4b60rs1EtqgfDcHtlU3OpbufDkRpPXFRFvvhkWHRMr5Td1JBvMA/CUpvnR
	VzVfvayoqQxbwpEwFDYvmCeEmKo6y/Oh+IE2AKehDQ==
X-Received: by 2002:adf:e985:0:b0:4c4:64b0:9378 with SMTP id ffacd0b85a97d-4e33fdaff4dmr337868f8f.56.1796931983720;
        Thu, 10 Dec 2026 11:46:23 -0800 (PST)
Received: from foxbook (bfk173.neoplus.adsl.tpnet.pl. [83.28.48.173])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342814ff1sm374194f8f.42.2026.12.10.11.46.22
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Thu, 10 Dec 2026 11:46:23 -0800 (PST)
Date: Thu, 10 Dec 2026 20:46:23 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Philipp Plocke <philipp.plocke@delta4.net>
Cc: mathias.nyman@intel.com, gregkh@linuxfoundation.org,
 linux-usb@vger.kernel.org, rishabh.jain1198@gmail.com, superm1@kernel.org,
 regressions@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne
 since "usb: pci-quirks: always assert xHCI OS ownership"
Message-ID: <20261210204623.0092a2a2.michal.pecio@gmail.com>
In-Reply-To: <323f7fe3-6fbf-45ed-8665-313753e45dd6@delta4.net>
References: <323f7fe3-6fbf-45ed-8665-313753e45dd6@delta4.net>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

Hi,

On Wed, 9 Dec 2026 21:39:43 +0100, Philipp Plocke wrote:
> Hi,
> 
> since commit 555040535119 ("usb: pci-quirks: always assert xHCI OS
> 
> ownership", v7.4-rc4, backported to the stable trees, e.g. 6.12.120
> 
> as 1ea683080998), "poweroff" on an AMD B550/Cezanne machine no longer
> 
> powers off: after the shutdown completes, the machine resets and
> 
> boots again, without any wake event.

Not sure what you mean by this, the whole thing looks like potentially
a spurious wakeup problem, doesn't it?

> Hardware:
> 
> - Board: ASUS TUF GAMING B550-PLUS Rev X.0x, no BMC
> 
> - BIOS: American Megatrends Inc. (AMI), version 3621, 01/13/2025
> 
> - CPU: AMD Ryzen 7 5700G (Cezanne, 8C/16T)
> 
> - xHCI controllers: PCI 01:00.0 [1022:43ee], 06:00.3 and 06:00.4
> 
> [1022:1639]
> 
> Results (headless KVM host, all guests stopped; self-built kernels
> 
> use the Debian 6.12.121 config with olddefconfig):
> 
> - v6.12.119: powers off cleanly, host stays off
> 
> - v6.12.120: resets instead of powering off, boots again
> 
> - v6.12.120 with 1ea683080998 reverted: clean power-off, 2/2 runs
> 
> - v7.4-rc6 (mainline, self-built): affected, resets
> 
> - unbinding all three xHCI controllers from xhci_hcd via sysfs
> 
> before "poweroff": clean power-off, host stays off

Isn't it enough to unbind only some (or one) of them?
Isn't it enough to disable wakeup on the affected controller(s)?

  echo disabled > /sys/bus/pci/devices/0000:xx:00.0/power/wakeup

Or do they actually need to be halted to trigger this bug?

Also, if reverting 555040535119 or its backports helps, I suppose we
could try clearing the OS_OWNED bit in xhci_shutdown() - see below. 

Regards,
Michal

---

diff --git a/drivers/usb/host/xhci.c b/drivers/usb/host/xhci.c
index 2bc9f71effb6..19531c2c4bd6 100644
--- a/drivers/usb/host/xhci.c
+++ b/drivers/usb/host/xhci.c
@@ -749,6 +749,8 @@ EXPORT_SYMBOL_GPL(xhci_stop);
 void xhci_shutdown(struct usb_hcd *hcd)
 {
 	struct xhci_hcd *xhci = hcd_to_xhci(hcd);
+	void __iomem *base = &xhci->cap_regs->hc_capbase;
+	int ext_cap_offset;
 
 	if (xhci->quirks & XHCI_SPURIOUS_REBOOT)
 		usb_disable_xhci_ports(to_pci_dev(hcd->self.sysdev));
@@ -777,6 +779,17 @@ void xhci_shutdown(struct usb_hcd *hcd)
 
 	spin_unlock_irq(&xhci->lock);
 
+	ext_cap_offset = xhci_find_next_ext_cap(base, 0, XHCI_EXT_CAPS_LEGACY);
+	if (ext_cap_offset) {
+		int val;
+
+		val = readl(base + ext_cap_offset);
+		xhci_info(xhci, "USBLEGSUP %08x\n", val);
+		writel(val & ~XHCI_HC_OS_OWNED, base + ext_cap_offset);
+		val = readl(base + ext_cap_offset);
+		xhci_info(xhci, "USBLEGSUP %08x\n", val);
+	}
+
 	xhci_dbg_trace(xhci, trace_xhci_dbg_init,
 			"xhci_shutdown completed - status = %x",
 			readl(&xhci->op_regs->status));
