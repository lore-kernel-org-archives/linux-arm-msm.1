Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232715;
	b=kSZMm/KlZ72vPzVHJTcxKzEjKZ4SOhQtrz8oEZ7R14QB5S8qUsFPbReLAjTSu5855n3C
	 zWr+qSVknNZW3Hlsy+73rEjdJQhB4DwHJvVoaGjtBbRvA6hb9QTz4pMmOok7GmRTtJG3F
	 tszJ1fk0dkv6/O2+X8Uaxq+TiRglNons0JEX6quuS1KCI8OIMSaNOrHYp0ou7vVvg7982
	 suByQ9NzJbGLTUUHk0AWlVhdvgVZb39wGOxmRpgvQ5NqzSetCy6Bq2um/i72j7ZF1eThe
	 lBlj2wMtupu4wQ6si0HnFzbh9wxm85fcuNxCqXwHC+XD6ma5goudlSfRXGBYaoZXzoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232715;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ppuFRcNCCZ9oaN3WmhMbNO1TgzkF3w6V6upZaKydOnk=;
	b=tysyzNPoeNva+7VewSbLCWHw84cOT2XbAiWpbLhhGkGBGdBz8tq4r6NQFc1WCJvY06az
	 NPayBjHY3Alw5VTsBgo0//tSvrLABTR/BpzgpUt89eFKeA05Ii00N9eRwHLVW9ggjlpA9
	 PUzV26pxVNTmxPS+TdwcNiI7bkh0TNHwNnMF3xR1gV9SXK1hwglsHlXt33lhMmbcCGn2r
	 PCMlEvvRR66I9SB07e32q8vJLLJOWGtmlx0rZUYUdtDfg5XAmtNtYhSd46lMfGQ4KK1aH
	 1YwI5MxurlkndavdQCa/575Qnlg+vK3D+v8D3Ni4avGVTo1yffi/sUaQA4R3Lf+ozeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gypKznVJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eq1wptf9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 092B2606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 07:18:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 092B2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gypKznVJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eq1wptf9
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3fD722326578
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 07:18:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ppuFRcNCCZ9oaN3WmhMbNO1TgzkF3w6V6upZaKydOnk=; b=gypKznVJi3P0f8u9
	GR4o9NmIG03G2rfXv9bYtQnzEy6tyP6OdsTyTNcUjDOVsTjpHcQFU25xzbh+qBwZ
	aSs6Fu+LeQ8U5cMGk9NOgQ9gvQnlQxE8Lx6fKAreF5cn1w89ob8TMoNxnkrWmifv
	Wj72MSuVpmwl7IbeiapNFkq8vtTlCtlfHAgeULpoAeFOcW1UWUkNlOdTuETZ4z6O
	6tx1oyvo1Bi46eYiwOUr5Jxn+VbMui3uv+CErlP3K039CHGJyb0EIMsGAYhgesN6
	YxTn6mxmnjNKU2XuilFA7kVnqqW/39h06RXRzabx82efNtTHNjnkuBaAUGQyPiO3
	Io5Rkg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrmu2n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 07:18:32 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-30bcb065bfdso4474064eec.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 23:18:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797232712; x=1797837512; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ppuFRcNCCZ9oaN3WmhMbNO1TgzkF3w6V6upZaKydOnk=;
        b=eq1wptf9ij2VjSvhqBzVfxTBiFUVGKXMBEBC6p6R8PP0f2M1eEZxbkQWGpz5Vk/xvv
         vvPv5NwYZwxMIMvPlJ6FZIJLGlkbQ6ApilEum1KKmaIJk8Xz9qJdM93gHxc1yIdSWA9+
         Oz6jmXS5GZZ9pTvKT8wL506Mn/P5MAdrW0KGnbl83lbiVtpph8VXXhk/W3zi269fj2t2
         rL9IrDyYVsxO2D3DKRxvhdcUFbXU2QWRCsGff/wauSheRjJ3dUJ46Z9S26d+SRVsVNwv
         BMVzvk3uLNGexo/KDu2HgrHmHTJWdueHTcsA6fgRGltUC3j4mBjGPJbYKJWhMaWWjlg9
         qbkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232712; x=1797837512;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ppuFRcNCCZ9oaN3WmhMbNO1TgzkF3w6V6upZaKydOnk=;
        b=EEXSqON2NnUOCubPYXl/Y7Feh+u+VPUXURQy0g8ysFcE0ylwoap1w2A/ffRDT2EQIW
         jQcy9fzlgG7QT7R8pwC3rCv4/xZEx8GBXm0kVV0QI1E6HhUue1+hVpWyPumQKnbnAxvk
         xI2+coFWx8IEWLQhodqzGCxt94qOJEXjZWOh4wWU5E8kxA6lqBW3wpBg6xcrGPeVxnCJ
         UL3nqLTQrErYTTo7IDymFO7gK+HNcu7xTFZGAfO+oBDznMgmaHtKB6VBL8WtFDdS23LF
         cxb+Y+13fDkXHU8HELi0wyrbj6MdLUia3sWKECrR6WEMYnuLJpTTZpl2iGhs2mQdAkaX
         OoVw==
X-Forwarded-Encrypted: i=1; AL+hErFZj+Wlqr3584HLn+i9a3jzuQgzKq8KLW/aRttogq8Hc8Zsq8zK4kJQeP//5SDCBUJ4n3zsc9BM1kvg+EkC@vger.kernel.org
X-Gm-Message-State: APuU4Z9oTRksBU9vrl+4Al9F5DP8387EDS+KFzGLy3mTPbdb03KtbVK7
	1sqlRIM/JT9iAivPSvoF+tkvZ78I232lDdv66wOto7vBMUaeHOaTxo6a60Csq+6FbgP832RQxWC
	d7MS+jUUUHz8CRGEN3Rgva8MaY0GtoNc6n7lv/pLE8mzhOirNN96EyeGxj2Z9xAp9vFmC
X-Gm-Gg: AZFdTZdt/8nHCnNE9umtwqbBQXsJ4k3CCsKkzpkz3B2Kdb2WOhxIlVLYGjmEtBHhQNt
	JkfnUsvEBAJQG7Fi3vpWGWT/iAtrnruQ8GYFDQMfeMVXMY2rz2dpBmfHh6Je+B+lX8SO9x/E9kR
	UhpS4HdxBEHNbRA2xCdaWCDGf0+qVmi6HrbmfKX8CKWq4pTWQpnEr1Ve4IBGrikFKwrmjyAGsfa
	i+nQHKgP4qDvXecItiP/DE5Fo/lmcDr4cNMVHToXjdp/jOmGaFY8POV5HikOAdVb5br63G0np/m
	1DPQv1wodUo9is+Zx1A719JKDU2Ro07yM5iLWMEsLl5PwMWhT8PfINstBFFHTqYpOsmyJ8quc3k
	4ZUHUeWG6EaF0IHAgRuO8BXJnOe0KQ+ub8erGeQ+nZx3GVJP/f5qHXbrVOVpju5E7sJ+6BGAUpR
	i+VOztoLdqSj4pZZ1aXyadKP8FAFQHkOVFMPUe
X-Received: by 2002:a05:7300:1485:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-389f63c2acemr7218247eec.14.1797232711835;
        Sun, 13 Dec 2026 23:18:31 -0800 (PST)
X-Received: by 2002:a05:7300:1485:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-389f63c2acemr7218200eec.14.1797232711217;
        Sun, 13 Dec 2026 23:18:31 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758ec66sm23461674eec.8.2026.12.13.23.18.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:18:30 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: dianders@chromium.org, neil.armstrong@linaro.org, jesszhan0024@gmail.com,
        maarten.lankhorst@linux.intel.com, mripard@kernel.org,
        tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
        andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        yuanjie.yang@oss.qualcomm.com, tingwei.zhang@oss.qualcomm.com
Subject: [PATCH 2/2] arm64: dts: qcom: hamoa-advantech-som-db5830: Enable eDP
Date: Mon, 14 Dec 2026 15:17:07 +0800
Message-ID: <20261214-hamoa_come_edp-v1-2-a1e60279ce19@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
References: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyOCBTYWx0ZWRfX4VUUmybvl6Yl
 ZinO/BB47knfFblBuYGhnzIkRXTafq5Y8H8BTXYWAaqKAMS7Xi6Xnj1iE90Hwetkg+hq06mNRTd
 M+N3GA4M11mIPoGtHyKoXqjaMSsQc3IZGtN1nYk4LFfdt0WvQMclOpKnSJqAu197kEyangbIzQZ
 9toTp9Uyty6MvKWgrAoIAjOZ/9LqcEtd3rbtIiX9wazS9p4KWaGiEgx1oIou83PgzAkRtwvoURj
 O8cEmleWjC0vxIuNKd+n7z6j/Vc4bc8NYExnv0da14hudVRZQZZUmAiV9qPlpJhWyjh4ZowsEhz
 kRFTwnW50L6/7j7smKveWoHl/S7cIHZxKQNwQOsn4EiIOi0NDIEwSwwS5IplmteUvX+GrEwMKFU
 YXSa0lgAxsJFV7YH2hxFYm2HJj3skVczSRn0DHUV2BUL3aofgr7BVSR6EF7YYnwNNJv8SnTtSAI
 fEUKENwvTJlnQwzUGZg==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1f9848 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=8fCLvRzxrTBRzoNViqoA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: ef2Y1rZstu1K2ZS4KKYzdZmweQ1nZWc1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyOCBTYWx0ZWRfX57+1RdEJE8b+
 +W255CGrTuooFLlqzCi091FyggvA5RAlNOYYwNg4vPcxIrWa/BQxe+9aSdCIYfsNufmdSiKQUnc
 JjmyNX9vo0Rpptkk8VlYjHTPNEZvcxQ=
X-Proofpoint-ORIG-GUID: ef2Y1rZstu1K2ZS4KKYzdZmweQ1nZWc1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140028

The Advantech SOM-6820 routes eDP0 (EDP0_TX0/TX1 only) to a Chrontel
CH7513 eDP-to-LVDS bridge, which feeds the LVDS port of the COMe
connector on the SOM-DB5830 carrier board. The bridge is not described
as a bridge node, since it is controlled over the AUX channel like an
eDP panel and is handled by the generic edp-panel driver.

Enable the eDP0 controller and PHY, describe the panel limited to two
lanes at up to HBR, and add the supply regulator and the PWM backlight
used for the LVDS panel.

Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 .../boot/dts/qcom/hamoa-advantech-som-db5830.dts   | 89 ++++++++++++++++++++++
 1 file changed, 89 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hamoa-advantech-som-db5830.dts b/arch/arm64/boot/dts/qcom/hamoa-advantech-som-db5830.dts
index e2c2a162c999..28c3dcafd89e 100644
--- a/arch/arm64/boot/dts/qcom/hamoa-advantech-som-db5830.dts
+++ b/arch/arm64/boot/dts/qcom/hamoa-advantech-som-db5830.dts
@@ -20,6 +20,15 @@ aliases {
 		serial0 = &uart21;
 	};
 
+	backlight: backlight {
+		compatible = "pwm-backlight";
+		pwms = <&pmk8550_pwm 0 5000000>;
+		enable-gpios = <&pmc8380_3_gpios 4 GPIO_ACTIVE_HIGH>;
+
+		pinctrl-0 = <&edp_bl_en>, <&edp_bl_pwm>;
+		pinctrl-names = "default";
+	};
+
 	chosen {
 		stdout-path = "serial0:115200n8";
 	};
@@ -53,6 +62,20 @@ dp1_connector_in: endpoint {
 			};
 		};
 	};
+
+	vreg_lvds_panel: regulator-lvds-panel {
+		compatible = "regulator-fixed";
+
+		regulator-name = "VLVDS_PANEL_PWR";
+
+		gpio = <&tlmm 70 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+
+		pinctrl-0 = <&edp_reg_en>;
+		pinctrl-names = "default";
+
+		regulator-boot-on;
+	};
 };
 
 &mdss {
@@ -75,6 +98,44 @@ &mdss_dp1_out {
 	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
 };
 
+&mdss_dp3 {
+	/delete-property/ #sound-dai-cells;
+
+	pinctrl-0 = <&edp0_hpd_default>;
+	pinctrl-names = "default";
+
+	status = "okay";
+
+	aux-bus {
+		panel {
+			compatible = "edp-panel";
+
+			backlight = <&backlight>;
+			power-supply = <&vreg_lvds_panel>;
+
+			port {
+				edp_panel_in: endpoint {
+					remote-endpoint = <&mdss_dp3_out>;
+				};
+			};
+		};
+	};
+};
+
+&mdss_dp3_out {
+	data-lanes = <0 1>;
+	link-frequencies = /bits/ 64 <1620000000 2700000000>;
+
+	remote-endpoint = <&edp_panel_in>;
+};
+
+&mdss_dp3_phy {
+	vdda-phy-supply = <&vreg_l3j_0p8>;
+	vdda-pll-supply = <&vreg_l2j_1p2>;
+
+	status = "okay";
+};
+
 &pcie3_port0 {
 	reset-gpios = <&tlmm 143 GPIO_ACTIVE_LOW>;
 	wake-gpios = <&tlmm 145 GPIO_ACTIVE_LOW>;
@@ -95,6 +156,27 @@ &pcie6a_port0 {
 	wake-gpios = <&tlmm 154 GPIO_ACTIVE_LOW>;
 };
 
+&pmc8380_3_gpios {
+	edp_bl_en: edp-bl-en-state {
+		pins = "gpio4";
+		function = "normal";
+		power-source = <1>;
+		input-disable;
+		output-enable;
+	};
+};
+
+&pmk8550_gpios {
+	edp_bl_pwm: edp-bl-pwm-state {
+		pins = "gpio5";
+		function = "func3";
+	};
+};
+
+&pmk8550_pwm {
+	status = "okay";
+};
+
 &thermal_zones {
 	gpuss-0-thermal {
 		trips {
@@ -162,6 +244,13 @@ trip-point0 {
 };
 
 &tlmm {
+	edp_reg_en: edp-reg-en-state {
+		pins = "gpio70";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-disable;
+	};
+
 	usb0_dp_hpd_default: usb0-dp-hpd-default-state {
 		pins = "gpio122";
 		function = "usb0_dp";

-- 
2.43.0
