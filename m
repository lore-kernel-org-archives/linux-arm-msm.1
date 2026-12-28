Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461914;
	b=Mrk3Hx+MLYDyigCsL8dSEi1k0Kf6HVG7OBVvDdQ/KrVssDhWYkqfS8p7dLClvcDHQYs3
	 Ow9DKmxQcXyb5oKI5uYh6ikYLM1mAE+fZCeuOGKC9uEo24Vs6DNN/nVLf5d0KeOo9IQF1
	 hxuHx8N6I8ogwljS3DOvEaQMJdWsCWqcNmMZRnrCyhO+BDEIv9L8rQv5rrhYPbNJV3mAx
	 aQ9Q5TjgbM9jeqcwvF7MPVgH+/ssd/yaIUM1lw6SM8ujGwc/VmLxKtWDIKbTSqV7HQH5J
	 Gq5NHU078+cNjkm3UUn4om3YgjSnNKfpopqTyVNcLK0RD8TE3adj/xhrilQlxemehIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461914;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Message-Id:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:Date:X-CM-SenderInfo;
	bh=dPX+7EDUbdCfq3RY+yuRsW52KD7NaeVrTx99wvGY830=;
	b=KduMoTcnCvAXC7ZS/HIZQ0fqNoLIUOKrl82m0iBa+roKGL0OXd93Zbfgnl/JldlpwXP8
	 mVzxYX/hEIpsBS6c6KqMbbAHDVs2DqvDs8T10Cvzp0DV3HaC3/trLdobUkuELg4d3KG5P
	 N4+2JtB9i7/ZflUKTypXcE5h9ZBP7GLWpCUXJMhRM1nXljvVd1TjMd4n81PhscemFznP5
	 AmviH3jy2iloG63r9G0ay2JwJrBVjmbgFDRjJrdN+LohloHSsmMEDJsRbTkf3g9gJateJ
	 S9u5n7WnK2R0raQSawhArL3TNWFWDeJNpySdjKLGwbEcAFi5JRod04GTSXQExb0QDOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=T4DJfKWG;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7A28606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 12:45:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7A28606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=T4DJfKWG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Message-Id:Content-Type:
	MIME-Version:Date; bh=dPX+7EDUbdCfq3RY+yuRsW52KD7NaeVrTx99wvGY83
	0=; b=T4DJfKWG1CX9pLS1SOPu9/Z8K06vNqVMSbw2Vvs+dl7yRKYN+03hZ5NV8o
	vz6wPAlqw4OgYAWpuVkJnJwrs7Gk2FJ/ck4VsG6rqPCqgYgaZUZJANuVvC96Nxdy
	vqYQLoGG8kYSjUyXdXJ7ywiDsynpnU+CViLSG7Ys3MZ81PpLk=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3n9S4WTJrKkxPTA--.17645S2;
	Mon, 28 Dec 2026 20:44:40 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: alsa-devel@alsa-project.org, linux-arm-msm@vger.kernel.org
Cc: Val Packett <val@packett.cool>, Jiekai He <i@seaslug.moe>,
 ShioUmiusi <i@seaslug.moe>
Subject: Re: [PATCH 0/17] ASoC: qcom and codec fixes for SM8250/Y700
In-Reply-To: <03-audio-cover-20261228@163.com>
References: <03-audio-cover-20261228@163.com>
Message-Id: <retract-audio-lists-20261228@163.com>
Content-Type: text/plain; charset="utf-8"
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
X-CM-TRANSID:_____wD3n9S4WTJrKkxPTA--.17645S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUohFxDUUUU
Date: Mon, 28 Dec 2026 20:44:41 +0800 (CST)
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7Bjr72syWbi7pAAA3X

Hello,

Please disregard the series that I sent earlier today under this subject.
It included patches authored by other developers which I forwarded without th=
eir explicit consent. I withdraw the entire series and ask that none of its p=
atches be applied. I will resubmit only my own patches separately.

I apologize for the noise.

River Zhou

