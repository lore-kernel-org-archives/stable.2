Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209453;
	b=krv1EDN3sJ97j5BlWufNyKw9WTHj+6Fvh+uvSe/0nRzWaF4O70uaB7Igm+VIZwtEU0PN
	 peQPGC8kRIJa3viXhpfj5/CyrGtdj5T5XD1xbD7SWV/o2YvxrXmo7WFfRwKyJgVYl77u1
	 s7D6+jsXaLgFxfanr+hurb5lzi/Z5aPYq3pBdguG2qyCVh3t6lCjaI7E/Xsl8U7mAIy63
	 ydCkfmqqyfaxN4ojAYzNkg+teUVOWzN0bEkKWkm7dAkWfo56lCRgBQ+PppPXFNsDHdau8
	 Ku4BKmwLOl2FblSUTSK3mE6X02aNfeD/Go2GLDl5MyPrvJUr3mDcZoddfRRTOqFen4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209453;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=dDhkE1jVNPkoYnE6QzkAEcKyLrrUTVxoZlSrqKV6Ips=;
	b=FDt57RFAOoc3HKC4+GmLeQUJoMhWZHaGVSAh521ru6g3Bf2uakR0CeE2a851L0jN7qGG
	 klROa5ZDcJ1urqewnYs8nwRc5oX+PoP6fi9ZA5rR2U1qUgh922iC78JnG5uuqKIJLv7B2
	 GYyAgMXt7aBpQNn1AVhb7ywbdR7qxnyyVPKJrTQNlaiyP/z8KvK733bNB/DegSaW3+UJ8
	 QL/Bpon8uAT/RZt0D09dsIxxppdkYmMSPQ+N8VUxwzvSWDF7DV6hCuQ4r0pJ3uN0M3tgT
	 qB2qNLo2alnilsRLhYJI0G4IY36slMhKh28dLcEXmHlt/hVgELaZ8E8XV1Yo/ZFM/5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dc+fO2o8;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4C2F606A33E;
	Wed,  2 Dec 2026 11:04:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4C2F606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dc+fO2o8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=dD
	hkE1jVNPkoYnE6QzkAEcKyLrrUTVxoZlSrqKV6Ips=; b=dc+fO2o8pqc4CrG/6O
	PiTqT0MSSVrN9Ax1Hr3evpVsh/QQCJvq+oTS578nUL9/Zg0GnnzFSP4hlDjt4VVw
	CzyLQTG1OzeyyKy19v/nJALiujXqNWvOrIMof5YAYIVjIAqH9Agh1iHhY5QIOuD5
	aizihvJ7TY4kYHbsaTHYUhX34=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3D8MV+w9rO2YLMw--.21708S2;
	Wed, 02 Dec 2026 19:03:49 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Khalil Blaiech <kblaiech@nvidia.com>,
	Asmaa Mnebhi <asmaa@nvidia.com>,
	Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] i2c: mlxbf: return error code from mlxbf_i2c_reg_slave()
Date: Wed,  2 Dec 2026 19:03:48 +0800
Message-ID: <20261202110348.1641432-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wD3D8MV+w9rO2YLMw--.21708S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tw1rAr15KFWxuw1DAry8Grg_yoW8JFW5pr
	47Krn0kF1YvFW0vFsrXFyfZFya9a17WFW8KryUG3W3ZF4DX3yjyr40qFZ09Fn5tryrCr43
	t3yDtFyDuF4UAF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jK-ewUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7hWi8msP+xUZHwAA3n

In mlxbf_i2c_reg_slave(), if mlxbf_i2c_slave_enable() fails (for example,
returning -EBUSY when all hardware slave address slots are in use), the
driver logs an error message but still returns 0. As a result,
i2c_slave_register() believes registration succeeded and leaves
client->slave_cb installed for a slave that was never enabled in hardware.

Return ret from mlxbf_i2c_reg_slave(), matching mlxbf_i2c_unreg_slave().

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: bdc4af281b70 ("i2c: mlxbf: add multi slave functionality")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/i2c/busses/i2c-mlxbf.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-mlxbf.c b/drivers/i2c/busses/i2c-mlxbf.c
index 432d9588f..8357c5431 100644
--- a/drivers/i2c/busses/i2c-mlxbf.c
+++ b/drivers/i2c/busses/i2c-mlxbf.c
@@ -2126,7 +2126,7 @@ static int mlxbf_i2c_reg_slave(struct i2c_client *slave)
 	if (ret)
 		dev_err(dev, "Surpassed max number of registered slaves allowed\n");
 
-	return 0;
+	return ret;
 }
 
 static int mlxbf_i2c_unreg_slave(struct i2c_client *slave)

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

