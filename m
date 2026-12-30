Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630321;
	b=2QTT7z5SlWXMFwUylgClW+r8qDPW1n+z2/3QECyMr74l3CvpBOUIxcFZl/9oqZeybDc7
	 OVOScG0yEWWs5UI0Rsd3odCfRbQU0vwWDPH3xOuW1+nIU081nhY8A9ezupViM7+KiFbBp
	 Z65XArUK7vmYTstbYKk3vl3GKm0R3hr+izh7Xlw9hSV8v3q2xp9hEZBakIh3Y72Mfta9N
	 RG5D1oRePQrAIBYv+g6qwtKPj4og+M9vDMjV51cshImW66WCbyxOT3uhLO7On6As8r6DU
	 xMHeFv+cPzFtOT5aVhROEY5xKmKz3bC+Bd+RR/IgeMAqzujYpATkl6vDXwKTWxdPk9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630321;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qVHGuEQkRLN9raKiDvez4/uKAXi72xUaKlsObXYTcWs=;
	b=FqARO+ja7V2A0Y5whKIdTH9v/zOlylEKRxihhHbarUKyBkVfoKakqKWtcvjCoT0sHywo
	 ym3Syabu9aeP+axlMTdGyo5UybsaGvuqO701dOY951i17s57noiwEB22xlsoOcW7/Nd5N
	 DzTacUHIijKlqEVDhC7jaCNetr3qaMX9lXNMMq696lVUxfvILitNnhp0+ro7P7pNI33i4
	 dt0OXJTPaWc7w9ncZX1unjou6Xeiop3Y3oQrjRO8DSxCI3x99Zi1JE0QxfGtAQuMLmjWt
	 hYypTUO2ZsdzQfYSVmwY0i/FV70+xWXQbVfrN0hR+/11U8JELItBOCfILFP7zCqe0cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FbDGdTzf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38DE1606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 11:32:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FbDGdTzf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8FC31F000DA;
	Wed, 30 Dec 2026 11:32:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798630320;
	bh=qVHGuEQkRLN9raKiDvez4/uKAXi72xUaKlsObXYTcWs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FbDGdTzf43BFN3ipMfYkplczZdNSAdTgxAgt2MNSgEC2ibMZT8N7zX0PBX9PVvpkg
	 mFeWD77UNt4A/6XUmWG2778mXDOUMlPi1ZhyRAlRabeeQH4ekhgnCvgnf7KUJ/0wqW
	 m54vOq4WD3VIFfOnNvpD7MzDFyfB0FAjKGmPXnGulvVuQJCSpyQwpKHRC21B3blJ1h
	 VgRUKvKX+UPPOdny9CcMjy2dTHZW/bLI4a4FhgsVz/1IiHWPIR19Ey4rHOaGkGVIXD
	 g6+zTei7nVdpdiR42nq/cIZ8HgxVqexVbZRa7e1k8eGUaKWdBcitqgSQyhnmbzw9Ur
	 QYmfDcNiYU8uQ==
Message-ID: <sashiko-outbox-292754@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net: qrtr: bound transmit flow state per node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261229113122.3637381-1-shawnq1@163.com>
References: <20261229113122.3637381-1-shawnq1@163.com>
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
Date: Wed, 30 Dec 2026 11:32:00 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] net: qrtr: permanent flow table saturation disables TX flow
  control
- [Low] net: qrtr: duplicated !flow check and inaccurate comment in
  qrtr_tx_wait()
--

commit 42a44ea71357ed7846c54af45add9143ff5b9450
Author: Shawn Shao <shawnq1@163.com>

net: qrtr: bound transmit flow state per node

This commit caps the number of tracked qrtr_tx_flow entries per qrtr_node
at 1024 and falls back to returning 1 from qrtr_tx_wait() once that limit
is reached.

> diff --git a/net/qrtr/af_qrtr.c b/net/qrtr/af_qrtr.c
> index 45cb8e8c36ca2..ce528c2e7b85a 100644
> --- a/net/qrtr/af_qrtr.c
> +++ b/net/qrtr/af_qrtr.c

[ ... ]

> @@ -277,6 +281,10 @@ static int qrtr_tx_wait(struct qrtr_node *node, int =
dest_node, int dest_port,
> =20
>  	mutex_lock(&node->qrtr_tx_lock);
>  	flow =3D xa_load(&node->qrtr_tx_flow, key);
> +	if (!flow && node->qrtr_tx_flow_count >=3D QRTR_TX_FLOW_MAX_ENTRIES) {
> +		mutex_unlock(&node->qrtr_tx_lock);
> +		return 1;
> +	}
>  	if (!flow) {
>  		flow =3D kzalloc_obj(*flow);
>  		if (flow) {
> @@ -285,12 +293,14 @@ static int qrtr_tx_wait(struct qrtr_node *node, int=
 dest_node, int dest_port,
>  					    GFP_KERNEL))) {
>  				kfree(flow);
>  				flow =3D NULL;
> +			} else {
> +				node->qrtr_tx_flow_count++;
>  			}
>  		}
>  	}
>  	mutex_unlock(&node->qrtr_tx_lock);

[Severity: High]
Can saturating node->qrtr_tx_flow permanently disable outgoing flow control
for all new destinations on that node?

node->qrtr_tx_flow_count is never decremented and flow entries are only
freed in __qrtr_node_release().  Any unprivileged user in init_net can
open an AF_QIPCRTR socket and send 1024 data packets to distinct ports to
fill the table until node teardown.

Once full, qrtr_tx_wait() skips the QRTR_TX_FLOW_HIGH wait for all new
destinations, allowing unbounded in-flight bursts to remote peers.

Returning 1 on every data packet also sets confirm_rx on each one, forcing
the peer to reply with a QRTR_TYPE_RESUME_TX control packet that
qrtr_tx_resume() immediately discards on lookup miss.  Sparse 64-bit keys
for 1024 entries can still pin multiple MiB of xa_node slabs as well.

> -	/* Set confirm_rx if we where unable to find and allocate a flow */
> +	/* Set confirm_rx if flow allocation failed or the table is full. */
>  	if (!flow)
>  		return 1;

[Severity: Low]
This comment is inaccurate because the table-full check above already
returned 1.  Guarding the allocation with
"if (!flow && node->qrtr_tx_flow_count < QRTR_TX_FLOW_MAX_ENTRIES)" drops
the duplicated !flow check, unlock, and return and makes the comment match.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229113122.3637=
381-1-shawnq1@163.com?part=3D1
