Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269251;
	b=tKgmQtM858Dmig5a32pC1W2jk3SlKEBHbndWrtELtaA2riwnD8waR3+2mK6MQFUgtyrN
	 Oz+dE62yBPREETX9Ng5EIJDlIibkiKl4m8SYmqnHLs7ofUfLsoqpQSUS0c+Pgnz0iduUY
	 meEq7jN6vxycLOJIVV62DCNmSzl9SKjpnHZhKIVRqVCO83xnm94XACFcMdiw4A0APt9rK
	 jky+8mkRvahE4pkcaWpmf9VSCXwFblEb8TrdleN9xQgt2A12Rh8T/ov2MYVLkQr3s/TTG
	 Bcb82Ne6G1/oKVe9EqoMz93zEGMJznP4AFoHbQM90R0KHxqyvgGX3YltkxnNJRcYrTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RFQMpccNFnG06eZPwJKQpgaOj4dGGDlgIRJlj7IyL24=;
	b=cGxFOlR1P/cWmJZpBiQsT1Xq2auz65U9+VcQkjgL6Q6b2cSz29RYH9Q3SJU+hK/WC9np
	 1Sj4qpf4OaQkU4R+4jPLNYDyBnXx9yt1CcvcqVJqazD/1dpjMRI35xhvmyV8td6Qpr4Uw
	 AFBWQs4d7ksNzSBiJ62CD+As8I0gzQSLo3SvygtckIVt6lX3TM/oI9tERcsIaqUd8ODE2
	 sv8P0W6mFPbd/5zDg8y5CS1AN7n2282aDHwfyHCD2C4AIsgKLhY2FLZrl5urwdF4s9ej1
	 L/i1S6FsEpTXwGbSLEAzJ9XDC7IghbtMmSe11rVMnhoVDuOV48aa8dyQigHBIOB3+vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X9pB0U1j;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F7B606A33B
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 17:27:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60F7B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X9pB0U1j
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so4010242a12.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269250; x=1797874050; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RFQMpccNFnG06eZPwJKQpgaOj4dGGDlgIRJlj7IyL24=;
        b=X9pB0U1j3BJLpPFR5Am21M7D01b6KUq6ajxTh+4qPCQt0D3Fer7KefnZtApFfLWyru
         K5X4JTf83+R1OocqYyR0eT0UokHhedG+ruee5ZkoogI2OgibiXpXWseEGdtoGUzt3QfM
         utbHhAWECyRNHepf7+twtuAL1eVRsyrIJR7L+oDIstkrjmKkJkEXLDGcVAy7IiggKvUG
         xz3QoWXGSgO6a8NFDxeY5+t9PJJqi4OnBQIyrSEUSAj8HMqSBXuRSMUb9hoLkOuk077P
         plq6awkjHinY4J1YW0KVbR8v4z5OjegKDP3hnv6Ti81G6vEiM6f+/ZEeIDsDbi6XYgye
         t3kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269250; x=1797874050;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RFQMpccNFnG06eZPwJKQpgaOj4dGGDlgIRJlj7IyL24=;
        b=HqCksNzsD+IuDaBblnUm2PDLlDJQsEzkAXGZYOI66ITQ1VM9H3suWC7/y0707QALnu
         NhG9slsnQPlkLIo73VtpDxUXOq8eEzIdGWIyhA0eYDLJazQEj0FG+2Ux3FERmifk9dn1
         bhB5Rx/iEIQqaR72JkUOgCOn59r1pN773dYj4xzFh1iVfizxgZu0tiZCgMHinoFDYSMj
         y3D78HUSoDUQkg+9840GNosPTBprNqnHUfw6q9wJUT1/PVDFBtyfSu+I+x1b8wKJOdj4
         k/9SJCnDi7JAD7A5umMKp/Pw5qWoNOPywo1H5GkcbJZTix320rpK4qWTWJ6fQsHJGeSV
         U69Q==
X-Gm-Message-State: AB4q+uHccaZIK97csFHJJ/06C6vOBeGDKQQaelQmif9h8Pej4dIRp5i+
	+4MGbFsBiTCt+cu/HqozXUxz7t/sBG63f+0VR6BpAh/OQ+rwr/ZtCwCF
X-Gm-Gg: AZFdTZdH/cnqD0CssFWMhKWuP33DtuASfKxI17S63E8aI1Qqs6EJ1SToXl4vdkzoRpw
	7ezYRZye7iU5TYZUlSMzIY4UqEK3th9rVtQo9HQFn8AyGrwNSz5Xlqz+2XWhjuAs4R+4/cExUb3
	ozPMyWboK49kTKvzc+jdkaZtuaGlSLZnzYnkIsv3Kc2MYx+1esasM+Q2XpE8AyhhYSwq79fZY9o
	+58pQGPqBellHGlu7MSkVyh4Tq3OWMceLVacA60am+t+kOElDdrhmrJ8co3mBYsPNPw4vrNi1c0
	5L5ZxG3OgncpieFVGEBTN0sa/b5VrkRqYyI55mQWOWiELiR8kIsh1+Kxb1/w/KV+FnbupSR57F1
	81k8IBOHvrHoZ7Jc/mC2xierYMmq4M4bh+v5Co5xT3BD2L0WIqudZEzH2X3a4WF0TqdLL6mEl6e
	r8QacMRPwU4VNgUxnTAv2wu/oOu0raHPAjzD1jXy6nPmM1dC/UvWBBWIHoCVxhpL/Hu3Fv+YvrR
	Gn3fahvSDSGHwt5knwiV1UjZswg5uJ27eV6geVt5EREK7LOKqwr502pK5zk+IxaClOn4MccxirH
	Cn+idDflfksUYOFXDrsDcrvRCAgxqTa+KsWN8m1g5sr6i3ikIR/fMz2XUct3B2lp+tCCJp6aOmf
	fqPd9pzgDPX9jBxq/s25xM4Xd8FPyGwGveghazY3exi8Ig1xrFUw=
X-Received: by 2002:a17:906:d54a:b0:c4d:2f6b:435 with SMTP id a640c23a62f3a-c55f3ac2279mr438258566b.18.1797269249882;
        Mon, 14 Dec 2026 09:27:29 -0800 (PST)
Received: from workstation.home (44-134-210-87.ftth.glasoperator.nl. [87.210.134.44])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017f96d8sm206798766b.66.2026.12.14.09.27.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:27:29 -0800 (PST)
From: Stanislav Zaikin <zstaseg@gmail.com>
To: devicetree@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	phone-devel@vger.kernel.org,
	Stanislav Zaikin <zstaseg@gmail.com>
Subject: [PATCH 3/4] arm64: dts: qcom: sm7325-xiaomi-taoyao: Add IR transmitter
Date: Mon, 14 Dec 2026 18:27:22 +0100
Message-ID: <20261214172723.674944-4-zstaseg@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214172723.674944-1-zstaseg@gmail.com>
References: <20261214172723.674944-1-zstaseg@gmail.com>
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

The IR transmitting LED is connected to the SPI15 controller.

Signed-off-by: Stanislav Zaikin <zstaseg@gmail.com>
---
 arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts b/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts
index c99d90c38625..62282e4f28ff 100644
--- a/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts
+++ b/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts
@@ -976,6 +976,17 @@ touchscreen@0 {
 	};
 };
 
+&spi15 {
+	status = "okay";
+
+	irled@0 {
+		compatible = "ir-spi-led";
+		reg = <0>;
+
+		spi-max-frequency = <19200000>;
+	};
+};
+
 &tlmm {
 	/*
 	 * 48-51: presumably NFC SE
-- 
2.55.0

