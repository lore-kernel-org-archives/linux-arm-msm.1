Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466551;
	b=yOkAo/0IWwi2Bk/QI5+xA3zD7F8OUhSLCgBnUVzN9bYjYnBfdex7LXPtqeLb9Dhxsi4W
	 VZg+IE2B9j7ODbDVgp560UojAfDFwBRMkhv2xAcAQ7e2SVBcc4UTJnpj3sjo0EVtj9lKF
	 8ih0K5CqepdqZ4WOmcbtwtKk7/KesctPLmNhCkZi//mtcxXL9xDsZuN2Z5MiWGk9ic0/k
	 2LSMDbAnz42hO4/m5tLCwayTh43rjugxFW0L4Bq1aLvDFSRQGiKhYebCKRBZ4gtwaqyNT
	 QsSkJpMlev/nCXCYGJPhRAHPufl3ckFl1deX464lAFREZqvDmMgkjgx20iVGcwh8w1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=wI4srzAJV/fyaxUYwCceGSup65oYB5n1Osq7IrlQSRU=;
	b=Ur45YciLlzIiyDZXtr2PduNW/I5BdD00CqoupCShzbbZT5a3jjCvRgue9mPrPg+IdrwQ
	 BsyYYO4+aR3s6iBDUrLaZlFUAqdgdvUdcnQ3fZfR6vJPHAvvpeYR7LEbBZh4r3xG8DVJ3
	 D8lDE118L0HnphrTxYVx3Nt/gXF4ZM+2HhHeyErnxNAyjxtqqI0smetSOGiv3jk64H8zN
	 12J2ZeJx3ox0eGd6pk1SypYuI9GoUEcDmOKkrzDaKNWlSkJSfY6hVivKwj+7zddWidHBk
	 FJrvhv4nheipRBuU9+9h/7wWjWvgxqhEdS7B3MzSeBfwnj9i7HY6LlUUFgCkawvTItw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jySBlLCT;
	arc=none smtp.remote-ip=209.85.160.199
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F970606A33D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 00:15:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F970606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jySBlLCT
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55dbf67a45dso2904401cf.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 16:15:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797466549; x=1798071349; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wI4srzAJV/fyaxUYwCceGSup65oYB5n1Osq7IrlQSRU=;
        b=jySBlLCTrI2tYdD6Y8hqtZ265vsphuD8wDeACBwkys0DUpgtVE157FSnbea8mEwWi3
         udUcUoQCtnJWfeMXn9H75JQ+G0P5TF+BPyuwdMuKXWUrvFB9aPlYCM7nHhnsNuVdKS4m
         w7y8F5gR0ithPnx5fE85bvFYe1b/FrxPiE7v1UWKCJP6W+Sq7ewQP/tXPwiMNzMzTt4A
         KemyOSRZp+av015hf9X96eXr1fppeAswnPA3HUn9I3Yzm4AhoRVz0cLHUeoqLUozF02s
         8z69eNnkYpMuBt87YpwjmXJ/sXbyz99k0FuQATnbpJsr+UWlH46txMM/mRNZy4OW1tQ9
         7ACg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466549; x=1798071349;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wI4srzAJV/fyaxUYwCceGSup65oYB5n1Osq7IrlQSRU=;
        b=UgscU36irssYv1Ma5UOfoQSZj8IQCa+VCQN2F37SYv9VgjP4K5WQOLcGOAVejz/3Xm
         zPwqSMlxDb6K4LXqyOmP84oCs3yPL7QQpcNScJCS+eKMzPDRf17vRiANOtlQ1hBPdPit
         T3W0oKSJ1qsO3BYFxD//tOBYH0zEfLDUVkyTNoJxMEKS35RYG76QghYBYwGo1sq8g1pE
         AHQ7pIHMV56JGXDejl8pDMHv1wTXNobOPebyoFDbd3ijy/mlxYmr5zci3UsxlNJmXz14
         2UPMy6p34KopwTk+CLnlT7gNTgFSWirPnsrKAoDt4FnTYMioxFr86CNGfMEcxjyBdikt
         FvmA==
X-Forwarded-Encrypted: i=1; AL+hErFDuIAFeGvO3HqvwOF9cRmjsny3kJaPs28lRI/W3ISTiKTbo3QF0mJe1vLQc2cjviUC2009g15oYta/Ppqv@vger.kernel.org
X-Gm-Message-State: AB4q+uH5EC4CCv8kO8zlqOCdv+YRdFQyhlHnUwi8FO22C3WVEB2G0YVq
	vslcpD4IOKZkTsmFlqvSBb2eFwvkyC3uF/mNv26VJytiPSQG91tqlU7upPusU0wwLRIfArCPsFR
	Ixi4MbM9zgQ==
X-Received: from qvrr15.prod.google.com ([2002:a05:6214:c8f:b0:91e:a5c6:343])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622b:309:b0:55e:323d:7828
 with SMTP id d75a77b69052e-5603ff9d1f5mr52629871cf.65.1797466548010; Wed, 16
 Dec 2026 16:15:48 -0800 (PST)
Date: Wed, 16 Dec 2026 19:15:47 -0500
In-Reply-To: <20261208-ethernet-nvmem-cells-v1-1-8945cd8bf343@telaak.dev>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208-ethernet-nvmem-cells-v1-1-8945cd8bf343@telaak.dev>
Message-ID: <willemb.17d233ba165a1@google.com>
Subject: Re: [PATCH net-next] dt-bindings: net: Move nvmem-cells into the
 bindings that use them
From: Willem de Bruijn <willemb@google.com>
To: Joseph Telaak via B4 Relay <devnull+joseph.telaak.dev@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, "=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=" <rafal@milecki.pl>, 
	Vladimir Oltean <olteanv@gmail.com>, Claudiu Manoil <claudiu.manoil@nxp.com>, Wei Fang <wei.fang@nxp.com>, 
	Clark Wang <xiaoning.wang@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>, Heiko Stuebner <heiko@sntech.de>, 
	Yixun Lan <dlan@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Parthiban Veerasooran <parthiban.veerasooran@microchip.com>, Inochi Amaoto <inochiama@gmail.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Frank Li <frank.li@nxp.com>, 
	Shenwei Wang <shenwei.wang@nxp.com>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
	Maxime Ripard <mripard@kernel.org>, Florian Fainelli <f.fainelli@gmail.com>, 
	Nicolas Ferre <nicolas.ferre@microchip.com>, Claudiu Beznea <claudiu.beznea@microchip.com>, 
	Paul Cercueil <paul@crapouillou.net>, Gerhard Engleder <gerhard@engleder-embedded.com>, 
	Po-Yu Chuang <ratbert@faraday-tech.com>, Shawn Guo <shawnguo@kernel.org>, 
	NXP Linux Team <linux-imx@nxp.com>, Marcin Wojtas <marcin.s.wojtas@gmail.com>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>, 
	Oleksij Rempel <o.rempel@pengutronix.de>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, David Wu <david.wu@rock-chips.com>, 
	Vivian Wang <wangruikang@iscas.ac.cn>, 
	Christophe Roullier <christophe.roullier@foss.st.com>, Stefan Wahren <wahrenst@gmx.net>, 
	Alexey Charkov <alchark@flipper.net>, Michal Gorlas <michal.gorlas@9elements.com>, 
	Marcello Sylvester Bauer <marcello.bauer@9elements.com>, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-amlogic@lists.infradead.org, imx@lists.linux.dev, 
	linux-arm-msm@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
	linux-mediatek@lists.infradead.org, Joseph Telaak <joseph@telaak.dev>
Content-Type: text/plain; charset="utf-8"

Joseph Telaak via B4 Relay wrote:
> From: Joseph Telaak <joseph@telaak.dev>
> 
> ethernet-controller.yaml defines nvmem-cells and nvmem-cell-names for a
> single mac-address cell, and every Ethernet binding includes it. A
> device with a cell of its own, such as the factory calibration of the
> RGMII delay lines on the Siflower SF19A2890 GMAC, cannot add it: the
> common schema rejects any other name, and loosening it would let every
> binding that does not narrow the properties accept any cell.
> 
> Define the properties in each binding that uses them, and drop them
> from the common schema. Those are the 16 bindings with nodes that take
> their MAC address from nvmem, in net-next or queued in linux-next,
> ethernet-switch-port.yaml for the switch ports that do, and four
> bindings that listed the properties as "true", leaving the constraint
> to the common schema. Each allows the single mac-address cell, as
> before. The users were found by running dtbs_check on both trees, on
> arm, arm64, mips and riscv, the only architectures whose device trees
> use nvmem cells, without the properties in the common schema.
> 
> A binding that does not list the properties no longer allows them, so a
> board can take its MAC address from nvmem only where its controller's
> binding does.
> 
> Suggested-by: Rob Herring <robh@kernel.org>
> Link: https://lore.kernel.org/r/20261208160129.GA411475-robh@kernel.org
> Signed-off-by: Joseph Telaak <joseph@telaak.dev>

This needs a device tree binding maintainer ACK.

I see the Suggested-by, but that is not quite the same.
