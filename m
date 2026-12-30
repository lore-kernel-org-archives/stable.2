Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663121;
	b=KmQUzRCfQXnbX8X/aX4kIcol4fMHyPTf6EQMZ++JBrB3/rQGdmuax882jBWr+OJLbLAW
	 c3YgaaXEv5cvy8DRJl4HV5SSSxU87XqgNRettc3IGdAw6/RcJm8s/7JTGiZiNUcBK7cR1
	 05foRfEViY1mPjMpBRDxklt8rost1E6Deh56ZXY4YWxkghulyDwPV0d1rOWtrlGK+drb1
	 3SzDzMJ6FpGGPlCoKDbdcqon5KU1+NbPm4PyhQFVEqttCWk8JvzyOgWbejri/N9jXtxQS
	 wUETowfKtuQHJGMn6eSDZuM9oOGe/DvaVxF4BMHYumKmxhztrEDmyvCf9d717uGz2wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RVhBCOZSs9TM4vUvt67sigCyBsewE3vVu7Oe3cnmwns=;
	b=zKIo8OtcfrX4RcDU5P5FXG1vKXnhAGo06rqe+67vstN2HjpVB2bpynQa5NdWiY9BmiQk
	 YMAKJWvEY+vbZyy9bOgHHyNDYL+14suvcr98lvys+NW/LhVucZr3BxDfidCCUiJgvGYyZ
	 yscBGYfOXtPyyBzm7R7hgp3CVwAFFQDoUU8A4H8Uxq0Xd4Cq0R5zEqlxFpckcIYVxILux
	 ME5eGpo9ZYqKbvXgDwqvZYAMCJwYfygUn+rQdWDp1Ss+opDKlpp4IwvS9tbwm0Ab4ZrDs
	 NwRMQl6hD/grhvQx1HNCKcvYnKgCtBYMCN+FaMEYX29GYbv1bailkqBms4K50eoLIpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r+BWzySS;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4A3A606A684
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 20:38:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4A3A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r+BWzySS
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f1579078b9so4025222f8f.1
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 12:38:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798663119; x=1799267919; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RVhBCOZSs9TM4vUvt67sigCyBsewE3vVu7Oe3cnmwns=;
        b=r+BWzySSdvpwgGTsgbNbQ3Tknis86+XmrDcbSrfzwEx23fUAILISVhjM6PyYkEVZR/
         yKggZAFduPHcHAgQS011PWpGFY+IvhIwiA3PPZLav+IG9Cr+1DLZP+e0DeW4RQJHM75t
         o9eGNWNwwARUZutTwlTJQkLJ9miff7zhUz4z+eq2u9mDklwFkFRXClVDm5HxrNZ8aJlq
         64x/+/TehTRjLg03PXR+A+yXlZB2/+FTRDnWHBTEpr2HNE0srNiCTcKG5DinHpE9xa47
         QgjRti5QWzwGwi8VudFhJur+WsubKgbUsmtdx4VTjOgcs/UPdiFiD1+vhvWkkOsiBd6N
         AmAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798663119; x=1799267919;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RVhBCOZSs9TM4vUvt67sigCyBsewE3vVu7Oe3cnmwns=;
        b=CAvL+B9lE5TcPXw6uwy0yg1a+uqK6F4vGfjBl/pOjY6EUq8CSgiGTAjp9dmTkRqAuN
         W5ZzhQRU6Bic1PeIr3k/IcO+w6VBySgnOAuG/TxZvPIrOztCZQjF20D+J+f4lbn2XKfq
         8iVnekqg+g8Fg1xswyBj8HZ9prJZwrXgfT2Y1KybG0ty+Kd0DdbawdyFtZXrWoOpDlyT
         hQHPPsEyW1eT3H53P1wKBEvFYf5dj09vnSACGSco5BxEgkbn5RWGc6jQ2Nvuqk3uVIry
         VTixcLDDBMBL+Ed2EUlSQt4CQjGW6rOWehS/7teZuJgBGgIidpPy+RpBAEFprvlcL832
         u1/Q==
X-Forwarded-Encrypted: i=1; AL+hErFx8yqXDF2NWO6UiJCmd6oGmbdFbWbaAW5zWp3K463uXiP8kj4MP90jodSshYppaspZzZNe91w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjgaZa0qg/AoinAu7jYd+u7GwlGPGihXOvv8IvMFrW5uLdNws4
	tCOZPV8dEcNpBKqILTF1V33UzErWtAsbIyvB7MuYcyW7XeW1Oa28IlfZ
X-Gm-Gg: AZFdTZerUPXn80vVZlelDS84ADC6D0NAamLqSlgUCK3wsIJRJcvLIIjP6yQ5tofXie5
	aYabQPIj0mEiyGZgmH+KJ9I0cP3AxqxKRwECduw5m0cugyRs/+S+OtB6U6aMtZONzWzTqXPNGGM
	Cyj2gVmrDKXnbdZ36dXrk8BNIJ7icUoz6+gYRzuNGXYK1dgVpcm4J9m411CIErnr9UGvCKzJwER
	tNAzATv3SQcFu6ppyxwsBsaoWdKIxFVuu4YdJH2JYsYyLlmsPrvqnjnNLmimSM7A5vau2enj061
	VDDTC/UIimUk4NzTxuvopmbGjTYxdkIldzTBFtUquJ+Z+0AmKr2sm42QF7QIhZLXTasJSWK5M0P
	/DEgmtzw/Q7yGLh5nDy/uiMJd29a0Fh0560RGdGrszPR6gdxw3LopvhTchvRl+gPFH3+KpuKQJl
	jSTSBms4zj3hpdJeMpiD4NhtJdFQuxjFYCnR8EdLtL1yXfEam4XwRfvnVk/7i4kxsqRvRYAz5ia
	+g55rVNXE4bwQhGmsRFucmOSejrh0UXKJC2Afus4qy1zUXPI/kxgUNDkb4aezTRGMFgK7FJ0xvG
	uOMTrXdlhSNyiLFhaBpKNNuZ4SMTAeGAMmlW4bfj8r7K0EKyPWtPqDIF6JtjhPcvnJwAfCnKa8m
	mcjgo/kQT9o7NpwBOQX6AgEJcv5fxXvmMcc7aMNWCxXRN1U1kkM1Jhb4FLdZ+9Akgb7h38PxIoX
	R687vljF6s8J+1LrUPMQBW5v++qQt0/tTGGcyWXLsUOlYK8/GWe5cj2z/Snz0YeG4vNU/qUduqn
	FaT5XDvNc5fUQ3vUtH2bBO5
X-Received: by 2002:a05:6000:4a12:b0:4f1:3640:a85b with SMTP id ffacd0b85a97d-4f13640a991mr43672557f8f.39.1798663119025;
        Wed, 30 Dec 2026 12:38:39 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-e431-c441-f47f-61a6.ipv6.o2.cz. [2a00:1028:8388:a84e:e431:c441:f47f:61a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16fd8fdc8sm16187844f8f.12.2026.12.30.12.38.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 12:38:38 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Madalin Bucur <madalin.bucur@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net] net: dpaa: Do not release a channel that was never allocated
Date: Wed, 30 Dec 2026 21:38:18 +0100
Message-ID: <20261230203818.2359-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261230113623.41ef51b4@kernel.org>
References: <20261227201614.42268-1-pepe.schlehofer@gmail.com> <20261230113623.41ef51b4@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello Jakub,

Please excuse the brevity in the commit message.

On Wed, 30 Dec 2026 11:36:23 -0800, Jakub Kicinski wrote:
> You tested this against the model of the HW? Is that what you're saying?

Oh, no, no. I don't have DPAA HW and it was not emulated. I found this
while digging into the fsl-dpaa1-net [1] package in OpenWrt, which is
shipped for the generic armsr target (also runnable in QEMU [2]).

So I tried it in an arm64 QEMU virt machine running Linux 6.18.68, where
unloading fsl_dpa triggers the following kernel panic:

root@OpenWrt:~# rmmod fsl_dpa
[   55.151786] Unable to handle kernel access to user memory outside uaccess routines at virtual address 0000000000000000
[   55.151980] Mem abort info:
[   55.152191]   ESR = 0x0000000096000044
[   55.152339]   EC = 0x25: DABT (current EL), IL = 32 bits
[   55.152580]   SET =
** replaying previous printk message **
[   55.152580]   SET = 0, FnV = 0
[   55.153634]   EA = 0, S1PTW = 0
[   55.153714]   FSC = 0x04: level 0 translation fault
[   55.153794] Data abort info:
[   55.154459]   ISV = 0, ISS = 0x00000044, ISS2 = 0x00000000
[   55.154539]   CM = 0, WnR = 1, TnD = 0, TagAccess = 0
[   55.154594]   GCS = 0, Overlay = 0, DirtyBit = 0, Xs = 0
[   55.154922] user pgtable: 4k pages, 48-bit VAs, pgdp=000000004155b000
[   55.155047] [0000000000000000] pgd=0800000041f28403, p4d=0800000041f28403, pud=0800000041f22403, pmd=0000000000000000
[   55.157245] Internal error: Oops: 0000000096000044 [#1]  SMP
[   55.164689] Modules linked in: pppoe ppp_async nft_flow_offload nft_fib_inet nf_flow_table_inet nf_flow_table pppox ppp_generic nft_reject_ipv6 nft_reject_ipv4 nft_reject_inet nft_reject
[   55.168030]  nls_iso8859_1 nls_cp437 e1000e i2c_mux_pca954x i2c_mux rtc_rx8025 vmxnet3 vfat fat ptp realtek marvell broadcom bcm7xxx bcm_phy_lib aquantia hwmon crc_itu_t pps_core phylink
[   55.181327] CPU: 1 UID: 0 PID: 1747 Comm: rmmod Not tainted 6.18.68 #0 NONE
[   55.182129] Hardware name: QEMU QEMU Virtual Machine, BIOS 2025.02-8+deb13u1 11/08/2025
[   55.184255] pstate: 80400005 (Nzcv daif +PAN -UAO -TCO -DIT -SSBS BTYPE=--)
[   55.184969] pc : __pi_memset_generic+0xc8/0x188
[   55.187484] lr : qman_query_fq_np+0x3c/0x14c
[   55.187913] sp : ffff80008321bcb0
[   55.188228] x29: ffff80008321bcb0 x28: ffff0000010fc000 x27: 0000000000000000
[   55.189100] x26: 0000000000000000 x25: 0000000000000000 x24: 0000000000000000
[   55.189636] x23: 0000000080000000 x22: 0000ffff8fc4b0a0 x21: ffff80008321bd50
[   55.189908] x20: ffff80008321bd20 x19: ffff00001fd30f80 x18: 0000000000000000
[   55.190381] x17: 72643d4d45545359 x16: 000603d23646b4d0 x15: 00000000000002b7
[   55.190887] x14: 0291e6718a3521ce x13: ffff800080d23738 x12: ffff00001fd33240
[   55.191151] x11: 0000000000000001 x10: ffff0000018a30c0 x9 : ffff00001fd33240
[   55.191810] x8 : fffffffffffffff0 x7 : 0000000000000000 x6 : 0000000000000001
[   55.192823] x5 : fffffdffc005daa0 x4 : 0000000000000000 x3 : 0000000000000188
[   55.194949] x2 : 0000000000000000 x1 : 0000000000000000 x0 : 0000000000000000
[   55.197215] Call trace:
[   55.198678]  __pi_memset_generic+0xc8/0x188 (P)
[   55.200965]  qpool_cleanup+0x34/0xe0
[   55.201214]  qman_release_pool+0x18/0x100
[   55.201533]  cleanup_module+0x24/0x5d0 [fsl_dpa]
[   55.202275]  __arm64_sys_delete_module+0x18c/0x290
[   55.203645]  invoke_syscall.constprop.0+0x48/0xc0
[   55.204420]  do_el0_svc+0x3c/0xc0
[   55.204829]  el0_svc+0x40/0x170
[   55.205161]  el0t_64_sync_handler+0xa0/0xe4
[   55.205516]  el0t_64_sync+0x19c/0x1a0
[   55.206614] Code: d503201f d503201f d1004108 d1010042 (a9011d07)
[   55.207621] ---[ end trace 0000000000000000 ]---
[   56.162264] Kernel panic - not syncing: Oops: Fatal exception
[   56.163576] SMP: stopping secondary CPUs
[   56.164804] Kernel Offset: disabled
[   56.165137] CPU features: 0x080000,00007800,40000001,0400421b
[   56.165687] Memory Limit: none
[   57.906162] Rebooting in 3 seconds..

That's how it was tested, for the sake of completeness, and you are
right that I should have made the test scenario more explicit in the
commit message. Mea culpa.

[1] https://github.com/openwrt/openwrt/blob/396cb9911d3bb5602696c0963861c1ebc3672c72/target/linux/armsr/modules.mk#L128
[2] https://github.com/openwrt/openwrt/blob/396cb9911d3bb5602696c0963861c1ebc3672c72/target/linux/armsr/README#L8

Regards,
Josef
