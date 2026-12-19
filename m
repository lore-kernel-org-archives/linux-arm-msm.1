Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797719585;
	b=qddQ4tGzvsHOZz0bpdr6htRolqW1Kbl83pYf0eX68RPncSs53k6J6ts5xMNgqQhX7gAd
	 x3znPGzuqSl4G7LToiBqXK4X58a4sAPLocGQiT9hMP914HNJp4GCDOz21BAYkyhePmqtN
	 NwQTohtNRn71MJ/yjita7jSaLXqt2cxdx8bw8MOaZzYLz8ooTzAx8rdbCHPz8lwf0Udqc
	 IUVK+CMql5zRMdLuxn1nuU+NfV/m1eyqEdZcReh3ccfZ7pIvgUagX5r8Nho7pElxiAQia
	 905OsXc+al8vnnOPbzURoD1HBL8lBLFk8Yw1l0UXdgnWaWw9uMoKUPUL7eG8qHWJ09g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797719585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hnuYoS145yHIa1IZM5AJ+PIuQQn5U1GWnpFqJlOYrRg=;
	b=1XxFm5CeQFGUn+Uvuyaj1x3k78eiLUjzypCp7uW+RJoNWEpN4xTMOiCfn711Ill8viIK
	 +Deh7J1dEY6AIrdtM5sCCR/MkGqxA8ggoLL3xA01D4idSZGjpR+8u2M4V5xonxZGOfz+L
	 w8I5ipD5XeVldPBo3pMtwOPaElM57GpD4+qeK4na+V9DKs3bfOSHMMvuqYLsPUIQHvU99
	 Gyyf13OPYh0e1gNDeDdTkWeNaTYHGOWtV/RRHV2kUDM+ByTfFEJDIhL9jr6MovvEv6fRK
	 Ibc505AUuE7572kWDGlO/11KD+1ineQb2nwKaeNXC0fhgAos2pIDWdyGW4m6ZZwAKTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ct21/9+i";
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC762606A334
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 22:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC762606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ct21/9+i
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33fb4680717so5913323eec.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 14:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797719584; x=1798324384; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hnuYoS145yHIa1IZM5AJ+PIuQQn5U1GWnpFqJlOYrRg=;
        b=Ct21/9+iAsdOk0h75YxCskTMNtCFbCMs4WJKOX7njGOQ9E/JDaEPXkXMdxemV0teVD
         R32aX8NMTPUbHJlkFI718ONhHQjbesD5N0G0kKpmP3YFsgJfR0JqZcyfZtVvrjWvFzRj
         EVURWoZmnLFqclIN8/m88673KdwYaCPBJj/HuMnxA8MRF7D8ewIFlY6/XBA3TbHW06XK
         Gg1GcHFC9gbMNnB++8zv4t5bR/+HKQdzDJibzVFtZ1sBtauUV6ncQ18Vw2q0Sw4aKPZ6
         LPGRUyakOjMaCJMaQJ/mTSQ992Bm7maqinigXUutMzX+s30dxTNSaqkm8y68dtmzDgmZ
         gQgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797719584; x=1798324384;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hnuYoS145yHIa1IZM5AJ+PIuQQn5U1GWnpFqJlOYrRg=;
        b=oEDKQ9EaCjaFRohMuyO2SO348RbsMWzwnN1i2SM8haeIrKvAopI1rjerouTyXyKCR/
         B97o7ycXFrg8R5i6HNNkexDD+7QJFZM93+LKRAKuJwK5BN5N7RAuMwu8XcFD72OwF2bh
         GvvqI86BGWoEoevmsYqgLfbnIRro0IApxFGgRLUNcgy+nWOfnO9Sg2F4I+Z11cuGHbdD
         uSGXsVJMVTueBOnOamQWFKfoblQmF9xmcBIEP+3iHeAs8JkUEsaboqxDibxhurGCtaaX
         RIsS3QkvdWFlyheZtSnV8z3wBnKkLPsCiRc74nqn4RorJVSvOdlVFVx7ly9HdcXpuAIq
         jR4g==
X-Forwarded-Encrypted: i=1; AL+hErEwk7qlKfPLnMota9hbTybmEfCRUye5Bw+aLlLSMqIcaHtHjBMh+I9JDBbOdOLsc8XSBouNjzRDfG1TtqTS@vger.kernel.org
X-Gm-Message-State: AB4q+uG8eKzXtHafQNL3aiZlikGVK5/UjZK0iTbj3aVW1eUV/9cC2sop
	j+WEVG6RY74HidR2P7rs1fX+B6tBMHuMyOkfDJzLU1MbdIsE4+J2N10Z
X-Gm-Gg: AZFdTZdcvyAhAPg5/qTgyLWtwFrGNR/z4vYX7B9PGnDGS8NbOKH77twE/vUeXFOtSk2
	pOjcTLtxoSN7LWCaKTEbdYHLPCqCFM20dJlsjhCXI90NC0HuzPpXNscn2WqnOWidSVMuMHS4fxJ
	v7RquWho1CMC/FeiC0oLkAIbUNjsmqBGDxI4u+xSKs20QLStYxU8rDzSldhATwN3v8j7N4UswBW
	BYCTQOHEOFeRSX/p56hR9CBwLhnxAjw2ETyEpGfpvfvXVF01fo7zs3z2c6Y4gVFFcJ/7bU7zOrI
	nEwIqVqMTC90lATUaKAODMmAGbhh1c5tvytUiHJhMo+Zsuow3g64z8OLd7Lr57C/tHkJ53Y44ht
	UBGBscj1jVvjyPaF7W9AU0Z4NfFwCXphtlv+UomxqxOY0YrSVuhvSv3myzvtV/DU6XTsapBK9V6
	4U83LisyVGMrqwQbwrTQPLbEGPMDMBpZhPLdZd7tAt4l4GyvwwWVcHH0j7Ctb0BRI04+rbNhiKK
	1vxw2Fwe1nFmd0Etb5qsFCOTl+FbD9Y0y8J71oZmnYL+4rhpBnnP7ncQsIkqtkpFQk1rjcgTj+R
	gsWUDqisfpTph6cAJs89LWrypBG0kmLBhTahQUSKypaz+GroqDr1WUtVgC8n7gYACc6ALtQ=
X-Received: by 2002:a05:7300:220a:b0:386:ad3b:a48a with SMTP id 5a478bee46e88-38a9a33f097mr4517809eec.5.1797719583757;
        Sat, 19 Dec 2026 14:33:03 -0800 (PST)
Received: from liu-logos ([2400:2200:9e1:4098:a78:170c:5621:873])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm9613844c88.1.2026.12.19.14.33.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:33:03 -0800 (PST)
From: takanashi-tetsuya <isenasakujp@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: takanashi-tetsuya <isenasakujp@gmail.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] arm64: dts: qcom: sm8550-sony-xperia-yodo-pdx234: Enable the GPU
Date: Sun, 20 Dec 2026 07:32:34 +0900
Message-ID: <20261219223238.1640076-3-isenasakujp@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261219223238.1640076-1-isenasakujp@gmail.com>
References: <20261219223238.1640076-1-isenasakujp@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Enable the Adreno 740 and point its zap shader at the image shipped
with the Xperia 1 V. Use the Sony/yodo firmware directory already used
by the DSPs on this board.

OpenAI Codex helped port the DTS changes and draft this message.

Signed-off-by: takanashi-tetsuya <isenasakujp@gmail.com>
---
 .../boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts      | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts b/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts
index 78e7cc390..37747a72b 100644
--- a/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts
+++ b/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts
@@ -469,6 +469,14 @@ &gpi_dma2 {
 	status = "okay";
 };
 
+&gpu {
+	status = "okay";
+};
+
+&gpu_zap_shader {
+	firmware-name = "qcom/sm8550/Sony/yodo/a740_zap.mbn";
+};
+
 &i2c_hub_2 {
 	clock-frequency = <400000>;
 	status = "okay";
