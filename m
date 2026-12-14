Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269250;
	b=TP5aCNZGe5xbj8Agjk5Yz9C7ORT2eUtc4LuXeE2hSoSkEgmI/xfUFSzzGTVplo14aBJ/
	 Z7g1wevDTs1ltS85S4C93Hm+zS6nUV6VWYBAbmbicWJDD9MO3RGJl8+nVZJvAlgl7sn3A
	 agdxCkqmNN/MGOTBIZhjBNVvWjPfEjQT0zrljF1qIolgXIOjqwKWD0knPakCt+sfe04gl
	 aNgyQ23fqU6xczgoTDXG+ooGWv/DOM4t5cMxazSEU+UxtyCPHT53yFPFdPyL7PCYLi8WO
	 4MM0VLXH8EciOOlU8fC5rQexEuuBQvjd7FVNkoQyb1IIFbVt3NFfInWZsX0SVJJ6xTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=72Xf2YglPkejIexD1O9cdH3zu73f+2lvsd/rCtkLucw=;
	b=qKEPqlLPr7WqCpq39xdOKdgSdL+rHwmoH5Mnfqg4pQ1MRw1jEbaVc5ldqjpX3N4qtExp
	 5vMktRA2Vu1+o/+axfePjSRnekQ6V65gWhOBFAyHBVR7AQJxEeAoRgDB647sXNFsi7FH8
	 8VkWIy3bZbwq+GHpIFfoNE+baT9KVyYgcZpE9HOiyuFcgxKvsCS5JSrQdwWXBdgGSTNSi
	 GWpwiaMSZ3dxWOPtaGbIko2LX3N6fhUD4sW6FHx51re1futQRiQeN26HJvc62KPzg7cGX
	 f71Endz1+TygVKz1utFSiW/oyhsqnYVe+F6UZqt99l4+TRs11+6S0ZjWn3Yq0A8sX4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbDLZgrL;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 359C9606A338
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 17:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 359C9606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbDLZgrL
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55d67e5a29so549047266b.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:27:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269248; x=1797874048; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=72Xf2YglPkejIexD1O9cdH3zu73f+2lvsd/rCtkLucw=;
        b=MbDLZgrLjX36Ld0I+Iqq2A6pRhJMNmuu4bomWqQxaLS8KZtAdCsNQvL0OQjpglqxZ5
         BHFw82fA5b/FxILihAFbj4Z3TremlQgoHVYidLddOyndOgAGhUaZLm9BcSvVU8/EnZQI
         mjNq7XkiLaBhHsR8GslUM/yKfl128RhhMeIBNDRSKHlCjcLkHVQveTQ/W2wDqApsZJxI
         ivOUiaBK6QE67Z6sITAdvwY4XebzYilxW5FJ3nEECymEGcLQ534/QXlPdyX2Gq1py09b
         hW9FmPbRUEbksvGjOk4ZLe5A9cuyX0YDXtXiJJHB4t0Mqepbk/+2khy+NSul4p6sb197
         B9NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269248; x=1797874048;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=72Xf2YglPkejIexD1O9cdH3zu73f+2lvsd/rCtkLucw=;
        b=opU5ZN0vYLW5dVMbOxquXyF97oL+qKl+3CwsTWMGXUsgsbVeJLN3PEU8yNBlPJuh9g
         BFWr8FfGkudfRI1x6czg2sA2g8rz+ct76XYKTMqFwHgNrJFHP8gVT1Dwjt1wNgBl41Hj
         BHt3ezNbQU/tbYqFVBT6cVEi7p1A8BcqMuy6VMDbXH3VGO0sh3Q16fdJBiWonhf05m/b
         UrK4V6pha84CGeAMEXceoIi8ZI986k8JlNSs+mjBn8DIezK6b3lmdl7Y1Xw0gFF21yoK
         JNm/+SilIIPgia3z2J6TqKzsYHF/RaG/Vut959UDD+SsTW7FGjf2dTTAamH2e1VYYRPB
         /OWw==
X-Gm-Message-State: AB4q+uEIQmTC0F9Aneb0Z2EqcSBSFhDBS7NCETCjbj8JU77GHUA1olvG
	XD6M25/76OIn9YmdVh5IvDs10FfflmBHGPr5hfg5STwXwhibtKY2cZWIQpq4VFUK
X-Gm-Gg: AZFdTZcPN2OQd85CKgzF2r9/Dw24njy7kEH1lVWFDEVv5TFJqwlPnyjmtiH46fK1fW1
	/uKjVSfHs6/PQWtUHY12c9Mnh5aJSadwCppI04PjAgbgjIFg5uZK8HB1aPF7TKdvXOjssRmK48T
	rdHs98aAzVxHxDx6hmPNXdmxiUiXkjajL76I5ZV3pWo6dAxc2R70gU2Gj7r6j8GQlP163Kj0Ufc
	Wf2yH5DNbHEM0F3t6/42XhdtK2n89G6wuELf06kh3RcLwvhvBvmGCsnrsE1oWdvpv3kLAQeLS/B
	d7FtXs3kOH0erMvc0H4FkJddJ2fiOq356uRMENkoiRGKLY+EnhljVJcLYIL2RQZ0eymefNnLXCw
	6ik9CzqDXe6noq2t63ra8+7N6atK2BnLJmgDlFtoQAAFtkJWRqIkzX9pQ9Sp5KsM7ej2rIN6bXr
	K/Uz2DZVro25XeK7THswJwrRvVvb7PQMQcvpJOdopQiDSDJrlMft4oReS6egaeLPsuvWORlU8K4
	EbeNp01LWglb3TqsBL174qMsox+fsGDLSN4nK6LyE8JfS87FUSHJmDeV+W9Uu6yA+cdFebqfcGf
	ouivlg56Tat5gKfWOKxEhRF59eo0UrY3ANnQdSjSNf4ojWtbYIBsAmRBGTEVZ4ZlvprWv2tzfk7
	2ntbARfromTT4ivOZ3hCJTqEfe5M1OU9NcZsqCcsNEO3hFOU3HQ==
X-Received: by 2002:a17:907:3d93:b0:c55:677c:aa17 with SMTP id a640c23a62f3a-c55edb4dd29mr491074566b.32.1797269248283;
        Mon, 14 Dec 2026 09:27:28 -0800 (PST)
Received: from workstation.home (44-134-210-87.ftth.glasoperator.nl. [87.210.134.44])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017f96d8sm206798766b.66.2026.12.14.09.27.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:27:27 -0800 (PST)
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
Subject: [PATCH 1/4] arm64: dts: qcom: sm7325-xiaomi-taoyao: Add SPMI ADC channels and thermal nodes
Date: Mon, 14 Dec 2026 18:27:20 +0100
Message-ID: <20261214172723.674944-2-zstaseg@gmail.com>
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

Add the SPMI ADC channels for the PMK8350 and PM7325 PMICs and
describe the corresponding thermal nodes.

Signed-off-by: Stanislav Zaikin <zstaseg@gmail.com>
---
 .../boot/dts/qcom/sm7325-xiaomi-taoyao.dts    | 213 ++++++++++++++++++
 1 file changed, 213 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts b/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts
index 2d19101f3a51..b47d3cfcb0f1 100644
--- a/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts
+++ b/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts
@@ -218,6 +218,106 @@ rmtfs_mem: rmtfs@e7d00000 {
 		};
 	};
 
+	thermal-zones {
+		cam-flash-thermal {
+			polling-delay-passive = <0>;
+
+			thermal-sensors = <&pmk8350_adc_tm 2>;
+
+			trips {
+				active-config0 {
+					temperature = <125000>;
+					hysteresis = <1000>;
+					type = "passive";
+				};
+			};
+		};
+
+		pa-2g-thermal {
+			polling-delay-passive = <0>;
+
+			thermal-sensors = <&pmk8350_adc_tm 6>;
+
+			trips {
+				active-config0 {
+					temperature = <125000>;
+					hysteresis = <1000>;
+					type = "passive";
+				};
+			};
+		};
+
+		pa-4g-thermal {
+			polling-delay-passive = <0>;
+
+			thermal-sensors = <&pmk8350_adc_tm 5>;
+
+			trips {
+				active-config0 {
+					temperature = <125000>;
+					hysteresis = <1000>;
+					type = "passive";
+				};
+			};
+		};
+
+		quiet-thermal {
+			polling-delay-passive = <0>;
+
+			thermal-sensors = <&pmk8350_adc_tm 1>;
+
+			trips {
+				active-config0 {
+					temperature = <125000>;
+					hysteresis = <1000>;
+					type = "passive";
+				};
+			};
+		};
+
+		sdm-skin-thermal {
+			polling-delay-passive = <0>;
+
+			thermal-sensors = <&pmk8350_adc_tm 3>;
+
+			trips {
+				active-config0 {
+					temperature = <125000>;
+					hysteresis = <1000>;
+					type = "passive";
+				};
+			};
+		};
+
+		wide-rfc-thermal {
+			polling-delay-passive = <0>;
+
+			thermal-sensors = <&pmk8350_adc_tm 4>;
+
+			trips {
+				active-config0 {
+					temperature = <125000>;
+					hysteresis = <1000>;
+					type = "passive";
+				};
+			};
+		};
+
+		xo-thermal {
+			polling-delay-passive = <0>;
+
+			thermal-sensors = <&pmk8350_adc_tm 0>;
+
+			trips {
+				active-config0 {
+					temperature = <125000>;
+					hysteresis = <1000>;
+					type = "passive";
+				};
+			};
+		};
+	};
+
 	wcn6750-pmu {
 		compatible = "qcom,wcn6750-pmu";
 		pinctrl-0 = <&hst_bt_en>,
@@ -659,10 +759,123 @@ key_vol_up: key-vol-up-n-state {
 	};
 };
 
+&pmk8350_adc_tm {
+	status = "okay";
+
+	xo-therm@0 {
+		reg = <0>;
+		io-channels = <&pmk8350_vadc PMK8350_ADC7_AMUX_THM1_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time-us = <200>;
+	};
+
+	quiet-therm@1 {
+		reg = <1>;
+		io-channels = <&pmk8350_vadc PM7325_ADC7_AMUX_THM1_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time-us = <200>;
+	};
+
+	cam-flash-therm@2 {
+		reg = <2>;
+		io-channels = <&pmk8350_vadc PM7325_ADC7_AMUX_THM2_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time-us = <200>;
+	};
+
+	sdm-skin-therm@3 {
+		reg = <3>;
+		io-channels = <&pmk8350_vadc PM7325_ADC7_AMUX_THM3_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time-us = <200>;
+	};
+
+	wide-rfc-therm@4 {
+		reg = <4>;
+		io-channels = <&pmk8350_vadc PM7325_ADC7_AMUX_THM4_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time-us = <200>;
+	};
+
+	pa-4g-therm@5 {
+		reg = <5>;
+		io-channels = <&pmk8350_vadc PM7325_ADC7_AMUX_THM5_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time-us = <200>;
+	};
+
+	pa-2g-therm@6 {
+		reg = <6>;
+		io-channels = <&pmk8350_vadc PM7325_ADC7_GPIO3_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time-us = <200>;
+	};
+};
+
 &pmk8350_rtc {
 	status = "okay";
 };
 
+&pmk8350_vadc {
+	status = "okay";
+
+	channel@44 {
+		reg = <PMK8350_ADC7_AMUX_THM1_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,pre-scaling = <1 1>;
+		label = "pmk8350_xo_therm";
+	};
+
+	channel@144 {
+		reg = <PM7325_ADC7_AMUX_THM1_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,pre-scaling = <1 1>;
+		label = "pm7325_quiet_therm";
+	};
+
+	channel@145 {
+		reg = <PM7325_ADC7_AMUX_THM2_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,pre-scaling = <1 1>;
+		label = "pm7325_cam_flash_therm";
+	};
+
+	channel@146 {
+		reg = <PM7325_ADC7_AMUX_THM3_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,pre-scaling = <1 1>;
+		label = "pm7325_sdm_skin_therm";
+	};
+
+	channel@147 {
+		reg = <PM7325_ADC7_AMUX_THM4_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,pre-scaling = <1 1>;
+		label = "pm7325_wide_rfc_therm";
+	};
+
+	channel@148 {
+		reg = <PM7325_ADC7_AMUX_THM5_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,pre-scaling = <1 1>;
+		label = "pm7325_pa_4g_therm";
+	};
+
+	channel@14c {
+		reg = <PM7325_ADC7_GPIO3_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,pre-scaling = <1 1>;
+		label = "pm7325_pa_2g_therm";
+	};
+};
+
 &pon_pwrkey {
 	status = "okay";
 };
-- 
2.55.0

