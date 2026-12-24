Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091763;
	b=MQwaDpN+x6fzmFlMmkm2gLJRR3Nioz2xrLrvb1um7TjW6TXbeemHa/HFW01pRB8ZlBcV
	 QY6vpOK3Csmeo/kr0qRv1dFva99U4maGVBCyxOM3cu6Jpp9e56JQ9CkTGgP6taD5WHe58
	 IVK/d0eGgL+K2BMeSg6cfaIhxB/dwsHRk5mykUSbebamUHelFlxAnad1VToDOteeUSFB8
	 bukesrf+X0UB7aN2eiiApstIlDBFTvrdgfswajeZm+a4YovkKV4zUkbX11jJ8rUHvPadV
	 6Il1ymytkliW5K7rushol+CrCEUcIsWmLYhksnwsuEI9le20yE9/dYo2N34sq3r458g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091763;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vOaDSuQP/d3YrLN234gYtTR8oQ1iLKpC57abPn3JY+E=;
	b=5tuagqJZE2qNSwEeu3PPOvF7wmhbZDNVFyU737kfalTJiEo1aezBhch0k+osMqLWECax
	 93LCFrkxbbiZ5rMjoXGtVfWu+5Z2yofF5Rqx/1UbGVC1WYya85QzMglH6y0DckhM2ujBK
	 yTe1QbotQLN0cFu2cVuUtyc1RK/JhMImMjc8pUQx2GFlmUUkunV370CkeOs0dTLzph0s7
	 bjudRkLX5orXReT/a+RdXBaoD+G9qy9Z9/SoIfgLRVsQ3wQ2+3nSPW8kZvIhL7XOxAU6U
	 Q6Yt3khL14XFudsiasXduhdYG6ormyf6TWEulnOHUelJYfZgGubbBCHItHHeH+cLx6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PCtLMe+m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KL+GZINy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21260606A33E
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 05:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21260606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PCtLMe+m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KL+GZINy
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5STRf804769
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 05:56:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vOaDSuQP/d3YrLN234gYtTR8oQ1iLKpC57abPn3JY+E=; b=PCtLMe+mlcN8+Gr8
	BgN6TfEFujV1Ha6LRVI6tG+85MlAD+kkOITGt6Y+CjUaK5aaOfRdCIz8uS6hGCBl
	fSpry09LpsnaF72dMAyRtNsKIRDm7RligLG4tYQagTFNttl5KiHmrFDwdQHWLHIp
	0Jl9XT2n3ksrBj1HtdrDCoJSHZqusNMpT/qZCk9XvPZKxuoo3oYy1exIFj+afyLo
	6e51xup6vNz3F4SZUroLgZbgygvzrZDrGJXeM2nzqkwyRk4hVpbrH0g5N7glia6j
	aQSK3CxBtzUZjk8hiSGX919lA5Dqey2O4G9tSb9Q28IJq0ykYNAT+2TKaSROCIjQ
	9xeMmg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9stbqd2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 05:56:01 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so3571495eec.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 21:56:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798091760; x=1798696560; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vOaDSuQP/d3YrLN234gYtTR8oQ1iLKpC57abPn3JY+E=;
        b=KL+GZINyVAKL+AixLtEf7Tejmgqwp0k25BetGiN36wyihtKwfdav02BvpH4XGv3bnJ
         uUyAFYN0Bz2s1M4dg0kJvvfDgZFruCTRs1Spp1D3wwSR1Hxlx6Yc3bTwUNX7wfZQLQ2U
         t0RlnF2gQFZsNx1gIm0WyQQ69USdqGDeW2GzbUplfwX27qBh0kYg9+qB6sb2Djxa/1LA
         Qz6g0pifKpg13xMRTDGdOGOcvXdd+Lw3z91JF/1KLLKLiqztXK5+I+xiHgvf50URxgPY
         xIgqMUAiafI9Mgp12mMkLMUqiVMZV4WKKvvD9PNQM0i1N/wTW2Q0lLMNKtHgFn4FBecA
         cNpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091760; x=1798696560;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vOaDSuQP/d3YrLN234gYtTR8oQ1iLKpC57abPn3JY+E=;
        b=rSQgzOCSFs3p03YP6ra1eZwf97MXxxGuj9kPJCmQVfgSppvyk5NtDAys8vXBhP3FqL
         zVtx/mCq6A+BzjdWY8U6KSEp7YO/DRCOKjkxcgKm9dz4HCNt6iuv72Hc9N/q36J95ksl
         F6pSe9NVnOeRQm/oQJaB4MyEe9VduGKFeNfzk4b7Zws8b79nU43eHY92JfGBcDKtY0i3
         kRZXilOWCnjPzOnyxNXl5MqFp6PjCuEYDxzaWac1RFLfxF1x2XhtJ7Rxv1FHOwUXqRc/
         8LEdNbZfs8wZVArmmur7J20w6PJvC8VNNfMcVhNbcWOLtEpkS5SlLwhWUmMdJx39Ms/m
         CdGw==
X-Gm-Message-State: AB4q+uFPJ9l5x+3gUL00B02DBx7t6zc44sekEgPrPiOthYl1sJs/ASru
	mIUnIYg5Wcy6jGrs+chdL3mo9EjtmP7jFJuq47ynBVMSJq8hLscqvR/yfXaRLVJQOi7+MgPJO65
	fN4K5S9GWalRcCyCMTr2x1+qrL0CaQPvtmf5bYeWDZxEipcJqU2Dm47LF5253iGrD3EUQ
X-Gm-Gg: AZFdTZePl7+wVqgbW+FoOcfoRvSVirWbpLY9DqXSxYEoYMwM/DmFfdTG+21ssqzhU05
	WJSmXHsiox4F8hin0Cth9CVd9zftSpvUffrJWQwAVURjn0/qDLr3mb/mDZvNrvnRQh/jfL4ftY/
	8gVGiKMh+R5mjaMaCc4CvTC0/yJC5RvrPQ+GIbvGW6LqYoTEkaueIn7kcnePM0fp186xpiTyLob
	xeV6dgDwdC94dh1HKmhr+ZUQCT5WfUBadx5kHI6/VaRH2aAhfoHNl25Fa77OuB3NNgyrDk2oqgI
	0CU21psMZBs/B5tnAi7C6P4SaUBwvm22taTN+ZOUa46VpwO2I8+CxIJQJhugnJPhYt8koIkHQJQ
	hZv+ztBU82ft0SrhkTLkjAp6bmT+glKvbvtxOSGBuUqGDPdJvpCNkiVHEwTetDCG8un9CT6FBZp
	hJ8cMk9jscP/99N/A=
X-Received: by 2002:a05:7300:8c2a:b0:38a:7bc2:f802 with SMTP id 5a478bee46e88-38b182e1c50mr10207608eec.21.1798091760016;
        Wed, 23 Dec 2026 21:56:00 -0800 (PST)
X-Received: by 2002:a05:7300:8c2a:b0:38a:7bc2:f802 with SMTP id 5a478bee46e88-38b182e1c50mr10207584eec.21.1798091759576;
        Wed, 23 Dec 2026 21:55:59 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm51160905eec.9.2026.12.23.21.55.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:55:59 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 13:55:49 +0800
Subject: [PATCH 1/2] dt-bindings: bluetooth: add qcom,qca6595-bt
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
Message-Id: <20261224-qca6595-bt-support-v1-1-a03ed9e00cf6@oss.qualcomm.com>
References: <20261224-qca6595-bt-support-v1-0-a03ed9e00cf6@oss.qualcomm.com>
In-Reply-To: <20261224-qca6595-bt-support-v1-0-a03ed9e00cf6@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Junlin Zhang <junlin.zhang@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091752; l=2162;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=//I9r4G3/EBjXq2OpCRnjyTXPlqjpE4HCEHyqJCRSrY=;
 b=EclPFvNjTis2PLCJRb9A1GJAL39wm73geWgs/IlqEc6d1TFUBdISRSqvKN+nzVlosRB2H8DjS
 5siyd6MIZbwBPrLVyf0Kg8d70mNtAOS6x04Duc9i9M8dt8eECTouKYh
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX74ZBlUrWCk/P
 vXN6as+iLaIS00eF678WavqWszbqoLTzgWO4zQSI+CSwbY9NFwmcOQ1EuEPUGxLri+8UtFuxrlj
 Lh0d8C/fJhT1PuYOo5Ig+ZvZRBJ4SC4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX/0solW0jPfBQ
 Vgo347FO6Odvvv/zK52mFmcSVbnBqSJb/FIyfVVGTRY0QWNqf9R2+DyhQLNe+B7kzMq41iKlvOq
 ARfmRvrEiYQBlpgtvKd0hQEWZqVRre+gp/l/6YgTFIzibEd4linHgvAW2zCQiQ1oRRK1G6Y6oV4
 +GSezpVJq/C7yFZyboL3qJhdl6AmQBnPyrlh2o5RtHDYNuIf+a0LL7ZhYwtvFczSGuuqKQBnja4
 7lXt2AfzLbVuTz16VKRe+wC+KWR1p99aBXeyyghIiWQFBr6xqEDspi0hreaPf0gv5poES/fBJc/
 iUreNAuGGU67KUTr/L7rc7UwTLcqvBUU5A/vyqEZfsWfnPFXncCaP4VR25vf26WUPpfV3G3oRb8
 xOhiBJcfCFs1RbltWswZKJkvmafmpdgoPlFY4L0q4GvW7H246woOjAFGXgG3JtDDxEk4QxTqJx4
 bs2CK5hdFAQY3IfYXgA==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2cb3f1 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=7hAoJUSlNsUySIfc23sA:9
 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22 a=sptkURWiP4Gy88Gu7hUp:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-ORIG-GUID: 089esHNrNOHE5-x1e_07eb9vBlpAEMfz
X-Proofpoint-GUID: 089esHNrNOHE5-x1e_07eb9vBlpAEMfz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1011
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023

Add device tree binding documentation for the Qualcomm QCA6595
(Genoa) Bluetooth controller. QCA6595 is a UART-based Bluetooth
controller in M.2 Key-E form factor. When the PCIe device
(0x17CB:0x1102) is enumerated, the pwrseq-pcie-m2 driver
automatically creates a serdev child node; no regulator supplies
or enable GPIOs are needed in the Device Tree.

Signed-off-by: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
---
 .../bindings/net/bluetooth/qcom,qca6595-bt.yaml    | 44 ++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
new file mode 100644
index 000000000000..a2db04ca91ea
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
@@ -0,0 +1,44 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/bluetooth/qcom,qca6595-bt.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm QCA6595 Bluetooth
+
+maintainers:
+  - Balakrishna Godavarthi <quic_bgodavar@quicinc.com>
+  - Rocky Liao <quic_rjliao@quicinc.com>
+
+description:
+  Qualcomm QCA6595 (Genoa) is a UART-based Bluetooth controller in M.2
+  Key-E form factor. When the PCIe device (0x17CB:0x1102) is enumerated,
+  the pwrseq-pcie-m2 driver automatically creates a serdev child node with
+  compatible "qcom,qca6595-bt". Power sequencing is managed by the M.2
+  connector; no regulator supplies or enable GPIOs are needed in the
+  Device Tree.
+
+properties:
+  compatible:
+    enum:
+      - qcom,qca6595-bt
+
+required:
+  - compatible
+
+allOf:
+  - $ref: bluetooth-controller.yaml#
+  - $ref: qcom,bluetooth-common.yaml
+  - $ref: /schemas/serial/serial-peripheral-props.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    serial {
+        bluetooth {
+            compatible = "qcom,qca6595-bt";
+            max-speed = <3200000>;
+            firmware-name = "qca/gnbtfw20.tlv", "qca/gnnv20.bin";
+        };
+    };

-- 
2.43.0

