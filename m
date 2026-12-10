Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914587;
	b=j7I/rdHQIdSLexhMvJT717/F8EsBqgHq1e4Kq0QTyEEetuoFHeyVc65QW+loN369y00r
	 P3OiuZnvkI2s8pb96DTNiJFfq5h/P7Jl8xcdfduSF12jSPDfm1ULr3qyxj5/npEEhdzT+
	 NsJdUPDoyXvw1oMdl0+OXs43/b3NVmoM2X1GrC2FpM5+0yRcuONfP1nQlj/0R6p2ut0dN
	 ErfKWZlL8p+Mx9ewQ/1c2RplbWq8JJ7fQwqY24+oZQXSH94jMYbX6NGfVMHZEjUeJNzsH
	 cB2r9xCXHCndfQ97nsG4RXTXeOTPoKsp427dN5IWv2mXQNKn47xgJmzL8sadKjaXfAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=oKGWDYXz2y4kcbEVHcykQqRwlHXVLe4WhXdg9CRupkU=;
	b=d2/Npb0PgqzRoM56oWTCLumAY/0BLZirLCAp91YD5jlJ/qOt0PJaCRlZ7OFkA/ZrEO6V
	 4CoMid0AHmtpD99kb+qoa4pSdS4Tdd2wgTh7Kysf0NRUAIR6hGC0cPNSwUM/fIWqGJd5s
	 KnZiz3YJO7iVgGvdSKsXTDUlpzWY5fOPh7kD/vAY4iR9Fbajz3UmrO52pQyi/tKSu3dTf
	 OcJKejp1DIlDJvC6fe5a5U3ZqJ22+2X/3XA0T5FyRLoIHdb49Q0sx1x0SserovxPBXmLz
	 QXmgWMwawovZnZY8Vi+ZBGSPV/k+EGi1TwNe5V1QdwhUVQY+LIhfvhXMkU7T96VJ8CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=q3lxTaD4;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BD6F606A338
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:56:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BD6F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=q3lxTaD4
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so15462755e9.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 06:56:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796914584; x=1797519384; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oKGWDYXz2y4kcbEVHcykQqRwlHXVLe4WhXdg9CRupkU=;
        b=q3lxTaD43uYmq5zNkUpO2aFpFERPs85hsZd1KH35HoqdpnbbsSC3vOigLRY7zL2eEm
         k952MDRx32+3RxXCz54qD9PxoQnGiAxDbMs8xUniUdQti9HDY6ng1jOkNIp8hRNfYf2A
         gc+vjF6x7YW9CqipvO6cZR0GNLWL+Xib6jR1ztkAjNnJ4oIHlEhozNnwHFJD68AxbbDa
         h33qI3sWT0qXBp0BlLXhQF65DTyHYLGZ0qr0VHe/ZOb3MsdKsGmkuobtH8hXgQSf0drh
         jiH4XguI8hZEx5uQKwGKNrZ0YaG809gQ7LwH76xm8BPvRnB0tOD7CF0/kX4/r4WWLBir
         K3kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914584; x=1797519384;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oKGWDYXz2y4kcbEVHcykQqRwlHXVLe4WhXdg9CRupkU=;
        b=pszuERh46NRpD23xZ3g7Wci+KMCBtBkjorzNIAEaQcwtmTqHHjW6aJXCzHOeyNW7hX
         pWOn1g6+RQpx+g8Dz1xqAvlD6xqCacXqMGGaabo/NPDQ32Hen3pJ3bXqM/LJDsDuYz2R
         0qRLDB91DYCC6gqn4mTT4DTbxOH1rS7hH8mrwAW86mpoRRSGO9FkQ2i83wipMa0JRjPq
         NjByasHTKQoSZfTMXNXUSe8rgXfQDDbKWH/jytahfeio18h5SFeuQDXX51j1XALHdG4S
         eDbFOZEQCZOVwBLznAaeFOe2so1pf2V8TR7joAGmYButL5xd48T66gF/d5oRC+lR0KpG
         soow==
X-Gm-Message-State: APuU4Z8PRB4A9UqTCn9XDizGr+Nw02Ez2xa+IdESS5B5d+dhxkTalt6n
	webGv6TbVr8wpiKCVikMWK0Z164Wsraj0GDQeVcQtx2JHTjw49tKBk4lx7TI2QT7B71Mp7kpgSz
	3gDXp
X-Gm-Gg: AZFdTZe8NcFXSfJitKXAcOkHSsSfwZfHOo/r6fn6+DLVPfbGqA83weYq3Dj8zhRVlcL
	LDW7IYT4kC3dpVeZLHS8pxnbEUNYbIDqDbBs0jLmLmUVUKW077fr14t2HaB/jd/lBirtIgtN5zx
	LK/TiEiSo6tsPtC971tWt1Z0V3j6uvo2JSO/xNcdW/inGuEknOehZ8vSj4dF8WzWU9PyasrxBQ7
	heGMzl8Ev90YsEQqERxyysr5xsT+6Yavi8z7QJHGN5Ze6aApeDUNJLocsBOq0N5Ge1QNaF82S8r
	OoA6f08YXgVos4oPZvRsYbC/GpIq5RJrR+5+mjaB6dbbl4iTqaIjKDGoS0ogKXXDlhVxSpxxfBQ
	CYMqE5twwXRSpJM+6DRVNbaDTugby8E9BSKZTdpN1ew/jQcPf4GQIb6qYCHpHcaUt4fdwqZllBy
	+ahoxNfdzf6cCcJGf0ginsLBtJyu3K5JxPcM2r7TyXMrGbvbOc58JRhW4iQvzHdTif4fnA5Dv6f
	XgIsFozBUSo+tghPpIfq1rX9Gn1necgM16hW2W+xHlGnSbtI3CBH+UJMTlTx0ngN+a0U3w8uuXU
	zy3j/7zKnnax2ZuVT0DFGRJ/ZhuMmoDNXBdaYHsMcQ5HD8abYQ4=
X-Received: by 2002:a05:600c:314a:b0:4bc:ae4:81f2 with SMTP id 5b1f17b1804b1-4bc0ed12538mr113859645e9.9.1796914584537;
        Thu, 10 Dec 2026 06:56:24 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a019dfdsm72306135e9.8.2026.12.10.06.56.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:56:24 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [PATCH 0/2] arm64: qcom: sm8650-valve-deckard: enable the MAX34417
 Power Accumulators
Date: Thu, 10 Dec 2026 15:56:17 +0100
Message-Id: <20261210-topic-sm8650-deckard-iio-max34417-v1-0-602e53b62f57@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAJK9GmsC/yXNTQ6CMBBA4auQWTtJW1pQr0Jc9GfU0UBJBw0J4
 e5WXX6b9zYQKkwC52aDQm8WzlOFPjQQ7366EXKqBqNMp41WuOSZI8p47JzCRPHpS0LmjKNfW2t
 1j860IZyM832wUDtzoSuvv8dw+Vte4UFx+YZh3z9lgjk9hQAAAA==
X-Change-ID: 20261210-topic-sm8650-deckard-iio-max34417-523bb925a7b4
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=702;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=6QXzGHgOySd6SVOEkEIzkckhMewuOB4w/uBENE483ds=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGr2WvZEWpuUzb4iHXmXbpEmrGw96gfXQKkKUvGpj
 W3+qpHOJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxq9lgAKCRB33NvayMhJ0QdTEA
 DOx4AZEqVyn5zty53B5AX5pPs1JmORVzF9l0rYJfe7nTRaebF/xXUgXG2IqnRYFBlP2+pi0psFanW3
 /ktPcU0CvYESrdPN/+StlZCfXVSECykA/PXTlEl+LZTNG8g3Qw7t0NUM7dJNkVYmdylAuSCdpmTqsh
 m7JewK80f8B2djH36Ac+70goAP3vFKlLe8JfLDNhIZsqtELIo6r8Q7jpqHcMv9Ufu5nz6QzPBXt49k
 d9T2OrQhEMowwAQ10QzXso1FRJGoGK+03LyDLFBWMaw7XlAn2wmtKCs9q9V7KK8eU3NnMCl9OEpbtc
 AUC1g2AR30gQXs60fkqXqjlNKpVZhN7EaVXqgDP2YPK8VQUckALcYhsoLTRyQ172cjyWtfKrmFaX7H
 LeAf/yvkMagPGbClB5dPF7feT73RDP3mh2ViZ6myUtFc8JqULWOHN62PZ7e3N/k8dMtlnvNYikmN0n
 uBRuVrAp47dJw5KogfFlaobIDzYCtDn/LcTz/Fz3YUVJwOfqR8o5kUmu0w95QqJor7/TvRk7JJLtDf
 1t3s/iCwFcqfBCSzloIQ7kcEte8SuvjZTgeoqo6akNHGDl2W3AbhEURcq0Tra5eTARtlVt9J2XXxg9
 f0X+X6XpHSEwCRe3oE0b+JMI9b65cKEbQozOd3zY9O2wa3OlKfV6aDKU30Rw==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Add the MAX34417 Power Accumulators nodes and enable
the driver as module in the arm64 defconfig.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
Neil Armstrong (2):
      arm64: dts: qcom: sm8650-valve-deckard: Add the MAX34417 nodes
      arm64: defconfig: enable the MAX34417 Power Accumulator driver

 arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts | 101 ++++++++++++++++++++++
 arch/arm64/configs/defconfig                      |   1 +
 2 files changed, 102 insertions(+)
---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261210-topic-sm8650-deckard-iio-max34417-523bb925a7b4

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>

