Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425593;
	b=Dh6jslhJWggKeX1uugPTcfBHT+IgKyIjU4CNn5cXSVj1sHFZk4hWYvd/m3meVo1jn5gW
	 iAxyExCD1BeNS+PcubqpyTtg2CCc5tXX8UF1CsVRR/mg1LJfI2D4wcO/p8hJZbdY/mIEJ
	 +mcz7FOtV0C3Fi4AuUUIHgR+s4bw2rZas4aeMFqMsJhSkbDCDnU8z7BlA9DGfb9k3d0PI
	 mEepnH56Zcpfw3E5tNVAz6EwkD0cDsOZQbPtL+wox1jFhcxtRv5USblbR0yeAoSBAYyRP
	 pbwYYAVq3Fxvpy5SPS9jJJ/ie7uap5mgjJ3LM0HL8/u+2bIFma6YkAIe7JLy/AThSdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425593;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YZZtr5F66l87WANyDfxcrfufF3baxM5rIXQ6rJyxIAU=;
	b=EeJx9PTFafXieuo+PqhRhjmKEIEPnGLs/rrEY+L/D0QcdDHlp1w+hbf8/6JBfoxPhA7K
	 HaLDw1CE53Jfz7cAKTNwgJZQG5Qy51i/KtP8Bi4nvPQFChiv0y/ZlzOzH0OCAPm0ECZqq
	 3+bNdh2isPQdpSX301RmlDldI3/7lchvJqUUfs65wjtN4xebXtOripqyAzBrONx+CysEm
	 7e26UzDFqksi5CUQ0IBgOe62cjPz7twh5cdCmenkcqQ9MFlzHRr0S5G3HvYrJQS2q4f0x
	 XCm3S6SkD5VidhOBmMREUm3uA1Ruk6HJjnqjihO07cY21mVHrIULAKeWuRKiucdJNqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kEcVOHBs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03B1A606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:53:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kEcVOHBs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56D1B1F00936;
	Wed, 16 Dec 2026 12:53:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797425592;
	bh=YZZtr5F66l87WANyDfxcrfufF3baxM5rIXQ6rJyxIAU=;
	h=Subject:To:Cc:From:Date;
	b=kEcVOHBs/ZvFxS7plxohJA9Elp4q0RdMcejpSfJFYH+HsPVv84CBuag5ifep0LY98
	 0x7ely4pIZurZ6gHfLLE6XEfMKhyp/0HSgUwLOOWvJRX1N1RY3ctsiFRfTxIZl2Kcw
	 MiR3aa0JcCmoKwBgkFrnf/DXJoS9I6xpfzFE8q64=
Subject: FAILED: patch "[PATCH] ksmbd: ignore the allocation size create context on a" failed to apply to 6.12-stable tree
To: icb@fastmail.org,linkinjeon@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 11:07:04 +0100
Message-ID: <2026121604-dispense-luckily-0277@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x fecd3599f21255553989b4a4303de77ec05ac556
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121604-dispense-luckily-0277@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From fecd3599f21255553989b4a4303de77ec05ac556 Mon Sep 17 00:00:00 2001
From: Ian Bridges <icb@fastmail.org>
Date: Thu, 12 Nov 2026 12:36:07 -0600
Subject: [PATCH] ksmbd: ignore the allocation size create context on a
 read-only share

On a read-only share, ksmbd refuses writes over SMB, even from a user
whose account could write the files in the underlying filesystem. Such
a user can still open an existing file for write on the share, but the
WRITE requests that follow are refused.

If the open carries an SMB2_CREATE_ALLOCATION_SIZE create context,
smb2_open() still calls vfs_fallocate() on the file, and the filesystem
allows it because of the user's write permission. The user can thereby
reserve any amount of disk space through the read-only share, up to
filling the filesystem. The file's size and data do not change.

Ignore the context on read-only shares. It requests space for a file
being created or overwritten, and such a share permits neither.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Bridges <icb@fastmail.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 2a87975fb208..a5601d170d23 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -5277,7 +5277,8 @@ int smb2_open(struct ksmbd_work *work)
 		if (IS_ERR(az_req)) {
 			rc = PTR_ERR(az_req);
 			goto err_out1;
-		} else if (az_req) {
+		} else if (az_req &&
+			   test_tree_conn_flag(tcon, KSMBD_TREE_CONN_FLAG_WRITABLE)) {
 			int err;
 
 			if (le16_to_cpu(az_req->ccontext.DataOffset) +

