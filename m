Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426925;
	b=IiZfopoi3mlAx7P46SYo5pVxMoDPKgdvVDnSQoNmO2LQQ3LT6Rnama+J4vij1Z+admVH
	 kzXqfSegaN7nGfbGNQSUe3sw2713rmqoRuozgBuE6WFawg2dkM3SnjxTn+XOljaHUCR6g
	 OjvELP7PgSCsak4IuToOTQvAuLSQlHfvMMzkF6/mitNNmMYSNI+Atyi7wQ3+dcLj/3/gZ
	 fMaf8QeTQPGsCa0K1/+4kAXW9P1WGDqaO7yvE1GGv7+locBTbVn991L5j0D/VNB2jIQtN
	 tkdcKMlfwitmVXUkXDlFgzi0qXxhrA0pgOT+ByS3LP1h7XQH4TQCPsInK9OjEIMe2dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426925;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Img1jumAbXzIOXrilQoS4rTQBoe1Usb2fgjWA2XBM4k=;
	b=ZAF58YdrQ42mHXb2+kahU7kmCIP/2DLobp35ZpjJirz7nWIIBsyfBybCvFeKtzV3Uoq1
	 1UcRmHBN4n7M8YJHBKexGybLVABa54EeMrqw06oKUfeuHfDykGuSrqOcfgfDRDOWBBoTB
	 L1qmwGNAgugU/5o5FkSc24sCjInvpBFECMoMZYfzAhxmYSjUqeMmutoLiUShOIlrUhZKN
	 znx3/wlk7QG9jlBkMncAab+E+6U4XJXvI9Ds2ZfiR60p2IvC2BnbhuYZPg0DwL1yhu7Qj
	 +FQvDgHv4CYY/0yLA71cSor/Jh6ymcHqh8qtOaK1auBPXiTBu0KWhCAtJdsBMasayiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ta8KBO3I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5063C606A31D;
	Wed, 16 Dec 2026 13:15:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ta8KBO3I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD93B1F01573;
	Wed, 16 Dec 2026 13:15:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797426925;
	bh=Img1jumAbXzIOXrilQoS4rTQBoe1Usb2fgjWA2XBM4k=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Ta8KBO3I5xVZdQ59fsYiknWz0P/FqMWaD6CIJt30J7Q4LqisFxlQHkm/ATls/wDza
	 2oFHl5YOWrTxSnsVDH4vqKGpRe4wT/vrXBpjZqF3j/0q7GbhvHTLUF/bKswSQnmOXQ
	 FWHY2NJ4chWxMQd6VUqNGSCpC6kpnPBeq2PaLJ2q037tnBcpXFddSoijotw4zZBjr4
	 WlDWAHxMjHYec2qI94ndsjovXb1p1qnhtFTNVVt9cjBDIyNF3BZ+Xf1rS3d4ygNFOX
	 7JqwVYu4E/12ZdRVrjC3+YiEDqsT1d1ixGUJ8dZ3JJIrqKsFPbbUbDVnwX/0c6vyjP
	 F1M4zW9Wauvag==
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
Subject: Re: [PATCH v6 2/5] rust: workqueue: restrict delayed work to
 global wqs
From: Andreas Hindborg <a.hindborg@kernel.org>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Tejun Heo <tj@kernel.org>, Lai Jiangshan <jiangshanlai@gmail.com>, 
 Danilo Krummrich <dakr@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 John Hubbard <jhubbard@nvidia.com>, Philipp Stanner <phasta@kernel.org>, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 driver-core@lists.linux.dev, stable@vger.kernel.org
In-Reply-To: <20261215-rust-workqueue-v6-2-9143688862d7@google.com>
References: <20261215-rust-workqueue-v6-0-9143688862d7@google.com>
 <20261215-rust-workqueue-v6-2-9143688862d7@google.com>
Date: Wed, 16 Dec 2026 14:12:39 +0100
Message-Id: <179742675992.1459736.13819692334856303893.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=405; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=HsuDnbwz/rYYIoWnjaYBbKzCIc40dCh2MjYsxgmGFFI=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrIo56fRR6a4PogVtqBuL6gSZnM+yCjfPpKlRx8
 gCpTzXsrMiJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCayKOegAKCRD6UCkIqsW9
 0FvdEACGZjXg390ZUiOP46hsrgaPzX/JnOCA5bYajDVryetsl6MHBWD4pYly4uYO3O2W8XHpZqA
 /JFT+g56BInExQZUqciqOrh/nnjuNM48yKWex7y8iUVQh6vifcO70aQOsBe9Emc+mq8aqJYl/j8
 dHHcfLP5wvu0dc6bTpfcIyOc7Gm/grfSW/5KTOi8gQJRJ7y8FY6AsGBXU9QIu2bqOY0yYbf8PFN
 P4j6GOt4t9pREw8L0pb6h8mv1CbELeCGDpaQxxHgKl1SiVJ+FT3xAgNeNvRa7TcaWpvoFqn6Mwu
 RNyW8u5r4QOtIjuo2KfYjATiiy7O2CCw+EAco2g59l2y/ZFAaZEu0Afo7XG5ZxrRpI/4opq828S
 w9+ZQ4BW7sVgVqE/dk0pHII3n1u1Ov/nOSHIc42X/m4J1U9LOMXnHo7G8iiq6K9E9fQVaCIVW6X
 BMceH9GZG9MUqNH9JbzGdMRXAh6+tu6nq6DlGnGQolqGrkd62OsSzdH6kZ/lrVXkwqNUp97q4ge
 7SqK8zEMtqNHuPo/daxlx/0aonkDv1x1SohUirQ3fkX8KQe2LAB60pKxSQlOQqinikFRBFIBTe1
 +YMXZgwbfDpZN6e+QJoz1blhVmccO3W7agXTkkcZSEAvwrrgE5++Hr7xVQDAkL8NHsJLW/D8nt3
 z4++ui4PAiUhgGg==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7

> When a workqueue is shut down, delayed work that is pending but not
> scheduled does not get properly cleaned up, so it's not safe to use
> `enqueue_delayed` on a workqueue that might be destroyed. To fix this,
> restricted `enqueue_delayed` to static queues.

Typo, restricted -> restrict.

Reviewed-by: Andreas Hindborg <a.hindborg@kernel.org>

-- 
Andreas Hindborg <a.hindborg@kernel.org>

