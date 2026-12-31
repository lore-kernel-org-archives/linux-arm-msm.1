Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710761;
	b=GUI/SKENtQYEy6DVZdbVBX12xJc33eu50KwCBFbjNBEvyWw15/mC4yUinhQqfQq9YQ/T
	 vbwLyY3c6IvkOzvD+xdcSnxeYJUyvlSBN6bWAlEOEB6Y4BvVAMSNxIhZj0Jq1+9S5UgCB
	 QaicXq+jaERFyAL8HzgC/flGkt24osKXNUqs0ekVrnOP+2kH43v06GMEX593A0Pfl5OYo
	 PbcgoLVCZeLEMtsLVZRgCRp0Ncb3pPKc9gO/0hfqishaH3kVrxkOxVDkjAnX/30LaMfdY
	 V0qNaF4pkXlh+LVLqTaDZdjzVkO1vICibshhiw7naQlWyvYpUup5OFchKqt4VyEo7jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710761;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fTq9WGgf47GW0PVhrNGyQlmgT/Vzpz+frQ/1cDe5OSA=;
	b=LZpYAj/pJ/uP5/Q/+NzZUyGAm6IdFJllJIkRf6b7TwHlpjBoGCy3wQBcrjL0PDSAVakm
	 mSNYe46+OCBUAPsMFcQQyBWATiONWcRKlcJoVmSIr8XmSN6hq9QJU9gUw0FJd+8CCuFmj
	 GlDA/lx2FDh9QFSzKo3V3f9+r/13DWzU5h/FLgk+FQmX1g+xg1wE7POSGlHMNCEb8XE6G
	 ZxddO5RjMO97QGh+7jRbgpTGZoJGX+mOq6/xAVbzQ+pJR9zgnd5uJ4RTsgo5pS39WjF9W
	 YmPkdSWANLdUPh5g+2BBVzkQPYv6d9/3MbXw20bwJyKEmH/5AfsAitkz1dgZuFt9WQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jwsXDk4H;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="VGXC/oZC";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B952A606A688
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 09:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B952A606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jwsXDk4H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VGXC/oZC
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9VXKo1357986
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 09:52:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fTq9WGgf47GW0PVhrNGyQlmgT/Vzpz+frQ/1cDe5OSA=; b=jwsXDk4HYudr5rpQ
	o/3iNasJaPM11ed+YKojAZGjcFOITmhdfwr+O85EzPJZWwmdwfhrPloctuLmwYL+
	aAluRYqHBLiCfpknlENp1S0IMKemC7U5X2LCoMrGTRgwAOTaAan3AKVEAb2rr+PB
	OcACpESGCKxJUN9my2eACE5l34xqlwDlgmjgfD4teqG6UilyDkRfbaOJaE8Njtac
	20aJqEcDyer8tDnt7mT2FVezu3OtGYw5Go9u5/2FfV3JNRK13ubEyyiYKNDpcQ8K
	p+5jS1b0GlUTjUfh7y1y0q31GgoBMOF91XzhFGejLH7BzwExPe8EDFeTzVB2Jbx6
	qF22dw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvwv5kjbg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 09:52:39 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f2504af745so6649098b3a.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 01:52:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798710759; x=1799315559; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fTq9WGgf47GW0PVhrNGyQlmgT/Vzpz+frQ/1cDe5OSA=;
        b=VGXC/oZCYvNkZSfJOFoFzXNfcM3XxQABKolgc75sygLKgZSZe9iIHRF6BhUEPunvV8
         voUhnjdFqp1soMT+ZZKJU5bC/fdequO0S5bxKHYugQMxiCOy0vf84D5FhXtHwQNTnI1f
         yPDMu77R3NHIOGmYduHwoUZ/wlNI5w0c8YjEKfFoeWdbSmtSgjs4a59yc7c8fcJRqhwF
         8R9DGNWLZ7S6PoyCpcmI9d6TRR4anAaUXERRmITqv17RuTr2ENTlOK1Mopc5yqX1b+ju
         +2mZtjzBnCe5HDW1hRGSlv26BkvyYYqxYSNyOiuYKaX48rGJcs2ETwnLmPOYyRHU24FF
         y3Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710759; x=1799315559;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fTq9WGgf47GW0PVhrNGyQlmgT/Vzpz+frQ/1cDe5OSA=;
        b=rasOuEV4+bVBTfN+Pn8hHWFQWw0da8puX2GPcSpaMNNTOZslILfFYQo+l8wOcvMAMB
         sri6EW8ePdXNd+LTennf+gNgm2ugdY7BBW+5hciaYQDE8q6Lr/f7dE1OUlOtb6mOYGt6
         BBiWtzyGAswfW+VssKN7zCn+Bg0Naq6OTrDyJHzvvOWOQE4zYUcRkSVdB7j9r+PT+CKW
         aEPZRYazm9+hJgw00/MoJDkswYaguRmqJLrXrsawRzxHi7wIgI35IZMbpghy0SDwYmhT
         7SVm9bBw2wlgK4r9vBa/+hAMoc3dbvnP1j01sEE2JLEFX4b9xdiHEXR0eu+DewojZPRR
         BR1w==
X-Gm-Message-State: AB4q+uGJMlabfeuf2keApP21hB+ouTwe9hh5V0JTf1UbVrRxzW3T1WOW
	qgqP5FSrI12y5czf4wF5Ij8zFBTkZHEVjac5/l+jEYfUuDgfH9xD5zl0Sb9WWu6XT/f58Me515O
	CRNTtV1keeWnButsBIas+Hj9wnU9AVp2mNSBlqCoeBE8mtn829ue3UUuODAD1us4zW4D1
X-Gm-Gg: AZFdTZegBvdXEGB+O0W385Tmod9ZJLmpUOsHCoeIeUk6zw9oCloFuUdbaoiHs+eb5i3
	/C3nb6mJKpjSFDYrzsnQ/TCBj6MgKLDonqsoIiID4jf2czeomuPrSGT+MGBSfcGk1G2E43rGzkg
	slySLC4hrJrqkb6RaXsEflJn27FDakJZjCDaDdHlQlud5zCu0WOa1yvMKiUafFyRXRmP70ftnk7
	EK1LCPpRIrofK448KkwjqW2edft/olx0m+Afx9HY+t7HT2vzfBT3I0rTSGQ7oHpjQrqUVKLxTec
	eAymcRhCsU0C4c/Bddugs5G7/JT9qzHEqOmb8clCVfd+YLNvwgRDT3wyVkfjep8/mgu+OHelfJY
	nJ0pB+ideo189fFVjmRsKaKzBLfchzDmFUtShqHF3bL6vaSycQFhXiPHhg6detYfocC1ZTj3l0H
	NrIXc=
X-Received: by 2002:a17:903:98d:b0:2f7:1a51:56cf with SMTP id d9443c01a7336-2f7722ffedemr244847495ad.18.1798710758678;
        Thu, 31 Dec 2026 01:52:38 -0800 (PST)
X-Received: by 2002:a17:903:98d:b0:2f7:1a51:56cf with SMTP id d9443c01a7336-2f7722ffedemr244847345ad.18.1798710758166;
        Thu, 31 Dec 2026 01:52:38 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f598647f55sm239143735ad.72.2026.12.31.01.52.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:52:37 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:21:59 +0530
Subject: [PATCH 6/7] arm64: dts: qcom: hawi: Add ADC support for Hawi MTP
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
Message-Id: <20261231-gen4_adc_dt-v1-6-0e0a9903e8cd@oss.qualcomm.com>
References: <20261231-gen4_adc_dt-v1-0-0e0a9903e8cd@oss.qualcomm.com>
In-Reply-To: <20261231-gen4_adc_dt-v1-0-0e0a9903e8cd@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798710727; l=10583;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=UCvijf2032ZWyWF3mpbnqxufdc4QZ7IFB7R6g2EwDl0=;
 b=0YmBzR/YMKedM5E0e0cN4yqIrdv+sXPEvRlvOlo1WvyS6DSp/+d2bH7C+Z2+nrLmEVRfbqx14
 /c64UrteQXsC4vKjPgJbqoevticrMJchgoXoJ8SwN2fuRNm8exOvw4o
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-GUID: Jeo2uKIulYi0xd1-mZElKP_8kDL0YNYd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfXypSRNy8qosaH
 Is8yP5eyj30ZfXYnTiELdA+ByOvuxeDoK5znbm2J0x5qhBm8p7oDgwiIubfPrRpF319M7XT0ooi
 fX5RpfORoxRZmCB+wkhIQeZMRvxK4+w=
X-Proofpoint-ORIG-GUID: Jeo2uKIulYi0xd1-mZElKP_8kDL0YNYd
X-Authority-Analysis: v=2.4 cv=Gq/XaU1C c=1 sm=1 tr=0 ts=6b3625e7 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=_8QvAzxYWTrY_6KWUcoA:9 a=_D-Ok1JIo-s6azaB:21
 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfXyP5/424hQlE3
 KzIwMwcXr7P57MlJ0yQLJv+krD1vRqoN46680jF0e7ddSsRJ9FkbgEHH2T9RbeggMzot2JXiRXL
 4M6GXn45NidTGVzixpCSThTIA974Jb5iVGUP/yfie8quGko9kInzmFXjhhL65W1rWYvYm1VrjvC
 +lspf/pxIa4uBX1w8vnIhnpZxFF3f8sJN0heYdZMvN7UADv4SSKy/Wto91iH+00Sub61uOMPCA9
 sjtPSinC0zE0+FWB9rypj6ucGtlvl1ROeNAW2Ysr5c8MCI047lu9jfMnkobv0ljPqKl48Hd7cgF
 R1D3iji/Cj70FfsPOwuGHR5dvkdjc+i8gfqc+uRNIjKrGPylkur+Me3OR6pLKdlMJAM67MaH8yk
 MSNA0dO6Jy7hDik2QiFDPf9UIILtyrXrK/W/FQVjUxTerstWNLCMtrUDqupu+kypjaPnPlNxbQi
 bpg24Fx/0dUDDYKYAFg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0
 suspectscore=0 malwarescore=0 spamscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310039

Add ADC channel nodes under the PMK8850 ADC node for the other
PMICs on the Hawi MTP board with ADC peripherals. This includes
voltage reference, die temperature, VPH power, and thermistor
channels per PMIC.

Add thermal zones corresponding to the various thermistor channels
to enable temperature monitoring.

Also add io-channels and io-channel-names properties to the
temp_alarm nodes so that they can get temperature readings from the
newly added ADC die_temp channels.

Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi-mtp.dts | 438 ++++++++++++++++++++++++++++++++++
 1 file changed, 438 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hawi-mtp.dts b/arch/arm64/boot/dts/qcom/hawi-mtp.dts
index c38e5fab7a2c..1a159a10fec3 100644
--- a/arch/arm64/boot/dts/qcom/hawi-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/hawi-mtp.dts
@@ -11,6 +11,7 @@
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 
 #include "hawi.dtsi"
+#include "qcom-adc5-gen4.h"
 
 #include "pmd8028-kaanapali.dtsi"	/* SPMI1: SID-4 */
 #include "pmh0101.dtsi"			/* SPMI0: SID-1 */
@@ -142,6 +143,189 @@ sdcard_vdd_3p0: sdcard-vdd-3p0 {
 
 		vin-supply = <&vreg_bob1>;
 	};
+
+	thermal-zones {
+
+		xo-thermal {
+			thermal-sensors = <&pmk8850_vadc ADC5_GEN4_AMUX1_THM_100K_PU(0, 0)>;
+
+			trips {
+				trip0 {
+					temperature = <70000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+
+				trip1 {
+					temperature = <90000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+			};
+		};
+
+		xoagg-thermal {
+			thermal-sensors = <&pmk8850_vadc ADC5_GEN4_AMUX2_GPIO_100K_PU(0, 0)>;
+
+			trips {
+				trip0 {
+					temperature = <70000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+
+				trip1 {
+					temperature = <90000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+			};
+		};
+
+		skin-thermal {
+			thermal-sensors = <&pmk8850_vadc ADC5_GEN4_AMUX1_THM_100K_PU(0, 1)>;
+
+			trips {
+				trip0 {
+					temperature = <70000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+
+				trip1 {
+					temperature = <90000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+			};
+		};
+
+		cam-flash-thermal {
+			thermal-sensors = <&pmk8850_vadc ADC5_GEN4_AMUX2_THM_100K_PU(0, 1)>;
+
+			trips {
+				trip0 {
+					temperature = <70000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+
+				trip1 {
+					temperature = <90000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+			};
+		};
+
+		wlan-thermal {
+			thermal-sensors = <&pmk8850_vadc ADC5_GEN4_AMUX3_THM_100K_PU(0, 1)>;
+
+			trips {
+				trip0 {
+					temperature = <70000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+
+				trip1 {
+					temperature = <90000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+			};
+		};
+
+		pa-1-thermal {
+			thermal-sensors = <&pmk8850_vadc ADC5_GEN4_AMUX4_THM_100K_PU(0, 1)>;
+
+			trips {
+				trip0 {
+					temperature = <70000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+
+				trip1 {
+					temperature = <90000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+			};
+		};
+
+		pa-2-thermal {
+			thermal-sensors = <&pmk8850_vadc ADC5_GEN4_AMUX6_THM_100K_PU(0, 1)>;
+
+			trips {
+				trip0 {
+					temperature = <70000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+
+				trip1 {
+					temperature = <90000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+			};
+		};
+
+		qtm-thermal {
+			thermal-sensors = <&pmk8850_vadc ADC5_GEN4_AMUX2_GPIO_100K_PU(0, 1)>;
+
+			trips {
+				trip0 {
+					temperature = <70000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+
+				trip1 {
+					temperature = <90000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+			};
+		};
+
+		usb-thermal {
+			thermal-sensors = <&pmk8850_vadc ADC5_GEN4_AMUX4_THM_100K_PU(1, 7)>;
+
+			trips {
+				trip0 {
+					temperature = <70000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+
+				trip1 {
+					temperature = <90000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+			};
+		};
+
+		wls-thermal {
+			thermal-sensors = <&pmk8850_vadc ADC5_GEN4_AMUX4_GPIO_100K_PU(1, 7)>;
+
+			trips {
+				trip0 {
+					temperature = <70000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+
+				trip1 {
+					temperature = <90000>;
+					hysteresis = <2000>;
+					type = "hot";
+				};
+			};
+		};
+	};
 };
 
 &apps_rsc {
@@ -836,6 +1020,20 @@ led-1 {
 	};
 };
 
+&pmh0101_gpios {
+	qtm_therm_default: qtm-therm-default-state {
+		pins = "gpio2";
+		function = PMIC_GPIO_FUNC_NORMAL;
+		bias-high-impedance;
+	};
+
+	pa_therm2_default: pa-therm2-default-state {
+		pins = "gpio3";
+		function = PMIC_GPIO_FUNC_NORMAL;
+		bias-high-impedance;
+	};
+};
+
 &pmh0101_pwm {
 	status = "okay";
 
@@ -863,6 +1061,11 @@ led@3 {
 	};
 };
 
+&pmh0101_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 1)>;
+	io-channel-names = "thermal";
+};
+
 &pmh0104_c_e0_gpios {
 	sd_card_eldo_en: sd-card-eldo-en-state {
 		pins = "gpio5";
@@ -874,11 +1077,246 @@ sd_card_eldo_en: sd-card-eldo-en-state {
 	};
 };
 
+&pmh0110_d_e0_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 3)>;
+	io-channel-names = "thermal";
+};
+
+&pmh0110_f_e0_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 5)>;
+	io-channel-names = "thermal";
+};
+
+&pmh0110_g_e0_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 6)>;
+	io-channel-names = "thermal";
+};
+
+&pmh0110_i_e0_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(0, 8)>;
+	io-channel-names = "thermal";
+};
+
+&pmih0108_e1_temp_alarm {
+	io-channels = <&pmk8850_vadc ADC5_GEN4_DIE_TEMP(1, 7)>;
+	io-channel-names = "thermal";
+};
+
 &pmih0108_e1_eusb2_repeater {
 	vdd18-supply = <&vreg_l15b_1p8>;
 	vdd3-supply = <&vreg_l5b_3p1>;
 };
 
+&pmk8850_gpios {
+	xoagg_therm_default: xoagg-therm-default-state {
+		pins = "gpio7";
+		function = PMIC_GPIO_FUNC_NORMAL;
+		bias-high-impedance;
+	};
+};
+
+&pmk8850_vadc {
+	pinctrl-0 = <&pa_therm2_default>, <&qtm_therm_default>, <&xoagg_therm_default>;
+	pinctrl-names = "default";
+
+	channel@4b {
+		reg = <ADC5_GEN4_AMUX2_GPIO_100K_PU(0, 0)>;
+		label = "pmk8850_xoagg_therm";
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,adc-tm;
+	};
+
+	channel@100 {
+		reg = <ADC5_GEN4_OFFSET_REF(0, 1)>;
+		label = "pmh0101_offset_ref";
+	};
+
+	channel@101 {
+		reg = <ADC5_GEN4_1P25VREF(0, 1)>;
+		label = "pmh0101_vref_1p25";
+	};
+
+	channel@103 {
+		reg = <ADC5_GEN4_DIE_TEMP(0, 1)>;
+		label = "pmh0101_die_temp";
+	};
+
+	channel@18e {
+		reg = <ADC5_GEN4_VPH_PWR(0, 1)>;
+		label = "pmh0101_vph_pwr";
+	};
+
+	channel@300 {
+		reg = <ADC5_GEN4_OFFSET_REF(0, 3)>;
+		label = "pmh0110_3_offset_ref";
+	};
+
+	channel@301 {
+		reg = <ADC5_GEN4_1P25VREF(0, 3)>;
+		label = "pmh0110_3_vref_1p25";
+	};
+
+	channel@303 {
+		reg = <ADC5_GEN4_DIE_TEMP(0, 3)>;
+		label = "pmh0110_3_die_temp";
+	};
+
+	channel@38e {
+		reg = <ADC5_GEN4_VPH_PWR(0, 3)>;
+		label = "pmh0110_3_vph_pwr";
+	};
+
+	channel@500 {
+		reg = <ADC5_GEN4_OFFSET_REF(0, 5)>;
+		label = "pmh0110_5_offset_ref";
+	};
+
+	channel@501 {
+		reg = <ADC5_GEN4_1P25VREF(0, 5)>;
+		label = "pmh0110_5_vref_1p25";
+	};
+
+	channel@503 {
+		reg = <ADC5_GEN4_DIE_TEMP(0, 5)>;
+		label = "pmh0110_5_die_temp";
+	};
+
+	channel@58e {
+		reg = <ADC5_GEN4_VPH_PWR(0, 5)>;
+		label = "pmh0110_5_vph_pwr";
+	};
+
+	channel@600 {
+		reg = <ADC5_GEN4_OFFSET_REF(0, 6)>;
+		label = "pmh0110_6_offset_ref";
+	};
+
+	channel@601 {
+		reg = <ADC5_GEN4_1P25VREF(0, 6)>;
+		label = "pmh0110_6_vref_1p25";
+	};
+
+	channel@603 {
+		reg = <ADC5_GEN4_DIE_TEMP(0, 6)>;
+		label = "pmh0110_6_die_temp";
+	};
+
+	channel@68e {
+		reg = <ADC5_GEN4_VPH_PWR(0, 6)>;
+		label = "pmh0110_6_vph_pwr";
+	};
+
+	channel@800 {
+		reg = <ADC5_GEN4_OFFSET_REF(0, 8)>;
+		label = "pmh0110_8_offset_ref";
+	};
+
+	channel@801 {
+		reg = <ADC5_GEN4_1P25VREF(0, 8)>;
+		label = "pmh0110_8_vref_1p25";
+	};
+
+	channel@803 {
+		reg = <ADC5_GEN4_DIE_TEMP(0, 8)>;
+		label = "pmh0110_8_die_temp";
+	};
+
+	channel@88e {
+		reg = <ADC5_GEN4_VPH_PWR(0, 8)>;
+		label = "pmh0110_8_vph_pwr";
+	};
+
+	channel@2700 {
+		reg = <ADC5_GEN4_OFFSET_REF(1, 7)>;
+		label = "pmih0108_e1_offset_ref";
+	};
+
+	channel@2701 {
+		reg = <ADC5_GEN4_1P25VREF(1, 7)>;
+		label = "pmih0108_e1_vref_1p25";
+	};
+
+	channel@2703 {
+		reg = <ADC5_GEN4_DIE_TEMP(1, 7)>;
+		label = "pmih0108_e1_die_temp";
+	};
+
+	channel@278e {
+		reg = <ADC5_GEN4_VPH_PWR(1, 7)>;
+		label = "pmih0108_e1_vph_pwr";
+	};
+
+	channel@278f {
+		reg = <ADC5_GEN4_VBAT_SNS_QBG(1, 7)>;
+		label = "pmih0108_e1_vbat_sns_qbg";
+	};
+
+	channel@144 {
+		reg = <ADC5_GEN4_AMUX1_THM_100K_PU(0, 1)>;
+		label = "pmh0101_skin_therm";
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,adc-tm;
+	};
+
+	channel@145 {
+		reg = <ADC5_GEN4_AMUX2_THM_100K_PU(0, 1)>;
+		label = "pmh0101_cam_flash_therm";
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,adc-tm;
+	};
+
+	channel@146 {
+		reg = <ADC5_GEN4_AMUX3_THM_100K_PU(0, 1)>;
+		label = "pmh0101_wlan_therm";
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,adc-tm;
+	};
+
+	channel@147 {
+		reg = <ADC5_GEN4_AMUX4_THM_100K_PU(0, 1)>;
+		label = "pmh0101_pa_1_therm";
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,adc-tm;
+	};
+
+	channel@149 {
+		reg = <ADC5_GEN4_AMUX6_THM_100K_PU(0, 1)>;
+		label = "pmh0101_pa_2_therm";
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,adc-tm;
+	};
+
+	channel@14b {
+		reg = <ADC5_GEN4_AMUX2_GPIO_100K_PU(0, 1)>;
+		label = "pmh0101_qtm_therm";
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,adc-tm;
+	};
+
+	channel@2747 {
+		reg = <ADC5_GEN4_AMUX4_THM_100K_PU(1, 7)>;
+		label = "pmih0108_usb_therm";
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,adc-tm;
+	};
+
+	channel@274d {
+		reg = <ADC5_GEN4_AMUX4_GPIO_100K_PU(1, 7)>;
+		label = "pmih0108_wls_therm";
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,adc-tm;
+	};
+};
+
 &pon_resin {
 	linux,code = <KEY_VOLUMEDOWN>;
 

-- 
2.43.0

