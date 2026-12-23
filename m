Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.105.35.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020056;
	b=iISpcq2rkBBZPCiUUF7qT6dxg6xV5du7EwCCz/ywRSo3HZX8+2fmpOlC1YsWB/x1DHZz
	 OqSTXCuZGk/+EtZPkIjwJc88F8pwnjpPNkwFS96gedi5YFI7pzHl4amuiH9tu5JR/K6F6
	 GQgP6kwKJvg2kV15ffINcX4pcyYgpsZQ8o8TtE5nCZlpVJSJ93VgCitbx5mZrlCUi1z8O
	 zdKZZSWAA0VatAbL9Bg/Xx+RH0AWtUN64KmGEEePKay2ZXrbtKZ3zuAWGy5WZ6+nn7Dwm
	 rjRP58uPoSOSsYY+/AQcl1k5dUMB39FLTCvogSF+gl87lA08W9A46fwTIHd/PZ1DyPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020056;
	h=DMARC-Filter:Received:Received:Received:Received:X-OVh-ClientIp:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding:x-ovh-tracer-id:
	 X-VR-SPAMSTATE:X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=2i6hPmv8Jr/DH2d9+k29tZVffcS0t+oIlD/H/mB2cLg=;
	b=SHiBcrxOTdAg86xYJIFDTZUZT/A30OFmMgodvLaWGLrS79wfSiCAgipXnNFY/VuJQlLz
	 5rFTwPy7grhhDX2ZGyUTvF9kKU9agfXYg/9+7APXMDFQR2lgChwqWiQE5bSUj+XVfRWgQ
	 IKLDGNxv6pLNf9n8QZL2Gq7UA4IUnOLAuAequYc6AIhA3X/L0hEWC2ocg+R8zN/0Q5+qv
	 6oKTjBU3MXGXrtVCuMBaiSATJKRUlviL47QsHeWtqPfB+yOCNR0YOY8W64X0WPlHoDuZo
	 Vs79jNWv5hvSO5PdrU/ZLgc+cilRlD2rH6CKzu5wfcQEJQLuIdsYh9l1QXcYwqIc/pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=rapaille.org;
	spf=pass smtp.mailfrom=rapaille.org;
	dkim=pass header.d=rapaille.org header.i=@rapaille.org header.a=rsa-sha256 header.s=ovhmo349621-selector1 header.b=CVVJBEUB;
	arc=none smtp.remote-ip=46.105.35.92
Received: from smtpout3.mo533.mail-out.ovh.net (smtpout3.mo533.mail-out.ovh.net [46.105.35.92])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84FB0606A334
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 10:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84FB0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=rapaille.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rapaille.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rapaille.org header.i=@rapaille.org header.a=rsa-sha256 header.s=ovhmo349621-selector1 header.b=CVVJBEUB
Received: from director2.derp.mail-out.ovh.net (director2.derp.mail-out.ovh.net [79.137.60.36])
	by mo533.mail-out.ovh.net (Postfix) with ESMTPS id 4jvSDb19txz5vwh;
	Wed, 23 Dec 2026 10:00:47 +0000 (UTC)
Received: from director2.derp.mail-out.ovh.net (director2.derp.mail-out.ovh.net. [127.0.0.1])
        by director2.derp.mail-out.ovh.net (inspect_sender_mail_agent) with SMTP
        for <bod@kernel.org>; Wed, 23 Dec 2026 10:00:47 +0000 (UTC)
Received: from mta11.priv.ovhmail-u5.ea.mail.ovh.net (unknown [10.110.58.142])
	by director2.derp.mail-out.ovh.net (Postfix) with ESMTPS id 4jvSDb0Ftjz2HL7;
	Wed, 23 Dec 2026 10:00:47 +0000 (UTC)
Received: from rapaille.org (unknown [10.1.6.6])
	(Authenticated sender: alexandre@rapaille.org)
	by mta11.priv.ovhmail-u5.ea.mail.ovh.net (Postfix) with ESMTPSA id 2D8882643446;
	Wed, 23 Dec 2026 10:00:46 +0000 (UTC)
Authentication-Results:garm.ovh; auth=pass (GARM-108S002242de7f4-80ac-464f-8a16-2f94b7e577c2,
                    82BB309BF8BC57A3F30C8689C060817D1C15B998) smtp.auth=alexandre@rapaille.org
X-OVh-ClientIp:178.51.216.95
From: Alexandre Rapaille <alexandre@rapaille.org>
To: Bryan O'Donoghue <bod@kernel.org>
Cc: Alexandre Rapaille <alexandre@rapaille.org>,
	Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Stefan Schmidt <stefan.schmidt@linaro.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] media: iris: don't restart Gen1 decoding when the sequence is unchanged
Date: Wed, 23 Dec 2026 11:00:37 +0100
Message-ID: <179801979394.1048386.17417725985112677275@rapaille.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <7e196197-252e-41ac-a793-bc716d18e3a5@kernel.org>
References: <yY8yHndl9ce3farLR__foRnCwK3cSxf7von4H1PYgjP5YpHMS5AZAnILIRhLiJINlh1Ajctz0Bfsz6UmVCNEFw==@protonmail.internalid> <20261223-iris-gen1-seq-unchanged-v1-1-3daa31ff751e@rapaille.org> <7e196197-252e-41ac-a793-bc716d18e3a5@kernel.org>
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
x-ovh-tracer-id: 11227192398741963049
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGzZ1eVmSZae7hpIyQu2Emp/5wEGgYj7yHjaGpSWjJMyhScNoXJtlziGitB/3R4Sz88IO5yiLefYIJw4FQUS3O9wGp6jnv3NhAM2AE3xMn5zO6yaC7JbDV1Z13Ad8B/CbG4TWSdQvOLmCwIC96a8WsK7kRDGIgbvIIwq/bm81s54I4jF/gzvkK+sn1utsyHtGWuXAufaxh+06pNvl6Mvj2/ley00FagvH+2zl2gn6QZx9sjm2ldv0DNL+HMNnERrpFQydb90665cKpZBJOZG9Wj9l4M+M8YhH8BLQciiyRZq42FELBPWXZpiN/gDHk/85MOgBXixgF4MTWERlLiFLXNifja6Seei3wGxOzguhPLT/34bAKJ2lVAugBSLpKw0pRc1QXq6wAdudDnZqE1vlv7zLoo9ZLKe90Yw2MIy0fcRcALMHLVLSe3lDHb96OsReD8nLskS75UUhq52Y/Lxg5iXYM0L03LmZ10R/taALioYFVOg8k5Qh/b1+HnziKZEfbvEtzIvXhVfZhocZSLQrDSwSXfWzYv6WvDO8JSEgX4NOn+zhWG66pcgtsoj4HoCnXEBPJ3c+Pz5rsrdt3ME4SPr3QS3Un95Qn5+WWHkOHsmZBYajK+uP2oz2Evf5aO/DIvkr4umN82toBhYqYCt6U/RVrcIkCeyi6S6LfCZHYqUQ
DKIM-Signature: a=rsa-sha256; bh=2i6hPmv8Jr/DH2d9+k29tZVffcS0t+oIlD/H/mB2cLg=;
 c=relaxed/relaxed; d=rapaille.org; h=From; s=ovhmo349621-selector1;
 t=1798020047; v=1;
 b=CVVJBEUB5W0BkkwAMwy8X/r+dd1uk9kXgxWN585hmy/HsHCqTajoEOVWp9ARPiPxxBqQxT1A
 G0YjxtTJwH5r7WKlR+5gjU6162vIF7X6WZtqDalnE3f5UkNe8zdqUeNpqP6LkWku5IhMy1xU0T5
 +iurRw8vm+F8M9Lgnoh0mOtnZ8qq1+39DDFFm8Vb3HAflRi5l6YDUZRzfa2JmcmNMrkU3koUK0g
 6PER/oZKVSof+UVvEKYHMudkn72bGdV19PSyiV3eE0NoNHDO6U+3HOgqTY/vdRbbF5V/ATUZ67W
 uE3ixPDc86uWGKxptAWyRuGKCIKYeEy7YUYpv5x1ypZJg==

On Wed, Dec 23, 2026 at 09:46:40AM +0000, Bryan O'Donoghue wrote:=0D
> Functional decomposition, control flow, if/else whatever but that is a=0D
> complete unreadable splat.=0D
=0D
Ack, I'll split it in v2: one memcmp() per struct, with early returns.=0D
=0D
Alexandre=0D
