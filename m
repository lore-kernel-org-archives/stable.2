Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786887;
	b=IuDLlEmkj4yEuDtYMjPS8nDSj0VAR+K8iAWLWWE8MI9ptWHyJjw1pZy7KDp6st0jsba4
	 PQoZ5T4f0LgS2Mifd5T9gek9XTYnETw2O1tCpSs9O0GxnTuECQ2CIotbUE7kFQjCANDs6
	 QZRUrAOKTnvmhw3q2KcaDwcLbg1toxoZjGM/ZNWYt8InBqTQBjTw+Ewhavu38y/m1Uwjz
	 Vtsk/HKQmbwsy9x3FNWquuYs6mtN0OMYW1b0YW/TqLEPpyczKKvCzPgjfVjgI6ijYePEn
	 BR0RerNtfTI0FXLSJhR6VmM4k07BRCXFphSjCVsAQfeQ7wHX6uD5NXexMdYE9WiNWzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786887;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=LU654mAngiElhw7aVUPk0mx4cx0MVEpi6flquQaYbio=;
	b=hJ9t4+zQPdztr+TwI53Jm8N3RtbmnmOL+Fy1m3EZHgAUwTOjUHTdAJO/ItCbGbaVIKia
	 Aqx6OoX3ZXqGyDUzBIOqftjwABpv35iesvSKXW+dgAKSmteuMqveb3n0zZHpZTjG6xFqR
	 /yOYfKHuEclZ5pLW/Txu1fo5r6ZXaThj53blD3Qeb1Xe/+Sa3VQWOoEX8PPCB+k8eKdEd
	 prQkv8hXBu6IiJ22dK+QtV9ONN46gwEo6aXkq0gcdPuOenFkhFKrBiOQ5Lf6MQYbox3U3
	 ylxGRUgnc6rCEFXJZanzmZCgCMXV8Nfwzo0ZMR9LeQK5UUV2jM50zV/KvsAW4Q5py0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tppqjsGP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C038A606A332
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 17:14:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tppqjsGP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DCA71F000D9;
	Sun, 20 Dec 2026 17:14:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797786887;
	bh=LU654mAngiElhw7aVUPk0mx4cx0MVEpi6flquQaYbio=;
	h=Subject:To:Cc:From:Date;
	b=tppqjsGP6rxTCOOV5S9sxQZxzvGQyedkbnPqbPldTqMNahQyHZ7tfzRK/iHjqNVrF
	 NcjvtYWTSWTHltcjXrxIaIB1scG/WNP1+V0+qjz2TTlejENxNR1OgW6WhZ2YthOOjp
	 R2NzD2wv9ANLbz+gW+KmRd7Vvi+bigZTNnYIioxM=
Subject: FAILED: patch "[PATCH] drm/amdkfd: Report the full SDMA firmware version" failed to apply to 6.1-stable tree
To: Jesse.Zhang@amd.com,alexander.deucher@amd.com,felix.kuehling@amd.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 18:13:10 +0100
Message-ID: <2026122010-proclaim-faceplate-8b90@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 0241bc6db2207b2998b1d0b8a17e2f327dace167
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122010-proclaim-faceplate-8b90@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 0241bc6db2207b2998b1d0b8a17e2f327dace167 Mon Sep 17 00:00:00 2001
From: Jesse Zhang <Jesse.Zhang@amd.com>
Date: Mon, 7 Dec 2026 14:31:41 +0800
Subject: [PATCH] drm/amdkfd: Report the full SDMA firmware version

On Navi48, KFD topology truncates the SDMA firmware version from
0x00798e96 to 0x8e96. Store the full 32-bit value returned by
amdgpu_amdkfd_get_fw_version(). Use the same width for MEC and MEC2,
which KFD reads through the same getter.

v3: Also widen the MEC and MEC2 firmware version fields to 32 bits
v4: Print firmware versions as unsigned in the PCI atomics diagnostic.

Fixes: 5ade6c9c35a8 ("drm/amdkfd: Report SDMA firmware version in the topology")
Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 9bf16f80de2226e6d797c6603fc9fc69e7fb1b05)
Cc: stable@vger.kernel.org

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device.c b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
index 0f96c9e3fa4d..587a808a08b5 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_device.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
@@ -780,7 +780,7 @@ bool kgd2kfd_device_init(struct kfd_dev *kfd,
 	    (!kfd->device_info.no_atomic_fw_version ||
 	     kfd->mec_fw_version < kfd->device_info.no_atomic_fw_version)) {
 		dev_info(kfd_device,
-			 "skipped device %x:%x, PCI rejects atomics %d<%d\n",
+			 "skipped device %x:%x, PCI rejects atomics %u<%u\n",
 			 kfd->adev->pdev->vendor, kfd->adev->pdev->device,
 			 kfd->mec_fw_version,
 			 kfd->device_info.no_atomic_fw_version);
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
index 09a6b82cc809..fb9b76f4f7dc 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -354,9 +354,9 @@ struct kfd_dev {
 	bool init_complete;
 
 	/* Firmware versions */
-	uint16_t mec_fw_version;
-	uint16_t mec2_fw_version;
-	uint16_t sdma_fw_version;
+	uint32_t mec_fw_version;
+	uint32_t mec2_fw_version;
+	uint32_t sdma_fw_version;
 
 	/* CWSR */
 	bool cwsr_enabled;

