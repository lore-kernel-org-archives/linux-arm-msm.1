Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016347;
	b=0zXDZ7wBLM3q3dDYVjZDjKFI9piFnMQhcxFNXPjyMq9sIZJqtFunCDLnh7jJ35T16SWx
	 c9keCmVDyWjbjpN4HOtbiNIOzsr5D5q8a4jQi67AluILh4zy1Rv7L7W9lnrtumqedX9n5
	 3o3qqUncHF8JIMfsa2tS6s43Y4WrdCVjrd+H7wWfpIZFGZDbR+vHl4QkLvZAqU27hQ2wN
	 1LR/fa6qxmcWU3rzVqTtBnU0PNnQmtoGPy9tvC4tUXOhdHWUiGaXn1RbgfsODogOMCkZb
	 F4GJCS5GyrebU7vPkXuJIjN1zGxxsFlvwVgBq9g/Xu8WeTwnbw6wHFP6nsKI3vHxcyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016347;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QUzO6j//d1lr40DxgLib57dOui4e9VnOyV87CGh1vpg=;
	b=4KrShxCCQpwf1+9s+3zUy98riDBt/bIZL03oXEph73WHhk0xE2gh5VtH5Y7BG89Lmkm3
	 Yq37aquMGFap91hsdUROVCLt+OjVoMlPgmuRcUv77ahsNj5dfefn9GnHWt7XAtZhfgwaW
	 vRxu/dUNc53mF/peFvikY2ntMrL6qx55D9pqA60dxgphMSXeRfyHQbonHY/AwwPkFOzx7
	 en1yx4e8ocx+oONVpocgt/KMGvJyv3J2JQ5HYMg7RYJwSQmxucTwr2UTMVhxGDXBqP/bt
	 hkTIjnh6kHAEvURlDasfrLzqGGdd9lM+O1Jqq5/y+jnXhvx/QycPra+4FXpyCtzydjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YZtmg08m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BRS9QONM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 523A6606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 523A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YZtmg08m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BRS9QONM
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7oxq24111496
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:59:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QUzO6j//d1lr40DxgLib57dOui4e9VnOyV87CGh1vpg=; b=YZtmg08mYCa8eaIf
	KDspnqZ3culyMFcksblKUlIHjcjo3PZnRBWB8cz5PmUV0MQ0m/h4nv06gw8nR6Ys
	EBwdrRwmwxBsPnyHKfeiJ8FSMXygRetjwzSmv2K/p/wyTInMZGhZVWCEBT7iyQrB
	mnms76YGuaadnM7mHhG1BRgq0uh2J0TC4Ck0CIg/7QTkb7c3kNtAOUP8D5qyUQFK
	6FkWrFVKuPVq2Z6zlKK14ifDm7EFEFa8co/fjmmbSgbqeF273pFVrNq1h5uT5x45
	NPTM+DPb48PgglGqUY2QmIhBfveeOaFuvqivnlX26TGrmqQr0u1HAO6eFTs9Mec1
	WyGA8Q==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqtmquk5e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:59:06 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f775b08b46so13134135ad.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:59:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798016346; x=1798621146; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QUzO6j//d1lr40DxgLib57dOui4e9VnOyV87CGh1vpg=;
        b=BRS9QONMdxsIk3isC8xBZJP/1rSLR7LYo62iBVTICJrsRyldsBW3nF8c1/zFrlOXhd
         hTIwbkV/mstRZjU15Z6YCF+9+tbwBdRyci8d+sV2coezRT3oaBCrpnIMNkPEznmch2QP
         h8Lk/MD5zrKD6GH87nfk4oUu5IsrKrIQnTcpeshfjdcN1PNUCakxVmE1upz0srv4GUeN
         RY2hizF7HnwTRbIp8oWmP4I7DpJYslqPqgxT/pZHkW+i4ScZKu6ZGnuolL9v5gxKpXQH
         xOE20eYUfTNhBuXvMdA6ZC3+EA78pXGNVL9PRIxG5sZ4FQl/+fkptRS3Qzbjpo284yOi
         3prg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016346; x=1798621146;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QUzO6j//d1lr40DxgLib57dOui4e9VnOyV87CGh1vpg=;
        b=z0tawObCJZqDlVCHOqp58icNqRcPSalAUIri1TLrlJipMalb54py07Vch+J/oZBPUA
         pWYkfV8FblBd0ZY6PAcNcLl+TPZFSXZajK3g0Fhm2LmIy8IH31i0rz4zpxJC23IgNC2j
         JYSYevsSgfzzwMeHd5AtynM8kQAHWkkw1mQQxIEu0FlKM8espnB1gJhQKeozyKCs+uNa
         DYAHWIkTkGkDd111YGvfjV2A6cazwBBAsro+U1NiOsmImvUrTjtYoMQj4g9PLroA2Sw3
         6Phdi95HMT2zMsa+xoYRaXD56CSwcAcbiZrqyvw+Z9KzeawjZJDXZK0eOz7PBFISUasN
         Hwwg==
X-Forwarded-Encrypted: i=1; AL+hErF5o93tQMNvCKi7FG7DmFc00uHpLxHc3WzUo6ECGwQfGqWKnnst40dNigxNkD2Gt+eXPmvGpWnpk0KpbgIq@vger.kernel.org
X-Gm-Message-State: AB4q+uGQzBZ+7JbBk00jrFpvBO538nZWVC8FAowY9JWKiXfOh0hqgPa9
	LZ/XzIYeNm39HRsO+c4DmOymZbHb0kIadvmisUK+maewAApB1wemAihQ8XFQzCVk4m/I7qTZNE5
	SkQ9u4N4yTAQTfEcVOR1n1qnLZD7MoiUokn+/MYGMkN0Hns5OB9mUIt24bC+KOyPJaJ7i
X-Gm-Gg: AZFdTZdvFLJ+iNCYACfTwfN2U9zevSz5v1MW6SUNe6Jn/pAro6wExphGB4MGHqfT6e0
	R4hAJvySl5fOT95ub7qpd/74tg14fi4c8mN3Vgjh5laCDjny9TmByypxJq41rXY/0UADjYn0gbZ
	1ojCIZWpPQLS8ahykrdVTRqexZ+5t8cMbvUHD7B1Dxh+SF60ow6noIXvkc3OeY1czCVBHwqXbDA
	EBE5mrJphztU0LMn7Z7dW+JN/SXq12keu/z7Oyqf7v0EseYR3KZlp2x3txuad4byAaai55Ok4eV
	HlfxZaWdlRXG1AMF+8ij6zEdqh7bmYT8BnLEFRDJR/oj4oe56MqQcGdBKbriU423CAQ0bQft4sT
	DmJBvaiYktUOfc19blS9vfpQ8+Yx10acJMjher+yW6zMny3sfgm7rjTSlmzq8PzY80cxUCiCPfX
	5dGGfyvj8V86hTlH5GgFS8mLo8eh2weYkLIPm0dv3INU6Y0JRUvw==
X-Received: by 2002:a17:902:cf12:b0:2ee:2557:4069 with SMTP id d9443c01a7336-2f7722c8b4fmr44178215ad.23.1798016345817;
        Wed, 23 Dec 2026 00:59:05 -0800 (PST)
X-Received: by 2002:a17:902:cf12:b0:2ee:2557:4069 with SMTP id d9443c01a7336-2f7722c8b4fmr44177785ad.23.1798016345251;
        Wed, 23 Dec 2026 00:59:05 -0800 (PST)
Received: from yushli-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm88882175ad.66.2026.12.23.00.59.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:59:04 -0800 (PST)
From: Yushan Li <yushan.li@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:57:06 +0800
Subject: [PATCH 5/9] arm64: dts: qcom: kaanapali: Add dump-table node to
 SRAM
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
Message-Id: <20261223-memory_dump-v1-5-d2c00c463ee4@oss.qualcomm.com>
References: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
In-Reply-To: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Jie Gan <jie.gan@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        Yushan Li <yushan.li@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016320; l=1225;
 i=yushan.li@oss.qualcomm.com; s=20260518; h=from:subject:message-id;
 bh=dX+ONVtHhdZaEg5nqjqDNbDtrskqRG0uwdvBnVroMTg=;
 b=arh4UkGRR3FmaiOBLMYhuckKJ7wdy44dFWiimhMiVv0xjr1+AZhXjreLwFSlGrGL41BvELLi+
 Ic91jVdO0uODxY+VidR1Vu8kH1BqcY/WYfgsQo6e4JHtGSo+0aytYTQ
X-Developer-Key: i=yushan.li@oss.qualcomm.com; a=ed25519;
 pk=GNPNDTyE7g8bLMhurnY05ASKFhtWcXHWQBt4AVdKb0I=
X-Proofpoint-GUID: PWA_wYYP5F6LSWC06q65-EdkDfcP3FD8
X-Authority-Analysis: v=2.4 cv=S+NMU4sP c=1 sm=1 tr=0 ts=6b2b8d5a cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=wCtTkUWZHO12G19cdbgA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: PWA_wYYP5F6LSWC06q65-EdkDfcP3FD8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX9mM9d7RX5KDS
 LnzuOUL17vjjlamK/W9eA20zxQdg124DppE7/0cIBfZcwwsVxQqyM0ZUccpq8JMqTXHR203B7NO
 ZDEsWiMNMf++5k1D9nFi/KJd+9OF9e0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX9eH7+VmM0pY6
 39tN3atJVFOQ4L0TnuJ2yuIajROV7kRJZikARwrsX6sdHHZ0CKf0H3Fc4PI2LD7hM5l/miGlQ11
 0EAH+JRFgS0BqkcU3xr4LzoylVdqXcIwiqUnAhmYvvuhzysumIRbLRFXTBNPv2wn97JuHbXzA7s
 UmrlgkORQPPdTSmfAxb/+wrQQjikJXDfXib2uDdtpbpmHwaXXmNAWzWqcHejt7UlAiQeZOQvKIO
 3soxxThXAfXlW9AMjOcAHNbk0DccoiflZgV/yevNyNTRdE9OOFg3Wn2lTpOo5vOIwFmT7vtTcKj
 4swS4U2RkOocqHqtIJBUnc5bYCEbpnZq4BHEwJn7mrvq3/E0lIhaEMk1xQCGUjBg0rv3VXR5xpa
 MDqZ+vI1SeSiG+aG+vijGc69WVOGfNpFMisd0Rrr+kVznUs4bLeJ/1nTuOzErla8zl5aXmOClXS
 IF1MGlXeGY9m/x6bwCA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230033

After a crash that ends in a warm reset, firmware finds
the dump table through two words kept in always-on SRAM:
the physical address of the table and its total size.
Their offsets are fixed by the SoC's SRAM layout.

Describe them with a dump-table-sram node under the SRAM.
Kaanapali firmware parses 48-byte dump table entries, hence the
qcom,dump-table-48 fallback compatible.

Co-developed-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Yushan Li <yushan.li@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index cf17ccd20d3a..9e9f9710d55b 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -6809,6 +6809,13 @@ sram@14680000 {
 			#address-cells = <1>;
 			#size-cells = <1>;
 
+			dump-table-sram@10 {
+				compatible = "qcom,kaanapali-dump-table",
+					     "qcom,dump-table-48";
+				reg = <0x10 0x8>,
+				      <0x734 0x8>;
+			};
+
 			minidump_config: minidump-sram@1c {
 				reg = <0x1c 0x4>;
 			};

-- 
2.43.0

