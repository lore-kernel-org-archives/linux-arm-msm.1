Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976826;
	b=ZLwsbihbdike6WayvOThnPS7BM55HPEer1rKqdll/9GgIq23D8h8jMFunbR9O06cSLf8
	 HfJWcpDCtQYrboCe/5zCLaEyomTVDHh0FtxWd392ZyO7do0hq7RiTzSXPotFMV3J86F8X
	 NBpby1XTM7wHr36dWMGxdq+LMVyUa8xsC6ZSBnX/VNyospP+VRVI5LV4/w/paR5gwdoVR
	 2rjVs5yCV+tyEPKON7BXbQSQT8fi00myPmNUCB8RHTTJpxh9CXAooymCDYbcqv48/ZnB5
	 yHFGw+DLa7OzgHd/RaUbQvFs+QdHFAGVXi04K5wFz5DZvSN9xrlPDIOTzKtj6fOZ56g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976826;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:To:From:
	 Subject:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=Gs5EegGjSfv/WIC9GqCwW0vjzNBVIDKr4XK5Egv9wyo=;
	b=Y2AfIeG098tGSHJu0klzsH4D8ks9tlNcLvXYmCluL056RMZiRxnVx/CqdUDOY5kOn/Yv
	 remDj2OjNU5xA5iclLT44h/ptT7W8VjKjTLwHWH8q8HWQEcBYsEbXqDrg1lAWpN6D7TXY
	 AVWNYd0ooHJ5PL0qqmvCcIiG3O0Iy2Tk42EwGfHiYmC7iIE2nszfCdEdxLhAvqhqEogGP
	 uAWDV8MJBqzU2FppoWACSx/5JYMXNhn14OcX9bFtogv/ZDhXa282aQcKpdYmaaCJCtLh+
	 S80w/3WRI4BZq64ngm4ujJ+JanO07Ir7+1+cwWiwOhCw9CjUXcyyUsKWjz0h/1SrgVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=EKToVt3d;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40774606A32E
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 08:13:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40774606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=EKToVt3d
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 3DEE1C01306;
	Fri, 11 Dec 2026 08:13:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3A39760223;
	Fri, 11 Dec 2026 08:13:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C3E7911ED0761;
	Fri, 11 Dec 2026 09:13:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796976821; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Gs5EegGjSfv/WIC9GqCwW0vjzNBVIDKr4XK5Egv9wyo=;
	b=EKToVt3dHn61TvEMx+QewiYx4R2YeCWNcukjy5I17j+lnsCZhDSVwiALnCWNpkV4/4Slr6
	Y8jrO650fnZDTerxccEiWHAm7QUMC3AJq81wsvKJcblq2uxIJWFflC07KfyO0WjFjADv5f
	9cy5lfaf1peSmpe6hJwc27FAw/G18tac5PKahEbgyL/CVXLABrzF0XNeqSsTvbt/AP6Uu9
	eS7++TsDsPl6lvh+3yVExDr4HEmFYmSX/kxzPX3aVl/g5pmlrNyTph7r4gcjGUDJmkny8k
	03x4ZUZanEWaXdLZJTeFtL8k3twbPd3P7Nd/X2qs3iUueA8KghrAWKe7gNNNnQ==
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 09:13:32 +0100
Message-Id: <DNHR471172NM.30CPAX9I2QXNU@bootlin.com>
Cc: "Srinivas Kandagatla" <srinivas.kandagatla@oss.qualcomm.com>, "Srinivas
 Kandagatla" <srini@kernel.org>, "Loic Poulain"
 <loic.poulain@oss.qualcomm.com>, "Igor Opaniuk"
 <igor.opaniuk@oss.qualcomm.com>, "Konrad Dybcio"
 <konrad.dybcio@oss.qualcomm.com>, "Alexey Klimov"
 <alexey.klimov@linaro.org>, <dri-devel@lists.freedesktop.org>,
 <devicetree@vger.kernel.org>, <linux-arm-msm@vger.kernel.org>,
 <linux-sound@vger.kernel.org>, <linux-kernel@vger.kernel.org>
To: "Riccardo Mereu" <r.mereu.kernel@arduino.cc>, "Neil Armstrong"
 <neil.armstrong@linaro.org>, "Dmitry Baryshkov" <lumag@kernel.org>, "Luca
 Ceresoli" <luca.ceresoli@bootlin.com>, "Robert Foss" <rfoss@kernel.org>,
 "Laurent Pinchart" <Laurent.pinchart@ideasonboard.com>, "Jernej Skrabec"
 <jernej.skrabec@gmail.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Xin Ji" <xji@analogixsemi.com>, "Bjorn
 Andersson" <andersson@kernel.org>, "Konrad Dybcio"
 <konradybcio@kernel.org>, "Abel Vesa" <abelvesa@kernel.org>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v2 2/3] drm/bridge: anx7625: accept 32-bit I2S sample
 width
X-Mailer: aerc 0.22.0
References: <20261210161459.642000-1-r.mereu.kernel@arduino.cc>
 <20261210161459.642000-3-r.mereu.kernel@arduino.cc>
In-Reply-To: <20261210161459.642000-3-r.mereu.kernel@arduino.cc>
X-Last-TLS-Session-Version: TLSv1.3

On Thu Dec 10, 2026 at 5:14 PM CET, Riccardo Mereu wrote:
> From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
>
> Some I2S hosts, like the Qualcomm Q6 DSP on QRB2210, run the link with
> 32-bit slots. The ANX7625 handles this: it takes up to 24 valid bits
> from each slot. Right now hw_params turns down a 32-bit width with
> -EINVAL, so these hosts get no audio at all.
>
> Treat a 32-bit width like 24 bits and program AUDIO_W_LEN_24_24MAX, the
> widest word length the chip has.
>
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>

Acked-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
