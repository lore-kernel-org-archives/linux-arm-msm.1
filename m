Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160952;
	b=Zzz0S4V79uqlAHE9/IpBQ59OAfbE+Tl9Q3LVb40JXClHrttDNIFZLgWlYwOWzZST27yc
	 /QYeqhNM4WXfDkyw2NnTl//OajRNkYMNypX1X86I2HETzJpviKX/Of47ZXlMAyo20/RJI
	 C3UB4NQ7YjPxClP5SMw/IVZev6lmnFKwdUG7KNa2MSzfZ4HbFg6AM5dD1zJOsUdrcGDuI
	 JJ9hQnBYWBkzvJfJLL+gl803/xJg6qxNgEszlkdHusweV7cpaCKZnar5NFUAh0Y9x5j6L
	 FO28iMKlhn/DL9ztf2A2sBlalzcGlK1UZMN36kCgt2dXVX4sNsjnBC+Bw2u4GS8hNVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qRFfwssdFQgrXx0bio5zNapF7Y+vBNfzHMKwLFW3frU=;
	b=M391m+20jAQnHMYzR8IWjgmSd/fHcKUXzdRdgoFtI22LMz3dcm+khwCj/T1HYSGcBHyf
	 +rNsCBQdUxFptEk7mqBehX318lnNAUaxdrmgjbu/IoeESBgPqI91ogNDdnkyhZw5nYW4w
	 5SikUTHgcVIvDX5a/hJqwr3n306LngxtAzlLrBW826Avpo6mbVHTVqm0BXNIiWaikBBJH
	 Xm5UubuCrlE68wKbER8iIs3SjxGsGuZykewEL0sKhWDZa6Qisix7nfSJ/9QlCsQggQphl
	 O4bIqhrISjxvH7OSPbLDVqGbbEHnPb0he4EIKU5GY4XCSjCTx/2pUwrm0rl3JEI/s6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KfTsDGov;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D259606A692
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 21:35:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D259606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KfTsDGov
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so106630015e9.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 13:35:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160951; x=1796765751; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qRFfwssdFQgrXx0bio5zNapF7Y+vBNfzHMKwLFW3frU=;
        b=KfTsDGovsz67SikzahtcsIv/yGFeEZPOht/ECuhJXLWxGVN8194UJ4mRRlJly3PeMN
         eNojSdBbIRUh31gS+1RDCNz+2RSnyKtLLX6Kx/NREx5kjf13e/1PFZN7kVfERde41O3q
         K4IHWge+KDLDXoN0e5LjbmZyByo737M8G0kYm/vc8asYpTxA7bAmJF2OMvbt+nzIDjQI
         hNvCz7ACpqiYiKShSeBWfMPK3NwQ6VV0VgKDQli/KOyfLRxQ42ZotXSNmEYC1kt8tfy6
         uShCcGFXlYETjlWuV60jzMn4BX/MxKukH3AHdFbU3zKOFyOeXXwwk7Lezc0dOcEb9HeN
         t/SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160951; x=1796765751;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qRFfwssdFQgrXx0bio5zNapF7Y+vBNfzHMKwLFW3frU=;
        b=vLmapN2m/BbE55Rlwqg4ISc03gjMH3ota7Z97c6yVg9vdt931fmBa/O47yp9wCtEmL
         EAPwGA0+dtO2QPMcKUoH585bFRaINYe748kS/bfpLMtlrRxJEVFwYzDV6U1MZPq0rAHC
         cfJ1ygtAXAF7XTba1Qa56NXa+lpdmbkiVPONIHDqz4yX6WrRJlrWNIGYo532pjjzB0Nd
         kUD0TYvgfaD5B9oMQzXhP28xO0oxsQmzxmcaoKbM6XyibAUbjoBl0cya3N8TGaxEBxuz
         zDGWyr2LExj3mvweoIlbGkDXxM/AZXGUkKoghGCDL/M98T4/jQwteeGsWEZu/W+KseSp
         76PQ==
X-Forwarded-Encrypted: i=1; AL+hErFg+f0rWzr1KH9UGduP0VdWotvPx0Ew2E2+5f4Y8gUpuwye1tST1YyXU4l52QYHhYDg2GP3q8vsgg9QZPAz@vger.kernel.org
X-Gm-Message-State: APuU4Z+QKeqTtrFDjnnP005xPgNJ6BpDbq/gCZieB5RiCKmJcRD4AbvH
	SkPGObGnfJrb7lBu2FP1UKPc3bBALclqwbgVcb0U9ZkUrfxaGBgLXJ6V
X-Gm-Gg: AZFdTZfpViFeNAMyOG/4hFy5ZXbjpVKoegrEH3mkrkPZKUxXQrDc6hGWwAA3NB6psjF
	B6U1nq5OmTg2Q81F8+1BjWVGO4d7DsmRW63EdWvCmvmZE5kiYqai3e2QFOGg1fDSosnEaGvJNzw
	JVTqE4U24RgMCdr3cRuoiV5t8FgiVaW6kWYqK4SM+dw/5z/YkR4bqMyJF5EbE17OHaPf1vPnGH5
	6XDD/TB61DvlzJHJwYdYV6qd6YcUD0taSOVjt6WV6U/lLneAR3CYhyaU6IWT9W3eTec4PUpLsZZ
	eicz0daPBpM9WlXiZT4XnKA1KDoeLFLyUDzjMWCtPCEqFPFVi70xyxwep+EYJ8+O+FXtHv73fc8
	Uguby0YZsH62DYcrTlfb9RSFYE5n974NRABOntypiD+SqkUjv5boZLDgWFcBLBZ+xynNj6ridOE
	hD5HMfosTg9OZ68qRwj+zFTc+i82Gu5PtpnwciZzjUUWPR9u4Spv5HUBbLWpb7PE1C9BUaDo9Pf
	E4ZTEEO/PilCFm6WNAqPT1lLH+ibLxIIE5oLjNMFyGSm+g2NjfjMU1GxpaE502/Ms8sqc7tIkr1
	hkVB5idOanrozJPEigObwdNEhrdwoDX8NA9Q0JUPcoAcOIzhn3KrF+hlfEoIHRWV7OXHBVtXheQ
	MzjTveyY1hEm3od0VTTSoqCn4rEfOGZaZ+47XzytowOtOHN3NouBwTOtwNWKFZutq2ab2aNW+uZ
	S/gnPE4FgKEaYZ6ut14RWG79gRWBEQ9HLK
X-Received: by 2002:a05:600c:46d0:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bb88817eb2mr785597065e9.19.1796160950880;
        Tue, 01 Dec 2026 13:35:50 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-214.zg3.cable.xnet.hr. [109.60.83.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1283651735e9.6.2026.12.01.13.35.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:35:50 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH 5/7] arm64: dts: qcom: ipq8074: describe APSS CPRv4 fuses
Date: Tue,  1 Dec 2026 22:34:18 +0100
Message-ID: <20261201213534.343361-6-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201213534.343361-1-robimarko@gmail.com>
References: <20261201213534.343361-1-robimarko@gmail.com>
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

Add the CPU speed bin, ring oscillator, initial voltage, and target
quotient fuse cells used by the CPU OPP table and APSS CPRv4 driver.

Signed-off-by: Robert Marko <robimarko@gmail.com>
---
 arch/arm64/boot/dts/qcom/ipq8074.dtsi | 81 +++++++++++++++++++++++++++
 1 file changed, 81 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074.dtsi b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
index 89ea74ec6d13..3859c54b5ee4 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
@@ -328,6 +328,87 @@ qfprom: efuse@a4000 {
 			reg = <0x000a4000 0x2000>;
 			#address-cells = <1>;
 			#size-cells = <1>;
+
+			cpr_efuse_speedbin: speedbin@125 {
+				reg = <0x125 0x1>;
+				bits = <0 3>;
+			};
+
+			cpr_efuse_ro_sel0: rosel0@249 {
+				reg = <0x249 0x1>;
+				bits = <0 4>;
+			};
+
+			cpr_efuse_ro_sel1: rosel1@248 {
+				reg = <0x248 0x1>;
+				bits = <4 4>;
+			};
+
+			cpr_efuse_ro_sel2: rosel2@248 {
+				reg = <0x248 0x2>;
+				bits = <0 4>;
+			};
+
+			cpr_efuse_ro_sel3: rosel3@249 {
+				reg = <0x249 0x1>;
+				bits = <4 4>;
+			};
+
+			cpr_efuse_init_voltage0: ivoltage0@23a {
+				reg = <0x23a 0x1>;
+				bits = <2 6>;
+			};
+
+			cpr_efuse_init_voltage1: ivoltage1@239 {
+				reg = <0x239 0x2>;
+				bits = <4 6>;
+			};
+
+			cpr_efuse_init_voltage2: ivoltage2@238 {
+				reg = <0x238 0x2>;
+				bits = <6 6>;
+			};
+
+			cpr_efuse_init_voltage3: ivoltage3@238 {
+				reg = <0x238 0x1>;
+				bits = <0 6>;
+			};
+
+			cpr_efuse_quot0: quot0@244 {
+				reg = <0x244 0x2>;
+				bits = <0 12>;
+			};
+
+			cpr_efuse_quot1: quot1@242 {
+				reg = <0x242 0x2>;
+				bits = <4 12>;
+			};
+
+			cpr_efuse_quot2: quot2@241 {
+				reg = <0x241 0x2>;
+				bits = <0 12>;
+			};
+
+			cpr_efuse_quot3: quot3@245 {
+				reg = <0x245 0x2>;
+				bits = <4 12>;
+			};
+
+			cpr_efuse_quot1_offset: quot1-offset@23d {
+				reg = <0x23d 0x2>;
+				bits = <6 7>;
+			};
+
+			cpr_efuse_quot2_offset: quot2-offset@23c {
+				reg = <0x23c 0x2>;
+				bits = <7 7>;
+			};
+
+			cpr_efuse_quot3_offset: quot3-offset@23c {
+				reg = <0x23c 0x1>;
+				bits = <0 7>;
+			};
+
 		};
 
 		prng: rng@e3000 {
-- 
2.56.1

