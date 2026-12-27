Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798346794;
	b=kwZjd1Q8kIB4xvndUEGTlKHpNVfpb9thQ+4i7w2OBN1XO2fAT7YewaIDCo576mW4QHkD
	 xE2cAzXBafU9QJflAjyBQMQ7ihxw7+NwxLYs4N4BIs4eGqi9vGpyb/t+Z0SqrkbjShE9T
	 SO5cSD3QLu8GLNwCtztkwm/iAR9yV80bTVAtVdVp9Ja6EKtr3C5N6NQvcp+/taJGFaYMM
	 3i8iKoe8r4vG4F/FOzRQOa6MWFRkmkk9kTwKYlues6xCyBxcqPna96GyMLABzfwUxHlXu
	 0UlcDLgMPS2eF37LVAa71ab0B1f3Wx+p3jFi1ixcpQHQI35nChxV5jzNgGmColu5HzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798346794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=e4t3nmFLAvqKqh1s1D1CqciaHl86i1LZrz2i0Vx0Xnk=;
	b=xNSGzQGDzWBPkAHPxfYVRnRJsS+ss2ySm0IEwCJ92W2+/x5Y3gAubsarV2He11JVC5aN
	 LFoOnwe0IQAYpSl+30sh0lHojpbwmbze5WQnBalLDgLuwp5ZwkGuMdpePIl1lMN/ATFoO
	 YqF5i3bV2J0lmaAF06dy2sYPZtY1IHmJLkcN3CS/4rIWoHkDbFKvvNYttjC3MFrVB8jLT
	 SoJK2lZvkE9+/r725q9+WW+OJd3ABA+6R3PWSPVZV6ArohhCRpJ7iQJCJJ/lywiJaanBF
	 mg/Il7J8dLwOL5wf9/oOvyydsy2hkzdxp0PfGRbDtQTQeRl3Zca8KwQjP9qUNqQUtcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hdPdJOr0;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DEE0606A6B5
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 04:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DEE0606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hdPdJOr0
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so611614f8f.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 20:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798346793; x=1798951593; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e4t3nmFLAvqKqh1s1D1CqciaHl86i1LZrz2i0Vx0Xnk=;
        b=hdPdJOr0ah/vTyNFUHSxPpC/kfNVVsWXeuumpcJJAF7CdqWr5adMqSW+gjjMBjzrXl
         3moJB+pW4s4gel4lxwG76nlOJUuNMLb4ZF1vYBrVD4enSGOYtWddGgpuqI64bFAcn/C2
         ++v4liPfa3a8/j/2T94pBvWb/NNimRBD5LTMGX2FQgOt4SKLy+evMtlxeFXq+AriuVbr
         pvmGo0EinMdwzPaXYisjuwPpYxa7u0tVMInl7K19B7oyJAoScS3MZao9qvEKs4RMtA97
         duSrsx/EVX+mc4iftTit2Sqdt8N/mnTIgWD96sGZ4wcZKQ0CwibnVo6uJqHT15DwyTGU
         HaWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798346793; x=1798951593;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e4t3nmFLAvqKqh1s1D1CqciaHl86i1LZrz2i0Vx0Xnk=;
        b=qJt/GP4mIHDQvAZ1YmC8f095kRJq6Jwo7lQO4TfKHOXgf6nPFcszEDIgAUkDij0JsA
         x30iFhADVsVDzdQpJcuxuT2yZNo3rhLz7kjOpnYFrwU4LOsIQ8UJFosIrJA5gFM08yji
         G1rzfAKOJp7NmVxH7QiOd8FlRVo2/K8WjN5wPFfQiZTMkNzLGpU2GuJCWvvt2YM3uvY5
         RuF1OS2ghvwqGHHeZmJgclhakges0SqkccoUBYdTc8CcQKxfenSGfEyULj8YHxc1s81D
         oy+R3rHvXYMdZS+PM2R/FMvCcYA0PRgc9a1FEyGB5CQw73seBnooTcA8EGoOvWbqqD+x
         hAXQ==
X-Gm-Message-State: AB4q+uERK2JYsK3r3p6S7gYIz1Bjjy7onN4ssaJm73h4JXAFazwVys2V
	zuLDqa+ld5d7Tbq1j/cbYqQk9FhLIF2P3IL14YuGv2JMuzVfK90V/Nt/Z266bei+
X-Gm-Gg: AZFdTZdMMT30ILkkp1Ngu0LGrVxLkrLcuSFXVnj/qUz1NEaRaOUKjtxROvyEdq0Rk9C
	dkfsTv7Yot7s2IBklad3Gfy0bNY3C+X+AgWNjzSfEzYv3/JAKsr8bFnh4iNlZv8sORkrEGDjYPt
	VyzhWFB7IImDUbp7NZSZqvYyNFpojOPOg+5TbO+NisGsuTTgc5Ex8B3uYR4MYAaCjZ+DpDHhq89
	9ek97kfaRa5G0HxqFiCUjVmS6JppFsoF/ZxCcEe+XdFpQwFtM5c2OoIMmqCeX9nH7eP4P41nPmh
	VaKSfep7MLlndX4Nc7d4UjXwGsM0luhHGZezGiLl3mRvn9RiNcREVo1xadEZP/rAuOt9Rljz0gb
	XjKICetv61tj6pgM51pS7G8NZnU1X9yxGRhufwqKMqHswOXzErLIkheYXXZwUNtdqg7bNOfxMF0
	wEa2wk443Cf5Xk4BBPJAs5NYUIJqTlL3RIgwYrzNb5gekdJGX4aKoA3FXpFY5q7xLCU0CrtjA8/
	zdnVayHbwqJ3o4V5BXO8GgJNX8rZxSLklTx+QIEPBJC2u165nPEbe7dMutdue++s2rH8KDeQrWR
	WXzBGTyBSQT6HU7GQ8X8Fk0XhAzZgGMrqhurFyAKopxN50IBxOR47wRaTqokkqBev18UaJbEXR6
	OfLmdk4Bo7HHDNAl7YMwh6Po+EHfXtBDPI7WwBpm3NZXwfJtnGxdHZOVk8Ec5LH4iLQ==
X-Received: by 2002:a05:6000:40de:b0:4ef:c287:d032 with SMTP id ffacd0b85a97d-4effe7bd73cmr24925927f8f.28.1798346792698;
        Sat, 26 Dec 2026 20:46:32 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu. [85.67.246.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm52219680f8f.9.2026.12.26.20.46.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 20:46:32 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abdur Rofik <rofikcoga@gmail.com>
Subject: [PATCH v9 6/7] arm64: dts: qcom: sm8250: add usb-role-switch to usb_1_dwc3
Date: Sun, 27 Dec 2026 05:46:22 +0100
Message-Id: <20261227044623.20952-7-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227044623.20952-1-rofikcoga@gmail.com>
References: <20261227044623.20952-1-rofikcoga@gmail.com>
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

Move usb-role-switch to the SM8250 SoC devicetree, matching newer
Qualcomm SoC dtsi files (such as sm8450.dtsi and sm8550.dtsi) so
boards using the default OTG dr_mode with a Type-C connector do not
need to duplicate it.

All existing SM8250 boards either override dr_mode to a fixed role
("host" or "peripheral") or already specify usb-role-switch, and
dwc3 only uses usb-role-switch when dr_mode is "otg".

Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
---
 arch/arm64/boot/dts/qcom/sm8250.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/qcom/sm8250.dtsi
index f975c2183269a..51899cb144516 100644
--- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
@@ -4231,6 +4231,7 @@ usb_1_dwc3: usb@a600000 {
 				snps,dis-u2-entry-quirk;
 				phys = <&usb_1_hsphy>, <&usb_1_qmpphy QMP_USB43DP_USB3_PHY>;
 				phy-names = "usb2-phy", "usb3-phy";
+				usb-role-switch;
 
 				ports {
 					#address-cells = <1>;
-- 
2.39.5

