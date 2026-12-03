Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796279855;
	b=QQ3m86VcW50UTgDC3ACAOtI9syWyA4OIrM7qhq1LO9MemYZL/komOG8n6KQfMxFRi0Z7
	 cirkSwLrZTFW9jRB/rbF1KAgZ1clnnm+PSap2YeJmCFLeguoS80/OLSAU1W8iGjwN+L86
	 obgaKktrSVgnlUTO+QRmTxHFLjr2EgjuN/TnSFXqGRUuKVnN+twAJhWiX8Qzwmq+mBege
	 dGJ86zAYqAb7LL8ChJrmH9EVZ139mqTb26WqZFtJ672tsJgFOfAO5M7/nJSDnM4qYESaA
	 DG5W4WROmb9v08nHlEBFRd0QQc2A+XLRMzu4h5G9n2PgEa0EbnnUDPxag6P2LpVw3/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279855;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BH+44kbkFwCY0b73R0AemRC1xb87RX9YCMlZpaiOoeU=;
	b=vU3NHjuqHteK4hkMTqZ+c7NrNwk8FjIhFbWSRkUxtbBOxDTLXyvce2oUEg1u2cM1nWM9
	 i3J2djg1DWZZ7dYxTZZhNCUpoHCNYDB0XyyApvNKNElhBrkxEWy6hV3ZM8rK52xT+m6rB
	 U92v9mhqzGL4N4ZJHQFvZ6ucu9eFg+avYwpRT0uE08YDR4hMGWUucqj/qDKmk8+nJwy7E
	 XALWjbxksaUtjEoyO7+QlD2Sk581s0EVCUoNLKgEPnffNEGG8AZisYVL4x6IWMQg1WR37
	 XLwm0QLdjw9l46owCh3gDkvgWM/IukpFuwE/VMVWynHkhw70Kyahk3G+DvCZqH80oJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EEUsvYQI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HQwH+JH6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95105606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 06:37:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95105606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EEUsvYQI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HQwH+JH6
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B336K0g098657
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 06:37:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BH+44kbkFwCY0b73R0AemRC1xb87RX9YCMlZpaiOoeU=; b=EEUsvYQIKbv7myDM
	E4WpJITJZB4vVDZiYTtjXjzX6p3ugZZYXL5JXFCfXcs87TJ2Jh/u8LbG038E3Kw5
	63rWki5ILyFlX+qXglWrO+OG6hlkwAfNR4kru579gdFpxHKIh4AoGvAZ7MnzWCjO
	rxUz+nGSCnaX85TIM77yWrLEsZp5KpUJd+BtNcXFjB+WOYLmgPqWP+PbGOc9uqBi
	6RMnreKEfBAOPjT++c1kvrtty8CwBY3zNVg4Gr0/j6/OI5HDofK7x1FeqzdhkL6r
	4vxzsBjbWhYhoDzwRzpbxO64AaLlO638Yy0/4flEi4v1k0cikAinNLpdgLn72iI4
	qilMjQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjds29w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 06:37:33 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-384c78aa0dbso16981407eec.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 22:37:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796279852; x=1796884652; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BH+44kbkFwCY0b73R0AemRC1xb87RX9YCMlZpaiOoeU=;
        b=HQwH+JH6GZEOomiPY7w8+IF0pxE4qceRZbJEPV9fSZYMIyWwxjMiBXDCJyXBFU489Z
         vEz5mLes01aZFUIsdPI/PTJt5MIbK/1jKiWL0bU8LAX69J3wP3Alo7R+qt4YOATnBieH
         TE29UOZw33KNp+SwZTBnzFldjXxmFbuDbYUMq+ujfQfvz/20lisoD+jTUnBMvpMbgvVS
         1JttOYn4Sat+TirTTG2kebxvOeZumN8/SgvZlUmsdrkQVnd+VQU95LF0ZuSqzGdjRtzv
         dfowH3uWo0lgUezC/SIqGfO8JZGHAYW6vVhz7OO7NcKdUZVSTZHXGYxFkowABM2nnaHE
         mhxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796279852; x=1796884652;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BH+44kbkFwCY0b73R0AemRC1xb87RX9YCMlZpaiOoeU=;
        b=arY0aDAAat+NPeBx2aPVpvP2lnu1JoeARAMAMk9PorgRZO2/BBNUmTY/pGJquOz54B
         tSN2tq5CjKxhxtOK9++eTWfmNEGjA1ZsDLSbedHwjb7gh7g+YncFHx72iGQwwN3II+Rf
         CtBsmtXApzNkza3jpFexuKQ5t2phe0N67Si6KFCENJFYoJ8pv5HC7e4fPy3N6BIEsbpT
         iIb20LKPXNamHE/CookrbKW7XRAyZ7uxjOWDhsWqXrNJP5nbvzkwpIwwfrMZZJd6mO6A
         wsWyQHidMt0fSgpnkKZqBYlM4Liivd2VTe+GyBOvst9K3P5FWkPsQLmnFFBPb3zBHWvJ
         SalA==
X-Gm-Message-State: APuU4Z/hbgbBE2NCIY0P7+l1zB9H9AA/Scu2pgzAXtd4HmCOICSis3YA
	dmmtJ1+Ihoyfwe5exY4L+Mu2hW5GS7r/E6MnQUm0QZBdC55u7bJ9qFEqL2tNFrLphKvaN6Bc1m9
	WVcw9+SA08PXT0ITwADhCxzGzzDVmfTXbgAYtZFbWRFcwQpqc8DI0fQQUWYpewPdo1fX9
X-Gm-Gg: AZFdTZeNdgFXtAETb8t7ucQm3mqlfAAZdkGM3v1fXmFuT3svvFc5O4gyEJk9vIP3b/v
	18NcioZ1eoes+HDLjhCKx8s9xddMxHC35CKqHwD3fI7JfcYzHFBzTJBFqoupx98hzCi6eg2bG0J
	s9oCBv9LXb8fYb17eu0hcqNXXKcb2ZNekgBgwdYqN+q4ihUpleuGA/deH9tzsiLUVrPzSzT2kLH
	WJwD9NSd9BRmooh8GOJZAyiwyccN9p4XrZYqAEWHk4WPf2WoRIFSlVdrbn0tHl8gJDgWNUCI0JE
	kkO3v2GD372bJakmzH7LzlYA2GEF5rHa9w3Fb7E2ZgbVnqevAdgZe2Ccl03pLju+wH5jRrYuxD/
	kHzqavcinLbUNFNV1ciTAl8JXqo4XR3fF1DmrcRAEWFQuSl/75Dr1Ctbfff4FPrwQ861YzJAGsI
	AMb6m1Q08k4kDcqt+NnUFuC+4l+0dv9iD8h8aaPcjUweI/pNLYe7AApWThfCZwZ5V3Bq1QF9t5o
	IhU00B4H9CW
X-Received: by 2002:a05:693c:8953:20b0:386:a70b:75dc with SMTP id 5a478bee46e88-386a70b7837mr34071935eec.11.1796279852388;
        Wed, 02 Dec 2026 22:37:32 -0800 (PST)
X-Received: by 2002:a05:693c:8953:20b0:386:a70b:75dc with SMTP id 5a478bee46e88-386a70b7837mr34071910eec.11.1796279851791;
        Wed, 02 Dec 2026 22:37:31 -0800 (PST)
Received: from hu-kathirav-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm85547502eec.0.2026.12.02.22.37.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:37:31 -0800 (PST)
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 12:07:18 +0530
Subject: [PATCH 1/4] arm64: dts: qcom: ipq5332: add reset to SDHC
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
Message-Id: <20261203-ipq_sdhc_reset-v1-1-eaf221188ac8@oss.qualcomm.com>
References: <20261203-ipq_sdhc_reset-v1-0-eaf221188ac8@oss.qualcomm.com>
In-Reply-To: <20261203-ipq_sdhc_reset-v1-0-eaf221188ac8@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-ORIG-GUID: IpM8y1w8eCu66DMbtqwl2n4Tdph6QZHP
X-Proofpoint-GUID: IpM8y1w8eCu66DMbtqwl2n4Tdph6QZHP
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b110e2d cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=v-amYK1IqqXJikkxqtMA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfX44kUZJevsUbk
 Zl1YKxCegyPAmRhApDkbuOhVfnlSlYrP1zIj65BQMDApvGpq0gJyIU7ceUrQhe0kW1VvFTBzwD+
 FyZxMuasIWj1pJmJhgSWDaHIZflAxZk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfX3Zs21uJKI+Kl
 xBur8NFtKbtlafr3+Kk5KA92G+VpHIFwQwUsWjXalVxkjwlS6rGg1TslGtm8QhSc6/dvtL3R9Lm
 5ynVGnTulSAkZWwYH55LTLW8NyJARSyXwO9hODD7ciuMMDOSCyp0yqYqZ2aURYadBJSRRW5VMkk
 HWpsa01RTP0KjA8VXE4PiO0Sx0NnG/Rv8ynhi9DAiGuqklV9AwMYQmAU/kwulaE8HlNlkc6UZXj
 8SF8SJCF6JtCPKqcVukKzvKclMHOhRGz3ZcyjpuY7MU+EEvZqIYJWbOKgZITo9jMWeT9YOBE+U9
 M/0xdwKlm57k5zXHch/s+iSUHQ0ybHtdAT35fRCd+t10b0JltK/384pfNdfemvG6zR/pIH+wEfU
 Wy+aLcK6sgO2CvEGS9B9t/IGZBrol2n3poLTm91qPM6CMBgC0HTxBFOnUATsZKJmAwB6b4r5ZTo
 F2WWC4aVuZbHmENPA1Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030026

Add the reset to the SDHCI controller node, so the controller can be
reset to avoid timeout issues caused by the configuration left behind
by the bootloader.

Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/ipq5332.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq5332.dtsi b/arch/arm64/boot/dts/qcom/ipq5332.dtsi
index 25c32e966de9..d0347de71f18 100644
--- a/arch/arm64/boot/dts/qcom/ipq5332.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5332.dtsi
@@ -383,6 +383,7 @@ sdhc: mmc@7804000 {
 				 <&gcc GCC_SDCC1_APPS_CLK>,
 				 <&xo_board>;
 			clock-names = "iface", "core", "xo";
+			resets = <&gcc GCC_SDCC_BCR>;
 			status = "disabled";
 		};
 

-- 
2.34.1

