Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611999;
	b=gTg6z5RDezq6a3bwvMsyI8spDdVIErgKfyeVGe4LO08AbTdOWh1e4dzMRsGzzNFNSv1G
	 EGAH8u7oeevNd2Mb0cxa/CX+Z7OF8pL7RFAvpLB7kd+PDrJXRAoRqT5imYIFgy/ZEBaQ2
	 h4BCHTVQby6TpFaxQSAKvXwdToM6w+ZfOJnNNgo9kyQYE/L9ay+MHcrezGiKjonCnL45A
	 tcByNRfR/aipGkwl9sAbdrEaAZbn/nOkT+iFk11OzRymofguQULiBTwkJJrRZu07Lnd3Z
	 S/BB4LTEtgPJcrhd2WlhRbYo32+GyYaS1WEwzK3QSPnp5iJw15M/YTSdRehuH4P1sMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=vRTEGQ/IX3GyMWGgV79I6zZCZ1/jVnM14bBNO9frMEM=;
	b=lsHdvwl67nLloYGWDjTgqNQ3WNaWKRooxT6jy+mYzE9BY/2M6rE0LXmo1c2OtM4n/0oa
	 sAnthb6OzIR49X6VmGJaoudH/k0T3OeVCys22EfL+USMewjIY6zqiv0wvwFbysg+lbOpR
	 VcANiWShwwOogjcc4vqnNPGtA6acj1YISP+WY82QH/IJMGeSfMNxCIFoMshHCnLGpdlPm
	 x4nq3OZjyMbliFYo7I7zeZHMylWYodSX9TOqD+K7/WOn8MLgEz/1dTDNy7d0axPr2K1KY
	 if7uAHJAorXRaSWaxP/arGJ8MGS0Z6od4+i3Ilfn86f3hHUkt4tq6YQIy7ficuqHY0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=ArzpLSCn;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B99460A263C
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 16:39:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B99460A263C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=ArzpLSCn
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso379835166b.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797611998; x=1798216798; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vRTEGQ/IX3GyMWGgV79I6zZCZ1/jVnM14bBNO9frMEM=;
        b=ArzpLSCnKPzn6WDN8z2usH3aG/+GjW2XcySC3Onuo0yCxUNM6Nmdyo1NAiVsYToQBH
         FlW1HlgjkLlGCUJrd2m463QdG85kaDnnlIpODZeFo/2pgWoDWoRzTRcoocKzB3KAjV6s
         qt+VFftwbvc6qhosOB2zslvxo970W8zJnh4IuQSIOb3oZOd8yJliWmN5VIKRhXm3Yq0I
         p64v12Y82dNWN/n42m4BfkKBA1hr/S1W6diiyfzVAnMjCJEh3JklZC6m5WxyEPj3WB1K
         9T2XtHptKgrzKtpbw9Z7Wv91R8XpZ5HQXCGrFGcSvtxPEbrdACCYPL2Mo1NkhYCJv14k
         FkJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611998; x=1798216798;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vRTEGQ/IX3GyMWGgV79I6zZCZ1/jVnM14bBNO9frMEM=;
        b=miBnv8xMrLY4SK/CNhDhJ1RResueurpgrO3aFIQrMbUMIWyefeRiHbzf1DNU0s15p6
         P/PuHs4jTYHbPl1bt76e1jgL/8r8t0ZIZLBEqG7iRQHqJPRaUplmFSg4ZOaSnCF02BXi
         RoIAvXXep7tWGC1CD3YX899NzxMr3oEwp/Es5NdynErs/JmTqvreaW2rx3Dn/H6pSyH8
         0I9g5Tknq4kaA3yakFnRJRz1OG43vziJpWSlj/mcOnfwo+p5dFQdHaRv2sZjEHi+sHrX
         fJkrJpHcnf7IPRQl1OkE04AFiKvU6aZtvm8vuUpqg/o6V40cHOV/AcZOOAcCNhdR22CI
         8GBw==
X-Forwarded-Encrypted: i=1; AL+hErGC0A/yl+6UrTu1pqmkvpJtxeWmIJJOY/18M8OCKgK3yM1wrG2EpFQcxJqyPfDgLthrf9n7c0ezkTYh5coj@vger.kernel.org
X-Gm-Message-State: AB4q+uHoaTklA1oinaTCOuDuhey5n8BpUpDtNl4NabjUatkeph3YJNeN
	BzXv+HerEs3TTwuuRimKIHXMhU0VT3ymSFeMywF782pZcnLJtgz3dp+9YTBjMqNEqc0=
X-Gm-Gg: AZFdTZcfat/Q9z7nRM2SJ/Noc8dCRk6KpOcRZC9Kfrol9h4gjKVbp+PbinXPx0Cv218
	1/ueuimcT7BSC88f7MgzR7lJVfMcWkVWgIDBIBZU45N8yx2Qk7ZRlp9T/+IZFFWgUyhYduldnQ/
	ZsyOJc9EnLfIVbZkDopgFMbhxNG1AWEK7DawEn9dzxvir7BUfqiD64hCcfgJNfazcu1R/DHXkIx
	ZnnXkdTjnSkRMqVB9yFuRg2WPkvsJC+wSELztigGdiTwmh+oEXxMv4WK/e3yxe7v22RZjlygZ06
	+IG4ziPFsBsAZCzwlHeANmumr573L0KTmvI5WlLcawpu9n9uActvIiiilN9JHR9xaa98d2Ov1JU
	AwBhTkC7tORq019r/EzTaROfjXNStKrK3o5eTNEj5tHv6kCKnL/BgWJ4ucmuh+n73wfahw5p3Me
	a9dOPnHythKy67UlbN2Yru+7c65laGv0Sd5Y/o8FAjpDPLFqO/Roo+UONZZeOpB8Q0LuDd6fGn7
	qozUjFPGiv/C+ta9waAjd9/RQDBrBzn8chTw4PdNsK8w6ENFkGydUFqL/4I8NcpOoelCj2EhnMR
	KDrd+WTijJGD8bRUNmfIR9Z3tBXvqmMWQ0QmikjTO8AJSNxQvaTognTNUd6w6NpQONOjPBEBxqD
	aPBjO1dtAT+hHzrZh9kxQRp0g5Mn1
X-Received: by 2002:a17:907:9624:b0:c51:cbde:cbd7 with SMTP id a640c23a62f3a-c56a356b625mr473095566b.17.1797611998003;
        Fri, 18 Dec 2026 08:39:58 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:39:57 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 17:39:46 +0100
Subject: [PATCH 8/8] arm64: defconfig: Enable Pixelworks PX8618 DRM bridge
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-px8618-v1-8-ec6569ea3b1c@fairphone.com>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
In-Reply-To: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=740;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=MHfM2pO6WfAvVVaXukpgds8K4hj8Z9/KKyfitRzX2v8=;
 b=kv5ynzZ8AtzxFoBz2NgQtZuVTfqDMx9nrzbPzwfCj6N9Y2RUrCV/Nr9lYdTYlGD1HnXFm+QGY
 OwXxPOy1pe3DkYecw1tax8WqsPlbkAalBxtgssntyP3EMvA36cQTr3k
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

The PX8618 is sitting between the SoC and the panel, like on the
Fairphone 4 and Fairphone 5. Enable the driver so that display pipeline
can probe.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..5b96c852b4d9 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -995,6 +995,7 @@ CONFIG_DRM_LONTIUM_LT8713SX=m
 CONFIG_DRM_ITE_IT66121=m
 CONFIG_DRM_NWL_MIPI_DSI=m
 CONFIG_DRM_PARADE_PS8640=m
+CONFIG_DRM_PIXELWORKS_PX8618=m
 CONFIG_DRM_SII902X=m
 CONFIG_DRM_SIMPLE_BRIDGE=m
 CONFIG_DRM_THINE_THC63LVD1024=m

-- 
2.56.1

