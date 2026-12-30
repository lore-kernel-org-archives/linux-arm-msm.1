Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798638895;
	b=oOjr686M/Higm0XAMFpOpdUO8WfJ+Q9TUG6chZnlqUS7WrJz4uyMqRnX/+8vk+oB2Jr1
	 puGb+41y3ppTwnkoNPj9Ya2w1bke/DJbBU6h/RtQRtM0xfBYqk8WNXL7h/xNcVrKUg5Hc
	 9NVOyVcGlOu93UjY5oY/MEjzxc1EvjR8c25TD+3lA/iMv9r51LHLOi4BkKLT2iRy1aO7T
	 KkvMsS7nPsJx/LqWgSFAJvVNnlX7xfB/sK8Ekogy/bJUnflS1PQZevosbf1p/AjaS3xPs
	 g4cS/xW5scLT++wVg4xTsDhNM6BvTa5wx/eDMo3hfSQUKmrmlMVqMS0ugLXA5ejzZFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798638895;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bCHegx2UJjGXoVIE1kGgL+6/2L3ExJmUaDdRljip23Q=;
	b=o03rU2IjR5/orC2lyxAxTwRgFAZcxMk5Zq6q6heKrW0kPB6u2gOmIXcMZKRnimYLnu+W
	 jy8TEbLU/skvKfkLYbjbj/7fq6ygrwu/Gq9mj9TehdAMPXG2buGYZqX5gAmihOMa0Sxo3
	 6pvpBhQCO/Fk3ORunvwivsrPmU4RwE9MqgNL4dDPrN3wzaUcCL4CTiJRDWmInc1UM7Kl9
	 tO7auv4uNAKFy8U/0QCaXPkqvZfHMR+Q/iembkaht4IL9/av4f02V0oAPz+DLaCLLnZjL
	 dcnPVGNWUxP6TlNy4qP1GHTE+ap0jDI4yVWD5+32Lek35xAX0kMrOB22JYifD50ETiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YeWs6v20;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D222D606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 13:54:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YeWs6v20
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 663F81F000DA;
	Wed, 30 Dec 2026 13:54:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798638895;
	bh=bCHegx2UJjGXoVIE1kGgL+6/2L3ExJmUaDdRljip23Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YeWs6v20rmrjqe5W2QvzDp9wXdsV3TWIkIF6jUI2Q3udJPQb7u5KjPXuiUtOVQ638
	 vtmDuNMtnpfkIrd7fexBJifxv9KnuKGwbVLmnI86RPFa58mB70iXyxOhuECmy9SAiZ
	 LkbkjNFIAATVcj2jUBk2hRnLVusBhxDTrwH6gu7N9XVdZj05pvERw1ljJR9K3LFGb5
	 7ncBBHMlZ5cNE7Nn+3DV5b2gU3sAKL1kZf7NKpzsTQpDoduL8604PNO3MjlZZSBaL4
	 HK4LGqYiBAnQEUTEnyV+zI3DMdXof9QdBKYgNR6zRWasdNsMNuzbvux2jzq8R1trix
	 iV38eeI2J6S/w==
Message-ID: <sashiko-outbox-292895@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net: qrtr: Don't let remote nodes change local
 services
Reply-To: sashiko-reviews@lists.linux.dev
To: "Philipp Weber" <kernel@phwe.de>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261229135304.454244-1-kernel@phwe.de>
References: <20261229135304.454244-1-kernel@phwe.de>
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
Date: Wed, 30 Dec 2026 13:54:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: qrtr: qrtr_endpoint_post() assigns qrtr_local_nid from
  pkt->server.node
--

commit 28756be4aaa68a362fd03afc8f08b1f3ef544eee
Author: Philipp Weber <kernel@phwe.de>

net: qrtr: Don't let remote nodes change local services

This patch drops incoming packets from remote QRTR endpoints whose source
node ID matches qrtr_local_nid, and rejects NEW_SERVER and DEL_SERVER
control commands targeting the local node when sent by a remote node.

> diff --git a/net/qrtr/af_qrtr.c b/net/qrtr/af_qrtr.c
> index 45cb8e8c36ca2..7bc9049b57f9c 100644
> --- a/net/qrtr/af_qrtr.c
> +++ b/net/qrtr/af_qrtr.c
> @@ -531,6 +531,10 @@ int qrtr_endpoint_post(struct qrtr_endpoint *ep, con=
st void *data, size_t len)
>  	    cb->type !=3D QRTR_TYPE_RESUME_TX)
>  		goto err;
> =20
> +	/* Only local sockets can use the ID of the local node */
> +	if (cb->src_node =3D=3D qrtr_local_nid)
> +		goto err;
> +
>  	skb_put_data(skb, data + hdrlen, size);
> =20
>  	qrtr_node_assign(node, cb->src_node);

[Severity: Medium]
Can a remote endpoint still claim qrtr_local_nid in qrtr_nodes via
pkt->server.node?

Right below this check, qrtr_endpoint_post() passes pkt->server.node
straight to qrtr_node_assign() without checking for qrtr_local_nid:

net/qrtr/af_qrtr.c:qrtr_endpoint_post() {
	...
	if (cb->type =3D=3D QRTR_TYPE_NEW_SERVER) {
		/* Remote node endpoint can bridge other distant nodes */
		const struct qrtr_ctrl_pkt *pkt;

		pkt =3D data + hdrlen;
		qrtr_node_assign(node, le32_to_cpu(pkt->server.node));
	}
	...
}

qrtr_node_assign() only skips QRTR_EP_NID_AUTO, so a remote
QRTR_TYPE_NEW_SERVER packet with pkt->server.node set to qrtr_local_nid
inserts qrtr_local_nid into qrtr_nodes even though ns.c later rejects the
command.

If that packet arrives with cb->src_node set to QRTR_EP_NID_AUTO before
node->nid is assigned, qrtr_node_assign() also sets node->nid to
qrtr_local_nid.  That breaks local service announcements from
qrtr_hello_work() and causes qrtr_endpoint_unregister() to emit a bogus
QRTR_TYPE_BYE for qrtr_local_nid.

Rejecting qrtr_local_nid in qrtr_node_assign() (or checking
pkt->server.node in qrtr_endpoint_post()) would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229135304.4542=
44-1-kernel@phwe.de?part=3D1
