Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092116;
	b=ZCgNjgKlyZ50IrmwJm2A4ai4xj/mhqQFDjHld8ZwBFe0rFLa6B7w07oJ+E/Q+gVSOVAt
	 A9R7ODjSEiwcuKf62ItHjm386q1KscjiYaZeE8aqk6/yvOHPR+TZ4Bn5FDbO0GdRvJLxn
	 EEX7a8jBlmNEe7QYAO54qpaXfYiOpQ5BQRoLLPSrDZJ3L3s+Z6hv/9r+Kfb01wtA+Bhaz
	 PvXUfW7jLUY1uChUBTm/YeaJStYbb31PqR3xExRzF4EDYIkH5Jnq/ClDkTa7lzu5JU1wC
	 tY92lnI9mO1C71sdG+ELUgKM11TEdlIEndaUeX9hPy4lf0fmngvzW+pJyp8wmTgTGlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092116;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aDvMAGsSM6aLeCll/CpU4XyDf9FIQNhmUslwULGvgKI=;
	b=OOceHFfHn3emBl3Q0QE0EOSnMEeffdIq2eRRq1sYnaGlwoAI2NYfPiOyiAKpHZL2BNgU
	 x6Du7uLCWIejGBqM8mvfBKwsGZxbZi2xwBNHNGrzKiUvTu+icS3rwmgD9oGLbUb9CchPZ
	 05yle+SGh/Ff0NQGkqFV76e9z+DcAwEu/pLzOsB1FKzUtKOAo09svzXtqor+Q5F7Sv1L2
	 jUHTkiha9LzsaMoBqxL+OhaP8jCxjYXOS3wYJCiTJrgmqFbItkK/i8N4k5TRDAaRgyrp9
	 O5ep5ud8kFI+EteyOWAtQi7SDM7spr9xoqwg2OoXX+CTxfOPHRtDGZY0rR3VDQJhzfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ip2bp/gx";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AVo4GX7p;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC4B606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 06:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADC4B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ip2bp/gx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AVo4GX7p
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SNUa804712
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 06:01:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aDvMAGsSM6aLeCll/CpU4XyDf9FIQNhmUslwULGvgKI=; b=ip2bp/gxa2df+iNf
	06LSlad3TCQbaVRX0ykPCaAnKf05AEBeUctGQMu1Gpn3BycClMC9AthvJ7VaZv1j
	4qb5FpZZ8LNSkGs2opfiuHNhWTf8xo7uxzF1v3ezpxz2O/PVSID3FvfiXGO4k0fN
	0TtUS1FhbvKz7AMoUQH0rqzheRSpIuuuvqVHI6YtmGHqEd09N0ZYCiIXTg1CCyey
	bOXHvjrg8Qc/WmFKOd+Cl46dNBvm0mVm0YtLG7Y3IKPMQGiOUeHrzAP/OzlyVR2+
	IsjayXF0CcP3FFl+UqYsVFWpM1hdISmOY0iP6REm4ixKSw8TtnRgCengmXEVmxO/
	+bCs9g==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9stbrbu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 06:01:54 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f23cefc9deso1814475b3a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 22:01:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798092114; x=1798696914; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aDvMAGsSM6aLeCll/CpU4XyDf9FIQNhmUslwULGvgKI=;
        b=AVo4GX7pfPSSTOqdbboIq7oVlGZgYa0TWb9IwcB4BVcEYQIcJxg7CPOEMX2wBT9+1h
         AmVbr1N4w1W+B0dydrAwbhRA3PRtGbeA+YnelBonrNLQqcR4sYQDadT3z4rwhMCzna6H
         NgCBnE7rEF79KABPdDksD9wwTzRbiGLCNQxb7iNtUmu1lVu3NDUC09zhmDbhk7VQqKq3
         Q1UMd/qIl1fnvbzO2BqOwAnBL9jZBpc/wAoa0FJX9nsLqz+BMJ5+WgzsbPSATXTO9OMe
         MD5Vh/MDOZ4SKYJXXFV6E4nWvadqMSrb8fbbj67vzkB3LYL77mKO71MAdsaHSwISLRA7
         vlBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798092114; x=1798696914;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aDvMAGsSM6aLeCll/CpU4XyDf9FIQNhmUslwULGvgKI=;
        b=2GgpF0G4DF0sU+2b/HzH/TsWeoZOIO4XTF0gXPAjhp24SoNzyrIzObF1cPCvlk19jD
         n0+a2hp+fi+smZwH4KVqmDgqGpFy7F7MK/45gIRucIg1HO/gQ3L89cea4+pfxTWOhGKa
         1yqTVYCWr1AbgGVQXcwrl8q4UX06cMCuXybZZh6iWQEK59fyE7iQOCmMjlmMVgn5Ekcs
         llm1cJ8KcqhsSvULAHHMfZ+lVeVNfJMKo81KemL68ny0VxO6MoJ9r3MaVkqHjkk8pbzi
         IgMo3ov7gk1F7QltHb14Er+erVnkCWdZe8BnpvR3vKKsgzrG3yXEoUKUdu3oRFMDXHMV
         BD0A==
X-Forwarded-Encrypted: i=1; AL+hErETrntDOEJd4q59BwDJm6Gw78iUYBwWvN8fG3FldsSzwKxs0ZDjfIKb+swuOwRyvmRdAlOCav0Fy1xEuwHi@vger.kernel.org
X-Gm-Message-State: AB4q+uHKaKCkQnwF+gJCyrgXUI3bHTGVyEKHWoqzsRRp6DumdQkE8cBB
	lHwVtTGalTPHvEsHeli+9d9esXF0xNuUo8c+PLAhtIZ5k2Q80CKmAvcRMxE83hEyuI1uvTP1bro
	CfUR0WENqv0mFH9bXs8BaEEfbfJkdbrSigesr7TxDHxdcpk1jIn2GVpa68QhOgbdjg6Ag
X-Gm-Gg: AZFdTZeB4i6tbdjQ7LE6EX73BvkhwxE+BST66/gQfe5dn1+tR3v2GxXI6ZFKeVC8oex
	/vrPmP0XJMmSZwwJNo/tWwpR54KwybsnGGaEJSW/i5NswsuOy7be9hMqLL4ClgIugQW5lUhwbmP
	8BmsiDsPCZf/0E83exhvsLKseKlBB6BfLRkSlwgKnTRguknESiqhwgh1+MNVtCo8JktF4xrkv+n
	ske2J5XGybr2KlxTNpyDbtVNpICxi/oanfkOpYjQca00gA5SoHYRPmdc/WJrOGa823drnTvLNbq
	lDDgwkc/wxoGpG2mQ/VNvCA1kIgjCcpKtEfWP+zOh01QPyuDNi+SRJd43Ob/oNLN/95pMqEiS+w
	ib9cg68/fO2RYvRyeM524nTMBpZ5E8gMd0663r5mLXDjmScIi2AJmwg5i0//ChsWA5B9WKG7Eid
	bMl1k1v70kE3xjESEX2A8=
X-Received: by 2002:a05:6a00:1f0f:b0:8f2:380a:6bec with SMTP id d2e1a72fcca58-8f274d98567mr4123372b3a.10.1798092113526;
        Wed, 23 Dec 2026 22:01:53 -0800 (PST)
X-Received: by 2002:a05:6a00:1f0f:b0:8f2:380a:6bec with SMTP id d2e1a72fcca58-8f274d98567mr4123344b3a.10.1798092113010;
        Wed, 23 Dec 2026 22:01:53 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.22.01.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:01:52 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:25 +0530
Subject: [PATCH v4 25/25] arm64: dts: qcom: hawi: Add DCP support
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
Message-Id: <20261224-jshekhar-dcp-v4-v4-25-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jean-Philippe Brucker <jpb@kernel.org>,
        Sumit Semwal <sumits@kernel.org>,
        =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        Saravana Kannan <saravanak@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        iommu@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=5383;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=kpPeEJipB8stotueqFlUJFAVJTNiwO2PhIB7ehuYNYo=;
 b=JPWFOfybB2WXqo3Jz0B7KjtXSGYP7fdttrPa9O+heRCOsrXcTdYMawY9aErCMYSHXzT3AFDlZ
 csoW47gyZ6HAtDtpwQynFrn5aRDTCHdrBv1hEla7Pzjcd9907wNPleM
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXwW/d2Ho8zILD
 pyEfP8MiJCCLskLw4NJy7OG7mHk9vvZ+uIEk2UHCtwLvtgzu8Nmv1akI37ZzaeECtPjmSwIhpek
 NE7Maa0BtHhbBcOm6f2UQFt7wiurutA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX/oNRD0HjwUGj
 i9FHMT7NptXdQDKZ8EodUDZqvrC2bht1uO7NHn+38r5JrdIrpVIfQheaLTAYJPUhrZVWD1WfS02
 F3AMVf7NJvRBEp5+mupi4oVYRPZWdTIeU3PCAfYE0pPVpsNd4e7r+Jd7VQgBMYnrlhfaKP/xQBH
 HH3rrzb2dSBDRRv6hWqIj+NfgLNQTOHy/KUNdhUeSzyRgWWu+vWsOcU7l3VseIWnpyWPOws2h74
 Mc+9ph1XH78wJYjpAEcS0OXZ1U4BIKrLIOfidet3gZVtPqRitALCGSGibX234dGAZX0P0jKqYYw
 J6G+ROARvVRYes0BxkS+1TzQaWzcg0VHaiD/HdGr2CpDCoyuYSSHUtX11hnQdxIbnDupcXDDmqS
 yYeNvUykU14lYWYV8qWgy/BG1ePVLxz4KWKIQSWjCYwD1L6aBPYskSxtNBLgSG+ar/OD+WDBWfS
 e12hAozZ2CGkBCGxx5Q==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2cb552 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=cp69EZODLtjo7xmYzNYA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: KsJShp0fYp_5NVCqZrIxhepnAbCBtghJ
X-Proofpoint-GUID: KsJShp0fYp_5NVCqZrIxhepnAbCBtghJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023

Hawi display hardware is owned by DCP firmware, so the platform device tree
must describe the Qualcomm transport wrapper, firmware display subsystem,
power-notify channel, IOMMU contexts, and display graph used by the MSM DRM
driver.

Describe the Qualcomm DCP transport and its VirtIO-MMIO child,
the IPCC power-notify channel, IOMMU assignments, firmware-visible IOVA
range, and DSI display endpoints on Hawi. Enable the DCP display device on
the Hawi MTP platform.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi-mtp.dts | 108 ++++++++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/hawi.dtsi    |  54 +++++++++++++++++
 2 files changed, 162 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hawi-mtp.dts b/arch/arm64/boot/dts/qcom/hawi-mtp.dts
index c38e5fab7a2c..50484d006db6 100644
--- a/arch/arm64/boot/dts/qcom/hawi-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/hawi-mtp.dts
@@ -34,6 +34,18 @@ chosen {
 		stdout-path = "serial0:115200n8";
 	};
 
+	display_panel_vdd: regulator-display-panel-vdd {
+		compatible = "regulator-fixed";
+		regulator-name = "display-panel-vdd";
+		regulator-min-microvolt = <1100000>;
+		regulator-max-microvolt = <1100000>;
+		gpio = <&pmd8028_e1_gpios 2 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		regulator-boot-on;
+		pinctrl-0 = <&sde_disp0_vdd_active>;
+		pinctrl-names = "default";
+	};
+
 	clocks {
 		bi_tcxo_ao_div2: bi-tcxo-ao-div2-clk {
 			compatible = "fixed-factor-clock";
@@ -995,3 +1007,99 @@ &usb_dp_qmpphy {
 &usb_dp_qmpphy_out {
 	remote-endpoint = <&pmic_glink_ss_in>;
 };
+
+&dcp_dsi0 {
+	panel@0 {
+		compatible = "novatek,nt37801";
+		reg = <0>;
+
+		pinctrl-0 = <&sde_te_active &sde_esync0_suspend
+			     &sde_mdp_vsync_p_1p2_active &sde_mdp_vsync_p_1p8_active
+			     &sde_disp0_rst_1p2_active &sde_disp0_rst_1p8_active>;
+		pinctrl-1 = <&sde_te_active &sde_esync0_suspend
+			     &sde_mdp_vsync_p_1p2_active &sde_mdp_vsync_p_1p8_active
+			     &sde_disp0_rst_1p2_active &sde_disp0_rst_1p8_active>;
+		pinctrl-names = "default", "sleep";
+
+		vddio-supply = <&vreg_l12b_1p8>;
+		vci-supply = <&vreg_l13b_3p0>;
+		vdd-supply = <&display_panel_vdd>;
+
+		reset-gpios = <&tlmm 210 GPIO_ACTIVE_LOW>;
+
+		port {
+			panel_dcp_in: endpoint {
+				remote-endpoint = <&dcp_intf1_out>;
+			};
+		};
+	};
+};
+
+&dcp_intf1_out {
+	remote-endpoint = <&panel_dcp_in>;
+};
+
+&pmd8028_e1_gpios {
+	sde_disp0_vdd_active: sde_disp0_vdd_active {
+		pins = "gpio2";
+		function = "normal";
+		input-disable;
+		output-enable;
+		bias-disable;
+		power-source = <2>;
+		qcom,drive-strength = <2>;
+	};
+};
+
+&pmh0110_d_e0_gpios {
+	sde_mdp_vsync_p_1p2_active: sde-mdp-vsync-p-1p2-active-state {
+		pins = "gpio9";
+		function = "paired";
+		input-disable;
+		output-enable;
+		power-source = <2>; /* 1.2v */
+	};
+
+	sde_mdp_vsync_p_1p8_active: sde-mdp-vsync-p-1p8-active-state {
+		pins = "gpio10";
+		function = "paired";
+		input-enable;
+		output-disable;
+		power-source = <1>; /* 1.8v */
+	};
+};
+
+&pmh0110_f_e0_gpios {
+	sde_disp0_rst_1p2_active: sde-disp0-rst-1p2-active-state {
+		pins = "gpio9";
+		function = "paired";
+		input-enable;
+		output-disable;
+		power-source = <2>; /* 1.2v */
+	};
+
+	sde_disp0_rst_1p8_active: sde-disp0-rst-1p8-active-state {
+		pins = "gpio10";
+		function = "paired";
+		input-disable;
+		output-enable;
+		power-source = <1>; /* 1.8v */
+	};
+};
+
+&tlmm {
+	sde_te_active: sde-te-active-state {
+		pins = "gpio86";
+		function = "mdp_vsync";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+
+	sde_esync0_suspend: sde-esync0-suspend-state {
+		pins = "gpio88";
+		function = "mdp_esync0";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+
+};
diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qcom/hawi.dtsi
index 77d704fa6cf7..ca4effff845c 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -6854,4 +6854,58 @@ timer {
 			     <GIC_PPI 11 IRQ_TYPE_LEVEL_LOW>,
 			     <GIC_PPI 10 IRQ_TYPE_LEVEL_LOW>;
 	};
+
+	dcp: dcp-power {
+		compatible = "qcom,dcp-power";
+		#power-domain-cells = <0>;
+		#address-cells = <2>;
+		#size-cells = <2>;
+		ranges;
+
+		mboxes = <&ipcc 13 5>;
+		mbox-names = "dcp-power-tx";
+		interrupts-extended = <&ipcc 13 5 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "dcp-power-rx";
+
+		dcp_virtio: virtio@9be8000 {
+			compatible = "virtio,mmio";
+			reg = <0x0 0x09be8000 0x0 0x1000>;
+			interrupts = <GIC_ESPI 956 IRQ_TYPE_LEVEL_HIGH>;
+			power-domains = <&dcp>;
+			iommus = <&apps_smmu 0x15a3 0x0>;
+			iommu-ranges = <0x0 0x84000000 0x0 0x04000000>;
+			dma-coherent;
+
+			display-subsystem {
+				compatible = "virtio,device34";
+				iommus = <&apps_smmu 0x400 0x2>;
+
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				ports {
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					port@1 {
+						reg = <1>;
+						dcp_intf1_out: endpoint {
+						};
+					};
+				};
+
+				interface@1 {
+					reg = <1>;
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					dcp_dsi0: dsi@0 {
+						reg = <0>;
+						#address-cells = <1>;
+						#size-cells = <0>;
+					};
+				};
+			};
+		};
+	};
 };

-- 
2.43.0

