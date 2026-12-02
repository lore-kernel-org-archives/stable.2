Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221872;
	b=fb1K0kN5sTx/4VyZ6GHSRsvUu+eO5B4Gps+RYzwIhIYOfbzN/BaNs4azVekJ39pwQ8M/
	 HB6Cst7t4Xq6ETekxLuiEly0sc8dDiDeNuu1Jz8dbd6xhj5zhNVo3CdIcGsIp90kygaLv
	 UIFujHSskqsGP3qkE3UM3Z0IFSQOjO8pTCCmRgt1L82tucxiRb66tDigP4iL4ypwkdS3J
	 L08Hjg4WTi0mkFcSqQFqynuIllFKVWw44bTyCICpha1x03IcQ1Ixsg+Q4eMSa7gW/PvqM
	 NNkN/NJT//J44G4zx3m/xcRNrwAoVL6/nF3QQjqdlKCIeQZukP8+SXumPPJ1s9kgdsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d37RZIe15OmgCEC1ntyXiNyPda2IiyPbswC+L//3FKg=;
	b=jWmHtoNVGswZxXyZAZll9Qz8ULSgGvqYdCxUUHTeMXK84Iq5zIwnF/EzCDNVxa3TBrvx
	 QYJr8DzU/U76+RF3LOxhR8rpU8rfmN8Qkq7TVQK1iZ30KZ0F801gO5iTSd91KRe0rhKWs
	 rDbY0bzRj0W0dfCHIruJvIIiWDjKMRP23kDRsWKnI/3i3Klg6qNndJ/YgRkvX0J1iMFEi
	 jTgbFL+2ga/EcsG8erNOulBmgc4Wc3Hg5ADLLQDD5vLvXzzDZwEfcM5D0e07pXe9ZJBJh
	 QoGXhgXOaC/uYAVtxJy9A+h+PUmV6tf3tjsrn/SolYKNUxZJq07rxkaiHJjzxxmkXsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hYPzw/2Z";
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A14E606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:31:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A14E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hYPzw/2Z
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a2af4c8d00so2950302c88.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 06:31:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796221871; x=1796826671; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d37RZIe15OmgCEC1ntyXiNyPda2IiyPbswC+L//3FKg=;
        b=hYPzw/2ZJsfcWvMu7uey0HtC9cAKEEEvkX+BPwxlhwBnoyAByshMdnVTiz5ulnX0vl
         hFCtWah8tv1xPvZkNuPDxeT1Zr2JhkifJhDMwT5KIn1ZtvZTvryLaLFEkQIzz0XKHG6h
         CzSknBJDr9Dh3pw81skRWY9IWAL0UW96s70wS2W8AyUC2eaxg3OMI4Z5nVg75DUZxwL4
         5ctrrtZ2NlzMhj6K+HM0M9N3RZtoHOCjk0CEUHjmWX5MXpEQZfpGgL9g13LGmUW4mtVT
         OfyhgBpqws9Z+YwtuBhb3IJzR+Vcrz5Gww0pg9ZzOLxMzvAmXPFzxG9/jtZGbyaMvlTR
         z5Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796221871; x=1796826671;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d37RZIe15OmgCEC1ntyXiNyPda2IiyPbswC+L//3FKg=;
        b=fW23LBYJ4hYWzHuR/aXLuNT0zf+MZXamWENJsIib1wvZG9i1erM5Mh62ab2t20ujfO
         WqzsXQVboLF/vilvMhh/Su0K/XgqukiK5l5mxDXKaSZOL/yvb2qEUx2GjvHS3pU8qPlu
         zZ+m5QQNMFJNl1K+fdvJNBDNbDwzRyvrFaPeHCSbmqdmqw2gl3ofzjcWw+cjQsQs+od7
         b8OxVZzuqn6XgI4dYof6PR7ShMe5EWshT4JwyLW39bfImE+4vHAkn9ywgzEpYBtrfcgK
         qvSWYl8t+kZqYNEN0w4YAz3lf/TgRWX+40qBMKm88xEiauO3Eso+PQSwn+Q5hmN0wSDx
         aTuA==
X-Gm-Message-State: APuU4Z+Ymp4s/9cPi3FUMib4bwDMp95pfLyjqUD7qVFh7W4W4FcWI/uD
	3eE5C1f0aPXdF+x6cN80kSkxRL2hABdsxBzJM6Td96bXtoAtNWG0yxJZ2FkH4w==
X-Gm-Gg: AZFdTZctRBtIDk6QjzH3/o6M8Qy0H7LL/K1cVzTTu1iltD3tdPew7tXqLsSE8iyqtl/
	aIROJAYy6HGJxI6wI9O/y1xk9WihthcP2eg6Eh4aJ/cB9goB/KcT9UN5VrnyHnLyyaBrjRuXZS3
	g0Ltt9MukzBZMZWcnMRd5W3luNbwLooUacoBvp4i2mqVO646COK2edN7UQ9vh+Vx7lvpjtTEIF0
	jw5saLU1wTOiAq3s69ylaB/ZtDSCIHdWPzp+5o6f4/A40xD80lAOZFBfrZJdOFr6II0c1QvsMli
	lIhynJb6qqgMAg7ce9w0xQREqck71ZSPveNoSkZGjkJ4YdyOpfO+cYEZZvLrsXrvjQs3JvE6nxa
	Ch12rYfLp68aM/tEPwWQE/FmBy5mw3l8x7SGr7IAuPqtCV/ZaW/0iQyPcw10KZtlRRmiBJzlIOa
	m0hetwr0GkFH+G5w11ILDhWZN6Im//E6CZhyySVLkHA33v5DCy8UZSB4je2wq0p4MAFLubGCN4A
	tKJxVe6Wg9xTAKpphwpM/gpTNRYydhkSDLxV9qq+pAnbLLK+riqgGoAwIItmjqVXne23lWm65Xy
	TXaTVGIuvcR1jPF4HSTvLJp4JdwRIgIdLdByNRUbc3kbrxTBkB4LFUDyM1D0G7SPmSo=
X-Received: by 2002:a05:701b:4512:10b0:1a6:7a2:cfc3 with SMTP id a92af1059eb24-1b558384c4fmr39310621c88.13.1796221871061;
        Wed, 02 Dec 2026 06:31:11 -0800 (PST)
Received: from gye-SER8.tail6a86d6.ts.net ([121.125.115.175])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm93545889c88.12.2026.12.02.06.31.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:31:10 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
To: stable@vger.kernel.org
Cc: Guangshuo Li <lgs201920130244@gmail.com>,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Gyeyoung Baek <gye976@gmail.com>
Subject: [PATCH 7.3.y 1/2] accel/rocket: put IOMMU domain on BO creation failure
Date: Wed,  2 Dec 2026 23:31:06 +0900
Message-ID: <20261202143107.620649-1-gye976@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026120219-prize-curled-f73f@gregkh>
References: <2026120219-prize-curled-f73f@gregkh>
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

From: Guangshuo Li <lgs201920130244@gmail.com>

rocket_ioctl_create_bo() takes an IOMMU domain reference for each newly
created BO.

The normal GEM object release path drops that reference from
rocket_gem_bo_free(). However, the BO creation error paths free the
object with drm_gem_shmem_object_free(), which bypasses the driver's GEM
.free callback. Those paths therefore release the shmem object without
dropping the IOMMU domain reference.

Drop the domain reference explicitly on the BO creation error path before
freeing the shmem object.

Fixes: 658ebeac3351 ("accel/rocket: Add IOCTL for BO creation")
Signed-off-by: Guangshuo Li <lgs201920130244@gmail.com>
Reviewed-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Link: https://patch.msgid.link/20260708114354.753817-1-lgs201920130244@gmail.com
(cherry picked from commit 90035d3f26e011e16fcf9c5071571f0d956b5219)
Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
---
 drivers/accel/rocket/rocket_gem.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index d981c6a93ff..79135351b8e 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -127,6 +127,8 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	mutex_unlock(&rocket_priv->mm_lock);
 
 err:
+	rocket_iommu_domain_put(rkt_obj->domain);
+	rkt_obj->domain = NULL;
 	drm_gem_shmem_object_free(gem_obj);
 
 	return ret;
-- 
2.43.0

