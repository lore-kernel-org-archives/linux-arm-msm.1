Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026017;
	b=3oTsUXjrIhp8ZhXg3s6IAAYSdryzIfB0kRbGr0zYxcNeW/SYTDg5gu2Ae4XcY5okwyyI
	 TY67NKY80u6/1kFsxrlpUXoKTVhM6Xdcni/W/th/LjEcFW8DNNw3ZTnbTybRIgh/BeUcc
	 aGBqrmUd5vS+z55AQszwb/xHY3zT4mYrdu9DjwqRb4Av20G45HOapb97HSgiFo05cYeh7
	 I7V5aRoPpI7JgUAb1Kl23lwiwl1DDgpXVQu+UaxPCvP0NwMn0379Oq7F7vB7j5wYk2BFK
	 ShzKnA5YTmtR5q08w07OtvWnoGLfu7CF8uxzzcIGkTrn3HGDK7OziOhOzgk77vFqo1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026017;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9OsGL6RL7yqU5TOFi9tzrT4hd21bYi27Fk1vMgVl6DY=;
	b=NfYPTPn9eaksrh8aY4S9xyjg2p6i5HRZlG/WwaqaymO3p5tg/pxqJO+J7iP9RBYOao3h
	 wIi5DFhEFZMZCyTmPc/OlnIBEghZvoJ17UGeJg7zYQ9z7yRw8rZWuyGM20ZGoI6jFaSMg
	 GGwFm8B2EhlxUooquY6OJfYPmlH7z0A0YowOa28+6Y9n9PLnVZlnu+Crdr5Dz6GCtfacG
	 n9pLhxLSNKLDskZmlvauUKDgYS9oYTwE9IPrW1gxHRAtzXPLA2ZxZFhMKO6EiUBq3aeMV
	 Ox7GrBjH1BVeY4aID7O1nzPL9UMi0ZE7ULJu+7DcvKwOVuypYYoQVVPnN+bCfl5Q5kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZX1NFc4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1D85606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 11:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZX1NFc4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35F5B1F000D9;
	Wed, 23 Dec 2026 11:40:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798026017;
	bh=9OsGL6RL7yqU5TOFi9tzrT4hd21bYi27Fk1vMgVl6DY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=iZX1NFc4/KStmU8OsHuXJOTyJf+HYpbp0B59BkRDHX5cLhS02+U7kPhU3W8EF1VaI
	 kK7Q7Vs3aZcSlIKGvkt828/XadgaOLSJXFNKShSTCs3+S/BksGIhie16ZracPCucl2
	 v81D/A2OTnYPe9yGkq20FDt/8lkfTc1urntzs90jFvtBZy0XaGdJCvzTPL5Z+VBHr/
	 3X7AnJ0p9OsQ3gf4dHVs/78ACb+nYx+9o7bnfBh70D80L4xxihjNyOsVs6nI91UE6k
	 LAOR4SJiuwsk5PJO/9ZHGBnb9QSIfqtEzSltKPTI9gGcBt87lfnMiVghazawaftagc
	 MLIsMrTuvqoGQ==
Message-ID: <sashiko-outbox-286008@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 03/10] tee: qcomtee: Validate QTEE message buffer
 offsets and sizes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261223112206.439748-4-lee@kernel.org>
References: <20261223112206.439748-1-lee@kernel.org>
 <20261223112206.439748-4-lee@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 11:40:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] tee: qcomtee: __counted_by(counts) bypasses READ_ONCE() in
  async_release()
- [Low] tee: qcomtee: unused unsafe shared-memory iterator macros in
  qcomtee_msg.h
--

commit 803145982f12b4350435c27b34fe54dd0e2ff199
Author: Lee Jones <lee@kernel.org>

tee: qcomtee: Validate QTEE message buffer offsets and sizes

This commit snapshots shared-memory QTEE message fields with READ_ONCE()
and validates buffer offsets, sizes, and argument counts in the callback
and async message paths.

> diff --git a/drivers/tee/qcomtee/async.c b/drivers/tee/qcomtee/async.c
> index 5849e51612033..80ede1cbdcfdb 100644
> --- a/drivers/tee/qcomtee/async.c
> +++ b/drivers/tee/qcomtee/async.c

[ ... ]

> @@ -108,16 +141,24 @@ static size_t async_release(struct qcomtee_object_i=
nvoke_ctx *oic,
>  {
>  	struct qcomtee_async_release_msg *msg;
>  	struct qcomtee_object *object;
> -	int i;
> +	size_t msg_size;
> +	u32 counts;
> +
> +	if (size < sizeof(*msg))
> +		return 0;
> =20
>  	msg =3D (struct qcomtee_async_release_msg *)async_msg;
> +	counts =3D READ_ONCE(msg->counts);
> +	msg_size =3D struct_size(msg, object_ids, counts);
> +	if (msg_size > size)
> +		return 0;
> =20
> -	for (i =3D 0; i < msg->counts; i++) {
> -		object =3D qcomtee_idx_erase(oic, msg->object_ids[i]);
> +	for (u32 i =3D 0; i < counts; i++) {
> +		object =3D qcomtee_idx_erase(oic, READ_ONCE(msg->object_ids[i]));
>  		qcomtee_object_put(object);
>  	}
> =20
> -	return struct_size(msg, object_ids, msg->counts);
> +	return msg_size;
>  }

[Severity: Low]
Does __counted_by(counts) on struct qcomtee_async_release_msg bypass the
READ_ONCE() snapshot of msg->counts here?

drivers/tee/qcomtee/async.c:struct qcomtee_async_release_msg {
	struct qcomtee_async_msg_hdr hdr;
	u32 counts;
	u32 object_ids[] __counted_by(counts);
};

With CONFIG_CC_HAS_COUNTED_BY and CONFIG_UBSAN_BOUNDS enabled, indexing
msg->object_ids[i] causes the compiler to emit an implicit bounds check
that reloads msg->counts directly from shared memory on each iteration.
If QTEE concurrently shrinks msg->counts after the READ_ONCE() snapshot,
the bounds check sees i >=3D msg->counts while the loop continues up to
counts, triggering a UBSAN out-of-bounds splat or a kernel trap under
CONFIG_UBSAN_TRAP.

Dropping __counted_by(counts) from struct qcomtee_async_release_msg would
prevent the compiler from re-reading msg->counts from shared memory.

[ ... ]

> diff --git a/drivers/tee/qcomtee/core.c b/drivers/tee/qcomtee/core.c
> index 2f85fbaad4f69..2d9bc70bd8dbf 100644
> --- a/drivers/tee/qcomtee/core.c
> +++ b/drivers/tee/qcomtee/core.c

[ ... ]

> @@ -540,37 +553,75 @@ static int qcomtee_prepare_args(struct qcomtee_obje=
ct_invoke_ctx *oic)
>  static int qcomtee_prepare_args(struct qcomtee_object_invoke_ctx *oic)
>  {
>  	struct qcomtee_msg_callback *msg;
> +	unsigned int n_args;
>  	int i, ret =3D 0;
> +	u32 counts;
> =20
>  	/* Use the output message buffer in 'oic'. */
>  	msg =3D oic->out_msg.addr;
> +	if (oic->out_msg.size < sizeof(*msg)) {
> +		oic->u[0].type =3D QCOMTEE_ARG_TYPE_INV;
> +		return -EINVAL;
> +	}
> +
> +	counts =3D READ_ONCE(msg->counts);
> +	n_args =3D qcomtee_msg_idx_oo(counts) + qcomtee_msg_num_oo(counts);
> +	if (struct_size(msg, args, n_args) > oic->out_msg.size) {
> +		oic->u[0].type =3D QCOMTEE_ARG_TYPE_INV;
> +		return -EINVAL;
> +	}
> +
> +	qcomtee_msg_for_each(i, qcomtee_msg_idx_ib(counts),
> +			     qcomtee_msg_num_ib(counts)) {
> +		size_t offset =3D READ_ONCE(msg->args[i].b.offset);
> +		size_t size =3D READ_ONCE(msg->args[i].b.size);
> +		size_t end;
> =20
> -	qcomtee_msg_for_each_input_buffer(i, msg) {

[Severity: Low]
Should the now-unused qcomtee_msg_for_each_input_buffer(),
qcomtee_msg_for_each_output_buffer(), qcomtee_msg_for_each_input_object(),
qcomtee_msg_for_each_output_object(), and qcomtee_msg_args() macros in
drivers/tee/qcomtee/qcomtee_msg.h be removed or converted to take a
snapshotted counts value?

After converting the callers in async.c and core.c, all five macros have
no remaining callers and still perform un-snapshotted reads of (m)->counts
from shared memory, while qcomtee_msg_idx_oo(counts) +
qcomtee_msg_num_oo(counts) is now duplicated inline in both
qcomtee_get_async_buffer() and qcomtee_prepare_args().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223112206.4397=
48-1-lee@kernel.org?part=3D3
