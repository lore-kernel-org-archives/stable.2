Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796779138;
	b=Yd6Jw9d5D3yo6ilwOOqZxZ6QH1oy6+okFqJk/WRKzbQ9Z895QUFMziDdKBrMtvV198rg
	 C3mt0UANOwRANlQNiS3q1yC2yAg8AVwzgBKlLoZ/RGAKOod/Ax0v47qQ7six8V/+kHMfV
	 UeZ7iZPkB9JUqsLFKAUCyJJnon/sykZmp/Tn8h3sW/8nnsx/G2sytJUDlN0kfs5RVPHSm
	 i/Ll7zOjrD67iTSFYeE9JUy48KEsXU+gn+sUT61FVIWeT8N2PHUW9mLUaIzbIql17J1o9
	 +rlLU/gbsJ3NDNggZ7PH8g+2p5EpYpJ/DidSKXFxBtj31QpvGX6Ud5dct+CpGVC+zSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796779138;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=eySsKj8pdCdavLftxXHqm1s5beT+hSdOcz2SdE1Fw+M=;
	b=LbJ8XOdClinRi0Yc7vYml3EVAtqIAXuNIfBWbP+OxsXiT/+tT4sx/BriqzFncI9HCVS1
	 WhEtCVjf/zvme0tri40LG/C0gO6EgzZ/Kyq0Iuz7USH1LlX/qNgf69QnumUy6BpNer/dH
	 DLEBtb9/2LGIoEHD2r9jw29hyT8/RmI/NZBNtL2mg3RZCVtkn6CHWSjo1rHZQ/V8tIJLf
	 vkN0mbqAwIiy5ZD6xuLmfg3FApdkoeaXRb2LjGoo+/Dnn/Ibjs14jH7Iugu3vxEOvfjvT
	 uYYPVKspbH1iCwFgcgWlANrt+mPhFYmox3aXSD78Q785rvUbdwZ763ftXyDspYUZy7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=NJcfTJxS;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05C08606A32D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 01:18:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05C08606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=NJcfTJxS
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id D88C23F16D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 01:18:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796779128;
	bh=eySsKj8pdCdavLftxXHqm1s5beT+hSdOcz2SdE1Fw+M=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
	b=NJcfTJxSpSe4QQSrjaB0h8fZdNS6QH3W5b88fWDcuta6H1nJPHAZtWE5gBe1usuCy
	 5dJAf4vAgDyhfupussJnhAhH2A394w2Yl6G5EqfVkuPM73P4JXcIJ0vNfmRI6PWTvj
	 T3dNJgb0KORpccFLTGjiTwvnlnIdo9Ihhjec9g39IP88++uAGhUcKvcTl4ZFmVk2lG
	 GTpjBwH7vIsIAGZadx1F0sDMdmfPqHne8M7wW8l5Dp2CEtTNEqswuU1qASdtsCnB88
	 bW0Uvmvcnc8vkvvtbFsWgVkbB4Uvvx44fma/Sg/pOGB48q9ENzNIcedTPtGzRFuFdY
	 y1SFQYe+YdjC28SaVZgdklyJYBQQucszBzhipIg/8hLVF0FH75rmWeGver5CVyBYSA
	 PPu+RWrhbi52QRzBhK4k/Y3XepVa5UYiiflViL01M3hZS09dpgf2r1NwoXQ+rIGhnf
	 4oSStJV2V5KS78dgzJsHd6Sqp/kxwY/LNPihBzg4TjiJTky2EEvDdQjrEekdgdtmtN
	 +vtcu663T8fd8EARQ3P27INdGeOO02TwHxGO3PTR3g/VjPe3f5Sb5nKtaepWLPqadc
	 IEaZTbexXNzr4e0zZPg0FRmmM6zP9BOZLOKpkpq5rslBmxlkmpp+0ljiuODgbkFOVC
	 ERC/KdFWl9pJqsqL3LAVZ7/M=
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8ad6daa61b0so66423b3a.3
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 17:18:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796779127; x=1797383927;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eySsKj8pdCdavLftxXHqm1s5beT+hSdOcz2SdE1Fw+M=;
        b=OUm8UcYaeSHd0MnTjGhHxwL6ROjZiU9uxyU13uvyTDttLJB/9kU5YeaKDqKJB8p7CW
         NtwCpufrCAg3UGdPIM//t6V/kyKXLhB5ZI726xfkt8Op3drvm3tWvpATJr0y7CafUoyO
         kxJmIkm0xkMm7laFdWhZ6Oz09gAKKnW2VFad2srsB81+naz0nIoV5YAYxNJfEFnnmKcN
         EEBzdm7VJX5G4ZYc7gr9cpfI3bS3+Ilk+Y58jLVy8CdVWQaXYUJBxIsbNv5Znvyb7Ohz
         vTMA3tn28Gg7uboBo0/dMHjtaOArG6z8XHMkklod2RGStj8BqHEy1/owXVLTg0qvf0sV
         YsjA==
X-Forwarded-Encrypted: i=1; AL+hErGMc488KsBf7W2I1H3/soR7Us6S2xzfb+XhWi3sLMqmpgbNrnlPWduoiUlK3t2sjAVI4IozJQY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZGBVK3BSO7L1uruYMqVvfwkWe1Ubho9HqwS+tVj74SCmMztnM
	6UBQ6PwhMU9TJEND10btQuep/PhJ+EWcNSEVl5W2q6i5RG39UPl2kkjYr+fH4+bhFwmH+32REA9
	PrVW8yp1ZXgkhEEeyp0oleldvv7Y/0ZwFHeTKh/dtjyley4WfIcvrglC9Izd2iskTqKGxXU0oNQ
	==
X-Gm-Gg: AZFdTZfu2HW2pys6DykT+PPu3MM8IzXpKH9yLGycPMAHM7FPzJfCLYBPm4agT/e7FAM
	4v3Dx/XnjoQaznukQwwfgjS9c9dguhsOXjK1Y8Jdf4tMwvvwLrpvnLPiopfYfcg/Ktv9I3L+wgP
	U/OMR+VPVoXEXfkJ7tt0DB9sBALMNbGfu2hzsLWWsoMetavwavyFXiiebDRWCWwwZ1//HLZKfF5
	A48LM5OMsOpE95n4ey/Q0bcFT07GQ5ASCaGEkSSyN0yjGOf4/M7IDpQU3oCWAU1T0mlfq9zYJKU
	9UDG/cROiIdTDanFvJCKHZdshgWcJ6lSNwsmKEZ9YRZVo8GQTpr3IzJdPMT3JBzZFNNOjG66qdZ
	shDNc1HHv+bkoP2mkGuHHfKe0xtXMDhlu1JYexA5qPTrpJF6v+/5M9NkGXKgE1twewhaLcywrKu
	aEAf3Qq5juSwj8KVFnyMyDFCp+QF+NNEHzveVZ59RnooAD3GEKefFXUZWt5+thIXm+wK0U6l8Ps
	kboEgAG/rJOw5vAetJ3p9Okf60f7tY0SXbavTXHFYAnVBJ6wuf4H8LCq1E6lf+UY+RF7VOKfj8V
	UZNHNOZIQQWasXQU
X-Received: by 2002:a17:903:26c5:b0:2ef:c13f:5e78 with SMTP id d9443c01a7336-2f42c7307d2mr17681375ad.4.1796779126862;
        Tue, 08 Dec 2026 17:18:46 -0800 (PST)
X-Received: by 2002:a17:903:26c5:b0:2ef:c13f:5e78 with SMTP id d9443c01a7336-2f42c7307d2mr17681045ad.4.1796779126501;
        Tue, 08 Dec 2026 17:18:46 -0800 (PST)
Received: from localhost.localdomain (2001-b011-2008-63d2-409e-34fe-2919-cea1.dynamic-ip6.hinet.net. [2001:b011:2008:63d2:409e:34fe:2919:cea1])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17471ea7csm376043a12.18.2026.12.08.17.18.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:18:46 -0800 (PST)
From: ChunAn Wu <an.wu@canonical.com>
To: pmenzel@molgen.mpg.de,
	anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH iwl-net v2] e1000e: add Dell Pro 14 systems to disable K1 list
Date: Wed,  9 Dec 2026 09:18:31 +0800
Message-Id: <20261209011831.445883-1-an.wu@canonical.com>
X-Mailer: git-send-email 2.34.1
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

On the Dell Pro 5 14 P514270 (Nova Lake, I219-LM [8086:57b9], BIOS
0.1.23, kernel 7.3.0-9004-oem), the onboard Ethernet port does not get
an IPv4 address by DHCP when the cable is plugged in after the system
has booted. With the cable connected before boot, the port works. The
vendor reports this on every attempt.

K1 was re-enabled by default for Meteor Lake and newer by
commit 578294b8b60d ("e1000e: Reconfigure PLL clock gate timeout and re-enable K1 on Meteor Lake"),
which applies to this device. Disabling K1 at runtime with
"ethtool --set-priv-flags <if> disable-k1 on" makes the port get a DHCP
lease after hot-plug. A kernel with this patch, which disables K1 on
this system by default, was verified on a Dell Pro 5 14 P514270.

Default (K1 enabled), cable plugged in after boot:

  $ ethtool --show-priv-flags enp0s31f6
  Private flags for enp0s31f6:
  s0ix-enabled: on
  disable-k1  : off

  DHCP: no lease

With this patch (K1 disabled), cable plugged in after boot:

  $ ethtool --show-priv-flags enp0s31f6
  Private flags for enp0s31f6:
  s0ix-enabled: on
  disable-k1  : on

  DHCP: lease obtained

The dmesg messages "NIC Link is Up 1000 Mbps Half Duplex", followed by
"NIC Link is Down" and "NIC Link is Up 1000 Mbps Full Duplex", are also
seen at boot with K1 disabled, so they are not related to this failure.

The vendor's bug report lists the Dell Pro 7 14 2-in-1 P704270 and the
Dell Pro Precision 5 14S PW514270 as affected by the same problem, on
the same Nova Lake platform. Those two systems were not tested with
this patch.

Power consumption on a Dell Pro 5 14 P514270 with and without this
patch, as reported by the vendor's lab (1 minute average; the lab did
not state the unit):

                  K1 enabled   K1 disabled
  Short idle        5.5832       5.5269
  Long idle         1.2573       1.3306
  S3                1.2120       1.0093

Long idle is about 5.8% higher with K1 disabled, while short idle and
S3 are lower.

Add the three systems to disable_k1_list, in the same way as
commit 1d6500523b8d ("e1000e: add system to disable K1 list") did for
other affected systems.

Fixes: 578294b8b60d ("e1000e: Reconfigure PLL clock gate timeout and re-enable K1 on Meteor Lake")
Cc: stable@vger.kernel.org
Signed-off-by: ChunAn Wu <an.wu@canonical.com>
---
v1 -> v2:
 - Describe the change, K1, and the BIOS version (Paul Menzel).
 - Add the power consumption data.
 - Explain which systems were tested and which were only reported.
 - Add Fixes: and Cc: stable tags.
 - Show K1 on/off results, and note that the half/full duplex link
   messages are unrelated.

v1: https://lore.kernel.org/netdev/20261202021543.119996-1-an.wu@canonical.com/

 drivers/net/ethernet/intel/e1000e/netdev.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
index 6f85dab5c55c..7d50cbe5f249 100644
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -67,6 +67,27 @@ static const struct dmi_system_id disable_k1_list[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 16 Plus PB16250"),
 		},
 	},
+	{
+		.ident = "Dell Pro 5 14 P514270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 14 P514270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 7 14 2-in-1 P704270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 7 14 2-in-1 P704270"),
+		},
+	},
+	{
+		.ident = "Dell Pro Precision 5 14S PW514270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro Precision 5 14S PW514270"),
+		},
+	},
 	{
 		.ident = "Lenovo ThinkPad P14s Gen 5",
 		.matches = {
-- 
2.34.1

