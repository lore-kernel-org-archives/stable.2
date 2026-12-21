Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797820774;
	b=n+wb5xhl9CzzGrU7frzlW70A8BgdzNoviTI9uHS0/HTclsXQ4u/Y/7xoNDmcPmVM08UH
	 WzKTWAr/sErwWr65bEF0x8LfLPaPdGEgHcYgpN29oiB7+SybBgCTFCEgSgrjHnDxWFuOW
	 b8rdFqMVtQx/tx7k1OXU6TIqiLroLz2yu2si9AprL2Dyx9Ldl2Mwlj8GBidz1c+tHY3S6
	 xLS1fYr7BHD98/JWqwNpt5BMOEualSR+aRpQrL1kGcRt/qqyDjBgDh+DMYzNoqO6M+wBx
	 HF79jADoSEHe6qmMVhatoe6F2rnTWU9LWCSYsVBG9rOSQIFouza7v7XI1XalcRPqwFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797820774;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=bm8Cb/Mme6bMiP0yBwzGIau70jvhcy57aRUDbQ4bBBU=;
	b=fL0sJmpz9qcEF8C9M7NiQSEwQRMWu64esedD37kKj24RmQAGJ01c1QXraSFBQ4DCLzaW
	 njxrgvCS5kzFyTiPRy4auDxnqENY6SjhoM6OnDKR9nM8SAnkcfXgy02bRAFvj+OYV/V3X
	 OkguLd2E0bvR/6RvvzevMAPVP2hI0Xtsu1ksYJVs/Tbqq7MX/VwXbQOO6vFc+k4EXvK+T
	 r7Cq+OLdLmePmJr0SMHb7s7yMw1m9Iw83NvR7H3l7KRWuy0h5MvBstDQRgdn7z8W0++Ya
	 qT2/cNV6S9cOxn0HuP6SxpTIFIKpOfu4ClQUCc2mXPqSQgzOCdRl6US0NepyLId26jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22542606A332;
	Mon, 21 Dec 2026 02:39:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22542606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: b76b5bc2fce711f19a56ed5b684f684d-20261221
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:20bb1624-43ed-4a71-ad66-69b747392bed,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:375659cc38ab151c5215b0a955f48452,BulkI
	D:nil,BulkQuantity:0,SF:80|81|82|83|102|865|898,TC:nil,Content:0|15|52|99,
	EDM:-3,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OS
	A:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: b76b5bc2fce711f19a56ed5b684f684d-20261221
X-User: lilinmao@kylinos.cn
Received: from [192.168.1.101] [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <lilinmao@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 46307623; Mon, 21 Dec 2026 10:39:17 +0800
Message-ID: <24a45d2b-36fb-4a74-90b4-e73e558cc456@kylinos.cn>
Date: Mon, 21 Dec 2026 10:39:14 +0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] r8152: RTL8156B never gets carrier after "r8152: Use
 BMSR to detect the link state"
To: Vladimir Timofeenko <vladimir@vtimofeenko.com>,
 Hayes Wang <hayeswang@realtek.com>
Cc: netdev@vger.kernel.org, linux-usb@vger.kernel.org,
 Paolo Abeni <pabeni@redhat.com>, nic_swsd@realtek.com,
 stable@vger.kernel.org, regressions@lists.linux.dev
References: <7069e172-9bbb-4043-9474-fabb27681101@vtimofeenko.com>
From: Linmao Li <lilinmao@kylinos.cn>
In-Reply-To: <7069e172-9bbb-4043-9474-fabb27681101@vtimofeenko.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


在 2026/12/19 4:58, Vladimir Timofeenko 写道:
> Hi,
>
> After the stable backport of commit 85b4bc79dde7 (6.18.y: f8cd83f7b7ea,
> "r8152: Use BMSR to detect the link state"), an RTL8156B 2.5G USB-C
> adapter never reports carrier. The link partner sees the link (port LED
> on the switch is lit), but the interface stays NO-CARRIER and DHCP never
> completes.
>
> Hardware: Framework Laptop 13 (11th gen Intel) with Framework Ethernet
> Expansion Card (2.5G, RTL8156B)
>
>   usb 2-1: New USB device found, idVendor=0bda, idProduct=8156, 
> bcdDevice=31.04
>   usb 2-1: Product: USB 10/100/1G/2.5G LAN
>   on a 2.5G-capable switch port
>
> Good: 6.18.60
> Bad:  6.18.68 (backport landed in 6.18.63; also present in 7.3.4+, not
> tested there)
>
> Reverting only 85b4bc79dde7 on top of 6.18.68 (built as an out-of-tree
> r8152.ko, everything else stock) brings the link back: carrier ~4s after
> link up, 2.5Gbps, DHCP works.
>
> Boot log, bad kernel (same on 5 consecutive boots of 6.18.68, "carrier
> on" never appears):
>
>   r8152-cfgselector 2-1: reset SuperSpeed USB device number 2 using 
> xhci_hcd
>   r8152 2-1:1.0: Direct firmware load for rtl_nic/rtl8156b-2.fw failed 
> with error -2
>   r8152 2-1:1.0: unable to load firmware patch rtl_nic/rtl8156b-2.fw (-2)
>   r8152 2-1:1.0 eth0: v1.12.13
>   r8152 2-1:1.0 phy-lan: renamed from eth0
>   phy-lan: Link UP (systemd-networkd)
>
> Boot log, good kernel (6.18.60, same hardware/cable/port, right after):
>
>   r8152 2-1:1.0: Direct firmware load for rtl_nic/rtl8156b-2.fw failed 
> with error -2
>   r8152 2-1:1.0: unable to load firmware patch rtl_nic/rtl8156b-2.fw (-2)
>   r8152 2-1:1.0 eth0: v1.12.13
>   r8152 2-1:1.0 phy-lan: renamed from eth0
>   phy-lan: Link UP
>   r8152 2-1:1.0 phy-lan: carrier on                 (+3.6s)
>
> On the bad kernel:
>
>   $ ip -br link show phy-lan
>   phy-lan  DOWN  9c:bf:0d:00:51:03 <NO-CARRIER,BROADCAST,MULTICAST,UP>
>
>   $ ethtool phy-lan
>   Speed: 2500Mb/s
>   Auto-negotiation: off
>   Link detected: no
>
>   $ ethtool -i phy-lan
>   driver: r8152
>   version: v1.12.13
>   bus-info: usb-0000:00:0d.0-1
>
> Changing the cable and the switch port didn't help. "ethtool -s phy-lan
> speed 1000 duplex full autoneg on" had no effect, and --set-eee returned
> EINVAL.
>
> On the good kernel, ethtool reports the same Speed: 2500Mb/s, Duplex:
> Half, Auto-negotiation: off, but Link detected: yes.
>
> Note: rtl8156b-2.fw is not installed on this system with either kernel.
> I haven't tested whether the firmware patch changes the BMSR behaviour.
>
> The commit message says it was tested on an RTL8153B only.
>
> #regzbot introduced: 85b4bc79dde7
Hi Vladimir, Sasha, Hayes,

Thanks for the report and for testing the revert, and sorry for the
breakage. I will send a revert of 85b4bc79dde7 to net with Cc: stable,
since restoring the link matters more than the speed reporting it
fixed.

The patch only turns the carrier on when BMSR_LSTATUS is set;
PLA_PHYSTATUS just triggers a recheck. If BMSR keeps reporting link
down on this device, the carrier never comes up, which fits what you
see. Your ethtool output also shows "Auto-negotiation: off" and
"Duplex: Half" even on the good kernel, which come from BMCR, so the
PHY registers may not reflect the link here.

To confirm, could you send the output of "mii-tool -vv phy-lan" with
the cable connected on both the good and bad kernels? If it reports
"No MII transceiver present", please include that output too.

Hayes, is BMSR_LSTATUS reliable on the RTL8156B, at least without the
rtl8156b-2.fw firmware patch?

Thanks,
Linmao
