Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970825;
	b=OJFLZE6n37sbY2IXnKwDf4scl15xd7E1F/k6rVAJw0pD5tEpTt9oCwplfm+B4KHQyVod
	 3mV1bl07eCnC6F4mqolBMh6imi6aIH8y+BNldLErYxgZhWmZ6sVaLzcxKqyHpy2TGfaJ8
	 BtR61BoETCKC+5JslM2hmsHXV/XbH3MlBnAzHzKmld7SIjm8A5n9/D6281inE891fAtN2
	 lYxGTHxCjUVpeCBJ0FXdnAqPmRPIr35Beg5vjbUSc/Zjl3RZIXggJZTfRYFtWZFlEDhIZ
	 SF1YwHwxvEMY4RfUVLztU01LQOpLOrXvpSh00qCcPgXN08afug4fwWm5HWH+FSzQUoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mHpvCaVSu3fIp4Mgm3kxeCzjOo1/uGYyLK4x14A6qcg=;
	b=Po0nHFZ5XMUJ37g+DNUFI1t3wD9dGewCEjIpuDGCuxHXfmXAVXOseT0TgOxcT/ca4C83
	 nqCCY76a3uFPYOMoPEsLfYB4fDATYYIs1BVoZCpQ/j0xsZs18pV08L2aFytZgD1rq4KKS
	 hyuvx+afli+xVXzerIqDZdPDmfPPx9rJID6H4cZUxusxGpOlqD/g1cK7e/OFBVROJF+OX
	 BY8ON4dGF3gMPa7nchCJ2d8TMfiULqI7zWrAl6P2/16JrObG97T8uZ5SSAIsB0MRipzNn
	 EmP/3RqJiS4Aj+KR2uwIxWNvlMalBx5Hqx4aUGEo+S15fpecIEBZV2HJ2OhhwMBWSRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NwcQSHR/";
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCA2C606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 20:20:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCA2C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NwcQSHR/
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b8e3244f6cso12048827b3.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 12:20:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970824; x=1798575624; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mHpvCaVSu3fIp4Mgm3kxeCzjOo1/uGYyLK4x14A6qcg=;
        b=NwcQSHR/VvkEy7/unrkLcnEhDEJ0rMLHSCpiCM8T4P0Amaurhj9DVzjL5JYeQYq5fs
         hXa2pKD+tUWKCpnEFuHvFLYF12/tALKpT5C56d54WzYEsVyDS64Ct9Zrkyu68M6Qu8cZ
         1GF8jcSqLXeq2D/y0ZxBhgkA53zXd6stRXgjdGK4VBjcHHMY7oQU4N6SSwXsGpsZg2hq
         ZvRgSupbE4ryWKO40L4oQAhUJCVw7bWMqaXbtfV+lZu195SVlA6c8uIhumMPYIQNrYL6
         A4ATp4OMftGnq8XKXFULsOCAgPpUcmZZlvWoUufGOba0Fgj6yjTAUFkHTNp+wjdzM5uX
         rS1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970824; x=1798575624;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mHpvCaVSu3fIp4Mgm3kxeCzjOo1/uGYyLK4x14A6qcg=;
        b=g2oKKNcwmQmRcyUFxh3cgz8cK81q8ezFNhgGvEp19Zusy3RPIrwlWoZHj/X9BB+bru
         lJZAbCJ1Sx51EUYLsJsOJkB0KN0rZNMK47fVeCRMzuXOqjAX46/0klUKsyjKdalc4nST
         x6sX7grE5f6YjY/RLDzUtEyr68ufqgzz/bFeBf+PuKVLBA+fJE8mPUQ0A8XeLtXfTUZ1
         CtYEMXcVB9OpTTE49qAkDEgRPK8blnXHerhYMTm+c12ekZppWfONSpcgt0ml8wWZ3JZz
         dBorjbtiquaCHNgERkYpJ74aJbQIWf6mG6h4sj9yTNGN9HPEyYNS1j8RgE1DSevHrFC6
         Gwwg==
X-Forwarded-Encrypted: i=1; AL+hErFLLYk/V7gcKhK9vw+cX4q3ObUyic64g/RZO+E2J/hxkf8DNn4veIr6aSSLo3GUR5SoKOQ52AQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVHSwS0YZgzYL6yF9CkwiilLBA94tf91bU+4Gj2qKGoR12pU6t
	7RrLji0jGmxoPkrvCrCzkzurlxYdGBlqL1LTRUpbTSYborO2i4F3uTtl
X-Gm-Gg: AZFdTZdo6zTbirIjcZQycGbywxSnz6vDxPiOPLA+R5zARbTr8lo3F+fPYerg5h2FHgs
	stYQG7k96jyGRBlTABd+rTW2gjGE74v0RDlIW/CsgKMQl63MtPCuBfo4hWbyHhbg2kI/bl4f0Ld
	NTRndsdFeWONa4MbKH6+DudwErgp6l2+Q0dO5BGtIUxguMAgSZNBQLRL6oFE+PYJIcJGM1CvegP
	oQ5L4KArlRXXEqH12JiVBjTXVWeIy62rOxKBrZqu0m6w3tF/rr+5yqdOv2oOlMtYBE/fZf9Hka+
	9x7VrVGM0c5KDBIOAvIE3lPivfZKL6n73TApAo6H2U8K2hgPqiW0cV6cm7VH2Qjdt8gvYXRMD67
	ykbKf2CCpCEkP/17bpE5nDGyu8m+CqZkGBNQUT2cQXwazd8tMY4NVk/lyAs/H0yZRlFsVmk2xQm
	S17Q43qYpBirBo3tX2aTQqTETapzwDDLuZoAKuQsBBzlisOvWrksTru18E4+XQyBtrWFngjUOAe
	e4PKZsHcr874M887ngevm0gBZowh0nwtUwFtCz6quxOGxGQnsqh/B1zBfhYAvGkoWjTMlHs8Zp/
	dOcdhmwnIO0QczkPovluxGsWnlG6r/RGJQkQqVU3bJttg5GZWshr/xIsqrpJQOMYLLC+cHAYnVM
	As6R0DE1jtdQaJ0NPM3ClIX3p3O0HdJyCrXParQi2df8i9UidMQoJ42sNezWoO3c=
X-Received: by 2002:a05:690c:5c15:b0:8a8:7e5a:dc2f with SMTP id 00721157ae682-8b9192d4035mr9082247b3.12.1797970823910;
        Tue, 22 Dec 2026 12:20:23 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b92603ade3sm3619807b3.14.2026.12.22.12.20.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:20:21 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:20:20 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:16 -0500
Subject: [PATCH 5/5] drm/radeon: free saved ring contents with kvfree()
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-radeon-fixes-v1-5-874970a1e56d@gmail.com>
References: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
In-Reply-To: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Dave Airlie <airlied@redhat.com>, Wu Hoi Pok <wuhoipok@gmail.com>, 
 Thomas Zimmermann <tzimmermann@suse.de>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1149; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=dspmvxJl/UwvccYpdJH9pn4KfyAaNBh70NgOqZkSibM=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1btdY+X/sXmiWyDn73aelt1/UC+mL/ul7vLPU6N7Td
 28fqTev7ZjIwiDGxWAppsgSt16RZVbbjqU+p6V/wcxhZQIZIi3SwAAELAx8uYl5pUY6Rnqm2oZ6
 hkCGjhEDF6cATHXIDkaG2dEr9ofuuvfuZXbtld9qkduz39xQvVb29K1DaMceu6hoO0aGZcwXWDO
 6441OaXzaY93w9/GJufKLnkV9MJjb9eJbV2kDHwA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

radeon_ring_backup() allocates the copy of a ring's commands with
kvmalloc(), and radeon_ring_restore() frees it with kvfree(). When the
reset itself fails, radeon_gpu_reset() skips the restore and frees the
copy with kfree(), which is wrong if it came from vmalloc(). The GFX
ring is 1 MB, so the copy can be large enough for that.

Found by reading the code; I have not seen the reset fail.

Fixes: e5a5fd4df21b ("drm/radeon: Use drm_malloc_ab instead of kmalloc_array")
Cc: stable@vger.kernel.org
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/radeon/radeon_device.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/radeon/radeon_device.c b/drivers/gpu/drm/radeon/radeon_device.c
index 9e4dc4531c90..3bd9fe3ea2f0 100644
--- a/drivers/gpu/drm/radeon/radeon_device.c
+++ b/drivers/gpu/drm/radeon/radeon_device.c
@@ -1806,7 +1806,7 @@ int radeon_gpu_reset(struct radeon_device *rdev)
 					    ring_sizes[i], ring_data[i]);
 		} else {
 			radeon_fence_driver_force_completion(rdev, i);
-			kfree(ring_data[i]);
+			kvfree(ring_data[i]);
 		}
 	}
 

-- 
2.56.1

