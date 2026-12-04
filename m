Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375603;
	b=igPgyOvi5z9QO0fNHIznNijaizXqMUkSGFqXXHY0MNvTXROqw0Ug59FjrWg/m1uqMPsb
	 f37jjEqsmd2niDyJNneVEMfIDwj/SOwOaBHOLA7R2VnE5in3/h0cW8z59aWifaMpL1ZwP
	 sU2DHwQe9I2/fFbdQMjNxsJAJvzGpCRHHKUk3iiazhgXz/RtVg8gzwOTi1sHk4VwWp21P
	 0xt4EMXxDSClgD88picUkDepshoiRiBiknzbxz+4jVrJjnrk9NwVKPFAO/cQoxKxub8mp
	 gImwpAkYVk7tH0lZmX/MYKjwYoiLwacfVPNRT3a5z3+b9xHesOrRp/X6GQ7yqiqpMXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375603;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u15vkRbaslqjUePDfHvYv1c0A00tMHvco3LCKbqbwTA=;
	b=vDAs3lNvRrsC24Y0DDc+Zy7U/dTeZELwpYF1P5VIukayxfUjGj2TWbV/D6zKg1/vLFdJ
	 1LgHVe4Qvw1DsmXDIuIrNtGEX96aeRQdH46hOP+mOXAKPLeDnjrQseDZjlmITjoFV384r
	 Vv6GZtdYvjIQnUW8YqMk8CPMfVnUlFqZOO52gyyKZpxJGcyGo7F7uT1ar8HWrM3l9Nlgh
	 zVBhnSLBOVzhRZTcOKm8ca6MODfd1m+FsvI1fiVKauaG06MMWKuPASMxRvTH3pG6muptH
	 up1NtCNyVe+zkhhnbi+cWWVUSMkwuC0uG8+4SqzHdolVadpdwxtcY92LJvKb1nO1e8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=OxBZZbZh;
	arc=none smtp.remote-ip=162.62.57.252
Received: from out162-62-57-252.mail.qq.com (out162-62-57-252.mail.qq.com [162.62.57.252])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF3D606A32D
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 09:13:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BF3D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=OxBZZbZh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796375598; bh=u15vkRbaslqjUePDfHvYv1c0A00tMHvco3LCKbqbwTA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OxBZZbZh9f5vTgV35Tq4PH7GXlBAb3u2hBHuf0UsVwHBgZP9Awa6I2Ab3XcDq+yBm
	 b6hxBMQw3Zou/zHCScKwfiL3GwbEY7tGUtHuAJm8taJ77y0A2RmV9OrqNonqFFcAl6
	 OcdAZRb9DGiz9X3OySJy4rQ8c1eSGVAdqhMRmjiM=
Received: from localhost.localdomain ([116.128.244.169])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id 3302723C; Fri, 04 Dec 2026 17:12:48 +0800
X-QQ-mid: xmsmtpt1796375589tojyyrv2c
Message-ID: <tencent_489D5738F7A00121BD68A81804E299C2C205@qq.com>
X-QQ-XMAILINFO: MRMtjO3A6C9X5R4LQ2Ol3H8N0vFzvhtkeD90Zvof1ahh93ssZo0p1QQL5yQMfL
	 JB+hsMPv+b3dqUfVSpJSrIsumU5I2FmZBf7hPtyILnC9pWBOjTFo4UUBEavpcpeGZDBNsEBynmfo
	 0WD9kGBlx8iiUAQcIV0ig18Ua0Eqg0w5mgOdCp5Es8/yatQ9Dv1PwHXXqM2jWtiNnaSnWCXYVBiz
	 th8FNYn1I/LHpQXoFZbmxocUvBwF6mZpG+zT7bTyiOIGCiQC9gUT2VM/CLWP84ayFTGnkX3w12DW
	 9aosjM74JI/xMftUwI/0VyrzOdO83n0+TVvk+MMDjSq83pswutICVH0PbDuH3Jjww+DDtiLDxOdv
	 /arwHhZoM7I9tah5Jcvz7QSr9/+fU51LSyPc1yZxCNoLlEYRljHEoIjLyqgREwdJmVQt568pFXZA
	 oZFX6cxm6ZE6slJeoxVeMG1Q9emNdputgjiKPD5sM8zUYc3NNZvJAvfx7qxqZY2SULGgEq34CJRE
	 Z2RQF8Kt+dquF5S9aYGWzQMDHK8Au5yDlujp1PYM41M4KiIYv2ybnz7i87xxnqau/R/dq0/2m6U7
	 5eJGdRmClfiwNJbHN+YdVT5QA7d1whNVWfFKNPB4m7xL7lYbeLsukDOMgA5gRP4A5et3jD78ncQn
	 FmDTIiNDny8/myynCKuB4do090LXt5ZSKuNFRcvT3/7L1OsB/LrvLRT8hC7yD0w8jiRa97efb3yp
	 2g5LSGh4Ik+T/1vvV5ZLScfPXKSekR/jLB/za7hl1S5WraT5yxtY0Eqz6vSGgyTBIenCe6R/4myv
	 T6hX6Ki2SlwUbb1JTQS1L7kPMgYUCISaI/57ephRUIiYNNxabuZA0K1eB/8xt2+IJmK/mJ4sX37w
	 dP6rN7aW/JVqq9r4DFc9NwakIs+MNPGxIJ/ASHauZ1YK66e/Db6hlULI/r8EAajjsXn4Eb4ecio3
	 VPd4Od5O36L+iK9MS5lJf2Iiq3FtbHLFQJegMZ7IEvf/NHMSUhYCPJzhSRUErK+k3xtVOH5aSlgY
	 tECWVJQg==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Minhang Zhang <sesame_h@qq.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Cornelia Huck <cohuck@redhat.com>,
	Christoffer Dall <christoffer.dall@linaro.org>,
	Dongjiu Geng <gengdongjiu@huawei.com>,
	James Morse <james.morse@arm.com>,
	Ben Horgan <ben.horgan@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	Minhang Zhang <zhangminhang@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] KVM: arm64: Only clamp MTE_frac when the VM has MTE
Date: Fri,  4 Dec 2026 17:12:25 +0800
X-OQ-MSGID: <20261204091225.775137-3-sesame_h@qq.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261204091225.775137-1-sesame_h@qq.com>
References: <20261204091225.775137-1-sesame_h@qq.com>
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

From: Minhang Zhang <zhangminhang@kylinos.cn>

From: Minhang Zhang <zhangminhang@kylinos.cn>

On a host with ID_AA64PFR1_EL1.MTE == 2 and MTE_frac == 0xf,
set_id_aa64pfr1_el1() rewrites a userspace MTE_frac value of 0 to 0xf.
This preserves compatibility with older KVM versions that hid MTE_frac,
without advertising asynchronous tag check faults that the host does
not support.

The rewrite also applies to VMs without MTE. For these VMs,
sanitise_id_aa64pfr1_el1() clears both MTE and MTE_frac, so userspace
reads MTE_frac == 0. Writing that value back changes it to 0xf, which
does not match the sanitised value of this non-writable field.

When restoring the register to a VM whose ID registers have not yet
been finalised, this causes arm64_check_features() to return -E2BIG,
which set_id_reg() translates to -EINVAL for KVM_SET_ONE_REG. This can
prevent userspace from restoring a VM even though MTE is disabled.

Checking the VM's MTE capability alone is insufficient: nested
virtualisation also hides MTE and MTE_frac, even when that capability
is enabled.

Use the MTE field from KVM's sanitised ID register, which includes both
the VM's MTE capability and the nested virtualisation restrictions.
Only apply the compatibility rewrite when that field reports MTE2,
leaving MTE_frac at zero for VMs where KVM hides MTE.

Fixes: fe21ff5d4b46 ("KVM: arm64: Make MTE_frac masking conditional on MTE capability")
Signed-off-by: Minhang Zhang <zhangminhang@kylinos.cn>
Cc: stable@vger.kernel.org
---
 arch/arm64/kvm/sys_regs.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 3eb872c11428..bdb8da50d74f 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -2364,8 +2364,9 @@ static int set_id_aa64pfr1_el1(struct kvm_vcpu *vcpu,
 			       const struct sys_reg_desc *rd, u64 user_val)
 {
 	u64 hw_val = read_sanitised_ftr_reg(SYS_ID_AA64PFR1_EL1);
+	u64 vm_val = kvm_read_sanitised_id_reg(vcpu, rd);
 	u64 mpam_mask = ID_AA64PFR1_EL1_MPAM_frac_MASK;
-	u8 mte = SYS_FIELD_GET(ID_AA64PFR1_EL1, MTE, hw_val);
+	u8 mte = SYS_FIELD_GET(ID_AA64PFR1_EL1, MTE, vm_val);
 	u8 user_mte_frac = SYS_FIELD_GET(ID_AA64PFR1_EL1, MTE_frac, user_val);
 	u8 hw_mte_frac = SYS_FIELD_GET(ID_AA64PFR1_EL1, MTE_frac, hw_val);
 
-- 
2.25.1

