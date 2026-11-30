Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046428;
	b=Vq/YcGTnWlPkhTL1tf0QuvqlkE6uYAwww2iTN30KiXRe2RBShCpW2OP7nKYbB7h+X1lt
	 CzYrmI91A+lWH7OVjzlO/C8hQnYJoD08RWv4lTwrkUnGG9CP1d3/u693ldoha8OUoVgQR
	 FSPttHf2eK4eXTC5vcT9kq6lVnC5AgXUaeUszIvYrEoyAUGZZqVj2ssDZYLfMQe+Df6zR
	 Jw1Hn1vBufMgsoMf2sNaa5E0Tw5p9Dc6QVEbZgpO+VhflTQUkVzmpsHHXwIitUlrzfWWA
	 F1PKSa+0mEKUM/deBCeZZLk14vfzWjz3oTRCdMI6POiDYiSH8a80CShhCWG5qDLCcnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=wBTPxC0PGPJb0ZzccTEatk6i4y8mxi4a8uE3Zjl+2mI=;
	b=eK4iZdGJHL7ocvzs6TBinz3IAl8Gi8lKSTYYWRNd25gjMIfoQhUJH26Ol6CajXBsd6nT
	 qk+ma9fe99vgnMYa4ivQUDTppS6ivjT0PBt4c5GROUowMTR2WqiFhDQ+tIIZY6zgm99+Q
	 YNYH0vcfWN4qbtkMjKREI9mOzfTf86l54v062mw1/6ajeDPEUbCkENMMc5YvcvGDrBGm3
	 TvhMNRWRGxG8X1j4Jkgc4o9furlxPf/j4tDXzbDOiYpTbv2eKaVtJQn8ihYqpnCFQhvgN
	 mBy+J5Xbr4yulD5THNUzpW/3IzLZxAPcyW4g35m8nmLKULo7ztHj5JXz3KEPUC/SB6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oZxu1jhQ;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA40606A337
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:47:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CA40606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oZxu1jhQ
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c4d28f75d62so1727214566b.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 05:47:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046427; x=1796651227; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wBTPxC0PGPJb0ZzccTEatk6i4y8mxi4a8uE3Zjl+2mI=;
        b=oZxu1jhQRjijKXbBrofObnKydb8cKo33xhZe5C2e8vtPOAP6/Kjwtwk/Btfz3BGJBI
         BtXG5tPISpJCvntQU7rRceEFhR8U4leLJMxUByIMTQ+pfXmY2Zb949PGdLMhFuF26H3+
         hUcDTHLhgKjhuNiqxqJo8z9evwu/FFvsdKVYd5Mn107XPZSZpACIlcrQwxp8trVg4Ei+
         SKzxJJ3aiv1t0cju35piJ/m8FmaCd8jzGSSBmKIhEbGVWaOB/8sI1vuZCfRaOs/zqO4A
         D2R8Al3A721DCnzRbZpTRmRspxM1cTu8oNd0zupiqDTKgcmWRajlpXLC6cklPgjqRhxY
         hjDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046427; x=1796651227;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wBTPxC0PGPJb0ZzccTEatk6i4y8mxi4a8uE3Zjl+2mI=;
        b=E93nj/rW7VSN487vGuTn8ApO3ozn8oDQbViH7HPI2RkXNMsXl6wnqziBGrt6P/RWYo
         KALeppUUo/qYndABvY0c3rbRqjZvx8UjJHhkDhRGp2ZAny4Nx3mf1k5pnXNT27ES5wOm
         buq1AlePy+sn/9pCvhK51vyetatvrUU+KrsGWIOPVhaKSHe4S4curW0v7CaPAMk1gsF7
         bgppUnGUPeS9yOuNXuXTIZI6Za2s2+exlrnm5La+8ZhQ095lXN6qn+AFcDJKqrNndCXi
         OEbltCndiQIelaNNkgudWo4kLufxLbBdS855WKEyLG5sefwFBixIWT7/T2awRXDSJqxr
         SoIA==
X-Gm-Message-State: APuU4Z9wx1AKo+H8BqJ1P0z45/hDXHswHUS7sFNVxCnTRvgvNR9urtLa
	9JpMKZiNkMybt9chrUTTuCmYf3dbBKCRQt4LsxxBDQlS8CaAY/HxuS6v
X-Gm-Gg: AZFdTZe7nBH4N1XhCybiAZy3r+jRdilJFg8m8na0xknhmH4ye9pEpi16of6uQkNGXIF
	tmpNKbjYXF7FFjCcqKmJA4wC+jyRDIcENdvIJ/bOtocWV96WTpCz36+M+0NznHdlObebZmgvYdX
	SnucojMZKCDocLrqSlghlKOcCbsMY5HwNKNE+BTJrRPLlKTgP9MNhOCs1aI2Zmi5G4S1em2yG1Q
	YpZfXU94g8OL9F/VtBroeACpceLqOQcczfEZlQOxXAnU0um40Lp1pqQGkAHgiEzxQRDRt+HIuUS
	oK03D5vKPQDaCKkB0bQ0ovaUHGZOFFWdiF9tDJeOi0VGA6IirDlgzn9Y1VcxX2X1bALPRhDOc9i
	1q0F6a614fDTyERqdktfo8y9jNfXM6PSDJERCM7Ltj2f/ZlE9EqmMjf8Tly0QsUBfTAMvIFsA4V
	MnHvvlmn1d/U/+iBOuSRcTXUlWkIbwKGSfKJmSnWE3khp3QiAlmvfaXMOjERKi8/7LSkliBsMw9
	Aqkc5n46hcptyZTZbiFq6AVUDdPlH5kKhcBx5y7W5j3/yEqZnsOZuKcyfizlir7IX6VehRME7Bn
	70Cs8TfVhC7bDNakBhzGgZrSPP0FQRyzHu8OYA==
X-Received: by 2002:a17:907:3cc5:b0:c2e:40a0:7978 with SMTP id a640c23a62f3a-c513aace8bbmr2473542266b.9.1796046426560;
        Mon, 30 Nov 2026 05:47:06 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.47.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:47:06 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:24 +0000
Subject: [PATCH v4 10/12] soc: qcom: socinfo: Add SXR2250P SoC ID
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
Message-Id: <20261130-halliday-dts-v4-10-8bd36ef89b74@gmail.com>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
In-Reply-To: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Georgi Djakov <djakov@kernel.org>, 
 Sibi Sankar <sibi.sankar@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org, 
 linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=1280;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=a5vn5DpVaT8mu1GOsOoTkuEehrYDYhqnWR4mvsXIO3U=;
 b=VU4PP8Xo7jvwC8NpcZuPR+Qbd352zlVm7J6d/6Wh6oVD11p6hMC27TlcC9zyFZFEFwhb/S3fJ
 ortYvx87E91CnpXGI4+dlQvDxgTzKbRt1MS0xBNrY+ixKuy6dFScRic
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Add the SoC ID for the Qualcomm SXR2250P (Snapdragon XR2+ Gen 2).

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 drivers/soc/qcom/socinfo.c       | 1 +
 include/linux/soc/qcom/socinfo.h | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/soc/qcom/socinfo.c b/drivers/soc/qcom/socinfo.c
index 18105ddcf04d..72d282f17b0e 100644
--- a/drivers/soc/qcom/socinfo.c
+++ b/drivers/soc/qcom/socinfo.c
@@ -529,6 +529,7 @@ static const struct soc_id soc_id[] = {
 	{ qcom_board_id(SM7635) },
 	{ qcom_board_id(SM6650) },
 	{ qcom_board_id(SM6650P) },
+	{ qcom_board_id(SXR2250P) },
 	{ qcom_board_id(IPQ5321) },
 	{ qcom_board_id(IPQ5424) },
 	{ qcom_board_id(QCM6690) },
diff --git a/include/linux/soc/qcom/socinfo.h b/include/linux/soc/qcom/socinfo.h
index 317dcc26c504..3a3d7c7089d0 100644
--- a/include/linux/soc/qcom/socinfo.h
+++ b/include/linux/soc/qcom/socinfo.h
@@ -170,6 +170,7 @@ enum qcom_socinfo_feature_code {
 #define QCOM_ID_SM7635			636
 #define QCOM_ID_SM6650			640
 #define QCOM_ID_SM6650P			641
+#define QCOM_ID_SXR2250P		649
 #define QCOM_ID_IPQ5321			650
 #define QCOM_ID_IPQ5424			651
 #define QCOM_ID_QCM6690			657

-- 
2.55.0

