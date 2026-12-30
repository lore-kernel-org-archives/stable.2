Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798614094;
	b=hUkaarsEuoLF7qv/oagg33iIMkuIRdyWxwGil/jx1wVCGcC6g1o9Efc+Yugww57hbq62
	 2dRJhqZ4e5MFx7ms1ueGh8L26C/GlPKRs0tBrsBdih58hLYV66Ms78RIeZRKj1638wFf+
	 zZAuOHfTiP9CmLI7G1vHIG5bXUiY3apiEXsPPL9AEMFEKe8tQTs7MxyaCO4bjcY0PpJlX
	 KYRJVWgfIRrlUgo1WFEBvEPGQpKEGalw92/VE7HTnVbrTHPFQjF3c1Ab1eUTxQyfrqLV2
	 6A9hzbPvRO0AYcJMfkb5hQzE7D1WWI+EMV+9wwAnMkK6ZEmlanC9V7evFHyTF0DTWQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798614094;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=ZWMwfZUBHxq5yzCdnvjMgJ0T3Rx7NnQbqiHw9o/9WW4=;
	b=DjGAA0KY4Lt99qfOp+4H4CYm5aAf7Edn6MJ/G9ZG7AWArGH1xkoIw7hdJjtx3b8abUO4
	 8zvjfG9aFcKE8kPvYZTzut5eRwSk++mphU45b/ER/w+nzhCSxm8cqysNPa0j3/WGeEKR5
	 JkJQHV/VKE8BbDQyFchGh4koIqd1k5bNsIaURwfEQJZUP/z5umheFoRhF0rl5WDi7fTcF
	 +TiF4zA3znKvUV7wLPYe3VHNqfXDsJQ4DWM7pD2feAt+etUbN4NaVEnwng2/A1YQ55HOU
	 jyO/U86/7nVw1oRP9LItXj/dBQaja2+jnXngglrjUVI2K7vfc0Lj/ESSnN8SVrk+YnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=G788BNO5;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21F2D606A31F;
	Wed, 30 Dec 2026 07:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21F2D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=G788BNO5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ZW
	MwfZUBHxq5yzCdnvjMgJ0T3Rx7NnQbqiHw9o/9WW4=; b=G788BNO5w8S/yhejnH
	2Mc2L4+6e1/fstQ464GwvVIAF78Oulqb/NPG/SlEIWvk7Jb854ZE+2QieUjQw8HV
	WXmPOGlZe0hy6gcTNZ0XDLpre0G3KYAoRuCDKRen4rwtUx+RrF0P+c+TTsBB+VM3
	bRwq3Y9tvbEKhUFSCY3OYHGU4=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDXn0olrDRrazfdOw--.56215S2;
	Wed, 30 Dec 2026 15:00:54 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ASoC: topology: validate standard kcontrol ops against header type
Date: Wed, 30 Dec 2026 15:00:53 +0800
Message-ID: <20261230070053.2570788-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:PigvCgDXn0olrDRrazfdOw--.56215S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZF15Ar13JF1kZFy8Jr4fZrb_yoW5Kw4UpF
	y0v3y3KF4UXr43ZanIkFy8uF1a9as3Cr9rGFZI93sIvFsFq348WFsrGw15KF13GryY9r97
	XFWkXr4rGF4qy37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jTXdbUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7gYcbGs0rCbZmgAA3O

Commit 758beab02529 ("ASoC: topology: Create kcontrols based on their
type") dispatches kcontrol allocation on hdr->type.
soc_tplg_kcontrol_bind_io() and driver control_load callbacks still pick
handlers from hdr->ops without checking that standard ops match
hdr->type.

A malformed topology file can pair SND_SOC_TPLG_TYPE_MIXER with
SND_SOC_TPLG_CTL_BYTES and TLV flags. soc_tplg_kcontrol_bind_io() then
casts struct soc_mixer_control to struct soc_bytes_ext and maps hdr to
struct snd_soc_tplg_bytes_control via container_of(). When the component
provides matching bytes_ext_ops (as in SOF), registration corrupts
overlapping fields and TLV ioctls crash or call an invalid pointer.

The reverse mismatch pairs SND_SOC_TPLG_TYPE_BYTES with mixer or enum
ops. That binds handlers expecting a larger struct onto
struct soc_bytes_ext. On SOF, sof_control_load() writes dobj->private
past the end of struct soc_bytes_ext.

Validate standard SND_SOC_TPLG_CTL_* and SND_SOC_TPLG_DAPM_CTL_* info,
get, and put op IDs against hdr->type in soc_tplg_kcontrol_bind_io().
Vendor-specific op IDs stay allowed.

Found by LLM-assisted static analysis. Tested in x86_64 QEMU (KASAN and
lockdep) with soc-topology-test KUnit (11/11 pass). A malformed
TYPE_BYTES/CTL_VOLSW blob was accepted before this change and rejected
with -EINVAL after; valid mixer and TLV bytes controls still pass.

Fixes: 758beab02529 ("ASoC: topology: Create kcontrols based on their type")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 sound/soc/soc-topology.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/sound/soc/soc-topology.c b/sound/soc/soc-topology.c
index 4024a3899e0b..377d515b5c28 100644
--- a/sound/soc/soc-topology.c
+++ b/sound/soc/soc-topology.c
@@ -149,6 +149,30 @@ static const struct snd_soc_tplg_kcontrol_ops io_ops[] = {
 		snd_soc_dapm_put_pin_switch, snd_soc_dapm_info_pin_switch},
 };
 
+static bool soc_tplg_kcontrol_op_valid(u32 type, u32 op_id)
+{
+	switch (op_id) {
+	case SND_SOC_TPLG_CTL_VOLSW:
+	case SND_SOC_TPLG_CTL_VOLSW_SX:
+	case SND_SOC_TPLG_CTL_VOLSW_XR_SX:
+	case SND_SOC_TPLG_CTL_RANGE:
+	case SND_SOC_TPLG_CTL_STROBE:
+	case SND_SOC_TPLG_DAPM_CTL_VOLSW:
+	case SND_SOC_TPLG_DAPM_CTL_PIN:
+		return type == SND_SOC_TPLG_TYPE_MIXER;
+	case SND_SOC_TPLG_CTL_ENUM:
+	case SND_SOC_TPLG_CTL_ENUM_VALUE:
+	case SND_SOC_TPLG_DAPM_CTL_ENUM_DOUBLE:
+	case SND_SOC_TPLG_DAPM_CTL_ENUM_VIRT:
+	case SND_SOC_TPLG_DAPM_CTL_ENUM_VALUE:
+		return type == SND_SOC_TPLG_TYPE_ENUM;
+	case SND_SOC_TPLG_CTL_BYTES:
+		return type == SND_SOC_TPLG_TYPE_BYTES;
+	default:
+		return true;
+	}
+}
+
 struct soc_tplg_map {
 	int uid;
 	int kid;
@@ -466,8 +490,14 @@ static int soc_tplg_kcontrol_bind_io(struct snd_soc_tplg_ctl_hdr *hdr,
 {
 	const struct snd_soc_tplg_kcontrol_ops *ops;
 	const struct snd_soc_tplg_bytes_ext_ops *ext_ops;
+	u32 type = le32_to_cpu(hdr->type);
 	int num_ops, i;
 
+	if (!soc_tplg_kcontrol_op_valid(type, le32_to_cpu(hdr->ops.info)) ||
+	    !soc_tplg_kcontrol_op_valid(type, le32_to_cpu(hdr->ops.get)) ||
+	    !soc_tplg_kcontrol_op_valid(type, le32_to_cpu(hdr->ops.put)))
+		return -EINVAL;
+
 	if (le32_to_cpu(hdr->ops.info) == SND_SOC_TPLG_CTL_BYTES
 		&& k->iface & SNDRV_CTL_ELEM_IFACE_MIXER
 		&& (k->access & SNDRV_CTL_ELEM_ACCESS_TLV_READ

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.54.0 (Apple Git-157)

